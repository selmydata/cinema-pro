.class public final enum Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;
.super Ljava/lang/Enum;
.source "UiComponentKind.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

.field public static final enum FATAL_ALERT_DIALOG:Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

.field public static final enum NOTICE_DIALOG:Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

.field public static final enum SETTING_DIALOG:Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

.field public static final enum TUTORIAL:Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;
    .locals 4

    .line 12
    sget-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;->SETTING_DIALOG:Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    sget-object v1, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;->TUTORIAL:Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    sget-object v2, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;->NOTICE_DIALOG:Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    sget-object v3, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;->FATAL_ALERT_DIALOG:Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    filled-new-array {v0, v1, v2, v3}, [Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 14
    new-instance v0, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    const-string v1, "SETTING_DIALOG"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;->SETTING_DIALOG:Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    .line 15
    new-instance v0, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    const-string v1, "TUTORIAL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;->TUTORIAL:Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    .line 16
    new-instance v0, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    const-string v1, "NOTICE_DIALOG"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;->NOTICE_DIALOG:Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    .line 17
    new-instance v0, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    const-string v1, "FATAL_ALERT_DIALOG"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;->FATAL_ALERT_DIALOG:Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    .line 12
    invoke-static {}, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;->$values()[Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;->$VALUES:[Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 12
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;
    .locals 1

    .line 12
    const-class v0, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;
    .locals 1

    .line 12
    sget-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;->$VALUES:[Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    return-object v0
.end method
