.class synthetic Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$1;
.super Ljava/lang/Object;
.source "IddUtilCommon.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$common$util$storage$DialogType:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 145
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->values()[Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$1;->$SwitchMap$com$sonymobile$cinemapro$common$util$storage$DialogType:[I

    :try_start_0
    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->NOT_AVAILABLE_STORAGE_INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$1;->$SwitchMap$com$sonymobile$cinemapro$common$util$storage$DialogType:[I

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->NOT_AVAILABLE_STORAGE_SD_CARD:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$1;->$SwitchMap$com$sonymobile$cinemapro$common$util$storage$DialogType:[I

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->RECOMMEND_SD_CARD:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    return-void
.end method
