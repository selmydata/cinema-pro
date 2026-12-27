.class Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$1;
.super Ljava/lang/Object;
.source "TouchAutoFocusView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->setLockFocusImage(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->removeChild()V

    return-void
.end method
