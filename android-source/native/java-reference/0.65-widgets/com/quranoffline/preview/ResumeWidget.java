package com.quranoffline.preview;

import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.Context;
import android.view.View;
import android.widget.RemoteViews;
import org.json.JSONObject;

public final class ResumeWidget extends AppWidgetProvider {
    @Override public void onUpdate(Context c,AppWidgetManager m,int[] ids){render(c);}
    static synchronized void render(Context c){
        int[] ids=WidgetData.ids(c,ResumeWidget.class);if(ids.length==0)return;
        JSONObject p=WidgetData.data(c,"resume");
        RemoteViews v=reading(c,WidgetR.layout.mushafi_resume,2,"continue");
        v.setTextViewText(WidgetR.id.rd_title,WidgetData.l(c,"تابع القراءة","Continue reading"));
        int verse=p.optInt("verse"),page=p.optInt("page");
        v.setViewVisibility(WidgetR.id.rd_detail,verse>0||page>0?View.VISIBLE:View.GONE);
        if(verse>0||page>0){
            String name=p.optString(WidgetData.en(c)?"en":"ar");
            v.setTextViewText(WidgetR.id.rd_head,name.isEmpty()?WidgetData.l(c,"المصحف","Quran"):name);
            String detail=verse>0?WidgetData.l(c,"الآية ","Verse ")+WidgetData.number(c,verse):WidgetData.l(c,"الصفحة ","Page ")+WidgetData.number(c,page);
            v.setTextViewText(WidgetR.id.rd_detail,detail);
        }else v.setTextViewText(WidgetR.id.rd_head,WidgetData.l(c,"ابدأ القراءة","Start reading"));
        AppWidgetManager.getInstance(c).updateAppWidget(ids,v);
    }
    static RemoteViews reading(Context c,int layout,int id,String key){
        RemoteViews v=new RemoteViews(c.getPackageName(),layout);
        v.setInt(WidgetR.id.widget_root,"setLayoutDirection",WidgetData.en(c)?View.LAYOUT_DIRECTION_LTR:View.LAYOUT_DIRECTION_RTL);
        v.setOnClickPendingIntent(WidgetR.id.widget_root,WidgetData.tap(c,id,key));return v;
    }
}
