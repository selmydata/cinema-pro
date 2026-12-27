.class Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SettingValueChangedListenerImpl;
.super Ljava/lang/Object;
.source "ViewFinderFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$SettingValueChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SettingValueChangedListenerImpl"
.end annotation


# instance fields
.field private mFragment:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1005
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SettingValueChangedListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SettingValueChangedListenerImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public onSettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V
    .locals 2

    .line 1016
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SettingValueChangedListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    if-eqz v0, :cond_2

    .line 1017
    instance-of v1, p1, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    if-eqz v1, :cond_0

    .line 1018
    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$mswitchTouchAutoFocusView(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    goto :goto_0

    .line 1019
    :cond_0
    instance-of p1, p1, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    if-eqz p1, :cond_1

    .line 1020
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$mupdateHistogram(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Landroid/view/View;)V

    .line 1022
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SettingValueChangedListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$mapplySettingsValueToViews(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    :cond_2
    return-void
.end method

.method setFragment(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V
    .locals 0

    .line 1011
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SettingValueChangedListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    return-void
.end method
