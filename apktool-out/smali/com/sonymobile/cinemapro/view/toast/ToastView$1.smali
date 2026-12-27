.class Lcom/sonymobile/cinemapro/view/toast/ToastView$1;
.super Ljava/lang/Object;
.source "ToastView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/toast/ToastView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/toast/ToastView;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/toast/ToastView;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/toast/ToastView$1;->this$0:Lcom/sonymobile/cinemapro/view/toast/ToastView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/toast/ToastView$1;->this$0:Lcom/sonymobile/cinemapro/view/toast/ToastView;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/toast/ToastView;->hide()V

    return-void
.end method
