.class public final enum Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;
.super Ljava/lang/Enum;
.source "Event.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/research/parameters/Event;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Afkey"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

.field public static final enum CENTER:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

.field public static final enum DOWN:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

.field public static final enum POS_A:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

.field public static final enum POS_B:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

.field public static final enum UP:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

.field public static final enum VOL_MINUS:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

.field public static final enum VOL_PLUS:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;
    .locals 7

    .line 138
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->POS_A:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->POS_B:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->VOL_PLUS:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    sget-object v3, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->VOL_MINUS:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    sget-object v4, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->UP:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    sget-object v5, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->DOWN:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    sget-object v6, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->CENTER:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    filled-new-array/range {v0 .. v6}, [Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 139
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    const-string v1, "POS_A"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->POS_A:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    .line 140
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    const-string v1, "POS_B"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->POS_B:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    .line 141
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    const-string v1, "VOL_PLUS"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->VOL_PLUS:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    .line 142
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    const-string v1, "VOL_MINUS"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->VOL_MINUS:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    .line 143
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    const-string v1, "UP"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->UP:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    .line 144
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    const-string v1, "DOWN"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->DOWN:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    .line 145
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    const-string v1, "CENTER"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->CENTER:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    .line 138
    invoke-static {}, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->$values()[Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 138
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;
    .locals 1

    .line 138
    const-class v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;
    .locals 1

    .line 138
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    return-object v0
.end method
