package com.quranoffline.preview;
import android.Manifest;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.provider.Settings;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;
import com.getcapacitor.annotation.Permission;
import com.getcapacitor.annotation.PermissionCallback;
import org.json.JSONArray;
import com.getcapacitor.JSObject;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicReference;

@CapacitorPlugin(name="MushafiAdhan",permissions={@Permission(alias="notify",strings={Manifest.permission.POST_NOTIFICATIONS})})
public final class MushafiAdhan extends Plugin {
 private final ExecutorService mediaWorker=Executors.newSingleThreadExecutor();
 private final AtomicReference<AtomicBoolean> mediaJob=new AtomicReference<>();
 @PluginMethod public void status(PluginCall c){c.resolve(AdhanSystem.status(getContext()));}
 @PluginMethod public void downloadVoice(PluginCall c){
  AdhanMedia.Source source=AdhanMedia.source(c.getString("id",""));if(source==null){c.reject("Recording not available");return;}
  AtomicBoolean cancel=new AtomicBoolean();if(!mediaJob.compareAndSet(null,cancel)){c.reject("Another recording is downloading");return;}
  mediaWorker.execute(()->{try{AdhanMedia.download(getContext(),source,cancel);status(c);}catch(Exception e){c.reject(cancel.get()?"Download cancelled":"Could not download this recording");}finally{mediaJob.compareAndSet(cancel,null);}});
 }
 @PluginMethod public void cancelVoiceDownload(PluginCall c){AtomicBoolean cancel=mediaJob.get();if(cancel!=null)cancel.set(true);status(c);}
 @PluginMethod public void localVoiceSource(PluginCall c){mediaWorker.execute(()->{try{c.resolve(new JSObject().put("file",AdhanMedia.listenUrl(getContext(),c.getString("id",""))));}catch(Exception e){c.reject("Recording not available");}});}

 @PluginMethod public void exactSettings(PluginCall c){
  if(Build.VERSION.SDK_INT<31){status(c);return;}
  try{getActivity().startActivity(new Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM,Uri.parse("package:"+getContext().getPackageName())));status(c);}catch(RuntimeException e){c.reject("Could not open alarms settings");}
 }
 @PluginMethod public void notifications(PluginCall c){
  if(AdhanSystem.notifications(getContext())){status(c);return;}
  try{
   if(Build.VERSION.SDK_INT>=33&&!asked&&getContext().checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS)!=android.content.pm.PackageManager.PERMISSION_GRANTED){asked=true;requestPermissionForAlias("notify",c,"afterNotify");return;}
   boolean channel=Build.VERSION.SDK_INT>=26&&AdhanSystem.appNotifications(getContext());
   Intent i=new Intent(channel?Settings.ACTION_CHANNEL_NOTIFICATION_SETTINGS:Build.VERSION.SDK_INT>=26?Settings.ACTION_APP_NOTIFICATION_SETTINGS:Settings.ACTION_APPLICATION_DETAILS_SETTINGS);if(channel)i.putExtra(Settings.EXTRA_CHANNEL_ID,AdhanSystem.CHANNEL);
   if(Build.VERSION.SDK_INT>=26)i.putExtra(Settings.EXTRA_APP_PACKAGE,getContext().getPackageName());else i.setData(Uri.parse("package:"+getContext().getPackageName()));getActivity().startActivity(i);status(c);
  }catch(RuntimeException e){c.reject("Could not open notifications settings");}
 }
 private boolean asked;
 @PermissionCallback private void afterNotify(PluginCall c){status(c);}
 @PluginMethod public void enable(PluginCall c){try{
  String v=c.getString("times","");if(v.isEmpty()||v.length()>63000)throw new IllegalArgumentException();
  c.resolve(AdhanSystem.save(getContext(),c.getString("recording",""),c.getString("fajrRecording",""),new JSONArray(v)));
 }catch(Exception e){c.reject("Could not schedule the adhan");}}
 @PluginMethod public void disable(PluginCall c){AdhanSystem.disable(getContext());status(c);}
}
