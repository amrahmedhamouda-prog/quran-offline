package com.quranoffline.preview;
import android.app.*;
import android.content.Context;
import android.content.Intent;
import android.media.AudioAttributes;
import android.media.AudioFocusRequest;
import android.media.AudioManager;
import android.media.MediaPlayer;
import android.os.Build;
import android.os.IBinder;
import android.os.Handler;
import android.os.Looper;
public final class AdhanPlaybackService extends Service {
 static final String PLAY="mushafi.PLAY_ADHAN",STOP="mushafi.STOP_ADHAN";
 private static final String CHANNEL=AdhanSystem.CHANNEL;
 private static final int ID=5143;
 private MediaPlayer player;
 private AudioManager audio;
 private AudioFocusRequest focus;
 private final Handler h=new Handler(Looper.getMainLooper());
 private final Runnable expiry=this::close;
 private final AudioManager.OnAudioFocusChangeListener loss=v->{if(v<0)h.post(this::close);};
 private final AudioAttributes attrs=new AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_ALARM).setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).build();
 @Override public IBinder onBind(Intent i){return null;}
 @Override public int onStartCommand(Intent intent,int flags,int startId){
  String move=intent==null?null:intent.getAction();if(STOP.equals(move)){close();return START_NOT_STICKY;}
  if(!PLAY.equals(move)){close();return START_NOT_STICKY;}
  if(player!=null)return START_NOT_STICKY;
  String name=intent.getStringExtra("prayer");
  if(!AdhanSystem.isCurrent(this,intent.getStringExtra("tag"))||!AdhanPlan.PRAYERS.contains(name)||!AdhanSystem.quietAllowed(this)||!AdhanSystem.notifications(this)){close();return START_NOT_STICKY;}
  String voice=AdhanSystem.voiceFor(this,name,intent.getStringExtra("tag"));String path=AdhanPlan.audio(voice,name);if(path==null){close();return START_NOT_STICKY;}
  audio=(AudioManager)getSystemService(Context.AUDIO_SERVICE);if(audio==null||audio.getRingerMode()!=AudioManager.RINGER_MODE_NORMAL||audio.getStreamVolume(AudioManager.STREAM_ALARM)==0||audio.getMode()==AudioManager.MODE_IN_CALL||audio.getMode()==AudioManager.MODE_IN_COMMUNICATION){close();return START_NOT_STICKY;}
  try{
   NotificationManager n=getSystemService(NotificationManager.class);
   if(Build.VERSION.SDK_INT>=26)n.createNotificationChannel(new NotificationChannel(CHANNEL,"أذان مصحفي",NotificationManager.IMPORTANCE_LOW));
   PendingIntent stop=PendingIntent.getService(this,6310,new Intent(this,AdhanPlaybackService.class).setAction(STOP),PendingIntent.FLAG_UPDATE_CURRENT|PendingIntent.FLAG_IMMUTABLE);
   Notification.Builder b=Build.VERSION.SDK_INT>=26?new Notification.Builder(this,CHANNEL):new Notification.Builder(this);
   b.setSmallIcon(android.R.drawable.ic_lock_idle_alarm).setContentTitle("أذان مصحفي").setContentText(AdhanPlan.MALMO.equals(voice)?AdhanPlan.credit(voice):label(name)+" · "+AdhanPlan.credit(voice)).setOnlyAlertOnce(true).setOngoing(true).addAction(new Notification.Action.Builder(android.R.drawable.ic_media_pause,"إيقاف الأذان",stop).build());
   if(Build.VERSION.SDK_INT>=29)startForeground(ID,b.build(),android.content.pm.ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PLAYBACK);else startForeground(ID,b.build());
   int result;if(Build.VERSION.SDK_INT>=26){focus=new AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN_TRANSIENT).setOnAudioFocusChangeListener(loss,h).setAudioAttributes(attrs).setWillPauseWhenDucked(true).build();result=audio.requestAudioFocus(focus);}else result=audio.requestAudioFocus(loss,AudioManager.STREAM_ALARM,AudioManager.AUDIOFOCUS_GAIN_TRANSIENT);
   if(result!=AudioManager.AUDIOFOCUS_REQUEST_GRANTED){close();return START_NOT_STICKY;}
   player=new MediaPlayer();player.setAudioAttributes(attrs);player.setWakeMode(this,android.os.PowerManager.PARTIAL_WAKE_LOCK);
   AdhanMedia.setDataSource(this,player,voice);
   player.setOnPreparedListener(p->{if(p==player)try{long cap=AdhanPlan.watchdog(p.getDuration());h.removeCallbacks(expiry);if(cap>0&&AdhanSystem.quietAllowed(this)){h.postDelayed(expiry,cap);p.start();}else close();}catch(IllegalStateException e){close();}});player.setOnCompletionListener(p->close());player.setOnErrorListener((p,x,y)->{close();return true;});
   h.postDelayed(expiry,30_000);player.prepareAsync();
  }catch(Exception e){close();}
  return START_NOT_STICKY;
 }
 private static String label(String prayer){switch(prayer){case "fajr":return "الفجر";case "dhuhr":return "الظهر";case "asr":return "العصر";case "maghrib":return "المغرب";case "isha":return "العشاء";default:return "";}}
 private void reset(){h.removeCallbacks(expiry);MediaPlayer p=player;player=null;if(p!=null)p.release();if(audio!=null){if(Build.VERSION.SDK_INT>=26){if(focus!=null)audio.abandonAudioFocusRequest(focus);}else audio.abandonAudioFocus(loss);}focus=null;audio=null;stopForeground(true);}
 private void close(){reset();stopSelf();}
 @Override public void onDestroy(){reset();super.onDestroy();}
}
