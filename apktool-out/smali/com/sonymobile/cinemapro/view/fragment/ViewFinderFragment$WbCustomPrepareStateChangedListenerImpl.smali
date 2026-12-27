.class Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$WbCustomPrepareStateChangedListenerImpl;
.super Ljava/lang/Object;
.source "ViewFinderFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomPrepareStateChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WbCustomPrepareStateChangedListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V
    .locals 0

    .line 1094
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$WbCustomPrepareStateChangedListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$WbCustomPrepareStateChangedListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$WbCustomPrepareStateChangedListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    return-void
.end method


# virtual methods
.method public onWbCustomPrepareStateChanged(Z)V
    .locals 1

    .line 1099
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$WbCustomPrepareStateChangedListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$fputmIsWbCustomPrepared(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Z)V

    .line 1100
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$WbCustomPrepareStateChangedListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$fgetmIsRecording(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)Z

    move-result v0

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$mupdateDispItem(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Z)V

    .line 1101
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$WbCustomPrepareStateChangedListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$mupdateTouchAutoFocus(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    return-void
.end method
