# Calm ambient score + SFX for DevOps Simplified HQ AZ-305 lessons (procedural, deterministic)
import json, sys, os, importlib.util, numpy as np, soundfile as sf, subprocess
from scipy.signal import oaconvolve, lfilter
BASE='/home/claude/pl300'; SR=48000
rng=np.random.RandomState(305)
def hz(n): return 440*2**((n-69)/12)   # midi -> Hz

def load(script):
    spec=importlib.util.spec_from_file_location('s',script); m=importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
    name=os.path.basename(script).split('_')[0]
    return name,m.SEGMENTS,json.load(open(f'{BASE}/audio/{name}/timing.json'))

def env_ad(n,a,r):
    t=np.arange(n)/SR; d=n/SR
    return np.minimum(1,t/a)*np.minimum(1,np.maximum(0,(d-t)/r))

def pad_chunk(notes,dur,t0):
    n=int(dur*SR); t=np.arange(n)/SR; T=t+t0
    L=np.zeros(n); R=np.zeros(n)
    bright=.55+.45*np.sin(2*np.pi*T/23.0)          # slow filter sweep
    for k,m in enumerate(notes):
        f=hz(m)
        for side,det in ((0,-4),(1,5),(0,9),(1,-8)):
            fd=f*2**(det/1200); ph=rng.rand()*6.283; sig=np.zeros(n)
            for h in range(1,9):
                if fd*h>5000: break
                amp=(1/h**1.35)*np.exp(-(h-1)/(1.2+3.2*bright))
                sig+=amp*np.sin(2*np.pi*fd*h*t+ph*h)
            (L if side==0 else R)[:]+=sig*(0.55 if m>60 else 0.8)
    e=env_ad(n,3.5,3.5)
    return L*e,R*e

def piano(f,vel,dur=4.5):
    n=int(dur*SR); t=np.arange(n)/SR
    s=sum(a*np.sin(2*np.pi*f*h*t)*np.exp(-t*(1.1+0.9*h)) for h,a in [(1,1),(2,.32),(3,.12),(4,.05)])
    s*=np.minimum(1,t/.006)
    # felt: soft lowpass
    s=lfilter([.18],[1,-.82],s)
    return s*vel

def reverb_ir(sec=4.2):
    n=int(sec*SR); t=np.arange(n)/SR
    irs=[]
    for c in range(2):
        x=np.random.RandomState(7+c).randn(n)*np.exp(-t/1.15)
        x=lfilter([.3],[1,-.7],x); x[:int(.02*SR)]=0
        irs.append(x/np.sqrt(np.sum(x**2)))
    return irs

def build_score(total, calm_start, cold_end, hb_times):
    N=int((total+2)*SR); L=np.zeros(N); R=np.zeros(N)
    def add(sig,at,g=1,pan=0):
        a=int(at*SR); b=min(N,a+len(sig))
        if b<=a: return
        L[a:b]+=sig[:b-a]*g*(1-pan*.5); R[a:b]+=sig[:b-a]*g*(1+pan*.5)
    # --- cold open: dark drone + wind + heartbeat ---
    n=int(cold_end*SR); t=np.arange(n)/SR
    if n==0: n=1; t=np.zeros(1)
    dr=(np.sin(2*np.pi*55*t)+.55*np.sin(2*np.pi*58.27*t)+.25*np.sin(2*np.pi*110*t+1))/1.8
    dr*=np.minimum(1,t/4)*np.minimum(1,(cold_end-t)/3)*(.75+.25*np.sin(2*np.pi*t/9))
    wind=lfilter([.02],[1,-.98],np.random.RandomState(3).randn(n)); wind/=max(1e-9,np.max(np.abs(wind)))
    if cold_end==0: dr*=0; wind*=0
    wind*=(.5+.5*np.sin(2*np.pi*t/7.3))*np.minimum(1,t/3)*np.minimum(1,(cold_end-t)/3)
    L[:n]+=.55*dr+.18*wind; R[:n]+=.55*dr+.18*np.roll(wind,2400)
    for ht in hb_times:
        if ht<cold_end-3:
            tt=np.arange(int(.35*SR))/SR; th=np.sin(2*np.pi*(52+20*np.exp(-tt*30))*tt)*np.exp(-tt*14)
            add(th,ht,.7); add(th*.6,ht+.22,.5)
    # --- calm progression from calm_start ---
    prog=[[45,52,57,59,60,64],[41,48,57,60,64],[48,55,59,64,67],[43,50,59,62,67]]  # Am(add9) Fmaj7 Cmaj7 G6
    step=10.0; t0=calm_start; i=0
    while t0<total:
        cl,cr=pad_chunk(prog[i%4],step+4,t0)
        a=int(t0*SR); b=min(N,a+len(cl)); L[a:b]+=cl[:b-a]*.33; R[a:b]+=cr[:b-a]*.33
        # sub
        nsub=int((step+4)*SR); ts=np.arange(nsub)/SR
        sub=np.sin(2*np.pi*hz(prog[i%4][0]-12)*ts)*env_ad(nsub,3,3)*.35
        bb=min(N,a+len(sub)); L[a:bb]+=sub[:bb-a]; R[a:bb]+=sub[:bb-a]
        t0+=step; i+=1
    # felt piano: sparse notes from chord tones / A minor pentatonic
    penta={0:[69,72,76,79,81],1:[69,72,76,77,81],2:[67,72,76,79,83],3:[67,71,74,79,83]}
    tp=calm_start+2.0
    while tp<total-3:
        ci=int((tp-calm_start)//step)%4; m=penta[ci][rng.randint(5)]
        add(piano(hz(m),.42+.2*rng.rand()),tp,1,pan=(rng.rand()-.5)*.8)
        if rng.rand()<.25: add(piano(hz(m-12),.25),tp+.01,1,pan=0)
        tp+=1.9+rng.rand()*2.4
    # fade in of calm section
    fi=int(calm_start*SR); fl=int(5*SR); ramp=np.linspace(0,1,fl)
    mask=np.ones(N); mask[:fi]=0; mask[fi:fi+fl]=ramp
    Lc=L*mask; Rc=R*mask; Ld=L*(1-mask); Rd=R*(1-mask)
    ir=reverb_ir()
    wl=oaconvolve(Lc,ir[0])[:N]; wr=oaconvolve(Rc,ir[1])[:N]
    L=Ld+Lc*.62+wl*.9; R=Rd+Rc*.62+wr*.9
    # end fade
    fo=int(4*SR); e=int(total*SR); L[e-fo:e]*=np.linspace(1,0,fo); R[e-fo:e]*=np.linspace(1,0,fo); L[e:]=0; R[e:]=0
    pk=max(np.max(np.abs(L)),np.max(np.abs(R))); return np.stack([L,R],1)/pk

def sfx_track(total, events):
    N=int((total+2)*SR); out=np.zeros((N,2))
    def add(sig,at,g,pan=0):
        a=int(at*SR); b=min(N,a+len(sig))
        if b<=a: return
        out[a:b,0]+=sig[:b-a]*g*(1-pan*.5); out[a:b,1]+=sig[:b-a]*g*(1+pan*.5)
    def tick():
        t=np.arange(int(.12*SR))/SR; return (np.sin(2*np.pi*1250*t)+.4*np.sin(2*np.pi*2500*t))*np.exp(-t*55)
    def bell(f0):
        t=np.arange(int(3.2*SR))/SR
        return sum(a*np.sin(2*np.pi*f0*r*t)*np.exp(-t*d) for r,a,d in [(1,1,1.6),(2.76,.45,2.6),(5.4,.2,4.0),(1.5,.35,2.0)])/2
    def riser(d=4.0):
        n=int(d*SR); t=np.arange(n)/SR; x=np.random.RandomState(11).randn(n)
        k=(t/d)**2; y=np.zeros(n); a=.02+.25*k  # brightening noise
        y=lfilter([.08],[1,-.92],x)*k*.6+np.sin(2*np.pi*(220+440*k)*t)*k*.25
        return y
    def whoosh(d=.9):
        n=int(d*SR); t=np.arange(n)/SR; x=np.random.RandomState(5).randn(n)
        y=lfilter([.06],[1,-.94],x); env=np.sin(np.pi*np.minimum(1,t/d))**2; return y*env*2.2
    def thud():
        t=np.arange(int(.4*SR))/SR; return np.sin(2*np.pi*(90*np.exp(-t*8)+40)*t)*np.exp(-t*12)
    for kind,at in events:
        if kind=='tick': add(tick(),at,.35)
        elif kind=='riser': add(riser(),at,.5)
        elif kind=='reveal': add(bell(880),at,.5,-.3); add(bell(1318.5),at+.05,.35,.3)
        elif kind=='whoosh': add(whoosh(),at,.32)
        elif kind=='stamp': add(thud(),at,.6)
        elif kind=='check': add(bell(1760)*.5,at,.25)
    return out

def build(script):
    name,segs,tm=load(script)
    out=f'{BASE}/build/{name}'; os.makedirs(out,exist_ok=True)
    voice=[];offs={};t=0
    for s in segs:
        a,sr=sf.read(f'{BASE}/audio/{name}/{s["id"]}.wav'); offs[s['id']]=t; voice.append(a); t+=len(a)/sr
    total=t; v=np.concatenate(voice); sf.write(f'{out}/voice24.wav',v,24000)
    first=segs[0]['id']; cold=segs[0]['scene']=='cold'
    cold_end=tm[first]['dur'] if cold else 0.0
    calm_start=tm[first]['beats'][6]['t0'] if cold else 0.0
    hb=[(np.pi/2+2*np.pi*k)/5.7 for k in range(60)] if cold else []
    hb=[x for x in hb if x<calm_start]
    ev=[]
    for i,s in enumerate(segs):
        o=offs[s['id']]
        if i>0 and not (s['scene']=='portal' and segs[i-1]['scene']=='portal'): ev.append(('whoosh',o))
        for b in tm[s['id']]['beats']:
            if b.get('pause'):
                ev.append(('riser',o+b['t0']))
                for k in range(4): ev.append(('tick',o+b['t0']+k))
                ev.append(('reveal',o+b['t1']))
        if s['scene']=='stress':
            bb=tm[s['id']]['beats']
            for r in (2,4,6): ev.append(('stamp',o+bb[r]['t0']+1.2))
    hs=None
    spec=importlib.util.spec_from_file_location('s',script); m=importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
    for sid,lst in getattr(m,'HUD_SOLVE',{}).items():
        for bi,_ in lst[:1]: ev.append(('check',offs[sid]+tm[sid]['beats'][bi]['t0']+.3))
    music=build_score(total,calm_start,cold_end,hb)
    fx=sfx_track(total,ev); fx/=max(1,np.max(np.abs(fx)))
    sf.write(f'{out}/score.wav',music.astype(np.float32),SR)
    sf.write(f'{out}/sfx.wav',fx.astype(np.float32),SR)
    cmd=['ffmpeg','-y','-loglevel','error','-i',f'{out}/voice24.wav','-i',f'{out}/score.wav','-i',f'{out}/sfx.wav','-filter_complex',
     '[0:a]aresample=48000,pan=stereo|c0=c0|c1=c0,asplit=2[v][vsc];[1:a]volume=0.12[p];[p][vsc]sidechaincompress=threshold=0.025:ratio=3.5:attack=60:release=900:makeup=1[pd];'
     '[2:a]volume=0.30[f];[v][pd][f]amix=inputs=3:normalize=0:duration=first,loudnorm=I=-14:TP=-1.5:LRA=11[o]',
     '-map','[o]','-ar','48000',f'{out}/mix.wav']
    subprocess.run(cmd,check=True)
    json.dump(offs,open(f'{out}/offsets.json','w'))
    print('total',round(total,2),'calm_start',round(calm_start,2))

if __name__=='__main__': build(sys.argv[1])
