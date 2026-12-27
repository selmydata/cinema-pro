.class public final Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;
.super Landroidx/fragment/app/Fragment;
.source "MrSettingDetailFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\n\u0018\u0000 \u001b2\u00020\u0001:\u0001\u001bB\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000cH\u0016J&\u0010\r\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000cH\u0016J\u0008\u0010\u0013\u001a\u00020\nH\u0016J\u0008\u0010\u0014\u001a\u00020\nH\u0016J\u0010\u0010\u0015\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\u000cH\u0016J\u0010\u0010\u0017\u001a\u00020\n2\u0006\u0010\u0018\u001a\u00020\u000eH\u0002J\u0010\u0010\u0019\u001a\u00020\n2\u0006\u0010\u0018\u001a\u00020\u000eH\u0002J\u0010\u0010\u001a\u001a\u00020\n2\u0006\u0010\u0018\u001a\u00020\u000eH\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;",
        "Landroidx/fragment/app/Fragment;",
        "()V",
        "mrSettings",
        "Lcom/sonymobile/cinemapro/mr/setting/MrSettings;",
        "mrUserOperationListener",
        "Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;",
        "title",
        "",
        "onActivityCreated",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "container",
        "Landroid/view/ViewGroup;",
        "onPause",
        "onResume",
        "onSaveInstanceState",
        "outState",
        "setupFocusViews",
        "view",
        "setupSettingViews",
        "setupWBViews",
        "Companion",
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


# static fields
.field public static final Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment$Companion;

.field public static final PREVIEW_ITEMS_COLUMN_CONT:I = 0x2

.field private static final STATE_KEY_MR_SETTINGS:Ljava/lang/String; = "state_key_mr_settings"

.field private static final STATE_KEY_MR_TITLE:Ljava/lang/String; = "state_key_mr_title"


# instance fields
.field private mrSettings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

.field private mrUserOperationListener:Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;

.field private title:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$350HSUbYuwY1v0uTu5nXl5_sAoE(Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->onCreateView$lambda$5$lambda$4(Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$M2825pO7l8pBc7hyPkjmLrf4REM(Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->onActivityCreated$lambda$11(Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$R_sxI9rCR6P-aHbmGiHO2ZEjt8o(Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->onCreateView$lambda$7$lambda$6(Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZpFsLmblYD9LNlipchMMCRLJ0as(Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->onCreateView$lambda$3$lambda$2(Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vqxP1r1keBoj7K1SRh8kUy7jsPw(Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->onCreateView$lambda$9$lambda$8(Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method public static final newInstance(Ljava/lang/String;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)Landroidx/fragment/app/Fragment;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment$Companion;->newInstance(Ljava/lang/String;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)Landroidx/fragment/app/Fragment;

    move-result-object p0

    return-object p0
.end method

.method private static final onActivityCreated$lambda$11(Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 106
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->getView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    const v0, 0x7f09008a

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 107
    invoke-virtual {p0}, Landroid/view/View;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/high16 v0, 0x43340000    # 180.0f

    .line 108
    invoke-virtual {p0, v0}, Landroid/view/View;->setRotation(F)V

    :cond_0
    return-void
.end method

.method private static final onCreateView$lambda$3$lambda$2(Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 57
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->onBackPressed()V

    :cond_0
    return-void
.end method

.method private static final onCreateView$lambda$5$lambda$4(Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;Landroid/view/View;)V
    .locals 2

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type com.sonymobile.cinemapro.MrBaseActivity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/sonymobile/cinemapro/MrBaseActivity;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/MrBaseActivity;->isSaveSettings()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 62
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p1

    .line 63
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->CANCEL:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v0

    .line 64
    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;->MEMORY:Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;->toString()Ljava/lang/String;

    move-result-object v1

    .line 62
    invoke-virtual {p1, v0, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendMemoryEvent(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 66
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p1

    .line 67
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->CANCEL:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->toString()Ljava/lang/String;

    move-result-object v0

    .line 68
    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;->RECALL:Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;->toString()Ljava/lang/String;

    move-result-object v1

    .line 66
    invoke-virtual {p1, v0, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendMemoryEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->onBackPressed()V

    :cond_1
    return-void
.end method

.method private static final onCreateView$lambda$7$lambda$6(Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 74
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrUserOperationListener:Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;->onOverWriteSettings()V

    :cond_0
    return-void
.end method

.method private static final onCreateView$lambda$9$lambda$8(Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 77
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrUserOperationListener:Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;->onLoadSettings()V

    :cond_0
    return-void
.end method

.method private final setupFocusViews(Landroid/view/View;)V
    .locals 8

    .line 187
    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrSettings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    const-string v1, "mrSettings"

    const/4 v2, 0x0

    if-nez v0, :cond_0

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_0
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->getCameraSettings()Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getFocusRange()Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    move-result-object v0

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne v0, v3, :cond_1

    move v0, v4

    goto :goto_0

    :cond_1
    move v0, v5

    .line 188
    :goto_0
    iget-object v3, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrSettings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    if-nez v3, :cond_2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v2

    :cond_2
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->getCameraSettings()Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getFocusRange()Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    move-result-object v3

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    if-ne v3, v6, :cond_4

    .line 189
    iget-object v3, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrSettings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    if-nez v3, :cond_3

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v2

    :cond_3
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->getCommonSettings()Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->getFocusLabelEnabled()Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_1

    :cond_4
    move v4, v5

    :goto_1
    const v3, 0x7f0901d3

    .line 191
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/SeekBar;

    .line 192
    invoke-virtual {v3, v5}, Landroid/widget/SeekBar;->setEnabled(Z)V

    const/16 v6, 0x3e7

    .line 193
    invoke-virtual {v3, v6}, Landroid/widget/SeekBar;->setMax(I)V

    .line 194
    iget-object v7, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrSettings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    if-nez v7, :cond_5

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v7, v2

    :cond_5
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->getCameraSettings()Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getFocusProgress()Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/widget/SeekBar;->setProgress(I)V

    if-nez v0, :cond_6

    .line 195
    invoke-virtual {v3, v2}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    :cond_6
    const v0, 0x7f0901d4

    .line 198
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 199
    invoke-virtual {v0, v5}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 200
    invoke-virtual {v0, v6}, Landroid/widget/SeekBar;->setMax(I)V

    .line 201
    iget-object v3, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrSettings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    if-nez v3, :cond_7

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v2

    :cond_7
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->getCommonSettings()Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->getFocusLabelPosition()Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    const/16 v3, 0x8

    if-nez v4, :cond_8

    .line 202
    invoke-virtual {v0, v3}, Landroid/widget/SeekBar;->setVisibility(I)V

    :cond_8
    const v0, 0x7f0901d6

    .line 205
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 206
    invoke-virtual {v0, v5}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 207
    invoke-virtual {v0, v6}, Landroid/widget/SeekBar;->setMax(I)V

    .line 208
    iget-object v7, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrSettings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    if-nez v7, :cond_9

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v7, v2

    :cond_9
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->getCommonSettings()Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->getFocusLabelPosition()Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-virtual {v0, v7}, Landroid/widget/SeekBar;->setProgress(I)V

    if-nez v4, :cond_a

    .line 209
    invoke-virtual {v0, v3}, Landroid/widget/SeekBar;->setVisibility(I)V

    :cond_a
    const v0, 0x7f0901d5

    .line 212
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 213
    invoke-virtual {v0, v5}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 214
    invoke-virtual {v0, v6}, Landroid/widget/SeekBar;->setMax(I)V

    .line 215
    iget-object v7, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrSettings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    if-nez v7, :cond_b

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v7, v2

    :cond_b
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->getCommonSettings()Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->getFocusLabelPosition2nd()Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-virtual {v0, v7}, Landroid/widget/SeekBar;->setProgress(I)V

    if-nez v4, :cond_c

    .line 216
    invoke-virtual {v0, v3}, Landroid/widget/SeekBar;->setVisibility(I)V

    :cond_c
    const v0, 0x7f0901d7

    .line 219
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 220
    invoke-virtual {v0, v5}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 221
    invoke-virtual {v0, v6}, Landroid/widget/SeekBar;->setMax(I)V

    .line 222
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrSettings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    if-nez p0, :cond_d

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p0, v2

    :cond_d
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->getCommonSettings()Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->getFocusLabelPosition2nd()Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setProgress(I)V

    if-nez v4, :cond_e

    .line 223
    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    :cond_e
    const p0, 0x7f09016d

    .line 226
    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    .line 227
    invoke-virtual {p0}, Landroid/widget/TextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    new-instance v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment$setupFocusViews$6$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment$setupFocusViews$6$1;-><init>(Landroid/widget/TextView;)V

    check-cast v0, Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method private final setupSettingViews(Landroid/view/View;)V
    .locals 9

    const v0, 0x7f090157

    .line 134
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    .line 135
    sget-object v1, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder;->Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;

    invoke-virtual {v0}, Landroid/widget/ListView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrSettings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    const/4 v5, 0x0

    const-string v6, "mrSettings"

    if-nez v4, :cond_0

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v5

    :cond_0
    invoke-virtual {v1, v2, v4}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;->createMRMenuItems(Landroid/content/Context;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)Ljava/util/List;

    move-result-object v1

    .line 136
    new-instance v2, Lcom/sonymobile/cinemapro/mr/fragment/MrMenuItemAdapter;

    invoke-virtual {v0}, Landroid/widget/ListView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v2, v4, v1}, Lcom/sonymobile/cinemapro/mr/fragment/MrMenuItemAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    check-cast v2, Landroid/widget/ListAdapter;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const v0, 0x7f09019c

    .line 140
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    .line 141
    sget-object v1, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder;->Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrSettings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    if-nez v4, :cond_1

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v5

    :cond_1
    invoke-virtual {v1, v2, v4}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;->createMRRightPreviewItems(Landroid/content/Context;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)Ljava/util/List;

    move-result-object v1

    .line 142
    new-instance v2, Lcom/sonymobile/cinemapro/mr/fragment/MrPreviewItemAdapter;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v2, v4, v1}, Lcom/sonymobile/cinemapro/mr/fragment/MrPreviewItemAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 144
    new-instance v1, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v4, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-direct {v1, v2, v4, v7, v8}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;IIZ)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    const v0, 0x7f09019d

    .line 148
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    .line 149
    sget-object v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder;->Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrSettings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    if-nez p0, :cond_2

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v5, p0

    :goto_0
    invoke-virtual {v0, v1, v5}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;->createMRLeftPreviewItems(Landroid/content/Context;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)Ljava/util/List;

    move-result-object p0

    .line 150
    new-instance v0, Lcom/sonymobile/cinemapro/mr/fragment/MrPreviewItemAdapter;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v0, v1, p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrPreviewItemAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 152
    new-instance p0, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0, v4, v7, v8}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;IIZ)V

    check-cast p0, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    return-void
.end method

.method private final setupWBViews(Landroid/view/View;)V
    .locals 8

    const v0, 0x7f090284

    .line 158
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 159
    sget-object v1, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder;->Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrSettings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    const/4 v5, 0x0

    const-string v6, "mrSettings"

    if-nez v4, :cond_0

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v5

    :cond_0
    const/4 v7, 0x1

    invoke-virtual {v1, v2, v4, v7}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;->createMRWhiteBalanceItem(Landroid/content/Context;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;Z)Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSettingItem;

    move-result-object v1

    .line 160
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSettingItem;->getValueText()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 161
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSettingItem;->getContentDescription()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    const v0, 0x7f09028d

    .line 165
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 166
    sget-object v1, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder;->Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrSettings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    if-nez v4, :cond_1

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v5

    :cond_1
    const/4 v7, 0x0

    invoke-virtual {v1, v2, v4, v7}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;->createMRWhiteBalanceItem(Landroid/content/Context;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;Z)Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSettingItem;

    move-result-object v1

    .line 167
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSettingItem;->getValueText()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 168
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSettingItem;->getContentDescription()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    const v0, 0x7f09021d

    .line 172
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 173
    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrSettings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    if-nez v0, :cond_2

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v5

    :cond_2
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->getCameraSettings()Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getWhiteBalance()Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->AUTO:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    if-eq v0, v1, :cond_5

    .line 174
    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrSettings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    if-nez v0, :cond_3

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v5

    :cond_3
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->getCameraSettings()Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getWbMode()Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->TEMPERATURE:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    if-ne v0, v1, :cond_5

    .line 175
    invoke-virtual {p1, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 176
    sget-object v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder;->Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;

    invoke-virtual {p1}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrSettings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    if-nez p0, :cond_4

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    move-object v5, p0

    :goto_0
    invoke-virtual {v0, v1, v5}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder$Companion;->createMRTemperatureItem(Landroid/content/Context;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSettingItem;

    move-result-object p0

    .line 177
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSettingItem;->getValueText()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 178
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSettingItem;->getContentDescription()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_5
    const/4 p0, 0x4

    .line 181
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_1
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1

    .line 102
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 104
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    new-instance v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment$$ExternalSyntheticLambda0;-><init>(Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 6

    const-string v0, "inflater"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x7f0c005c

    const/4 v1, 0x0

    .line 41
    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 44
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    const-string v0, "null cannot be cast to non-null type com.sonymobile.cinemapro.mr.setting.MrSettings"

    const-string v1, "state_key_mr_settings"

    const-string v2, "getString(...)"

    const-string v3, ""

    const-string v4, "state_key_mr_title"

    if-eqz p2, :cond_0

    .line 45
    invoke-virtual {p2, v4, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v5, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->title:Ljava/lang/String;

    .line 46
    invoke-virtual {p2, v1}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrSettings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    :cond_0
    if-eqz p3, :cond_1

    .line 50
    invoke-virtual {p3, v4, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->title:Ljava/lang/String;

    .line 51
    invoke-virtual {p3, v1}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrSettings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    :cond_1
    const p2, 0x7f09011e

    .line 54
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iget-object p3, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->title:Ljava/lang/String;

    if-nez p3, :cond_2

    const-string p3, "title"

    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p3, 0x0

    :cond_2
    check-cast p3, Ljava/lang/CharSequence;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, 0x7f09008a

    .line 56
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    .line 57
    new-instance p3, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment$$ExternalSyntheticLambda1;-><init>(Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0900a1

    .line 59
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 60
    new-instance p3, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment$$ExternalSyntheticLambda2;

    invoke-direct {p3, p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment$$ExternalSyntheticLambda2;-><init>(Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f09017d

    .line 73
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    .line 74
    new-instance v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment$$ExternalSyntheticLambda3;-><init>(Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;)V

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p3, 0x7f090148

    .line 76
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 77
    new-instance v1, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment$$ExternalSyntheticLambda4;-><init>(Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 80
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.sonymobile.cinemapro.MrBaseActivity"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/sonymobile/cinemapro/MrBaseActivity;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/MrBaseActivity;->isSaveSettings()Z

    move-result v0

    const/16 v1, 0x8

    const v2, 0x7f090163

    if-eqz v0, :cond_3

    .line 81
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 82
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const v2, 0x7f100244

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 81
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 84
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 86
    :cond_3
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    .line 87
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const v2, 0x7f100243

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 86
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 89
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 92
    :goto_0
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->setupSettingViews(Landroid/view/View;)V

    .line 94
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->setupFocusViews(Landroid/view/View;)V

    .line 96
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->setupWBViews(Landroid/view/View;)V

    return-object p1
.end method

.method public onPause()V
    .locals 1

    .line 123
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    const/4 v0, 0x0

    .line 124
    iput-object v0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrUserOperationListener:Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 115
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 116
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 117
    instance-of v1, v0, Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;

    if-eqz v1, :cond_0

    .line 118
    check-cast v0, Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrUserOperationListener:Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;

    :cond_0
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 3

    const-string v0, "outState"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 128
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 129
    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->mrSettings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "mrSettings"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    check-cast v0, Ljava/io/Serializable;

    const-string v2, "state_key_mr_settings"

    invoke-virtual {p1, v2, v0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 130
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->title:Ljava/lang/String;

    if-nez p0, :cond_1

    const-string p0, "title"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v1, p0

    :goto_0
    const-string p0, "state_key_mr_title"

    invoke-virtual {p1, p0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
