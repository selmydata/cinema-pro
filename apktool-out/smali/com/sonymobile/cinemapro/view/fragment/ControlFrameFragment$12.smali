.class Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$12;
.super Ljava/lang/Object;
.source "ControlFrameFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V
    .locals 0

    .line 423
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$12;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private isClickValid()Z
    .locals 1

    .line 442
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$12;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$fgetmCameraAccessor(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Lcom/sonymobile/cinemapro/CameraAccessor;

    move-result-object v0

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->isPreviewStateReady()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$12;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$misCapturing(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$12;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->isResumed()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public onAllClipsClick(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 1

    .line 436
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$12;->isClickValid()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 437
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$12;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-static {p0, p1, p2}, Lcom/sonymobile/cinemapro/common/util/ArchiveIntents;->startProjectActivity(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    :cond_0
    return-void
.end method

.method public onClipClick(Landroid/net/Uri;Ljava/util/ArrayList;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 427
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$12;->isClickValid()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 428
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$12;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    .line 430
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_ACCEPT_CTA_PRIVACY_POLICY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 431
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    .line 428
    const-string v5, "IFNULL(datetaken,date_modified*1000) DESC "

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v6, p5

    invoke-static/range {v0 .. v7}, Lcom/sonymobile/cinemapro/common/util/ArchiveIntents;->startPlayerActivity(Landroid/content/Context;Landroid/net/Uri;Ljava/util/ArrayList;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method
