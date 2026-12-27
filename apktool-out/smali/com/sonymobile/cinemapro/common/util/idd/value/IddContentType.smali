.class public final enum Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;
.super Ljava/lang/Enum;
.source "IddContentType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

.field public static final enum CLIP:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

.field public static final enum CLIP_SCREEN_GRAB:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

.field public static final EXTRA_CONTENT_TYPE:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.CONTENT_TYPE"

.field public static final enum FINAL_FILM:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

.field public static final enum FINAL_FILM_SCREEN_GRAB:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

.field public static final enum PROJECT:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

.field public static final enum UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;


# instance fields
.field private final mString:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;
    .locals 6

    .line 12
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->CLIP:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->FINAL_FILM:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->CLIP_SCREEN_GRAB:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    sget-object v3, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->FINAL_FILM_SCREEN_GRAB:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    sget-object v4, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->PROJECT:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    sget-object v5, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    filled-new-array/range {v0 .. v5}, [Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 14
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    const/4 v1, 0x0

    const-string v2, "clip"

    const-string v3, "CLIP"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->CLIP:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    .line 16
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    const/4 v1, 0x1

    const-string v2, "final_film"

    const-string v3, "FINAL_FILM"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->FINAL_FILM:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    .line 18
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    const/4 v1, 0x2

    const-string v2, "clip_screen_grab"

    const-string v3, "CLIP_SCREEN_GRAB"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->CLIP_SCREEN_GRAB:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    .line 20
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    const/4 v1, 0x3

    const-string v2, "final_film_screen_grab"

    const-string v3, "FINAL_FILM_SCREEN_GRAB"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->FINAL_FILM_SCREEN_GRAB:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    .line 22
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    const/4 v1, 0x4

    const-string v2, "project"

    const-string v3, "PROJECT"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->PROJECT:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    .line 24
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    const/4 v1, 0x5

    const-string v2, "unknown"

    const-string v3, "UNKNOWN"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    .line 12
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->$values()[Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 32
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 33
    iput-object p3, p0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->mString:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;
    .locals 1

    .line 12
    const-class v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;
    .locals 1

    .line 12
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->mString:Ljava/lang/String;

    return-object p0
.end method
