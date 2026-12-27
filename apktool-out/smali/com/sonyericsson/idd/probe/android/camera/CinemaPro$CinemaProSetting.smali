.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "CinemaPro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CinemaProSetting"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;,
        Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    }
.end annotation


# static fields
.field public static final AUDIO_LEVEL_FIELD_NUMBER:I = 0x1

.field public static final CAMERA_KEY_FIELD_NUMBER:I = 0x11

.field public static final DESTINATION_TO_SAVE_FIELD_NUMBER:I = 0x14

.field public static final DISP_FIELD_NUMBER:I = 0x22

.field public static final FOCUS_MARKER_FIELD_NUMBER:I = 0x3

.field public static final FOCUS_RANGE_FIELD_NUMBER:I = 0x4

.field public static final FPS_FIELD_NUMBER:I = 0x5

.field public static final FRAME_LINE_FIELD_NUMBER:I = 0x2

.field public static final GRID_LINE_FIELD_NUMBER:I = 0x6

.field public static final HDR_QUALITY_FIELD_NUMBER:I = 0x19

.field public static final HISTOGRAM_FIELD_NUMBER:I = 0x21

.field public static final HORIZONTAL_LEVEL_METER_FIELD_NUMBER:I = 0x7

.field public static final IRIS_FIELD_NUMBER:I = 0x17

.field public static final ISO_FIELD_NUMBER:I = 0x8

.field public static final LENS_FIELD_NUMBER:I = 0x9

.field public static final LOOK_FIELD_NUMBER:I = 0xa

.field public static final METERED_MANUAL_FIELD_NUMBER:I = 0xb

.field public static final MIC_FIELD_NUMBER:I = 0x15

.field public static final PEAKING_COLOR_FIELD_NUMBER:I = 0x1f

.field public static final PEAKING_FIELD_NUMBER:I = 0x1e

.field public static final RECORD_BUTTON_POSITION_FIELD_NUMBER:I = 0x12

.field public static final REMAINING_MEMORY_FIELD_NUMBER:I = 0x16

.field public static final SHUTTER_SPEED_FIELD_NUMBER:I = 0xd

.field public static final TALKBACK_FIELD_NUMBER:I = 0x20

.field public static final TEMPERATURE_FIELD_NUMBER:I = 0x1a

.field public static final TIPS_FIELD_NUMBER:I = 0x18

.field public static final VIDEO_SIZE_FIELD_NUMBER:I = 0xc

.field public static final VIDEO_STABILIZER_FIELD_NUMBER:I = 0xe

.field public static final VOLUME_KEY_FIELD_NUMBER:I = 0x13

.field public static final WHITE_BALANCE_AB_FIELD_NUMBER:I = 0x1c

.field public static final WHITE_BALANCE_FIELD_NUMBER:I = 0xf

.field public static final WHITE_BALANCE_GM_FIELD_NUMBER:I = 0x1d

.field public static final WHITE_BALANCE_MODE_FIELD_NUMBER:I = 0x1b

.field public static final WIND_NOISE_REDUCTION_FIELD_NUMBER:I = 0x10

.field private static final defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;


# instance fields
.field private audioLevel_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

.field private cameraKey_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;

.field private destinationToSave_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;

.field private disp_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

.field private focusMarker_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

.field private focusRange_:Ljava/lang/String;

.field private fps_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;

.field private frameLine_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

.field private gridLine_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

.field private hasAudioLevel:Z

.field private hasCameraKey:Z

.field private hasDestinationToSave:Z

.field private hasDisp:Z

.field private hasFocusMarker:Z

.field private hasFocusRange:Z

.field private hasFps:Z

.field private hasFrameLine:Z

.field private hasGridLine:Z

.field private hasHdrQuality:Z

.field private hasHistogram:Z

.field private hasHorizontalLevelMeter:Z

.field private hasIris:Z

.field private hasIso:Z

.field private hasLens:Z

.field private hasLook:Z

.field private hasMeteredManual:Z

.field private hasMic:Z

.field private hasPeaking:Z

.field private hasPeakingColor:Z

.field private hasRecordButtonPosition:Z

.field private hasRemainingMemory:Z

.field private hasShutterSpeed:Z

.field private hasTalkback:Z

.field private hasTemperature:Z

.field private hasTips:Z

.field private hasVideoSize:Z

.field private hasVideoStabilizer:Z

.field private hasVolumeKey:Z

.field private hasWhiteBalance:Z

.field private hasWhiteBalanceAb:Z

.field private hasWhiteBalanceGm:Z

.field private hasWhiteBalanceMode:Z

.field private hasWindNoiseReduction:Z

.field private hdrQuality_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;

.field private histogram_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

.field private horizontalLevelMeter_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

.field private iris_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

.field private iso_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

.field private lens_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

.field private look_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;

.field private memoizedSerializedSize:I

.field private meteredManual_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

.field private mic_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

.field private peakingColor_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

.field private peaking_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

.field private recordButtonPosition_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

.field private remainingMemory_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;

.field private shutterSpeed_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

.field private talkback_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

.field private temperature_:I

.field private tips_:Ljava/lang/String;

.field private videoSize_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;

.field private videoStabilizer_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

.field private volumeKey_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

.field private whiteBalanceAb_:Ljava/lang/String;

.field private whiteBalanceGm_:Ljava/lang/String;

.field private whiteBalanceMode_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;

.field private whiteBalance_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

.field private windNoiseReduction_:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fputaudioLevel_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->audioLevel_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputcameraKey_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->cameraKey_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputdestinationToSave_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->destinationToSave_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputdisp_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->disp_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputfocusMarker_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->focusMarker_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputfocusRange_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->focusRange_:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputfps_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->fps_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputframeLine_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->frameLine_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputgridLine_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->gridLine_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasAudioLevel(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasAudioLevel:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasCameraKey(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasCameraKey:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasDestinationToSave(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasDestinationToSave:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasDisp(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasDisp:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasFocusMarker(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFocusMarker:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasFocusRange(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFocusRange:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasFps(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFps:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasFrameLine(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFrameLine:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasGridLine(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasGridLine:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasHdrQuality(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasHdrQuality:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasHistogram(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasHistogram:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasHorizontalLevelMeter(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasHorizontalLevelMeter:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasIris(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasIris:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasIso(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasIso:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasLens(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasLens:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasLook(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasLook:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasMeteredManual(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasMeteredManual:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasMic(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasMic:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasPeaking(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasPeaking:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasPeakingColor(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasPeakingColor:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasRecordButtonPosition(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasRecordButtonPosition:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasRemainingMemory(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasRemainingMemory:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasShutterSpeed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasShutterSpeed:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasTalkback(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasTalkback:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasTemperature(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasTemperature:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasTips(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasTips:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasVideoSize(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasVideoSize:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasVideoStabilizer(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasVideoStabilizer:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasVolumeKey(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasVolumeKey:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasWhiteBalance(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalance:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasWhiteBalanceAb(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalanceAb:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasWhiteBalanceGm(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalanceGm:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasWhiteBalanceMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalanceMode:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhasWindNoiseReduction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWindNoiseReduction:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhdrQuality_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hdrQuality_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhistogram_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->histogram_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhorizontalLevelMeter_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->horizontalLevelMeter_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputiris_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->iris_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputiso_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->iso_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlens_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->lens_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlook_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->look_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmeteredManual_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->meteredManual_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmic_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->mic_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpeakingColor_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->peakingColor_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpeaking_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->peaking_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputrecordButtonPosition_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->recordButtonPosition_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputremainingMemory_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->remainingMemory_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputshutterSpeed_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->shutterSpeed_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputtalkback_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->talkback_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputtemperature_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;I)V
    .locals 0

    iput p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->temperature_:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputtips_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->tips_:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputvideoSize_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->videoSize_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputvideoStabilizer_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->videoStabilizer_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputvolumeKey_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->volumeKey_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwhiteBalanceAb_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->whiteBalanceAb_:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwhiteBalanceGm_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->whiteBalanceGm_:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwhiteBalanceMode_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->whiteBalanceMode_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwhiteBalance_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->whiteBalance_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwindNoiseReduction_(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->windNoiseReduction_:Ljava/lang/String;

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 3013
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;-><init>(Z)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    .line 3014
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro;->internalForceInit()V

    .line 3015
    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->initFields()V

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 305
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 1284
    const-string v0, ""

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->focusRange_:Ljava/lang/String;

    .line 1368
    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->windNoiseReduction_:Ljava/lang/String;

    .line 1424
    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->tips_:Ljava/lang/String;

    const/4 v1, 0x0

    .line 1438
    iput v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->temperature_:I

    .line 1452
    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->whiteBalanceAb_:Ljava/lang/String;

    .line 1459
    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->whiteBalanceGm_:Ljava/lang/String;

    const/4 v0, -0x1

    .line 1639
    iput v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->memoizedSerializedSize:I

    .line 306
    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->initFields()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;-><init>()V

    return-void
.end method

.method private constructor <init>(Z)V
    .locals 1

    .line 308
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 1284
    const-string p1, ""

    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->focusRange_:Ljava/lang/String;

    .line 1368
    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->windNoiseReduction_:Ljava/lang/String;

    .line 1424
    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->tips_:Ljava/lang/String;

    const/4 v0, 0x0

    .line 1438
    iput v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->temperature_:I

    .line 1452
    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->whiteBalanceAb_:Ljava/lang/String;

    .line 1459
    iput-object p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->whiteBalanceGm_:Ljava/lang/String;

    const/4 p1, -0x1

    .line 1639
    iput p1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->memoizedSerializedSize:I

    return-void
.end method

.method public static getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 1

    .line 312
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    return-object v0
.end method

.method private initFields()V
    .locals 1

    .line 1499
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;->LEVEL_0:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->audioLevel_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    .line 1500
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->_2_39_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->frameLine_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    .line 1501
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->focusMarker_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    .line 1502
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;->FPS_24:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->fps_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;

    .line 1503
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->gridLine_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    .line 1504
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->horizontalLevelMeter_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    .line 1505
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_AUTO:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->iso_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    .line 1506
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->lens_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    .line 1507
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;->LOOK_01:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->look_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;

    .line 1508
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->meteredManual_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    .line 1509
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;->_3840_1644:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->videoSize_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;

    .line 1510
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->SHUTTERSPEED_AUTO:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->shutterSpeed_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    .line 1511
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->videoStabilizer_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    .line 1512
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->CUSTOM:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->whiteBalance_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    .line 1513
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;->CAMERAKEY_RECORDING:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->cameraKey_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;

    .line 1514
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->LOWER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->recordButtonPosition_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    .line 1515
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->VOLUMEKEY_RECORDING:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->volumeKey_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    .line 1516
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;->EMMC:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->destinationToSave_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;

    .line 1517
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->INTERNAL:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->mic_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    .line 1518
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;->FILE_SIZE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->remainingMemory_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;

    .line 1519
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;->F_1_6:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->iris_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    .line 1520
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;->HIGH:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hdrQuality_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;

    .line 1521
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;->PRESET:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->whiteBalanceMode_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;

    .line 1522
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->peaking_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    .line 1523
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->WHITE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->peakingColor_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    .line 1524
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->talkback_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    .line 1525
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->histogram_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    .line 1526
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->disp_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    return-void
.end method

.method public static newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 1

    .line 1852
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->-$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object v0

    return-object v0
.end method

.method public static newBuilder(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 1

    .line 1855
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object p0

    return-object p0
.end method

.method public static parseDelimitedFrom(Ljava/io/InputStream;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1821
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object v0

    .line 1822
    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->mergeDelimitedFrom(Ljava/io/InputStream;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 1823
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parseDelimitedFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1832
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object v0

    .line 1833
    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->mergeDelimitedFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 1834
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/ByteString;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1788
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->mergeFrom(Lcom/google/protobuf/ByteString;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1794
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->mergeFrom(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1795
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/CodedInputStream;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1842
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1848
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object p0

    .line 1849
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Ljava/io/InputStream;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1810
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->mergeFrom(Ljava/io/InputStream;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1816
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->mergeFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1817
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom([B)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1799
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->mergeFrom([B)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0
.end method

.method public static parseFrom([BLcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1805
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->mergeFrom([BLcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    .line 1806
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->-$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getAudioLevel()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;
    .locals 0

    .line 1265
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->audioLevel_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    return-object p0
.end method

.method public getCameraKey()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;
    .locals 0

    .line 1377
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->cameraKey_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 302
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 0

    .line 316
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->defaultInstance:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    return-object p0
.end method

.method public getDestinationToSave()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;
    .locals 0

    .line 1398
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->destinationToSave_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;

    return-object p0
.end method

.method public getDisp()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;
    .locals 0

    .line 1496
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->disp_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    return-object p0
.end method

.method public getFocusMarker()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;
    .locals 0

    .line 1279
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->focusMarker_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    return-object p0
.end method

.method public getFocusRange()Ljava/lang/String;
    .locals 0

    .line 1286
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->focusRange_:Ljava/lang/String;

    return-object p0
.end method

.method public getFps()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;
    .locals 0

    .line 1293
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->fps_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;

    return-object p0
.end method

.method public getFrameLine()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;
    .locals 0

    .line 1272
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->frameLine_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    return-object p0
.end method

.method public getGridLine()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;
    .locals 0

    .line 1300
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->gridLine_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    return-object p0
.end method

.method public getHdrQuality()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;
    .locals 0

    .line 1433
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hdrQuality_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;

    return-object p0
.end method

.method public getHistogram()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;
    .locals 0

    .line 1489
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->histogram_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    return-object p0
.end method

.method public getHorizontalLevelMeter()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;
    .locals 0

    .line 1307
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->horizontalLevelMeter_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    return-object p0
.end method

.method public getIris()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;
    .locals 0

    .line 1419
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->iris_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    return-object p0
.end method

.method public getIso()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;
    .locals 0

    .line 1314
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->iso_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0
.end method

.method public getLens()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;
    .locals 0

    .line 1321
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->lens_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    return-object p0
.end method

.method public getLook()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;
    .locals 0

    .line 1328
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->look_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;

    return-object p0
.end method

.method public getMeteredManual()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;
    .locals 0

    .line 1335
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->meteredManual_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    return-object p0
.end method

.method public getMic()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;
    .locals 0

    .line 1405
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->mic_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    return-object p0
.end method

.method public getPeaking()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;
    .locals 0

    .line 1468
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->peaking_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    return-object p0
.end method

.method public getPeakingColor()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;
    .locals 0

    .line 1475
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->peakingColor_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    return-object p0
.end method

.method public getRecordButtonPosition()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;
    .locals 0

    .line 1384
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->recordButtonPosition_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    return-object p0
.end method

.method public getRemainingMemory()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;
    .locals 0

    .line 1412
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->remainingMemory_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;

    return-object p0
.end method

.method public getSerializedSize()I
    .locals 3

    .line 1641
    iget v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->memoizedSerializedSize:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    return v0

    .line 1645
    :cond_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasAudioLevel()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1647
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getAudioLevel()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;->getNumber()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1649
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFrameLine()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1651
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getFrameLine()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->getNumber()I

    move-result v1

    const/4 v2, 0x2

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1653
    :cond_2
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFocusMarker()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1655
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getFocusMarker()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->getNumber()I

    move-result v1

    const/4 v2, 0x3

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1657
    :cond_3
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFocusRange()Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, 0x4

    .line 1659
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getFocusRange()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/google/protobuf/CodedOutputStream;->computeStringSize(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    .line 1661
    :cond_4
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFps()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1663
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getFps()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;->getNumber()I

    move-result v1

    const/4 v2, 0x5

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1665
    :cond_5
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasGridLine()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 1667
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getGridLine()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->getNumber()I

    move-result v1

    const/4 v2, 0x6

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1669
    :cond_6
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasHorizontalLevelMeter()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 1671
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getHorizontalLevelMeter()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->getNumber()I

    move-result v1

    const/4 v2, 0x7

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1673
    :cond_7
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasIso()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 1675
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getIso()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->getNumber()I

    move-result v1

    const/16 v2, 0x8

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1677
    :cond_8
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasLens()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 1679
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getLens()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->getNumber()I

    move-result v1

    const/16 v2, 0x9

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1681
    :cond_9
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasLook()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 1683
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getLook()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;->getNumber()I

    move-result v1

    const/16 v2, 0xa

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1685
    :cond_a
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasMeteredManual()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 1687
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getMeteredManual()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->getNumber()I

    move-result v1

    const/16 v2, 0xb

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1689
    :cond_b
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasVideoSize()Z

    move-result v1

    if-eqz v1, :cond_c

    .line 1691
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getVideoSize()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;->getNumber()I

    move-result v1

    const/16 v2, 0xc

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1693
    :cond_c
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasShutterSpeed()Z

    move-result v1

    if-eqz v1, :cond_d

    .line 1695
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getShutterSpeed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->getNumber()I

    move-result v1

    const/16 v2, 0xd

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1697
    :cond_d
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasVideoStabilizer()Z

    move-result v1

    if-eqz v1, :cond_e

    .line 1699
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getVideoStabilizer()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->getNumber()I

    move-result v1

    const/16 v2, 0xe

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1701
    :cond_e
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalance()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 1703
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWhiteBalance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->getNumber()I

    move-result v1

    const/16 v2, 0xf

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1705
    :cond_f
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWindNoiseReduction()Z

    move-result v1

    if-eqz v1, :cond_10

    const/16 v1, 0x10

    .line 1707
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWindNoiseReduction()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/google/protobuf/CodedOutputStream;->computeStringSize(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    .line 1709
    :cond_10
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasCameraKey()Z

    move-result v1

    if-eqz v1, :cond_11

    .line 1711
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getCameraKey()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;->getNumber()I

    move-result v1

    const/16 v2, 0x11

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1713
    :cond_11
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasRecordButtonPosition()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 1715
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getRecordButtonPosition()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->getNumber()I

    move-result v1

    const/16 v2, 0x12

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1717
    :cond_12
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasVolumeKey()Z

    move-result v1

    if-eqz v1, :cond_13

    .line 1719
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getVolumeKey()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->getNumber()I

    move-result v1

    const/16 v2, 0x13

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1721
    :cond_13
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasDestinationToSave()Z

    move-result v1

    if-eqz v1, :cond_14

    .line 1723
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDestinationToSave()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;->getNumber()I

    move-result v1

    const/16 v2, 0x14

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1725
    :cond_14
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasMic()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 1727
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getMic()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->getNumber()I

    move-result v1

    const/16 v2, 0x15

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1729
    :cond_15
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasRemainingMemory()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 1731
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getRemainingMemory()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;->getNumber()I

    move-result v1

    const/16 v2, 0x16

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1733
    :cond_16
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasIris()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 1735
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getIris()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;->getNumber()I

    move-result v1

    const/16 v2, 0x17

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1737
    :cond_17
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasTips()Z

    move-result v1

    if-eqz v1, :cond_18

    const/16 v1, 0x18

    .line 1739
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getTips()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/google/protobuf/CodedOutputStream;->computeStringSize(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    .line 1741
    :cond_18
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasHdrQuality()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 1743
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getHdrQuality()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;->getNumber()I

    move-result v1

    const/16 v2, 0x19

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1745
    :cond_19
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasTemperature()Z

    move-result v1

    if-eqz v1, :cond_1a

    const/16 v1, 0x1a

    .line 1747
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getTemperature()I

    move-result v2

    invoke-static {v1, v2}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1749
    :cond_1a
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalanceMode()Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 1751
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWhiteBalanceMode()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;->getNumber()I

    move-result v1

    const/16 v2, 0x1b

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1753
    :cond_1b
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalanceAb()Z

    move-result v1

    if-eqz v1, :cond_1c

    const/16 v1, 0x1c

    .line 1755
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWhiteBalanceAb()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/google/protobuf/CodedOutputStream;->computeStringSize(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    .line 1757
    :cond_1c
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalanceGm()Z

    move-result v1

    if-eqz v1, :cond_1d

    const/16 v1, 0x1d

    .line 1759
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWhiteBalanceGm()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/google/protobuf/CodedOutputStream;->computeStringSize(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    .line 1761
    :cond_1d
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasPeaking()Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 1763
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getPeaking()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->getNumber()I

    move-result v1

    const/16 v2, 0x1e

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1765
    :cond_1e
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasPeakingColor()Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 1767
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getPeakingColor()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->getNumber()I

    move-result v1

    const/16 v2, 0x1f

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1769
    :cond_1f
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasTalkback()Z

    move-result v1

    if-eqz v1, :cond_20

    .line 1771
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getTalkback()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->getNumber()I

    move-result v1

    const/16 v2, 0x20

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1773
    :cond_20
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasHistogram()Z

    move-result v1

    if-eqz v1, :cond_21

    .line 1775
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getHistogram()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->getNumber()I

    move-result v1

    const/16 v2, 0x21

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1777
    :cond_21
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasDisp()Z

    move-result v1

    if-eqz v1, :cond_22

    .line 1779
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDisp()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->getNumber()I

    move-result v1

    const/16 v2, 0x22

    invoke-static {v2, v1}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 1781
    :cond_22
    iput v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->memoizedSerializedSize:I

    return v0
.end method

.method public getShutterSpeed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;
    .locals 0

    .line 1349
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->shutterSpeed_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0
.end method

.method public getTalkback()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;
    .locals 0

    .line 1482
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->talkback_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    return-object p0
.end method

.method public getTemperature()I
    .locals 0

    .line 1440
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->temperature_:I

    return p0
.end method

.method public getTips()Ljava/lang/String;
    .locals 0

    .line 1426
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->tips_:Ljava/lang/String;

    return-object p0
.end method

.method public getVideoSize()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;
    .locals 0

    .line 1342
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->videoSize_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;

    return-object p0
.end method

.method public getVideoStabilizer()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;
    .locals 0

    .line 1356
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->videoStabilizer_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    return-object p0
.end method

.method public getVolumeKey()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;
    .locals 0

    .line 1391
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->volumeKey_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    return-object p0
.end method

.method public getWhiteBalance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;
    .locals 0

    .line 1363
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->whiteBalance_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0
.end method

.method public getWhiteBalanceAb()Ljava/lang/String;
    .locals 0

    .line 1454
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->whiteBalanceAb_:Ljava/lang/String;

    return-object p0
.end method

.method public getWhiteBalanceGm()Ljava/lang/String;
    .locals 0

    .line 1461
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->whiteBalanceGm_:Ljava/lang/String;

    return-object p0
.end method

.method public getWhiteBalanceMode()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;
    .locals 0

    .line 1447
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->whiteBalanceMode_:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;

    return-object p0
.end method

.method public getWindNoiseReduction()Ljava/lang/String;
    .locals 0

    .line 1370
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->windNoiseReduction_:Ljava/lang/String;

    return-object p0
.end method

.method public hasAudioLevel()Z
    .locals 0

    .line 1264
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasAudioLevel:Z

    return p0
.end method

.method public hasCameraKey()Z
    .locals 0

    .line 1376
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasCameraKey:Z

    return p0
.end method

.method public hasDestinationToSave()Z
    .locals 0

    .line 1397
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasDestinationToSave:Z

    return p0
.end method

.method public hasDisp()Z
    .locals 0

    .line 1495
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasDisp:Z

    return p0
.end method

.method public hasFocusMarker()Z
    .locals 0

    .line 1278
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFocusMarker:Z

    return p0
.end method

.method public hasFocusRange()Z
    .locals 0

    .line 1285
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFocusRange:Z

    return p0
.end method

.method public hasFps()Z
    .locals 0

    .line 1292
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFps:Z

    return p0
.end method

.method public hasFrameLine()Z
    .locals 0

    .line 1271
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFrameLine:Z

    return p0
.end method

.method public hasGridLine()Z
    .locals 0

    .line 1299
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasGridLine:Z

    return p0
.end method

.method public hasHdrQuality()Z
    .locals 0

    .line 1432
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasHdrQuality:Z

    return p0
.end method

.method public hasHistogram()Z
    .locals 0

    .line 1488
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasHistogram:Z

    return p0
.end method

.method public hasHorizontalLevelMeter()Z
    .locals 0

    .line 1306
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasHorizontalLevelMeter:Z

    return p0
.end method

.method public hasIris()Z
    .locals 0

    .line 1418
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasIris:Z

    return p0
.end method

.method public hasIso()Z
    .locals 0

    .line 1313
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasIso:Z

    return p0
.end method

.method public hasLens()Z
    .locals 0

    .line 1320
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasLens:Z

    return p0
.end method

.method public hasLook()Z
    .locals 0

    .line 1327
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasLook:Z

    return p0
.end method

.method public hasMeteredManual()Z
    .locals 0

    .line 1334
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasMeteredManual:Z

    return p0
.end method

.method public hasMic()Z
    .locals 0

    .line 1404
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasMic:Z

    return p0
.end method

.method public hasPeaking()Z
    .locals 0

    .line 1467
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasPeaking:Z

    return p0
.end method

.method public hasPeakingColor()Z
    .locals 0

    .line 1474
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasPeakingColor:Z

    return p0
.end method

.method public hasRecordButtonPosition()Z
    .locals 0

    .line 1383
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasRecordButtonPosition:Z

    return p0
.end method

.method public hasRemainingMemory()Z
    .locals 0

    .line 1411
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasRemainingMemory:Z

    return p0
.end method

.method public hasShutterSpeed()Z
    .locals 0

    .line 1348
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasShutterSpeed:Z

    return p0
.end method

.method public hasTalkback()Z
    .locals 0

    .line 1481
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasTalkback:Z

    return p0
.end method

.method public hasTemperature()Z
    .locals 0

    .line 1439
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasTemperature:Z

    return p0
.end method

.method public hasTips()Z
    .locals 0

    .line 1425
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasTips:Z

    return p0
.end method

.method public hasVideoSize()Z
    .locals 0

    .line 1341
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasVideoSize:Z

    return p0
.end method

.method public hasVideoStabilizer()Z
    .locals 0

    .line 1355
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasVideoStabilizer:Z

    return p0
.end method

.method public hasVolumeKey()Z
    .locals 0

    .line 1390
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasVolumeKey:Z

    return p0
.end method

.method public hasWhiteBalance()Z
    .locals 0

    .line 1362
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalance:Z

    return p0
.end method

.method public hasWhiteBalanceAb()Z
    .locals 0

    .line 1453
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalanceAb:Z

    return p0
.end method

.method public hasWhiteBalanceGm()Z
    .locals 0

    .line 1460
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalanceGm:Z

    return p0
.end method

.method public hasWhiteBalanceMode()Z
    .locals 0

    .line 1446
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalanceMode:Z

    return p0
.end method

.method public hasWindNoiseReduction()Z
    .locals 0

    .line 1369
    iget-boolean p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWindNoiseReduction:Z

    return p0
.end method

.method public final isInitialized()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic newBuilderForType()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 302
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilderForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object p0

    return-object p0
.end method

.method public newBuilderForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 0

    .line 1853
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic toBuilder()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 302
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->toBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object p0

    return-object p0
.end method

.method public toBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;
    .locals 0

    .line 1857
    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilder(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object p0

    return-object p0
.end method

.method public writeTo(Lcom/google/protobuf/CodedOutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1534
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getSerializedSize()I

    .line 1535
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasAudioLevel()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1536
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getAudioLevel()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;->getNumber()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1538
    :cond_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFrameLine()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1539
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getFrameLine()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->getNumber()I

    move-result v0

    const/4 v1, 0x2

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1541
    :cond_1
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFocusMarker()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1542
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getFocusMarker()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->getNumber()I

    move-result v0

    const/4 v1, 0x3

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1544
    :cond_2
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFocusRange()Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x4

    .line 1545
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getFocusRange()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/google/protobuf/CodedOutputStream;->writeString(ILjava/lang/String;)V

    .line 1547
    :cond_3
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasFps()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1548
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getFps()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;->getNumber()I

    move-result v0

    const/4 v1, 0x5

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1550
    :cond_4
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasGridLine()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1551
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getGridLine()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->getNumber()I

    move-result v0

    const/4 v1, 0x6

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1553
    :cond_5
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasHorizontalLevelMeter()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1554
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getHorizontalLevelMeter()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->getNumber()I

    move-result v0

    const/4 v1, 0x7

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1556
    :cond_6
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasIso()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1557
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getIso()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->getNumber()I

    move-result v0

    const/16 v1, 0x8

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1559
    :cond_7
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasLens()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1560
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getLens()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->getNumber()I

    move-result v0

    const/16 v1, 0x9

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1562
    :cond_8
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasLook()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1563
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getLook()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;->getNumber()I

    move-result v0

    const/16 v1, 0xa

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1565
    :cond_9
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasMeteredManual()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1566
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getMeteredManual()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->getNumber()I

    move-result v0

    const/16 v1, 0xb

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1568
    :cond_a
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasVideoSize()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1569
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getVideoSize()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;->getNumber()I

    move-result v0

    const/16 v1, 0xc

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1571
    :cond_b
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasShutterSpeed()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1572
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getShutterSpeed()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->getNumber()I

    move-result v0

    const/16 v1, 0xd

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1574
    :cond_c
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasVideoStabilizer()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1575
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getVideoStabilizer()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->getNumber()I

    move-result v0

    const/16 v1, 0xe

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1577
    :cond_d
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalance()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1578
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWhiteBalance()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->getNumber()I

    move-result v0

    const/16 v1, 0xf

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1580
    :cond_e
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWindNoiseReduction()Z

    move-result v0

    if-eqz v0, :cond_f

    const/16 v0, 0x10

    .line 1581
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWindNoiseReduction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/google/protobuf/CodedOutputStream;->writeString(ILjava/lang/String;)V

    .line 1583
    :cond_f
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasCameraKey()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 1584
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getCameraKey()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;->getNumber()I

    move-result v0

    const/16 v1, 0x11

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1586
    :cond_10
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasRecordButtonPosition()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 1587
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getRecordButtonPosition()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->getNumber()I

    move-result v0

    const/16 v1, 0x12

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1589
    :cond_11
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasVolumeKey()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 1590
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getVolumeKey()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->getNumber()I

    move-result v0

    const/16 v1, 0x13

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1592
    :cond_12
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasDestinationToSave()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 1593
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDestinationToSave()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;->getNumber()I

    move-result v0

    const/16 v1, 0x14

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1595
    :cond_13
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasMic()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1596
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getMic()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->getNumber()I

    move-result v0

    const/16 v1, 0x15

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1598
    :cond_14
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasRemainingMemory()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 1599
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getRemainingMemory()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;->getNumber()I

    move-result v0

    const/16 v1, 0x16

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1601
    :cond_15
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasIris()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 1602
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getIris()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;->getNumber()I

    move-result v0

    const/16 v1, 0x17

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1604
    :cond_16
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasTips()Z

    move-result v0

    if-eqz v0, :cond_17

    const/16 v0, 0x18

    .line 1605
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getTips()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/google/protobuf/CodedOutputStream;->writeString(ILjava/lang/String;)V

    .line 1607
    :cond_17
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasHdrQuality()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 1608
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getHdrQuality()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;->getNumber()I

    move-result v0

    const/16 v1, 0x19

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1610
    :cond_18
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasTemperature()Z

    move-result v0

    if-eqz v0, :cond_19

    const/16 v0, 0x1a

    .line 1611
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getTemperature()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/google/protobuf/CodedOutputStream;->writeUInt32(II)V

    .line 1613
    :cond_19
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalanceMode()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 1614
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWhiteBalanceMode()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;->getNumber()I

    move-result v0

    const/16 v1, 0x1b

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1616
    :cond_1a
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalanceAb()Z

    move-result v0

    if-eqz v0, :cond_1b

    const/16 v0, 0x1c

    .line 1617
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWhiteBalanceAb()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/google/protobuf/CodedOutputStream;->writeString(ILjava/lang/String;)V

    .line 1619
    :cond_1b
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasWhiteBalanceGm()Z

    move-result v0

    if-eqz v0, :cond_1c

    const/16 v0, 0x1d

    .line 1620
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getWhiteBalanceGm()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/google/protobuf/CodedOutputStream;->writeString(ILjava/lang/String;)V

    .line 1622
    :cond_1c
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasPeaking()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 1623
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getPeaking()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->getNumber()I

    move-result v0

    const/16 v1, 0x1e

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1625
    :cond_1d
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasPeakingColor()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 1626
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getPeakingColor()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->getNumber()I

    move-result v0

    const/16 v1, 0x1f

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1628
    :cond_1e
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasTalkback()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 1629
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getTalkback()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->getNumber()I

    move-result v0

    const/16 v1, 0x20

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1631
    :cond_1f
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasHistogram()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 1632
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getHistogram()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->getNumber()I

    move-result v0

    const/16 v1, 0x21

    invoke-virtual {p1, v1, v0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    .line 1634
    :cond_20
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->hasDisp()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 1635
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->getDisp()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->getNumber()I

    move-result p0

    const/16 v0, 0x22

    invoke-virtual {p1, v0, p0}, Lcom/google/protobuf/CodedOutputStream;->writeEnum(II)V

    :cond_21
    return-void
.end method
