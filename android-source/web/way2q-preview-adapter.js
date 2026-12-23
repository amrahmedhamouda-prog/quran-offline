(function (root) {
  'use strict';
  const creditHost = 'way2quran.com', streamHost = 'media.way2quran.com';
  const copy = Object.freeze({
    source: 'Way2Quran', online: 'استماع عبر الإنترنت',
    partial: 'مقطع من السورة', complete: 'تلاوة كاملة',
    unaudited: 'لم تُتحقَّق تسجيلات هذا القارئ في هذه المعاينة بعد.',
    legacyOnly: 'التلاوات الحالية لهذا القارئ متاحة من مكتبة «مصحفي».',
    alternative: 'تسجيل آخر للسورة',
    blocked: 'لم يُتحقَّق من إمكانية تشغيل هذا التسجيل.',
    rare: 'تلاوات نادرة',
    rareSource: 'مختارات من فهرس «تلاوات نادرة» لدى المصدر',
    alternativeSource: 'تسجيلات بديلة موثّقة، غير مصنَّفة على أنها نادرة',
    translationPending: 'التشغيل غير مُتاح في المعاينة إلى أن تُراجَع شروط هذه الترجمة.',
    unavailable: 'تعذّر تشغيل هذه التلاوة. تحقَّق من اتصالك بالإنترنت ثم أعد المحاولة.',
    offline: 'يتطلّب تشغيل هذه التلاوة اتصالًا بالإنترنت.',
    timingUnavailable: 'لا يتوافر توقيت موثّق لآيات هذه التلاوة.',
  });
  const key = value => String(value ?? '').slice(0, 140).normalize('NFKD').toLowerCase()
    .replace(/[\u0300-\u036f\u064b-\u065f\u0670\u0640]/gu, '').replace(/[أإآٱ]/gu, 'ا')
    .replace(/[ى]/gu, 'ي').replace(/[^\p{L}\p{N}]/gu, '');
  function checkedURL(raw, host, acceptedPath) {
    const parsed = new URL(raw);
    if (parsed.protocol !== 'https:' || parsed.hostname !== host || parsed.username || parsed.password ||
      parsed.port || !acceptedPath.test(parsed.pathname)) throw new Error('URL outside publisher scope');
    return parsed.href;
  }
  const safeCredit = url => checkedURL(url, creditHost, /^\/ar\/reciters\/[^/]+$/u);
  const safeAudio = url => checkedURL(url, streamHost, /^\/.+\.mp3$/iu);
  const mp3AliAudio = (url, number) => {
    if (!Number.isInteger(number) || number < 1 || number > 114) throw new Error('Invalid surah');
    const raw = checkedURL(url, 'cdn.mp3quran.net', /^\/audio\/ali-jaber\/r1\/\d{3}\.mp3$/u);
    if (raw !== `https://cdn.mp3quran.net/audio/ali-jaber/r1/${String(number).padStart(3,'0')}.mp3`) throw new Error('Unexpected recording URL');
    return raw;
  };
  function connect(sources, supplemental) {
    if (!sources || sources.revision !== '2026-12-21-w2q-curated') throw new Error('Missing Way2Quran audit snapshot');
    const { directory, groups, surahs, rare: rareRows, coverage, rightsURL } = sources;
    const people = new Map(directory.map(r => [r.slug, r]));
    const byReciter = Map.groupBy ? Map.groupBy(groups, g => g.reciterSlug) : groups.reduce((m,g) => m.set(g.reciterSlug, [...(m.get(g.reciterSlug)||[]),g]), new Map());
    const names = new Map(surahs.map(x => [x[0], x[1]]));
    const tracks = new Map();
    for (const g of groups) for (const t of g.tracks) tracks.set(t.trackId, { g, t });
    let mp3Edition = null;
    if(supplemental?.provider === 'mp3quran' && supplemental.reciterSlug === 'ali-jaber' && people.has(supplemental.reciterSlug)) {
      try {
        const clean = supplemental.tracks.map(t=>{
          const url=mp3AliAudio(t.url,t.surahNumber);
          if(t.trackId!==`mp3q_ali-jaber_hafs_${String(t.surahNumber).padStart(3,'0')}`||t.isPartial!==false||tracks.has(t.trackId)) throw new Error('Invalid track identity');
          return {...t,url};
        });
        if(clean.length!==114||new Set(clean.map(t=>t.surahNumber)).size!==114) throw new Error('Incomplete edition');
        mp3Edition={...supplemental,tracks:clean};
        for(const t of clean)tracks.set(t.trackId,{g:mp3Edition,t});
      } catch (_) { /* Keep original Way2Quran catalogue functional. */ }
    }
    const cache = directory.map(r => ({r, nAr:key(r.nameAr), nEn:key(r.nameEn), slug:key(r.slug)}));
    function list({query = '', offset = 0, limit = 25, auditedOnly = false, newOnly = false} = {}) {
      const q = key(query), a = cache.filter(({r,nAr,nEn,slug}) => (!auditedOnly || byReciter.has(r.slug)) && (!newOnly || !r.legacyIds.length) && (!q || nAr.includes(q) || nEn.includes(q) || slug.includes(q)));
      const n = Math.min(100, Math.max(1, Number.parseInt(limit, 10) || 25));
      const from = Math.max(0, Number.parseInt(offset, 10) || 0);
      return { total: a.length, items: a.slice(from,from+n).map(({r}) => ({ ...r, audited: byReciter.has(r.slug), credit: {text: copy.source, url: safeCredit(r.pageUrl)} })) };
    }
    function styles(slug) {
      return ['murattal','mujawwad'].filter(style=>((style==='murattal'&&mp3Edition?.reciterSlug===slug)||(byReciter.get(slug)||[]).some(g=>g.style===style&&!g.translation&&g.tracks.some(t=>t.transportStatus!=='blocked'))));
    }
    const legacyPeople=new Map(directory.flatMap(r=>r.legacyIds.map(id=>[id,r])));
    function fromLegacy(id){const r=legacyPeople.get(id);return r&&r.ordinaryGroupCount>0?r:null;}
    function inspect(slug) {
      const reciter = people.get(slug);
      if (!reciter) return null;
      const available = [...(byReciter.get(slug)||[]),...(mp3Edition?.reciterSlug===slug?[mp3Edition]:[])];
      return { reciter: {...reciter}, credit: {text:copy.source,url:safeCredit(reciter.pageUrl)}, status: reciter.ordinaryGroupCount > 0 ? 'audited' : reciter.legacyIds.length ? 'legacy-only' : 'unaudited',
        notice: reciter.ordinaryGroupCount > 0 ? copy.online : reciter.legacyIds.length ? copy.legacyOnly : copy.unaudited, recordings: (available || []).map(({tracks: fileList, ...g}) => ({...g,
          styleDisplayAr: g.style==='unspecified'?'':g.styleDisplayAr||'',
          licenceNotice: g.translation ? copy.translationPending : null,
          tracks: fileList.map(({url, ...t}) => ({...t, title: names.get(t.surahNumber), kindLabel: t.isPartial ? copy.partial : copy.complete, playable: !g.translation && t.transportStatus !== 'blocked',
            alternateLabel: t.hasAlternateInGroup ? copy.alternative : null,
            unavailableLabel: t.transportStatus === 'blocked' ? copy.blocked : null}))})) };
    }
    function choose(trackId) {
      const row = tracks.get(trackId);
      if (!row) return {ok:false, reason:'unknown-track', notice:copy.unaudited};
      if (row.g.translation) return {ok:false, reason:'translation-review', notice:copy.translationPending};
      if (row.t.transportStatus === 'blocked' || !row.t.url) return {ok:false, reason:'transport-not-verified', notice:copy.blocked};
      const { g, t } = row, reciter = people.get(g.reciterSlug);
      const mp3=g.provider==='mp3quran';
      return { ok:true, trackId, source: mp3?mp3AliAudio(t.url,t.surahNumber):safeAudio(t.url), title: names.get(t.surahNumber),
        provider:mp3?'mp3quran':'way2quran',reciterName: reciter.nameAr, credit: mp3?null:{text:copy.source,url:safeCredit(reciter.pageUrl)},
        onlineOnly:true, ayahTiming:false, offlineDownload:false, partial: t.isPartial, description: t.description || null };
    }
    function rare({query = '', type = null} = {}) {
      const q = key(query);
      return rareRows.filter(x => (!type || x.type === type) && (!q || [x.reciterName,x.title,x.description].some(y=>key(y).includes(q))))
        .map(x=>({...x,credit:{text:copy.source,url:safeCredit(x.creditUrl)},label:x.type==='publisher-rare-directory-selection'?copy.rareSource:copy.alternativeSource}));
    }
    function attach(player, creditAnchor, { online = () => root.navigator?.onLine !== false } = {}) {
      let current = null, seq = 0;
      const stop = () => {++seq; player.pause(); player.removeAttribute('src'); player.load(); current=null; creditAnchor.removeAttribute('href'); creditAnchor.textContent='';};
      async function play(trackId) {
        const next = choose(trackId);
        if (!next.ok) return next;
        if (!online()) return {ok:false, reason:'offline', notice:copy.offline};
        if (current?.trackId !== trackId) { stop(); player.preload='none'; player.src=next.source; current=next; }
        const mine = ++seq;
        if(next.credit){creditAnchor.href=next.credit.url;creditAnchor.textContent=next.credit.text;}else{creditAnchor.removeAttribute('href');creditAnchor.textContent='';}
        creditAnchor.parentElement.hidden=!next.credit;
        creditAnchor.target='_blank'; creditAnchor.rel='noopener noreferrer';
        try { await player.play(); return mine===seq ? {...next, status:'playing'} : {ok:false,reason:'superseded'}; }
        catch { return mine===seq ? {ok:false,reason:'stream-error',notice:copy.unavailable} : {ok:false,reason:'superseded'}; }
      }
      return Object.freeze({play, stop, current: () => current});
    }
    return Object.freeze({list, inspect, choose, rare, attach, fromLegacy, styles, copy, coverage, rightsURL, mp3Edition:mp3Edition?Object.freeze({title:mp3Edition.editionDisplayAr,page:mp3Edition.publisherPage,rights:mp3Edition.publisherRights}):null});
  }
  root.MushafiWay2QuranPreview = Object.freeze({connect, copy, safeAudio, safeCredit});
  if (typeof module === 'object' && module.exports) module.exports = root.MushafiWay2QuranPreview;
})(typeof globalThis !== 'undefined' ? globalThis : window);
