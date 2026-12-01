import {endpoint,publishableKey} from './database.mjs';
const allowed=new Set(['editorial_members','departments','books','editions','chapters','chapter_revisions','editorial_reviews','sources','chapter_sources','assessments']);
export function createStudioClient(fetcher=fetch){
 let token=null,user=null;
 async function request(path,{method='GET',body,prefer}={}){
  const headers={apikey:publishableKey,Accept:'application/json'};
  if(token)headers.Authorization='Bearer '+token;
  if(body!==undefined)headers['Content-Type']='application/json';
  if(prefer)headers.Prefer=prefer;
  const r=await fetcher(endpoint+path,{method,headers,body:body===undefined?undefined:JSON.stringify(body),cache:'no-store',signal:AbortSignal.timeout(15000)});
  if(!r.ok){if(r.status===401&&token){token=null;user=null}let detail='';try{const j=await r.json();detail=typeof j.message==='string'?j.message.slice(0,250):''}catch{}throw Error((r.status===401?'Sign-in expired or invalid.': 'Request failed ('+r.status+').')+(detail?' '+detail:''))}
  if(r.status===204)return null;return r.json();
 }
 function path(table,params={}){if(!allowed.has(table))throw Error('Unknown editorial resource');return '/rest/v1/'+table+'?'+new URLSearchParams(params)}
 async function signIn(email,password){token=null;user=null;const s=await request('/auth/v1/token?grant_type=password',{method:'POST',body:{email,password}});if(typeof s.access_token!=='string'||!s.user?.id)throw Error('Invalid session');token=s.access_token;user=s.user.id;try{const rows=await read('editorial_members',{select:'user_id,role',user_id:'eq.'+user});const role=rows[0]?.role;if(!['editor','publisher'].includes(role))throw Error('This account is not authorized for editorial work.');return {id:user,role}}catch(e){await signOut();throw e}}
 async function signOut(){try{if(token)await request('/auth/v1/logout?scope=local',{method:'POST'})}catch{}finally{token=null;user=null}}
 async function read(table,params={}){if(!token)throw Error('Sign in first');const rows=[];for(let offset=0;offset<10000;offset+=100){const batch=await request(path(table,{...params,limit:'100',offset:String(offset)}));if(!Array.isArray(batch))throw Error('Invalid response');rows.push(...batch);if(batch.length<100)return rows}throw Error('Studio collection limit reached')}
 async function insert(table,body){if(!token)throw Error('Sign in first');const rows=await request(path(table),{method:'POST',body,prefer:'return=representation'});if(!Array.isArray(rows)||rows.length!==1)throw Error('Insert not confirmed');return rows[0]}
 async function patch(table,id,body){if(!token)throw Error('Sign in first');const rows=await request(path(table,{id:'eq.'+id}),{method:'PATCH',body,prefer:'return=representation'});if(!Array.isArray(rows)||rows.length!==1)throw Error('Update not authorized or row no longer exists');return rows[0]}
 async function remove(table,filters){
  if(!token)throw Error('Sign in first');
  const fields=table==='assessments'?['id','chapter_id']:table==='chapter_sources'?['chapter_id','source_id']:null;
  if(!fields||Object.keys(filters).length!==fields.length||fields.some(k=>typeof filters[k]!=='string'||!filters[k]))throw Error('A single resource and its chapter must be specified');
  const params=Object.fromEntries(fields.map(k=>[k,'eq.'+filters[k]]));
  const rows=await request(path(table,params),{method:'DELETE',prefer:'return=representation'});
  if(!Array.isArray(rows)||rows.length!==1)throw Error('Removal not authorized or record no longer exists');
  return rows[0];
 }
 return {signIn,signOut,read,insert,patch,remove};
}
export function editable(e){return !!e&&!e.is_public&&e.review_status==='ai-assisted-draft'}
export function editionActions(e,role){if(!e)return [];if(e.is_public)return role==='publisher'?['unpublish']:[];if(e.review_status==='ai-assisted-draft')return ['submit'];if(e.review_status==='in-review'&&role==='publisher')return ['return','approve'];if(e.review_status==='reviewed'&&role==='publisher')return ['republish'];return []}

export function referenceUrl(raw){const s=raw.trim();if(!s)return null;const u=new URL(s);if(u.protocol!=='https:'||u.username||u.password)throw Error('Use a valid HTTPS reference URL without credentials');return u.href}
