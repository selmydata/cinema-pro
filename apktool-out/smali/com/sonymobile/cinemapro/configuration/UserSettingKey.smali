.class public final enum Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
.super Ljava/lang/Enum;
.source "UserSettingKey.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/UserSettingKey;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum AWB_LOCK:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum FOCUS_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum HISTOGRAM:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum IRIS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum ISO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum LOOK:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum METERED_MANUAL:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum PEAKING:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum PEAKING_COLOR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum SHUTTER_SPEED:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final TAG:Ljava/lang/String; = "UserSettingKey"

.field public static final enum VIDEO_CODEC:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum VIDEO_HDR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum VIDEO_MFHDR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum VIDEO_STABILIZER:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum WB_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

.field public static final enum ZOOM_RATIO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;


# instance fields
.field private final mCategory:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

.field private final mIsCommon:Z

.field private mIsSaved:Z

.field private mSelectability:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

.field private final mTitleTextId:I


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 23

    .line 17
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ISO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_HDR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v5, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_MFHDR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_STABILIZER:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v7, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v8, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WB_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v9, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->AWB_LOCK:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v10, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_CODEC:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v11, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->SHUTTER_SPEED:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v12, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v13, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v14, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v15, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->HISTOGRAM:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v16, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v17, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LOOK:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v18, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->METERED_MANUAL:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v19, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->IRIS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v20, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ZOOM_RATIO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->PEAKING:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v22, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->PEAKING_COLOR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    filled-new-array/range {v0 .. v22}, [Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 15

    .line 18
    new-instance v7, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v5, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const/4 v6, -0x1

    const-string v1, "CAPTURING_MODE"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v7, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 23
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v13, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const/4 v14, -0x1

    const-string v9, "FOCUS_MODE"

    const/4 v10, 0x1

    const/4 v11, 0x1

    const/4 v12, 0x0

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 28
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const/4 v7, -0x1

    const-string v2, "ISO"

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ISO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 33
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v13, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const-string v9, "VIDEO_SIZE"

    const/4 v10, 0x3

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 38
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const-string v2, "VIDEO_HDR"

    const/4 v3, 0x4

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_HDR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 43
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v13, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const-string v9, "VIDEO_MFHDR"

    const/4 v10, 0x5

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_MFHDR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 48
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const-string v2, "VIDEO_STABILIZER"

    const/4 v3, 0x6

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_STABILIZER:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 53
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v13, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const-string v9, "WHITE_BALANCE"

    const/4 v10, 0x7

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 58
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const-string v2, "WB_MODE"

    const/16 v3, 0x8

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WB_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 63
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v13, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const-string v9, "AWB_LOCK"

    const/16 v10, 0x9

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->AWB_LOCK:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 68
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const-string v2, "VIDEO_CODEC"

    const/16 v3, 0xa

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_CODEC:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 73
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v13, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const-string v9, "SHUTTER_SPEED"

    const/16 v10, 0xb

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->SHUTTER_SPEED:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 78
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const/4 v7, 0x0

    const-string v2, "FOCUS_RANGE"

    const/16 v3, 0xc

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 83
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v13, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const-string v9, "CAPTURE_FPS"

    const/16 v10, 0xd

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 88
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const/4 v7, -0x1

    const-string v2, "FPS"

    const/16 v3, 0xe

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 93
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v13, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const-string v9, "HISTOGRAM"

    const/16 v10, 0xf

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->HISTOGRAM:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 98
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->COMMON:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const-string v2, "LENS"

    const/16 v3, 0x10

    const/4 v5, 0x1

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 103
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v13, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const-string v9, "LOOK"

    const/16 v10, 0x11

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LOOK:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 108
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const-string v2, "METERED_MANUAL"

    const/16 v3, 0x12

    const/4 v5, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->METERED_MANUAL:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 113
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v13, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const-string v9, "IRIS"

    const/16 v10, 0x13

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->IRIS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 118
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const-string v2, "ZOOM_RATIO"

    const/16 v3, 0x14

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ZOOM_RATIO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 123
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v13, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const-string v9, "PEAKING"

    const/16 v10, 0x15

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->PEAKING:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 128
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const-string v2, "PEAKING_COLOR"

    const/16 v3, 0x16

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;-><init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->PEAKING_COLOR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 17
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->$values()[Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IZZLcom/sonymobile/cinemapro/configuration/ParameterCategory;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ",
            "Lcom/sonymobile/cinemapro/configuration/ParameterCategory;",
            "I)V"
        }
    .end annotation

    .line 151
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 152
    iput-boolean p3, p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->mIsSaved:Z

    .line 153
    iput-boolean p4, p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->mIsCommon:Z

    .line 154
    iput-object p5, p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->mCategory:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    .line 155
    iput p6, p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->mTitleTextId:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 1

    .line 17
    const-class v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 1

    .line 17
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    return-object v0
.end method


# virtual methods
.method public getCategory()Lcom/sonymobile/cinemapro/configuration/ParameterCategory;
    .locals 0

    .line 186
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->mCategory:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    return-object p0
.end method

.method public getSelectability()Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;
    .locals 0

    .line 199
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->mSelectability:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    return-object p0
.end method

.method public getTitleTextId()I
    .locals 0

    .line 191
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->mTitleTextId:I

    return p0
.end method

.method public isCommon()Z
    .locals 0

    .line 182
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->mIsCommon:Z

    return p0
.end method

.method public isInvalid()Z
    .locals 1

    .line 217
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->getSelectability()Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->INVALID:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isSaved()Z
    .locals 0

    .line 164
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->mIsSaved:Z

    return p0
.end method

.method public isSelectable()Z
    .locals 1

    .line 208
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->getSelectability()Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->SELECTABLE:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public setSaved(Z)V
    .locals 0

    .line 173
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->mIsSaved:Z

    return-void
.end method

.method public setSelectability(Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;)V
    .locals 0

    .line 195
    iput-object p1, p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->mSelectability:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    return-void
.end method
