export const TANZIL_SHA='18c719bb3ba26d32ef457f40dad77cd28c4c5a34156833e26a8e5fcfdd246fb1';
export function parseTanzil(string){
 const map=new Map();let n=0;
 for(const row of string.split(/\r?\n/)){
   if(!row||row.startsWith('#'))continue;
   const m=/^(\d+)\|(\d+)\|([^|]+)$/.exec(row);if(!m)throw Error('INVALID_VERSE');
   const k=+m[1],a=+m[2];if(!map.has(k))map.set(k,[]);const list=map.get(k);
   if(a!==list.length+1)throw Error('VERSE_GAP');list.push(m[3]);n++;
 }
 if(n!==6236||map.size!==114||Array.from({length:114},(_,i)=>i+1).some(s=>!map.has(s)))throw Error('INVALID_COUNTS');
 return map;
}
export function ayahParts(map,surah,ayah){
 const exact=map.get(surah)?.[ayah-1];if(typeof exact!=='string')throw Error('MISSING_VERSE');
 if(ayah!==1||surah===1||surah===9)return {exact,ayah:exact,heading:'',offset:0};
 const base=map.get(1)[0], shaddah=String.fromCodePoint(0x651);
 // The exact Tanzil 1.1 export has two basmala spellings here; both are retained as published.
 const allowed=surah===95||surah===97?base[0]+shaddah+base.slice(1):base;
 const split=allowed.length+1;if(!exact.startsWith(allowed+' '))throw Error('UNEXPECTED_BASMALA');
 const heading=exact.slice(0,allowed.length), body=exact.slice(split);
 if(!body||heading+' '+body!==exact)throw Error('UNEXPECTED_BASMALA');
 return {exact,ayah:body,heading,offset:[...exact.slice(0,split)].length};
}
