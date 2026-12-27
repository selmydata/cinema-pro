.class public final synthetic Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$WhenMappings;
.super Ljava/lang/Object;
.source "NoImageTutorialFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = "WhenMappings"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final synthetic $EnumSwitchMapping$0:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    invoke-static {}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;->values()[Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;->MFHDR_SETTING_WIZARD:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    sput-object v0, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$WhenMappings;->$EnumSwitchMapping$0:[I

    return-void
.end method
