package com.quranoffline.preview;

/** Exact user audition masters. Approved exact HTTPS sources, not bundled into the app. */
final class AdhanUserVoices {
 static final class Entry {
  final String id, label, sha, url; final long bytes;
  Entry(String id,String label,long bytes,String sha,String url){this.id=id;this.label=label;this.bytes=bytes;this.sha=sha;this.url=url;}
  String filename(){return id+".m4a";}
 }
 static final Entry[] ALL={
  new Entry("hamdy-std-v1","حمدي بن أحمد الدغريري",3057528,"c8b276c3c6e41759c94eaaa462b555bb9b8b9190e88da8b099d2b46812e8c726","https://amrahmedhamouda-prog.github.io/quran-offline/hamdy-std-v1.m4a"),
  new Entry("shaker-std-v1","محمد علي شاكر",2547240,"6b86f658cd5e7967e28df45e678f566f9d87d744e0c8265d11a693aba4b40bb1","https://amrahmedhamouda-prog.github.io/quran-offline/shaker-std-v1.m4a"),
  new Entry("makkah-selected-std-v1","أذان مكة",3059644,"50633b4357d6dfbf1b2e18662dfd3446481b4a17125511587785b2c3f7d6ba3c","https://amrahmedhamouda-prog.github.io/quran-offline/makkah-selected-std-v1.m4a"),
 };
 static Entry approved(String id){for(Entry e:ALL)if(e.id.equals(id)&&e.url!=null&&e.url.startsWith("https://"))return e;return null;}
}
