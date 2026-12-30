// Study excerpts from the King Fahd Complex Hafs 3.0 text, checked against the approved guide. See Settings for source credit.
const marksGuideText = [
 {
  "title": "الوقف والسكت",
  "intro": "علامات تخبرك أين تقف وأين تُكمل القراءة.",
  "note": "السكت غير الوقف. وفي «ماليه هلك» (الحاقة ٢٨ و٢٩) يجوز السكت مع الإظهار، أو الإدغام بلا سكت.",
  "cards": [
   [
    "ۘ",
    "الوقف اللازم",
    "قِف عند العلامة حتى لا يلتبس المعنى بالوصل.",
    [
     [
      "الأنعام ٣٦",
      "يَسۡمَعُونَۘ وَٱلۡمَوۡتَىٰ"
     ]
    ]
   ],
   [
    "ۚ",
    "الوقف والوصل سواء",
    "يجوز أن تقف أو تصل، بلا ترجيح لأحدهما.",
    [
     [
      "الكهف ١٣",
      "بِٱلۡحَقِّۚ إِنَّهُمۡ فِتۡيَةٌ"
     ]
    ]
   ],
   [
    "ۖ",
    "الوصل أولى",
    "لك أن تقف، لكن الأفضل أن تواصل القراءة.",
    [
     [
      "الأنعام ١٧",
      "إِلَّا هُوَۖ وَإِن يَمۡسَسۡكَ"
     ]
    ]
   ],
   [
    "ۗ",
    "الوقف أولى",
    "لك أن تصل، لكن الأفضل أن تقف عند العلامة.",
    [
     [
      "الكهف ٢٢",
      "إِلَّا قَلِيلࣱۗ فَلَا تُمَارِ"
     ]
    ]
   ],
   [
    "ۛ ۛ",
    "تعانق الوقف",
    "يجوز الوصل في الموضعين. إن وقفت على أحدهما فلا تقف على الآخر.",
    [
     [
      "البقرة ٢",
      "لَا رَيۡبَۛ فِيهِۛ هُدࣰى"
     ]
    ]
   ],
   [
    "ۜ",
    "سين السكت",
    "اقطع الصوت لحظة بلا نفس ثم أكمل. ومن مواضعه أيضًا: الكهف ١، يس ٥٢، والمطففين ١٤.",
    [
     [
      "القيامة ٢٧",
      "مَنۡۜ رَاقࣲ"
     ]
    ]
   ],
   [
    "ۙ",
    "لا: الوقف الممنوع في طبعة قديمة",
    "لا تتعمّد الوقف هنا. ظهرت في طبعة المدينة الأولى، وحُذفت في المراجعة اللاحقة.",
    [
     [
      "التوبة ٧٩",
      "فَيَسۡخَرُونَ مِنۡهُمۡۙ"
     ]
    ]
   ]
  ]
 },
 {
  "title": "الحركات والتنوين",
  "intro": "شكل العلامة وما بعدها يساعدان على معرفة طريقة النطق.",
  "cards": [
   [
    "َ ُ ِ",
    "الفتحة والضمة والكسرة",
    "حركات قصيرة: الفتحة والضمة فوق الحرف، والكسرة تحته.",
    [
     [
      "القارعة ١",
      "ٱلۡقَارِعَةُ"
     ]
    ]
   ],
   [
    "ّ",
    "الشدّة",
    "الحرف المشدّد يُنطق كحرفين: الأول ساكن والثاني متحرّك.",
    [
     [
      "البقرة ٣٠",
      "رَبُّكَ"
     ]
    ]
   ],
   [
    "ۡ",
    "السكون: رأس خاء بلا نقطة",
    "الحرف بلا حركة. هنا تُنطق النون واضحة ولا تُدغم.",
    [
     [
      "الفاتحة ٧",
      "أَنۡعَمۡتَ"
     ]
    ]
   ],
   [
    null,
    "ساكن بلا علامة وبعده شدّة",
    "يدخل الحرف الأول في الثاني إدغامًا كاملًا.",
    [
     [
      "البقرة ٢٦",
      "مِن رَّبِّهِمۡ"
     ]
    ]
   ],
   [
    null,
    "ساكن بلا علامة ولا شدّة بعده",
    "في الأمثلة: إدغام ناقص قبل الياء، وإخفاء قبل التاء.",
    [
     [
      "البقرة ٨",
      "مَن يَقُولُ"
     ],
     [
      "البقرة ٢٥",
      "مِن تَحۡتِهَا"
     ]
    ]
   ],
   [
    "ً ٌ ٍ",
    "التنوين المركّب",
    "تنوين الفتح أو الضم أو الكسر: تقارب الحركتين يدل على الإظهار عند الوصل.",
    [
     [
      "التوبة ١٢٨",
      "حَرِيصٌ عَلَيۡكُم"
     ]
    ]
   ],
   [
    "ࣰ ࣱ ࣲ",
    "التنوين المتتابع",
    "مع شدّة التالي: إدغام كامل. من دونها: إخفاء أو إدغام ناقص، بحسب الحرف التالي.",
    [
     [
      "البقرة ١٧٣",
      "غَفُورࣱ رَّحِيمٌ"
     ],
     [
      "البقرة ٢٥",
      "جَنَّٰتࣲ تَجۡرِي"
     ]
    ]
   ],
   [
    "ۢ",
    "الميم الصغيرة: الإقلاب",
    "قبل الباء تُقلب النون الساكنة أو التنوين ميمًا مخفاةً مع غنّة. وقد تُرسم الميم أسفل الحرف مع الكسر.",
    [
     [
      "البقرة ٢٧",
      "مِنۢ بَعۡدِ"
     ],
     [
      "فصّلت ٤٤",
      "مَّكَانِۭ بَعِيدࣲ"
     ]
    ]
   ]
  ]
 },
 {
  "title": "المدّ والحروف الصغيرة",
  "intro": "حروف تُنطق وإن صغرت، وحروف مكتوبة قد لا تُنطق.",
  "note": "من الاستثناءات: الألف الأخيرة في «سلاسلا» (الإنسان ٤) تُحذف وصلًا، ويجوز إثباتها أو حذفها وقفًا.",
  "cards": [
   [
    "ٓ",
    "علامة المدّ",
    "تمدّ الصوت أكثر من المدّ الطبيعي. في الأمثلة: مدّ متصل، ومنفصل، ولازم.",
    [
     [
      "البقرة ٦",
      "سَوَآءٌ"
     ],
     [
      "البقرة ٤",
      "بِمَآ أُنزِلَ"
     ],
     [
      "الفاتحة ٧",
      "ٱلضَّآلِّينَ"
     ]
    ]
   ],
   [
    "ٰ",
    "الألف الصغيرة",
    "تُنطق ألفًا حتى إذا رُسم مكانها حرف آخر، مثل الواو في «الصلاة».",
    [
     [
      "الفاتحة ٤",
      "مَٰلِكِ"
     ],
     [
      "البقرة ٣",
      "ٱلصَّلَوٰةَ"
     ]
    ]
   ],
   [
    "ۥ ۦ ۧ",
    "واو أو ياء صغيرة من أصل الكلمة",
    "تُنطق الواو أو الياء التي لم تُرسم حرفًا كاملًا، بحسب الموضع.",
    [
     [
      "البقرة ٢٥١",
      "دَاوُۥدُ"
     ],
     [
      "قريش ٢",
      "إِۦلَٰفِهِمۡ"
     ],
     [
      "البقرة ١٣٢",
      "إِبۡرَٰهِـۧمُ"
     ]
    ]
   ],
   [
    "ۨ",
    "النون الصغيرة",
    "نون من الكلمة تُنطق، وإن لم تُرسم حرفًا كاملًا.",
    [
     [
      "الأنبياء ٨٨",
      "نُـۨجِي"
     ]
    ]
   ],
   [
    "ۥ ۦ",
    "صلة هاء الضمير",
    "تُوصل الهاء بواو بعد الضم أو بياء بعد الكسر إذا وُضعت العلامة. لا صلة عند الوقف.",
    [
     [
      "الإسراء ١",
      "إِنَّهُۥ هُوَ"
     ],
     [
      "البقرة ٢٧",
      "مِيثَٰقِهِۦ"
     ]
    ]
   ],
   [
    "ٓ",
    "علامة المد مع الصلة",
    "إذا أتى بعدها همز وعليها علامة المد فهي صلة كبرى، وتُمد أربعًا أو خمس حركات من طريق الشاطبية. الصغرى حركتان.",
    [
     [
      "البقرة ٢٧",
      "بِهِۦٓ أَن يُوصَلَ"
     ]
    ]
   ],
   [
    "ٱ",
    "همزة الوصل: رأس صاد",
    "تُنطق عند بدء القراءة بها، وتسقط عند وصلها بما قبلها.",
    [
     [
      "الفاتحة ٢",
      "ٱلۡحَمۡدُ لِلَّهِ"
     ]
    ]
   ],
   [
    "ْ",
    "الصفر المستدير",
    "الحرف زائد في الرسم فلا يُنطق وصلًا ولا وقفًا. هنا فوق الألف بعد الواو.",
    [
     [
      "البقرة ٢٥",
      "ءَامَنُواْ"
     ]
    ]
   ],
   [
    "۠",
    "الصفر المستطيل القائم",
    "هذه الألف لا تُنطق وصلًا، وتُنطق عند الوقف على الكلمة.",
    [
     [
      "الأعراف ١٢",
      "أَنَا۠ خَيۡرࣱ"
     ]
    ]
   ]
  ]
 },
 {
  "title": "علامات خاصة وفواصل",
  "intro": "منها ما يدل على نطق خاص، ومنها ما يساعدك على تحديد الموضع.",
  "note": "الإشمام والإمالة والتسهيل تُتلقّى بالسماع والمشافهة. وقد تختلف هيئة بعض العلامات بين الطبعات.",
  "cards": [
   [
    "•",
    "الإمالة: نقطة تحت الحرف",
    "تُمال الفتحة نحو الكسرة، والألف نحو الياء.",
    [
     [
      "هود ٤١",
      "مَجۡرٜىٰهَا"
     ]
    ]
   ],
   [
    "•",
    "الإشمام: نقطة فوق الحرف",
    "في هذا الوجه تُضم الشفتان إشارة إلى الضمة من غير أن تُسمع. والوجه الآخر الاختلاس.",
    [
     [
      "يوسف ١١",
      "لَا تَأۡمَ۬نَّا"
     ]
    ]
   ],
   [
    "•",
    "التسهيل: نقطة بدل الهمزة",
    "تُنطق الهمزة الثانية بين الهمزة والألف.",
    [
     [
      "فصّلت ٤٤",
      "ءَا۬عۡجَمِيࣱّ"
     ]
    ]
   ],
   [
    "ۜ",
    "سين صغيرة فوق الصاد",
    "تُقرأ سينًا لا صادًا في هذا الموضع.",
    [
     [
      "البقرة ٢٤٥",
      "وَيَبۡصُۜطُ"
     ]
    ]
   ],
   [
    "ۜ",
    "سين صغيرة تحت الصاد",
    "تجوز الصاد والسين، وقراءة الصاد أشهر هنا.",
    [
     [
      "الطور ٣٧",
      "ٱلۡمُصَۣيۡطِرُونَ"
     ]
    ]
   ],
   [
    "۩",
    "سجدة التلاوة",
    "الخط فوق الكلمة يدلّ على سبب السجدة، والرمز يبيّن الموضع الذي يُسجد عنده.",
    [
     [
      "العلق ١٩",
      "وَٱسۡجُدۡۤ وَٱقۡتَرِب۩"
     ]
    ]
   ],
   [
    null,
    "زخرفة فيها رقم الآية",
    "تدل على نهاية الآية، والرقم هو ترتيبها في السورة.",
    [
     [
      "الكوثر ١",
      "ٱلۡكَوۡثَرَ ۝١"
     ]
    ]
   ],
   [
    "۞",
    "علامة تقسيم القراءة",
    "لبداية الجزء، أو الحزب، أو رُبع الحزب أو نصفه أو ثلاثة أرباعه. الهامش يبيّن القسم.",
    [
     [
      "البقرة ٢٦ · ربع الحزب",
      "۞ إِنَّ ٱللَّهَ"
     ],
     [
      "البقرة ١٤٢ · أول الجزء الثاني",
      "۞ سَيَقُولُ ٱلسُّفَهَآءُ"
     ]
    ]
   ]
  ]
 }
];
const marksGuideEnglish=[
 {intro:'These marks tell you where to stop and where to continue reading.',note:'A brief pause is different from a stop. At “Māliyah halak” (Al-Haqqah 69:28–29), either pause briefly and pronounce both sounds clearly, or assimilate them without pausing.',cards:[
 ['Required stop','Stop at this mark so joining the words does not obscure the meaning.'],['Stop or continue','You may stop or continue. Neither is preferred.'],['Continuing is preferred','You may stop, but it is better to continue.'],['Stopping is preferred','You may continue, but it is better to stop at the mark.'],['Paired stop marks','You may continue through both. If you stop at one, do not stop at the other.'],['Brief pause (sakt)','Pause the sound briefly without taking a breath, then continue. Other examples: Al-Kahf 18:1, Ya-Sin 36:52, and Al-Mutaffifin 83:14.'],['Do not stop (older edition)','Do not deliberately stop here. This mark appeared in the first Madinah edition and was removed in the revision.']]},
 {intro:'The shape of a mark and what follows it help you pronounce the letter.',cards:[
 ['Fathah, dammah, and kasrah','These are short vowels. Fathah and dammah appear above the letter; kasrah goes underneath.'],['Shaddah','Pronounce a letter with shaddah twice: the first without a vowel and the second with a vowel.'],['Sukun: a dotless kha head','The letter has no vowel. In this example, pronounce the nun clearly rather than merging it.'],['Unmarked consonant followed by shaddah','Merge the first letter completely into the second.'],['Unmarked consonant without a following shaddah','The examples show partial assimilation before ya and concealment before ta.'],['Stacked tanween','The two vowel marks close together indicate clear pronunciation when continuing.'],['Offset tanween','A following shaddah indicates complete assimilation. Without it, the next letter determines whether to conceal or partly assimilate.'],['Small mim: iqlab','Before ba, an unvowelled nun or tanween becomes a concealed mim with nasalization. With kasrah, the mim may appear below the letter.']]},
 {intro:'Some letters are pronounced even when written small; others are written but may be silent.',note:'One exception is the last alif in “salāsilā” (Al-Insan 76:4). Omit it when continuing. When stopping, it may be pronounced or omitted.',cards:[
 ['Madd mark','Extend the sound beyond the natural length. The examples show connected, separated, and obligatory madd.'],['Small alif','Pronounce an alif even if another letter is written in its place, as in the example with waw.'],['Small waw or ya belonging to the word','Pronounce the small waw or ya as appropriate even when it is not written as a full-sized letter.'],['Small nun','Pronounce the nun that belongs to the word even when it is not written as a full-sized letter.'],['Connecting the pronominal ha','If marked, connect ha with waw after a dammah or with ya after a kasrah. Do not connect when stopping.'],['Madd with the connected ha','If a hamzah follows and a madd mark is shown, this is the longer connection: four or five counts in the Shatibiyyah reading. The shorter connection is two counts.'],['Hamzat al-wasl: a small sad head','Pronounce it when beginning at the word, and omit it when connecting to the preceding word.'],['Round zero','The written letter is silent whether you stop or continue. Here the mark sits above the alif after waw.'],['Upright oval zero','Omit this alif when continuing and pronounce it when stopping on the word.']]},
 {intro:'Some marks indicate a special pronunciation; others help you find your place.',note:'Learn ishmam, imalah, and tashil by listening to and reciting with a teacher. Some marks may look different in other editions.',cards:[
 ['Imalah: dot below the letter','Incline the fathah toward kasrah and the alif toward ya.'],['Ishmam: dot above the letter','Round the lips to indicate the dammah without sounding it. The alternative is a shortened vowel (ikhtilas).'],['Tashil: dot in place of hamzah','Pronounce the second hamzah between a hamzah and an alif.'],['Small sin above sad','Pronounce a sin instead of a sad here.'],['Small sin below sad','Either sad or sin is permitted here; sad is more common.'],['Prostration of recitation','The line above the word shows the reason for prostration. The symbol shows where to prostrate.'],['Ornament with verse number','This marks the end of a verse. The number gives its order within the surah.'],['Reading division marker','This can mark the start of a Juz, a Hizb, or one quarter, half, or three quarters of a Hizb. The margin identifies the division.']]}
];

const marksGuidePages=[['الوقف والسكت','Pauses and stops'],['الحركات والتنوين','Vowels and tanween'],['المدّ والحروف الصغيرة','Elongation and small letters'],['علامات خاصة وفواصل','Special marks and dividers']];
const marksGuideEscape=value=>String(value).replace(/[&<>"']/g,char=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[char]));
function marksGuideEntry(){
 return `<button class="ml-tile mglass-tile mmarks-entry" type="button" data-ml-go="mushaf-marks"><img class="m-color m-color-glass" src="mushaf-marks/icon.svg" alt="" aria-hidden="true" draggable="false" decoding="async"><strong>${mlaunchT('دليل علامات المصحف','Mushaf marks guide')}</strong><small>${mlaunchT('معاني العلامات مع أمثلة','What the marks mean')}</small></button>`;
}
function marksGuideArticle(i){
 const page=marksGuideText[i],en=mlaunchEnglish(),copy=marksGuideEnglish[i],text=marksGuideEscape;
 const refText=ref=>{if(!en)return ref;const m=ref.match(/^(.+?) ([\u0660-\u0669]+)(.*)$/u);if(!m)return ref;
 const name=DATA.surahs.find(s=>norm(s.name)===norm(m[1]))?.en||m[1];
 const suffix=m[3].includes('\u0631\u0628\u0639')?' · quarter Hizb':m[3]?' · start of Juz 2':'';
 return name+' '+m[2].replace(/[\u0660-\u0669]/g,n=>n.charCodeAt(0)-0x660)+suffix;};
 const high=new Set(['ۘ','ۚ','ۖ','ۗ','ۛ','ۜ','ۙ']);
 const low=new Set(['ّ','ۡ','ْ','۠','ٓ']);
 const badge=mark=>mark?`<span class="mmarks-symbol" aria-hidden="true">${mark.split(' ').map(s=>`<span${high.has(s)?' data-high':low.has(s)?' data-low':''}>${text(/^\p{Mark}/u.test(s)?'\u00a0'+s:s)}</span>`).join('')}</span>`:'';
 return `<article class="mmarks-sheet" lang="${en?'en':'ar'}" dir="${en?'ltr':'rtl'}" aria-labelledby="mmarks-section-title"><header class="mmarks-sheet-head"><p class="mmarks-sheet-brand">${mlaunchT("دليل مصحفي الشامل","Mushafi Al-Shamel guide")}</p><p class="mmarks-sheet-edition">${mlaunchT("علامات مصحف المدينة · حفص عن عاصم","Madinah Mushaf marks · Hafs from Asim")}</p><h2 id="mmarks-section-title">${text(en?marksGuidePages[i][1]:page.title)}</h2><p class="mmarks-section-copy">${text(en?copy.intro:page.intro)}</p></header>${page.cards.map(([mark,title,description,examples],j)=>`<section class="mmarks-text-card"><h3>${badge(mark)}<span>${text(en?copy.cards[j][0]:title)}</span></h3><p>${text(en?copy.cards[j][1]:description)}</p><div class="mmarks-examples">${examples.map(([ref,snippet])=>`<figure><blockquote lang="ar" dir="rtl" translate="no">${text(snippet)}</blockquote><figcaption>${text(refText(ref))}</figcaption></figure>`).join('')}</div></section>`).join('')}${page.note?`<aside class="mmarks-note">${text(en?copy.note:page.note)}</aside>`:''}</article>`;
}
function marksGuideView(){
 const t=mlaunchT;
 return `<section class="ml-shell mglass-shell mmarks-main" aria-labelledby="mmarks-title"><button class="ml-back mglass-back" type="button" data-mmarks-back>${mlaunchI('arrow')}${t('القرآن الكريم','The Holy Quran')}</button><header class="mglass-top"><span>${t('مصحفي الشامل','Mushafi Al-Shamel')}</span><h1 id="mmarks-title" tabindex="-1">${t('دليل علامات المصحف','Mushaf marks guide')}</h1></header><p class="mmarks-intro">${t('علامات مصحف المدينة، رواية حفص عن عاصم.','The marks in the Madinah Mushaf, Hafs an Asim.')}</p><div class="mmarks-tabs" role="group" aria-label="${t('أقسام الدليل','Guide sections')}">${marksGuidePages.map(([ar,en],i)=>`<button type="button" data-mmarks-page="${i}" aria-controls="mmarks-card" aria-pressed="${i===0}">${t(ar,en)}</button>`).join('')}</div><div class="mmarks-actions"><span id="mmarks-count" aria-live="polite" aria-atomic="true">${t('١ من ٤','1 of 4')}</span><button class="mmarks-zoom" type="button" data-mmarks-zoom aria-controls="mmarks-card" aria-pressed="false">${t('تكبير','Zoom in')}</button></div><div id="mmarks-card" class="mmarks-card" data-zoom="false">${marksGuideArticle(0)}</div></section>`;
}
document.addEventListener('click',e=>{
 if(e.target.closest('[data-mmarks-back]')){internalBack(()=>go('quran'));return;}
 const target=e.target.closest('[data-mmarks-page]');
 if(target){
  const i=Number(target.dataset.mmarksPage);if(!marksGuidePages[i]||target.getAttribute('aria-pressed')==='true')return;
  const screen=target.closest('.mmarks-main');
  for(const button of screen.querySelectorAll('[data-mmarks-page]'))button.setAttribute('aria-pressed',String(button===target));
  screen.querySelector('#mmarks-card').innerHTML=marksGuideArticle(i);
  screen.querySelector('#mmarks-count').textContent=mlaunchT(`${ard(i+1)} من ٤`,`${i+1} of 4`);return;
 }
 const zoom=e.target.closest('[data-mmarks-zoom]');if(!zoom)return;
 const screen=zoom.closest('.mmarks-main').querySelector('#mmarks-card'),on=screen.dataset.zoom!=='true';screen.dataset.zoom=String(on);zoom.setAttribute('aria-pressed',String(on));zoom.textContent=on?mlaunchT('الحجم العادي','Reset zoom'):mlaunchT('تكبير','Zoom in');
});
