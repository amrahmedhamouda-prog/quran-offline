package com.quranoffline.preview;

import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.Context;
import android.view.View;
import android.widget.RemoteViews;
import java.util.TimeZone;
import org.json.JSONObject;

public final class PortionWidget extends AppWidgetProvider {
    @Override public void onUpdate(Context c,AppWidgetManager m,int[] ids){render(c);}
    static synchronized void render(Context c){
        int[] ids=WidgetData.ids(c,PortionWidget.class);if(ids.length==0)return;
        JSONObject p=WidgetData.data(c,"portion");
        RemoteViews v=ResumeWidget.reading(c,WidgetR.layout.mushafi_portion,3,"portion");
        v.setTextViewText(WidgetR.id.rd_title,WidgetData.l(c,"ورد اليوم","Today’s portion"));
        int percent=p.optInt("percent",-1);
        String name;
        v.setViewVisibility(WidgetR.id.rd_detail,percent>=0?View.VISIBLE:View.GONE);v.setViewVisibility(WidgetR.id.rd_progress,percent>=0?View.VISIBLE:View.GONE);
        if(percent<0)name=WidgetData.l(c,"اضبط خطة الختمة","Set a reading plan");
        else{
            String zone=p.optString("zone"), due=p.optString("due");
            String today=WorshipTimes.day(System.currentTimeMillis(),TimeZone.getTimeZone(zone));
            int offset=due.compareTo(today);
            name=percent==100?WidgetData.l(c,"تمّت الختمة","Khatma complete"):offset<0?WidgetData.l(c,"الورد الفائت","Past-due portion"):offset>0?WidgetData.l(c,"الورد القادم","Next portion"):WidgetData.l(c,"تابع ورد اليوم","Continue today’s portion");
            v.setTextViewText(WidgetR.id.rd_detail,WidgetData.l(c,"تقدّم الختمة: ","Khatma progress: ")+WidgetData.number(c,percent)+WidgetData.l(c,"٪","%"));
            v.setProgressBar(WidgetR.id.rd_progress,100,percent,false);
        }
        v.setTextViewText(WidgetR.id.rd_head,name);AppWidgetManager.getInstance(c).updateAppWidget(ids,v);
    }
}
