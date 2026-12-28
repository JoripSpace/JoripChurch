export const VERT=`#version 300 es
void main(){gl_Position=vec4(vec2(gl_VertexID&1,gl_VertexID>>1)*4.-1.,0,1);}`
// 예배당 안쪽을 광선으로 그린다. 바닥과 의자, 벽의 한 점에서 해 쪽으로 선을 그어 창에 닿으면 그 유리의 색이 된다.
export const FRAG=`#version 300 es
precision highp float;
uniform vec2 uSize;uniform vec3 uSun;uniform vec3 uTint;uniform float uDay,uNight,uShift,uLiftY,uZoom,uTilt,uSway;uniform sampler2D uGlass;out vec4 o;
const float SX=6.4,TOP=14.5,BACK=17.;
float hash(vec2 p){return fract(sin(dot(p,vec2(12.9898,78.233)))*43758.5453);}
float noise(vec2 p){vec2 i=floor(p),f=fract(p);f=f*f*(3.-2.*f);return mix(mix(hash(i),hash(i+vec2(1,0)),f.x),mix(hash(i+vec2(0,1)),hash(i+1.),f.x),f.y);}
// 뾰족창 하나까지의 거리 (안쪽이 음수)
float lancet(vec2 p,float c,float hw,float spring){p.x=abs(p.x-c);float side=p.x-hw,base=2.35-p.y,arch=length(vec2(p.x+hw,max(0.,p.y-spring)))-2.*hw;return max(max(side,base),arch);}
float opening(vec2 p){return min(lancet(p,0.,1.5,7.5),min(lancet(p,-3.45,1.12,6.6),lancet(p,3.45,1.12,6.6)));}
vec3 pane(vec2 p,float lod){vec3 g=textureLod(uGlass,vec2((p.x+5.)/10.,(10.4-p.y)/8.4),lod).rgb;return g*g;}
vec3 glass(vec2 p,float lod,float soft){return pane(p,lod)*(1.-smoothstep(-soft,soft*.4,opening(p)));}
// 의자: 줄마다 등받이 한 장
bool bench(float x){x=abs(x);return x>1.6&&x<5.7;}
vec3 sunAt(vec3 p,float lod){
 if(uSun.y<=0.||uSun.z>=0.)return vec3(0);
 float t=-p.z/uSun.z;vec3 h=p+uSun*t;
 if(h.y>10.6||h.y<2.)return vec3(0);
 for(int i=0;i<2;i++){float z=floor((p.z-.02)/1.55-float(i))*1.55;if(z<4.||z>15.||z>=p.z-.03)continue;vec3 q=p+uSun*((z-p.z)/uSun.z);if(q.y<1.&&bench(q.x))return vec3(0);}
 return glass(h.xy,lod,.05+t*.006);
}
vec3 lampAt(vec3 p){float l=0.;for(int i=0;i<3;i++){for(int s=-1;s<=1;s+=2){vec3 d=vec3(float(s)*4.3,5.4,3.5+float(i)*4.2)-p;l+=1./(1.+dot(d,d)*.34);}}return vec3(1.,.62,.3)*l;}
void main(){
 vec2 uv=(gl_FragCoord.xy-.5*uSize)/uSize.y;
 vec3 ro=vec3(uSway,3.05,15.8),rd=normalize(vec3((uv.x-uShift)*uZoom,(uv.y-uLiftY)*uZoom+uTilt,-1.12));
 // 방: 바닥, 천장, 두 벽, 정면
 float t=-ro.z/rd.z;int id=0;
 float tf=rd.y<0.?-ro.y/rd.y:1e9,tc=rd.y>0.?(TOP-ro.y)/rd.y:1e9,tw=(SX-sign(rd.x)*ro.x)/max(abs(rd.x),1e-5);
 if(tf<t){t=tf;id=1;}if(tc<t){t=tc;id=2;}if(tw<t){t=tw;id=3;}
 // 의자 등받이와 윗면
 for(int i=2;i<10;i++){float z=float(i)*1.55;float a=(z+.09-ro.z)/rd.z;vec3 q=ro+rd*a;if(a>0.&&a<t&&q.y>.12&&q.y<1.&&bench(q.x)){t=a;id=4;}if(rd.y<0.){float b=(1.-ro.y)/rd.y;q=ro+rd*b;if(b>0.&&b<t&&q.z<z+.09&&q.z>z-.05&&bench(q.x)){t=b;id=5;}}}
 // 제대
 {float a=(1.9-ro.z)/rd.z;vec3 q=ro+rd*a;if(a<t&&abs(q.x)<1.5&&q.y<1.15&&q.y>.0){t=a;id=6;}if(rd.y<0.){float b=(1.15-ro.y)/rd.y;q=ro+rd*b;if(b<t&&q.z<1.9&&q.z>.9&&abs(q.x)<1.5){t=b;id=7;}}}
 vec3 p=ro+rd*t,n=vec3(0,0,1),base=vec3(.60,.56,.52);float open=1.;
 if(id==1){n=vec3(0,1,0);vec2 c=p.xz/1.1;vec2 e=abs(fract(c)-.5);float line=smoothstep(.5,.485,max(e.x,e.y));base=vec3(.50,.46,.43)*(.86+.2*hash(floor(c)))*mix(.55,1.,line);if(abs(p.x)<1.25)base=mix(base,vec3(.42,.09,.10),.75);}
 else if(id==2){n=vec3(0,-1,0);base=vec3(.20,.14,.10)*(.6+.4*step(.16,abs(fract(p.z/2.2)-.5)));}
 else if(id==3){n=vec3(-sign(p.x),0,0);float rib=abs(fract(p.z/3.1)-.5);base*=.72+.28*smoothstep(.36,.42,rib);vec2 c=vec2(p.z/1.3+.5*floor(p.y/.65),p.y/.65);base*=.93+.1*hash(floor(c));}
 else if(id==4||id==5){n=id==4?vec3(0,0,1):vec3(0,1,0);base=vec3(.40,.22,.12)*(.75+.35*noise(vec2(p.x*1.2,p.y*26.)))*(id==5?1.5:1.);if(id==4)base*=.55+.45*smoothstep(.0,.05,min(abs(fract(abs(p.x)*.92)-.5),1.-p.y));}
 else if(id>=6){n=id==6?vec3(0,0,1):vec3(0,1,0);base=vec3(.86,.84,.80);}
 else {float d=opening(p.xy);vec2 c=vec2(p.x/1.3+.5*floor(p.y/.65),p.y/.65);base*=(.9+.13*hash(floor(c)))*mix(.55,1.,smoothstep(.0,.32,d));base*=1.+.35*(1.-smoothstep(.0,.1,abs(d-.3)));}
 vec3 sun=uTint*uDay;
 // 온 방에 번지는 창빛
 float near=1./(1.+.05*dot(p-vec3(0,6.4,0),p-vec3(0,6.4,0)));
 float ao=.5+.5*min(1.,min(p.y,SX-abs(p.x))*.6+.12);
 vec3 fill=(vec3(.20,.24,.42)*.32+sun*vec3(.55,.36,.40)*.34)*(.16+near*1.5)*ao;
 fill+=lampAt(p)*uNight*.5*ao+vec3(.10,.10,.16)*.10;
 vec3 col=base*fill;
 float face=max(0.,dot(n,uSun));
 if(id!=0)col+=base*sunAt(p,1.)*sun*face*24.;
 // 반들거리는 바닥에 비친 창
 if(id==1||id==5||id==7){vec3 r=reflect(rd,n);r.x+=(noise(p.xz*7.)-.5)*.035;float a=-p.z/r.z;vec3 h=p+r*a;float fr=.05+.5*pow(1.-max(0.,-dot(rd,n)),4.);if(r.z<0.&&h.y<11.)col+=glass(h.xy,3.4,.35)*(sun*1.5+vec3(.05,.07,.16)*uNight)*fr*(id==1?1.:.5);}
 // 창: 유리 너머의 해
 if(id==0){float d=opening(p.xy),w=fwidth(d);float in_=1.-smoothstep(-w,w,d);vec3 s=ro+vec3(uSun.x*.75,uSun.y*.75,uSun.z)*(-ro.z/uSun.z);float g=exp(-dot(p.xy-s.xy,p.xy-s.xy)*.09);
  vec3 lit=pane(p.xy,0.)*(sun*(1.15+g*2.6)+vec3(.05,.08,.2)*(.35+uNight)+vec3(.5,.28,.12)*uNight*.10);col=mix(col,lit,in_);}
 // 공기에 뜬 빛줄기
 vec3 beam=vec3(0);float jit=hash(gl_FragCoord.xy);
 if(uDay>.01)for(int i=0;i<18;i++){float a=(float(i)+jit)/18.*t;vec3 q=ro+rd*a;float b=-q.z/uSun.z;vec3 h=q+uSun*b;if(h.y<10.4&&h.y>2.3&&q.z>0.)beam+=glass(h.xy,4.3,.25)*exp(-b*.045);}
 col+=beam*sun*t*.0088;
 // 등불
 if(uNight>.01)for(int i=0;i<3;i++)for(int s=-1;s<=1;s+=2){vec3 L=vec3(float(s)*4.3,5.4,3.5+float(i)*4.2)-ro;float a=dot(L,rd);if(a>0.&&a<t){float q=length(L-rd*a);col+=vec3(1.,.66,.32)*uNight*(.9*smoothstep(.20,.13,q)+.028/(q*q+.05));}
  float rod=abs((ro+rd*((L.z)/rd.z)).x-(L.x+ro.x));vec3 q2=ro+rd*(L.z/rd.z);if(L.z/rd.z<t&&q2.y>5.6&&rod<.018)col*=.4;}
 vec2 v=uv*vec2(uSize.y/uSize.x,1.);col*=1.-dot(v,v)*.55;
 col=1.-exp(-col*1.5);col=pow(col,vec3(1./1.95));
 o=vec4(col+(jit-.5)/160.,1);
}`
