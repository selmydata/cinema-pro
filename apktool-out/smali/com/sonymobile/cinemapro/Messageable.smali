.class public interface abstract Lcom/sonymobile/cinemapro/Messageable;
.super Ljava/lang/Object;
.source "Messageable.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;,
        Lcom/sonymobile/cinemapro/Messageable$ToastRequestListener;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008f\u0018\u00002\u00020\u0001:\u0002\u0011\u0012J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H&J\u0010\u0010\t\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H&J\u0010\u0010\n\u001a\u00020\u00032\u0006\u0010\u000b\u001a\u00020\u000cH&J\u0010\u0010\r\u001a\u00020\u00032\u0006\u0010\u000e\u001a\u00020\u000fH&J\u0010\u0010\u0010\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/Messageable;",
        "",
        "registerMessageDialogListener",
        "",
        "listener",
        "Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;",
        "requestDismissDialog",
        "dialogId",
        "Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;",
        "requestShowDialog",
        "requestShowToast",
        "type",
        "Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;",
        "setRequestToastListener",
        "requestListener",
        "Lcom/sonymobile/cinemapro/Messageable$ToastRequestListener;",
        "unregisterMessageDialogListener",
        "MessageDialogListener",
        "ToastRequestListener",
        "SomcCinemaPro_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# virtual methods
.method public abstract registerMessageDialogListener(Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;)V
.end method

.method public abstract requestDismissDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V
.end method

.method public abstract requestShowDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V
.end method

.method public abstract requestShowToast(Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V
.end method

.method public abstract setRequestToastListener(Lcom/sonymobile/cinemapro/Messageable$ToastRequestListener;)V
.end method

.method public abstract unregisterMessageDialogListener(Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;)V
.end method
