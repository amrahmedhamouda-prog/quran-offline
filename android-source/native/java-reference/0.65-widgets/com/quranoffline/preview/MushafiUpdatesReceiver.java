package com.quranoffline.preview;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.util.Log;

/** Private receiver for alarm PendingIntents and protected platform lifecycle broadcasts. */
public final class MushafiUpdatesReceiver extends BroadcastReceiver {
    @Override public void onReceive(Context c,Intent i){
        final String a=i.getAction();
        try{
            if(WorshipReminders.FIRE.equals(a)){WorshipReminders.fire(c,i.getIntExtra("slot",-1),i.getLongExtra("at",0));return;}
            if(PrayerWidget.UPDATE.equals(a)){PrayerWidget.render(c);return;}
            if(Intent.ACTION_TIME_CHANGED.equals(a)||Intent.ACTION_TIMEZONE_CHANGED.equals(a)||Intent.ACTION_BOOT_COMPLETED.equals(a)||Intent.ACTION_MY_PACKAGE_REPLACED.equals(a)){
                try{WorshipReminders.refresh(c,true);}finally{PrayerWidget.render(c);ResumeWidget.render(c);PortionWidget.render(c);}
            }else if(Intent.ACTION_LOCALE_CHANGED.equals(a)||"android.app.action.SCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED".equals(a))PrayerWidget.render(c);
        }catch(RuntimeException e){Log.w("MushafiUpdates","Could not update local scheduling",e);}
    }
}
