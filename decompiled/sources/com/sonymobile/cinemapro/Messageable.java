package com.sonymobile.cinemapro;

import com.sonymobile.cinemapro.view.messagedialog.DialogId;
import com.sonymobile.cinemapro.view.messagedialog.MessageDialogRequest;
import com.sonymobile.cinemapro.view.toast.ToastView;
import kotlin.Metadata;

/* JADX INFO: compiled from: Messageable.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\bf\u0018\u00002\u00020\u0001:\u0002\u0011\u0012J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\bH&J\u0010\u0010\t\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\bH&J\u0010\u0010\n\u001a\u00020\u00032\u0006\u0010\u000b\u001a\u00020\fH&J\u0010\u0010\r\u001a\u00020\u00032\u0006\u0010\u000e\u001a\u00020\u000fH&J\u0010\u0010\u0010\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&¨\u0006\u0013"}, m89d2 = {"Lcom/sonymobile/cinemapro/Messageable;", "", "registerMessageDialogListener", "", "listener", "Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;", "requestDismissDialog", "dialogId", "Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;", "requestShowDialog", "requestShowToast", "type", "Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;", "setRequestToastListener", "requestListener", "Lcom/sonymobile/cinemapro/Messageable$ToastRequestListener;", "unregisterMessageDialogListener", "MessageDialogListener", "ToastRequestListener", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public interface Messageable {

    /* JADX INFO: compiled from: Messageable.kt */
    @Metadata(m88d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\bf\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H&J\u0010\u0010\b\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&J\u0010\u0010\t\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&¨\u0006\n"}, m89d2 = {"Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;", "", "onClick", "", "request", "Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;", "what", "", "onDismiss", "onOpened", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public interface MessageDialogListener {
        void onClick(MessageDialogRequest request, int what);

        void onDismiss(MessageDialogRequest request);

        void onOpened(MessageDialogRequest request);
    }

    /* JADX INFO: compiled from: Messageable.kt */
    @Metadata(m88d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\bf\u0018\u00002\u00020\u0001J\b\u0010\u0002\u001a\u00020\u0003H&J\u0010\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0006H&¨\u0006\u0007"}, m89d2 = {"Lcom/sonymobile/cinemapro/Messageable$ToastRequestListener;", "", "onHideToastRequested", "", "onShowToastRequested", "type", "Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public interface ToastRequestListener {
        void onHideToastRequested();

        void onShowToastRequested(ToastView.MessageType type);
    }

    void registerMessageDialogListener(MessageDialogListener listener);

    void requestDismissDialog(DialogId dialogId);

    void requestShowDialog(DialogId dialogId);

    void requestShowToast(ToastView.MessageType type);

    void setRequestToastListener(ToastRequestListener requestListener);

    void unregisterMessageDialogListener(MessageDialogListener listener);
}
