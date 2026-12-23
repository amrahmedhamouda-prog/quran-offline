package com.quranoffline.preview;
import android.Manifest;
import android.app.AlarmManager;
import android.app.NotificationManager;
import android.app.NotificationChannel;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.os.Build;
import com.getcapacitor.JSObject;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import org.json.JSONArray;
import org.json.JSONException;
final class AdhanSystem {
 static final String DUE="mushafi.AD_HAN_DUE",CHANNEL="mushafi-prayer-adhan";
 private static SharedPreferences prefs(Context c){return c.getSharedPreferences("mushafi-adhan-plan-v1",Context.MODE_PRIVATE);}
 private static AlarmManager manager(Context c){return c.getSystemService(AlarmManager.class);}
 static boolean exact(Context c){AlarmManager a=manager(c);return a!=null&&(Build.VERSION.SDK_INT<31||a.canScheduleExactAlarms());}
 static boolean appNotifications(Context c){NotificationManager n=c.getSystemService(NotificationManager.class);return n!=null&&n.areNotificationsEnabled()&&(Build.VERSION.SDK_INT<33||c.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS)==PackageManager.PERMISSION_GRANTED);}
 static boolean notifications(Context c){
  if(!appNotifications(c))return false;if(Build.VERSION.SDK_INT<26)return true;
  NotificationChannel ch=c.getSystemService(NotificationManager.class).getNotificationChannel(CHANNEL);return ch==null||ch.getImportance()!=NotificationManager.IMPORTANCE_NONE;
 }
 static synchronized boolean isCurrent(Context c,String tag){SharedPreferences p=prefs(c);return tag!=null&&p.getBoolean("enabled",false)&&tag.equals(p.getString("tag",""));}
 static synchronized String voiceFor(Context c,String prayer,String tag){if(!isCurrent(c,tag))return null;return "fajr".equals(prayer)?prefs(c).getString("fajrVoice",""):prefs(c).getString("voice",AdhanPlan.RECORDING);}
 static synchronized JSObject status(Context c){
  SharedPreferences p=prefs(c);boolean enabled=p.getBoolean("enabled",false);AdhanPlan.Event event=enabled?AdhanPlan.next(read(p),Math.max(System.currentTimeMillis(),p.getLong("playedThrough",0))):null;
  JSObject userVoices=new JSObject();for(AdhanUserVoices.Entry e:AdhanUserVoices.ALL)if(AdhanUserVoices.approved(e.id)!=null)userVoices.put(e.id,AdhanMedia.ready(c,e.id));
  return new JSObject().put("userVoices",userVoices).put("readyAdam",AdhanMedia.ready(c,AdhanPlan.ADAM)).put("readyMalmo",AdhanMedia.ready(c,AdhanPlan.MALMO)).put("enabled",enabled).put("exact",exact(c)).put("notifications",notifications(c)).put("next",event==null?0L:event.at).put("armed",event!=null&&exact(c)&&notifications(c)&&intent(c,PendingIntent.FLAG_NO_CREATE,null,0)!=null);
 }
 static List<AdhanPlan.Event> fromJson(JSONArray list)throws JSONException{
  if(list==null||list.length()>1500)throw new JSONException("Invalid alarm plan");ArrayList<AdhanPlan.Event> data=new ArrayList<>();
  for(int i=0;i<list.length();i++){JSONArray e=list.getJSONArray(i);if(e.length()!=2)throw new JSONException("Invalid alarm event");data.add(new AdhanPlan.Event(e.getLong(0),e.getString(1)));}return data;
 }
 private static List<AdhanPlan.Event> read(SharedPreferences p){try{return fromJson(new JSONArray(p.getString("times","[]")));}catch(JSONException e){return new ArrayList<>();}}
 static synchronized JSObject save(Context c,String voice,String fajr,JSONArray in)throws Exception{
  if(!AdhanPlan.standard(voice)||(!"".equals(fajr)&&!AdhanPlan.fajr(fajr))||!exact(c)||!notifications(c)||!AdhanMedia.ready(c,voice)||(!fajr.isEmpty()&&!AdhanMedia.ready(c,fajr)))throw new IllegalStateException("Adhan requires permissions and a downloaded licensed recording");
  JSONArray safe=new JSONArray();for(AdhanPlan.Event e:AdhanPlan.check(fromJson(in),System.currentTimeMillis())){if("fajr".equals(e.prayer)&&!AdhanPlan.fajr(fajr))throw new IllegalArgumentException("Missing Fajr voice");safe.put(new JSONArray().put(e.at).put(e.prayer));}
  if(safe.length()==0)throw new IllegalArgumentException("No upcoming prayer times to schedule");
  SharedPreferences p=prefs(c);String tag=UUID.randomUUID().toString();long prior=p.getLong("playedThrough",0);
  if(!p.edit().putBoolean("enabled",true).putString("voice",voice).putString("fajrVoice",fajr).putString("times",safe.toString()).putString("tag",tag).putLong("playedThrough",prior).commit())throw new IllegalStateException("Could not store Adhan plan");
  try{if(!rearm(c))throw new IllegalStateException("Could not set Adhan alarm");}catch(RuntimeException e){disable(c);throw e;}
  return status(c);
 }
 private static PendingIntent intent(Context c,int flags,String tag,long at){
  Intent i=new Intent(c,AdhanScheduleReceiver.class).setAction(DUE);if(tag!=null)i.putExtra("tag",tag).putExtra("at",at);
  return PendingIntent.getBroadcast(c,6301,i,flags|PendingIntent.FLAG_IMMUTABLE);
 }
 static synchronized void disable(Context c){
  prefs(c).edit().putBoolean("enabled",false).remove("tag").remove("times").commit();cancel(c);
  c.stopService(new Intent(c,AdhanPlaybackService.class));
 }
 private static void cancel(Context c){AlarmManager a=manager(c);PendingIntent old=intent(c,PendingIntent.FLAG_NO_CREATE,null,0);if(a!=null&&old!=null){a.cancel(old);old.cancel();}}
 static synchronized boolean rearm(Context c){
  cancel(c);SharedPreferences p=prefs(c);
  if(!p.getBoolean("enabled",false)||!exact(c)||!notifications(c))return false;
  AdhanPlan.Event e=AdhanPlan.next(read(p),Math.max(System.currentTimeMillis(),p.getLong("playedThrough",0)));if(e==null)return false;
  PendingIntent alarm=intent(c,PendingIntent.FLAG_UPDATE_CURRENT,p.getString("tag",""),e.at);
  manager(c).setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP,e.at,alarm);return true;
 }
 static synchronized AdhanPlan.Event take(Context c,Intent i){
  SharedPreferences p=prefs(c);if(!p.getBoolean("enabled",false)||!p.getString("tag","").equals(i.getStringExtra("tag"))||!notifications(c)||!exact(c))return null;
  long now=System.currentTimeMillis(),wanted=i.getLongExtra("at",0);
  AdhanPlan.Event e=AdhanPlan.next(read(p),wanted-1);
  if(e==null||e.at!=wanted||wanted<=p.getLong("playedThrough",0)||!AdhanPlan.fresh(e,now))return null;
  if(!p.edit().putLong("playedThrough",wanted).commit())return null;return e;
 }
 static boolean quietAllowed(Context c){NotificationManager n=c.getSystemService(NotificationManager.class);return n!=null&&n.getCurrentInterruptionFilter()==NotificationManager.INTERRUPTION_FILTER_ALL;}
}
