package com.quranoffline.preview;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.HashSet;
import java.util.Set;
final class AdhanPlan {
 static final long DAY=86_400_000L, MAX_LEAD=370*DAY, FRESH=90_000L;
 static final String RECORDING="aaqib-std-v1",ADAM="adam-std-v1",MALMO="malmo-fajr-v1";
 static boolean standard(String id){return RECORDING.equals(id)||ADAM.equals(id)||AdhanUserVoices.approved(id)!=null;}
 static boolean fajr(String id){return MALMO.equals(id);}
 static String audio(String id,String prayer){
  if(!PRAYERS.contains(prayer))return null;
  if("fajr".equals(prayer))return fajr(id)?"malmo-240.webm":null;
  if(ADAM.equals(id))return "beautiful.ogg";
  AdhanUserVoices.Entry custom=AdhanUserVoices.approved(id);if(custom!=null)return custom.filename();
  return RECORDING.equals(id)?"adhan/aaqib-standard-original.mp3":null;
 }
 static String credit(String id){if(ADAM.equals(id))return "الأذان الجميل";if(MALMO.equals(id))return "أذان الفجر";AdhanUserVoices.Entry custom=AdhanUserVoices.approved(id);return custom!=null?custom.label:"عاقب عزيز";}
 static long watchdog(int ms){return ms>0&&ms<=300_000?ms+5_000L:-1L;}
 static final Set<String> PRAYERS=new HashSet<>(java.util.Arrays.asList("fajr","dhuhr","asr","maghrib","isha"));
 static final class Event {final long at;final String prayer;Event(long at,String prayer){this.at=at;this.prayer=prayer;}}
 static List<Event> check(List<Event> in,long now){
  if(in.size()>1500)throw new IllegalArgumentException("Too many scheduled times");
  ArrayList<Event> out=new ArrayList<>();long prior=0;
  for(Event e:in){if(e.at<=prior||e.at>now+MAX_LEAD||!PRAYERS.contains(e.prayer))throw new IllegalArgumentException("Invalid scheduled time");prior=e.at;if(e.at>now)out.add(e);}
  return Collections.unmodifiableList(out);
 }
 static Event next(List<Event> events,long after){for(Event e:events)if(e.at>after)return e;return null;}
 static boolean fresh(Event e,long now){return e!=null&&now>=e.at&&now-e.at<=FRESH;}
}
