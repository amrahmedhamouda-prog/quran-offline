package com.quranoffline.preview;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.pdf.PdfRenderer;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import android.os.SystemClock;
import com.getcapacitor.JSObject;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicReference;
import javax.net.ssl.HttpsURLConnection;

/** Exact second-edition Shamrli PDF. Only the release gate can enable public availability. */
@CapacitorPlugin(name="MushafiEditions")
public final class MushafiEditions extends Plugin {
 private static final int PAGES=522;
 private static final long SIZE=128684026L;
 private static final String SHA="31a1dc0d0bc1019dfc0f488f9a48c585d0754dbf6fb735d6ac91807819d26aad";
 private static final String PATH="/4/items/mushaf-shamrley/%D9%85%D8%B5%D8%AD%D9%81%20%D8%A7%D9%84%D8%B4%D9%85%D8%B1%D9%84%D9%8A%20%D8%A7%D9%84%D8%A7%D8%B5%D8%AF%D8%A7%D8%B1%20%D8%A7%D9%84%D8%AB%D8%A7%D9%86%D9%8A.pdf";
 private static final String[] ORIGINS={"https://ia600500.us.archive.org","https://ia800500.us.archive.org"};
 private final ExecutorService work=Executors.newSingleThreadExecutor();
 private final AtomicReference<AtomicBoolean> active=new AtomicReference<>();
 private boolean approved(){
  // Enable only for the confirmed free, ad-free, noncommercial Mushafi and the exact unchanged PDF.
  // The WebView cannot grant or override the native distribution gate.
  try(InputStream in=getContext().getAssets().open("distribution/shamrli-second-noncommercial-v1.allow")){
   byte[] b=new byte[65];int pos=0,n;while(pos<b.length&&(n=in.read(b,pos,b.length-pos))>0)pos+=n;
   return pos==64&&in.read()==-1&&SHA.equals(new String(b,0,pos,java.nio.charset.StandardCharsets.US_ASCII));
  }catch(IOException e){return false;}
 }
 private File destination(){return new File(getContext().getFilesDir(),"mushafi-shamrli-1431-v1.pdf");}
 private boolean ready(){File f=destination();return f.isFile()&&f.length()==SIZE;}
 private static String hex(byte[] bits){StringBuilder out=new StringBuilder();for(byte b:bits)out.append(String.format(Locale.ROOT,"%02x",b&255));return out.toString();}
 @PluginMethod public void status(PluginCall c){boolean allowed=approved();c.resolve(new JSObject().put("allowed",allowed).put("saved",allowed&&ready()).put("bytes",SIZE).put("pages",PAGES));}
 @PluginMethod public void cancelPdf(PluginCall c){AtomicBoolean a=active.get();if(a!=null)a.set(true);status(c);}
 @PluginMethod public void downloadPdf(PluginCall c){
  if(!approved()){c.reject("Distribution not enabled");return;}if(ready()){status(c);return;}
  AtomicBoolean cancel=new AtomicBoolean();if(!active.compareAndSet(null,cancel)){c.reject("A download is already in progress");return;}
  work.execute(()->{try{
   Exception error=null;File dir=getContext().getFilesDir(),partial=new File(dir,"mushafi-shamrli-1431-v1.part");
   if(partial.length()>SIZE)partial.delete();
   if(dir.getUsableSpace()<Math.max(0,SIZE-partial.length())+12_000_000L)throw new IOException("Insufficient space");
   for(String origin:ORIGINS){try{if(cancel.get())throw new IOException("Cancelled");save(origin+PATH,partial,cancel);error=null;break;}catch(IOException e){error=e;}}
   if(error!=null)throw error;
  }catch(Exception e){if(cancel.get())new File(getContext().getFilesDir(),"mushafi-shamrli-1431-v1.part").delete();active.compareAndSet(cancel,null);c.reject(cancel.get()?"Cancelled":"Could not save this exact edition");return;}
  active.compareAndSet(cancel,null);status(c);});
 }
 private void save(String source,File partial,AtomicBoolean cancel)throws Exception{
  long offset=partial.length();if(offset<0||offset>SIZE){partial.delete();throw new IOException("Invalid partial file");}
  if(offset<SIZE)receive(source,partial,offset,cancel);
  MessageDigest digest=MessageDigest.getInstance("SHA-256");byte[] bytes=new byte[65536];
  try(InputStream in=new java.io.FileInputStream(partial)){int n;while((n=in.read(bytes))!=-1){if(cancel.get())throw new IOException("Cancelled");digest.update(bytes,0,n);}}
  if(partial.length()!=SIZE||!SHA.equals(hex(digest.digest()))){partial.delete();throw new IOException("Unexpected PDF edition");}
  try(PdfRenderer r=openPdf(partial)){if(r.getPageCount()!=PAGES){partial.delete();throw new IOException("Invalid page count");}}
  if(cancel.get()||!partial.renameTo(destination()))throw new IOException("Could not save");
 }
 private static void receive(String source,File partial,long offset,AtomicBoolean cancel)throws IOException{
  HttpsURLConnection connection=null;
  try{
   connection=(HttpsURLConnection)new URL(source).openConnection();connection.setInstanceFollowRedirects(false);connection.setConnectTimeout(12000);connection.setReadTimeout(25000);
   connection.setRequestProperty("User-Agent","Mushafi Android (optional Internet Archive PDF download)");connection.setRequestProperty("Accept-Encoding","identity");
   if(offset>0)connection.setRequestProperty("Range","bytes="+offset+"-");
   int code=connection.getResponseCode();
   if(code==200){offset=0;}
   else if(code!=206||offset==0||!("bytes "+offset+"-"+(SIZE-1)+"/"+SIZE).equals(connection.getHeaderField("Content-Range")))throw new IOException("PDF response range changed");
   String type=connection.getContentType(),size=connection.getHeaderField("Content-Length");
   if(type==null||!type.split(";")[0].equalsIgnoreCase("application/pdf")||size!=null&&!String.valueOf(SIZE-offset).equals(size))throw new IOException("Unexpected PDF source");
   long got=offset,deadline=SystemClock.elapsedRealtime()+900000;byte[] bytes=new byte[65536];
   try(InputStream in=connection.getInputStream();FileOutputStream out=new FileOutputStream(partial,offset>0)){
    int n;while((n=in.read(bytes))!=-1){if(cancel.get()||SystemClock.elapsedRealtime()>deadline)throw new IOException("Interrupted");got+=n;if(got>SIZE)throw new IOException("Unexpected size");out.write(bytes,0,n);}out.getFD().sync();
   }
   if(got!=SIZE)throw new IOException("PDF download incomplete");
  }finally{if(connection!=null)connection.disconnect();}
 }

 @PluginMethod public void renderPdfPage(PluginCall c){
  if(!approved()||!ready()){c.reject("PDF not saved");return;}
  Integer n=c.getInt("page");boolean detail=Boolean.TRUE.equals(c.getBoolean("detail"));if(n==null||n<1||n>PAGES){c.reject("Invalid PDF page");return;}
  work.execute(()->{try{
   File cache=new File(getContext().getCacheDir(),"mushafi-shamrli-pdf-v1");if(!cache.isDirectory()&&!cache.mkdirs()&&!cache.isDirectory())throw new IOException("No cache");
   File out=new File(cache,"page-"+n+"-"+(detail?"detail":"fit")+".png");if(!out.isFile())renderPage(n,detail,out);out.setLastModified(System.currentTimeMillis());
   File[] old=cache.listFiles((d,name)->name.matches("page-[0-9]+-(fit|detail)\\.png"));if(old!=null&&old.length>6){Arrays.sort(old,Comparator.comparingLong(File::lastModified));int keep=old.length-6;for(File f:old)if(keep>0&&!f.equals(out)&&f.delete())keep--;}
   c.resolve(new JSObject().put("file",Uri.fromFile(out).toString()).put("page",n));
  }catch(Exception|OutOfMemoryError e){c.reject("Could not render this page");}});
 }
 private static PdfRenderer openPdf(File source)throws IOException{
  ParcelFileDescriptor descriptor=ParcelFileDescriptor.open(source,ParcelFileDescriptor.MODE_READ_ONLY);
  try{return new PdfRenderer(descriptor);}catch(IOException|RuntimeException e){try{descriptor.close();}catch(IOException ignored){}throw e;}
 }
 private void renderPage(int number,boolean detail,File out)throws IOException{
  File temp=File.createTempFile("page-",".tmp",out.getParentFile());
  try(PdfRenderer r=openPdf(destination());PdfRenderer.Page page=r.openPage(number-1)){
   float scale=(detail?2000f:1200f)/Math.max(page.getWidth(),page.getHeight());int w=Math.max(1,Math.round(page.getWidth()*scale)),h=Math.max(1,Math.round(page.getHeight()*scale));
   Bitmap bmp=Bitmap.createBitmap(w,h,Bitmap.Config.ARGB_8888);
   try{new Canvas(bmp).drawColor(Color.WHITE);Matrix scaleToFit=new Matrix();scaleToFit.setScale(scale,scale);page.render(bmp,null,scaleToFit,PdfRenderer.Page.RENDER_MODE_FOR_DISPLAY);
    try(FileOutputStream outStream=new FileOutputStream(temp)){if(!bmp.compress(Bitmap.CompressFormat.PNG,100,outStream))throw new IOException("Could not render page");}
    if(!temp.renameTo(out))throw new IOException("Could not cache page");
   }finally{bmp.recycle();}
  }finally{temp.delete();}
 }
}
