import type {BoardItem} from './data.ts'
import {esc,day} from './view.ts'
import {ASSETS} from './generated.ts'
const hourOf=(value='')=>{const m=value.match(/(\d{1,2}):(\d{2})/);return m?Number(m[1])+Number(m[2])/60:NaN}

export function home(boards:Record<string,BoardItem[]>){
 const worship=boards.worship??[]
 return {
  glass:'/glass.webp?v='+ASSETS['/glass.webp'].version,
  marks:worship.map(w=>({w,h:hourOf(w.fields.time)})).filter(x=>x.h>=5&&x.h<=21).map(({w,h})=>`<button type="button" class="mark" style="--t:${(h-5)/16}" data-hour="${h}" data-name="${esc(w.title)}" data-day="${esc(w.fields.day)}" data-time="${esc(w.fields.time)}" data-place="${esc(w.fields.place)}"><b>${esc(w.fields.time)}</b><span>${esc(w.title)}</span></button>`).join(''),
  worship:worship.map((w,i)=>`<li style="--i:${i}"><div class="arch"><b>${esc(w.fields.time)}</b><span>${esc(w.fields.day)}</span></div><h3>${esc(w.title)}</h3><p>${esc(w.excerpt)}</p><span>${esc(w.fields.place)}</span></li>`).join(''),
  first:(boards.first??[]).map(s=>`<li><h3>${esc(s.title)}</h3><p>${esc(s.excerpt)}</p></li>`).join(''),
  sermons:(boards.sermons??[]).map(s=>{const url="/sermons/"+esc(s.slug),title=esc(s.title);return `<li><span>${esc(day(s.fields.date))}</span><div><h3>${url?`<a href="${url}">${title}</a>`:title}</h3><p>${esc(s.excerpt)}</p></div><span>${esc(s.fields.verse)}<br>${esc(s.fields.speaker)}</span></li>`}).join(''),
  homeGroups:(boards.groups??[]).map(g=>`<li><h3>${esc(g.title)}</h3><p>${esc(g.excerpt)}</p><span>${esc(g.fields.when)}</span><span>${esc(g.fields.who)}</span></li>`).join(''),
  homeNews:(boards.news??[]).map(n=>`<li><b>${esc(day(n.fields.date))}</b><h3><a href="/news/${esc(n.slug)}">${esc(n.title)}</a></h3><p>${esc(n.excerpt)}</p></li>`).join(''),
 }
}
