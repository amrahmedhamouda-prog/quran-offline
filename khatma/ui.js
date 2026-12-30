/* Exact, offline reading. This module never changes the app's ordinary reading or edition keys. */
(function(){
'use strict';
const E=window.MushafiKhatmaEngine;
let portionOpenedFromKhatma=null, focusKhatmaOnReturn=false;
let model, attempted=false, preview=null, reading=null, scrollTimer=0, scrollGeneration=0, ignoreScroll=false, localSpot=null, busy=false, expiryTimer=0, writing=false, cached=null, refreshing=null;
const tr=(a,b)=>mlaunchT(a,b), el=(s)=>document.querySelector(s), num=n=>new Intl.NumberFormat(mlaunchEnglish()?'en':'ar-EG',{useGrouping:false}).format(n), enc=s=>mshfEscape(s);
const date=d=>new Intl.DateTimeFormat(mlaunchEnglish()?'en':'ar-EG',{year:'numeric',month:'short',day:'numeric',timeZone:'UTC',calendar:'gregory'}).format(new Date(d*86400000));
function engine(){if(!attempted){attempted=true;try{model=E.build(DATA,MADINA_TEXT_PAGE_FIRST,MADINA_JUZ_SECTIONS);}catch{}}return model;}
const ids=b=>Object.keys(b.plans);
const validId=x=>typeof x==='string'&&/^p[1-9][0-9]{0,8}$/.test(x);
const empty=()=>({v:2,next:1,selected:null,plans:{},lastCancelled:null});
function decode(raw){
 if(raw===null)return empty();
 const b=JSON.parse(raw);
 if(b?.v===1)return {v:2,next:2,selected:'p1',plans:{p1:engine().validate(b)},lastCancelled:null};
 if(b?.v!==2||!Number.isSafeInteger(b.next)||b.next<1||b.next>=1000000000||!b.plans||Object.getPrototypeOf(b.plans)!==Object.prototype)throw Error('plan collection');
 if((b.selected===null)!==(!ids(b).length)||b.selected!==null&&(!validId(b.selected)||!Object.hasOwn(b.plans,b.selected)))throw Error('active selection');
 for(const id of ids(b)){if(!validId(id)||Number(id.slice(1))>=b.next)throw Error('plan identifier');engine().validate(b.plans[id]);}
 const last=b.lastCancelled;
 if(last!==null&&(!last||!validId(last.id)||Number(last.id.slice(1))>=b.next||Object.hasOwn(b.plans,last.id)||!engine().validate(last.plan).left.length))throw Error('cancel backup');
 return b;
}
function load(tab=cur.tab){
 if(!cached||cached.error)return cached||{pending:true};
 const {raw,b}=cached,id=tab==='khatma-read'?(cur.khPlan||'p1'):b.selected;
 return {raw,b,id,v:b.plans[id]??null};
}
function publishWidget(){try{
 const tx=load('khatma');if(tx.pending||tx.error)return;
 const v=tx.v,info=v&&engine().stats(v,E.today(v.zone)),r=v&&engine().current(v);
 window.MushafiWorshipUI?.plan(v?{percent:info.percent,zone:v.zone,due:r?E.isoDay(r.d):''}:{});
}catch(_){/* A widget must not affect the saved reading plans. */}}
function widgetRoute(){
 const {v,id}=load('khatma'),r=v&&engine().current(v);
 return {hasPlan:!!v,ready:!!r&&r.d<=E.today(v.zone),ref:r?.b,plan:id};
}
async function refresh(){
 if(refreshing)return refreshing;
 refreshing=(async()=>{
  try{const raw=await MushafiKhatmaStorage.read();
   try{cached={raw,b:decode(raw)};}catch{cached={raw,error:true,corrupt:true};}
  }catch{cached={error:true};}
  finally{refreshing=null;publishWidget();}
 })();return refreshing;
}
async function write(tx,b){
 try{if(!tx||tx.error||tx.pending||tx.raw!==cached?.raw)return 'stale';
  const raw=JSON.stringify(b);decode(raw);
  const code=await MushafiKhatmaStorage.commit(tx.raw,raw);
  if(code==='ok'){cached={raw,b};publishWidget();}
  return code;
 }catch{return 'fail';}
}
async function save(tx,v,create=false){
 if(!tx?.b||!create&&!Object.hasOwn(tx.b.plans,tx.id))return 'stale';
 const b=tx.b,id=create?'p'+b.next:tx.id;
 return write(tx,{...b,next:b.next+(create?1:0),selected:create?id:b.selected,plans:{...b.plans,[id]:v}});
}
function cancelPlan(tx){
 if(!tx?.v?.left.length)return 'stale';
 const {id,v,b}=tx,plans={...b.plans};delete plans[id];
 const others=Object.keys(plans),selected=others.find(x=>plans[x].left.length)||others[0]||null;
 return write(tx,{...b,plans,selected,lastCancelled:{id,plan:v}});
}
function top(){window.scrollTo({top:0,behavior:'instant'});el('#kh-title')?.focus({preventScroll:true});}
function say(text){const n=el('#kh-status');if(n){n.textContent=text;n.hidden=!text;}}
function failed(code){say(code==='stale'?tr('تغيّرت الخطة من موضع آخر. أعد فتح الشاشة قبل المحاولة مرة أخرى.','The plan changed somewhere else. Reopen this screen before retrying.'):tr('تعذّر حفظ التغيير. لم يتغيّر تقدّمك. حاول مرة أخرى.','Could not save the change. Progress did not change. Try again.'));}
function button(action,label,style='',attrs=''){return `<button type="button" class="kh-button ${style}" data-kh="${action}" ${attrs}>${label}</button>`;}
const khatmaBackLabel=()=>tr('العودة إلى صفحة الختمة','Back to Khatma');
const appHomeLabel=()=>tr('الصفحة الرئيسية للتطبيق','App home');
function heading(sub,title,key='kh-title'){
 return `<header class="kh-header ml-hero" data-kind="khatma">${mhomePic('plan','svg')}<div><p class="kh-kicker">${sub}</p><h1 id="${key}" tabindex="-1">${title}</h1></div></header>`;
}
function panel(main){return `<section class="kh-shell" aria-labelledby="kh-title">${main}<p id="kh-status" class="kh-status" role="status" aria-live="polite" hidden></p><dialog class="kh-dialog" id="kh-confirm" aria-labelledby="kh-confirm-title"></dialog></section>`;}
function refs(n){const [s,a]=engine().ayahs[n], row=DATA.surahs[s-1];return `${enc(mlaunchEnglish()?row.en:row.name)} <span>· ${tr('آية','verse')} ${num(a)}</span>`;}
function range(r){return `<dl class="kh-bounds"><div><dt>${tr('من','From')}</dt><dd>${refs(r.b)}</dd></div><div><dt>${tr('إلى','To')}</dt><dd>${refs(r.e)}</dd></div></dl>`;}
function pageLabel(r){const a=engine().page(r.b),b=engine().page(r.e);return a===b?`${tr('صفحة المدينة','Madinah page')} ${num(a)}`:`${tr('صفحات المدينة','Madinah pages')} <bdi dir="ltr">${num(a)}–${num(b)}</bdi>`;}
function prior(v){return v?.last?`<p class="kh-note">${tr('آخر ختمة مكتملة','Last completed Khatma')}: <b>${date(v.last.mark)}</b> · ${num(v.last.parts)} ${tr('ورد','portions')}</p>`:'';}
const typeName=kind=>({month:tr('ختمة في ٣٠ يومًا','30-day Khatma'),ramadan:tr('ختمة رمضان','Ramadan Khatma'),custom:tr('ختمة بمدة مخصّصة','Custom-length Khatma')})[kind];
function forms(v,kind='month',dismiss=false){
 const re=!!v?.left.length, zone=re?v.zone:E.zoneNow(), now=E.today(zone), start=re?Math.max(v.start,now+(v.done.at(-1)?.d===now&&v.left[0].d>now?1:0)):now;
 const choice=(value,label,desc,checked='')=>`<label class="kh-choice"><input type="radio" name="kind" value="${value}" ${checked}><span><b>${label}</b><small>${desc}</small></span></label>`;
 const dateField=(name,label,value)=>`<label class="kh-field"><span>${label}</span><input type="date" name="${name}" value="${value}" required><small class="kh-civil" id="kh-date-${name}">${value?date(E.day(value)):''}</small></label>`;
 return `<form id="kh-form" class="kh-card" data-zone="${enc(zone)}" data-replan="${re?'1':'0'}" novalidate>
 <h2>${re?tr('وزّع الورد المتبقي','Reschedule the remaining reading'):tr('اختر مدة الختمة','Choose your schedule')}</h2>
 ${re?`<p class="kh-note">${tr('ستبقى الآيات التي سجّلت قراءتها كما هي. ستعرض المعاينة توزيع الآيات المتبقية فقط.','Completed reading stays as it is. Preview a new schedule for unfinished verses only.')}</p>`:`<fieldset class="kh-choices"><legend class="kh-sr">${tr('نوع الخطة','Schedule type')}</legend>${choice('month',tr('٣٠ يومًا','30 days'),tr('جزء كل يوم','One juz per day'),kind==='month'?'checked':'')}${choice('ramadan',tr('رمضان','Ramadan'),tr('حدّد تواريخ بلدك','Confirm your local dates'),kind==='ramadan'?'checked':'')}${choice('custom',tr('مدة مخصّصة','Custom'),tr('من يوم واحد إلى ٣٦٥ يومًا','1 to 365 days'),kind==='custom'?'checked':'')}</fieldset>`}
 <div class="kh-fields">${dateField('start',re?tr('أول يوم للورد المتبقي','First day of remaining reading'):tr('تاريخ البداية','Start date'),E.isoDay(start))}<div id="kh-endbox" ${re||kind==='ramadan'?'':'hidden'}>${dateField('end',tr('تاريخ النهاية','End date'),re?E.isoDay(Math.min(start+364,Math.max(start,v.end))):'')}</div><label class="kh-field" id="kh-countbox" ${!re&&kind==='custom'?'':'hidden'}><span>${tr('عدد الأيام','Number of days')}</span><input name="days" type="text" dir="ltr" inputmode="numeric" pattern="[0-9٠-٩۰-۹]+" maxlength="3" value="30"></label></div>
 <div id="kh-ramadan" ${!re&&kind==='ramadan'?'':'hidden'}><p class="kh-note">${tr('أدخل أول يوم للصيام في بلدك. يُستخدم اختيار المدة لحساب آخر يوم للقراءة فقط، ولا يحدّد بداية رمضان. راجع التاريخين قبل الحفظ.','Enter the first fasting day in your area. The shortcuts only calculate a last reading day, not the start of Ramadan. Check both dates before saving.')}</p><div class="kh-actions">${button('ram29',tr('احسب ٢٩ يومًا','Use 29 days'))}${button('ram30',tr('احسب ٣٠ يومًا','Use 30 days'))}</div></div>
 <p class="kh-note">${tr('يعتمد الجدول على المنطقة الزمنية','Schedule stays in')} <bdi>${enc(zone)}</bdi>.</p><div class="kh-actions"><button class="kh-button kh-primary" type="submit">${tr('معاينة الجدول','Preview schedule')}</button>${re||v||dismiss?button('back-khatma',khatmaBackLabel(),'', 'id="kh-form-back"'):''}</div><div id="kh-preview" hidden></div></form>`;
}
function khatmaDua(finished=false){
 const label=tr('دعاء ختم القرآن','Quran completion supplication');
 const note=tr('صيغة دعاء اختيارية، ويمكنك أن تدعو بما شئت.','This supplication is optional. You can pray in your own words.');
 return `<details class="kh-card kh-dua${finished?' kh-dua-finished':''}" id="kh-dua">
 <summary class="kh-dua-summary"><span class="kh-dua-icon" aria-hidden="true">${mColorArt('duas')}</span><span class="kh-dua-label"><strong>${label}</strong><small>${tr('اقرأ الدعاء بعد الختمة','Read the supplication after completing the Quran')}</small></span><svg class="kh-dua-chevron" aria-hidden="true" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"><path d="m4 6 4 4 4-4"/></svg></summary>
 <div class="kh-dua-body"><p class="kh-note kh-dua-note">${note}</p><div class="kh-dua-text" lang="ar" dir="rtl"><p>اللَّهُمَّ ارْحَمْنِي بِالْقُرْآنِ وَاجْعَلْهُ لِي إِمَاماً وَنُوراً وَهُدًى وَرَحْمَةً</p>
 <p>اللَّهُمَّ ذَكِّرْنِي مِنْهُ مَا نَسِيتُ وَعَلِّمْنِي مِنْهُ مَا جَهِلْتُ وَارْزُقْنِي تِلَاوَتَهُ آنَاءَ اللَّيْلِ وَأَطْرَافَ النَّهَارِ وَاجْعَلْهُ لِي حُجَّةً يَا رَبَّ الْعَالَمِينَ</p>
 <p>اللَّهُمَّ أَصْلِحْ لِي دِينِي الَّذِي هُوَ عِصْمَةُ أَمْرِي، وَأَصْلِحْ لِي دُنْيَايَ الَّتِي فِيهَا مَعَاشِي، وَأَصْلِحْ لِي آخِرَتِي الَّتِي فِيهَا مَعَادِي، وَاجْعَلِ الْحَيَاةَ زِيَادَةً لِي فِي كُلِّ خَيْرٍ وَاجْعَلِ الْمَوْتَ رَاحَةً لِي مِنْ كُلِّ شَرٍّ</p>
 <p>اللَّهُمَّ اجْعَلْ خَيْرَ عُمْرِي آخِرَهُ وَخَيْرَ عَمَلِي خَوَاتِمَهُ وَخَيْرَ أَيَّامِي يَوْمَ أَلْقَاكَ فِيهِ</p>
 <p>اللَّهُمَّ إِنِّي أَسْأَلُكَ عِيشَةً هَنِيَّةً وَمِيتَةً سَوِيَّةً وَمَرَدًّا غَيْرَ مُخْزٍ وَلَا فَاضِحٍ</p>
 <p>اللَّهُمَّ إِنِّي أَسْأَلُكَ خَيْرَ الْمَسْأَلَةِ وَخَيْرَ الدُّعَاءِ وَخَيْرَ النَّجَاحِ وَخَيْرَ الْعِلْمِ وَخَيْرَ الْعَمَلِ وَخَيْرَ الثَّوَابِ وَخَيْرَ الْحَيَاةِ وَخَيْرَ الْمَمَاتِ وَثَبِّتْنِي وَثَقِّلْ مَوَازِينِي وَحَقِّقْ إِيمَانِي وَارْفَعْ دَرَجَتِي وَتَقَبَّلْ صَلَاتِي وَاغْفِرْ خَطِيئَاتِي وَأَسْأَلُكَ الْعُلَا مِنَ الْجَنَّةِ</p>
 <p>اللَّهُمَّ إِنِّي أَسْأَلُكَ مُوجِبَاتِ رَحْمَتِكَ وَعَزَائِمِ مَغْفِرَتِكَ وَالسَّلَامَةَ مِنْ كُلِّ إِثْمٍ وَالْغَنِيمَةَ مِنْ كُلِّ بِرٍّ وَالْفَوْزَ بِالْجَنَّةِ وَالنَّجَاةَ مِنَ النَّارِ</p>
 <p>اللَّهُمَّ أَحْسِنْ عَاقِبَتَنَا فِي الْأُمُورِ كُلِّهَا، وَأَجِرْنَا مِنْ خِزْيِ الدُّنْيَا وَعَذَابِ الْآخِرَةِ</p>
 <p>اللَّهُمَّ اقْسِمْ لَنَا مِنْ خَشْيَتِكَ مَا تَحُولُ بِهِ بَيْنَنَا وَبَيْنَ مَعْصِيَتِكَ وَمِنْ طَاعَتِكَ مَا تُبَلِّغُنَا بِهَا جَنَّتَكَ وَمِنَ الْيَقِينِ مَا تُهَوِّنُ بِهِ عَلَيْنَا مَصَائِبَ الدُّنْيَا وَمَتِّعْنَا بِأَسْمَاعِنَا وَأَبْصَارِنَا وَقُوَّتِنَا مَا أَحْيَيْتَنَا وَاجْعَلْهُ الْوَارِثَ مِنَّا وَاجْعَلْ ثَأْرَنَا عَلَى مَنْ ظَلَمَنَا وَانْصُرْنَا عَلَى مَنْ عَادَانَا وَلَا تَجْعَلْ مُصِيبَتَنَا فِي دِينِنَا وَلَا تَجْعَلِ الدُّنْيَا أَكْبَرَ هَمِّنَا وَلَا مَبْلَغَ عِلْمِنَا وَلَا تُسَلِّطْ عَلَيْنَا مَنْ لَا يَرْحَمُنَا</p>
 <p>اللَّهُمَّ لَا تَدَعْ لَنَا ذَنْبًا إِلَّا غَفَرْتَهُ وَلَا هَمًّا إِلَّا فَرَّجْتَهُ وَلَا دَيْنًا إِلَّا قَضَيْتَهُ وَلَا حَاجَةً مِنْ حَوَائِجِ الدُّنْيَا وَالْآخِرَةِ إِلَّا قَضَيْتَهَا يَا أَرْحَمَ الرَّاحِمِينَ</p>
 <p>رَبَّنَآ ءَاتِنَا فِي ٱلدُّنۡيَا حَسَنَةٗ وَفِي ٱلۡأٓخِرَةِ حَسَنَةٗ وَقِنَا عَذَابَ ٱلنَّارِ وَصَلَّى اللَّهُ عَلَى سَيِّدِنَا وَنَبِيِّنَا مُحَمَّدٍ وَعَلَى آلِهِ وَأَصْحَابِهِ الْأَخْيَارِ وَسَلَّمَ تَسْلِيمًا كَثِيراً.</p></div></div></details>`;
}
function planSwitch(tx){
 const rows=ids(tx.b).map(id=>{
  const v=tx.b.plans[id],p=engine().stats(v,E.today(v.zone));
  return `<button type="button" class="kh-plan-item" data-kh="select-plan" data-kh-id="${id}" aria-pressed="${tx.id===id}"><span><strong>${typeName(v.kind)}</strong><small>${tr('الخطة','Plan')} ${num(Number(id.slice(1)))} · ${date(v.start)} • ${date(v.end)}</small></span><span>${p.finished?tr('مكتملة','Complete'):p.percent>0?`${num(p.percent)}%`:tr('جديدة','New')}</span></button>`;
 });
 const types=['month','ramadan','custom'];
 return `<section id="kh-other-types" class="kh-card" aria-labelledby="kh-other-types-title"><h2 id="kh-other-types-title">${tr('خطط الختمة','Khatma plans')}</h2><div class="kh-plan-list">${rows.join('')}</div><p class="kh-note">${tr('لكل ختمة جدول وتقدّم منفصلان.','Each plan keeps its own schedule and progress.')}</p><h3>${tr('ابدأ ختمة جديدة','Start a new Khatma')}</h3><div class="kh-actions kh-new-plans">${types.map(x=>button('new-plan',typeName(x),'',`data-kind="${x}"`)).join('')}</div></section>`;
}
function dashboard(tx){
 const v=tx.v;
 const id=tr('خطة الختمة','Khatma plan'), home=`<button type="button" class="ml-back mglass-back" data-kh="home">${mlaunchI('arrow')}${appHomeLabel()}</button>`;
 if(!v)return home+heading(tr('ورد يومي ومتابعة دون اتصال بالإنترنت','Daily reading and offline progress'),id)+forms(null)+khatmaDua();
 const d=E.today(v.zone), info=engine().stats(v,d), r=engine().current(v), last=v.done.at(-1), time=`<p class="kh-note">${date(v.start)} <span aria-hidden="true">·</span> ${date(v.end)} <span aria-hidden="true">·</span> <bdi>${enc(v.zone)}</bdi></p>`;
 const progress=`<section class="kh-card kh-progress"><div class="kh-progress-top"><div><h2>${info.finished?tr('تمّت الختمة','Khatma complete'):tr('تقدّم الختمة','Reading progress')}</h2><p class="kh-note">${num(v.done.length)} ${tr('ورد تم تسجيله','portions marked read')} · ${num(info.read)} ${tr('من','of')} ${num(engine().N)} ${tr('آية','verses')}</p></div><b class="kh-percent${info.read>0?'':' kh-percent-word'}">${info.read>0?num(info.percent)+'%':tr('لم تبدأ','Not started')}</b></div><progress value="${info.read}" max="${engine().N}" aria-label="${tr('نسبة الآيات المقروءة','Portion of verses marked read')}"></progress>${time}${info.finished?`<p>${tr('تم تسجيل آخر ورد بتاريخ','Final portion marked on')} <b>${date(last.mark)}</b>.</p>`:''}</section>`;
 const due=r?(info.expired?tr('انتهت المدة ولم تكتمل الختمة. يمكنك المتابعة أو إعادة توزيع الأوراد المتبقية.','The schedule has ended and the Khatma is unfinished. You can keep reading or reschedule.'):
  info.missed?`${tr('أوراد فائتة لم تُسجّل قراءتها','Past-due portions')}: ${num(info.missed)}. ${tr('ابدأ بأقدم ورد.','Start with the oldest.')}`:
  r.d>d?tr('هذا هو الورد التالي. يمكنك قراءته قبل موعده.','This is your next portion. You can read it early.'):
  tr('هذا أقدم ورد لم تسجّل قراءته.','This is your oldest unread portion.')):'';
 const title=r?(r.d<d?tr('أقدم ورد فائت','Oldest missed portion'):r.d>d?tr('الورد التالي','Next portion'):tr('ورد اليوم','Today’s portion')):'';
 const current=r?`<section class="kh-card" id="kh-current" data-bound="${r.b}" data-end="${r.e}"><p class="kh-kicker">${date(r.d)}${r.j?` · ${tr('الجزء','Juz')} ${num(r.j)}`:''}</p><h2>${title}</h2><p class="kh-note">${due}</p>${range(r)}<p class="kh-note">${pageLabel(r)}</p><div class="kh-actions">${button('open',r.s>r.b?tr('استأنف قراءة الورد','Resume reading'):tr('افتح الورد','Open portion'),'kh-primary')}${r.s>r.b?button('start-over',tr('ابدأ من أول الورد','Start from first verse')):''}${button('done',tr('تمّت قراءة الورد','Mark portion as read'))}</div><p class="kh-note">${tr('الورد بخط مصحف المدينة النصّي، دون تغيير طبعتك أو موضع قراءتك المعتاد.','The portion uses the offline Madinah text without changing your edition or saved place.')}</p></section>`:'';
 const controls=`<section class="kh-card kh-controls"><h2>${tr('الجدول','Schedule')}</h2><div class="kh-actions">${r?button('show-form',tr('معاينة توزيع الأوراد المتبقية','Preview a new schedule')):button('show-form',tr('ابدأ ختمة جديدة','Start another Khatma'),'kh-primary')}${last?button('undo',tr('تراجع عن آخر ورد','Undo last portion')):''}${r?button('cancel-plan',tr('إلغاء هذه الختمة','Cancel this Khatma'),'kh-danger'):''}</div>${r?`<details class="kh-schedule"><summary>${tr('عرض الأوراد المتبقية','See remaining portions')} (${num(v.left.length)})</summary><ol>${v.left.map(w=>`<li><b>${date(w.d)}</b><span>${refs(w.b)} ← ${refs(w.e)}</span><small>${pageLabel(w)}</small></li>`).join('')}</ol></details>`:''}${prior(v)}</section>`;
 return home+heading(tr('ورد يومي ومتابعة دون اتصال بالإنترنت','Daily reading and offline progress'),id)+planSwitch(tx)+`<div id="kh-form-slot" hidden></div>`+progress+(info.finished?khatmaDua(true):'')+current+controls+(info.finished?'':khatmaDua());
}
function reader(v){
 const r=engine().current(v);
 if(!r||cur.khRef!==r.b)return `<p>${tr('تغيّر الورد الذي فتحته. عُد إلى الخطة للاطّلاع على الورد الحالي.','This portion has changed. Return to your plan for the current portion.')}</p>${button('plan',khatmaBackLabel())}`;
 if(!reading||reading.ref!==r.b||reading.end!==r.e||reading.route!==cur){reading={id:load().id,ref:r.b,end:r.e,route:cur,n:r.s??r.b,restore:true,raw:null};}
 const c=engine().chunk(r,reading.n), verses=[];
 for(let n=c.b;n<=c.e;n++){
  const [s,a]=engine().ayahs[n], row=DATA.surahs[s-1];
  if(n===c.b||a===1){verses.push(`<h2 lang="ar" dir="rtl" class="kh-surah">${enc(row.name)}</h2>`);if(a===1&&s!==1&&s!==9)verses.push(`<p class="kh-basmalah" lang="ar" dir="rtl">${enc(DATA.basmalah)}</p>`);}
  verses.push(`<li data-kh-ayah="${n}" id="kh-ayah-${n}" lang="ar" dir="rtl"><span>${enc(DATA.verses[s-1][a-1])}</span><small>${num(a)}</small></li>`);
 }
 return `<button type="button" class="ml-back mglass-back" data-kh="plan">${mlaunchI('arrow')}${khatmaBackLabel()}</button>${heading(tr('قراءة نصية · مصحف المدينة','Offline reader · Madinah text'),tr('قراءة الورد','Read portion'))}<section class="kh-card kh-reader" data-bound="${r.b}" data-end="${r.e}" data-page="${c.p}"><div class="kh-reader-top">${range(r)}<p class="kh-note">${tr('صفحة المدينة','Madinah page')} <b>${num(c.p)}</b> · ${pageLabel(r)}</p></div><div class="kh-verses">${verses.join('').replace(/(<li[^>]+>[\s\S]*?<\/li>)+/g,m=>`<ol>${m}</ol>`)}</div><div class="kh-actions kh-page-actions">${c.b>r.b?button('prev',tr('الصفحة السابقة','Previous page')):''}${c.e<r.e?button('next',tr('الصفحة التالية','Next page'),'kh-primary'):button('done',tr('تمّت قراءة الورد','Mark portion as read'),'kh-primary')}${button('plan',khatmaBackLabel())}</div></section>`;
}
async function view(tab){
 if(!engine())return panel(heading(tr('القراءة اليومية','Daily reading'),tr('خطة الختمة','Khatma plan'))+`<p>${tr('بيانات الختمة غير متاحة. لا يزال المصحف متاحًا للقراءة.','Khatma data is unavailable. You can still open the ordinary Mushaf.')}</p>${button('home',appHomeLabel())}`);
 if(!cached)await refresh();
 const tx=load();
 if(tx.error)return panel(heading(tr('القراءة اليومية','Daily reading'),tr('خطة الختمة','Khatma plan'))+`<section class="kh-card"><h2>${tr('تعذّر فتح الخطة المحفوظة','Could not open the saved plan')}</h2><p>${tr('لم تتغيّر خطة الختمة. حاول فتحها مجددًا، أو احذف سجل الختمة وحده بعد التأكيد. لن يؤثّر ذلك في المصحف أو علاماته.','The saved plan was not changed. Try reopening, or confirm removal of the Khatma record only. Ordinary bookmarks and reading are unaffected.')}</p><div class="kh-actions">${button('reload',tr('إعادة المحاولة','Retry'),'kh-primary')}${tx.corrupt?button('clear',tr('احذف سجل الختمة','Remove Khatma record')):''}${button('home',appHomeLabel())}</div></section>`);
 if(tab==='khatma-read'&&!tx.v)return panel(heading(tr('القراءة اليومية','Daily reading'),tr('الورد غير متاح','Portion unavailable'))+`<p>${tr('أُلغيت هذه الختمة أو لم تعد محفوظة.','This plan was cancelled or is no longer available.')}</p>`+button('plan',khatmaBackLabel()));
 return panel(tab==='khatma-read'?reader(tx.v):dashboard(tx));
}
function scrollToSpot(n){const ay=el('#kh-ayah-'+n);if(!ay)return;const target=scrollY+ay.getBoundingClientRect().top-80;window.scrollTo({top:Math.max(0,target),behavior:'instant'});}
function painted(tab){
 const shell=el('.kh-shell');if(!shell)return;
 shell.dataset.rawAtRender=load().raw??'';preview=null;
 syncDayWake();
 if(tab==='khatma-read'&&reading?.route===cur){
  reading.raw=load().raw;const state=reading;
  if(state.restore){const generation=++scrollGeneration;ignoreScroll=true;state.restore=false;(document.fonts?.ready||Promise.resolve()).then(()=>{
   if(cur!==state.route||state!==reading||generation!==scrollGeneration)return;if(state.n!==state.ref)scrollToSpot(state.n);else window.scrollTo({top:0,behavior:'instant'});requestAnimationFrame(()=>requestAnimationFrame(()=>{if(cur===state.route&&state===reading&&generation===scrollGeneration){ignoreScroll=false;el('#kh-title')?.focus({preventScroll:true});}}));
  });}
 }else{reading=null;localSpot=null;ignoreScroll=false;if(focusKhatmaOnReturn){focusKhatmaOnReturn=false;top();}}
}
function syncDayWake(){
 clearTimeout(expiryTimer);const tx=load();if(!tx.v||cur.tab!=='khatma')return;
 const zone=tx.v.zone,d=E.today(zone);let lo=Date.now(),hi=lo+36*3600000;
 while(hi-lo>1000){const m=Math.floor((lo+hi)/2);if(E.today(zone,m)===d)lo=m;else hi=m;}
 expiryTimer=setTimeout(()=>{if(cur.tab==='khatma'&&!el('#kh-form-slot form')&&!el('#kh-confirm[open]')&&!preview)render();},hi-Date.now()+50);
}
function firstVisible(){
 const verses=[...document.querySelectorAll('[data-kh-ayah]')], y=112;
 return Number((verses.find(a=>a.getBoundingClientRect().bottom>y)||verses.at(-1))?.dataset.khAyah);
}
async function flush({quiet=false}={}){
 clearTimeout(scrollTimer);scrollTimer=0;
 if(localSpot===null||!reading)return true;
 if(writing)return false;
 const state=reading,target=localSpot;
 const tx=load(),v=tx.v,r=v&&engine().current(v);
 if(!r||tx.id!==reading.id||tx.raw!==reading.raw||r.b!==reading.ref||r.e!==reading.end){if(!quiet)failed('stale');return false;}
 const next=engine().spot(v,target);
 if(next===v){localSpot=null;return true;}
 writing=true;const result=await save(tx,next);writing=false;
 if(result!=='ok'){if(!quiet)say(tr('تعذّر حفظ موضع القراءة. حاول مرة أخرى قبل الخروج.','Could not save your reading position. Try again before leaving.'));return false;}
 if(reading!==state)return true;
 reading.raw=cached.raw;const shell=el('.kh-shell');if(shell)shell.dataset.rawAtRender=reading.raw;reading.n=target;if(localSpot===target)localSpot=null;else scrollTimer=setTimeout(()=>flush(),210);say('');return true;
}
window.addEventListener('scroll',()=>{
 if(cur.tab!=='khatma-read'||reading?.route!==cur||ignoreScroll||busy||!el('[data-kh-ayah]'))return;
 localSpot=firstVisible();clearTimeout(scrollTimer);scrollTimer=setTimeout(()=>flush(),210);
},{passive:true});
window.addEventListener('pagehide',()=>flush({quiet:true}));
document.addEventListener('visibilitychange',()=>{if(document.visibilityState==='hidden')flush({quiet:true});else if(cur.tab==='khatma'&&!el('#kh-form-slot form')&&!el('#kh-confirm[open]')&&!preview)void refresh().then(()=>{if(cur.tab==='khatma')render();});});
function formError(msg){say(msg);el('#kh-status')?.scrollIntoView({block:'nearest'});}
function invalidPreview(){preview=null;const box=el('#kh-preview'), back=el('#kh-form-back');if(box){box.hidden=true;box.replaceChildren();}if(back)back.hidden=false;}
function previewForm(form){
 invalidPreview();const tx=load();if(tx.error||el('.kh-shell').dataset.rawAtRender!==(tx.raw??''))return failed('stale');
 const fd=new FormData(form), isRe=form.dataset.replan==='1', v=tx.v, zone=form.dataset.zone, kind=fd.get('kind'), start=E.day(fd.get('start'));
 if(start===null||start<E.today(zone)||isRe&&start<v.start)return formError(tr('اختر تاريخًا صحيحًا للبدء، من اليوم فصاعدًا.','Choose a valid start date, today or later.'));
 const digits=String(fd.get('days')).replace(/[٠-٩۰-۹]/g,x=>String(x.charCodeAt(0)-(x.charCodeAt(0)<1776?1632:1776)));
 const days=/^\d{1,3}$/.test(digits)?Number(digits):0;
 const end=isRe||kind==='ramadan'?E.day(fd.get('end')):kind==='month'?start+29:start+days-1;
 if(end===null||end<start||end-start>=365||kind==='ramadan'&&![28,29].includes(end-start))return formError(kind==='ramadan'?tr('أدخل تاريخَين يغطيان ٢٩ أو ٣٠ يومًا.','Choose dates covering exactly 29 or 30 days.'):tr('يجب أن تتراوح المدة بين يوم واحد و٣٦٥ يومًا، وألّا يسبق تاريخ النهاية تاريخ البداية.','Use 1 to 365 days and an end date on or after the start date.'));
 let next;try{next=isRe?engine().replan(v,start,end):engine().fresh(v&&!v.left.length?v:null,kind,zone,start,end);}catch{return formError(tr('تعذّر توزيع الأوراد على هذه المدة. راجع التواريخ وحاول مرة أخرى.','Could not split this schedule. Check the dates and retry.'));}
 preview={tx,next,form,start,zone,create:!isRe};const rows=next.left, first=rows[0], last=rows.at(-1), sizes=rows.map(r=>engine().page(r.e)-engine().page(r.b)+1), low=Math.min(...sizes), high=Math.max(...sizes);
 const pages=low===high?num(low):`<bdi dir="ltr">${num(low)}–${num(high)}</bdi>`;
 const box=el('#kh-preview'),back=el('#kh-form-back');box.hidden=false;if(back)back.hidden=true;say('');box.innerHTML=`<section class="kh-preview"><h3 tabindex="-1">${tr('معاينة قبل الحفظ','Preview before saving')}</h3><p><b>${date(start)}</b> ${tr('إلى','to')} <b>${date(end)}</b></p><p>${num(rows.length)} ${tr('ورد','portions')} · ${first.j?tr('جزء واحد في اليوم','One juz per day'):`${pages} ${tr('صفحة تقريبًا لكل ورد','pages per portion (approx.)')}`}</p>${rows.length<end-start+1?`<p class="kh-note">${tr('عدد الأوراد أقل من عدد الأيام لأن الصفحات المتبقية أقل. لم تُضف أوراد فارغة.','There are fewer portions than days because fewer pages remain. No empty portions were added.')}</p>`:''}<p>${tr('أول ورد','First portion')}: ${refs(first.b)} ${tr('إلى','to')} ${refs(first.e)}</p><p>${tr('آخر ورد','Last portion')}: ${refs(last.b)} ${tr('إلى','to')} ${refs(last.e)}</p>${kind==='ramadan'?`<p class="kh-note">${tr('عند الحفظ تؤكّد أن هذه هي التواريخ التي اخترتها لرمضان.','Saving confirms these are your chosen Ramadan dates.')}</p>`:''}<details class="kh-schedule"><summary>${tr('كل الأوراد في المعاينة','All portions in this preview')}</summary><ol>${rows.map(w=>`<li><b>${date(w.d)}</b><span>${refs(w.b)} ${tr('إلى','to')} ${refs(w.e)}</span></li>`).join('')}</ol></details><div class="kh-actions">${button('save-plan',tr('اعتمد الجدول','Confirm schedule'),'kh-primary')}${button('back-khatma',khatmaBackLabel())}</div></section>`;
 box.querySelector('h3').focus({preventScroll:true});box.scrollIntoView({block:'start',behavior:'instant'});
}
function confirm(action,opener){
 if(busy)return;
 const d=el('#kh-confirm'), tx=load(), v=tx.v;
 if(action!=='clear'&&(!v||el('.kh-shell').dataset.rawAtRender!==(tx.raw??'')))return failed('stale');
 const cancel=action==='cancel-plan';
 if(cancel&&!v?.left.length)return;
 const r=action==='done'?v.left[0]:action==='undo'?v?.done.at(-1):null;
 if(!cancel&&action!=='clear'&&!r)return;
 if(action==='clear'&&!tx.corrupt)return;
 const shift=action==='undo'&&r.g!==v.gen&&v.left.length>0;
 d.innerHTML=`<h2 id="kh-confirm-title">${action==='done'?tr('تسجيل قراءة الورد','Mark this portion as read'):action==='undo'?tr('التراجع عن آخر ورد','Undo the last portion'):cancel?tr('إلغاء هذه الختمة؟','Cancel this Khatma plan?'):tr('حذف سجلات الختمة فقط؟','Remove only saved Khatma records?')}</h2>${cancel?`<p><strong>${typeName(v.kind)} · ${tr('الخطة','Plan')} ${num(Number(tx.id.slice(1)))}</strong></p><p id="kh-confirm-impact">${tr('ستتوقّف هذه الخطة ولن يظهر تقدّمها بعد الإلغاء. لن تتغيّر الختمات الأخرى أو موضع قراءتك أو علاماتك.','This plan will end and its progress will no longer be shown. Other plans, your ordinary reading position, and bookmarks will stay unchanged.')}</p>`:r?range(r):`<p>${tr('سيُحذف سجلّ الختمة وتقدّمها فقط. لن تتغيّر علامات المصحف أو الإعدادات.','This removes the Khatma plan and progress only. Ordinary bookmarks and settings stay.')}</p>`}${shift?`<p class="kh-note">${tr('سيعود هذا الورد إلى أول الجدول، وتتأخّر الأوراد المتبقية يومًا واحدًا. تاريخ النهاية الجديد:','This portion will return first, and the remaining schedule moves one day. New end:')} <b>${date(v.end+1)}</b>.</p>`:''}<p role="alert" class="kh-note" id="kh-confirm-status"></p><div class="kh-actions"><button class="kh-button ${cancel?'kh-danger':'kh-primary'}" type="button" id="kh-confirm-yes">${cancel?tr('نعم، ألغِ الختمة','Yes, cancel plan'):tr('تأكيد','Confirm')}</button><button class="kh-button" type="button" id="kh-confirm-no" autofocus>${cancel?tr('أبقِ الخطة','Keep plan'):tr('إلغاء','Cancel')}</button></div>`;
 if(cancel)d.setAttribute('aria-describedby','kh-confirm-impact');else d.removeAttribute('aria-describedby');
 d.onclose=()=>{if(opener.isConnected)opener.focus({preventScroll:true});};d.querySelector('#kh-confirm-no').onclick=()=>d.close();
 d.querySelector('#kh-confirm-yes').onclick=async()=>{
  if(busy)return;busy=true;let code='fail';
  try{
   if(cancel){code=await cancelPlan(tx);}
   else if(action==='clear'){code=await MushafiKhatmaStorage.commit(tx.raw,null);if(code==='ok'){cached={raw:null,b:empty()};publishWidget();}}
   else{const spot=reading&&localSpot!==null?localSpot:undefined;const next=action==='undo'?engine().undo(v):engine().complete(v,E.today(v.zone),spot);code=await save(tx,next);}
   if(code!=='ok'){el('#kh-confirm-status').textContent=code==='stale'?tr('تغيّرت الخطة. أغلق النافذة وأعد فتح الخطة.','The plan changed. Close this and reopen the plan.'):tr('تعذّر الحفظ. لم يتغيّر تقدّمك. حاول مرة أخرى.','Save failed. Progress is unchanged. Try again.');return;}
   clearTimeout(scrollTimer);localSpot=null;d.close();
   if(cur.tab==='khatma-read')internalBack(()=>go('khatma'));else{await render();top();if(cancel)say(tr('أُلغيت هذه الختمة.','This Khatma plan was cancelled.'));}
  }catch{const n=el('#kh-confirm-status');if(n)n.textContent=tr('تعذّر الحفظ. حاول مرة أخرى.','Save failed. Try again.');}finally{busy=false;}
 };
 d.showModal();
}
async function changePage(action){
 const tx=load(),r=tx.v&&engine().current(tx.v);if(!r||!reading||tx.id!==reading.id||r.b!==reading.ref||r.e!==reading.end||tx.raw!==reading.raw)return failed('stale');
 const c=engine().chunk(r,reading.n), target=action==='next'?c.e+1:Math.max(r.b,engine().pages[c.p-2]??r.b);
 if(target<r.b||target>r.e||engine().page(target)===c.p)return;
 if(writing)return;
 // Do not let the old page's click-to-scroll event replace the selected next verse during its save.
 const state=reading;busy=true;++scrollGeneration;ignoreScroll=true;let paintedNext=false;
 try{
  localSpot=target;if(!await flush()||cur!==state.route||reading!==state)return;
  state.n=target;state.restore=true;await render();paintedNext=state.route===cur&&state===reading;
 }finally{busy=false;if(!paintedNext&&state===reading)ignoreScroll=false;}
}
function updateKind(form){const kind=form.elements.kind?.value;el('#kh-endbox').hidden=kind!=='ramadan';el('#kh-countbox').hidden=kind!=='custom';el('#kh-ramadan').hidden=kind!=='ramadan';}
document.addEventListener('input',e=>{const form=e.target.closest('#kh-form');if(!form)return;if(e.target.name==='kind')updateKind(form);if(e.target.type==='date'){const d=E.day(e.target.value);el('#kh-date-'+e.target.name).textContent=d===null?'':date(d);}invalidPreview();say('');});
document.addEventListener('submit',e=>{if(e.target.id!=='kh-form')return;e.preventDefault();previewForm(e.target);});
document.addEventListener('click',async e=>{
 const b=e.target.closest('[data-kh]');if(!b||!b.isConnected||busy)return;
 const action=b.dataset.kh;
 if(action==='home'){go('launcher');return;}
 if(action==='plan'){
  const route=cur;
  if(route.tab!=='khatma-read'||!await flush()||cur!==route)return;
  if(route===portionOpenedFromKhatma&&history.state?.mushafiNav?.depth>0){
   focusKhatmaOnReturn=true;internalBack(()=>go('khatma'));
  }else{
   const state=normalizeNav({...history.state?.mushafiNav,tab:'khatma',khRef:null,scroll:0});
   saveNav(state,true);await navRestore(state);if(cur.tab==='khatma')top();
  }
  return;
 }
 if(action==='back-khatma'){
  const route=cur;if(route.tab!=='khatma')return;
  await render();if(cur===route)top();return;
 }
 if(action==='reload'){await refresh();render();return;}
 if(action==='next'||action==='prev'){changePage(action);return;}
 if(action==='done'||action==='undo'||action==='clear'||action==='cancel-plan'){if(action==='done'&&reading&&!await flush())return;confirm(action,b);return;}
 const tx=load(),v=tx.v;if(tx.error)return failed('fail');
 if(action==='open'||action==='start-over'){
  const r=v&&engine().current(v);if(!r||el('.kh-shell').dataset.rawAtRender!==(tx.raw??''))return failed('stale');
  if(action==='start-over'&&r.s!==r.b){busy=true;const code=await save(tx,engine().spot(v,r.b));busy=false;if(code!=='ok')return failed(code);if(cur.tab!=='khatma')return;}
  go('khatma-read',r.b,null,tx.id);portionOpenedFromKhatma=cur;return;
 }
 if(action==='select-plan'){
  const id=b.dataset.khId;if(!tx.b||id===tx.id||!Object.hasOwn(tx.b.plans,id))return;
  busy=true;const code=await write(tx,{...tx.b,selected:id});busy=false;if(code!=='ok')return failed(code);
  if(cur.tab==='khatma'){await render();el(`[data-kh-id="${id}"]`)?.focus({preventScroll:true});}return;
 }
 if(action==='show-form'||action==='new-plan'){
  const slot=el('#kh-form-slot');if(!slot)return;
  slot.hidden=false;slot.innerHTML=action==='new-plan'?forms(null,b.dataset.kind,true):v?.left.length?forms(v):forms(null,'month',true);
  slot.scrollIntoView({block:'start',behavior:'instant'});slot.querySelector('input:checked,input:not([type=radio])')?.focus({preventScroll:true});return;
 }
 const form=el('#kh-form');if(!form)return;
 if(action==='ram29'||action==='ram30'){
  const start=E.day(form.elements.start.value);if(start===null)return formError(tr('حدّد تاريخ بداية رمضان أولًا.','Choose the first Ramadan date first.'));
  invalidPreview();const end=start+(action==='ram29'?28:29);form.elements.end.value=E.isoDay(end);el('#kh-date-end').textContent=date(end);return;
 }
 if(action==='save-plan'){
  if(!preview||preview.form!==form)return;
  if(preview.start<E.today(preview.zone)){invalidPreview();return formError(tr('تغيّر التاريخ. اعرض معاينة جديدة قبل الحفظ.','The day changed. Preview the schedule again before saving.'));}
  busy=true;const code=await save(preview.tx,preview.next,preview.create);busy=false;if(code!=='ok')return failed(code);if(cur.tab!=='khatma')return;
  await render();top();
 }
});
window.MushafiKhatmaUI=Object.freeze({view,painted,flush,refresh,widgetRoute,closeModal(){const d=el('#kh-confirm[open]');if(d){d.close();return true;}return false;}});
})();
