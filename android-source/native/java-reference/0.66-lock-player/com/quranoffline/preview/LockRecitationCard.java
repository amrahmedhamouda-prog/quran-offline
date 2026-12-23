package com.quranoffline.preview;

import android.app.Notification;
import android.app.PendingIntent;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.media.MediaMetadata;
import android.media.session.PlaybackState;
import java.io.InputStream;

final class LockRecitationCard {
    static final String PREVIOUS="mushafi.PREVIOUS_SURAH", NEXT="mushafi.NEXT_SURAH", STOP="mushafi.STOP";
    private static Bitmap artwork;
    private static boolean attempted;
    private static synchronized Bitmap art(Context context) {
        if(!attempted){
            attempted=true;
            try(InputStream f=context.getAssets().open("public/mushafi-icon-512.png")) { artwork=BitmapFactory.decodeStream(f); }
            catch(Exception missing) { artwork=null; }
        }
        return artwork;
    }
    static void metadata(MediaMetadata.Builder b,Context c){
        Bitmap image=art(c);
        if(image!=null){b.putBitmap(MediaMetadata.METADATA_KEY_DISPLAY_ICON,image);b.putBitmap(MediaMetadata.METADATA_KEY_ART,image);b.putBitmap(MediaMetadata.METADATA_KEY_ALBUM_ART,image);}
    }
    static void notificationArt(Notification.Builder b,Context c){Bitmap image=art(c);if(image!=null)b.setLargeIcon(image);}
    static void expandedStop(PlaybackState.Builder b){b.addCustomAction(STOP,"إغلاق",android.R.drawable.ic_menu_close_clear_cancel);}
    static int compactActions(Notification.Builder b,PendingIntent previous,PendingIntent next){
        if(previous!=null)b.addAction(new Notification.Action.Builder(android.R.drawable.ic_media_previous,"السورة السابقة",previous).build());
        if(next!=null)b.addAction(new Notification.Action.Builder(android.R.drawable.ic_media_next,"السورة التالية",next).build());
        return (previous!=null?1:0)|(next!=null?2:0);
    }
    static int[] slots(int mask){
        switch(mask){case 3:return new int[]{2,0,3}; case 1:return new int[]{2,0,1}; case 2:return new int[]{0,2,1};default:return new int[]{0,1};}
    }
    static int direction(String action){return PREVIOUS.equals(action)?-1:NEXT.equals(action)?1:0;}
}
