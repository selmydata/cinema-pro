.class public final enum Lcom/sonyericsson/album/idd/IddCinemaScreenName;
.super Ljava/lang/Enum;
.source "IddCinemaScreenName.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/album/idd/IddCinemaScreenName;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/album/idd/IddCinemaScreenName;

.field public static final enum ALBUM:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

.field public static final enum APP_SHORTCUT:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

.field public static final enum CAMERA:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

.field public static final enum CLIP_EDITOR:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

.field public static final enum CLIP_LIST:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

.field public static final enum CLIP_PLAYER:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

.field public static final enum CLIP_SCREEN_GRAB_LIST:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

.field public static final enum CLIP_SCREEN_GRAB_PLAYER:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

.field public static final EXTRA_SCREEN_FROM:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.SCREEN_FROM"

.field public static final enum FINAL_FILM_EDITOR:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

.field public static final enum FINAL_FILM_LIST:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

.field public static final enum FINAL_FILM_PLAYER:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

.field public static final enum FINAL_FILM_SCREEN_GRAB_LIST:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

.field public static final enum FINAL_FILM_SCREEN_GRAB_PLAYER:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

.field public static final enum UNKNOWN:Lcom/sonyericsson/album/idd/IddCinemaScreenName;


# instance fields
.field private final mString:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/album/idd/IddCinemaScreenName;
    .locals 14

    .line 10
    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->CAMERA:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    sget-object v1, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->ALBUM:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    sget-object v2, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->APP_SHORTCUT:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    sget-object v3, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->CLIP_LIST:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    sget-object v4, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->CLIP_SCREEN_GRAB_LIST:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    sget-object v5, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->FINAL_FILM_LIST:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    sget-object v6, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->FINAL_FILM_SCREEN_GRAB_LIST:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    sget-object v7, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->CLIP_PLAYER:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    sget-object v8, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->CLIP_SCREEN_GRAB_PLAYER:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    sget-object v9, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->FINAL_FILM_PLAYER:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    sget-object v10, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->FINAL_FILM_SCREEN_GRAB_PLAYER:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    sget-object v11, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->CLIP_EDITOR:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    sget-object v12, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->FINAL_FILM_EDITOR:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    sget-object v13, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->UNKNOWN:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    filled-new-array/range {v0 .. v13}, [Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 12
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    const/4 v1, 0x0

    const-string v2, "cinema_camera"

    const-string v3, "CAMERA"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/idd/IddCinemaScreenName;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->CAMERA:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    .line 14
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    const/4 v1, 0x1

    const-string v2, "album_drawer"

    const-string v3, "ALBUM"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/idd/IddCinemaScreenName;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->ALBUM:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    .line 16
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    const/4 v1, 0x2

    const-string v2, "app_shortcut"

    const-string v3, "APP_SHORTCUT"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/idd/IddCinemaScreenName;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->APP_SHORTCUT:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    .line 18
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    const/4 v1, 0x3

    const-string v2, "clip_list"

    const-string v3, "CLIP_LIST"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/idd/IddCinemaScreenName;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->CLIP_LIST:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    .line 20
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    const/4 v1, 0x4

    const-string v2, "clip_screen_grab_list"

    const-string v3, "CLIP_SCREEN_GRAB_LIST"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/idd/IddCinemaScreenName;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->CLIP_SCREEN_GRAB_LIST:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    .line 22
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    const/4 v1, 0x5

    const-string v2, "final_film_list"

    const-string v3, "FINAL_FILM_LIST"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/idd/IddCinemaScreenName;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->FINAL_FILM_LIST:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    .line 24
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    const/4 v1, 0x6

    const-string v2, "final_film_screen_grab_list"

    const-string v3, "FINAL_FILM_SCREEN_GRAB_LIST"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/idd/IddCinemaScreenName;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->FINAL_FILM_SCREEN_GRAB_LIST:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    .line 26
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    const/4 v1, 0x7

    const-string v2, "clip_player"

    const-string v3, "CLIP_PLAYER"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/idd/IddCinemaScreenName;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->CLIP_PLAYER:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    .line 28
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    const/16 v1, 0x8

    const-string v2, "clip_screen_grab_player"

    const-string v3, "CLIP_SCREEN_GRAB_PLAYER"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/idd/IddCinemaScreenName;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->CLIP_SCREEN_GRAB_PLAYER:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    .line 30
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    const/16 v1, 0x9

    const-string v2, "final_film_player"

    const-string v3, "FINAL_FILM_PLAYER"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/idd/IddCinemaScreenName;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->FINAL_FILM_PLAYER:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    .line 32
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    const/16 v1, 0xa

    const-string v2, "final_film_screen_grab_player"

    const-string v3, "FINAL_FILM_SCREEN_GRAB_PLAYER"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/idd/IddCinemaScreenName;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->FINAL_FILM_SCREEN_GRAB_PLAYER:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    .line 34
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    const/16 v1, 0xb

    const-string v2, "clip_editor"

    const-string v3, "CLIP_EDITOR"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/idd/IddCinemaScreenName;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->CLIP_EDITOR:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    .line 36
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    const/16 v1, 0xc

    const-string v2, "final_film_editor"

    const-string v3, "FINAL_FILM_EDITOR"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/idd/IddCinemaScreenName;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->FINAL_FILM_EDITOR:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    .line 38
    new-instance v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    const/16 v1, 0xd

    const-string v2, "unknown"

    const-string v3, "UNKNOWN"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonyericsson/album/idd/IddCinemaScreenName;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->UNKNOWN:Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    .line 10
    invoke-static {}, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->$values()[Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->$VALUES:[Lcom/sonyericsson/album/idd/IddCinemaScreenName;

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

    .line 46
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 47
    iput-object p3, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->mString:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/album/idd/IddCinemaScreenName;
    .locals 1

    .line 10
    const-class v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/album/idd/IddCinemaScreenName;
    .locals 1

    .line 10
    sget-object v0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->$VALUES:[Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    invoke-virtual {v0}, [Lcom/sonyericsson/album/idd/IddCinemaScreenName;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/album/idd/IddCinemaScreenName;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/sonyericsson/album/idd/IddCinemaScreenName;->mString:Ljava/lang/String;

    return-object p0
.end method
