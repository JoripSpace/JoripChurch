import {FRAG,VERT} from './shader.js'

const $=s=>document.querySelector(s),calm=matchMedia('(prefers-reduced-motion:reduce)').matches
const hero=$('#hero'),canvas=$('#scene'),sky=$('#sky'),knob=$('#sun'),caption=$('#now'),marks=[...document.querySelectorAll('.mark')]
const FROM=5,TO=21,clamp=(v,a,b)=>Math.max(a,Math.min(b,v)),mix=(a,b,t)=>a+(b-a)*t,smooth=(a,b,v)=>{const t=clamp((v-a)/(b-a),0,1);return t*t*(3-2*t)}
// 시각에 따른 햇빛의 색
const TINT=[[5,.42,.40,.95],[6.5,1,.55,.62],[8,1.05,.84,.66],[11,1.08,1,.90],[14.5,1.1,.94,.72],[17,1.2,.66,.34],[18.3,1.1,.36,.28],[19,.4,.34,.8],[21,.3,.32,.8]]
const tint=h=>{const i=clamp(TINT.findIndex(t=>t[0]>=h),1,TINT.length-1),a=TINT[i-1],b=TINT[i],t=clamp((h-a[0])/(b[0]-a[0]),0,1);return [1,2,3].map(k=>mix(a[k],b[k],t))}
function sunFor(h){
 const s=clamp((h-5.2)/13.4,0,1),az=mix(-.92,.92,s),el=.20+.46*Math.sin(Math.PI*s)
 return {dir:[Math.sin(az)*Math.cos(el),Math.sin(el),-Math.cos(az)*Math.cos(el)],day:smooth(4.6,7.4,h)*(1-smooth(17.4,19.1,h)),night:Math.max(1-smooth(5,6.6,h),smooth(17.6,19.2,h))}
}

let hour=calm?11:5.2,goal=11,held=false,moved=false,sway=0,swayTo=0,paint=()=>{},sharpen=()=>{}
function label(){
 const near=marks.map(m=>[Math.abs(m.dataset.hour-hour),m]).sort((a,b)=>a[0]-b[0])[0],hit=near&&near[0]<.7?near[1]:null
 marks.forEach(m=>m.classList.toggle('on',m===hit))
 const text=hit?`${hit.dataset.day} ${hit.dataset.time} ${hit.dataset.name}`:`${Math.floor(hour)<12?'오전':'오후'} ${(Math.floor(hour)+11)%12+1}시`
 if(caption.textContent!==text)caption.textContent=text
 knob.setAttribute('aria-valuenow',hour.toFixed(1));knob.setAttribute('aria-valuetext',text)
 const t=(hour-FROM)/(TO-FROM);knob.style.setProperty('--t',t);hero.style.setProperty('--glow',`rgb(${tint(hour).map(v=>Math.min(255,Math.round(v*235))).join(' ')})`);hero.classList.toggle('night',hour<6||hour>18.6)
}

let last=0,running=false,seen=true
function frame(now){
 const d=Math.max(0,Math.min(.05,(now-last)/1000||.016));last=now
 hour+=(goal-hour)*(1-Math.exp(-d*(held?16:moved?4:1.25)));sway+=(swayTo-sway)*(1-Math.exp(-d*4))
 if(Math.abs(goal-hour)<.004)hour=goal
 label();paint()
 if(seen&&!document.hidden&&(hour!==goal||Math.abs(swayTo-sway)>.004))requestAnimationFrame(frame);else{running=false;sharpen()}
}
const wake=()=>{if(running||!seen)return;running=true;last=performance.now();requestAnimationFrame(frame)}
const go=(h,quick)=>{moved=true;goal=clamp(h,FROM,TO);if(calm||quick)hour=goal;wake()}

// 해를 끌거나 예배당 아무 곳이나 가로로 끌면 시각이 바뀐다.
const at=e=>{const r=sky.getBoundingClientRect();return FROM+(e.clientX-r.left)/r.width*(TO-FROM)}
let grip=null
hero.addEventListener('pointerdown',e=>{if(e.target.closest('a,.mark')||(e.pointerType==='mouse'&&e.button))return;const direct=e.target.closest('.sky');grip={x:e.clientX,hour:goal,direct};held=true;if(direct)go(at(e));hero.classList.add('grab')})
addEventListener('pointermove',e=>{
 if(grip){go(grip.direct?at(e):grip.hour+(e.clientX-grip.x)/innerWidth*13);return}
 if(e.pointerType==='mouse'&&seen&&!calm){swayTo=(e.clientX/innerWidth-.5)*1.1;wake()}
})
const release=()=>{if(!grip)return;grip=null;held=false;hero.classList.remove('grab');const near=marks.find(m=>Math.abs(m.dataset.hour-goal)<.45);if(near)go(Number(near.dataset.hour))}
addEventListener('pointerup',release);addEventListener('pointercancel',release)
marks.forEach(m=>m.addEventListener('click',()=>go(Number(m.dataset.hour))))
knob.addEventListener('keydown',e=>{const step={ArrowLeft:-.5,ArrowDown:-.5,ArrowRight:.5,ArrowUp:.5}[e.key];if(step){e.preventDefault();go(goal+step)}})

function start(){
 const gl=canvas.getContext('webgl2',{alpha:false,antialias:false,powerPreference:'low-power'});if(!gl)throw new Error('WebGL2를 쓸 수 없습니다')
 const p=gl.createProgram()
 for(const [type,src] of [[gl.VERTEX_SHADER,VERT],[gl.FRAGMENT_SHADER,FRAG]]){const s=gl.createShader(type);gl.shaderSource(s,src);gl.compileShader(s);if(!gl.getShaderParameter(s,gl.COMPILE_STATUS))throw new Error(gl.getShaderInfoLog(s));gl.attachShader(p,s)}
 gl.linkProgram(p);if(!gl.getProgramParameter(p,gl.LINK_STATUS))throw new Error(gl.getProgramInfoLog(p))
 gl.useProgram(p);gl.bindVertexArray(gl.createVertexArray())
 const u=n=>gl.getUniformLocation(p,n),U=Object.fromEntries(['uSize','uSun','uTint','uDay','uNight','uShift','uLiftY','uZoom','uTilt','uSway'].map(n=>[n,u(n)]))
 // 움직이는 동안은 가볍게, 멈추면 화면 해상도 그대로 한 번 더 그린다.
 const MOVING=1.7e6,RESTING=5e6
 let W=1,H=1,ready=false,scale=1,slow=0,before=0
 const size=rest=>{const dpr=Math.min(window.devicePixelRatio||1,2),k=rest?Math.min(dpr,Math.sqrt(RESTING/(W*H))):Math.min(dpr,1.5,Math.sqrt(MOVING/(W*H)))*scale,w=Math.round(W*k),h=Math.round(H*k);if(canvas.width!==w||canvas.height!==h){canvas.width=w;canvas.height=h}}
 const render=()=>{
  if(!ready)return
  const now=performance.now();if(running&&now-before>34&&now-before<200)slow++;else slow=Math.max(0,slow-1);before=now
  if(slow>14&&scale>.6){scale*=.82;slow=0}
  size(!running)
  const s=sunFor(hour),tall=W<H
  gl.viewport(0,0,canvas.width,canvas.height)
  gl.uniform2f(U.uSize,canvas.width,canvas.height);gl.uniform3fv(U.uSun,s.dir);gl.uniform3fv(U.uTint,tint(hour));gl.uniform1f(U.uDay,s.day);gl.uniform1f(U.uNight,s.night)
  gl.uniform1f(U.uShift,tall?0:Math.min(.26,(W/H-1)*.4));gl.uniform1f(U.uLiftY,tall?.13:.02);gl.uniform1f(U.uZoom,tall?Math.max(1,.86/(W/H)):1);gl.uniform1f(U.uTilt,.115);gl.uniform1f(U.uSway,sway)
  gl.drawArrays(gl.TRIANGLES,0,3)
 }
 paint=render;sharpen=render
 const image=new Image();image.onload=()=>{
  gl.bindTexture(gl.TEXTURE_2D,gl.createTexture());gl.texImage2D(gl.TEXTURE_2D,0,gl.RGBA,gl.RGBA,gl.UNSIGNED_BYTE,image);gl.generateMipmap(gl.TEXTURE_2D)
  gl.texParameteri(gl.TEXTURE_2D,gl.TEXTURE_MIN_FILTER,gl.LINEAR_MIPMAP_LINEAR);gl.texParameteri(gl.TEXTURE_2D,gl.TEXTURE_WRAP_S,gl.CLAMP_TO_EDGE);gl.texParameteri(gl.TEXTURE_2D,gl.TEXTURE_WRAP_T,gl.CLAMP_TO_EDGE)
  ready=true;canvas.classList.add('on');paint();wake()
 };image.src=canvas.dataset.glass
 new ResizeObserver(()=>{const r=hero.getBoundingClientRect();W=r.width;H=r.height;paint()}).observe(hero)
 canvas.addEventListener('webglcontextlost',e=>{e.preventDefault();hero.classList.add('still')})
}
try{start()}catch(error){console.error(error);hero.classList.add('still')}
new IntersectionObserver(([e])=>{seen=e.isIntersecting;if(seen)wake()}).observe(hero)
document.addEventListener('visibilitychange',wake)
label();wake()
