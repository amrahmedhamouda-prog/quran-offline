package com.quranoffline.preview;

import android.content.Context;
import android.content.res.AssetFileDescriptor;
import android.media.MediaExtractor;
import android.media.MediaFormat;
import android.media.MediaPlayer;
import android.net.Uri;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.security.MessageDigest;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicBoolean;
import javax.net.ssl.HttpsURLConnection;

/** Optional licensed alarm media. Only fixed, audited HTTPS files may be imported. */
final class AdhanMedia {
 static final String DEFAULT_ASSET="adhan/aaqib-standard-original.mp3";
 static final class Source {final String id,file,url,sha,contentType;final long bytes;Source(String i,String f,String u,long b,String s,String c){id=i;file=f;url=u;bytes=b;sha=s;contentType=c;}}
 private static final Source ADAM=new Source(AdhanPlan.ADAM,"beautiful.ogg","https://upload.wikimedia.org/wikipedia/commons/b/b0/Beautiful_adhan.ogg",1229032,"35fe06b08fe80505c550c33fed8a783fa9901ddc81ac884958b4be048f5b2a79","application/ogg");
 private static final Source MALMO=new Source(AdhanPlan.MALMO,"malmo-240.webm","https://upload.wikimedia.org/wikipedia/commons/transcoded/b/b1/Eid_al-Fitr_Fajr_azan_at_Malm%C3%B6_Mosque_-_19_August_2012.webm/Eid_al-Fitr_Fajr_azan_at_Malm%C3%B6_Mosque_-_19_August_2012.webm.240p.vp9.webm",13039846,"87294962e21c3731931b71debd2e8b4f728e135ee7db5948b1de92d31d720c89","video/webm");
 static Source source(String id){if(AdhanPlan.ADAM.equals(id))return ADAM;if(AdhanPlan.MALMO.equals(id))return MALMO;AdhanUserVoices.Entry e=AdhanUserVoices.approved(id);return e==null?null:new Source(e.id,e.filename(),e.url,e.bytes,e.sha,"audio/mp4");}
 private static File dir(Context c){return new File(c.getFilesDir(),"mushafi-adhan-v1");}
 private static File file(Context c,Source s){return new File(dir(c),s.file);}
 static boolean ready(Context c,String id){if(AdhanPlan.RECORDING.equals(id))return true;Source s=source(id);if(s==null)return false;File f=file(c,s);return f.isFile()&&f.length()==s.bytes;}
 static String setDataSource(Context c,MediaPlayer p,String id)throws IOException{
  if(AdhanPlan.RECORDING.equals(id)){try(AssetFileDescriptor f=c.getAssets().openFd(DEFAULT_ASSET)){p.setDataSource(f.getFileDescriptor(),f.getStartOffset(),f.getLength());}return DEFAULT_ASSET;}
  Source s=source(id);if(s==null||!ready(c,id))throw new IOException("Recording not available");p.setDataSource(file(c,s).getAbsolutePath());return s.file;
 }
 static String listenUrl(Context c,String id)throws IOException{
  if(AdhanPlan.RECORDING.equals(id)){
   File f=new File(c.getCacheDir(),"mushafi-aaqib-preview-v1.mp3");
   if(f.length()!=1448294){File tmp=File.createTempFile("aaqib-",".tmp",c.getCacheDir());
    try{try(InputStream in=c.getAssets().open(DEFAULT_ASSET);FileOutputStream out=new FileOutputStream(tmp)){byte[] buf=new byte[32768];int n;long total=0;while((n=in.read(buf))!=-1){total+=n;if(total>1448294)throw new IOException("Recording size");out.write(buf,0,n);}if(total!=1448294)throw new IOException("Recording size");}if(!tmp.renameTo(f))throw new IOException("Could not prepare recording");}finally{tmp.delete();}
   }return Uri.fromFile(f).toString();
  }
  Source s=source(id);if(s==null||!ready(c,id))throw new IOException("Recording not available");return Uri.fromFile(file(c,s)).toString();
 }
 private static void checkCodec(File f)throws IOException{
  MediaExtractor m=new MediaExtractor();try{m.setDataSource(f.getAbsolutePath());for(int i=0;i<m.getTrackCount();i++){MediaFormat a=m.getTrackFormat(i);String mime=a.getString(MediaFormat.KEY_MIME);long us=a.containsKey(MediaFormat.KEY_DURATION)?a.getLong(MediaFormat.KEY_DURATION):0;if(mime!=null&&mime.startsWith("audio/")&&us>0&&us<=300_000_000L)return;}throw new IOException("Audio format not supported on this device");}finally{m.release();}
 }
 static void download(Context c,Source s,AtomicBoolean cancelled)throws Exception{
  if(ready(c,s.id))return;
  File folder=dir(c);if(!folder.isDirectory()&&!folder.mkdirs()&&!folder.isDirectory())throw new IOException("Could not open storage");File tmp=File.createTempFile("adhan-",".part",folder);
  HttpsURLConnection h=null;
  try{
   h=(HttpsURLConnection)new URL(s.url).openConnection();h.setInstanceFollowRedirects(false);h.setRequestProperty("User-Agent","Mushafi Android (optional adhan download)");h.setRequestProperty("Accept-Encoding","identity");h.setConnectTimeout(12000);h.setReadTimeout(15000);
   String contentType=h.getContentType();if(h.getResponseCode()!=200||contentType==null||!contentType.toLowerCase(Locale.ROOT).split(";")[0].equals(s.contentType))throw new IOException("Audio response not approved");
   long advertised=h.getContentLengthLong();if(advertised>=0&&advertised!=s.bytes)throw new IOException("Recording size changed");
   MessageDigest md=MessageDigest.getInstance("SHA-256");long received=0;byte[] buf=new byte[32768];long timeout=android.os.SystemClock.elapsedRealtime()+180000;
   try(InputStream in=h.getInputStream();FileOutputStream out=new FileOutputStream(tmp)){int n;while((n=in.read(buf))!=-1){if(cancelled.get()||android.os.SystemClock.elapsedRealtime()>timeout)throw new IOException("Download cancelled or timed out");received+=n;if(received>s.bytes)throw new IOException("Recording size changed");md.update(buf,0,n);out.write(buf,0,n);}out.getFD().sync();}
   StringBuilder result=new StringBuilder();for(byte x:md.digest())result.append(String.format(Locale.ROOT,"%02x",x&255));if(received!=s.bytes||!s.sha.contentEquals(result))throw new IOException("Recording integrity check failed");
   checkCodec(tmp);if(cancelled.get())throw new IOException("Download cancelled");if(!tmp.renameTo(file(c,s)))throw new IOException("Could not save recording");
  }finally{if(h!=null)h.disconnect();tmp.delete();}
 }
}
