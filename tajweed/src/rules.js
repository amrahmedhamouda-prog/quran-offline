import {annotateTokens,tokenize,HAFS_SAKT_SITES} from '../vendor/core.js';
export const GROUP={
 green:['idgham-bighunnah','iqlab','ikhfa-haqiqi','ghunnah-mushaddadah','ikhfa-shafawi','idgham-shafawi'],
 blue:['qalqalah-sughra','qalqalah-kubra'],
 violet:['madd-lazim-kalimi-muthaqqal','madd-lazim-kalimi-mukhaffaf','madd-lazim-harfi-muthaqqal','madd-lazim-harfi-mukhaffaf'],
 red:['madd-muttasil','madd-munfasil'],
 amber:['madd-arid-lissukun','madd-lin'], quiet:['silent','hamzat-wasl','lam-shamsiyyah']};
const order=['violet','red','amber','green','blue','quiet'];
const selected=Object.fromEntries(Object.entries(GROUP).flatMap(([color,rs])=>rs.map(r=>[r,color])));
export function verseRules(text,surah,ayah,heading=''){
 const parsed=tokenize(text), shift=heading?tokenize(heading).words.length:0, sites=HAFS_SAKT_SITES.filter(x=>x.surah===surah&&x.ayah===ayah).map(x=>x.afterWord-shift);
 if(sites.some(x=>x<0||x>=parsed.words.length))throw Error('SAKT_SITE_OUT_OF_RANGE');
 const all=annotateTokens(parsed,{mode:'stop',startFresh:true,saktAfterWord:sites});
 const letters=parsed.words.flatMap(w=>w.letters); const clusters=[];
 for(const l of letters){
   const hits=all.filter(x=>x.range[0]<l.end&&x.range[1]>l.start);
   if(hits.some(x=>x.confidence==='flagged'))continue;
   const kind=order.find(k=>hits.some(x=>selected[x.rule]===k));
   if(kind)clusters.push({kind,start:l.start,end:l.end,rules:hits.filter(x=>selected[x.rule]===kind).map(x=>x.rule)});
 }
 return {all,clusters};
}
