import type {SiteData} from './data.ts'
import {ASSETS} from './generated.ts'

export const esc=(value:string)=>String(value||'').replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;')
const lines=(value='')=>value.split('\n').map(line=>line.trim()).filter(Boolean)
const web=(value='')=>/^https?:\/\//.test(value)?value:''
const hourOf=(value='')=>{const m=value.match(/(\d{1,2}):(\d{2})/);return m?Number(m[1])+Number(m[2])/60:NaN}
const day=(value='')=>{const m=value.match(/(\d{4})\D(\d{1,2})\D(\d{1,2})/);return m?`${Number(m[2])}월 ${Number(m[3])}일`:value}

export function view({boards,form}:SiteData){
 const info=boards.info?.[0],f=info?.fields??{},name=info?.title||'교회',phone=f.phone||''
 const worship=boards.worship??[],glass=`/glass.webp?v=${ASSETS['/glass.webp']?.version}`
 const slots:Record<string,string>={
  name:esc(name),phone:esc(phone),tel:esc(phone.replace(/[^\d+]/g,'')),address:esc(f.address),business:esc(f.business),pastor:esc(f.pastor),order:esc(f.order),glass,
  notice:esc(form?.description||''),tips:lines(f.notice).map(l=>`<li>${esc(l)}</li>`).join(''),
  marks:worship.map(w=>({w,h:hourOf(w.fields.time)})).filter(x=>x.h>=5&&x.h<=21).map(({w,h})=>`<button type="button" class="mark" style="--t:${(h-5)/16}" data-hour="${h}" data-name="${esc(w.title)}" data-day="${esc(w.fields.day)}" data-time="${esc(w.fields.time)}" data-place="${esc(w.fields.place)}"><b>${esc(w.fields.time)}</b><span>${esc(w.title)}</span></button>`).join(''),
  worship:worship.map((w,i)=>`<li style="--i:${i}"><div class="arch"><b>${esc(w.fields.time)}</b><span>${esc(w.fields.day)}</span></div><h3>${esc(w.title)}</h3><p>${esc(w.excerpt)}</p><span>${esc(w.fields.place)}</span></li>`).join(''),
  first:(boards.first??[]).map(s=>`<li><h3>${esc(s.title)}</h3><p>${esc(s.excerpt)}</p></li>`).join(''),
  sermons:(boards.sermons??[]).map(s=>{const url=web(s.fields.link),title=esc(s.title);return `<li><span>${esc(day(s.fields.date))}</span><div><h3>${url?`<a href="${esc(url)}" target="_blank" rel="noopener">${title}</a>`:title}</h3><p>${esc(s.excerpt)}</p></div><span>${esc(s.fields.verse)}<br>${esc(s.fields.speaker)}</span></li>`}).join(''),
  groups:(boards.groups??[]).map(g=>`<li><h3>${esc(g.title)}</h3><p>${esc(g.excerpt)}</p><span>${esc(g.fields.when)}</span><span>${esc(g.fields.who)}</span></li>`).join(''),
  news:(boards.news??[]).map(n=>`<li><b>${esc(day(n.fields.date))}</b><h3>${esc(n.title)}</h3><p>${esc(n.excerpt)}</p></li>`).join(''),
 }
 const schema={'@type':'Church',name,telephone:phone,address:f.address||'',description:info?.excerpt||''}
 return {slots,schema}
}
