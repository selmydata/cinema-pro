.class public final Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;
.super Ljava/lang/Object;
.source "MrCameraSettings.kt"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u008c\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008e\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\u0008\u0004\u0008\u0086\u0008\u0018\u0000 \u0092\u00012\u00020\u0001:\u0002\u0092\u0001B\u00e9\u0001\u0012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\t\u0012\n\u0008\u0002\u0010\n\u001a\u0004\u0018\u00010\u000b\u0012\n\u0008\u0002\u0010\u000c\u001a\u0004\u0018\u00010\r\u0012\n\u0008\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000f\u0012\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0011\u0012\n\u0008\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u0013\u0012\n\u0008\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u0015\u0012\n\u0008\u0002\u0010\u0016\u001a\u0004\u0018\u00010\u0017\u0012\n\u0008\u0002\u0010\u0018\u001a\u0004\u0018\u00010\u0019\u0012\n\u0008\u0002\u0010\u001a\u001a\u0004\u0018\u00010\u001b\u0012\n\u0008\u0002\u0010\u001c\u001a\u0004\u0018\u00010\u001d\u0012\n\u0008\u0002\u0010\u001e\u001a\u0004\u0018\u00010\u001f\u0012\n\u0008\u0002\u0010 \u001a\u0004\u0018\u00010!\u0012\n\u0008\u0002\u0010\"\u001a\u0004\u0018\u00010#\u0012\n\u0008\u0002\u0010$\u001a\u0004\u0018\u00010%\u0012\n\u0008\u0002\u0010&\u001a\u0004\u0018\u00010\'\u00a2\u0006\u0002\u0010(J\u0006\u0010v\u001a\u00020\u0000J\u000b\u0010w\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0010\u0010x\u001a\u0004\u0018\u00010\u0015H\u00c6\u0003\u00a2\u0006\u0002\u0010.J\u000b\u0010y\u001a\u0004\u0018\u00010\u0017H\u00c6\u0003J\u000b\u0010z\u001a\u0004\u0018\u00010\u0019H\u00c6\u0003J\u000b\u0010{\u001a\u0004\u0018\u00010\u001bH\u00c6\u0003J\u000b\u0010|\u001a\u0004\u0018\u00010\u001dH\u00c6\u0003J\u000b\u0010}\u001a\u0004\u0018\u00010\u001fH\u00c6\u0003J\u000b\u0010~\u001a\u0004\u0018\u00010!H\u00c6\u0003J\u000b\u0010\u007f\u001a\u0004\u0018\u00010#H\u00c6\u0003J\u000c\u0010\u0080\u0001\u001a\u0004\u0018\u00010%H\u00c6\u0003J\u000c\u0010\u0081\u0001\u001a\u0004\u0018\u00010\'H\u00c6\u0003J\u000c\u0010\u0082\u0001\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000c\u0010\u0083\u0001\u001a\u0004\u0018\u00010\u0007H\u00c6\u0003J\u000c\u0010\u0084\u0001\u001a\u0004\u0018\u00010\tH\u00c6\u0003J\u000c\u0010\u0085\u0001\u001a\u0004\u0018\u00010\u000bH\u00c6\u0003J\u000c\u0010\u0086\u0001\u001a\u0004\u0018\u00010\rH\u00c6\u0003J\u000c\u0010\u0087\u0001\u001a\u0004\u0018\u00010\u000fH\u00c6\u0003J\u000c\u0010\u0088\u0001\u001a\u0004\u0018\u00010\u0011H\u00c6\u0003J\u000c\u0010\u0089\u0001\u001a\u0004\u0018\u00010\u0013H\u00c6\u0003J\u00f4\u0001\u0010\u008a\u0001\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00072\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\t2\n\u0008\u0002\u0010\n\u001a\u0004\u0018\u00010\u000b2\n\u0008\u0002\u0010\u000c\u001a\u0004\u0018\u00010\r2\n\u0008\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u00112\n\u0008\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u00132\n\u0008\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u00152\n\u0008\u0002\u0010\u0016\u001a\u0004\u0018\u00010\u00172\n\u0008\u0002\u0010\u0018\u001a\u0004\u0018\u00010\u00192\n\u0008\u0002\u0010\u001a\u001a\u0004\u0018\u00010\u001b2\n\u0008\u0002\u0010\u001c\u001a\u0004\u0018\u00010\u001d2\n\u0008\u0002\u0010\u001e\u001a\u0004\u0018\u00010\u001f2\n\u0008\u0002\u0010 \u001a\u0004\u0018\u00010!2\n\u0008\u0002\u0010\"\u001a\u0004\u0018\u00010#2\n\u0008\u0002\u0010$\u001a\u0004\u0018\u00010%2\n\u0008\u0002\u0010&\u001a\u0004\u0018\u00010\'H\u00c6\u0001\u00a2\u0006\u0003\u0010\u008b\u0001J\u0017\u0010\u008c\u0001\u001a\u00030\u008d\u00012\n\u0010\u008e\u0001\u001a\u0005\u0018\u00010\u008f\u0001H\u00d6\u0003J\n\u0010\u0090\u0001\u001a\u00020\u0015H\u00d6\u0001J\n\u0010\u0091\u0001\u001a\u00020\u001fH\u00d6\u0001R\u001c\u0010\u0008\u001a\u0004\u0018\u00010\tX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008)\u0010*\"\u0004\u0008+\u0010,R\u001e\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0086\u000e\u00a2\u0006\u0010\n\u0002\u00101\u001a\u0004\u0008-\u0010.\"\u0004\u0008/\u00100R\u001c\u0010\u0012\u001a\u0004\u0018\u00010\u0013X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00082\u00103\"\u0004\u00084\u00105R\u001c\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00086\u00107\"\u0004\u00088\u00109R\u001c\u0010\u0018\u001a\u0004\u0018\u00010\u0019X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008:\u0010;\"\u0004\u0008<\u0010=R\u001c\u0010\u001c\u001a\u0004\u0018\u00010\u001dX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008>\u0010?\"\u0004\u0008@\u0010AR\u001c\u0010\u000c\u001a\u0004\u0018\u00010\rX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008B\u0010C\"\u0004\u0008D\u0010ER\u001c\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008F\u0010G\"\u0004\u0008H\u0010IR\u001c\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008J\u0010K\"\u0004\u0008L\u0010MR\u001c\u0010\u001a\u001a\u0004\u0018\u00010\u001bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008N\u0010O\"\u0004\u0008P\u0010QR\u001c\u0010\"\u001a\u0004\u0018\u00010#X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008R\u0010S\"\u0004\u0008T\u0010UR\u001c\u0010$\u001a\u0004\u0018\u00010%X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008V\u0010W\"\u0004\u0008X\u0010YR\u001c\u0010&\u001a\u0004\u0018\u00010\'X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008Z\u0010[\"\u0004\u0008\\\u0010]R\u001c\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008^\u0010_\"\u0004\u0008`\u0010aR\u001c\u0010\u0002\u001a\u0004\u0018\u00010\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008b\u0010c\"\u0004\u0008d\u0010eR\u001c\u0010\u0016\u001a\u0004\u0018\u00010\u0017X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008f\u0010g\"\u0004\u0008h\u0010iR\u001c\u0010\u001e\u001a\u0004\u0018\u00010\u001fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008j\u0010k\"\u0004\u0008l\u0010mR\u001c\u0010 \u001a\u0004\u0018\u00010!X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008n\u0010o\"\u0004\u0008p\u0010qR\u001c\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008r\u0010s\"\u0004\u0008t\u0010u\u00a8\u0006\u0093\u0001"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;",
        "Ljava/io/Serializable;",
        "videoSize",
        "Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;",
        "fps",
        "Lcom/sonymobile/cinemapro/configuration/parameters/Fps;",
        "look",
        "Lcom/sonymobile/cinemapro/configuration/parameters/Look;",
        "captureFps",
        "Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;",
        "lens",
        "Lcom/sonymobile/cinemapro/configuration/parameters/Lens;",
        "iso",
        "Lcom/sonymobile/cinemapro/configuration/parameters/Iso;",
        "whiteBalance",
        "Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;",
        "shutterSpeed",
        "Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;",
        "focusRange",
        "Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;",
        "focusProgress",
        "",
        "videoStabilizer",
        "Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;",
        "histogram",
        "Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;",
        "meteredManual",
        "Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;",
        "iris",
        "Lcom/sonymobile/cinemapro/configuration/parameters/Iris;",
        "wbExtensionData",
        "",
        "wbMode",
        "Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;",
        "mfHdrMode",
        "Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;",
        "peaking",
        "Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;",
        "peakingColor",
        "Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;Lcom/sonymobile/cinemapro/configuration/parameters/Look;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;Lcom/sonymobile/cinemapro/configuration/parameters/Lens;Lcom/sonymobile/cinemapro/configuration/parameters/Iso;Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;Ljava/lang/Integer;Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;Lcom/sonymobile/cinemapro/configuration/parameters/Iris;Ljava/lang/String;Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;)V",
        "getCaptureFps",
        "()Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;",
        "setCaptureFps",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)V",
        "getFocusProgress",
        "()Ljava/lang/Integer;",
        "setFocusProgress",
        "(Ljava/lang/Integer;)V",
        "Ljava/lang/Integer;",
        "getFocusRange",
        "()Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;",
        "setFocusRange",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;)V",
        "getFps",
        "()Lcom/sonymobile/cinemapro/configuration/parameters/Fps;",
        "setFps",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)V",
        "getHistogram",
        "()Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;",
        "setHistogram",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;)V",
        "getIris",
        "()Lcom/sonymobile/cinemapro/configuration/parameters/Iris;",
        "setIris",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/Iris;)V",
        "getIso",
        "()Lcom/sonymobile/cinemapro/configuration/parameters/Iso;",
        "setIso",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/Iso;)V",
        "getLens",
        "()Lcom/sonymobile/cinemapro/configuration/parameters/Lens;",
        "setLens",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/Lens;)V",
        "getLook",
        "()Lcom/sonymobile/cinemapro/configuration/parameters/Look;",
        "setLook",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/Look;)V",
        "getMeteredManual",
        "()Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;",
        "setMeteredManual",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;)V",
        "getMfHdrMode",
        "()Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;",
        "setMfHdrMode",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)V",
        "getPeaking",
        "()Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;",
        "setPeaking",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;)V",
        "getPeakingColor",
        "()Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;",
        "setPeakingColor",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;)V",
        "getShutterSpeed",
        "()Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;",
        "setShutterSpeed",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;)V",
        "getVideoSize",
        "()Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;",
        "setVideoSize",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)V",
        "getVideoStabilizer",
        "()Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;",
        "setVideoStabilizer",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;)V",
        "getWbExtensionData",
        "()Ljava/lang/String;",
        "setWbExtensionData",
        "(Ljava/lang/String;)V",
        "getWbMode",
        "()Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;",
        "setWbMode",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;)V",
        "getWhiteBalance",
        "()Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;",
        "setWhiteBalance",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;)V",
        "checkNullToDefault",
        "component1",
        "component10",
        "component11",
        "component12",
        "component13",
        "component14",
        "component15",
        "component16",
        "component17",
        "component18",
        "component19",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "copy",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;Lcom/sonymobile/cinemapro/configuration/parameters/Look;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;Lcom/sonymobile/cinemapro/configuration/parameters/Lens;Lcom/sonymobile/cinemapro/configuration/parameters/Iso;Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;Ljava/lang/Integer;Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;Lcom/sonymobile/cinemapro/configuration/parameters/Iris;Ljava/lang/String;Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;)Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;",
        "equals",
        "",
        "other",
        "",
        "hashCode",
        "toString",
        "Companion",
        "SomcCinemaPro_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings$Companion;


# instance fields
.field private captureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

.field private focusProgress:Ljava/lang/Integer;

.field private focusRange:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

.field private fps:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

.field private histogram:Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

.field private iris:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

.field private iso:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

.field private lens:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

.field private look:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

.field private meteredManual:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

.field private mfHdrMode:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

.field private peaking:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

.field private peakingColor:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

.field private shutterSpeed:Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

.field private videoSize:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

.field private videoStabilizer:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

.field private wbExtensionData:Ljava/lang/String;

.field private wbMode:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

.field private whiteBalance:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->Companion:Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 22

    move-object/from16 v0, p0

    const v20, 0x7ffff

    const/16 v21, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-direct/range {v0 .. v21}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;-><init>(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;Lcom/sonymobile/cinemapro/configuration/parameters/Look;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;Lcom/sonymobile/cinemapro/configuration/parameters/Lens;Lcom/sonymobile/cinemapro/configuration/parameters/Iso;Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;Ljava/lang/Integer;Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;Lcom/sonymobile/cinemapro/configuration/parameters/Iris;Ljava/lang/String;Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;Lcom/sonymobile/cinemapro/configuration/parameters/Look;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;Lcom/sonymobile/cinemapro/configuration/parameters/Lens;Lcom/sonymobile/cinemapro/configuration/parameters/Iso;Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;Ljava/lang/Integer;Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;Lcom/sonymobile/cinemapro/configuration/parameters/Iris;Ljava/lang/String;Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;)V
    .locals 2

    move-object v0, p0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    .line 15
    iput-object v1, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoSize:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-object v1, p2

    .line 16
    iput-object v1, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->fps:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-object v1, p3

    .line 17
    iput-object v1, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->look:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    move-object v1, p4

    .line 18
    iput-object v1, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->captureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-object v1, p5

    .line 19
    iput-object v1, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->lens:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-object v1, p6

    .line 20
    iput-object v1, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iso:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    move-object v1, p7

    .line 21
    iput-object v1, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->whiteBalance:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    move-object v1, p8

    .line 22
    iput-object v1, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->shutterSpeed:Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    move-object v1, p9

    .line 23
    iput-object v1, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusRange:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    move-object v1, p10

    .line 24
    iput-object v1, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusProgress:Ljava/lang/Integer;

    move-object v1, p11

    .line 25
    iput-object v1, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoStabilizer:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    move-object v1, p12

    .line 26
    iput-object v1, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->histogram:Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    move-object v1, p13

    .line 27
    iput-object v1, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->meteredManual:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    move-object/from16 v1, p14

    .line 28
    iput-object v1, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iris:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    move-object/from16 v1, p15

    .line 29
    iput-object v1, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbExtensionData:Ljava/lang/String;

    move-object/from16 v1, p16

    .line 30
    iput-object v1, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbMode:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    move-object/from16 v1, p17

    .line 31
    iput-object v1, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->mfHdrMode:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    move-object/from16 v1, p18

    .line 32
    iput-object v1, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peaking:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    move-object/from16 v1, p19

    .line 33
    iput-object v1, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peakingColor:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;Lcom/sonymobile/cinemapro/configuration/parameters/Look;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;Lcom/sonymobile/cinemapro/configuration/parameters/Lens;Lcom/sonymobile/cinemapro/configuration/parameters/Iso;Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;Ljava/lang/Integer;Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;Lcom/sonymobile/cinemapro/configuration/parameters/Iris;Ljava/lang/String;Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 20

    move/from16 v0, p20

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    move-object/from16 v1, p1

    :goto_0
    and-int/lit8 v3, v0, 0x2

    if-eqz v3, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    move-object/from16 v3, p2

    :goto_1
    and-int/lit8 v4, v0, 0x4

    if-eqz v4, :cond_2

    const/4 v4, 0x0

    goto :goto_2

    :cond_2
    move-object/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v0, 0x8

    if-eqz v5, :cond_3

    const/4 v5, 0x0

    goto :goto_3

    :cond_3
    move-object/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v0, 0x10

    if-eqz v6, :cond_4

    const/4 v6, 0x0

    goto :goto_4

    :cond_4
    move-object/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v0, 0x20

    if-eqz v7, :cond_5

    const/4 v7, 0x0

    goto :goto_5

    :cond_5
    move-object/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v0, 0x40

    if-eqz v8, :cond_6

    const/4 v8, 0x0

    goto :goto_6

    :cond_6
    move-object/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v0, 0x80

    if-eqz v9, :cond_7

    const/4 v9, 0x0

    goto :goto_7

    :cond_7
    move-object/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v0, 0x100

    if-eqz v10, :cond_8

    const/4 v10, 0x0

    goto :goto_8

    :cond_8
    move-object/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v0, 0x200

    if-eqz v11, :cond_9

    const/4 v11, 0x0

    goto :goto_9

    :cond_9
    move-object/from16 v11, p10

    :goto_9
    and-int/lit16 v12, v0, 0x400

    if-eqz v12, :cond_a

    const/4 v12, 0x0

    goto :goto_a

    :cond_a
    move-object/from16 v12, p11

    :goto_a
    and-int/lit16 v13, v0, 0x800

    if-eqz v13, :cond_b

    const/4 v13, 0x0

    goto :goto_b

    :cond_b
    move-object/from16 v13, p12

    :goto_b
    and-int/lit16 v14, v0, 0x1000

    if-eqz v14, :cond_c

    const/4 v14, 0x0

    goto :goto_c

    :cond_c
    move-object/from16 v14, p13

    :goto_c
    and-int/lit16 v15, v0, 0x2000

    if-eqz v15, :cond_d

    const/4 v15, 0x0

    goto :goto_d

    :cond_d
    move-object/from16 v15, p14

    :goto_d
    and-int/lit16 v2, v0, 0x4000

    if-eqz v2, :cond_e

    const/4 v2, 0x0

    goto :goto_e

    :cond_e
    move-object/from16 v2, p15

    :goto_e
    const v16, 0x8000

    and-int v16, v0, v16

    if-eqz v16, :cond_f

    const/16 v16, 0x0

    goto :goto_f

    :cond_f
    move-object/from16 v16, p16

    :goto_f
    const/high16 v17, 0x10000

    and-int v17, v0, v17

    if-eqz v17, :cond_10

    const/16 v17, 0x0

    goto :goto_10

    :cond_10
    move-object/from16 v17, p17

    :goto_10
    const/high16 v18, 0x20000

    and-int v18, v0, v18

    if-eqz v18, :cond_11

    const/16 v18, 0x0

    goto :goto_11

    :cond_11
    move-object/from16 v18, p18

    :goto_11
    const/high16 v19, 0x40000

    and-int v0, v0, v19

    if-eqz v0, :cond_12

    const/4 v0, 0x0

    goto :goto_12

    :cond_12
    move-object/from16 v0, p19

    :goto_12
    move-object/from16 p1, v1

    move-object/from16 p2, v3

    move-object/from16 p3, v4

    move-object/from16 p4, v5

    move-object/from16 p5, v6

    move-object/from16 p6, v7

    move-object/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p9, v10

    move-object/from16 p10, v11

    move-object/from16 p11, v12

    move-object/from16 p12, v13

    move-object/from16 p13, v14

    move-object/from16 p14, v15

    move-object/from16 p15, v2

    move-object/from16 p16, v16

    move-object/from16 p17, v17

    move-object/from16 p18, v18

    move-object/from16 p19, v0

    .line 14
    invoke-direct/range {p0 .. p19}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;-><init>(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;Lcom/sonymobile/cinemapro/configuration/parameters/Look;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;Lcom/sonymobile/cinemapro/configuration/parameters/Lens;Lcom/sonymobile/cinemapro/configuration/parameters/Iso;Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;Ljava/lang/Integer;Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;Lcom/sonymobile/cinemapro/configuration/parameters/Iris;Ljava/lang/String;Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;Lcom/sonymobile/cinemapro/configuration/parameters/Look;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;Lcom/sonymobile/cinemapro/configuration/parameters/Lens;Lcom/sonymobile/cinemapro/configuration/parameters/Iso;Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;Ljava/lang/Integer;Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;Lcom/sonymobile/cinemapro/configuration/parameters/Iris;Ljava/lang/String;Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;ILjava/lang/Object;)Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p20

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoSize:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    goto :goto_0

    :cond_0
    move-object/from16 v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->fps:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    goto :goto_1

    :cond_1
    move-object/from16 v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-object v4, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->look:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    goto :goto_2

    :cond_2
    move-object/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget-object v5, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->captureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    goto :goto_3

    :cond_3
    move-object/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget-object v6, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->lens:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    goto :goto_4

    :cond_4
    move-object/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget-object v7, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iso:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    goto :goto_5

    :cond_5
    move-object/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget-object v8, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->whiteBalance:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    goto :goto_6

    :cond_6
    move-object/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget-object v9, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->shutterSpeed:Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    goto :goto_7

    :cond_7
    move-object/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_8

    iget-object v10, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusRange:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    goto :goto_8

    :cond_8
    move-object/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_9

    iget-object v11, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusProgress:Ljava/lang/Integer;

    goto :goto_9

    :cond_9
    move-object/from16 v11, p10

    :goto_9
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_a

    iget-object v12, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoStabilizer:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    goto :goto_a

    :cond_a
    move-object/from16 v12, p11

    :goto_a
    and-int/lit16 v13, v1, 0x800

    if-eqz v13, :cond_b

    iget-object v13, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->histogram:Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    goto :goto_b

    :cond_b
    move-object/from16 v13, p12

    :goto_b
    and-int/lit16 v14, v1, 0x1000

    if-eqz v14, :cond_c

    iget-object v14, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->meteredManual:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    goto :goto_c

    :cond_c
    move-object/from16 v14, p13

    :goto_c
    and-int/lit16 v15, v1, 0x2000

    if-eqz v15, :cond_d

    iget-object v15, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iris:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    goto :goto_d

    :cond_d
    move-object/from16 v15, p14

    :goto_d
    move-object/from16 p14, v15

    and-int/lit16 v15, v1, 0x4000

    if-eqz v15, :cond_e

    iget-object v15, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbExtensionData:Ljava/lang/String;

    goto :goto_e

    :cond_e
    move-object/from16 v15, p15

    :goto_e
    const v16, 0x8000

    and-int v16, v1, v16

    move-object/from16 p15, v15

    if-eqz v16, :cond_f

    iget-object v15, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbMode:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    goto :goto_f

    :cond_f
    move-object/from16 v15, p16

    :goto_f
    const/high16 v16, 0x10000

    and-int v16, v1, v16

    move-object/from16 p16, v15

    if-eqz v16, :cond_10

    iget-object v15, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->mfHdrMode:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    goto :goto_10

    :cond_10
    move-object/from16 v15, p17

    :goto_10
    const/high16 v16, 0x20000

    and-int v16, v1, v16

    move-object/from16 p17, v15

    if-eqz v16, :cond_11

    iget-object v15, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peaking:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    goto :goto_11

    :cond_11
    move-object/from16 v15, p18

    :goto_11
    const/high16 v16, 0x40000

    and-int v1, v1, v16

    if-eqz v1, :cond_12

    iget-object v1, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peakingColor:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    goto :goto_12

    :cond_12
    move-object/from16 v1, p19

    :goto_12
    move-object/from16 p1, v2

    move-object/from16 p2, v3

    move-object/from16 p3, v4

    move-object/from16 p4, v5

    move-object/from16 p5, v6

    move-object/from16 p6, v7

    move-object/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p9, v10

    move-object/from16 p10, v11

    move-object/from16 p11, v12

    move-object/from16 p12, v13

    move-object/from16 p13, v14

    move-object/from16 p18, v15

    move-object/from16 p19, v1

    invoke-virtual/range {p0 .. p19}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->copy(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;Lcom/sonymobile/cinemapro/configuration/parameters/Look;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;Lcom/sonymobile/cinemapro/configuration/parameters/Lens;Lcom/sonymobile/cinemapro/configuration/parameters/Iso;Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;Ljava/lang/Integer;Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;Lcom/sonymobile/cinemapro/configuration/parameters/Iris;Ljava/lang/String;Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;)Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    move-result-object v0

    return-object v0
.end method

.method public static final createCurrentSettings(Lcom/sonymobile/cinemapro/setting/UserSettings;)Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->Companion:Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings$Companion;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings$Companion;->createCurrentSettings(Lcom/sonymobile/cinemapro/setting/UserSettings;)Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final checkNullToDefault()Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;
    .locals 5

    .line 63
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    .line 64
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v1

    .line 66
    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoSize:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    if-nez v2, :cond_0

    invoke-static {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getDefaultValue(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v2

    iput-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoSize:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 67
    :cond_0
    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->fps:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    if-nez v2, :cond_1

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object v2

    iput-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->fps:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    .line 68
    :cond_1
    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->look:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    if-nez v2, :cond_2

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v2

    invoke-static {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->getDefaultValue(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    move-result-object v2

    iput-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->look:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    .line 69
    :cond_2
    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->captureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    if-nez v2, :cond_3

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object v2

    iput-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->captureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 70
    :cond_3
    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->lens:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    if-nez v2, :cond_4

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object v2

    iput-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->lens:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 71
    :cond_4
    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iso:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    if-nez v2, :cond_5

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    move-result-object v2

    iput-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iso:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    .line 72
    :cond_5
    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->whiteBalance:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    if-nez v2, :cond_6

    .line 73
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getDefaultValue(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;)Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    move-result-object v2

    .line 72
    iput-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->whiteBalance:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 74
    :cond_6
    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->shutterSpeed:Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    if-nez v2, :cond_7

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    move-result-object v2

    iput-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->shutterSpeed:Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    .line 75
    :cond_7
    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusRange:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    if-nez v2, :cond_8

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    move-result-object v2

    iput-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusRange:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    .line 76
    :cond_8
    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusProgress:Ljava/lang/Integer;

    if-nez v2, :cond_9

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->getInitialIntValue()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iput-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusProgress:Ljava/lang/Integer;

    .line 77
    :cond_9
    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->mfHdrMode:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    if-nez v2, :cond_a

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    move-result-object v2

    iput-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->mfHdrMode:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    .line 78
    :cond_a
    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoStabilizer:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    if-nez v2, :cond_b

    .line 79
    invoke-static {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getDefaultValue(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v1

    .line 80
    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->getDefaultValue(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    move-result-object v2

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsIntValue()I

    move-result v3

    .line 81
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    move-result-object v4

    .line 78
    invoke-static {v0, v1, v2, v3, v4}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->getDefaultValue(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;ILcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    move-result-object v1

    iput-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoStabilizer:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    .line 82
    :cond_b
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->histogram:Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    if-nez v1, :cond_c

    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;->getDefaultValue(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    move-result-object v1

    iput-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->histogram:Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    .line 83
    :cond_c
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->meteredManual:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    if-nez v1, :cond_d

    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->getDefaultValue(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    move-result-object v1

    iput-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->meteredManual:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    .line 84
    :cond_d
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iris:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    if-nez v1, :cond_e

    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->getDefaultValue(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iris:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    .line 85
    :cond_e
    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbExtensionData:Ljava/lang/String;

    if-nez v0, :cond_f

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getDefaultExtensionValue()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbExtensionData:Ljava/lang/String;

    .line 86
    :cond_f
    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbMode:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    if-nez v0, :cond_10

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbMode:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    .line 87
    :cond_10
    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peaking:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    if-nez v0, :cond_11

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peaking:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    .line 88
    :cond_11
    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peakingColor:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    if-nez v0, :cond_12

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peakingColor:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    :cond_12
    return-object p0
.end method

.method public final component1()Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoSize:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    return-object p0
.end method

.method public final component10()Ljava/lang/Integer;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusProgress:Ljava/lang/Integer;

    return-object p0
.end method

.method public final component11()Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoStabilizer:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    return-object p0
.end method

.method public final component12()Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->histogram:Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    return-object p0
.end method

.method public final component13()Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->meteredManual:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    return-object p0
.end method

.method public final component14()Lcom/sonymobile/cinemapro/configuration/parameters/Iris;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iris:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    return-object p0
.end method

.method public final component15()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbExtensionData:Ljava/lang/String;

    return-object p0
.end method

.method public final component16()Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbMode:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    return-object p0
.end method

.method public final component17()Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->mfHdrMode:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    return-object p0
.end method

.method public final component18()Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peaking:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    return-object p0
.end method

.method public final component19()Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peakingColor:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    return-object p0
.end method

.method public final component2()Lcom/sonymobile/cinemapro/configuration/parameters/Fps;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->fps:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    return-object p0
.end method

.method public final component3()Lcom/sonymobile/cinemapro/configuration/parameters/Look;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->look:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    return-object p0
.end method

.method public final component4()Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->captureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    return-object p0
.end method

.method public final component5()Lcom/sonymobile/cinemapro/configuration/parameters/Lens;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->lens:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    return-object p0
.end method

.method public final component6()Lcom/sonymobile/cinemapro/configuration/parameters/Iso;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iso:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    return-object p0
.end method

.method public final component7()Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->whiteBalance:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    return-object p0
.end method

.method public final component8()Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->shutterSpeed:Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    return-object p0
.end method

.method public final component9()Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusRange:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    return-object p0
.end method

.method public final copy(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;Lcom/sonymobile/cinemapro/configuration/parameters/Look;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;Lcom/sonymobile/cinemapro/configuration/parameters/Lens;Lcom/sonymobile/cinemapro/configuration/parameters/Iso;Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;Ljava/lang/Integer;Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;Lcom/sonymobile/cinemapro/configuration/parameters/Iris;Ljava/lang/String;Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;)Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;
    .locals 21

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move-object/from16 v13, p13

    move-object/from16 v14, p14

    move-object/from16 v15, p15

    move-object/from16 v16, p16

    move-object/from16 v17, p17

    move-object/from16 v18, p18

    move-object/from16 v19, p19

    new-instance v20, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    move-object/from16 v0, v20

    invoke-direct/range {v0 .. v19}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;-><init>(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;Lcom/sonymobile/cinemapro/configuration/parameters/Look;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;Lcom/sonymobile/cinemapro/configuration/parameters/Lens;Lcom/sonymobile/cinemapro/configuration/parameters/Iso;Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;Ljava/lang/Integer;Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;Lcom/sonymobile/cinemapro/configuration/parameters/Iris;Ljava/lang/String;Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;)V

    return-object v20
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoSize:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoSize:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->fps:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->fps:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->look:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->look:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->captureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->captureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->lens:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->lens:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iso:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iso:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    if-eq v1, v3, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->whiteBalance:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->whiteBalance:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    if-eq v1, v3, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->shutterSpeed:Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->shutterSpeed:Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    if-eq v1, v3, :cond_9

    return v2

    :cond_9
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusRange:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusRange:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    if-eq v1, v3, :cond_a

    return v2

    :cond_a
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusProgress:Ljava/lang/Integer;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusProgress:Ljava/lang/Integer;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    return v2

    :cond_b
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoStabilizer:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoStabilizer:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    if-eq v1, v3, :cond_c

    return v2

    :cond_c
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->histogram:Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->histogram:Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    if-eq v1, v3, :cond_d

    return v2

    :cond_d
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->meteredManual:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->meteredManual:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    if-eq v1, v3, :cond_e

    return v2

    :cond_e
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iris:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iris:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    if-eq v1, v3, :cond_f

    return v2

    :cond_f
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbExtensionData:Ljava/lang/String;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbExtensionData:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    return v2

    :cond_10
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbMode:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbMode:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    if-eq v1, v3, :cond_11

    return v2

    :cond_11
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->mfHdrMode:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->mfHdrMode:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    if-eq v1, v3, :cond_12

    return v2

    :cond_12
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peaking:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peaking:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peakingColor:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peakingColor:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    if-eq p0, p1, :cond_14

    return v2

    :cond_14
    return v0
.end method

.method public final getCaptureFps()Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->captureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    return-object p0
.end method

.method public final getFocusProgress()Ljava/lang/Integer;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusProgress:Ljava/lang/Integer;

    return-object p0
.end method

.method public final getFocusRange()Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusRange:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    return-object p0
.end method

.method public final getFps()Lcom/sonymobile/cinemapro/configuration/parameters/Fps;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->fps:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    return-object p0
.end method

.method public final getHistogram()Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->histogram:Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    return-object p0
.end method

.method public final getIris()Lcom/sonymobile/cinemapro/configuration/parameters/Iris;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iris:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    return-object p0
.end method

.method public final getIso()Lcom/sonymobile/cinemapro/configuration/parameters/Iso;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iso:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    return-object p0
.end method

.method public final getLens()Lcom/sonymobile/cinemapro/configuration/parameters/Lens;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->lens:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    return-object p0
.end method

.method public final getLook()Lcom/sonymobile/cinemapro/configuration/parameters/Look;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->look:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    return-object p0
.end method

.method public final getMeteredManual()Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->meteredManual:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    return-object p0
.end method

.method public final getMfHdrMode()Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->mfHdrMode:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    return-object p0
.end method

.method public final getPeaking()Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peaking:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    return-object p0
.end method

.method public final getPeakingColor()Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peakingColor:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    return-object p0
.end method

.method public final getShutterSpeed()Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->shutterSpeed:Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    return-object p0
.end method

.method public final getVideoSize()Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoSize:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    return-object p0
.end method

.method public final getVideoStabilizer()Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoStabilizer:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    return-object p0
.end method

.method public final getWbExtensionData()Ljava/lang/String;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbExtensionData:Ljava/lang/String;

    return-object p0
.end method

.method public final getWbMode()Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbMode:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    return-object p0
.end method

.method public final getWhiteBalance()Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->whiteBalance:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoSize:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->fps:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    if-nez v2, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->look:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    if-nez v2, :cond_2

    move v2, v1

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->hashCode()I

    move-result v2

    :goto_2
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->captureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    if-nez v2, :cond_3

    move v2, v1

    goto :goto_3

    :cond_3
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->hashCode()I

    move-result v2

    :goto_3
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->lens:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    if-nez v2, :cond_4

    move v2, v1

    goto :goto_4

    :cond_4
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->hashCode()I

    move-result v2

    :goto_4
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iso:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    if-nez v2, :cond_5

    move v2, v1

    goto :goto_5

    :cond_5
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->hashCode()I

    move-result v2

    :goto_5
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->whiteBalance:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    if-nez v2, :cond_6

    move v2, v1

    goto :goto_6

    :cond_6
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->hashCode()I

    move-result v2

    :goto_6
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->shutterSpeed:Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    if-nez v2, :cond_7

    move v2, v1

    goto :goto_7

    :cond_7
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;->hashCode()I

    move-result v2

    :goto_7
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusRange:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    if-nez v2, :cond_8

    move v2, v1

    goto :goto_8

    :cond_8
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->hashCode()I

    move-result v2

    :goto_8
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusProgress:Ljava/lang/Integer;

    if-nez v2, :cond_9

    move v2, v1

    goto :goto_9

    :cond_9
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_9
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoStabilizer:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    if-nez v2, :cond_a

    move v2, v1

    goto :goto_a

    :cond_a
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->hashCode()I

    move-result v2

    :goto_a
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->histogram:Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    if-nez v2, :cond_b

    move v2, v1

    goto :goto_b

    :cond_b
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;->hashCode()I

    move-result v2

    :goto_b
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->meteredManual:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    if-nez v2, :cond_c

    move v2, v1

    goto :goto_c

    :cond_c
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->hashCode()I

    move-result v2

    :goto_c
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iris:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    if-nez v2, :cond_d

    move v2, v1

    goto :goto_d

    :cond_d
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->hashCode()I

    move-result v2

    :goto_d
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbExtensionData:Ljava/lang/String;

    if-nez v2, :cond_e

    move v2, v1

    goto :goto_e

    :cond_e
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_e
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbMode:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    if-nez v2, :cond_f

    move v2, v1

    goto :goto_f

    :cond_f
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->hashCode()I

    move-result v2

    :goto_f
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->mfHdrMode:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    if-nez v2, :cond_10

    move v2, v1

    goto :goto_10

    :cond_10
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->hashCode()I

    move-result v2

    :goto_10
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peaking:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    if-nez v2, :cond_11

    move v2, v1

    goto :goto_11

    :cond_11
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->hashCode()I

    move-result v2

    :goto_11
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peakingColor:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    if-nez p0, :cond_12

    goto :goto_12

    :cond_12
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->hashCode()I

    move-result v1

    :goto_12
    add-int/2addr v0, v1

    return v0
.end method

.method public final setCaptureFps(Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)V
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->captureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    return-void
.end method

.method public final setFocusProgress(Ljava/lang/Integer;)V
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusProgress:Ljava/lang/Integer;

    return-void
.end method

.method public final setFocusRange(Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;)V
    .locals 0

    .line 23
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusRange:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    return-void
.end method

.method public final setFps(Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)V
    .locals 0

    .line 16
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->fps:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    return-void
.end method

.method public final setHistogram(Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->histogram:Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    return-void
.end method

.method public final setIris(Lcom/sonymobile/cinemapro/configuration/parameters/Iris;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iris:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    return-void
.end method

.method public final setIso(Lcom/sonymobile/cinemapro/configuration/parameters/Iso;)V
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iso:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    return-void
.end method

.method public final setLens(Lcom/sonymobile/cinemapro/configuration/parameters/Lens;)V
    .locals 0

    .line 19
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->lens:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    return-void
.end method

.method public final setLook(Lcom/sonymobile/cinemapro/configuration/parameters/Look;)V
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->look:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    return-void
.end method

.method public final setMeteredManual(Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->meteredManual:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    return-void
.end method

.method public final setMfHdrMode(Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->mfHdrMode:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    return-void
.end method

.method public final setPeaking(Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peaking:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    return-void
.end method

.method public final setPeakingColor(Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peakingColor:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    return-void
.end method

.method public final setShutterSpeed(Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->shutterSpeed:Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    return-void
.end method

.method public final setVideoSize(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)V
    .locals 0

    .line 15
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoSize:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    return-void
.end method

.method public final setVideoStabilizer(Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoStabilizer:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    return-void
.end method

.method public final setWbExtensionData(Ljava/lang/String;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbExtensionData:Ljava/lang/String;

    return-void
.end method

.method public final setWbMode(Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbMode:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    return-void
.end method

.method public final setWhiteBalance(Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->whiteBalance:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 20

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoSize:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    iget-object v2, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->fps:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    iget-object v3, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->look:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    iget-object v4, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->captureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    iget-object v5, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->lens:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    iget-object v6, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iso:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    iget-object v7, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->whiteBalance:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    iget-object v8, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->shutterSpeed:Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    iget-object v9, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusRange:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    iget-object v10, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->focusProgress:Ljava/lang/Integer;

    iget-object v11, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->videoStabilizer:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    iget-object v12, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->histogram:Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    iget-object v13, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->meteredManual:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    iget-object v14, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->iris:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    iget-object v15, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbExtensionData:Ljava/lang/String;

    move-object/from16 v16, v15

    iget-object v15, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->wbMode:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    move-object/from16 v17, v15

    iget-object v15, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->mfHdrMode:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    move-object/from16 v18, v15

    iget-object v15, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peaking:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->peakingColor:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    move-object/from16 p0, v0

    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v19, v15

    const-string v15, "MrCameraSettings(videoSize="

    invoke-direct {v0, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", fps="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", look="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", captureFps="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", lens="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", iso="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", whiteBalance="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", shutterSpeed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", focusRange="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", focusProgress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", videoStabilizer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", histogram="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", meteredManual="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", iris="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", wbExtensionData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", wbMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mfHdrMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", peaking="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", peakingColor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
