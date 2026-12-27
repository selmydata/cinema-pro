.class Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SystemEventListenerImpl;
.super Ljava/lang/Object;
.source "ViewFinderFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SystemEventListenerImpl"
.end annotation


# instance fields
.field private mFragment:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 939
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SystemEventListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SystemEventListenerImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public onBatteryStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;I)V
    .locals 0

    .line 956
    sget-object p2, Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;->CRITICAL:Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;

    if-ne p1, p2, :cond_0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SystemEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    if-eqz p0, :cond_0

    .line 957
    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$mhideSurface(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    :cond_0
    return-void
.end method

.method public onThermalStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V
    .locals 1

    .line 949
    sget-object v0, Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;->CRITICAL:Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;

    if-ne p1, v0, :cond_0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SystemEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    if-eqz p0, :cond_0

    .line 950
    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$mhideSurface(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    :cond_0
    return-void
.end method

.method setFragment(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V
    .locals 0

    .line 944
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SystemEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    return-void
.end method
