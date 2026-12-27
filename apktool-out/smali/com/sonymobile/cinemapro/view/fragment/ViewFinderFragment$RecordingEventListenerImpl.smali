.class Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$RecordingEventListenerImpl;
.super Ljava/lang/Object;
.source "ViewFinderFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RecordingEventListenerImpl"
.end annotation


# instance fields
.field private mFragment:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 962
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$RecordingEventListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$RecordingEventListenerImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public onMaxDurationReached()V
    .locals 0

    return-void
.end method

.method public onMaxFileSizeReached()V
    .locals 0

    return-void
.end method

.method public onRecordingFailed()V
    .locals 1

    .line 988
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$RecordingEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    .line 989
    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$mtransitionFrame(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Z)V

    :cond_0
    return-void
.end method

.method public onRecordingProgressChanged(J)V
    .locals 0

    return-void
.end method

.method public onStartRecording()V
    .locals 1

    .line 973
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$RecordingEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    .line 974
    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$mtransitionFrame(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Z)V

    :cond_0
    return-void
.end method

.method public onStopRecording()V
    .locals 0

    return-void
.end method

.method setFragment(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V
    .locals 0

    .line 968
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$RecordingEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    return-void
.end method
