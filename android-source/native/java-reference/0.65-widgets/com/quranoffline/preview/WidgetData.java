package com.quranoffline.preview;

import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.SharedPreferences;
import java.text.NumberFormat;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Locale;
import java.util.TimeZone;
import org.json.JSONObject;

final class WidgetData {
    static final int GOLD=0xffffcc65, PALE=0xffc0cbe0, WHITE=0xfff2f5ff;
    private static final HashSet<String> ZONES=new HashSet<>(Arrays.asList(TimeZone.getAvailableIDs()));
    static SharedPreferences prefs(Context c){return c.getSharedPreferences("mushafi_widgets_v1",0);}
    static boolean en(Context c){return prefs(c).getBoolean("en",!"ar".equals(Locale.getDefault().getLanguage()));}
    static Locale locale(Context c){return en(c)?Locale.ENGLISH:new Locale("ar","SA");}
    static String l(Context c,String a,String b){return en(c)?b:a;}
    static String number(Context c,int n){NumberFormat f=NumberFormat.getIntegerInstance(locale(c));f.setGroupingUsed(false);return f.format(n);}
    static boolean validZone(String z){return z!=null&&z.length()<=70&&ZONES.contains(z);}
    static JSONObject obj(String raw){try{return new JSONObject(raw);}catch(Exception e){return new JSONObject();}}
    static JSONObject data(Context c,String key){return obj(prefs(c).getString(key,"{}"));}
    static boolean set(Context c,String key,String raw){
        SharedPreferences p=prefs(c);String current=p.getString(key,"");
        if(current.equals(raw))return false;
        p.edit().putString(key,raw).apply();return true;
    }
    static int[] ids(Context c,Class<?> widget){return AppWidgetManager.getInstance(c).getAppWidgetIds(new ComponentName(c,widget));}
    static PendingIntent tap(Context c,int i,String key){return PendingIntent.getActivity(c,41900+i,WorshipReminders.open(c,key),PendingIntent.FLAG_UPDATE_CURRENT|PendingIntent.FLAG_IMMUTABLE);}
}
