package com.quranoffline.preview;

import android.Manifest;
import android.app.AlarmManager;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.os.Build;
import java.util.TimeZone;
import java.util.UUID;
import org.json.JSONObject;

final class WorshipReminders {
    static final String CHANNEL="mushafi_worship_v1";
    static final String FIRE="com.quranoffline.preview.WORSHIP_REMINDER";
    static final String TAP="com.quranoffline.preview.WORSHIP_OPEN";
    static final int BASE=41820;
    private static final String[][] AR={
        {"أذكار الصباح","ابدأ يومك بقراءة أذكار الصباح."},
        {"تذكير بالدعاء","خُد لحظة للدعاء. افتح الأدعية واختر ما تحب."},
        {"الحوقلة","ردّد: لا حول ولا قوة إلا بالله."},
        {"أذكار المساء","خُد لحظة لقراءة أذكار المساء."},
        {"تذكير بالتسبيح","خُد لحظة للتسبيح: سبحان الله."},
        {"ابني جنتك","افتح جنتك في مصحفي، وسجّل ما قلته من الذكر."},
        {"وردك اليومي","حتى لو آيات قليلة، كل يوم بيفرق. كمّل وردك من حيث توقّفت."}
    };
    private static final String[][] EN={
        {"Morning adhkar","Start your day with the morning remembrances."},
        {"A moment for dua","Take a moment to make dua. Open the supplications and choose one."},
        {"Hawqala reminder","Say: La hawla wa la quwwata illa billah."},
        {"Evening adhkar","Take a moment for the evening remembrances."},
        {"Tasbih reminder","Take a moment to say Subhan Allah."},
        {"Build your garden","Open your garden in Mushafi and log the remembrance you said."},
        {"Your daily Quran reading","Even a few verses count. Pick up where you left off."}
    };
    static String title(int i,boolean en){return (en?EN:AR)[i][0];}
    static String body(int i,boolean en){return (en?EN:AR)[i][1];}
    static NotificationManager manager(Context c){return c.getSystemService(NotificationManager.class);}
    static SharedPreferences prefs(Context c){return c.getSharedPreferences("mushafi_worship_reminders_v1",0);}
    static boolean permitted(Context c){
        if(Build.VERSION.SDK_INT>=33&&c.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS)!=PackageManager.PERMISSION_GRANTED)return false;
        NotificationManager nm=manager(c);if(nm==null||!nm.areNotificationsEnabled())return false;
        if(Build.VERSION.SDK_INT>=26){NotificationChannel ch=nm.getNotificationChannel(CHANNEL);if(ch!=null&&ch.getImportance()==NotificationManager.IMPORTANCE_NONE)return false;}
        return true;
    }
    static void channel(Context c, boolean en){
        if(Build.VERSION.SDK_INT>=26){
            NotificationChannel ch=new NotificationChannel(CHANNEL,en?"Worship reminders":"تذكيرات العبادة",NotificationManager.IMPORTANCE_DEFAULT);
            ch.setDescription(en?"Adhkar, supplications, tasbih, garden and daily Quran reading":"الأذكار والأدعية والتسبيح وجنتك والورد اليومي");
            manager(c).createNotificationChannel(ch);
        }
    }
    static String config(Context c){return prefs(c).getString("slots","{}");}
    static String time(Context c,int i){try{return new JSONObject(config(c)).optString(WorshipTimes.KEYS[i],"");}catch(Exception e){return "";}}
    static boolean active(Context c){for(int i=0;i<WorshipTimes.KEYS.length;i++)if(WorshipTimes.valid(time(c,i)))return true;return false;}
    static boolean english(Context c){return prefs(c).getBoolean("en",false);}
    static boolean scheduled(Context c){
        if(!active(c)||!permitted(c))return false;
        long now=System.currentTimeMillis();
        for(int i=0;i<WorshipTimes.KEYS.length;i++) if(WorshipTimes.valid(time(c,i)) && (prefs(c).getLong("at"+i,0)<=now || token(c,i,0,true)==null))return false;
        return true;
    }
    private static synchronized String secret(Context c){
        SharedPreferences p=prefs(c);String token=p.getString("tapToken","");
        if(token.isEmpty()){token=UUID.randomUUID().toString();p.edit().putString("tapToken",token).apply();}
        return token;
    }
    static Intent open(Context c,String key){return new Intent().setClassName(c,c.getPackageName()+".MainActivity").setAction(TAP)
        .setFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP|Intent.FLAG_ACTIVITY_SINGLE_TOP).putExtra("destination",key).putExtra("tapToken",secret(c));}
    static String route(Context c,Intent i){
        if(i==null||!TAP.equals(i.getAction())||!secret(c).equals(i.getStringExtra("tapToken")))return "";
        String k=i.getStringExtra("destination");i.removeExtra("destination");i.removeExtra("tapToken");
        return WorshipTimes.index(k)>=0||"prayer".equals(k)||"continue".equals(k)||"portion".equals(k)?k:"";
    }
    private static PendingIntent token(Context c,int i,long at,boolean lookup){
        Intent intent=new Intent(c,MushafiUpdatesReceiver.class).setAction(FIRE).putExtra("slot",i).putExtra("at",at);
        return PendingIntent.getBroadcast(c,BASE+i,intent,PendingIntent.FLAG_IMMUTABLE|(lookup?PendingIntent.FLAG_NO_CREATE:PendingIntent.FLAG_UPDATE_CURRENT));
    }
    private static void cancel(Context c,int i){
        PendingIntent pi=token(c,i,0,true);if(pi!=null){c.getSystemService(AlarmManager.class).cancel(pi);pi.cancel();}
        prefs(c).edit().remove("at"+i).apply();
    }
    private static void arm(Context c,int i,long at){
        if(at<=0){cancel(c,i);return;}
        AlarmManager alarms=c.getSystemService(AlarmManager.class);PendingIntent pi=token(c,i,at,false);
        try {
            // No special permission prompt for these reminders. Standard OS batching can delay delivery.
            alarms.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP,at,pi);
            prefs(c).edit().putLong("at"+i,at).apply();
        }catch(RuntimeException e){cancel(c,i);throw e;}
    }
    static synchronized void save(Context c,String slots,boolean en){
        if(!prefs(c).edit().putString("slots",slots).putBoolean("en",en).commit()) throw new IllegalStateException("Reminders were not saved");
        if(active(c))channel(c,en);
        refresh(c,true);
        for(int i=0;i<WorshipTimes.KEYS.length;i++)if(!WorshipTimes.valid(time(c,i)))manager(c).cancel(BASE+i);
    }
    static synchronized void language(Context c,boolean en){if(en!=english(c)){prefs(c).edit().putBoolean("en",en).apply();if(active(c))channel(c,en);}}
    static synchronized void refresh(Context c,boolean replace){
        long now=System.currentTimeMillis();TimeZone zone=TimeZone.getDefault();SharedPreferences p=prefs(c);
        boolean can=permitted(c); final String today=WorshipTimes.day(now,zone);
        for(int i=0;i<WorshipTimes.KEYS.length;i++) {
            String t=time(c,i);long old=p.getLong("at"+i,0);String already=p.getString("sent"+i,"");
            if(!can||!WorshipTimes.valid(t)){if(old!=0||token(c,i,0,true)!=null)cancel(c,i);continue;}
            // Preserve an armed inexact alarm still eligible to arrive today after an ordinary app resume.
            if(!replace&&token(c,i,0,true)!=null&&(old>now||WorshipTimes.shouldDeliver(now,old,zone,already)))continue;
            arm(c,i,WorshipTimes.next(now,t,zone,already.equals(today)?today:""));
        }
    }
    static synchronized void fire(Context c,int i,long expected){
        if(i<0||i>=WorshipTimes.KEYS.length||expected<=0)return;
        SharedPreferences p=prefs(c);
        if(p.getLong("at"+i,0)!=expected)return;
        String t=time(c,i);
        if(!WorshipTimes.valid(t)||!permitted(c)){cancel(c,i);return;}
        TimeZone zone=TimeZone.getDefault();long now=System.currentTimeMillis();String sent=p.getString("sent"+i,"");
        boolean post=WorshipTimes.shouldDeliver(now,expected,zone,sent);
        if(post){sent=WorshipTimes.day(now,zone);p.edit().putString("sent"+i,sent).commit();}
        arm(c,i,WorshipTimes.next(now,t,zone,sent));
        if(post){
            boolean en=english(c);channel(c,en);
            Notification.Builder b=Build.VERSION.SDK_INT>=26?new Notification.Builder(c,CHANNEL):new Notification.Builder(c);
            PendingIntent tap=PendingIntent.getActivity(c,BASE+i,open(c,WorshipTimes.KEYS[i]),PendingIntent.FLAG_IMMUTABLE|PendingIntent.FLAG_UPDATE_CURRENT);
            manager(c).notify(BASE+i,b.setSmallIcon(android.R.drawable.ic_popup_reminder).setContentTitle(title(i,en)).setContentText(body(i,en))
                .setStyle(new Notification.BigTextStyle().bigText(body(i,en))).setContentIntent(tap).setAutoCancel(true)
                .setCategory(Notification.CATEGORY_REMINDER).setVisibility(Notification.VISIBILITY_PRIVATE).build());
        }
    }
}
