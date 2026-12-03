// This publishable key identifies the project; it is not a secret. RLS restricts access.
export const endpoint="https://qxysjwivdnqbeqduzaal.supabase.co";
export const publishableKey="sb_publishable_RquXjAhdoVtyw77dhDKhsw_egMHWLE3";
const fields={departments:'id,name',books:'id,department_id,title',editions:'id,book_id,version,review_status,is_public',chapters:'id,edition_id,position,title,body',assessments:'id,chapter_id,prompt,answer,explanation',chapter_sources:'chapter_id,source_id',sources:'id,title,url'};
const order={chapter_sources:'chapter_id.asc,source_id.asc'};
export async function readTable(table,fetcher=fetch){
 if(!Object.hasOwn(fields,table))throw Error('Unknown catalog table');
 const rows=[];const limit=100;
 for(let offset=0;offset<10000;offset+=limit){
  const u=new URL(endpoint+'/rest/v1/'+table);u.searchParams.set('select',fields[table]);u.searchParams.set('order',order[table]??'id.asc');u.searchParams.set('limit',String(limit));u.searchParams.set('offset',String(offset));if(table==='editions')u.searchParams.set('is_public','eq.true');
  const r=await fetcher(u,{headers:{apikey:publishableKey,Accept:'application/json'},cache:'no-store',signal:AbortSignal.timeout(12000)});
  if(!r.ok)throw Error('Catalog request failed ('+r.status+')');
  const batch=await r.json();if(!Array.isArray(batch))throw Error('Invalid catalog response');
  rows.push(...batch);if(batch.length<limit)return rows;
 }throw Error('Catalog exceeds current reader limit');
}
export function safeSource(url){try{const u=new URL(url);return u.protocol==='https:'?u.href:null}catch{return null}}
export function assembleCatalog(data){
 const map=rows=>new Map(rows.map(r=>[r.id,r]));
 const books=map(data.books),depts=map(data.departments),sources=map(data.sources),visible=data.editions.filter(e=>e.is_public===true&&books.has(e.book_id));
 const checks=new Map(),links=new Map(),chapters=new Map();
 for(const a of data.assessments){if(!checks.has(a.chapter_id))checks.set(a.chapter_id,[]);checks.get(a.chapter_id).push(a)}
 for(const l of data.chapter_sources){const s=sources.get(l.source_id);if(s&&safeSource(s.url)){if(!links.has(l.chapter_id))links.set(l.chapter_id,[]);links.get(l.chapter_id).push({title:s.title,url:safeSource(s.url)})}}
 for(const c of data.chapters){if(!chapters.has(c.edition_id))chapters.set(c.edition_id,[]);chapters.get(c.edition_id).push(c)}
 const statuses={'ai-assisted-draft':'AI-assisted draft — not independently reviewed','in-review':'Under editorial review — not yet approved','reviewed':'Marked reviewed by the editorial team'};
 return visible.map(e=>{const b=books.get(e.book_id),subject=depts.get(b.department_id)?.name??'General studies';return {id:e.id,title:b.title,subject,edition:e.version,reviewStatus:statuses[e.review_status]??'Review status unknown',chapters:(chapters.get(e.id)??[]).sort((a,b)=>a.position-b.position).map(c=>({id:c.id,number:c.position,title:c.title,subject,text:c.body,format:/^#{2,6} |^\x60{3}/m.test(c.body)?'markdown':'text',assessments:checks.get(c.id)??[],sources:links.get(c.id)??[]}))}}).filter(b=>b.chapters.length);
}
export async function loadCatalog(fetcher=fetch){const tables=Object.keys(fields);const data=await Promise.all(tables.map(t=>readTable(t,fetcher)));return assembleCatalog(Object.fromEntries(tables.map((t,i)=>[t,data[i]])))}
