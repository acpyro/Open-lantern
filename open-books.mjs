import {resources,findResources} from './open-resources.mjs';
const $=id=>document.getElementById(id),el=(tag,text)=>{const e=document.createElement(tag);e.textContent=text;return e};
for(const s of [...new Set(resources.map(r=>r.subject))].sort())$('resource-subject').append(el('option',s));
function render(){const rows=findResources($('resource-query').value,$('resource-subject').value,$('resource-kind').value);$('resource-count').textContent=rows.length+' resources';$('resource-results').replaceChildren();for(const r of rows){const card=el('article','');card.className='card';const a=el('a',r.kind==='Textbook'?'Read at original publisher →':'Browse collection →');a.href=r.url;card.append(el('small',r.kind+' · '+r.subject),el('h2',r.title),el('p',r.provider),el('p',r.rights),a);$('resource-results').append(card)}}
$('resource-query').addEventListener('input',render);$('resource-subject').addEventListener('change',render);$('resource-kind').addEventListener('change',render);render();
