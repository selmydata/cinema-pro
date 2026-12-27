.class public final enum Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;
.super Ljava/lang/Enum;
.source "MessagePriority.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

.field public static final enum IMMEDIATELY:Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

.field public static final enum LOW:Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

.field public static final enum NORMAL:Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;


# instance fields
.field protected final priority:I


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;
    .locals 3

    .line 11
    sget-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;->IMMEDIATELY:Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    sget-object v1, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;->NORMAL:Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    sget-object v2, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;->LOW:Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    filled-new-array {v0, v1, v2}, [Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 16
    new-instance v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    const-string v1, "IMMEDIATELY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;->IMMEDIATELY:Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    .line 21
    new-instance v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    const-string v1, "NORMAL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;->NORMAL:Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    .line 25
    new-instance v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    const-string v1, "LOW"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;->LOW:Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    .line 11
    invoke-static {}, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;->$values()[Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;->$VALUES:[Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 29
    iput p3, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;->priority:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;
    .locals 1

    .line 11
    const-class v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;
    .locals 1

    .line 11
    sget-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;->$VALUES:[Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/view/messagedialog/MessagePriority;

    return-object v0
.end method
