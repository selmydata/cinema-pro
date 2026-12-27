.class public final enum Lcom/sonymobile/cinemapro/common/util/storage/DialogType;
.super Ljava/lang/Enum;
.source "DialogType.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/common/util/storage/DialogType;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0015\n\u0002\u0008\u000f\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\'\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0008R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000cR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000cj\u0002\u0008\u000fj\u0002\u0008\u0010j\u0002\u0008\u0011j\u0002\u0008\u0012j\u0002\u0008\u0013\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/common/util/storage/DialogType;",
        "",
        "titleId",
        "",
        "messageIds",
        "",
        "positiveButtonId",
        "negativeButtonId",
        "(Ljava/lang/String;II[III)V",
        "getMessageIds",
        "()[I",
        "getNegativeButtonId",
        "()I",
        "getPositiveButtonId",
        "getTitleId",
        "ALLOW_ACCESS_INTERNAL",
        "NOT_AVAILABLE_STORAGE_INTERNAL",
        "ALLOW_ACCESS_SD_CARD",
        "NOT_AVAILABLE_STORAGE_SD_CARD",
        "RECOMMEND_SD_CARD",
        "common_release"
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
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

.field public static final enum ALLOW_ACCESS_INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

.field public static final enum ALLOW_ACCESS_SD_CARD:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

.field public static final enum NOT_AVAILABLE_STORAGE_INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

.field public static final enum NOT_AVAILABLE_STORAGE_SD_CARD:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

.field public static final enum RECOMMEND_SD_CARD:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;


# instance fields
.field private final messageIds:[I

.field private final negativeButtonId:I

.field private final positiveButtonId:I

.field private final titleId:I


# direct methods
.method private static final synthetic $values()[Lcom/sonymobile/cinemapro/common/util/storage/DialogType;
    .locals 5

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->ALLOW_ACCESS_INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->NOT_AVAILABLE_STORAGE_INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->ALLOW_ACCESS_SD_CARD:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    sget-object v3, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->NOT_AVAILABLE_STORAGE_SD_CARD:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    sget-object v4, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->RECOMMEND_SD_CARD:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 15

    .line 13
    new-instance v7, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    .line 14
    sget v3, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_dialog_title_allow_access_txt:I

    .line 15
    sget v0, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_description_allow_access_txt:I

    filled-new-array {v0}, [I

    move-result-object v4

    .line 16
    sget v5, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_dialog_button_move_txt:I

    .line 17
    sget v6, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_dialog_button_cancel_txt:I

    .line 13
    const-string v1, "ALLOW_ACCESS_INTERNAL"

    const/4 v2, 0x0

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;-><init>(Ljava/lang/String;II[III)V

    sput-object v7, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->ALLOW_ACCESS_INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    .line 20
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    .line 21
    sget v11, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_dialog_title_not_available_storage_txt:I

    .line 22
    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_dialog_title_description_not_available_storage_txt:I

    filled-new-array {v1}, [I

    move-result-object v12

    .line 23
    sget v13, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_dialog_button_move_txt:I

    .line 24
    sget v14, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_dialog_button_cancel_txt:I

    .line 20
    const-string v9, "NOT_AVAILABLE_STORAGE_INTERNAL"

    const/4 v10, 0x1

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;-><init>(Ljava/lang/String;II[III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->NOT_AVAILABLE_STORAGE_INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    .line 27
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    .line 28
    sget v4, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_dialog_title_allow_access_txt:I

    .line 29
    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_description_allow_access_sd_txt:I

    filled-new-array {v1}, [I

    move-result-object v5

    .line 30
    sget v6, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_dialog_button_move_txt:I

    .line 31
    sget v7, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_dialog_button_cancel_txt:I

    .line 27
    const-string v2, "ALLOW_ACCESS_SD_CARD"

    const/4 v3, 0x2

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;-><init>(Ljava/lang/String;II[III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->ALLOW_ACCESS_SD_CARD:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    .line 34
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    .line 35
    sget v11, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_dialog_title_not_available_sd_txt:I

    .line 36
    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_dialog_title_description_not_available_sd_txt:I

    filled-new-array {v1}, [I

    move-result-object v12

    .line 37
    sget v13, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_dialog_button_move_txt:I

    .line 38
    sget v14, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_dialog_button_cancel_txt:I

    .line 34
    const-string v9, "NOT_AVAILABLE_STORAGE_SD_CARD"

    const/4 v10, 0x3

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;-><init>(Ljava/lang/String;II[III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->NOT_AVAILABLE_STORAGE_SD_CARD:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    .line 41
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    .line 42
    sget v4, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_title_recommend_sd_card_txt:I

    .line 43
    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_body_recommend_sd_card_txt:I

    .line 44
    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_body_recommend_sd_card_note_txt:I

    filled-new-array {v1, v2}, [I

    move-result-object v5

    .line 45
    sget v6, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_dialog_button_ok_txt:I

    const/4 v7, -0x1

    .line 41
    const-string v2, "RECOMMEND_SD_CARD"

    const/4 v3, 0x4

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;-><init>(Ljava/lang/String;II[III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->RECOMMEND_SD_CARD:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->$values()[Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II[III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[III)V"
        }
    .end annotation

    .line 10
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->titleId:I

    iput-object p4, p0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->messageIds:[I

    .line 11
    iput p5, p0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->positiveButtonId:I

    iput p6, p0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->negativeButtonId:I

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/sonymobile/cinemapro/common/util/storage/DialogType;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/storage/DialogType;
    .locals 1

    const-class v0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/common/util/storage/DialogType;
    .locals 1

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    return-object v0
.end method


# virtual methods
.method public final getMessageIds()[I
    .locals 0

    .line 10
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->messageIds:[I

    return-object p0
.end method

.method public final getNegativeButtonId()I
    .locals 0

    .line 11
    iget p0, p0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->negativeButtonId:I

    return p0
.end method

.method public final getPositiveButtonId()I
    .locals 0

    .line 11
    iget p0, p0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->positiveButtonId:I

    return p0
.end method

.method public final getTitleId()I
    .locals 0

    .line 10
    iget p0, p0, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->titleId:I

    return p0
.end method
