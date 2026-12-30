// src/rules/meta.ts
var RULE_META = {
  "izhar-halqi": {
    name: { arabic: "الإظهار الحلقي", transliteration: "iẓhār ḥalqī", english: "clear pronunciation (throat letters)" },
    citation: { text: "tuhfah", lines: [7, 8] },
    waqfDependent: false,
    derivation: "nūn sākinah/tanwīn followed by throat letter {n} → iẓhār (pronounce the nūn clearly)",
    derivationAr: "نون ساكنة أو تنوين وبعدها حرف حلقي {n} ← إظهار: تُنطق النون واضحة"
  },
  "idgham-bighunnah": {
    name: { arabic: "الإدغام بغنة", transliteration: "idghām bi-ghunnah", english: "merging with nasalization" },
    citation: { text: "tuhfah", lines: [9, 10, 11] },
    waqfDependent: false,
    derivation: "nūn sākinah/tanwīn followed across the word boundary by {n} (of ينمو) → idghām with ghunnah",
    derivationAr: "نون ساكنة أو تنوين وبعدها {n} من حروف (ينمو) في أول الكلمة التالية ← إدغام بغنة"
  },
  "izhar-mutlaq": {
    name: { arabic: "الإظهار المطلق", transliteration: "iẓhār muṭlaq", english: "absolute clarity (same-word/fawātiḥ exception)" },
    citation: { text: "tuhfah", lines: [11] },
    waqfDependent: false,
    derivation: "nūn sākinah before {n} in the same word (or fawātiḥ nūn) → no idghām; pronounce clearly",
    derivationAr: "نون ساكنة قبل {n} في كلمة واحدة (أو نون الفواتح) ← لا إدغام؛ تُنطق واضحة"
  },
  "idgham-bila-ghunnah": {
    name: { arabic: "الإدغام بلا غنة", transliteration: "idghām bilā ghunnah", english: "merging without nasalization" },
    citation: { text: "tuhfah", lines: [12] },
    waqfDependent: false,
    derivation: "nūn sākinah/tanwīn followed by {n} → full idghām without ghunnah",
    derivationAr: "نون ساكنة أو تنوين وبعدها {n} ← إدغام كامل بلا غنة"
  },
  iqlab: {
    name: { arabic: "الإقلاب", transliteration: "iqlāb", english: "conversion to mīm" },
    citation: { text: "tuhfah", lines: [13] },
    waqfDependent: false,
    derivation: "nūn sākinah/tanwīn followed by ب → the nūn is converted to a concealed mīm with ghunnah",
    derivationAr: "نون ساكنة أو تنوين وبعدها باء ← تُقلب النون ميمًا مُخفاة بغنة"
  },
  "ikhfa-haqiqi": {
    name: { arabic: "الإخفاء الحقيقي", transliteration: "ikhfāʾ ḥaqīqī", english: "concealment" },
    citation: { text: "tuhfah", lines: [14, 15, 16] },
    waqfDependent: false,
    derivation: "nūn sākinah/tanwīn followed by {n} (one of the fifteen ikhfāʾ letters) → conceal the nūn with ghunnah",
    derivationAr: "نون ساكنة أو تنوين وبعدها {n} من حروف الإخفاء الخمسة عشر ← إخفاء النون بغنة"
  },
  "ghunnah-mushaddadah": {
    name: { arabic: "غنة الميم والنون المشددتين", transliteration: "ghunnah mushaddadah", english: "nasalization of doubled mīm/nūn" },
    citation: { text: "tuhfah", lines: [17] },
    waqfDependent: false,
    derivation: "{t} bears shaddah → obligatory ghunnah (two counts)",
    derivationAr: "{t} مشدَّدة ← غنة واجبة بمقدار حركتين"
  },
  "ikhfa-shafawi": {
    name: { arabic: "الإخفاء الشفوي", transliteration: "ikhfāʾ shafawī", english: "labial concealment" },
    citation: { text: "tuhfah", lines: [19, 20] },
    waqfDependent: false,
    derivation: "mīm sākinah followed by ب → conceal the mīm with ghunnah",
    derivationAr: "ميم ساكنة وبعدها باء ← إخفاء الميم بغنة"
  },
  "idgham-shafawi": {
    name: { arabic: "الإدغام الشفوي", transliteration: "idghām shafawī", english: "labial merging (mithlayn ṣaghīr)" },
    citation: { text: "tuhfah", lines: [21] },
    waqfDependent: false,
    derivation: "mīm sākinah followed by م → merge with ghunnah",
    derivationAr: "ميم ساكنة وبعدها ميم ← إدغام بغنة"
  },
  "izhar-shafawi": {
    name: { arabic: "الإظهار الشفوي", transliteration: "iẓhār shafawī", english: "labial clarity" },
    citation: { text: "tuhfah", lines: [22, 23] },
    waqfDependent: false,
    derivation: "mīm sākinah followed by {n} → pronounce the mīm clearly (take extra care before و and ف)",
    derivationAr: "ميم ساكنة وبعدها {n} ← تُنطق الميم واضحة (والحذر أشد عند الواو والفاء)"
  },
  "lam-qamariyyah": {
    name: { arabic: "اللام القمرية", transliteration: "lām qamariyyah", english: "moon lām (clear)" },
    citation: { text: "tuhfah", lines: [24, 25, 28] },
    waqfDependent: false,
    derivation: "definite-article lām before moon letter {n} → pronounce the lām clearly",
    derivationAr: "لام التعريف قبل حرف قمري {n} ← تُنطق اللام واضحة"
  },
  "lam-shamsiyyah": {
    name: { arabic: "اللام الشمسية", transliteration: "lām shamsiyyah", english: "sun lām (assimilated)" },
    citation: { text: "tuhfah", lines: [26, 27, 28] },
    waqfDependent: false,
    derivation: "definite-article lām before sun letter {n} → the lām assimilates; the following letter is doubled",
    derivationAr: "لام التعريف قبل حرف شمسي {n} ← تُدغم اللام ويُشدَّد الحرف التالي"
  },
  "lam-jalalah-tafkhim": {
    name: { arabic: "تفخيم لام لفظ الجلالة", transliteration: "lām al-jalālah mufakhkhamah", english: "heavy lām of Allāh" },
    citation: { text: "jazariyyah", lines: [43] },
    waqfDependent: false,
    derivation: "the lām of lafẓ al-jalālah preceded by fatḥah/ḍammah → tafkhīm (heavy)",
    derivationAr: "لام لفظ الجلالة مسبوقة بفتح أو ضم ← تفخيم"
  },
  "lam-jalalah-tarqiq": {
    name: { arabic: "ترقيق لام لفظ الجلالة", transliteration: "lām al-jalālah muraqqaqah", english: "light lām of Allāh" },
    citation: { text: "jazariyyah", lines: [43] },
    waqfDependent: false,
    derivation: "the lām of lafẓ al-jalālah preceded by kasrah → tarqīq (light)",
    derivationAr: "لام لفظ الجلالة مسبوقة بكسر ← ترقيق"
  },
  "tafkhim-istila": {
    name: { arabic: "تفخيم حروف الاستعلاء", transliteration: "tafkhīm ḥurūf al-istiʿlāʾ", english: "heavy (elevated) letters" },
    citation: { text: "jazariyyah", lines: [21, 44] },
    waqfDependent: false,
    derivation: "{t} is one of the seven istiʿlāʾ letters (خص ضغط قظ) → always pronounced heavy (tafkhīm)",
    derivationAr: "{t} من حروف الاستعلاء السبعة (خص ضغط قظ) ← مفخَّم دائمًا"
  },
  "ra-tafkhim": {
    name: { arabic: "تفخيم الراء", transliteration: "tafkhīm al-rāʾ", english: "heavy rāʾ" },
    citation: { text: "jazariyyah", lines: [40, 41] },
    waqfDependent: false,
    derivation: "rāʾ {t}: fatḥah/ḍammah, or sākinah after fatḥ/ḍamm, or after a non-original kasrah, or before an istiʿlāʾ letter → tafkhīm",
    derivationAr: "الراء {t}: مفتوحة أو مضمومة، أو ساكنة بعد فتح أو ضم، أو بعد كسر عارض، أو قبل حرف استعلاء ← تفخيم"
  },
  "ra-tarqiq": {
    name: { arabic: "ترقيق الراء", transliteration: "tarqīq al-rāʾ", english: "light rāʾ" },
    citation: { text: "jazariyyah", lines: [40, 41, 42] },
    waqfDependent: false,
    derivation: "rāʾ {t}: kasrah, or sākinah after an original kasrah with no istiʿlāʾ letter following → tarqīq",
    derivationAr: "الراء {t}: مكسورة، أو ساكنة بعد كسر أصلي وليس بعدها حرف استعلاء ← ترقيق"
  },
  "ra-takrir": {
    name: { arabic: "إخفاء تكرير الراء المشددة", transliteration: "ikhfāʾ takrīr al-rāʾ", english: "suppress the trill of doubled rāʾ" },
    citation: { text: "jazariyyah", lines: [42] },
    waqfDependent: false,
    derivation: "doubled rāʾ {t}: conceal the letter's natural trill (takrīr): one contact of the tongue, not a roll",
    derivationAr: "راء مشدَّدة {t}: يُخفى التكرير: ضربة واحدة للسان لا رعشة"
  },
  "bayan-dad-zha": {
    name: { arabic: "بيان الضاد والظاء عند التلاقي", transliteration: "bayān al-ḍād wa-l-ẓāʾ", english: "obligatory distinction of ḍād and ẓāʾ in contact" },
    citation: { text: "jazariyyah", lines: [59] },
    waqfDependent: false,
    derivation: "ض and ظ meet at {t}: pronounce each distinctly; merging them is prohibited (البيان لازم)",
    derivationAr: "التقاء الضاد والظاء في {t} ← يجب بيان كلٍّ منهما؛ وإدغامهما ممنوع"
  },
  rawm: {
    name: { arabic: "الروم", transliteration: "rawm", english: "vowel-hinting at the stop (permitted)" },
    citation: { text: "jazariyyah", lines: [103, 104] },
    waqfDependent: true,
    derivation: "stopping on a ḍammah or kasrah: rawm (pronouncing a weakened third of the vowel) is a transmitted option",
    derivationAr: "الوقف على ضم أو كسر: الرَّوم (الإتيان بثلث الحركة بصوت خفي) وجه منقول"
  },
  ishmam: {
    name: { arabic: "الإشمام", transliteration: "ishmām", english: "lip-rounding at the stop (permitted)" },
    citation: { text: "jazariyyah", lines: [104] },
    waqfDependent: true,
    derivation: "stopping on a ḍammah: ishmām (soundless lip-rounding after the sukūn) is a transmitted option",
    derivationAr: "الوقف على ضم: الإشمام (ضم الشفتين بلا صوت بعد السكون) وجه منقول"
  },
  "waqf-ta-maftuha": {
    name: { arabic: "الوقف على التاء المرسومة مفتوحة", transliteration: "al-tāʾ al-maftūḥah", english: "stop with tāʾ (open-tāʾ rasm)" },
    citation: { text: "jazariyyah", lines: [93, 94, 95, 96, 97, 98, 99] },
    waqfDependent: true,
    derivation: "this feminine tāʾ is written open in the rasm ({t}): stopping here keeps the tāʾ sound (not hāʾ)",
    derivationAr: "هذه التاء مرسومة مفتوحة ({t}) ← الوقف عليها بالتاء لا بالهاء"
  },
  "idgham-mithlayn": {
    name: { arabic: "إدغام المثلين", transliteration: "idghām mithlayn", english: "merging of identical letters" },
    citation: { text: "tuhfah", lines: [30, 33] },
    waqfDependent: false,
    derivation: "{t} sākin followed by an identical letter → merge (mithlayn ṣaghīr)",
    derivationAr: "{t} ساكن وبعده حرف مماثل ← إدغام (مثلان صغير)"
  },
  "idgham-mutajanisayn": {
    name: { arabic: "إدغام المتجانسين", transliteration: "idghām mutajānisayn", english: "merging of same-articulation letters" },
    citation: { text: "tuhfah", lines: [32, 33] },
    waqfDependent: false,
    derivation: "{t} sākin followed by {n} (same makhraj, different ṣifāt) → merge",
    derivationAr: "{t} ساكن وبعده {n} (اتحاد المخرج واختلاف الصفات) ← إدغام"
  },
  "idgham-mutaqaribayn": {
    name: { arabic: "إدغام المتقاربين", transliteration: "idghām mutaqāribayn", english: "merging of near-articulation letters" },
    citation: { text: "tuhfah", lines: [31, 33] },
    waqfDependent: false,
    derivation: "{t} sākin followed by {n} (close makhraj/ṣifāt) → merge",
    derivationAr: "{t} ساكن وبعده {n} (تقارب المخرج أو الصفات) ← إدغام"
  },
  "qalqalah-sughra": {
    name: { arabic: "القلقلة الصغرى", transliteration: "qalqalah ṣughrā", english: "minor echoing" },
    citation: { text: "jazariyyah", lines: [23, 38] },
    waqfDependent: false,
    derivation: "{t} (of قطب جد) is sākin mid-flow → light qalqalah bounce",
    derivationAr: "{t} من حروف (قطب جد) ساكن في وسط الكلام ← قلقلة صغرى"
  },
  "qalqalah-kubra": {
    name: { arabic: "القلقلة الكبرى", transliteration: "qalqalah kubrā", english: "major echoing (at stop)" },
    citation: { text: "jazariyyah", lines: [23, 38] },
    waqfDependent: true,
    derivation: "{t} (of قطب جد) ends the utterance at a stop → strong qalqalah bounce",
    derivationAr: "{t} من حروف (قطب جد) في آخر الوقف ← قلقلة كبرى"
  },
  "madd-tabii": {
    name: { arabic: "المد الطبيعي", transliteration: "madd ṭabīʿī", english: "natural lengthening (2 counts)" },
    citation: { text: "tuhfah", lines: [35, 36, 37, 39, 40] },
    waqfDependent: false,
    derivation: "madd letter {t} with no hamzah or sukūn cause → natural madd of two counts",
    derivationAr: "حرف مد {t} بلا همز ولا سكون بعده ← مد طبيعي بمقدار حركتين"
  },
  "madd-badal": {
    name: { arabic: "مد البدل", transliteration: "madd badal", english: "substitute lengthening (2 counts)" },
    citation: { text: "tuhfah", lines: [46] },
    waqfDependent: false,
    derivation: "hamzah precedes the madd letter {t} with no further cause → madd badal, two counts",
    derivationAr: "همزة قبل حرف المد {t} ولا سبب بعده ← مد بدل، حركتان"
  },
  "madd-muttasil": {
    name: { arabic: "المد الواجب المتصل", transliteration: "madd wājib muttaṣil", english: "obligatory connected lengthening (4–5 counts)" },
    citation: { text: "tuhfah", lines: [42, 43] },
    waqfDependent: false,
    derivation: "madd letter {t} followed by hamzah in the same word → obligatory madd (4–5 counts)",
    derivationAr: "حرف مد {t} وبعده همزة في الكلمة نفسها ← مد واجب متصل (٤–٥ حركات)"
  },
  "madd-munfasil": {
    name: { arabic: "المد الجائز المنفصل", transliteration: "madd jāʾiz munfaṣil", english: "permitted separated lengthening (4–5 counts)" },
    citation: { text: "tuhfah", lines: [42, 44] },
    waqfDependent: false,
    derivation: "madd letter {t} at word end, next word begins with hamzah → permitted madd (4–5 counts)",
    derivationAr: "حرف مد {t} في آخر الكلمة والهمزة في أول الكلمة التالية ← مد جائز منفصل (٤–٥ حركات)"
  },
  "madd-arid-lissukun": {
    name: { arabic: "المد العارض للسكون", transliteration: "madd ʿāriḍ lil-sukūn", english: "lengthening before pause-sukūn (2/4/6 counts)" },
    citation: { text: "tuhfah", lines: [45] },
    waqfDependent: true,
    derivation: "madd letter {t} before the final letter of a stopped-on word → 2, 4 or 6 counts at the pause",
    derivationAr: "حرف مد {t} قبل الحرف الأخير من كلمة موقوف عليها ← حركتان أو ٤ أو ٦ عند الوقف"
  },
  "madd-lin": {
    name: { arabic: "مد اللين", transliteration: "madd līn", english: "soft-letter lengthening at pause" },
    citation: { text: "tuhfah", lines: [41, 45] },
    waqfDependent: true,
    derivation: "līn letter {t} (و/ي sākin after fatḥah) before a pause-sukūn → 2, 4 or 6 counts",
    derivationAr: "حرف لين {t} (واو أو ياء ساكنة بعد فتح) قبل سكون الوقف ← حركتان أو ٤ أو ٦"
  },
  "madd-lazim-kalimi-muthaqqal": {
    name: { arabic: "المد اللازم الكلمي المثقل", transliteration: "madd lāzim kalimī muthaqqal", english: "required word lengthening, heavy (6 counts)" },
    citation: { text: "tuhfah", lines: [47, 48, 49, 50, 52] },
    waqfDependent: false,
    derivation: "madd letter {t} followed in the word by a shaddah-doubled letter → required madd, six counts",
    derivationAr: "حرف مد {t} وبعده حرف مشدَّد في الكلمة ← مد لازم كلمي مثقَّل، ست حركات"
  },
  "madd-lazim-kalimi-mukhaffaf": {
    name: { arabic: "المد اللازم الكلمي المخفف", transliteration: "madd lāzim kalimī mukhaffaf", english: "required word lengthening, light (6 counts)" },
    citation: { text: "tuhfah", lines: [47, 48, 49, 50, 52] },
    waqfDependent: false,
    derivation: "madd letter {t} followed in the word by an original sukūn → required madd, six counts",
    derivationAr: "حرف مد {t} وبعده سكون أصلي في الكلمة ← مد لازم كلمي مخفَّف، ست حركات"
  },
  "madd-lazim-harfi-muthaqqal": {
    name: { arabic: "المد اللازم الحرفي المثقل", transliteration: "madd lāzim ḥarfī muthaqqal", english: "required letter-name lengthening, heavy (6 counts)" },
    citation: { text: "tuhfah", lines: [51, 52, 53, 54] },
    waqfDependent: false,
    derivation: "fawātiḥ letter {t}: its three-letter name has a medial madd and its final assimilates into the next letter → six counts, heavy",
    derivationAr: "حرف من الفواتح {t}: اسمه ثلاثي وسطه حرف مد وآخره يُدغم فيما بعده ← ست حركات، مثقَّل"
  },
  "madd-lazim-harfi-mukhaffaf": {
    name: { arabic: "المد اللازم الحرفي المخفف", transliteration: "madd lāzim ḥarfī mukhaffaf", english: "required letter-name lengthening, light (6 counts)" },
    citation: { text: "tuhfah", lines: [51, 52, 53, 54] },
    waqfDependent: false,
    derivation: "fawātiḥ letter {t}: its three-letter name has a medial madd with original sukūn → six counts",
    derivationAr: "حرف من الفواتح {t}: اسمه ثلاثي وسطه حرف مد وآخره ساكن أصلي ← ست حركات"
  },
  "madd-iwad": {
    name: { arabic: "مد العوض", transliteration: "madd ʿiwaḍ", english: "substitution lengthening at stop (2 counts)" },
    citation: { text: "jazariyyah", lines: [103] },
    waqfDependent: true,
    derivation: "stopping on tanwīn fatḥ: the tanwīn is replaced by an alif of two counts",
    derivationAr: "الوقف على تنوين الفتح: يُبدل التنوين ألفًا بمقدار حركتين"
  },
  "hamzat-wasl": {
    name: { arabic: "همزة الوصل", transliteration: "hamzat al-waṣl", english: "connective hamzah" },
    citation: { text: "jazariyyah", lines: [100, 101, 102] },
    waqfDependent: false,
    derivation: "connective hamzah ٱ: written but silent in connected recitation",
    derivationAr: "همزة وصل ٱ: تُكتب ولا تُنطق في وصل الكلام"
  },
  silent: {
    name: { arabic: "حرف لا يُنطق", transliteration: "ḥarf ṣāmit", english: "orthographically silent letter" },
    citation: { text: "jazariyyah", lines: [7, 8] },
    waqfDependent: false,
    derivation: "letter written in the rasm but not recited",
    derivationAr: "حرف مرسوم في المصحف لا يُنطق"
  },
  sakt: {
    name: { arabic: "السكت", transliteration: "sakt", english: "breathless pause" },
    citation: { text: "jazariyyah", lines: [72] },
    waqfDependent: false,
    derivation: "transmitted sakt site of Ḥafṣ: a brief breathless pause; blocks assimilation across it",
    derivationAr: "موضع سكت منقول عن حفص: وقفة لطيفة بلا تنفس؛ تمنع الإدغام عبرها"
  }
};

// src/chars.ts
var HAMZA = 1569;
var ALEF_HAMZA_ABOVE = 1571;
var WAW_HAMZA = 1572;
var ALEF_HAMZA_BELOW = 1573;
var YEH_HAMZA = 1574;
var ALEF = 1575;
var BEH = 1576;
var TEH_MARBUTA = 1577;
var TEH = 1578;
var THEH = 1579;
var JEEM = 1580;
var HAH = 1581;
var KHAH = 1582;
var DAL = 1583;
var THAL = 1584;
var REH = 1585;
var ZAIN = 1586;
var SEEN = 1587;
var SHEEN = 1588;
var SAD = 1589;
var DAD = 1590;
var TAH = 1591;
var ZAH = 1592;
var AIN = 1593;
var GHAIN = 1594;
var FEH = 1601;
var QAF = 1602;
var KAF = 1603;
var LAM = 1604;
var MEEM = 1605;
var NOON = 1606;
var HEH = 1607;
var WAW = 1608;
var ALEF_MAKSURA = 1609;
var YEH = 1610;
var HAMZAT_WASL = 1649;
var DAGGER_ALIF = 1648;
var SMALL_WAW = 1765;
var SMALL_YEH = 1766;
var SMALL_HIGH_YEH = 1767;
var SMALL_HIGH_NOON = 1768;
var TATWEEL = 1600;
var BASE_LETTERS = /* @__PURE__ */ new Set([
  HAMZA,
  ALEF_HAMZA_ABOVE,
  WAW_HAMZA,
  ALEF_HAMZA_BELOW,
  YEH_HAMZA,
  ALEF,
  BEH,
  TEH_MARBUTA,
  TEH,
  THEH,
  JEEM,
  HAH,
  KHAH,
  DAL,
  THAL,
  REH,
  ZAIN,
  SEEN,
  SHEEN,
  SAD,
  DAD,
  TAH,
  ZAH,
  AIN,
  GHAIN,
  FEH,
  QAF,
  KAF,
  LAM,
  MEEM,
  NOON,
  HEH,
  WAW,
  ALEF_MAKSURA,
  YEH,
  HAMZAT_WASL
]);
var FATHATAN = 1611;
var DAMMATAN = 1612;
var KASRATAN = 1613;
var FATHA = 1614;
var DAMMA = 1615;
var KASRA = 1616;
var SHADDA = 1617;
var SUKUN = 1618;
var HAMZA_ABOVE = 1620;
var VOWEL_MARKS = /* @__PURE__ */ new Set([FATHA, DAMMA, KASRA]);
var TANWIN_MARKS = /* @__PURE__ */ new Set([FATHATAN, DAMMATAN, KASRATAN]);
var SILENT_ALWAYS = 1759;
var SILENT_IN_WASL = 1760;
var SEEN_SUBST_HIGH = 1756;
var SEEN_SUBST_LOW = 1763;
var IMALA = 1770;
var ISHMAM = 1771;
var TASHIL = 1772;
var ORTHO_MARKS = /* @__PURE__ */ new Set([
  SILENT_ALWAYS,
  SILENT_IN_WASL,
  SEEN_SUBST_HIGH,
  SEEN_SUBST_LOW,
  IMALA,
  ISHMAM,
  TASHIL
]);
var MADDAH = 1619;
var SMALL_HIGH_MEEM = 1762;
var SMALL_LOW_MEEM = 1773;
var HINT_MARKS = /* @__PURE__ */ new Set([MADDAH, SMALL_HIGH_MEEM, SMALL_LOW_MEEM]);
var SPACE = 32;
var WAQF_MARKS = /* @__PURE__ */ new Set([
  1750,
  // ۖ ṣalā - continuation preferred
  1751,
  // ۗ qalā - stop preferred
  1752,
  // ۘ mīm - stop obligatory (lāzim)
  1753,
  // ۙ lā - do not stop
  1754,
  // ۚ jīm - stop permitted
  1755,
  // ۛ three dots - muʿānaqah pair
  1769
  // ۩ sajdah
]);
var THROAT_LETTERS = /* @__PURE__ */ new Set([HAMZA, HEH, AIN, HAH, GHAIN, KHAH]);
var YANMU = /* @__PURE__ */ new Set([YEH, NOON, MEEM, WAW]);
var LAM_REH = /* @__PURE__ */ new Set([LAM, REH]);
var IKHFA_LETTERS = /* @__PURE__ */ new Set([
  SAD,
  THAL,
  THEH,
  KAF,
  JEEM,
  SHEEN,
  QAF,
  SEEN,
  DAL,
  TAH,
  ZAIN,
  FEH,
  TEH,
  DAD,
  ZAH
]);
var QALQALAH_LETTERS = /* @__PURE__ */ new Set([QAF, TAH, BEH, JEEM, DAL]);
var QAMARI_LETTERS = /* @__PURE__ */ new Set([
  ALEF,
  HAMZA,
  ALEF_HAMZA_ABOVE,
  ALEF_HAMZA_BELOW,
  // hamza-family word starts
  BEH,
  GHAIN,
  HAH,
  JEEM,
  KAF,
  WAW,
  KHAH,
  FEH,
  AIN,
  QAF,
  YEH,
  MEEM,
  HEH
]);
var SHAMSI_LETTERS = /* @__PURE__ */ new Set([
  TAH,
  THEH,
  SAD,
  REH,
  TEH,
  DAD,
  THAL,
  NOON,
  DAL,
  SEEN,
  ZAH,
  ZAIN,
  SHEEN,
  LAM
]);
var ISTILA_LETTERS = /* @__PURE__ */ new Set([
  KHAH,
  SAD,
  DAD,
  GHAIN,
  TAH,
  QAF,
  ZAH
]);
var HAMZA_FAMILY = /* @__PURE__ */ new Set([
  HAMZA,
  ALEF_HAMZA_ABOVE,
  WAW_HAMZA,
  ALEF_HAMZA_BELOW,
  YEH_HAMZA
]);

// src/tokenizer.ts
var TokenizeError = class extends Error {
  constructor(message, at) {
    super(`${message} (codepoint offset ${at})`);
    this.at = at;
    this.name = "TokenizeError";
  }
  at;
};
var hex = (c) => "U+" + c.toString(16).toUpperCase().padStart(4, "0");
function isSakin(l) {
  return l.sukun || l.vowel === null && l.tanwin === null && !l.shadda && l.silent === null;
}
function tokenize(text) {
  const cps = [...text];
  const words = [];
  const signs = [];
  let letters = [];
  let wordStart = 0;
  let cur = null;
  const closeWord = (endIdx) => {
    cur = null;
    if (letters.length === 0) return;
    words.push({ letters, start: wordStart, end: endIdx, index: words.length });
    letters = [];
  };
  const newLetter = (base, start, end) => {
    const l = {
      base,
      start,
      end,
      vowel: null,
      tanwin: null,
      shadda: false,
      sukun: false,
      silent: null,
      ortho: [],
      hints: []
    };
    if (letters.length === 0) wordStart = start;
    letters.push(l);
    cur = l;
    return l;
  };
  for (let i = 0; i < cps.length; i++) {
    const c = cps[i].codePointAt(0);
    if (c === SPACE) {
      closeWord(i);
      continue;
    }
    if (WAQF_MARKS.has(c)) {
      closeWord(i);
      signs.push({ cp: c, afterWord: words.length - 1, at: i });
      continue;
    }
    if (BASE_LETTERS.has(c)) {
      newLetter(c, i, i + 1);
      continue;
    }
    if (c === DAGGER_ALIF) {
      newLetter(DAGGER_ALIF, i, i + 1);
      continue;
    }
    if (c === SMALL_WAW || c === SMALL_YEH) {
      newLetter(c, i, i + 1);
      continue;
    }
    if (c === TATWEEL) {
      const next = i + 1 < cps.length ? cps[i + 1].codePointAt(0) : -1;
      if (next === HAMZA_ABOVE) {
        newLetter(HAMZA, i, i + 2);
        i++;
        continue;
      }
      if (next === SMALL_HIGH_YEH) {
        newLetter(SMALL_YEH, i, i + 2);
        i++;
        continue;
      }
      if (next === SMALL_HIGH_NOON) {
        newLetter(NOON, i, i + 2);
        i++;
        continue;
      }
      if (next === SMALL_WAW) {
        continue;
      }
      throw new TokenizeError(`tatweel followed by unexpected ${hex(next)}`, i);
    }
    if (cur === null) {
      if (c === SEEN_SUBST_HIGH) {
        signs.push({ cp: c, afterWord: words.length - 1, at: i });
        continue;
      }
      throw new TokenizeError(`combining mark ${hex(c)} with no base letter`, i);
    }
    const l = cur;
    if (VOWEL_MARKS.has(c)) {
      if (l.vowel !== null) throw new TokenizeError(`two vowels on one letter`, i);
      l.vowel = c === FATHA ? "fatha" : c === DAMMA ? "damma" : "kasra";
    } else if (TANWIN_MARKS.has(c)) {
      if (l.tanwin !== null) throw new TokenizeError(`two tanwīn on one letter`, i);
      l.tanwin = c === FATHATAN ? "fath" : c === DAMMATAN ? "damm" : "kasr";
    } else if (c === SHADDA) {
      l.shadda = true;
    } else if (c === SUKUN) {
      l.sukun = true;
    } else if (c === HAMZA_ABOVE) {
      if (l.base === DAGGER_ALIF && l.end === i) {
        l.base = HAMZA;
        l.end = i + 1;
        continue;
      }
      throw new TokenizeError(`unexpected hamza-above on ${hex(l.base)}`, i);
    } else if (c === SILENT_ALWAYS) {
      l.silent = "always";
      l.ortho.push(c);
    } else if (c === SILENT_IN_WASL) {
      l.silent = "wasl";
      l.ortho.push(c);
    } else if (ORTHO_MARKS.has(c)) {
      l.ortho.push(c);
    } else if (HINT_MARKS.has(c)) {
      l.hints.push(c);
    } else {
      throw new TokenizeError(`unknown codepoint ${hex(c)}`, i);
    }
    l.end = i + 1;
  }
  closeWord(cps.length);
  if (words.length === 0) throw new TokenizeError("no letters in input", 0);
  return { words, signs, text };
}
function governingLetter(letters, i) {
  for (let j = i - 1; j >= 0; j--) {
    const p = letters[j];
    if (p.silent !== null) continue;
    const isBareSeat = (p.base === ALEF || p.base === ALEF_MAKSURA || p.base === WAW) && p.vowel === null && p.tanwin === null && !p.shadda && !p.sukun;
    if (!isBareSeat) return p;
  }
  return null;
}
function isMaddLetter(letters, i) {
  const l = letters[i];
  if (l.silent !== null) return false;
  if (l.ortho.includes(TASHIL)) return false;
  if (l.vowel !== null || l.tanwin !== null || l.shadda || l.sukun) {
    return false;
  }
  if (l.base === SMALL_WAW || l.base === SMALL_YEH) return true;
  const prev = governingLetter(letters, i);
  if (prev === null) return false;
  const prevFatha = prev.vowel === "fatha" || prev.ortho.includes(IMALA);
  if (l.base === ALEF) {
    return prevFatha;
  }
  if (l.base === DAGGER_ALIF) {
    return prevFatha || prev.tanwin === "fath";
  }
  if (l.base === ALEF_MAKSURA) {
    return prev.vowel === "kasra";
  }
  if (l.base === WAW) return prev.vowel === "damma";
  if (l.base === YEH) return prev.vowel === "kasra";
  return false;
}
function isLinLetter(letters, i) {
  const l = letters[i];
  if (!(l.base === WAW || l.base === YEH || l.base === ALEF_MAKSURA)) return false;
  const sakin = l.sukun || l.vowel === null && l.tanwin === null && !l.shadda && l.silent === null;
  if (!sakin) return false;
  const next = i + 1 < letters.length ? letters[i + 1] : null;
  if (next !== null && next.base === DAGGER_ALIF) return false;
  let j = i - 1;
  while (j >= 0 && letters[j].silent === "always") j--;
  return j >= 0 && letters[j].vowel === "fatha";
}

// src/engine.ts
var DerivationError = class extends Error {
  constructor(message) {
    super(message);
    this.name = "DerivationError";
  }
};
var HARF_NAMES = /* @__PURE__ */ new Map([
  [ALEF, { madd: "none", final: null }],
  // ألف: ends with ف but no madd section
  [LAM, { madd: "six", final: MEEM }],
  // لام
  [MEEM, { madd: "six", final: MEEM }],
  // ميم
  [SAD, { madd: "six", final: DAL }],
  // صاد
  [REH, { madd: "two", final: null }],
  // را
  [KAF, { madd: "six", final: FEH }],
  // كاف
  [HEH, { madd: "two", final: null }],
  // ها
  [YEH, { madd: "two", final: null }],
  // يا
  [AIN, { madd: "ayn", final: NOON }],
  // عين
  [TAH, { madd: "two", final: null }],
  // طا
  [SEEN, { madd: "six", final: NOON }],
  // سين
  [HAH, { madd: "two", final: null }],
  // حا
  [QAF, { madd: "six", final: FEH }],
  // قاف
  [NOON, { madd: "six", final: NOON }]
  // نون
]);
function isMuqattaat(w) {
  return w.letters.every(
    (l) => l.vowel === null && l.tanwin === null && !l.shadda && !l.sukun && l.silent === null
  ) && w.letters.every((l) => HARF_NAMES.has(l.base));
}
function flatten(verse) {
  const out = [];
  for (const w of verse.words)
    for (let i = 0; i < w.letters.length; i++) out.push({ letter: w.letters[i], word: w.index, idx: i });
  return out;
}
function isPronounced(p, verse) {
  const l = p.letter;
  if (l.silent !== null) return false;
  if (l.base === HAMZAT_WASL) return false;
  const letters = verse.words[p.word].letters;
  if ((l.base === ALEF || l.base === ALEF_MAKSURA || l.base === WAW) && l.vowel === null && l.tanwin === null && !l.shadda && !l.sukun && !isMaddLetter(letters, p.idx) && // a wāw after fatḥah is sounded even where it is printed bare, because it
  // merges into the next word's wāw (عَصَوا۟ وَّكَانُوا۟, 2:61)
  !(l.base === WAW && isLinLetter(letters, p.idx))) {
    return false;
  }
  return true;
}
function isJalalahLam(letters, i) {
  const l = letters[i];
  if (l === void 0 || l.base !== LAM || !l.shadda) return false;
  if (i < 1 || letters[i - 1].base !== LAM) return false;
  const heh = letters[i + 1];
  if (heh === void 0 || heh.base !== HEH || heh.vowel === null) return false;
  const rest = letters.slice(i + 2).filter((x) => x.silent === null);
  return rest.length === 0 || rest.length === 1 && rest[0].base === MEEM && rest[0].shadda;
}
var sliceText = (verse, start, end) => [...verse.text].slice(start, end).join("");
function annotateTokens(verse, opts = {}) {
  const mode = opts.mode ?? "continue";
  const sakt = new Set(opts.saktAfterWord ?? []);
  const baseStops = new Set(opts.stopAt !== void 0 ? [opts.stopAt] : []);
  const startFresh = opts.startFresh ?? false;
  const lastWord = verse.words.length - 1;
  if (mode === "both") {
    const wasl = runPass(verse, { stops: baseStops, startFresh, sakt });
    const waqf = runPass(verse, { stops: /* @__PURE__ */ new Set([...baseStops, lastWord]), startFresh, sakt });
    return mergeModes(wasl, waqf);
  }
  const stops = mode === "stop" ? /* @__PURE__ */ new Set([...baseStops, lastWord]) : baseStops;
  return runPass(verse, { stops, startFresh, sakt });
}
function mergeModes(wasl, waqf) {
  const key = (a) => `${a.rule}:${a.range[0]}:${a.range[1]}`;
  const waqfKeys = new Map(waqf.map((a) => [key(a), a]));
  const out = [];
  const seen = /* @__PURE__ */ new Set();
  for (const a of wasl) {
    const k = key(a);
    seen.add(k);
    if (waqfKeys.has(k)) out.push(a);
    else out.push({ ...a, appliesIn: "wasl" });
  }
  for (const a of waqf) {
    if (!seen.has(key(a))) out.push({ ...a, appliesIn: "waqf" });
  }
  out.sort((x, y) => x.range[0] - y.range[0] || x.range[1] - y.range[1]);
  return out;
}
function runPass(verse, cfg) {
  const flat = flatten(verse);
  const anns = [];
  const { stops, startFresh, sakt } = cfg;
  const stopBetween = (a, b) => {
    for (let w = a; w < b; w++) if (stops.has(w)) return true;
    return false;
  };
  const isUtteranceStart = (w) => w === 0 && startFresh || w > 0 && stops.has(w - 1);
  const idghamConsumed = /* @__PURE__ */ new Set();
  const articleLams = /* @__PURE__ */ new Set();
  const idghamTarget = /* @__PURE__ */ new Set();
  const nextPronounced = (fi) => {
    const from = flat[fi].word;
    for (let j = fi + 1; j < flat.length; j++) {
      const q = flat[j];
      if (q.word > from && stopBetween(from, q.word)) return null;
      if (isPronounced(q, verse)) return q;
    }
    return null;
  };
  const nextLetter = (fi) => fi + 1 < flat.length ? flat[fi + 1] : null;
  const emit = (rule, range, triggerLetters, nextChar, confidence = "certain") => {
    const meta = RULE_META[rule];
    anns.push({
      rule,
      name: meta.name,
      range,
      trigger: { letters: triggerLetters, description: meta.name.english },
      derivation: meta.derivation.replace("{t}", triggerLetters).replace("{n}", nextChar ?? "?"),
      citation: meta.citation,
      waqfDependent: meta.waqfDependent,
      confidence
    });
  };
  const emitMarked = (rule, l, name, derivation, line) => {
    anns.push({
      rule,
      name,
      range: [l.start, l.end],
      trigger: { letters: ch(l), description: name.english },
      derivation,
      citation: { text: "shatibiyyah", lines: [line] },
      waqfDependent: false,
      confidence: "certain"
    });
  };
  const ch = (l) => sliceText(verse, l.start, l.end);
  const baseCh = (l) => String.fromCodePoint(l.base);
  const muqattaatWords = /* @__PURE__ */ new Set();
  for (const w of verse.words) if (isMuqattaat(w)) muqattaatWords.add(w.index);
  for (const wIdx of muqattaatWords) {
    const w = verse.words[wIdx];
    for (let i = 0; i < w.letters.length; i++) {
      const l = w.letters[i];
      const info = HARF_NAMES.get(l.base);
      const range = [l.start, l.end];
      const nextL = i + 1 < w.letters.length ? w.letters[i + 1] : null;
      if (info.madd === "two") {
        emit("madd-tabii", range, ch(l), null);
      } else if (info.madd === "six" || info.madd === "ayn") {
        let muthaqqal = false;
        if (nextL !== null && info.final !== null) {
          if (info.final === nextL.base) muthaqqal = true;
          else if (info.final === NOON && YANMU.has(nextL.base)) muthaqqal = true;
        }
        if (info.madd === "ayn") {
          emit("madd-lazim-harfi-mukhaffaf", range, ch(l), null, "flagged");
        } else {
          emit(muthaqqal ? "madd-lazim-harfi-muthaqqal" : "madd-lazim-harfi-mukhaffaf", range, ch(l), null);
        }
      }
      if (info.final === NOON) {
        const nb = nextL ?? (wIdx + 1 < verse.words.length && !stops.has(wIdx) ? verse.words[wIdx + 1].letters[0] : null);
        if (nb !== null) {
          if (YANMU.has(nb.base) && nextL !== null) {
            emit("idgham-bighunnah", [l.start, nb.end], ch(l), baseCh(nb));
          } else if (nextL === null && nb.base === WAW) {
            emit("izhar-mutlaq", [l.start, l.end], ch(l), baseCh(nb));
          } else if (IKHFA_LETTERS.has(nb.base)) {
            emit("ikhfa-haqiqi", [l.start, nb.end], ch(l), baseCh(nb));
          }
        }
      }
      if (info.final === DAL && nextL === null) {
        const stop = stops.has(wIdx);
        emit(stop ? "qalqalah-kubra" : "qalqalah-sughra", range, ch(l), null);
        anns[anns.length - 1].derivation = `the dāl that ends the name ṣād is one of quṭb jad and sākin ${stop ? "at this stop → strong" : "in connection → light"} qalqalah bounce`;
      }
    }
  }
  for (let fi = 0; fi < flat.length; fi++) {
    const p = flat[fi];
    const l = p.letter;
    const w = verse.words[p.word];
    if (muqattaatWords.has(p.word)) continue;
    if (l.base === HAMZAT_WASL) {
      if (p.idx === 0 && isUtteranceStart(p.word)) {
        const sv = startWaslVowel(w);
        anns.push({
          rule: "hamzat-wasl",
          name: RULE_META["hamzat-wasl"].name,
          range: [l.start, l.end],
          trigger: { letters: ch(l), description: RULE_META["hamzat-wasl"].name.english },
          derivation: `starting at hamzat al-waṣl: pronounced with ${sv.vowel}: ${sv.why}`,
          citation: { text: "jazariyyah", lines: [100, 101, 102] },
          waqfDependent: true,
          confidence: sv.confidence
        });
      } else {
        emit("hamzat-wasl", [l.start, l.end], ch(l), null);
      }
    }
    const alifLessArticle = p.idx === 0 && l.base === LAM && l.sukun && w.letters[1] !== void 0 && HAMZA_FAMILY.has(w.letters[1].base);
    if (alifLessArticle) {
      if (isUtteranceStart(p.word)) {
        emit("hamzat-wasl", [l.start, l.end], ch(l), null);
        anns[anns.length - 1].derivation = "starting on the article, written here without its alif: hamzat al-waṣl is pronounced with fatḥah (jazariyyah:101)";
      }
      emit("lam-qamariyyah", [l.start, l.end], ch(l), baseCh(w.letters[1]));
      articleLams.add(l);
    }
    if (l.ortho.includes(TASHIL)) {
      emitMarked(
        "tashil-hamzah",
        l,
        { arabic: "تسهيل الهمزة", transliteration: "tashīl", english: "softened hamzah" },
        "the second hamzah of this word is softened: read between a hamzah and an alif, with no lengthening",
        185
      );
    }
    if (l.ortho.includes(IMALA)) {
      emitMarked(
        "imala-kubra",
        l,
        { arabic: "إمالة كبرى", transliteration: "imālah kubrā", english: "full inclination" },
        "the fatḥah of this rāʾ and the alif after it are inclined toward kasrah and yāʾ; the only such word for Ḥafṣ",
        311
      );
    }
    if (l.silent === "always") {
      emit("silent", [l.start, l.end], ch(l), null);
    }
    if (l.silent === "wasl" && !stops.has(p.word)) {
      emit("silent", [l.start, l.end], ch(l), null);
    }
    if (l.ortho.includes(SEEN_SUBST_HIGH)) {
      emit("silent", [l.start, l.end], ch(l), null, "flagged");
    }
    if (l.ortho.includes(ISHMAM)) {
      emit("ishmam", [l.start, l.end], ch(l), null);
    }
    if (l.base === WAW && l.vowel === null && l.tanwin === null && !l.shadda && !l.sukun && l.silent === null && p.idx + 1 < w.letters.length && w.letters[p.idx + 1].base === DAGGER_ALIF) {
      emit("silent", [l.start, l.end], ch(l), null);
    }
    if (sakt.has(p.word) && !stops.has(p.word) && l.base !== NOON && p.idx === lastPronouncedIdx(w)) {
      emit("sakt", [l.start, l.end], ch(l), null);
    }
    const isNS = l.base === NOON && isSakin(l) && l.silent === null;
    const hasTanwin = l.tanwin !== null;
    if (isNS || hasTanwin) {
      const np = nextPronounced(fi);
      const nl = nextLetter(fi);
      const beforeWasl = nl !== null && nl.letter.base === HAMZAT_WASL && nl.letter.silent === null ? true : np !== null && np.word !== p.word && verse.words[np.word].letters[0].base === HAMZAT_WASL;
      if (np === null) {
      } else if (beforeWasl && hasTanwin) {
      } else {
        const nb = np.letter.base;
        const sameWord = np.word === p.word;
        const saktBetween = !sameWord && sakt.has(p.word);
        const start = l.start;
        const end = np.letter.end;
        if (saktBetween) {
          emit("sakt", [l.start, l.end], ch(l), baseCh(np.letter));
        } else if (THROAT_LETTERS.has(nb) || HAMZA_FAMILY.has(nb)) {
          emit("izhar-halqi", [start, end], ch(l), baseCh(np.letter));
        } else if (YANMU.has(nb)) {
          if (sameWord) {
            emit("izhar-mutlaq", [start, end], ch(l), baseCh(np.letter));
          } else {
            emit("idgham-bighunnah", [start, end], ch(l), baseCh(np.letter));
            idghamTarget.add(np.letter);
          }
        } else if (LAM_REH.has(nb)) {
          emit("idgham-bila-ghunnah", [start, end], ch(l), baseCh(np.letter));
          idghamTarget.add(np.letter);
        } else if (nb === BEH) {
          emit("iqlab", [start, end], ch(l), baseCh(np.letter));
        } else if (IKHFA_LETTERS.has(nb)) {
          emit("ikhfa-haqiqi", [start, end], ch(l), baseCh(np.letter));
        } else {
          throw new DerivationError(
            `NS-family: no rule for nūn/tanwīn before ${baseCh(np.letter)} at cp ${l.start}`
          );
        }
      }
    }
    if (l.base === MEEM && isSakin(l) && !hasTanwin && l.silent === null) {
      const np = nextPronounced(fi);
      if (np !== null) {
        const nb = np.letter.base;
        const range = [l.start, np.letter.end];
        if (nb === BEH) {
          emit("ikhfa-shafawi", range, ch(l), baseCh(np.letter));
        } else if (nb === MEEM) {
          emit("idgham-shafawi", range, ch(l), baseCh(np.letter));
          idghamTarget.add(np.letter);
        } else {
          emit("izhar-shafawi", range, ch(l), baseCh(np.letter));
        }
      }
    }
    if (l.base === LAM && p.idx > 0 && isSakinOrBare(l) && !l.shadda) {
      const prev = w.letters[p.idx - 1];
      const isArticle = prev.base === HAMZAT_WASL && !isRootLam(w.letters, p.idx) || // alif-less forms: لِلنَّاسِ (li- prefix), وَلَلدَّارُ (emphatic la-),
      // and the istifhām contraction ءَآلذَّكَرَيْنِ (plain alif seat)
      // (only at the head of the word: the lāms of يُضْلِلْهُ, 6:39, are the root's)
      prev.base === LAM && (prev.vowel === "kasra" || prev.vowel === "fatha") && (p.idx === 1 || p.idx === 2 && (w.letters[0].base === WAW || w.letters[0].base === FEH)) || prev.base === ALEF && prev.vowel === null;
      if (isArticle) {
        const nl = p.idx + 1 < w.letters.length ? w.letters[p.idx + 1] : null;
        if (nl !== null) {
          const isJalalah = isJalalahLam(w.letters, p.idx + 1);
          if (isJalalah) {
            articleLams.add(l);
          } else if (SHAMSI_LETTERS.has(nl.base) && nl.shadda) {
            emit("lam-shamsiyyah", [l.start, nl.end], ch(l), baseCh(nl));
            articleLams.add(l);
          } else if ((QAMARI_LETTERS.has(nl.base) || HAMZA_FAMILY.has(nl.base)) && l.sukun) {
            emit("lam-qamariyyah", [l.start, l.end], ch(l), baseCh(nl));
            articleLams.add(l);
          }
        }
      }
    }
    if (isJalalahLam(w.letters, p.idx)) {
      const heh = w.letters[p.idx + 1];
      let gv = null;
      for (let j = fi - 1; j >= 0; j--) {
        const q = flat[j].letter;
        if (stopBetween(flat[j].word, p.word)) break;
        if (j === fi - 1 && q.base === LAM && q.vowel === null && q.tanwin === null && !q.shadda) continue;
        if (q.base === HAMZAT_WASL) continue;
        if (q.vowel !== null) {
          gv = q.vowel;
          break;
        }
        if (q.tanwin !== null) {
          gv = "kasra";
          break;
        }
        if (isMaddLetter(verse.words[flat[j].word].letters, flat[j].idx)) continue;
        if (isPronounced(flat[j], verse)) break;
      }
      const rule = gv === "kasra" ? "lam-jalalah-tarqiq" : "lam-jalalah-tafkhim";
      emit(rule, [w.letters[p.idx - 1].start, heh.end], sliceText(verse, w.letters[p.idx - 1].start, heh.end), null);
    }
    if ((l.base === MEEM || l.base === NOON) && l.shadda && !idghamTarget.has(l) && // a word-initial shaddah (from cross-verse idghām) is dropped when
    // starting there: recite the single letter, no ghunnah
    !(p.idx === 0 && isUtteranceStart(p.word))) {
      emit("ghunnah-mushaddadah", [l.start, l.end], ch(l), null);
    }
    if (isPronounced(p, verse) && isSakin(l) && !l.shadda && l.tanwin === null && l.silent === null) {
      const np = nextPronounced(fi);
      if (np !== null && !(sakt.has(p.word) && np.word !== p.word)) {
        const a = l.base, b = np.letter.base;
        const range = [l.start, np.letter.end];
        const pair = `${a},${b}`;
        const nsOwned = a === NOON;
        const mimOwned = a === MEEM;
        const isMaddL = isMaddLetter(w.letters, p.idx);
        if (!nsOwned && !mimOwned && !isMaddL && !articleLams.has(l)) {
          if (a === b) {
            emit("idgham-mithlayn", range, ch(l), baseCh(np.letter));
            idghamConsumed.add(l);
          } else if (MUTAJANIS_PAIRS.has(pair)) {
            emit("idgham-mutajanisayn", range, ch(l), baseCh(np.letter));
            idghamConsumed.add(l);
          } else if (MUTAQARIB_PAIRS.has(pair)) {
            emit("idgham-mutaqaribayn", range, ch(l), baseCh(np.letter));
            idghamConsumed.add(l);
          }
        }
      }
    }
  }
  for (let fi = 0; fi < flat.length; fi++) {
    const p = flat[fi];
    const l = p.letter;
    if (muqattaatWords.has(p.word)) continue;
    if (!QALQALAH_LETTERS.has(l.base)) continue;
    if (!isSakin(l) || l.shadda || l.tanwin !== null || l.silent !== null) continue;
    if (idghamConsumed.has(l)) continue;
    const np = nextPronounced(fi);
    if (np === null) continue;
    emit("qalqalah-sughra", [l.start, l.end], ch(l), null);
  }
  const aridMadds = /* @__PURE__ */ new Set();
  for (const wIdx of stops) {
    const w = verse.words[wIdx];
    if (w === void 0) continue;
    if (muqattaatWords.has(wIdx)) continue;
    const L = w.letters;
    let i = L.length - 1;
    while (i >= 0 && L[i].silent === "always") i--;
    if (i < 0) continue;
    if (isSilahLetter(L, i)) i--;
    const f = L[i];
    if (f.silent === "wasl") {
      emit("madd-tabii", [f.start, f.end], ch(f), null);
      continue;
    }
    if ((f.base === ALEF || f.base === ALEF_MAKSURA) && f.vowel === null && f.tanwin === null && !f.shadda && !f.sukun && i > 0 && L[i - 1].tanwin === "fath") {
      emit("madd-iwad", [L[i - 1].start, f.end], sliceText(verse, L[i - 1].start, f.end), null);
      continue;
    }
    if (HAMZA_FAMILY.has(f.base) && f.tanwin === "fath") {
      emit("madd-iwad", [f.start, f.end], ch(f), null);
      continue;
    }
    if (f.base === ALEF_MAKSURA && i > 0 && L[i - 1].vowel === "fatha" && f.vowel === null && f.tanwin === null && !f.shadda && !f.sukun) {
      emitTabiiOrBadal(L, i, [f.start, f.end], ch(f), emit);
      continue;
    }
    if (f.vowel === "fatha" && !f.shadda && i > 0 && (f.base === WAW && L[i - 1].vowel === "damma" || (f.base === YEH || f.base === ALEF_MAKSURA) && L[i - 1].vowel === "kasra")) {
      emitTabiiOrBadal(L, i, [f.start, f.end], ch(f), emit);
      continue;
    }
    if (isMaddLetter(L, i)) continue;
    if (QALQALAH_LETTERS.has(f.base)) {
      emit("qalqalah-kubra", [f.start, f.end], ch(f), null);
    }
    if (f.base === TEH && isOpenTaWord(w)) {
      emit("waqf-ta-maftuha", [f.start, f.end], ch(f), null);
    }
    if (!takesHints(L, i, verse.words[wIdx + 1])) {
    } else if (f.vowel === "damma" || f.tanwin === "damm") {
      emit("rawm", [f.start, f.end], ch(f), null);
      emit("ishmam", [f.start, f.end], ch(f), null);
    } else if (f.vowel === "kasra" || f.tanwin === "kasr") {
      emit("rawm", [f.start, f.end], ch(f), null);
    }
    if (f.base === REH) {
      const b1 = i > 0 ? L[i - 1] : null;
      const isYaSakin = (x) => x !== null && (x.base === YEH || x.base === ALEF_MAKSURA) && x.vowel === null && x.tanwin === null && !x.shadda;
      if (b1 !== null && (isYaSakin(b1) || b1.vowel === "kasra")) {
        emit("ra-tarqiq", [f.start, f.end], ch(f), null);
      } else if (b1 !== null && isSakin(b1) && !isMaddLetter(L, i - 1) && i > 1 && L[i - 2].vowel === "kasra") {
        if (ISTILA_LETTERS.has(b1.base)) {
          emit("ra-tafkhim", [f.start, f.end], ch(f), null, "flagged");
        } else {
          emit("ra-tarqiq", [f.start, f.end], ch(f), null);
        }
      } else {
        emit("ra-tafkhim", [f.start, f.end], ch(f), null);
      }
    }
    if (i > 0) {
      const before = L[i - 1];
      const bIdx = i - 1;
      const strongerCause = HAMZA_FAMILY.has(f.base) || f.shadda;
      if (isMaddLetter(L, bIdx) && !strongerCause) {
        emit("madd-arid-lissukun", [before.start, f.end], ch(before), baseCh(f));
        aridMadds.add(before);
      } else if (isLinLetter(L, bIdx) && !f.shadda) {
        emit("madd-lin", [before.start, f.end], ch(before), baseCh(f));
      }
    }
  }
  for (let fi = 0; fi < flat.length; fi++) {
    const p = flat[fi];
    const l = p.letter;
    const w = verse.words[p.word];
    if (ISTILA_LETTERS.has(l.base) && l.silent === null) {
      emit("tafkhim-istila", [l.start, l.end], ch(l), null);
    }
    if ((l.base === DAD || l.base === ZAH) && l.silent === null) {
      let np = nextPronounced(fi);
      if (np !== null && np.letter.base === LAM && isSakin(np.letter) && !np.letter.shadda) {
        const nw = verse.words[np.word];
        const after = np.idx + 1 < nw.letters.length ? nw.letters[np.idx + 1] : null;
        if (after !== null && after.shadda) np = { letter: after, word: np.word, idx: np.idx + 1 };
      }
      if (np !== null && (l.base === DAD && np.letter.base === ZAH || l.base === ZAH && np.letter.base === DAD)) {
        emit("bayan-dad-zha", [l.start, np.letter.end], ch(l), baseCh(np.letter));
      }
    }
    if (l.base !== REH || l.silent !== null) continue;
    if (l.shadda) {
      emit("ra-takrir", [l.start, l.end], ch(l), null);
    }
    const isStoppedFinal = stops.has(p.word) && !muqattaatWords.has(p.word) && p.idx === lastPronouncedIdx(w);
    if (isStoppedFinal) continue;
    if (l.ortho.includes(IMALA)) {
      emit("ra-tarqiq", [l.start, l.end], ch(l), null);
      anns[anns.length - 1].derivation = `rāʾ ${ch(l)}: its fatḥah is inclined toward kasrah here → tarqīq`;
      continue;
    }
    const v = l.vowel ?? (l.tanwin === "fath" ? "fatha" : l.tanwin === "damm" ? "damma" : l.tanwin === "kasr" ? "kasra" : null);
    if (v === "fatha" || v === "damma") {
      emit("ra-tafkhim", [l.start, l.end], ch(l), null);
      continue;
    }
    if (v === "kasra") {
      emit("ra-tarqiq", [l.start, l.end], ch(l), null);
      continue;
    }
    const prev = p.idx > 0 ? w.letters[p.idx - 1] : null;
    if (prev === null) {
      emit("ra-tafkhim", [l.start, l.end], ch(l), null, "flagged");
      continue;
    }
    if (prev.base === HAMZAT_WASL) {
      emit("ra-tafkhim", [l.start, l.end], ch(l), null);
      continue;
    }
    if (prev.vowel === "kasra") {
      const next = p.idx + 1 < w.letters.length ? w.letters[p.idx + 1] : null;
      if (next !== null && ISTILA_LETTERS.has(next.base)) {
        if (next.vowel === "kasra" || next.tanwin === "kasr") {
          emit("ra-tarqiq", [l.start, l.end], ch(l), null, "flagged");
        } else {
          emit("ra-tafkhim", [l.start, l.end], ch(l), null);
        }
      } else {
        emit("ra-tarqiq", [l.start, l.end], ch(l), null);
      }
      continue;
    }
    emit("ra-tafkhim", [l.start, l.end], ch(l), null);
  }
  annotateMadd(verse, flat, sakt, stops, aridMadds, emit);
  anns.sort((x, y) => x.range[0] - y.range[0] || x.range[1] - y.range[1]);
  return anns;
}
function isSakinOrBare(l) {
  return isSakin(l);
}
var OPEN_TA_SKELETONS = [
  "رحمت",
  "نعمت",
  "امرءت",
  "سنت",
  "لعنت",
  "معصيت",
  "كلمت",
  "بقيت",
  "قرت",
  "فطرت",
  "شجرت",
  "جنت",
  "ابنت"
];
function skeleton(L) {
  return L.map((l) => {
    const c = String.fromCodePoint(l.base);
    return HAMZA_FAMILY.has(l.base) ? "ء" : c === "ٱ" ? "ا" : c === "ى" ? "ي" : c;
  }).join("");
}
function isOpenTaWord(w) {
  const last = w.letters[w.letters.length - 1];
  if (last.sukun) return false;
  const skel = skeleton(w.letters);
  return OPEN_TA_SKELETONS.some((s) => skel.endsWith(s) && /^[وفبلك]{0,2}$/.test(skel.slice(0, -s.length)));
}
var JOINING_KASRAH = new Set("ءذ ءفمن ءقم ءم ءن ءنذر اترك ادخل اذكر ارجع استغفر اصفح اصنع اعبد اقصص بشر بل بمن تتبع تدخل تزد تطرد تطع تعبد جهد حرض خذ ذر رتل سءل سبح عن قد قل قم لءن لقد لكن لمن ليتنافس ليتوكل ليحذر ليستعفف ليعمل ليملل لينظر ممن من مهل نتبع نجعل نهلك هل يايءس يتبدل يتخذ يجد يجعل يحادد يدخل يذكر يرد يرسل يرفع يستغفر يستمع يسكن يشء يشاق يشاقق يضلل يطع يعلم يفتح يفسح يكن يلعن يهن يوفق".split(" "));
function takesHints(L, i, next) {
  const f = L[i], prev = i > 0 ? L[i - 1] : null;
  if (f.base === TEH_MARBUTA) return false;
  const skel = skeleton(L.slice(0, i + 1));
  if (skel.endsWith("ءذ") && f.tanwin === "kasr") return false;
  if (f.base === HEH && f.tanwin === null && prev !== null && !/(فواكه|تكره)$/.test(skel) && (prev.vowel === "damma" || prev.vowel === "kasra" || prev.vowel === null && (prev.base === WAW || prev.base === YEH || prev.base === ALEF_MAKSURA))) return false;
  if (prev === null || f.tanwin !== null || next?.letters[0]?.base !== HAMZAT_WASL) return true;
  if (f.vowel === "damma") {
    if (f.base === WAW && prev.vowel === "fatha") return false;
    return !(f.base === MEEM && !f.shadda && (prev.base === HEH ? prev.vowel === "damma" || prev.vowel === "kasra" : prev.vowel === "damma" && (prev.base === KAF || prev.base === TEH || HAMZA_FAMILY.has(prev.base))));
  }
  if (f.vowel !== "kasra") return true;
  if ((f.base === WAW || f.base === YEH || f.base === ALEF_MAKSURA) && !f.shadda && prev.vowel === "fatha") return false;
  if (f.base === TEH && prev.vowel === "fatha") return isOpenTaWord({ letters: L }) || /(غي.?بت|ءبت)$/.test(skel);
  if (f.shadda && !skel.endsWith("يشاق")) return true;
  return !(JOINING_KASRAH.has(skel) || /^[وف]/.test(skel) && JOINING_KASRAH.has(skel.slice(1)));
}
function isSilahLetter(L, i) {
  const l = L[i];
  return i > 0 && i === L.length - 1 && L[i - 1].base === HEH && l.vowel === null && (l.base === SMALL_WAW || l.base === SMALL_YEH);
}
function lastPronouncedIdx(w) {
  for (let i = w.letters.length - 1; i >= 0; i--) {
    if (w.letters[i].silent !== "always") return i;
  }
  return -1;
}
function isRootLam(L, lam) {
  const l = L[lam], next = L[lam + 1], third = L[lam + 2], fourth = L[lam + 3];
  if (!l || l.base !== LAM || l.shadda || l.vowel !== null || !next || next.shadda) return false;
  if (next.base === TEH) return true;
  if (next.vowel !== "fatha" || !third || third.vowel !== null || third.shadda) return false;
  if (next.base === AIN && third.base === NOON) return !fourth || fourth.base === HEH;
  return next.base === GHAIN && third.base === WAW && fourth?.base === ALEF && L.length === lam + 4;
}
function startWaslVowel(w) {
  const L = w.letters;
  const bases = L.map((x) => x.base);
  if (bases[1] === LAM && !isRootLam(L, 1)) {
    return { vowel: "fatḥah", why: "the lām of the definite article follows (jazariyyah:101 «غير اللام»)", confidence: "certain" };
  }
  const WEAK = [
    [QAF, DAD, WAW],
    // ٱقْضُوا۟
    [MEEM, SHEEN, WAW],
    // ٱمْشُوا۟
    [MEEM, DAD, WAW],
    // ٱمْضُوا۟
    [BEH, NOON, WAW],
    // ٱبْنُوا۟
    [YEH_HAMZA, TEH, WAW]
    // ٱئْتُوا۟, ٱئْتُونِى
  ];
  const long = bases[1] === YEH_HAMZA ? "; the sākin hamzah after it is then read as a long yāʾ" : bases[1] === WAW_HAMZA ? "; the sākin hamzah after it is then read as a long wāw" : "";
  if (WEAK.some((x) => x.every((b, i) => bases[i + 1] === b))) {
    return { vowel: "kasrah", why: `the ḍammah of the verb's third letter is not original (jazariyyah:101)${long}`, confidence: "certain" };
  }
  const NOUNS = [
    [BEH, NOON],
    // ٱبن / ٱبنة
    [MEEM, REH],
    // ٱمرئ / ٱمرأة (م ر أ / م ر ئ)
    [THEH, NOON],
    // ٱثنين / ٱثنتين
    [SEEN, MEEM]
    // ٱسم
  ];
  for (const n of NOUNS) {
    if (bases[1] === n[0] && bases[2] === n[1]) {
      return { vowel: "kasrah", why: "one of the seven listed nouns (jazariyyah:102)", confidence: "certain" };
    }
  }
  const third = L[1]?.shadda ? L[1] : L[2];
  if (third !== void 0 && third.vowel === "damma") {
    return { vowel: "ḍammah", why: `the verb's third letter carries ḍammah (jazariyyah:100)${long}`, confidence: "flagged" };
  }
  return { vowel: "kasrah", why: `the verb's third letter carries fatḥah/kasrah (jazariyyah:101)${long}`, confidence: "certain" };
}
var MUTAJANIS_PAIRS = /* @__PURE__ */ new Set([
  `${TEH},${TAH}`,
  `${TAH},${TEH}`,
  `${TEH},${DAL}`,
  `${DAL},${TEH}`,
  `${THAL},${ZAH}`,
  `${THEH},${THAL}`,
  `${BEH},${MEEM}`
]);
var MUTAQARIB_PAIRS = /* @__PURE__ */ new Set([
  `${LAM},${REH}`,
  `${QAF},${KAF}`
]);
function annotateMadd(verse, flat, sakt, stops, aridMadds, emit) {
  const words = verse.words;
  for (let fi = 0; fi < flat.length; fi++) {
    const p = flat[fi];
    const w = words[p.word];
    const letters = w.letters;
    const l = p.letter;
    if (!isMaddLetter(letters, p.idx)) continue;
    if (aridMadds.has(l)) continue;
    if (stops.has(p.word) && isSilahLetter(letters, p.idx)) continue;
    if (letters.every((x) => x.vowel === null && x.tanwin === null && !x.shadda && !x.sukun && x.silent === null)) continue;
    const range = [l.start, l.end];
    const trigger = [...verse.text].slice(l.start, l.end).join("");
    let nextInWord = null;
    for (let j = p.idx + 1; j < letters.length; j++) {
      const x = letters[j];
      if (x.silent !== null) continue;
      nextInWord = x;
      break;
    }
    if (nextInWord !== null) {
      const nb = nextInWord.base;
      const hamzaVoweled = nextInWord.vowel !== null || nextInWord.tanwin !== null;
      if (HAMZA_FAMILY.has(nb) && hamzaVoweled) {
        const particleAt = (i) => l.base === DAGGER_ALIF && p.idx === i + 1 && (letters[i].base === YEH || letters[i].base === HEH);
        const isParticle = particleAt(0) || particleAt(1) && letters[0].vowel === "fatha" && (letters[0].base === WAW || letters[0].base === FEH || letters[0].base === ALEF_HAMZA_ABOVE);
        if (isParticle) {
          emit("madd-munfasil", [l.start, nextInWord.end], trigger, String.fromCodePoint(nb));
        } else {
          emit("madd-muttasil", [l.start, nextInWord.end], trigger, String.fromCodePoint(nb));
        }
        continue;
      }
      if (HAMZA_FAMILY.has(nb) && !hamzaVoweled) {
        emitTabiiOrBadal(letters, p.idx, range, trigger, emit);
        continue;
      }
      if (nextInWord.shadda) {
        emit("madd-lazim-kalimi-muthaqqal", [l.start, nextInWord.end], trigger, String.fromCodePoint(nb));
        continue;
      }
      if (isSakin(nextInWord) && !isMaddLetter(letters, letters.indexOf(nextInWord))) {
        const after = letters.slice(letters.indexOf(nextInWord) + 1).find((x) => x.silent === null);
        if (nb === LAM && !nextInWord.sukun && after !== void 0 && after.shadda) {
          emit("madd-lazim-kalimi-muthaqqal", [l.start, after.end], trigger, String.fromCodePoint(after.base));
          continue;
        }
        emit("madd-lazim-kalimi-mukhaffaf", [l.start, nextInWord.end], trigger, String.fromCodePoint(nb));
        continue;
      }
      emitTabiiOrBadal(letters, p.idx, range, trigger, emit);
      continue;
    }
    const nw = p.word + 1 < words.length && !stops.has(p.word) ? words[p.word + 1] : null;
    if (nw === null) {
      emitTabiiOrBadal(letters, p.idx, range, trigger, emit);
      continue;
    }
    const first = nw.letters[0];
    if (first.base === HAMZAT_WASL) {
      continue;
    }
    if (HAMZA_FAMILY.has(first.base)) {
      if (sakt.has(p.word)) {
        emitTabiiOrBadal(letters, p.idx, range, trigger, emit);
        continue;
      }
      emit("madd-munfasil", [l.start, first.end], trigger, String.fromCodePoint(first.base));
      continue;
    }
    emitTabiiOrBadal(letters, p.idx, range, trigger, emit);
  }
}
function emitTabiiOrBadal(letters, i, range, trigger, emit) {
  let j = i - 1;
  while (j >= 0) {
    const q = letters[j];
    const bareSeat = (q.base === ALEF || q.base === ALEF_MAKSURA || q.base === WAW) && q.vowel === null && q.tanwin === null && !q.shadda && !q.sukun && q.silent === null;
    if (!bareSeat) break;
    j--;
  }
  const prev = j >= 0 ? letters[j] : null;
  if (prev !== null && HAMZA_FAMILY.has(prev.base)) {
    emit("madd-badal", range, trigger, null);
  } else {
    emit("madd-tabii", range, trigger, null);
  }
}
function annotate(text, opts = {}) {
  return annotateTokens(tokenize(text), opts);
}
function annotationsAt(annotations, index) {
  return annotations.filter((a) => a.range[0] <= index && index < a.range[1]);
}

// src/riwayah.ts
var HAFS_SAKT_SITES = [
  { surah: 18, ayah: 1, afterWord: 14 },
  // عِوَجَا ۜ (verse-final; blocks nothing in-verse)
  { surah: 36, ayah: 52, afterWord: 5 },
  // مَرْقَدِنَا ۜ هَٰذَا
  { surah: 75, ayah: 27, afterWord: 1 },
  // مَنْ ۜ رَاقٍ
  { surah: 83, ayah: 14, afterWord: 1 }
  // بَلْ ۜ رَانَ
];
var HAFS_SHATIBIYYAH = {
  id: "hafs-shatibiyyah",
  name: { arabic: "حفص عن عاصم من طريق الشاطبية", english: "Ḥafṣ ʿan ʿĀṣim (al-Shāṭibiyyah)" },
  maddMunfasil: 4,
  maddMuttasil: 4,
  maddLazim: 6,
  saktSites: HAFS_SAKT_SITES
};

// src/letters.ts
var J = (...lines) => ({ text: "jazariyyah", lines });
var HAMS = { id: "hams", arabic: "الهمس", transliteration: "hams", english: "whispered airflow", citation: J(20) };
var JAHR = { id: "jahr", arabic: "الجهر", transliteration: "jahr", english: "voiced (no air leak)", citation: J(19, 20) };
var SHIDDAH = { id: "shiddah", arabic: "الشدة", transliteration: "shiddah", english: "complete stop of sound", citation: J(20) };
var BAYNIYYAH = { id: "bayniyyah", arabic: "التوسط", transliteration: "tawassuṭ", english: "between stop and flow", citation: J(21) };
var RAKHAWAH = { id: "rakhawah", arabic: "الرخاوة", transliteration: "rakhāwah", english: "flowing sound", citation: J(19, 21) };
var ISTILA = { id: "istila", arabic: "الاستعلاء", transliteration: "istiʿlāʾ", english: "tongue elevation (tafkhīm)", citation: J(21) };
var ISTIFAL = { id: "istifal", arabic: "الاستفال", transliteration: "istifāl", english: "tongue lowered (tarqīq)", citation: J(19) };
var ITBAQ = { id: "itbaq", arabic: "الإطباق", transliteration: "iṭbāq", english: "tongue pressed to palate", citation: J(22) };
var INFITAH = { id: "infitah", arabic: "الانفتاح", transliteration: "infitāḥ", english: "tongue-palate separation", citation: J(19) };
var IDHLAQ = { id: "idhlaq", arabic: "الإذلاق", transliteration: "idhlāq", english: "fluent (lip/tongue-tip)", citation: J(22) };
var ISMAT = { id: "ismat", arabic: "الإصمات", transliteration: "iṣmāt", english: "restrained", citation: J(19, 22) };
var SAFIR = { id: "safir", arabic: "الصفير", transliteration: "ṣafīr", english: "whistle", citation: J(23) };
var QALQALAH = { id: "qalqalah", arabic: "القلقلة", transliteration: "qalqalah", english: "echoing bounce when sākin", citation: J(23) };
var LIN = { id: "lin", arabic: "اللين", transliteration: "līn", english: "softness (sākin after fatḥah)", citation: J(23, 24) };
var INHIRAF = { id: "inhiraf", arabic: "الانحراف", transliteration: "inḥirāf", english: "deflection of the sound", citation: J(24, 25) };
var TAKRIR = { id: "takrir", arabic: "التكرير", transliteration: "takrīr", english: "trill (to be restrained)", citation: J(25) };
var TAFASHSHI = { id: "tafashshi", arabic: "التفشي", transliteration: "tafashshī", english: "diffusion of air", citation: J(25) };
var ISTITALAH = { id: "istitalah", arabic: "الاستطالة", transliteration: "istiṭālah", english: "elongation along the tongue edge", citation: J(25) };
var GHUNNAH_SIFA = { id: "ghunnah", arabic: "الغنة", transliteration: "ghunnah", english: "nasal resonance (from the khayshūm)", citation: J(18) };
var M = {
  jawf: { arabic: "الجوف: للألف والواو والياء المدية", english: "the empty space of mouth and throat (madd letters)", citation: J(10) },
  aqsaHalq: { arabic: "أقصى الحلق", english: "deepest part of the throat", citation: J(11) },
  wasatHalq: { arabic: "وسط الحلق", english: "middle of the throat", citation: J(11) },
  adnaHalq: { arabic: "أدنى الحلق", english: "nearest part of the throat", citation: J(12) },
  aqsaLisan: { arabic: "أقصى اللسان مع ما فوقه من الحنك", english: "back of the tongue with the soft palate", citation: J(12) },
  aqsaLisanAsfal: { arabic: "أقصى اللسان أسفل مخرج القاف", english: "back of the tongue, slightly forward of qāf", citation: J(12, 13) },
  wasatLisan: { arabic: "وسط اللسان مع وسط الحنك", english: "middle of the tongue with the hard palate", citation: J(13) },
  hafatLisan: { arabic: "حافة اللسان مع الأضراس", english: "side of the tongue with the molars", citation: J(13, 14) },
  adnaHafah: { arabic: "أدنى حافة اللسان إلى منتهى طرفه", english: "front edge of the tongue to its tip", citation: J(14) },
  tarafNun: { arabic: "طرف اللسان تحت مخرج اللام", english: "tongue tip, below the lām point", citation: J(15) },
  tarafRa: { arabic: "طرف اللسان قرب النون بظهره", english: "tongue tip toward its back, near nūn", citation: J(15) },
  tarafThanaya: { arabic: "طرف اللسان مع أصول الثنايا العليا", english: "tongue tip with the base of the upper incisors", citation: J(16) },
  tarafSafir: { arabic: "طرف اللسان فويق الثنايا السفلى", english: "tongue tip just above the lower incisors", citation: J(16, 17) },
  tarafAtraf: { arabic: "طرف اللسان مع أطراف الثنايا العليا", english: "tongue tip with the edges of the upper incisors", citation: J(16, 17) },
  batnShafah: { arabic: "بطن الشفة السفلى مع أطراف الثنايا العليا", english: "inner lower lip with the upper incisor edges", citation: J(17) },
  shafatan: { arabic: "الشفتان", english: "the two lips", citation: J(18) },
  khayshum: { arabic: "الخيشوم: مخرج الغنة", english: "the nasal passage (ghunnah)", citation: J(18) }
};
var P = (letter, nameAr, nameTr, makhraj, sifat) => [letter, { letter, name: { arabic: nameAr, transliteration: nameTr }, makhraj, sifat }];
var LETTER_PROFILES = new Map([
  P("ء", "الهمزة", "hamzah", M.aqsaHalq, [JAHR, SHIDDAH, ISTIFAL, INFITAH, ISMAT]),
  P("ه", "الهاء", "hāʾ", M.aqsaHalq, [HAMS, RAKHAWAH, ISTIFAL, INFITAH, ISMAT]),
  P("ع", "العين", "ʿayn", M.wasatHalq, [JAHR, BAYNIYYAH, ISTIFAL, INFITAH, ISMAT]),
  P("ح", "الحاء", "ḥāʾ", M.wasatHalq, [HAMS, RAKHAWAH, ISTIFAL, INFITAH, ISMAT]),
  P("غ", "الغين", "ghayn", M.adnaHalq, [JAHR, RAKHAWAH, ISTILA, INFITAH, ISMAT]),
  P("خ", "الخاء", "khāʾ", M.adnaHalq, [HAMS, RAKHAWAH, ISTILA, INFITAH, ISMAT]),
  P("ق", "القاف", "qāf", M.aqsaLisan, [JAHR, SHIDDAH, ISTILA, INFITAH, ISMAT, QALQALAH]),
  P("ك", "الكاف", "kāf", M.aqsaLisanAsfal, [HAMS, SHIDDAH, ISTIFAL, INFITAH, ISMAT]),
  P("ج", "الجيم", "jīm", M.wasatLisan, [JAHR, SHIDDAH, ISTIFAL, INFITAH, ISMAT, QALQALAH]),
  P("ش", "الشين", "shīn", M.wasatLisan, [HAMS, RAKHAWAH, ISTIFAL, INFITAH, ISMAT, TAFASHSHI]),
  P("ي", "الياء", "yāʾ", M.wasatLisan, [JAHR, RAKHAWAH, ISTIFAL, INFITAH, ISMAT, LIN]),
  P("ض", "الضاد", "ḍād", M.hafatLisan, [JAHR, RAKHAWAH, ISTILA, ITBAQ, ISMAT, ISTITALAH]),
  P("ل", "اللام", "lām", M.adnaHafah, [JAHR, BAYNIYYAH, ISTIFAL, INFITAH, IDHLAQ, INHIRAF]),
  P("ن", "النون", "nūn", M.tarafNun, [JAHR, BAYNIYYAH, ISTIFAL, INFITAH, IDHLAQ, GHUNNAH_SIFA]),
  P("ر", "الراء", "rāʾ", M.tarafRa, [JAHR, BAYNIYYAH, ISTIFAL, INFITAH, IDHLAQ, INHIRAF, TAKRIR]),
  P("ط", "الطاء", "ṭāʾ", M.tarafThanaya, [JAHR, SHIDDAH, ISTILA, ITBAQ, ISMAT, QALQALAH]),
  P("د", "الدال", "dāl", M.tarafThanaya, [JAHR, SHIDDAH, ISTIFAL, INFITAH, ISMAT, QALQALAH]),
  P("ت", "التاء", "tāʾ", M.tarafThanaya, [HAMS, SHIDDAH, ISTIFAL, INFITAH, ISMAT]),
  P("ص", "الصاد", "ṣād", M.tarafSafir, [HAMS, RAKHAWAH, ISTILA, ITBAQ, ISMAT, SAFIR]),
  P("ز", "الزاي", "zāy", M.tarafSafir, [JAHR, RAKHAWAH, ISTIFAL, INFITAH, ISMAT, SAFIR]),
  P("س", "السين", "sīn", M.tarafSafir, [HAMS, RAKHAWAH, ISTIFAL, INFITAH, ISMAT, SAFIR]),
  P("ظ", "الظاء", "ẓāʾ", M.tarafAtraf, [JAHR, RAKHAWAH, ISTILA, ITBAQ, ISMAT]),
  P("ذ", "الذال", "dhāl", M.tarafAtraf, [JAHR, RAKHAWAH, ISTIFAL, INFITAH, ISMAT]),
  P("ث", "الثاء", "thāʾ", M.tarafAtraf, [HAMS, RAKHAWAH, ISTIFAL, INFITAH, ISMAT]),
  P("ف", "الفاء", "fāʾ", M.batnShafah, [HAMS, RAKHAWAH, ISTIFAL, INFITAH, IDHLAQ]),
  P("و", "الواو", "wāw", M.shafatan, [JAHR, RAKHAWAH, ISTIFAL, INFITAH, ISMAT, LIN]),
  P("ب", "الباء", "bāʾ", M.shafatan, [JAHR, SHIDDAH, ISTIFAL, INFITAH, IDHLAQ, QALQALAH]),
  P("م", "الميم", "mīm", M.shafatan, [JAHR, BAYNIYYAH, ISTIFAL, INFITAH, IDHLAQ, GHUNNAH_SIFA]),
  P("ا", "الألف", "alif", M.jawf, [JAHR, RAKHAWAH, ISTIFAL, INFITAH, ISMAT])
]);
var SEAT_NORMALIZE = {
  "أ": "ء",
  "إ": "ء",
  "ؤ": "ء",
  "ئ": "ء",
  "ٱ": "ا",
  "ى": "ي",
  "ة": "ه",
  "ٰ": "ا",
  "ۥ": "و",
  "ۦ": "ي"
};
function describeLetter(char) {
  const c = SEAT_NORMALIZE[char] ?? char;
  const p = LETTER_PROFILES.get(c);
  if (p === void 0) throw new RangeError(`No letter profile for ${JSON.stringify(char)}`);
  return p;
}

export {
  RULE_META,
  TokenizeError,
  isSakin,
  tokenize,
  isMaddLetter,
  isLinLetter,
  DerivationError,
  annotateTokens,
  annotate,
  annotationsAt,
  HAFS_SAKT_SITES,
  HAFS_SHATIBIYYAH,
  LETTER_PROFILES,
  describeLetter
};
