.class public final enum Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;
.super Ljava/lang/Enum;
.source "ToastView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/toast/ToastView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "MessageType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

.field public static final enum AUTO_POWER_OFF_TIMER:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

.field public static final enum CUSTOM_WB_FAILED:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

.field public static final enum CUSTOM_WB_SUCCESS:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

.field public static final enum PROPER_EXPOSURE_GAP_TOO_BRIGHT:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

.field public static final enum PROPER_EXPOSURE_GAP_TOO_DARK:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;


# instance fields
.field private final mIsTimeout:Z

.field private final mTextId:I


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;
    .locals 5

    .line 27
    sget-object v0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->AUTO_POWER_OFF_TIMER:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    sget-object v1, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->CUSTOM_WB_SUCCESS:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    sget-object v2, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->CUSTOM_WB_FAILED:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    sget-object v3, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->PROPER_EXPOSURE_GAP_TOO_DARK:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    sget-object v4, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->PROPER_EXPOSURE_GAP_TOO_BRIGHT:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 28
    new-instance v0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    const/4 v1, 0x0

    const v2, 0x7f100281

    const-string v3, "AUTO_POWER_OFF_TIMER"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;-><init>(Ljava/lang/String;IIZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->AUTO_POWER_OFF_TIMER:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    .line 29
    new-instance v0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    const v1, 0x7f1002e1

    const-string v2, "CUSTOM_WB_SUCCESS"

    const/4 v3, 0x1

    invoke-direct {v0, v2, v3, v1, v3}, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;-><init>(Ljava/lang/String;IIZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->CUSTOM_WB_SUCCESS:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    .line 30
    new-instance v0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    const/4 v1, 0x2

    const v2, 0x7f1002e2

    const-string v4, "CUSTOM_WB_FAILED"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;-><init>(Ljava/lang/String;IIZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->CUSTOM_WB_FAILED:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    .line 31
    new-instance v0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    const/4 v1, 0x3

    const v2, 0x7f100278

    const-string v4, "PROPER_EXPOSURE_GAP_TOO_DARK"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;-><init>(Ljava/lang/String;IIZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->PROPER_EXPOSURE_GAP_TOO_DARK:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    .line 33
    new-instance v0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    const/4 v1, 0x4

    const v2, 0x7f100277

    const-string v4, "PROPER_EXPOSURE_GAP_TOO_BRIGHT"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;-><init>(Ljava/lang/String;IIZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->PROPER_EXPOSURE_GAP_TOO_BRIGHT:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    .line 27
    invoke-static {}, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->$values()[Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->$VALUES:[Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ)V"
        }
    .end annotation

    .line 41
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 42
    iput p3, p0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->mTextId:I

    .line 43
    iput-boolean p4, p0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->mIsTimeout:Z

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;
    .locals 1

    .line 27
    const-class v0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;
    .locals 1

    .line 27
    sget-object v0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->$VALUES:[Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    return-object v0
.end method


# virtual methods
.method public getIsTimeout()Z
    .locals 0

    .line 51
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->mIsTimeout:Z

    return p0
.end method

.method public getTextId()I
    .locals 0

    .line 47
    iget p0, p0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->mTextId:I

    return p0
.end method
