import json, os, re, sys, importlib.util, numpy as np, soundfile as sf
import espeakng_loader
from phonemizer.backend.espeak.wrapper import EspeakWrapper
EspeakWrapper.set_library(espeakng_loader.get_library_path())
os.environ['ESPEAK_DATA_PATH']=espeakng_loader.get_data_path()
from misaki import en, espeak
from kokoro_onnx import Kokoro
BASE='/home/claude/pl300'
D=json.load(open(f'{BASE}/pron_dict.json')); D.pop('_note',None)
G=en.G2P(trf=False, british=False, fallback=espeak.EspeakFallback(british=False))
K=Kokoro('/home/claude/tts/kokoro-v1.0.onnx','/home/claude/tts/voices-v1.0.bin')
SR=24000; SPEED=0.9; GAP=0.5; TAIL=0.9; HEAD=0.3
def spoken(t):
    # placeholders stop a shorter key from re-matching inside an earlier replacement
    keep=[]
    def ph(v):
        keep.append(v); return '\x00'+chr(0xE000+len(keep)-1)+'\x00'
    for k in sorted(D,key=len,reverse=True):
        t=re.sub(r'(?<![\w-])'+re.escape(k)+r'(?![\w-])',lambda m,v=D[k]:ph(v),t)
    for i,v in enumerate(keep): t=t.replace('\x00'+chr(0xE000+i)+'\x00',v)
    return t
def synth(text):
    sp=spoken(text)
    if re.search(r'\d{1,2}:\d{2}',sp): raise SystemExit('PRON GATE: unmapped clock time in: '+text)
    ph,_=G(sp)
    a,sr=K.create(ph,voice='af_heart',speed=SPEED,is_phonemes=True)
    # trim edge silence
    idx=np.where(np.abs(a)>0.004)[0]
    return a[max(0,idx[0]-240):idx[-1]+480] if len(idx) else a
def run(script, only=None):
    spec=importlib.util.spec_from_file_location('s',script); m=importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
    name=os.path.basename(script).split('_')[0]
    os.makedirs(f'{BASE}/audio/{name}',exist_ok=True)
    timing={}
    for seg in m.SEGMENTS:
        if only and seg['id'] not in only: 
            continue
        parts=[np.zeros(int(HEAD*SR))]; t=HEAD; beats=[]
        for b in seg['beats']:
            if b.startswith('@PAUSE'):
                d=float(b[6:]); parts.append(np.zeros(int(d*SR))); beats.append(dict(t0=t,t1=t+d,text='',pause=True)); t+=d; continue
            a=synth(b); dur=len(a)/SR
            beats.append(dict(t0=t,t1=t+dur,text=b)); parts+= [a,np.zeros(int(GAP*SR))]; t+=dur+GAP
        parts.append(np.zeros(int(TAIL*SR))); t+=TAIL
        audio=np.concatenate(parts).astype(np.float32)
        sf.write(f'{BASE}/audio/{name}/{seg["id"]}.wav',audio,SR)
        timing[seg['id']]=dict(dur=len(audio)/SR,beats=beats)
        print(seg['id'],round(len(audio)/SR,1),flush=True)
    tf=f'{BASE}/audio/{name}/timing.json'
    old=json.load(open(tf)) if os.path.exists(tf) else {}
    old.update(timing); json.dump(old,open(tf,'w'),indent=1)
if __name__=='__main__':
    run(sys.argv[1], sys.argv[2:] or None)
