.class public final enum Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;
.super Ljava/lang/Enum;
.source "Cancelable.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

.field public static final enum FALSE:Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

.field public static final enum TRUE:Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

.field public static final enum USE_DEFAULT:Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;
    .locals 3

    .line 11
    sget-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;->TRUE:Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

    sget-object v1, Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;->FALSE:Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

    sget-object v2, Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;->USE_DEFAULT:Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

    filled-new-array {v0, v1, v2}, [Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 12
    new-instance v0, Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

    const-string v1, "TRUE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;->TRUE:Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

    .line 13
    new-instance v0, Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

    const-string v1, "FALSE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;->FALSE:Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

    .line 14
    new-instance v0, Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

    const-string v1, "USE_DEFAULT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;->USE_DEFAULT:Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

    .line 11
    invoke-static {}, Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;->$values()[Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;->$VALUES:[Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 11
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;
    .locals 1

    .line 11
    const-class v0, Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;
    .locals 1

    .line 11
    sget-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;->$VALUES:[Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/view/messagedialog/Cancelable;

    return-object v0
.end method
