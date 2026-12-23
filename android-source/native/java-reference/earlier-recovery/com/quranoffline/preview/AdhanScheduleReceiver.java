package com.quranoffline.preview;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
public final class AdhanScheduleReceiver extends BroadcastReceiver {
 @Override public void onReceive(Context c,Intent i){
  if(i==null)return;
  String a=i.getAction();
  if(!AdhanSystem.DUE.equals(a)&&!Intent.ACTION_BOOT_COMPLETED.equals(a)&&!Intent.ACTION_MY_PACKAGE_REPLACED.equals(a)&&!Intent.ACTION_TIME_CHANGED.equals(a)&&!"android.app.action.SCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED".equals(a))return;
  AdhanPlan.Event slot=AdhanSystem.DUE.equals(a)?AdhanSystem.take(c,i):null;
  try{AdhanSystem.rearm(c);}catch(RuntimeException ignored){}
  if(slot==null||!AdhanSystem.quietAllowed(c))return;
  Intent play=new Intent(c,AdhanPlaybackService.class).setAction(AdhanPlaybackService.PLAY).putExtra("prayer",slot.prayer).putExtra("tag",i.getStringExtra("tag"));
  try{if(Build.VERSION.SDK_INT>=26)c.startForegroundService(play);else c.startService(play);}catch(RuntimeException ignored){}
 }
}
