import json, sys, os, subprocess, importlib.util, math
from playwright.sync_api import sync_playwright
BASE='/home/claude/pl300'; FPS=30; PREV=os.environ.get('PREV','prev')

def load(script):
    spec=importlib.util.spec_from_file_location('s',script); m=importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
    name=os.path.basename(script).split('_')[0]
    timing=json.load(open(f'{BASE}/audio/{name}/timing.json'))
    segs=[]; portal=[s for s in m.SEGMENTS if s['scene']=='portal']; prev=None
    hs=getattr(m,'HUD_SCENES',[]); hsolve=getattr(m,'HUD_SOLVE',{}); solved=[]; ab=0; last=None
    for s in m.SEGMENTS:
        p=dict(s.get('params',{}))
        if s['scene']=='portal':
            p['n']=len(portal); p['i']=portal.index(s); p['prev']=prev; prev=p['img']
        tm=timing[s['id']]
        if s['scene']=='portal':
            from PIL import Image as _I
            p['ph']=_I.open(f"{BASE}/portal/{p['img']}.png").size[1]
        seg=dict(id=s['id'],scene=s['scene'],params=p,dur=tm['dur'],beats=tm['beats'],abs=ab,lesson=getattr(m,'LESSON','LESSON 01'))
        if s['id'] in hs: seg['hud']=dict(pre=list(solved),solve=[list(x) for x in hsolve.get(s['id'],[])],reqs=getattr(m,'HUD_REQS',None))
        solved+= [x[1] for x in hsolve.get(s['id'],[])]
        if last: seg['prev']={k:v for k,v in last.items() if k not in ('prev',)}
        segs.append(seg); last=seg; ab+=tm['dur']
    return name,segs

def browser(p):
    b=p.chromium.launch(executable_path='/usr/bin/google-chrome',args=['--no-sandbox','--force-color-profile=srgb','--disable-gpu'])
    pg=b.new_page(viewport={'width':1920,'height':1080})
    pg.goto(f'file://{BASE}/engine/engine.html'); pg.evaluate('ready()'); pg.wait_for_timeout(300)
    return b,pg

def frame(pg,seg,t):
    pg.evaluate('([s,t])=>R(s,t)',[seg,t])
    pg.evaluate("()=>Promise.all([...document.images].map(i=>i.complete&&i.naturalWidth?i.decode().catch(()=>0):new Promise(r=>{i.onload=i.onerror=()=>r(1);setTimeout(r,3000)})))")
    return pg.screenshot(type='jpeg',quality=92)

def preview(script, pairs):
    name,segs=load(script); d={s['id']:s for s in segs}
    os.makedirs(f'{BASE}/build/{PREV}',exist_ok=True)
    with sync_playwright() as p:
        b,pg=browser(p)
        for sid,t in pairs:
            s=d[sid]; t=float(t)
            if t<0: t=s['dur']+t
            open(f'{BASE}/build/{PREV}/{sid}_{t:.1f}.jpg','wb').write(frame(pg,s,t))
        b.close()

def render(script, ids=None):
    name,segs=load(script)
    out=f'{BASE}/build/{name}'; os.makedirs(out,exist_ok=True)
    with sync_playwright() as p:
        b,pg=browser(p)
        for s in segs:
            if ids and s['id'] not in ids: continue
            n=round(s['dur']*FPS); tmp=f'{out}/{s["id"]}.tmp.mp4'
            ff=subprocess.Popen(['ffmpeg','-y','-loglevel','error','-f','image2pipe','-framerate',str(FPS),'-c:v','mjpeg','-i','-',
                '-c:v','libx264','-preset','veryfast','-crf','18','-pix_fmt','yuv420p','-r',str(FPS),tmp],stdin=subprocess.PIPE)
            for f in range(n):
                ff.stdin.write(frame(pg,s,f/FPS))
            ff.stdin.close(); rc=ff.wait()
            if rc==0: os.replace(tmp,f'{out}/{s["id"]}.mp4')
            print(s['id'],n,'frames',flush=True)
        b.close()

if __name__=='__main__':
    if sys.argv[1]=='preview':
        script=sys.argv[2]; pairs=[a.split('@') for a in sys.argv[3:]]
        preview(script,pairs)
    else:
        render(sys.argv[2], sys.argv[3:] or None)
