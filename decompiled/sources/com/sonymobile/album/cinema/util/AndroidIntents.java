package com.sonymobile.album.cinema.util;

import android.app.PendingIntent;
import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentSender;
import android.net.Uri;
import com.sonymobile.album.cinema.idd.event.IddSendActionEvent;
import com.sonymobile.album.cinema.receiver.ChosenComponentReceiver;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.idd.value.IddContentType;
import com.sonymobile.cinemapro.common.util.idd.value.IddScreenName;
import java.util.ArrayList;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public class AndroidIntents {
    public static void startAppSettingsActivity(Context context, String str) {
        startActivity(context, new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", Uri.parse("package:" + str)));
    }

    public static void startSendChooserActivity(Context context, Uri uri, String str, IddScreenName iddScreenName, IddContentType iddContentType) {
        startSendChooserActivity(context, new Uri[]{uri}, str, iddScreenName, iddContentType);
    }

    public static void startSendChooserActivity(Context context, Uri[] uriArr, String str, IddScreenName iddScreenName, IddContentType iddContentType) {
        IntentSender intentSenderCreateChosenComponentIntentSender = createChosenComponentIntentSender(context, ChosenComponentReceiver.ACTION_SEND_COMPONENT_CHOSE, iddScreenName, iddContentType, uriArr.length);
        if (uriArr.length == 1) {
            startActivity(context, Intent.createChooser(createSendActionIntent(uriArr[0], str), null, intentSenderCreateChosenComponentIntentSender));
            return;
        }
        ArrayList arrayList = new ArrayList();
        Collections.addAll(arrayList, uriArr);
        startActivity(context, Intent.createChooser(createSendMultipleActionIntent(arrayList, str), null, intentSenderCreateChosenComponentIntentSender));
    }

    public static void startSendActivity(Context context, ComponentName componentName, Uri uri, String str, IddScreenName iddScreenName, IddContentType iddContentType) {
        startSendActivity(context, componentName, new Uri[]{uri}, str, iddScreenName, iddContentType);
    }

    private static void startSendActivity(Context context, ComponentName componentName, Uri[] uriArr, String str, IddScreenName iddScreenName, IddContentType iddContentType) {
        Intent intentCreateSendMultipleActionIntent;
        if (uriArr.length == 1) {
            intentCreateSendMultipleActionIntent = createSendActionIntent(uriArr[0], str);
        } else {
            ArrayList arrayList = new ArrayList();
            Collections.addAll(arrayList, uriArr);
            intentCreateSendMultipleActionIntent = createSendMultipleActionIntent(arrayList, str);
        }
        intentCreateSendMultipleActionIntent.setComponent(componentName);
        if (startActivity(context, intentCreateSendMultipleActionIntent)) {
            IddSendActionEvent.create().from(iddScreenName).m75to(componentName).contents(iddContentType, uriArr.length).send();
        }
    }

    private static boolean startActivity(Context context, Intent intent) {
        try {
            context.startActivity(intent);
            return true;
        } catch (ActivityNotFoundException unused) {
            return false;
        }
    }

    public static void startAttachDataChooserActivity(Context context, CharSequence charSequence, Uri uri, String str, IddScreenName iddScreenName, IddContentType iddContentType) {
        startActivity(context, Intent.createChooser(createAttachDataIntent(uri, str), charSequence, createChosenComponentIntentSender(context, ChosenComponentReceiver.ACTION_ATTACH_DATA_COMPONENT_CHOSE, iddScreenName, iddContentType, 1)));
    }

    public static Intent createSendActionIntent(Uri uri, String str) {
        Intent intent = new Intent("android.intent.action.SEND");
        intent.setType(str);
        intent.putExtra("android.intent.extra.STREAM", uri);
        intent.setFlags(1);
        return intent;
    }

    private static Intent createSendMultipleActionIntent(ArrayList<Uri> arrayList, String str) {
        Intent intent = new Intent();
        intent.setType(str);
        intent.setAction("android.intent.action.SEND_MULTIPLE");
        intent.putParcelableArrayListExtra("android.intent.extra.STREAM", arrayList);
        intent.addFlags(1);
        return intent;
    }

    private static Intent createAttachDataIntent(Uri uri, String str) {
        Intent intent = new Intent("android.intent.action.ATTACH_DATA");
        intent.setDataAndType(uri, str);
        intent.setFlags(1);
        return intent;
    }

    private static IntentSender createChosenComponentIntentSender(Context context, String str, IddScreenName iddScreenName, IddContentType iddContentType, int i) {
        Intent intent = new Intent(context, (Class<?>) ChosenComponentReceiver.class);
        intent.setAction(str);
        if (iddScreenName != null) {
            intent.putExtra(IddScreenName.EXTRA_SCREEN_NAME, iddScreenName.name());
        }
        if (iddContentType != null) {
            intent.putExtra(IddContentType.EXTRA_CONTENT_TYPE, iddContentType.name());
        }
        intent.putExtra(ChosenComponentReceiver.EXTRA_NUMBER_OF_CONTENTS, i);
        PendingIntent broadcast = PendingIntent.getBroadcast(context, Constants.PENDING_REQUEST_COMPONENT_CHOSE, intent, 201326592);
        if (broadcast != null) {
            return broadcast.getIntentSender();
        }
        return null;
    }
}
