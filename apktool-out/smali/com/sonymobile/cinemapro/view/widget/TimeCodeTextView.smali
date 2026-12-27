.class public Lcom/sonymobile/cinemapro/view/widget/TimeCodeTextView;
.super Landroidx/appcompat/widget/AppCompatTextView;
.source "TimeCodeTextView.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;


# static fields
.field private static final DIV_HOUR:I = 0xe10

.field private static final DIV_MIN:I = 0x3c

.field private static final MILLI:I = 0x3e8


# instance fields
.field private mTimeCode:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 26
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/TimeCodeTextView;->mTimeCode:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 26
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/TimeCodeTextView;->mTimeCode:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 26
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/TimeCodeTextView;->mTimeCode:Ljava/lang/String;

    return-void
.end method

.method private updateTimeCode()V
    .locals 2

    .line 60
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/TimeCodeTextView;->mTimeCode:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/TimeCodeTextView;->mTimeCode:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/TimeCodeTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 63
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/TimeCodeTextView;->mTimeCode:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/TimeCodeTextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public onUpdateDisplayRequested()V
    .locals 0

    .line 68
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/TimeCodeTextView;->updateTimeCode()V

    return-void
.end method

.method public setTimeCode(JI)V
    .locals 6

    const-wide/16 v0, 0x3e8

    .line 48
    div-long v0, p1, v0

    const-wide/16 v2, 0xe10

    .line 49
    div-long v4, v0, v2

    .line 50
    rem-long/2addr v0, v2

    long-to-int v0, v0

    div-int/lit8 v1, v0, 0x3c

    .line 51
    rem-int/lit8 v0, v0, 0x3c

    long-to-int p1, p1

    const/16 p2, 0x3e8

    .line 52
    rem-int/2addr p1, p2

    .line 53
    div-int/2addr p2, p3

    div-int/2addr p1, p2

    .line 54
    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/TimeCodeTextView;->getContext()Landroid/content/Context;

    move-result-object p3

    const v2, 0x7f1002ca

    .line 55
    invoke-virtual {p3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 56
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v2, v1, v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 54
    invoke-static {p2, p3, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/TimeCodeTextView;->mTimeCode:Ljava/lang/String;

    return-void
.end method
