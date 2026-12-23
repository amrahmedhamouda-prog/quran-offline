package com.quranoffline.preview;

import android.app.Activity;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.view.View;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;

/** Paint the native system-bar area after the local reader has painted. Never changes bar visibility or insets. */
@CapacitorPlugin(name="MushafiReaderChrome",permissions={})
public final class MushafiReaderChrome extends Plugin {
    private BarBackdrop backdrop;
    private int top,bottom;
    private boolean ready;

    @PluginMethod public void apply(PluginCall call){
        try{
            int status=color(call.getString("top")), nav=color(call.getString("bottom"));
            Activity a=getActivity();a.runOnUiThread(()->{
                try{if(!a.isDestroyed()&&!a.isFinishing()){
                    top=status;bottom=nav;ready=true;apply(a.getWindow());
                }call.resolve();}catch(RuntimeException e){call.reject("Could not update system bars",e);}
            });
        }catch(RuntimeException e){call.reject("Invalid system bar colors",e);}
    }
    @Override protected void handleOnResume(){
        if(ready){Window window=getActivity().getWindow();window.getDecorView().post(()->{if(ready&&!getActivity().isDestroyed())apply(window);});}
    }
    static int color(String value){if(value==null||!value.matches("#[0-9a-fA-F]{6}"))throw new IllegalArgumentException();return 0xff000000|Integer.parseInt(value.substring(1),16);}
    static boolean darkIcons(int color){
        double r=channel((color>>16)&255),g=channel((color>>8)&255),b=channel(color&255);
        return 0.2126*r+0.7152*g+0.0722*b>0.179;
    }
    private static double channel(int x){double a=x/255.0;return a<=0.04045?a/12.92:Math.pow((a+0.055)/1.055,2.4);}
    private void apply(Window w){
        final View decor=w.getDecorView();
        boolean lightStatus=darkIcons(top),lightNav=darkIcons(bottom);
        final int navColor=Build.VERSION.SDK_INT<26&&lightNav?0xff26322e:bottom;
        if(backdrop==null){
            backdrop=new BarBackdrop(decor);
            int l=decor.getPaddingLeft(),t=decor.getPaddingTop(),r=decor.getPaddingRight(),b=decor.getPaddingBottom();
            w.setBackgroundDrawable(backdrop);
            if(l!=decor.getPaddingLeft()||t!=decor.getPaddingTop()||r!=decor.getPaddingRight()||b!=decor.getPaddingBottom())decor.setPadding(l,t,r,b);
        }
        backdrop.update(top,navColor);
        if(Build.VERSION.SDK_INT<35){
            w.addFlags(WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS);
            w.setStatusBarColor(top);w.setNavigationBarColor(navColor);
            if(Build.VERSION.SDK_INT>=28)w.setNavigationBarDividerColor(navColor);
        }
        if(Build.VERSION.SDK_INT>=29){w.setStatusBarContrastEnforced(false);w.setNavigationBarContrastEnforced(false);}
        if(Build.VERSION.SDK_INT>=30){
            WindowInsetsController ctl=w.getInsetsController();
            if(ctl!=null){
                final int S=WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS,N=WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS;
                ctl.setSystemBarsAppearance((lightStatus?S:0)|(lightNav?N:0),S|N);
            }
        }else{
            int flags=decor.getSystemUiVisibility(), s=View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR,n=View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR;
            flags=(flags&~s)|(lightStatus?s:0);
            if(Build.VERSION.SDK_INT>=26)flags=(flags&~n)|(lightNav?n:0);
            decor.setSystemUiVisibility(flags);
        }
    }
    /** Android 15+ draws transparent system bars; paint the reserved insets behind the existing native padding. */
    private static final class BarBackdrop extends Drawable {
        final View view;final Paint brush=new Paint();int top,bottom;
        BarBackdrop(View view){this.view=view;}
        void update(int t,int b){top=t;bottom=b;invalidateSelf();}
        @Override public void draw(Canvas c){
            Rect r=getBounds();
            brush.setColor(top);c.drawRect(r,brush);
            int b=view.getPaddingBottom(),l=0,right=0;
            WindowInsets i=view.getRootWindowInsets();
            if(i!=null&&Build.VERSION.SDK_INT>=30){
                android.graphics.Insets nav=i.getInsets(WindowInsets.Type.navigationBars());
                b=nav.bottom;l=nav.left;right=nav.right;
            }
            brush.setColor(bottom);
            if(b>0)c.drawRect(r.left,Math.max(r.top,r.bottom-b),r.right,r.bottom,brush);
            if(l>0)c.drawRect(r.left,r.top,Math.min(r.right,r.left+l),r.bottom,brush);
            if(right>0)c.drawRect(Math.max(r.left,r.right-right),r.top,r.right,r.bottom,brush);
        }
        @Override public void setAlpha(int a){}
        @Override public void setColorFilter(ColorFilter f){}
        @Override public int getOpacity(){return PixelFormat.OPAQUE;}
    }
}
