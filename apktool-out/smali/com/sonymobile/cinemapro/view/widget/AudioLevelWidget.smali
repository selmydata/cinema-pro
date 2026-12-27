.class public Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;
.super Landroid/widget/FrameLayout;
.source "AudioLevelWidget.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioRecorderListener;
.implements Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;
.implements Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioEnableStateChangedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;
    }
.end annotation


# static fields
.field public static final AUDIO_LEVEL_MAX_DBFS:I = 0x0

.field public static final AUDIO_LEVEL_METER_NUMBER:I = 0x2

.field public static final AUDIO_LEVEL_MIN_DBFS:I = -0x60

.field private static final AUDIO_LEVEL_PEAK_ATTENUATION_PERIOD_MILLIS:J = 0x64L

.field private static final AUDIO_LEVEL_PEAK_HOLD_DURATION_MILLIS:J = 0x1f4L

.field public static final AUDIO_LEVEL_RANGE_DBFS:I = 0x60

.field private static final AUDIO_LEVEL_THRESHOLD:[I

.field public static final TAG:Ljava/lang/String; = "AudioLevelWidget"


# instance fields
.field private mAudioLevel:[I

.field private final mDisplayType:Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

.field private mIsUpdated:Z

.field private mLevelGaugeList1:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mLevelGaugeList2:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mPeakDisplayEndTime:[J

.field private mPeakNum:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x10

    .line 47
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->AUDIO_LEVEL_THRESHOLD:[I

    return-void

    :array_0
    .array-data 4
        -0x60
        -0x3f
        -0x2d
        -0x26
        -0x22
        -0x1e
        -0x1b
        -0x18
        -0x15
        -0x12
        -0xf
        -0xc
        -0x9
        -0x6
        -0x3
        -0x1
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 71
    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 75
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 51
    filled-new-array {v0, v0}, [I

    move-result-object v1

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mPeakNum:[I

    const/4 v1, 0x2

    .line 53
    new-array v1, v1, [J

    fill-array-data v1, :array_0

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mPeakDisplayEndTime:[J

    .line 55
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList1:Ljava/util/ArrayList;

    .line 56
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList2:Ljava/util/ArrayList;

    const/16 v1, -0x60

    .line 58
    filled-new-array {v1, v1}, [I

    move-result-object v1

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mAudioLevel:[I

    .line 68
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mIsUpdated:Z

    .line 76
    sget-object v1, Lcom/sonymobile/cinemapro/R$styleable;->AudioLevelWidget:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 77
    invoke-virtual {p2, v0, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 78
    sget-object v0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;->TYPE_BUTTON:Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;->TYPE_DISPLAY:Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    :goto_0
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mDisplayType:Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    .line 79
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 80
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const p2, 0x7f0c00d1

    invoke-virtual {p1, p2, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    return-void

    nop

    :array_0
    .array-data 8
        0x0
        0x0
    .end array-data
.end method

.method private calcAudioGaugeLevel(I)I
    .locals 2

    const/16 p0, -0x60

    const/4 v0, 0x0

    if-gt p1, p0, :cond_0

    return v0

    .line 181
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->AUDIO_LEVEL_THRESHOLD:[I

    array-length p0, p0

    add-int/lit8 p0, p0, -0x1

    :goto_0
    if-ltz p0, :cond_2

    .line 182
    sget-object v1, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->AUDIO_LEVEL_THRESHOLD:[I

    aget v1, v1, p0

    if-lt p1, v1, :cond_1

    add-int/lit8 v0, p0, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 p0, p0, -0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v0
.end method

.method private resetAudioLevel()V
    .locals 4

    .line 319
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mAudioLevel:[I

    const/4 v1, 0x0

    const/16 v2, -0x60

    aput v2, v0, v1

    const/4 v3, 0x1

    .line 320
    aput v2, v0, v3

    .line 321
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mIsUpdated:Z

    return-void
.end method

.method private setGaugeStyle(Ljava/util/ArrayList;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 279
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    const v0, 0x7f090108

    .line 280
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 281
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    const v2, 0x7f090079

    if-eq v1, v2, :cond_3

    .line 282
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    const v2, 0x7f090069

    if-ne v1, v2, :cond_0

    goto :goto_2

    .line 288
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    const v2, 0x7f090075

    if-eq v1, v2, :cond_2

    .line 289
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    const v2, 0x7f090076

    if-eq v1, v2, :cond_2

    .line 290
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    const v2, 0x7f090077

    if-eq v1, v2, :cond_2

    .line 291
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    const v2, 0x7f090078

    if-eq v1, v2, :cond_2

    .line 292
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    const v2, 0x7f090065

    if-eq v1, v2, :cond_2

    .line 293
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    const v2, 0x7f090066

    if-eq v1, v2, :cond_2

    .line 294
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    const v2, 0x7f090067

    if-eq v1, v2, :cond_2

    .line 295
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v1, 0x7f090068

    if-ne p1, v1, :cond_1

    goto :goto_1

    :cond_1
    const p1, 0x7f080066

    .line 300
    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_0

    :cond_2
    :goto_1
    const p1, 0x7f080064

    .line 296
    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_0

    :cond_3
    :goto_2
    const p1, 0x7f080065

    .line 283
    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundResource(I)V

    goto/16 :goto_0

    :cond_4
    return-void
.end method

.method private varargs setLargeGaugeStyle([I)V
    .locals 4

    .line 312
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget v2, p1, v1

    .line 313
    invoke-virtual {p0, v2}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f090108

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f080067

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private varargs setMaxGaugeStyle([I)V
    .locals 4

    .line 305
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget v2, p1, v1

    .line 306
    invoke-virtual {p0, v2}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f090108

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f080068

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private setTextStyle(Z)V
    .locals 2

    if-eqz p1, :cond_2

    .line 258
    sget-object p1, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$1;->$SwitchMap$com$sonymobile$cinemapro$view$widget$AudioLevelWidget$DisplayType:[I

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mDisplayType:Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;->ordinal()I

    move-result v0

    aget p1, p1, v0

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    const p1, 0x7f060056

    goto :goto_0

    :cond_1
    const p1, 0x7f06004b

    goto :goto_0

    :cond_2
    const p1, 0x7f060020

    :goto_0
    const v0, 0x7f090083

    .line 269
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 270
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    const v0, 0x7f090084

    .line 271
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 272
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/Context;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method private updateAudioLevelGauge()V
    .locals 13

    .line 136
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 137
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList1:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 138
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList2:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ge v2, v3, :cond_5

    .line 141
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    .line 142
    iget-object v5, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mAudioLevel:[I

    aget v5, v5, v2

    invoke-direct {p0, v5}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->calcAudioGaugeLevel(I)I

    move-result v5

    .line 143
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 145
    iget-object v8, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mPeakNum:[I

    aget v9, v8, v2

    if-lt v5, v9, :cond_0

    .line 146
    aput v5, v8, v2

    .line 147
    iget-object v8, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mPeakDisplayEndTime:[J

    const-wide/16 v9, 0x1f4

    add-long/2addr v6, v9

    aput-wide v6, v8, v2

    goto :goto_1

    .line 148
    :cond_0
    iget-object v10, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mPeakDisplayEndTime:[J

    aget-wide v11, v10, v2

    cmp-long v11, v6, v11

    if-lez v11, :cond_1

    add-int/lit8 v9, v9, -0x1

    .line 149
    aput v9, v8, v2

    const-wide/16 v8, 0x64

    add-long/2addr v6, v8

    .line 150
    aput-wide v6, v10, v2

    .line 154
    :cond_1
    :goto_1
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v6, v4

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    if-le v6, v5, :cond_3

    .line 155
    iget-object v8, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mPeakNum:[I

    aget v8, v8, v2

    if-ne v6, v8, :cond_2

    goto :goto_3

    .line 158
    :cond_2
    invoke-virtual {v7, v1}, Landroid/view/View;->setActivated(Z)V

    goto :goto_4

    .line 156
    :cond_3
    :goto_3
    invoke-virtual {v7, v4}, Landroid/view/View;->setActivated(Z)V

    :goto_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 163
    :cond_5
    iput-boolean v4, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mIsUpdated:Z

    return-void
.end method

.method private updateDisplayStyle(Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;Z)V
    .locals 0

    .line 235
    invoke-direct {p0, p2}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->setTextStyle(Z)V

    .line 236
    sget-object p2, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$1;->$SwitchMap$com$sonymobile$cinemapro$view$widget$AudioLevelWidget$DisplayType:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;->ordinal()I

    move-result p1

    aget p1, p2, p1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_1

    const/4 p2, 0x2

    if-eq p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const p1, 0x7f090079

    const p2, 0x7f090069

    .line 244
    filled-new-array {p1, p2}, [I

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->setMaxGaugeStyle([I)V

    const/16 p1, 0x8

    .line 246
    new-array p1, p1, [I

    fill-array-data p1, :array_0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->setLargeGaugeStyle([I)V

    goto :goto_0

    :cond_1
    const p1, 0x7f090085

    .line 238
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f08006c

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 240
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList1:Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->setGaugeStyle(Ljava/util/ArrayList;)V

    .line 241
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList2:Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->setGaugeStyle(Ljava/util/ArrayList;)V

    :goto_0
    return-void

    :array_0
    .array-data 4
        0x7f090075
        0x7f090076
        0x7f090077
        0x7f090078
        0x7f090065
        0x7f090066
        0x7f090067
        0x7f090068
    .end array-data
.end method


# virtual methods
.method public isEnabled()Z
    .locals 0

    .line 167
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->isEnabled()Z

    move-result p0

    return p0
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 127
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 128
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->unregisterAudioEnableStateChangedListener(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioEnableStateChangedListener;)V

    return-void
.end method

.method public onEnableStateChanged(Z)V
    .locals 1

    .line 228
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mDisplayType:Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->updateDisplayStyle(Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;Z)V

    if-nez p1, :cond_0

    .line 230
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->resetAudioLevel()V

    :cond_0
    return-void
.end method

.method public onError()V
    .locals 0

    return-void
.end method

.method protected onFinishInflate()V
    .locals 2

    .line 85
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 86
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList1:Ljava/util/ArrayList;

    const v1, 0x7f090072

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 87
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList1:Ljava/util/ArrayList;

    const v1, 0x7f09007a

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 88
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList1:Ljava/util/ArrayList;

    const v1, 0x7f09007b

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 89
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList1:Ljava/util/ArrayList;

    const v1, 0x7f09007c

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 90
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList1:Ljava/util/ArrayList;

    const v1, 0x7f09007d

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 91
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList1:Ljava/util/ArrayList;

    const v1, 0x7f09007e

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 92
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList1:Ljava/util/ArrayList;

    const v1, 0x7f09007f

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 93
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList1:Ljava/util/ArrayList;

    const v1, 0x7f090080

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 94
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList1:Ljava/util/ArrayList;

    const v1, 0x7f090081

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 95
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList1:Ljava/util/ArrayList;

    const v1, 0x7f090073

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 96
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList1:Ljava/util/ArrayList;

    const v1, 0x7f090074

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 97
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList1:Ljava/util/ArrayList;

    const v1, 0x7f090075

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 98
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList1:Ljava/util/ArrayList;

    const v1, 0x7f090076

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 99
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList1:Ljava/util/ArrayList;

    const v1, 0x7f090077

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 100
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList1:Ljava/util/ArrayList;

    const v1, 0x7f090078

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 101
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList1:Ljava/util/ArrayList;

    const v1, 0x7f090079

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 103
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList2:Ljava/util/ArrayList;

    const v1, 0x7f090062

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 104
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList2:Ljava/util/ArrayList;

    const v1, 0x7f09006a

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 105
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList2:Ljava/util/ArrayList;

    const v1, 0x7f09006b

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 106
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList2:Ljava/util/ArrayList;

    const v1, 0x7f09006c

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 107
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList2:Ljava/util/ArrayList;

    const v1, 0x7f09006d

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 108
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList2:Ljava/util/ArrayList;

    const v1, 0x7f09006e

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 109
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList2:Ljava/util/ArrayList;

    const v1, 0x7f09006f

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 110
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList2:Ljava/util/ArrayList;

    const v1, 0x7f090070

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 111
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList2:Ljava/util/ArrayList;

    const v1, 0x7f090071

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 112
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList2:Ljava/util/ArrayList;

    const v1, 0x7f090063

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 113
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList2:Ljava/util/ArrayList;

    const v1, 0x7f090064

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 114
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList2:Ljava/util/ArrayList;

    const v1, 0x7f090065

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 115
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList2:Ljava/util/ArrayList;

    const v1, 0x7f090066

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 116
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList2:Ljava/util/ArrayList;

    const v1, 0x7f090067

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 117
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList2:Ljava/util/ArrayList;

    const v1, 0x7f090068

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 118
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mLevelGaugeList2:Ljava/util/ArrayList;

    const v1, 0x7f090069

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 120
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->registerAudioEnableStateChangedListener(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioEnableStateChangedListener;)V

    .line 122
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mDisplayType:Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->isEnabled()Z

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->updateDisplayStyle(Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;Z)V

    return-void
.end method

.method public onReportAudioLevel([I)V
    .locals 5

    .line 199
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 204
    :cond_0
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mIsUpdated:Z

    if-eqz v0, :cond_1

    .line 207
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->resetAudioLevel()V

    :cond_1
    const/4 v0, 0x0

    move v1, v0

    .line 211
    :goto_0
    array-length v2, p1

    const/4 v3, 0x2

    if-ge v1, v2, :cond_3

    if-ge v1, v3, :cond_3

    .line 212
    aget v2, p1, v1

    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mAudioLevel:[I

    aget v4, v3, v1

    if-le v2, v4, :cond_2

    .line 213
    aput v2, v3, v1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 216
    :cond_3
    array-length p1, p1

    if-ge p1, v3, :cond_4

    .line 217
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->mAudioLevel:[I

    aget p1, p0, v0

    const/4 v0, 0x1

    aput p1, p0, v0

    :cond_4
    return-void
.end method

.method public onUpdateDisplayRequested()V
    .locals 0

    .line 223
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;->updateAudioLevelGauge()V

    return-void
.end method
