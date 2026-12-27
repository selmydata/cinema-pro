.class public Lcom/sonymobile/cinemapro/view/toast/ToastView;
.super Landroid/widget/LinearLayout;
.source "ToastView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;
    }
.end annotation


# static fields
.field private static final CUSTOM_WB_RESULT_TOAST_HIDE_DURATION_MILLIS:I = 0xfa0


# instance fields
.field private final mHandler:Landroid/os/Handler;

.field private final mHideToastTask:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 78
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 58
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/toast/ToastView;->mHandler:Landroid/os/Handler;

    .line 60
    new-instance p1, Lcom/sonymobile/cinemapro/view/toast/ToastView$1;

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/view/toast/ToastView$1;-><init>(Lcom/sonymobile/cinemapro/view/toast/ToastView;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/toast/ToastView;->mHideToastTask:Ljava/lang/Runnable;

    return-void
.end method

.method public static inflate(Landroid/app/Activity;)Lcom/sonymobile/cinemapro/view/toast/ToastView;
    .locals 1

    const v0, 0x7f090233

    .line 71
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewStub;

    invoke-virtual {p0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/toast/ToastView;

    return-object p0
.end method

.method private setMessageType(Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V
    .locals 1

    const v0, 0x7f090234

    .line 104
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/toast/ToastView;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    .line 105
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->getTextId()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method


# virtual methods
.method public hide()V
    .locals 1

    const/16 v0, 0x8

    .line 99
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/toast/ToastView;->setVisibility(I)V

    .line 100
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/toast/ToastView;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/toast/ToastView;->mHideToastTask:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public show(Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V
    .locals 3

    .line 87
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/toast/ToastView;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/toast/ToastView;->mHideToastTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 88
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/toast/ToastView;->setMessageType(Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V

    .line 89
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->getIsTimeout()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 90
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/toast/ToastView;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/toast/ToastView;->mHideToastTask:Ljava/lang/Runnable;

    const-wide/16 v1, 0xfa0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    const/4 p1, 0x0

    .line 92
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/toast/ToastView;->setVisibility(I)V

    return-void
.end method
