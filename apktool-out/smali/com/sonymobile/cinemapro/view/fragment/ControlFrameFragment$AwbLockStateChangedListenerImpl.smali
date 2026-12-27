.class Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AwbLockStateChangedListenerImpl;
.super Ljava/lang/Object;
.source "ControlFrameFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$AwbLockStateChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AwbLockStateChangedListenerImpl"
.end annotation


# instance fields
.field private mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1512
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AwbLockStateChangedListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AwbLockStateChangedListenerImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public onAwbLockStateChanged()V
    .locals 0

    .line 1522
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AwbLockStateChangedListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    if-eqz p0, :cond_0

    .line 1523
    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mapplySettingsValueToViews(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    :cond_0
    return-void
.end method

.method setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V
    .locals 0

    .line 1517
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AwbLockStateChangedListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    return-void
.end method
