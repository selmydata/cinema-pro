package com.sonymobile.cinemapro;

import android.view.KeyEvent;
import androidx.core.app.NotificationCompat;
import com.sonymobile.cinemapro.keytranslator.KeyEventTranslator;
import kotlin.Metadata;

/* JADX INFO: compiled from: KeyEventNotifier.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\bf\u0018\u00002\u00020\u0001:\u0001\u0007J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&¨\u0006\b"}, m89d2 = {"Lcom/sonymobile/cinemapro/KeyEventNotifier;", "", "registerKeyEventListener", "", "listener", "Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;", "unregisterKeyEventListener", "KeyEventListener", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public interface KeyEventNotifier {

    /* JADX INFO: compiled from: KeyEventNotifier.kt */
    @Metadata(m88d1 = {"\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\bf\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H&¨\u0006\b"}, m89d2 = {"Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;", "", "onKeyEvent", "", "translatedKeyCode", "Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;", NotificationCompat.CATEGORY_EVENT, "Landroid/view/KeyEvent;", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public interface KeyEventListener {
        boolean onKeyEvent(KeyEventTranslator.TranslatedKeyCode translatedKeyCode, KeyEvent event);
    }

    void registerKeyEventListener(KeyEventListener listener);

    void unregisterKeyEventListener(KeyEventListener listener);
}
