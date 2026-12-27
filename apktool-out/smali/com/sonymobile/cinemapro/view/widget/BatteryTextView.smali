.class public Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;
.super Landroidx/appcompat/widget/AppCompatTextView;
.source "BatteryTextView.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;
.implements Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;


# static fields
.field private static final BLINK_MILLIS:J = 0x1f4L


# instance fields
.field private mBattery:Ljava/lang/String;

.field private mIsLowBattery:Z

.field private mNormalColor:I

.field private mWarningColor:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 41
    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 45
    invoke-direct {p0, p1, p2, v0}, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 29
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f1002c8

    .line 30
    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;->mBattery:Ljava/lang/String;

    const p2, 0x7f060056

    .line 51
    invoke-static {p1, p2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p2

    iput p2, p0, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;->mNormalColor:I

    const p2, 0x7f060057

    .line 53
    invoke-static {p1, p2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;->mWarningColor:I

    return-void
.end method

.method private setBattery(Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;I)V
    .locals 3

    .line 57
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f10013d

    .line 58
    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 57
    invoke-static {v0, v1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;->mBattery:Ljava/lang/String;

    .line 59
    sget-object p2, Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;->NORMAL:Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;

    if-eq p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;->mIsLowBattery:Z

    return-void
.end method

.method private updateBattery()V
    .locals 4

    .line 63
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;->mIsLowBattery:Z

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    rem-long/2addr v0, v2

    const-wide/16 v2, 0x1f4

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    .line 64
    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;->mBattery:Ljava/lang/String;

    .line 65
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 68
    :cond_1
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;->mIsLowBattery:Z

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;->mWarningColor:I

    goto :goto_1

    :cond_2
    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;->mNormalColor:I

    :goto_1
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;->setTextColor(I)V

    return-void
.end method


# virtual methods
.method public onBatteryStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;I)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    if-gez p2, :cond_1

    const/4 p2, 0x0

    :cond_1
    const/16 v0, 0x64

    if-le p2, v0, :cond_2

    move p2, v0

    .line 91
    :cond_2
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;->setBattery(Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;I)V

    return-void
.end method

.method public onThermalStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V
    .locals 0

    return-void
.end method

.method public onUpdateDisplayRequested()V
    .locals 0

    .line 96
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;->updateBattery()V

    return-void
.end method
