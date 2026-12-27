.class Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SystemEventListenerImpl;
.super Ljava/lang/Object;
.source "ControlFrameFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SystemEventListenerImpl"
.end annotation


# instance fields
.field private mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1388
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SystemEventListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SystemEventListenerImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public onBatteryStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;I)V
    .locals 0

    return-void
.end method

.method public onThermalStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V
    .locals 0

    .line 1398
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SystemEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    if-eqz p0, :cond_0

    .line 1399
    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mupdateThermalAlertVisibility(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V

    :cond_0
    return-void
.end method

.method setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V
    .locals 0

    .line 1393
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SystemEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    return-void
.end method
