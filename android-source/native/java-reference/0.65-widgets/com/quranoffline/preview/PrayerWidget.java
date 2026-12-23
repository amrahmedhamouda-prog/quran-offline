package com.quranoffline.preview;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.Context;
import android.content.Intent;
import android.icu.util.IslamicCalendar;
import android.os.Build;
import android.os.SystemClock;
import android.text.format.DateFormat;
import android.view.View;
import android.widget.RemoteViews;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Locale;
import java.util.TimeZone;
import org.json.JSONArray;
import org.json.JSONObject;

public final class PrayerWidget extends AppWidgetProvider {
    static final String UPDATE="com.quranoffline.preview.PRAYER_WIDGET_REFRESH";
    private static final int[] DOT={WidgetR.id.pr_dot_fajr,WidgetR.id.pr_dot_dhuhr,WidgetR.id.pr_dot_asr,WidgetR.id.pr_dot_maghrib,WidgetR.id.pr_dot_isha};
    private static final int[] NAME={WidgetR.id.pr_name_fajr,WidgetR.id.pr_name_dhuhr,WidgetR.id.pr_name_asr,WidgetR.id.pr_name_maghrib,WidgetR.id.pr_name_isha};
    private static final int[] TIME={WidgetR.id.pr_time_fajr,WidgetR.id.pr_time_dhuhr,WidgetR.id.pr_time_asr,WidgetR.id.pr_time_maghrib,WidgetR.id.pr_time_isha};
    private static final int[] POS={0,2,3,4,5};
    private static final String[] AR={"الفجر","الظهر","العصر","المغرب","العشاء"}, EN={"Fajr","Dhuhr","Asr","Maghrib","Isha"};
    @Override public void onUpdate(Context c,AppWidgetManager m,int[] ids){render(c);}
    @Override public void onDisabled(Context c){schedule(c,0);}
    private static void show(RemoteViews v,int id,boolean yes){v.setViewVisibility(id,yes?View.VISIBLE:View.GONE);}
    private static PendingIntent alarm(Context c,boolean existing){return PendingIntent.getBroadcast(c,41899,new Intent(c,MushafiUpdatesReceiver.class).setAction(UPDATE),PendingIntent.FLAG_IMMUTABLE|(existing?PendingIntent.FLAG_NO_CREATE:PendingIntent.FLAG_UPDATE_CURRENT));}
    private static void schedule(Context c,long at){
        AlarmManager manager=c.getSystemService(AlarmManager.class);
        if(at<=0){PendingIntent t=alarm(c,true);if(t!=null){manager.cancel(t);t.cancel();}return;}
        PendingIntent t=alarm(c,false);
        // Use existing exact-alarm access if present, without requiring it for adding the widget.
        try{if(Build.VERSION.SDK_INT<31||manager.canScheduleExactAlarms()){
            manager.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP,at,t);return;
        }}catch(SecurityException ignored){}
        manager.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP,at,t);
    }
    private static String hijri(long now,String zone,Locale lang){
        android.icu.util.ULocale u=android.icu.util.ULocale.forLocale(lang);
        IslamicCalendar cal=new IslamicCalendar(android.icu.util.TimeZone.getTimeZone(zone),u);
        cal.setCalculationType(IslamicCalendar.CalculationType.ISLAMIC_UMALQURA);cal.setTimeInMillis(now);
        android.icu.text.SimpleDateFormat f=new android.icu.text.SimpleDateFormat("d MMMM yyyy G",u);f.setCalendar(cal);
        return f.format(new java.util.Date(now));
    }
    private static long midnight(long now,TimeZone tz){
        Calendar cal=Calendar.getInstance(tz,Locale.US);cal.setTimeInMillis(now);cal.add(Calendar.DATE,1);cal.set(Calendar.HOUR_OF_DAY,0);cal.set(Calendar.MINUTE,0);cal.set(Calendar.SECOND,0);cal.set(Calendar.MILLISECOND,0);return cal.getTimeInMillis();
    }
    static long[] next(JSONArray today, JSONArray tomorrow,long now){
        if(today==null)return new long[]{-1,0};
        for(int j=0;j<POS.length;j++){long t=today.optLong(POS[j]);if(t>now)return new long[]{j,t};}
        long t=tomorrow==null?0:tomorrow.optLong(0);return t>now?new long[]{0,t}:new long[]{-1,0};
    }
    static synchronized void render(Context c){
        int[] ids=WidgetData.ids(c,PrayerWidget.class);if(ids.length==0){schedule(c,0);return;}
        long now=System.currentTimeMillis();Locale locale=WidgetData.locale(c); boolean en=WidgetData.en(c);
        JSONObject p=WidgetData.data(c,"prayer"), days=p.optJSONObject("days");
        String zone=p.optString("zone"); boolean valid=WidgetData.validZone(zone);
        TimeZone tz=valid?TimeZone.getTimeZone(zone):TimeZone.getDefault();
        long end=midnight(now,tz);
        JSONArray today=valid&&days!=null?days.optJSONArray(WorshipTimes.day(now,tz)):null;
        JSONArray tomorrow=valid&&days!=null?days.optJSONArray(WorshipTimes.day(end+60000L,tz)):null;
        RemoteViews v=new RemoteViews(c.getPackageName(),WidgetR.layout.mushafi_prayer);
        v.setInt(WidgetR.id.widget_root,"setLayoutDirection",en?View.LAYOUT_DIRECTION_LTR:View.LAYOUT_DIRECTION_RTL);
        v.setOnClickPendingIntent(WidgetR.id.widget_root,WidgetData.tap(c,1,"prayer"));
        show(v,WidgetR.id.pr_hijri,today!=null);show(v,WidgetR.id.pr_empty,today==null);
        show(v,WidgetR.id.pr_row,today!=null);show(v,WidgetR.id.pr_footer,today!=null);
        show(v,WidgetR.id.pr_timing,false);show(v,WidgetR.id.pr_clock,false);
        v.setChronometer(WidgetR.id.pr_clock,SystemClock.elapsedRealtime(),null,false);
        if(today==null){
            v.setTextViewText(WidgetR.id.pr_greg,WidgetData.l(c,"مواقيت الصلاة","Prayer times"));
            v.setTextViewText(WidgetR.id.pr_empty,valid?WidgetData.l(c,"افتح مصحفي لتحديث المواقيت","Open Mushafi to refresh prayer times"):WidgetData.l(c,"اضغط لتضبط موقع الصلاة","Tap to set your prayer location"));
        }else{
            boolean hour24=DateFormat.is24HourFormat(c);
            SimpleDateFormat day=new SimpleDateFormat("EEE، d MMM yyyy".replace("،",en?",":"،"),locale);day.setTimeZone(tz);
            SimpleDateFormat hour=new SimpleDateFormat(hour24?"HH:mm":"h:mm a",locale);hour.setTimeZone(tz);
            v.setTextViewText(WidgetR.id.pr_greg,day.format(now));v.setTextViewText(WidgetR.id.pr_hijri,hijri(now,zone,locale));
            final long[] up=next(today,tomorrow,now);int kind=(int)up[0];long time=up[1];
            String[] names=en?EN:AR;
            for(int j=0;j<NAME.length;j++){
                long at=today.optLong(POS[j]); boolean selected=kind==j;
                v.setTextViewText(NAME[j],names[j]);v.setTextViewText(TIME[j],at>0?hour.format(at):"–");
                v.setTextColor(NAME[j],selected?WidgetData.GOLD:WidgetData.PALE);v.setTextColor(TIME[j],selected?WidgetData.GOLD:WidgetData.WHITE);
                v.setImageViewResource(DOT[j],selected?WidgetR.drawable.mushafi_widget_dot_next:WidgetR.drawable.mushafi_widget_dot);
                v.setContentDescription(NAME[j],selected?WidgetData.l(c,"الصلاة القادمة: ","Next prayer: ")+names[j]:names[j]);
            }
            if(kind>=0){
                boolean tomorrowTarget=time>=end;
                v.setTextViewText(WidgetR.id.pr_next,WidgetData.l(c,"حتى ","Until ")+names[kind]+(tomorrowTarget?WidgetData.l(c," غدًا"," tomorrow"):""));
                v.setChronometerCountDown(WidgetR.id.pr_clock,true);
                v.setChronometer(WidgetR.id.pr_clock,SystemClock.elapsedRealtime()+(time-now),null,true);
                show(v,WidgetR.id.pr_timing,true);show(v,WidgetR.id.pr_clock,true);
            }
            long sunrise=today.optLong(1);v.setTextViewText(WidgetR.id.pr_sun,WidgetData.l(c,"الشروق ","Sunrise ")+(sunrise>0?hour.format(sunrise):"–"));
            String city=p.optString("name");v.setTextViewText(WidgetR.id.pr_city,city.isEmpty()?WidgetData.l(c,"موقعك المحفوظ","Saved location"):city);
            end=time>now?Math.min(end,time):end;
        }
        AppWidgetManager.getInstance(c).updateAppWidget(ids,v);
        schedule(c,today==null?0:end+500);
    }
}
