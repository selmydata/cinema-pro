.class public final enum Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;
.super Ljava/lang/Enum;
.source "ProgressActionTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Status"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

.field public static final enum FINISHED:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

.field public static final enum PENDING:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

.field public static final enum RUNNING:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;
    .locals 3

    .line 18
    sget-object v0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;->PENDING:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    sget-object v1, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;->RUNNING:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    sget-object v2, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;->FINISHED:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    filled-new-array {v0, v1, v2}, [Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 22
    new-instance v0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    const-string v1, "PENDING"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;->PENDING:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    .line 26
    new-instance v0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    const-string v1, "RUNNING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;->RUNNING:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    .line 30
    new-instance v0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    const-string v1, "FINISHED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;->FINISHED:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    .line 18
    invoke-static {}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;->$values()[Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;->$VALUES:[Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 18
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;
    .locals 1

    .line 18
    const-class v0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;
    .locals 1

    .line 18
    sget-object v0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;->$VALUES:[Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    invoke-virtual {v0}, [Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    return-object v0
.end method
