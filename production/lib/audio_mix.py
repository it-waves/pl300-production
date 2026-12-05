import json, sys, os, importlib.util, numpy as np, soundfile as sf, subprocess
BASE='/home/claude/pl300'; SR=48000
def load(script):
    spec=importlib.util.spec_from_file_location('s',script); m=importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
    name=os.path.basename(script).split('_')[0]
    return name,m.SEGMENTS,json.load(open(f'{BASE}/audio/{name}/timing.json'))

def note(f,dur,amp=1.0):
    t=np.arange(int(dur*SR))/SR
    # warm pad voice: detuned sines + soft 2nd harmonic
    w=sum(np.sin(2*np.pi*f*d*t+ph) for d,ph in [(1,0),(1.003,1.1),(0.997,2.3)])/3
    w+=0.18*np.sin(2*np.pi*2*f*t)
    env=np.minimum(1,t/2.5)*np.minimum(1,(dur-t)/2.5)
    return amp*w*env

def pad(total, cold_end):
    out=np.zeros(int(total*SR)+SR)
    # Am - F - C - G (A3-based voicings), 8 s per chord, crossfaded
    chords=[[220,261.63,329.63],[174.61,220,261.63],[196,261.63,329.63],[196,246.94,293.66]]
    step=8.0; t=cold_end
    i=0
    while t<total:
        c=chords[i%4]; seg=sum(note(f,step+3,.33) for f in c)+note(c[0]/2,step+3,.25)
        a=int(t*SR); b=min(len(out),a+len(seg)); out[a:b]+=seg[:b-a]; t+=step; i+=1
    # cold open: low tension drone (A1 + Bb1 beating) with slow swell
    n=int(cold_end*SR); tt=np.arange(n)/SR
    drone=(np.sin(2*np.pi*55*tt)+.6*np.sin(2*np.pi*58.27*tt)+.3*np.sin(2*np.pi*110*tt))/1.9
    drone*=np.minimum(1,tt/3)*np.minimum(1,(cold_end-tt)/2)*(.7+.3*np.sin(2*np.pi*tt/7))
    out[:n]+=drone*.9
    # gentle lowpass (one-pole) and simple stereo-ish reverb via feedback delay
    y=np.zeros_like(out); a=0.08
    for k in range(1,len(out)): pass
    from scipy.signal import lfilter
    y=lfilter([a],[1,-(1-a)],out)
    d=int(.37*SR); r=y.copy(); r[d:]+=.35*y[:-d]; d2=int(.61*SR); r[d2:]+=.22*y[:-d2]
    return r/np.max(np.abs(r))

def tick():
    t=np.arange(int(.09*SR))/SR; return np.sin(2*np.pi*1800*t)*np.exp(-t*60)*.6
def chime():
    t=np.arange(int(2.2*SR))/SR
    return sum(np.sin(2*np.pi*f*t)*np.exp(-t*k) for f,k in [(880,2.2),(1318.5,2.8),(1760,3.5)])/3
def whoosh():
    n=int(.7*SR); t=np.arange(n)/SR; x=np.random.RandomState(1).randn(n)
    from scipy.signal import lfilter
    x=lfilter([.05],[1,-.95],x); env=np.sin(np.pi*t/.7)**2; return x*env/np.max(np.abs(x*env))*.5

def build(script):
    name,segs,tm=load(script)
    out=f'{BASE}/build/{name}'
    # narration track
    voice=[];offs={};t=0
    for s in segs:
        a,sr=sf.read(f'{BASE}/audio/{name}/{s["id"]}.wav'); offs[s['id']]=t; voice.append(a); t+=len(a)/sr
    total=t
    v=np.concatenate(voice); sf.write(f'{out}/voice24.wav',v,24000)
    p=pad(total, tm[segs[0]['id']]['dur'])
    fx=np.zeros(len(p))
    def add(sig,at,g=1):
        a=int(at*SR); b=min(len(fx),a+len(sig)); fx[a:b]+=g*sig[:b-a]
    for s in segs:
        o=offs[s['id']]
        for b in tm[s['id']]['beats']:
            if b.get('pause'):
                for k in range(4): add(tick(),o+b['t0']+k,1)
                add(chime(),o+b['t1'],.8)
        if s['scene'] in ('title','decision','blueprint','stress','rule','portalintro'):
            add(whoosh(),o,.6)
    sf.write(f'{out}/pad.wav',p.astype(np.float32),SR)
    sf.write(f'{out}/fx.wav',(fx/ max(1,np.max(np.abs(fx)))).astype(np.float32),SR)
    # mix with ffmpeg: duck pad under voice, normalize to -14 LUFS
    cmd=['ffmpeg','-y','-loglevel','error','-i',f'{out}/voice24.wav','-i',f'{out}/pad.wav','-i',f'{out}/fx.wav','-filter_complex',
     '[0:a]aresample=48000,asplit=2[v][vsc];[1:a]volume=0.10[p];[p][vsc]sidechaincompress=threshold=0.03:ratio=6:attack=40:release=600[pd];'
     '[2:a]volume=0.22[f];[v][pd][f]amix=inputs=3:normalize=0:duration=first,loudnorm=I=-14:TP=-1.5:LRA=11[o]',
     '-map','[o]','-ac','2','-ar','48000',f'{out}/mix.wav']
    subprocess.run(cmd,check=True)
    json.dump(offs,open(f'{out}/offsets.json','w'))
    print('total',total)

if __name__=='__main__': build(sys.argv[1])
