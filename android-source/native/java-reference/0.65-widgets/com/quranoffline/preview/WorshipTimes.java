package com.quranoffline.preview;

import java.util.Calendar;
import java.util.Locale;
import java.util.TimeZone;

/** Pure scheduling rules. The user chooses wall-clock slots on their current device zone. */
final class WorshipTimes {
    static final String[] KEYS = {"morning","duas","hawqala","evening","tasbih","garden","reading"};
    static final String[] DEFAULTS = {"07:00","10:30","13:15","17:00","19:00","20:15","21:15"};
    static final int WINDOW = 75 * 60 * 1000;
    static boolean valid(String s) { return s != null && s.matches("(?:[01][0-9]|2[0-3]):[0-5][0-9]"); }
    static int index(String s) { for(int i=0;i<KEYS.length;i++) if(KEYS[i].equals(s)) return i; return -1; }
    static String day(long now, TimeZone zone) {
        Calendar d=Calendar.getInstance(zone,Locale.US);d.setTimeInMillis(now);
        return String.format(Locale.US,"%04d-%02d-%02d",d.get(Calendar.YEAR),d.get(Calendar.MONTH)+1,d.get(Calendar.DAY_OF_MONTH));
    }
    static long next(long now,String time,TimeZone zone,String already) {
        if(!valid(time)) return 0;
        int h=Integer.parseInt(time.substring(0,2)),m=Integer.parseInt(time.substring(3));
        Calendar d=Calendar.getInstance(zone,Locale.US);d.setTimeInMillis(now);
        d.set(Calendar.HOUR_OF_DAY,12);d.set(Calendar.MINUTE,0);d.set(Calendar.SECOND,0);d.set(Calendar.MILLISECOND,0);
        for(int i=0;i<3;i++,d.add(Calendar.DATE,1)){
            Calendar candidate=(Calendar)d.clone();candidate.set(Calendar.HOUR_OF_DAY,h);candidate.set(Calendar.MINUTE,m);
            long when=candidate.getTimeInMillis();
            if(when>now && !day(when,zone).equals(already))return when;
        }
        return 0;
    }
    static boolean shouldDeliver(long now,long expected,TimeZone zone,String already){
        return expected>0&&now>=expected&&now-expected<=WINDOW&&day(now,zone).equals(day(expected,zone))&&!day(now,zone).equals(already);
    }
}
