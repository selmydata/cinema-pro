.class Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$6;
.super Ljava/lang/Object;
.source "ViewFinderFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;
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

    .line 881
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$6;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 886
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$6;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$misEvfPrepared(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 887
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$6;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$mnotifyOnEvfPrepared(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    :cond_0
    return-void
.end method
