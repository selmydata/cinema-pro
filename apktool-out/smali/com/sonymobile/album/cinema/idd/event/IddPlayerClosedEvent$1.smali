.class synthetic Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent$1;
.super Ljava/lang/Object;
.source "IddPlayerClosedEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$common$util$idd$IddUtilCommon$ClosedBy:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 46
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;->values()[Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent$1;->$SwitchMap$com$sonymobile$cinemapro$common$util$idd$IddUtilCommon$ClosedBy:[I

    :try_start_0
    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;->SWIPE:Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent$1;->$SwitchMap$com$sonymobile$cinemapro$common$util$idd$IddUtilCommon$ClosedBy:[I

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;->BACK_KEY:Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
