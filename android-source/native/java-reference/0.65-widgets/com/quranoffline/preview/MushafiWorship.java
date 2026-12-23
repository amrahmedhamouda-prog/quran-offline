package com.quranoffline.preview;

import android.Manifest;
import android.app.NotificationManager;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Build;
import android.provider.Settings;
import android.util.Log;
import com.getcapacitor.JSObject;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;
import com.getcapacitor.annotation.Permission;
import com.getcapacitor.annotation.PermissionCallback;
import java.util.Iterator;
import java.util.concurrent.atomic.AtomicReference;
import org.json.JSONArray;
import org.json.JSONObject;

@CapacitorPlugin(name="MushafiWorship", permissions={@Permission(alias="worshipNotifications",strings={Manifest.permission.POST_NOTIFICATIONS})})
public final class MushafiWorship extends Plugin {
    private final AtomicReference<String> pending=new AtomicReference<>("");
    @Override public void load(){notice(getActivity().getIntent(),false);}
    @Override protected void handleOnNewIntent(Intent i){notice(i,true);}
    @Override protected void handleOnResume(){try{WorshipReminders.refresh(getContext(),false);PrayerWidget.render(getContext());}
        catch(RuntimeException e){Log.w("MushafiWorship","Could not refresh reminder state",e);}}
    private void notice(Intent i,boolean live){String k=WorshipReminders.route(getContext(),i);if(!k.isEmpty()){
        pending.set(k);if(live)notifyListeners("worshipTap",new JSObject());}}
    @PluginMethod public void takeTap(PluginCall call){call.resolve(new JSObject().put("route",pending.getAndSet("")));}
    private JSObject state(){Context c=getContext();return new JSObject().put("slots",WorshipReminders.config(c))
        .put("canNotify",WorshipReminders.permitted(c)).put("scheduled",WorshipReminders.scheduled(c));}
    @PluginMethod public void status(PluginCall call){call.resolve(state());}
    private JSONObject slots(String raw)throws Exception{
        if(raw==null||raw.length()>2048)throw new IllegalArgumentException();JSONObject clean=new JSONObject(),got=new JSONObject(raw);
        for(String k:WorshipTimes.KEYS){String value=got.optString(k,"");if(!value.isEmpty()){
            if(!WorshipTimes.valid(value))throw new IllegalArgumentException();clean.put(k,value);}}
        return clean;
    }
    @PluginMethod public void save(PluginCall call){
        try{
            if(slots(call.getString("slots")).length()>0 && Build.VERSION.SDK_INT>=33 && getContext().checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS)!=android.content.pm.PackageManager.PERMISSION_GRANTED){
                requestPermissionForAlias("worshipNotifications",call,"permissionDone");return;
            }
            permissionDone(call);
        }catch(Exception e){call.reject("Invalid reminder settings",e);}
    }
    @PermissionCallback private void permissionDone(PluginCall call){
        try{WorshipReminders.save(getContext(),slots(call.getString("slots")).toString(),"en".equals(call.getString("lang")));call.resolve(state());}
        catch(Exception e){call.reject("Could not save reminder settings",e);}
    }
    @PluginMethod public void openSettings(PluginCall call){
        try{
            Context c=getContext();NotificationManager nm=WorshipReminders.manager(c);
            Intent i=new Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS).putExtra(Settings.EXTRA_APP_PACKAGE,c.getPackageName());
            if(Build.VERSION.SDK_INT>=26&&nm.areNotificationsEnabled()&&nm.getNotificationChannel(WorshipReminders.CHANNEL)!=null)
                i=new Intent(Settings.ACTION_CHANNEL_NOTIFICATION_SETTINGS).putExtra(Settings.EXTRA_APP_PACKAGE,c.getPackageName()).putExtra(Settings.EXTRA_CHANNEL_ID,WorshipReminders.CHANNEL);
            getActivity().startActivity(i);call.resolve();
        }catch(RuntimeException e){call.reject("Could not open Android settings",e);}
    }
    @PluginMethod public void widgetState(PluginCall call){
        Context c=getContext();JSONObject p=WidgetData.data(c,"prayer");call.resolve(new JSObject().put("fingerprint",p.optString("fingerprint")).put("generated",p.optString("generated")));
    }
    private static JSONObject parse(String s,int max) throws Exception {if(s==null||s.length()>max)throw new IllegalArgumentException();return new JSONObject(s);}
    private static boolean validDay(String s){return s.matches("[0-9]{4}-[0-9]{2}-[0-9]{2}");}
    @PluginMethod public void publishPrayer(PluginCall call){
        try{
            Context c=getContext();JSONObject p=parse(call.getString("data"),90000);
            if(p.length()>0){
                if(!WidgetData.validZone(p.getString("zone"))||p.getString("name").length()>42||p.getString("fingerprint").length()>300||!validDay(p.getString("generated")))throw new IllegalArgumentException();
                JSONObject days=p.getJSONObject("days");if(days.length()<1||days.length()>410)throw new IllegalArgumentException();
                Iterator<String> it=days.keys();while(it.hasNext()){
                    String key=it.next();JSONArray d=days.getJSONArray(key);if(!validDay(key)||d.length()!=6)throw new IllegalArgumentException();
                    for(int i=0;i<6;i++)if(d.getLong(i)<0)throw new IllegalArgumentException();
                }
            }
            if(WidgetData.set(c,"prayer",p.toString()))PrayerWidget.render(c);call.resolve();
        }catch(Exception e){call.reject("Could not update prayer widget",e);}
    }
    @PluginMethod public void publishReading(PluginCall call){
        try{
            Context c=getContext();String kind=call.getString("kind");JSONObject p=parse(call.getString("data"),2048);
            if("resume".equals(kind)){
                if(p.length()>0){int ayah=p.optInt("verse"),page=p.optInt("page");
                    if((ayah<=0||ayah>286)&&(page<=0||page>604)||p.getString("ar").length()>90||p.getString("en").length()>90)throw new IllegalArgumentException();}
                if(WidgetData.set(c,"resume",p.toString()))ResumeWidget.render(c);
            }else if("portion".equals(kind)){
                if(p.length()>0){int percent=p.getInt("percent");if(percent<0||percent>100||!WidgetData.validZone(p.getString("zone"))||percent<100&&!validDay(p.getString("due")))throw new IllegalArgumentException();}
                if(WidgetData.set(c,"portion",p.toString()))PortionWidget.render(c);
            }else throw new IllegalArgumentException();
            call.resolve();
        }catch(Exception e){call.reject("Could not update reading widget",e);}
    }
    @PluginMethod public void setLanguage(PluginCall call){
        Context c=getContext();boolean en="en".equals(call.getString("lang"));SharedPreferences p=WidgetData.prefs(c);
        try{
            WorshipReminders.language(c,en);
            if(!p.contains("en")||WidgetData.en(c)!=en){p.edit().putBoolean("en",en).apply();PrayerWidget.render(c);ResumeWidget.render(c);PortionWidget.render(c);}
            call.resolve();
        }catch(RuntimeException e){call.reject("Could not update widget language",e);}
    }
}
