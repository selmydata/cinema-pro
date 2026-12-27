.class public Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;
.super Landroid/widget/LinearLayout;
.source "SpiritLevelView.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/util/SpiritLevelMonitor$SpiritLevelListener;
.implements Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;
    }
.end annotation


# static fields
.field private static final MAX_INDICATOR_RANGE:F = 20.0f

.field private static final MIN_INDICATOR_RANGE:F = -20.0f


# instance fields
.field private mHorizontalTiltAngleView:Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;

.field private volatile mOrientation:I

.field private volatile mPitch:F

.field private volatile mRoll:F

.field private volatile mRollOffset:F

.field private final mSpiritLevelMonitor:Lcom/sonymobile/cinemapro/util/SpiritLevelMonitor;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 55
    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 59
    invoke-direct {p0, p1, p2, v0}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 40
    iput p2, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mOrientation:I

    const/high16 p2, 0x7fc00000    # Float.NaN

    .line 42
    iput p2, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mPitch:F

    .line 44
    iput p2, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mRoll:F

    const/4 p2, 0x0

    .line 46
    iput p2, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mRollOffset:F

    .line 64
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/SpiritLevelMonitor;->getInstance(Landroid/content/Context;)Lcom/sonymobile/cinemapro/util/SpiritLevelMonitor;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mSpiritLevelMonitor:Lcom/sonymobile/cinemapro/util/SpiritLevelMonitor;

    return-void
.end method


# virtual methods
.method protected onFinishInflate()V
    .locals 2

    .line 69
    invoke-super {p0}, Landroid/widget/LinearLayout;->onFinishInflate()V

    const v0, 0x7f09022b

    .line 70
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mHorizontalTiltAngleView:Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;

    .line 71
    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mRoll:F

    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mRollOffset:F

    sub-float/2addr v1, p0

    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->setAngle(IF)V

    return-void
.end method

.method public onSpiritLevelChanged(IFF)V
    .locals 0

    .line 89
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mOrientation:I

    .line 90
    iput p2, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mPitch:F

    .line 91
    iput p3, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mRoll:F

    return-void
.end method

.method public onUpdateDisplayRequested()V
    .locals 3

    .line 96
    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mOrientation:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    const/4 v2, 0x3

    if-eq v0, v2, :cond_1

    const/4 v2, 0x4

    if-eq v0, v2, :cond_0

    goto :goto_0

    .line 110
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mHorizontalTiltAngleView:Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;

    iget v2, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mRoll:F

    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mRollOffset:F

    sub-float/2addr v2, p0

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->setAngle(IF)V

    goto :goto_0

    .line 106
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mHorizontalTiltAngleView:Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;

    const/high16 v0, -0x3e600000    # -20.0f

    invoke-virtual {p0, v1, v0}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->setAngle(IF)V

    goto :goto_0

    .line 102
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mHorizontalTiltAngleView:Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;

    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mRoll:F

    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mRollOffset:F

    sub-float/2addr v1, p0

    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->setAngle(IF)V

    goto :goto_0

    .line 98
    :cond_3
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mHorizontalTiltAngleView:Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-virtual {p0, v1, v0}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->setAngle(IF)V

    :goto_0
    return-void
.end method

.method public onVisibilityAggregated(Z)V
    .locals 1

    .line 76
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onVisibilityAggregated(Z)V

    if-eqz p1, :cond_0

    .line 78
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_SPIRIT_LEVEL_USER_CALIBRATION_OFFSET:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mRollOffset:F

    .line 80
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mSpiritLevelMonitor:Lcom/sonymobile/cinemapro/util/SpiritLevelMonitor;

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/util/SpiritLevelMonitor;->registerSpiritLevelListener(Lcom/sonymobile/cinemapro/util/SpiritLevelMonitor$SpiritLevelListener;)V

    goto :goto_0

    .line 82
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;->mSpiritLevelMonitor:Lcom/sonymobile/cinemapro/util/SpiritLevelMonitor;

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/util/SpiritLevelMonitor;->unregisterSpiritLevelListener(Lcom/sonymobile/cinemapro/util/SpiritLevelMonitor$SpiritLevelListener;)V

    :goto_0
    return-void
.end method
