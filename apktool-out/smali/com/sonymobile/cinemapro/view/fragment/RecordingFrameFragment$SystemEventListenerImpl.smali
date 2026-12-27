.class Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$SystemEventListenerImpl;
.super Ljava/lang/Object;
.source "RecordingFrameFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SystemEventListenerImpl"
.end annotation


# instance fields
.field private mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 825
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$SystemEventListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$SystemEventListenerImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public onBatteryStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;I)V
    .locals 0

    return-void
.end method

.method public onThermalStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V
    .locals 0

    .line 835
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$SystemEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    if-eqz p0, :cond_0

    .line 836
    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$mupdateThermalAlertVisibility(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V

    :cond_0
    return-void
.end method

.method setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V
    .locals 0

    .line 830
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$SystemEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    return-void
.end method
