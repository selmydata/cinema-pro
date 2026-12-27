.class public final enum Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;
.super Ljava/lang/Enum;
.source "Event.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/research/parameters/Event;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Tips"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;

.field public static final enum START:Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;
    .locals 1

    .line 134
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;->START:Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;

    filled-new-array {v0}, [Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 135
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;

    const-string v1, "START"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;->START:Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;

    .line 134
    invoke-static {}, Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;->$values()[Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 134
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;
    .locals 1

    .line 134
    const-class v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;
    .locals 1

    .line 134
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/research/parameters/Event$Tips;

    return-object v0
.end method
