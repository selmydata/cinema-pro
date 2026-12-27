.class public Lcom/sonyericsson/album/idd/IddSlowMotionUtil;
.super Ljava/lang/Object;
.source "IddSlowMotionUtil.java"


# static fields
.field private static final HFR:Ljava/util/regex/Pattern;

.field public static final LEGACY_HIGH_FRAME_RATE:Ljava/lang/String; = "120F"

.field private static final SLOW_MOTION_PATTERN_PREFIX:Ljava/lang/String; = ".*\\/MOV_"

.field private static final SLOW_MOTION_PATTERN_SUFFIX:Ljava/lang/String; = "_P?[0-9]*F_\\d{14}\\.([mM][pP]4)$"

.field private static final SM:Ljava/util/regex/Pattern;

.field public static final TIMESHIFT_FRAME_RATE:Ljava/lang/String; = "P120F"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    const-string v0, ".*\\/MOV_SM_P?[0-9]*F_\\d{14}\\.([mM][pP]4)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/album/idd/IddSlowMotionUtil;->SM:Ljava/util/regex/Pattern;

    .line 22
    const-string v0, ".*\\/MOV_HFR_P?[0-9]*F_\\d{14}\\.([mM][pP]4)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/album/idd/IddSlowMotionUtil;->HFR:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCaptureRateType(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 39
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 43
    :cond_0
    invoke-static {p0}, Lcom/sonyericsson/album/idd/IddSlowMotionUtil;->isHighFrameRate(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/sonyericsson/album/idd/IddSlowMotionUtil;->isSlowMotion(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    return-object v1

    .line 47
    :cond_1
    const-string v0, "_"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 48
    array-length v0, p0

    const/4 v2, 0x3

    if-le v0, v2, :cond_2

    .line 49
    array-length v0, p0

    add-int/lit8 v0, v0, -0x2

    aget-object p0, p0, v0

    return-object p0

    :cond_2
    return-object v1
.end method

.method public static isHighFrameRate(Ljava/lang/String;)Z
    .locals 1

    .line 30
    sget-object v0, Lcom/sonyericsson/album/idd/IddSlowMotionUtil;->HFR:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    return p0
.end method

.method public static isSlowMotion(Ljava/lang/String;)Z
    .locals 1

    .line 26
    sget-object v0, Lcom/sonyericsson/album/idd/IddSlowMotionUtil;->SM:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    return p0
.end method
