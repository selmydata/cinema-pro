.class public final enum Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;
.super Ljava/lang/Enum;
.source "CameraParameterConverter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/CameraParameterConverter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SceneMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum ACTION:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum AUTO:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum BABY:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum BACKLIGHT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum BACKLIGHT_PORTRAIT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum BARCODE:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum BEACH:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum CANDLELIGHT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum DARK:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum DISH:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum DOCUMENT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum FIREWORKS:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum LANDSCAPE:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum NIGHT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum NIGHT_PORTRAIT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum PARTY:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum PORTRAIT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum SNOW:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum SPORTS:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum SPOTLIGHT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum STEADYPHOTO:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum SUNSET:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

.field public static final enum THEATRE:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;


# instance fields
.field private mSceneModeApi1:Ljava/lang/String;

.field private mSceneModeApi2:I


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;
    .locals 23

    .line 77
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->AUTO:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v1, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->PORTRAIT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v2, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->NIGHT_PORTRAIT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v3, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->LANDSCAPE:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v4, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->NIGHT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v5, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->SNOW:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v6, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->SPORTS:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v7, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->PARTY:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v8, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->BEACH:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v9, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->FIREWORKS:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v10, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->ACTION:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v11, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->THEATRE:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v12, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->SUNSET:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v13, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->STEADYPHOTO:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v14, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->CANDLELIGHT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v15, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->DOCUMENT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v16, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->BACKLIGHT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v17, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->BACKLIGHT_PORTRAIT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v18, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->DARK:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v19, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->BABY:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v20, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->SPOTLIGHT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v21, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->DISH:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    sget-object v22, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->BARCODE:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    filled-new-array/range {v0 .. v22}, [Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 9

    .line 78
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const-string v1, "auto"

    const/16 v2, 0x64

    const-string v3, "AUTO"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->AUTO:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 80
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const-string v1, "PORTRAIT"

    const/4 v2, 0x1

    const-string v3, "portrait"

    const/4 v4, 0x3

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->PORTRAIT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 82
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const-string v1, "NIGHT_PORTRAIT"

    const/4 v2, 0x2

    const-string v3, "night-portrait"

    const/4 v5, 0x6

    invoke-direct {v0, v1, v2, v3, v5}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->NIGHT_PORTRAIT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 84
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const-string v1, "LANDSCAPE"

    const-string v3, "landscape"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v4, v3, v6}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->LANDSCAPE:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 86
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const-string v1, "NIGHT"

    const-string v3, "night"

    const/4 v4, 0x5

    invoke-direct {v0, v1, v6, v3, v4}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->NIGHT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 88
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const-string v1, "SNOW"

    const-string v3, "snow"

    const/16 v6, 0x9

    invoke-direct {v0, v1, v4, v3, v6}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->SNOW:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 90
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const-string v1, "SPORTS"

    const-string v3, "sports"

    const/16 v4, 0xd

    invoke-direct {v0, v1, v5, v3, v4}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->SPORTS:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 92
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const-string v1, "PARTY"

    const/4 v3, 0x7

    const-string v5, "party"

    const/16 v7, 0xe

    invoke-direct {v0, v1, v3, v5, v7}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->PARTY:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 94
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const/16 v1, 0x8

    const-string v5, "beach"

    const-string v8, "BEACH"

    invoke-direct {v0, v8, v1, v5, v1}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->BEACH:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 96
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const-string v1, "FIREWORKS"

    const-string v5, "fireworks"

    const/16 v8, 0xc

    invoke-direct {v0, v1, v6, v5, v8}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->FIREWORKS:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 98
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const-string v1, "action"

    const-string v5, "ACTION"

    const/16 v6, 0xa

    invoke-direct {v0, v5, v6, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->ACTION:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 100
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const-string v1, "theatre"

    const-string v2, "THEATRE"

    const/16 v5, 0xb

    invoke-direct {v0, v2, v5, v1, v3}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->THEATRE:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 102
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const-string v1, "SUNSET"

    const-string v2, "sunset"

    invoke-direct {v0, v1, v8, v2, v6}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->SUNSET:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 104
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const-string v1, "STEADYPHOTO"

    const-string v2, "steadyphoto"

    invoke-direct {v0, v1, v4, v2, v5}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->STEADYPHOTO:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 106
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const-string v1, "CANDLELIGHT"

    const-string v2, "candlelight"

    const/16 v3, 0xf

    invoke-direct {v0, v1, v7, v2, v3}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->CANDLELIGHT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 108
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const-string v1, "document"

    const/16 v2, 0x65

    const-string v4, "DOCUMENT"

    invoke-direct {v0, v4, v3, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->DOCUMENT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 110
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const-string v1, "backlight"

    const/16 v2, 0x66

    const-string v3, "BACKLIGHT"

    const/16 v4, 0x10

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->BACKLIGHT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 112
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const-string v1, "backlight-portrait"

    const/16 v2, 0x67

    const-string v3, "BACKLIGHT_PORTRAIT"

    const/16 v5, 0x11

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->BACKLIGHT_PORTRAIT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 114
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const-string v1, "dark"

    const/16 v2, 0x68

    const-string v3, "DARK"

    const/16 v5, 0x12

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->DARK:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 116
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const-string v1, "baby"

    const/16 v2, 0x69

    const-string v3, "BABY"

    const/16 v5, 0x13

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->BABY:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 118
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const-string v1, "spot-light"

    const/16 v2, 0x6a

    const-string v3, "SPOTLIGHT"

    const/16 v5, 0x14

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->SPOTLIGHT:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 120
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const-string v1, "dish"

    const/16 v2, 0x6b

    const-string v3, "DISH"

    const/16 v5, 0x15

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->DISH:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 122
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    const/16 v1, 0x16

    const-string v2, "barcode"

    const-string v3, "BARCODE"

    invoke-direct {v0, v3, v1, v2, v4}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->BARCODE:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    .line 77
    invoke-static {}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->$values()[Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->$VALUES:[Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 129
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 130
    iput-object p3, p0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->mSceneModeApi1:Ljava/lang/String;

    .line 131
    iput p4, p0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->mSceneModeApi2:I

    return-void
.end method

.method public static getApi1Value(I)Ljava/lang/String;
    .locals 5

    .line 135
    invoke-static {}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->values()[Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 136
    iget v4, v3, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->mSceneModeApi2:I

    if-ne v4, p0, :cond_0

    .line 137
    iget-object p0, v3, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->mSceneModeApi1:Ljava/lang/String;

    return-object p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getApi2Value(Ljava/lang/String;)I
    .locals 5

    .line 144
    invoke-static {}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->values()[Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 145
    iget-object v4, v3, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->mSceneModeApi1:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 146
    iget p0, v3, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->mSceneModeApi2:I

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/16 p0, 0x64

    return p0
.end method

.method public static getSceneMode(I)Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;
    .locals 3

    .line 162
    invoke-static {}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->values()[Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    move-result-object v0

    const/4 v1, 0x0

    .line 163
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 164
    aget-object v2, v0, v1

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->getSceneValue()I

    move-result v2

    if-ne v2, p0, :cond_0

    .line 165
    aget-object p0, v0, v1

    return-object p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private getSceneValue()I
    .locals 0

    .line 158
    iget p0, p0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->mSceneModeApi2:I

    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;
    .locals 1

    .line 77
    const-class v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;
    .locals 1

    .line 77
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->$VALUES:[Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 0

    .line 154
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SceneMode;->mSceneModeApi1:Ljava/lang/String;

    return-object p0
.end method
