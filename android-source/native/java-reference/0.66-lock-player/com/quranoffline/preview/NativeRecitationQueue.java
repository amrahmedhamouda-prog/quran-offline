package com.quranoffline.preview;

import android.content.Context;
import android.content.Intent;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.os.Handler;
import android.media.MediaPlayer;
import java.io.FileInputStream;
import com.getcapacitor.JSObject;
import com.getcapacitor.PluginCall;
import java.util.HashMap;
import java.io.File;
import java.io.IOException;
import java.util.Locale;
import org.json.JSONArray;

/** Single native playback session, owned by its initial WebView token. Main thread only. */
final class NativeRecitationQueue {
    static final String PLAN = "mushafi.continuity.plan";
    static final String PREVIOUS_PLAN = "mushafi.continuity.before";
    static final String CHILD = "mushafi.continuity.child";
    private static boolean swept;
    final String token, owner, rid, artist, prefix;
    final String[] titles = new String[115];
    int chapter, epoch;
    boolean automatic;
    String stop = "";
    final HashMap<Integer, File> local = new HashMap<>();

    private NativeRecitationQueue(Intent i, String prefix, int chapter) {
        this.token=i.getStringExtra("token"); this.owner=i.getStringExtra("owner");
        this.rid=i.getStringExtra("rid"); this.artist=i.getStringExtra("artist");
        this.prefix=prefix; this.chapter=chapter;
    }

    static void putPlan(PluginCall call, Intent i) {
        String raw=call.getString("queue", "");
        if (raw!=null && !raw.isEmpty() && raw.length()<=16384) i.putExtra(PLAN,raw);
        String prev=call.getString("queueBefore", "");
        if (prev!=null && !prev.isEmpty() && prev.length()<=16384) i.putExtra(PREVIOUS_PLAN,prev);
    }

    static NativeRecitationQueue parse(Intent i) {
        String raw=i.getStringExtra(PLAN), rid=i.getStringExtra("rid"), source=i.getStringExtra("source");
        int s=i.getIntExtra("chapter",0);
        if (raw==null || raw.length()>16384 || s<1 || s>114 || rid==null || rid.startsWith("ram_") || source==null || !RecitationPlugin.allowedSource(source)) return null;
        String tail=fileName(s);
        if (!source.endsWith(tail)) return null;
        String prefix=source.substring(0,source.length()-tail.length());
        if (!prefix.endsWith("/") || prefix.indexOf('?')>=0 || prefix.indexOf('#')>=0) return null;
        try {
            JSONArray arr=new JSONArray(raw);
            if (arr.length()>114-s) return null;
            NativeRecitationQueue p=new NativeRecitationQueue(i,prefix,s);
            if (p.token==null || p.owner==null || p.artist==null || p.token.isEmpty() || p.owner.isEmpty()) return null;
            String current=i.getStringExtra("title");
            if(current==null||current.trim().isEmpty()||current.length()>160)return null;
            p.titles[s]=current;
            String before=i.getStringExtra(PREVIOUS_PLAN);
            if(before!=null){
                if(before.length()>16384)return null;
                JSONArray earlier=new JSONArray(before);
                if(earlier.length()>s-1)return null;
                for(int n=0;n<earlier.length();n++){
                    String value=earlier.getString(n).trim();
                    if(value.isEmpty()||value.length()>160)return null;
                    p.titles[s-(n+1)]=value;
                }
            }
            for(int n=0;n<arr.length();n++) {
                String value=arr.getString(n).trim();
                if (value.isEmpty() || value.length()>160) return null;
                p.titles[s+n+1]=value;
            }
            return p;
        } catch (Exception bad) { return null; }
    }

    static String fileName(int s){return String.format(Locale.ROOT,"%03d.mp3",s);}
    boolean has(int s){return s>=1 && s<=114 && titles[s]!=null;}

    void enqueue(Context device, PluginCall call, String activeRange) {
        String t=call.getString("token",""), o=call.getString("owner","");
        String r=call.getString("rid",""), id=call.getString("localId","");
        Integer n=call.getInt("s");
        if (!token.equals(t) || !owner.equals(o) || !rid.equals(r) || n==null || n<chapter-1 || n==chapter || n>114 || !has(n) || id.isEmpty() || id.equals(activeRange) || local.containsKey(n)) {
            call.reject("Stale or invalid next recitation"); return;
        }
        RecitationRangeFile f=RecitationPlugin.ranges.get(id);
        if (f==null || !f.readyForPlayback()) { call.reject("Incomplete next recitation"); return; }
        cleanOnce(device);
        File output=null;
        try {
            output=File.createTempFile("mushafi-recitation-",".bin",device.getCacheDir());
            if (!f.stagingPath().renameTo(output) || output.length()!=f.length) throw new IOException("Next offline copy could not be committed");
            f.close(); // original path is gone; this also releases its short-lived bridge slot
            local.put(n,output);
            call.resolve();
        } catch (IOException | SecurityException e) {
            if (output!=null) output.delete();
            call.reject("Next offline copy could not be committed");
        }
    }

    Intent next(Context device, boolean canAdvance, boolean sleepDue) {return transition(device,1,canAdvance,sleepDue,true);}
    Intent skip(Context device,int direction) {String old=stop;Intent result=transition(device,direction,true,false,false);if(result==null)stop=old;return result;}
    private Intent transition(Context device,int direction,boolean canAdvance,boolean sleepDue,boolean auto) {
        stop="";
        if (sleepDue) { stop="sleep"; return null; }
        if (!canAdvance) { stop="interrupted"; return null; }
        if(direction!=-1&&direction!=1)return null;
        if (chapter>=114&&direction==1) { stop="final"; return null; }
        final int next=chapter+direction;
        if (!has(next)) { stop="coverage"; return null; }
        File f=local.get(next);
        if (f!=null && !f.isFile()) { local.remove(next); f.delete(); f=null; }
        if (f==null && !online(device)) { stop="offline"; return null; }
        String url=prefix+fileName(next);
        if (!RecitationPlugin.allowedSource(url)) { stop="coverage"; return null; }
        Intent i=new Intent().putExtra(CHILD,true).putExtra("token",token).putExtra("owner",owner)
                .putExtra("rid",rid).putExtra("artist",artist).putExtra("title",titles[next])
                .putExtra("chapter",next).putExtra("source",url).putExtra("local",f!=null).putExtra("position",0L);
        if (f!=null) { i.putExtra("mushafi.continuity.file",f.getAbsolutePath()); local.remove(next); }
        chapter=next;
        automatic=auto;
        epoch++;
        for(java.util.Iterator<java.util.Map.Entry<Integer,File>> it=local.entrySet().iterator();it.hasNext();){
            java.util.Map.Entry<Integer,File> e=it.next();
            if(e.getKey()<chapter-1){e.getValue().delete();it.remove();}
        }
        return i;
    }

    int mask(Context device){boolean connected=online(device);return (available(chapter-1,connected)?16:0)|(available(chapter+1,connected)?32:0);}
    private boolean available(int n,boolean net){File f=local.get(n);return has(n)&&(net||(f!=null&&f.isFile()));}
    boolean preserve(int before,String path){
        if(path==null||Math.abs(chapter-before)!=1)return false;
        File f=new File(path);
        if(!f.isFile()||local.containsKey(before))return false;
        local.put(before,f);
        return true;
    }
    boolean preserveSelected(Context device,int before,RecitationRangeFile active){
        if(active==null||Math.abs(chapter-before)!=1||local.containsKey(before))return false;
        File file=active.stagingPath(),out=null;
        try {
            if(!file.isFile()||file.length()!=active.length)return false;
            out=File.createTempFile("mushafi-recitation-",".bin",device.getCacheDir());
            if(!file.renameTo(out)){out.delete();return false;}
            active.close();
            local.put(before,out);
            return true;
        } catch (IOException | SecurityException e) {if(out!=null)out.delete();return false;}
    }
    void writeState(JSObject data){data.put("nativeQueue",true); data.put("queueStop",stop);data.put("queueEpoch",epoch);data.put("queueAutomatic",automatic);}
    void close(){for(File f:local.values()) f.delete(); local.clear();}
    static boolean online(Context device){
       try {
           ConnectivityManager cm=device.getSystemService(ConnectivityManager.class);
           Network network=cm==null?null:cm.getActiveNetwork();
           NetworkCapabilities caps=network==null?null:cm.getNetworkCapabilities(network);
           return caps!=null && caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET) && caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_VALIDATED);
       } catch (SecurityException e) { return false; }
    }
    static synchronized void cleanOnce(Context device){
        if (swept) return;
        swept=true;
        File[] files=device.getCacheDir().listFiles();
        if (files==null) return;
        for(File f:files) if(f.isFile()&&f.getName().matches("mushafi-recitation-[0-9]+\\.bin")) f.delete();
    }
    static void openSource(MediaPlayer player, String input) throws IOException {
        if (input!=null && input.startsWith("/")) {
            try(FileInputStream in=new FileInputStream(input)){player.setDataSource(in.getFD());}
        } else player.setDataSource(input);
    }
    static void deleteCurrent(String path){if(path!=null) new File(path).delete();}
    static boolean allowRange(Context device, PluginCall call){
        if (!Boolean.TRUE.equals(call.getBoolean("lookahead",Boolean.FALSE))) return true;
        Integer length=call.getInt("length");
        if (length==null || length<=0) return false;
        File cache=device.getCacheDir();
        long remaining=cache.getUsableSpace()-length;
        long reserve=Math.max(64L<<20,Math.min(256L<<20,cache.getTotalSpace()/100));
        return remaining>=reserve;
    }
    static void postEnqueue(Handler handler, RecitationPlaybackService service, PluginCall call){
        if (!handler.post(() -> service.queueLocal(call))) call.reject("No active recitation");
    }
    static void enqueueFromBridge(PluginCall call){
        RecitationPlaybackService.queueFromBridge(call);
    }
}
