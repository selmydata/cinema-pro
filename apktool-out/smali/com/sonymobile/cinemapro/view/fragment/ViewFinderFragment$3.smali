.class Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$3;
.super Ljava/lang/Object;
.source "ViewFinderFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->onScaleDownAnimationRequested()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V
    .locals 0

    .line 428
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$3;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 431
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$3;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$mtransitionFrame(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Z)V

    return-void
.end method
