<!doctype html>
<!--
  The scenes of the sample video. `npm run build` turns this file into index.html.

  {{a spoken phrase}}      becomes the time, in seconds, when the voice starts saying that phrase
  {{a spoken phrase|3}}    becomes the time when the 3rd word of that phrase is said
  {{HEADLINE}} {{ACCENT}} {{CREDIT}} {{DUR}}   come from settings.json and the voice recording

  Change the words on screen here. Change WHEN they appear by changing the phrase inside the braces.
-->
<html><head><meta charset="utf-8">
<script src="lib/gsap.min.js"></script>
<style>
@font-face{font-family:KitDisplay;src:url(lib/fonts/display.woff2)}
@font-face{font-family:KitDisplay;src:url(lib/fonts/display-italic.woff2);font-style:italic}
@font-face{font-family:KitText;src:url(lib/fonts/text.woff2);font-weight:100 900}
@font-face{font-family:KitHand;src:url(lib/fonts/hand.woff2);font-weight:700}
:root{--accent:{{ACCENT}};--ink:#f4f1ea;--grey:#8b8a86;--bg:#0d0d0e}
*{box-sizing:border-box;margin:0;padding:0}
html,body{width:1920px;height:1080px;overflow:hidden;background:var(--bg)}
#root{position:relative;width:1920px;height:1080px;overflow:hidden;background:var(--bg);font-family:KitText;color:var(--ink)}
#grain{position:absolute;inset:0;background:url(assets/grain.png);mix-blend-mode:overlay;z-index:50}
#vig{position:absolute;inset:0;background:radial-gradient(1400px 900px at 50% 50%,transparent 60%,rgba(0,0,0,.5) 100%);z-index:49}
#world{position:absolute;left:0;top:0;width:1920px;height:1080px;transform-origin:0 0;will-change:transform}
.sc{position:absolute;width:1920px;height:1080px;z-index:10}
.a{position:absolute;opacity:0;will-change:transform,opacity}
.wd{display:inline-block;opacity:0;will-change:transform,opacity}
.s{font-family:KitDisplay;font-weight:400;line-height:1;letter-spacing:-.01em;white-space:nowrap}
.n{font:500 30px/1.2 KitText;color:var(--grey);white-space:nowrap}
.tag{font:500 26px/1 KitText;color:var(--grey);white-space:nowrap}
.g{color:var(--grey)}.red{color:var(--accent)}
.hand{font:700 64px/1 KitHand;color:var(--accent);white-space:nowrap}
svg.ov{position:absolute;left:0;top:0;width:1920px;height:1080px;overflow:visible}
svg.ov path{fill:none;stroke:var(--accent);stroke-width:7;stroke-linecap:round;stroke-linejoin:round}
.paper{background:#f7f5ef;color:#141414;border-radius:10px;box-shadow:0 50px 120px rgba(0,0,0,.7);padding:70px 76px;font:500 62px/1.4 KitText;letter-spacing:-.01em}
.paper mark{background:linear-gradient(#ffe45c,#ffe45c) no-repeat 0 60%/0% 78%;color:inherit;padding:0 4px;margin:0 -4px}
</style></head>
<body>
<div id="root" data-composition-id="main" data-start="0" data-duration="{{DUR}}" data-width="1920" data-height="1080">

<svg width="0" height="0" style="position:absolute"><filter id="mb" x="-10%" y="-10%" width="120%" height="120%"><feGaussianBlur id="mbg" stdDeviation="0 0"/></filter></svg>
<div id="world">

<!-- Scene 1: the headline (its words and colour come from settings.json) -->
<div class="sc" id="s1">
  <div class="a n" id="credit" style="left:164px;top:318px">{{CREDIT}}</div>
  <div class="a s" id="hl" style="left:160px;top:390px;font-size:170px">{{HEADLINE}}</div>
  <svg class="ov"></svg>
</div>

<!-- Scene 2: how it was made -->
<div class="sc" id="s2">
  <div class="a s" id="h1" style="left:160px;top:270px;font-size:78px"><span class="g">1.</span> I recorded my voice</div>
  <div class="a s" id="h2" style="left:160px;top:410px;font-size:78px"><span class="g">2.</span> Typed one sentence</div>
  <div class="a s" id="h3" style="left:160px;top:550px;font-size:78px"><span class="g">3.</span> Claude built the rest</div>
  <div class="a paper" id="card" style="left:1010px;top:290px;width:750px;transform:rotate(-1.2deg)"><mark id="m1">“Render the sample video.”</mark></div>
  <div class="a tag" id="cardtag" style="left:1024px;top:640px">The one sentence</div>
  <div class="a hand" id="note" style="left:1090px;top:730px;transform:rotate(-3deg)">that’s the whole edit</div>
</div>

<!-- Scene 3: every word arrives as it is spoken -->
<div class="sc" id="s3">
  <div class="s" style="position:absolute;left:160px;top:330px;font-size:128px">
    <span class="wd" data-t="{{every word on screen lands on the word i say|1}}">Every</span>
    <span class="wd" data-t="{{every word on screen lands on the word i say|2}}">word</span>
    <span class="wd" data-t="{{every word on screen lands on the word i say|3}}">on</span>
    <span class="wd" data-t="{{every word on screen lands on the word i say|4}}">screen</span>
  </div>
  <div class="s" style="position:absolute;left:160px;top:490px;font-size:128px">
    <span class="wd" data-t="{{every word on screen lands on the word i say|5}}">lands</span>
    <span class="wd" data-t="{{every word on screen lands on the word i say|6}}">on</span>
    <span class="wd" data-t="{{every word on screen lands on the word i say|7}}">the</span>
    <span class="wd" data-t="{{every word on screen lands on the word i say|8}}">word</span>
    <span class="wd" data-t="{{every word on screen lands on the word i say|9}}">I</span>
    <span class="wd red" data-t="{{every word on screen lands on the word i say|10}}">say.</span>
  </div>
  <div class="a tag" id="s3tag" style="left:166px;top:690px">Timed from the voice recording, not by hand</div>
</div>

<!-- Scene 4: the camera and the underlines -->
<div class="sc" id="s4">
  <div class="a s" id="c1" style="left:160px;top:320px;font-size:112px">The camera moves on its own,</div>
  <div class="a s" id="c2" style="left:160px;top:480px;font-size:112px"><span class="g">and the underlines</span> <span id="c2u">draw themselves.</span></div>
  <svg class="ov"></svg>
</div>

<!-- Scene 5: the numbers -->
<div class="sc" id="s5">
  <div class="a s" id="n1" style="left:300px;top:130px;font-size:210px">0</div>
  <div class="a s g" id="n1l" style="left:480px;top:226px;font-size:88px">scenes</div>
  <div class="a s" id="n2" style="left:300px;top:390px;font-size:210px">0</div>
  <div class="a s g" id="n2l" style="left:480px;top:486px;font-size:88px">camera moves</div>
  <div class="a s" id="n3" style="left:300px;top:650px;font-size:210px">0</div>
  <div class="a s" id="n3l" style="left:480px;top:746px;font-size:88px">cuts made by hand</div>
  <svg class="ov"></svg>
</div>

<!-- Scene 6: your turn -->
<div class="sc" id="s6">
  <div class="a s" id="y0" style="left:160px;top:180px;font-size:140px">Now it’s your turn.</div>
  <div class="a s" id="y1" style="left:160px;top:420px;font-size:84px"><span class="g">1.</span> Change the headline</div>
  <div class="a s" id="y2" style="left:160px;top:545px;font-size:84px"><span class="g">2.</span> Pick your own <span class="red">colour</span></div>
  <div class="a s" id="y3" style="left:160px;top:670px;font-size:84px"><span class="g">3.</span> Render it <span id="y3u">again</span></div>
  <div class="a tag" id="y4" style="left:166px;top:850px">Ask Claude. You never open an editor.</div>
  <svg class="ov"></svg>
</div>

</div>
<div id="vig"></div><div id="grain"></div>
</div>
<script>
const D={{DUR}};
const $=s=>document.querySelector(s), $$=s=>[...document.querySelectorAll(s)];
const cl=(x,a=0,b=1)=>Math.max(a,Math.min(b,x));
const eo=x=>1-Math.pow(1-cl(x),3);
const q5=x=>{x=cl(x);return x<.5?16*x*x*x*x*x:1-Math.pow(-2*x+2,5)/2};
const items=[],scenes=[],custom=[],strokes=[];
let cur=null;

// ---------------- the small engine ----------------
// Where each scene sits on the one big canvas, in steps of one screen. The camera glides between them.
const POS=[[0,0],[1,0],[2,0],[2,1],[1,1],[0,1]];
const PRE=0.32,MOVE=0.95;   // each camera move starts 0.32 s before its cue and lasts 0.95 s
function scene(id,t0,t1){const g=POS[scenes.length];cur={el:$(id),t0,t1,ox:g[0]*2200,oy:g[1]*1300};cur.el.style.left=cur.ox+'px';cur.el.style.top=cur.oy+'px';scenes.push(cur)}
// A(selector, time, {dy, s0, stagger}): the element rises into place at that time. No bounce.
function A(sel,t,o={}){$$(sel).forEach((el,i)=>items.push({el,t0:t+(o.stagger||0)*i,dy:o.dy??22,s0:o.s0??1,base:el.style.transform||''}))}
// U(selector, time, seconds): a hand-drawn underline draws itself under that element.
// O(selector, time, seconds): a hand-drawn circle draws itself round it.
function mark(kind,sel,t,d){const p=document.createElementNS('http://www.w3.org/2000/svg','path');cur.el.querySelector('svg.ov').appendChild(p);strokes.push({el:p,kind,sel,sc:cur.el,t,d,len:1})}
const U=(sel,t,d=.45)=>mark('u',sel,t,d), O=(sel,t,d=.6)=>mark('o',sel,t,d);
function C(fn){const s=cur;custom.push(t=>fn(t,s))}
function count(el,t,t0,dur,to){el.textContent=Math.round(to*eo((t-t0)/dur))}
const sweep=(id,t,t0)=>{$(id).style.backgroundSize=(100*eo((t-t0)/.6))+'% 78%'};

// ---------------- what happens, and when (times come from the voice) ----------------
scene('#s1',0,{{i recorded my voice}}-0.1);
A('#hl',0.1,{dy:30}); A('#credit',0.7,{dy:10}); U('#hl span:last-child',{{nobody edited this video|2}}+0.25,.5);

scene('#s2',{{i recorded my voice}}-0.1,{{every word on screen}}-0.1);
A('#h1',{{i recorded my voice}},{dy:22}); A('#h2',{{typed one sentence}},{dy:22}); A('#h3',{{built the rest}}-0.45,{dy:22});
A('#card',{{typed one sentence}}+0.15,{dy:40,s0:1.04}); A('#cardtag',{{typed one sentence}}+0.7,{dy:8}); A('#note',{{built the rest}}-0.1,{dy:12});
C(t=>sweep('#m1',t,{{typed one sentence|2}}+0.2));

scene('#s3',{{every word on screen}}-0.1,{{the camera moves}}-0.1);
$$('#s3 .wd').forEach(el=>items.push({el,t0:+el.dataset.t,dy:26,s0:1,base:''}));
A('#s3tag',{{every word on screen lands on the word i say|10}}+0.6,{dy:8});

scene('#s4',{{the camera moves}}-0.1,{{six scenes}}-0.1);
A('#c1',{{the camera moves}},{dy:24}); A('#c2',{{and the underlines}},{dy:24}); U('#c2u',{{draw themselves}},.7);

scene('#s5',{{six scenes}}-0.1,{{now it's your turn}}-0.1);
A('#n1,#n1l',{{six scenes}},{dy:26}); A('#n2,#n2l',{{five camera moves}},{dy:26}); A('#n3,#n3l',{{not one cut}},{dy:26});
C(t=>{count($('#n1'),t,{{six scenes}},.5,6); count($('#n2'),t,{{five camera moves}},.5,5)});
O('#n3',{{made by hand}}+0.1,.6);

scene('#s6',{{now it's your turn}}-0.1,D+1);
A('#y0',{{now it's your turn}},{dy:26}); A('#y1',{{change the headline}},{dy:22}); A('#y2',{{pick your own}},{dy:22}); A('#y3',{{render it again}}-0.2,{dy:22});
U('#y3u',{{render it again|3}}+0.15,.4); A('#y4',{{render it again|3}}+0.8,{dy:8});

// ---------------- layout that depends on the words (so a new headline still fits and is still underlined) ----------------
const hl=$('#hl'); hl.innerHTML=hl.textContent.trim().split(/\s+/).map(w=>'<span>'+w.replace(/&/g,'&amp;').replace(/</g,'&lt;')+'</span>').join(' ');
function box(el,sc){let x=0,y=0,e=el;while(e&&e!==sc){x+=e.offsetLeft;y+=e.offsetTop;e=e.offsetParent}return {x,y,w:el.offsetWidth,h:el.offsetHeight}}
function layout(){
  const shown=scenes.map(s=>s.el.style.display); scenes.forEach(s=>s.el.style.display='block');
  let fs=170; hl.style.fontSize=fs+'px'; while(hl.offsetWidth>1600&&fs>56){fs-=4;hl.style.fontSize=fs+'px'}
  for(const k of strokes){const target=$(k.sel); if(!target)continue; const b=box(target,k.sc);let d;
    if(k.kind==='u'){const y=b.y+b.h*.97,x0=b.x-6,x1=b.x+b.w+8,w=x1-x0;
      d=`M${x0} ${y} C${x0+w*.22} ${y-8} ${x0+w*.46} ${y+9} ${x0+w*.7} ${y-1} S${x1-w*.06} ${y+4} ${x1} ${y-4}`}
    else{const cx=b.x+b.w/2,cy=b.y+b.h*.52,rx=b.w*.5+46,ry=b.h*.43;
      d=`M${cx-rx*.95} ${cy+ry*.1} C${cx-rx*1.05} ${cy-ry*.9} ${cx-rx*.2} ${cy-ry*1.15} ${cx+rx*.3} ${cy-ry*1.05} C${cx+rx} ${cy-ry*.95} ${cx+rx*1.2} ${cy-ry*.1} ${cx+rx} ${cy+ry*.45} C${cx+rx*.8} ${cy+ry*1.1} ${cx-rx*.2} ${cy+ry*1.15} ${cx-rx*.7} ${cy+ry*.9} C${cx-rx*1.1} ${cy+ry*.65} ${cx-rx*1.15} ${cy-ry*.2} ${cx-rx*.8} ${cy-ry*.55}`}
    k.el.setAttribute('d',d); k.len=k.el.getTotalLength()}
  scenes.forEach((s,i)=>s.el.style.display=shown[i]);
}
const FONTS=['100px KitDisplay','italic 100px KitDisplay','500 30px KitText','700 64px KitHand']; let fontsIn=false;
FONTS.forEach(f=>document.fonts.load(f)); document.fonts.ready.then(layout);

// ---------------- drawing one moment of the video ----------------
function cam(t){
  let i=0; while(i+1<scenes.length&&scenes[i+1].t0-PRE<=t)i++;
  const b=scenes[i],a=scenes[Math.max(0,i-1)],p=i?q5((t-(b.t0-PRE))/MOVE):1;
  return {x:a.ox+(b.ox-a.ox)*p,y:a.oy+(b.oy-a.oy)*p,z:1-.14*Math.sin(Math.PI*p)};
}
function renderAt(t){
  if(!fontsIn){fontsIn=FONTS.every(f=>document.fonts.check(f)); layout()}
  for(const s of scenes){s.el.style.display=(t>=s.t0-1.5&&t<s.t1+1.5)?'block':'none'}
  // one camera over one canvas: it glides to the next scene, pulls back a little on the way, and is blurred by its own speed
  const c=cam(t),c2=cam(t+1/60),z=c.z,w=$('#world');
  w.style.transform=`translate(960px,540px) scale(${z}) translate(${-960-c.x}px,${-540-c.y}px)`;
  const bx=Math.min(60,Math.abs(c2.x-c.x)*z*.42),by=Math.min(60,Math.abs(c2.y-c.y)*z*.42);
  if(bx+by>.6){$('#mbg').setAttribute('stdDeviation',bx.toFixed(1)+' '+by.toFixed(1));w.style.filter='url(#mb)'}else w.style.filter='none';
  for(const it of items){
    const x=t-it.t0; if(x<=0){it.el.style.opacity=0;continue}
    const p=eo(x/0.55);
    it.el.style.opacity=cl(x/0.3);
    it.el.style.transform=`translateY(${(1-p)*it.dy}px) scale(${it.s0+(1-it.s0)*p}) ${it.base}`;
  }
  for(const k of strokes){const p=eo((t-k.t)/k.d);k.el.style.opacity=p>0?1:0;k.el.style.strokeDasharray=k.len;k.el.style.strokeDashoffset=k.len*(1-p)}
  for(const c of custom)c(t);
}
window.renderAt=renderAt;
const tl=gsap.timeline({paused:true});const drv={};Object.defineProperty(drv,'t',{set(v){renderAt(v)},get(){return 0}});
tl.fromTo(drv,{t:0},{t:D,duration:D,ease:'none',immediateRender:false},0);
window.__timelines=window.__timelines||{};window.__timelines["main"]=tl;renderAt(0);
</script>
</body></html>
