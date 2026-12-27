.class public final Lcom/sonymobile/cinemapro/debug/DebugMenuActivity;
.super Landroidx/fragment/app/FragmentActivity;
.source "DebugMenuActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014\u00a8\u0006\u0007"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/debug/DebugMenuActivity;",
        "Landroidx/fragment/app/FragmentActivity;",
        "()V",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "SomcCinemaPro_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 18
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 20
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->INSTANCE:Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->isUserBuild()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 21
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuActivity;->finish()V

    return-void

    :cond_0
    const v0, 0x7f0c0021

    .line 25
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/debug/DebugMenuActivity;->setContentView(I)V

    .line 26
    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/ActivityExtensionsKt;->getActivityRootView(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/ViewExtensionsKt;->reserveSystemBarMargin(Landroid/view/View;)V

    if-nez p1, :cond_1

    .line 29
    new-instance p1, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;-><init>()V

    .line 30
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/debug/DebugMenuActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 31
    check-cast p1, Landroidx/fragment/app/Fragment;

    const/4 v0, 0x0

    const v1, 0x7f0900b8

    invoke-virtual {p0, v1, p1, v0}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 32
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    :cond_1
    return-void
.end method
