.class public Lcom/sonymobile/cinemapro/view/widget/MemoryView;
.super Landroidx/appcompat/widget/LinearLayoutCompat;
.source "MemoryView.java"

# interfaces
.implements Lcom/sonyericsson/cameracommon/storage/Storage$StorageStateListener;
.implements Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;
.implements Lcom/sonymobile/cinemapro/RecordingFileSizeMonitor$RecordingFileSizeChangedListener;


# static fields
.field private static final BLINK_MILLIS:J = 0x1f4L

.field private static final REMAINING_TIME_LOW:J = 0x258L


# instance fields
.field private mAvailableSize:J

.field private mIsLowStorage:Z

.field private mMemory:Ljava/lang/String;

.field private mMemoryImageView:Landroid/widget/ImageView;

.field private mMemoryTextView:Landroid/widget/TextView;

.field private mMinFileSize:J

.field private mNormalColor:I

.field private mRemainingMemoryFormat:Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

.field private mStorageStatusChanged:Z

.field private mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

.field private mWarningColor:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 62
    invoke-direct {p0, p1}, Landroidx/appcompat/widget/LinearLayoutCompat;-><init>(Landroid/content/Context;)V

    .line 38
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f1002c8

    .line 39
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mMemory:Ljava/lang/String;

    .line 41
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f060056

    invoke-virtual {p1, v0}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mNormalColor:I

    .line 43
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f060057

    invoke-virtual {p1, v0}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mWarningColor:I

    .line 47
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/LinearLayoutCompat;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 38
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f1002c8

    .line 39
    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mMemory:Ljava/lang/String;

    .line 41
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f060056

    invoke-virtual {p1, p2}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mNormalColor:I

    .line 43
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f060057

    invoke-virtual {p1, p2}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mWarningColor:I

    .line 47
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 70
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/LinearLayoutCompat;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 38
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f1002c8

    .line 39
    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mMemory:Ljava/lang/String;

    .line 41
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f060056

    invoke-virtual {p1, p2}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mNormalColor:I

    .line 43
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f060057

    invoke-virtual {p1, p2}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mWarningColor:I

    .line 47
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-void
.end method

.method private getAvailableSecond()Ljava/util/Optional;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 120
    iget-wide v0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mMinFileSize:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    .line 121
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 124
    :cond_0
    iget-wide v4, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mAvailableSize:J

    const-wide/32 v6, 0x493e0

    sub-long/2addr v4, v6

    cmp-long p0, v4, v2

    if-gez p0, :cond_1

    goto :goto_0

    :cond_1
    move-wide v2, v4

    .line 128
    :goto_0
    div-long/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method private setMemory()V
    .locals 2

    .line 83
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mRemainingMemoryFormat:Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    sget-object v1, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->TIME:Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    if-ne v0, v1, :cond_0

    .line 84
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->setMemoryByTime()V

    goto :goto_0

    .line 86
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->setMemoryByCapacity()V

    :goto_0
    return-void
.end method

.method private setMemoryByCapacity()V
    .locals 4

    .line 92
    iget-wide v0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mAvailableSize:J

    long-to-double v0, v0

    const-wide v2, 0x412e848000000000L    # 1000000.0

    div-double/2addr v0, v2

    .line 94
    new-instance v2, Ljava/math/BigDecimal;

    invoke-direct {v2, v0, v1}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 v0, 0x1

    const/4 v1, 0x4

    invoke-virtual {v2, v0, v1}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v0

    .line 95
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f100174

    .line 96
    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 95
    invoke-static {v1, v2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mMemory:Ljava/lang/String;

    return-void
.end method

.method private setMemoryByTime()V
    .locals 7

    .line 100
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->getAvailableSecond()Ljava/util/Optional;

    move-result-object v0

    .line 101
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 105
    :cond_0
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    const/4 v2, 0x0

    if-gtz v1, :cond_1

    .line 106
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->getContext()Landroid/content/Context;

    move-result-object v1

    const v3, 0x7f100298

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mMemory:Ljava/lang/String;

    goto :goto_0

    .line 108
    :cond_1
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    const-wide/16 v5, 0x258

    cmp-long v1, v3, v5

    if-gez v1, :cond_2

    .line 109
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->getContext()Landroid/content/Context;

    move-result-object v1

    const v3, 0x7f100299

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mMemory:Ljava/lang/String;

    goto :goto_0

    .line 112
    :cond_2
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const-wide/16 v3, 0xe10

    div-long/2addr v1, v3

    const-wide/16 v3, 0x18

    rem-long/2addr v1, v3

    .line 113
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    const-wide/16 v5, 0x3c

    div-long/2addr v3, v5

    rem-long/2addr v3, v5

    const-wide/16 v5, 0xa

    div-long/2addr v3, v5

    mul-long/2addr v3, v5

    .line 114
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->getContext()Landroid/content/Context;

    move-result-object v5

    const v6, 0x7f10029a

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 115
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 114
    invoke-static {v0, v5, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mMemory:Ljava/lang/String;

    :goto_0
    return-void
.end method

.method private setStorageStatus()V
    .locals 6

    .line 132
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->getAvailableSecond()Ljava/util/Optional;

    move-result-object v0

    .line 133
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 134
    iget-boolean v1, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mIsLowStorage:Z

    .line 135
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    const-wide/16 v4, 0x258

    cmp-long v0, v2, v4

    const/4 v2, 0x1

    if-gez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mIsLowStorage:Z

    if-eq v1, v0, :cond_1

    .line 137
    iput-boolean v2, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mStorageStatusChanged:Z

    :cond_1
    return-void
.end method

.method private updateMemory()V
    .locals 4

    .line 143
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mIsLowStorage:Z

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    rem-long/2addr v0, v2

    const-wide/16 v2, 0x1f4

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    .line 144
    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mMemory:Ljava/lang/String;

    .line 145
    :goto_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mMemoryTextView:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 146
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mMemoryTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    :cond_1
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mStorageStatusChanged:Z

    if-eqz v0, :cond_5

    const/4 v0, 0x0

    .line 150
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mStorageStatusChanged:Z

    .line 151
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mMemoryTextView:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mIsLowStorage:Z

    if-eqz v1, :cond_2

    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mWarningColor:I

    goto :goto_1

    :cond_2
    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mNormalColor:I

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 152
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne v0, v1, :cond_3

    .line 153
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mMemoryImageView:Landroid/widget/ImageView;

    const v0, 0x7f0800fd

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_2

    .line 154
    :cond_3
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne v0, v1, :cond_4

    .line 155
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mMemoryImageView:Landroid/widget/ImageView;

    const v0, 0x7f0800ff

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_2

    .line 157
    :cond_4
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mMemoryImageView:Landroid/widget/ImageView;

    const v0, 0x106000d

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_5
    :goto_2
    return-void
.end method


# virtual methods
.method protected onFinishInflate()V
    .locals 1

    .line 75
    invoke-super {p0}, Landroidx/appcompat/widget/LinearLayoutCompat;->onFinishInflate()V

    const v0, 0x7f0901b4

    .line 77
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mMemoryTextView:Landroid/widget/TextView;

    const v0, 0x7f0901b3

    .line 78
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mMemoryImageView:Landroid/widget/ImageView;

    const/4 v0, 0x1

    .line 79
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mStorageStatusChanged:Z

    return-void
.end method

.method public onRecordingFileSizeChanged(J)V
    .locals 0

    .line 189
    iput-wide p1, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mMinFileSize:J

    .line 190
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->setMemory()V

    .line 191
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->setStorageStatus()V

    return-void
.end method

.method public onStorageSizeChanged(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;J)V
    .locals 2

    .line 171
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-eq p1, v0, :cond_0

    return-void

    .line 174
    :cond_0
    iput-wide p2, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mAvailableSize:J

    const-wide/16 v0, 0x0

    cmp-long p1, p2, v0

    if-gez p1, :cond_1

    .line 176
    iput-wide v0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mAvailableSize:J

    .line 178
    :cond_1
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->setMemory()V

    .line 179
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->setStorageStatus()V

    return-void
.end method

.method public onStorageStateChanged(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;Lcom/sonyericsson/cameracommon/storage/Storage$StorageReadyState;)V
    .locals 0

    return-void
.end method

.method public onUpdateDisplayRequested()V
    .locals 0

    .line 184
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->updateMemory()V

    return-void
.end method

.method public setRemainingMemoryFormatType(Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;)V
    .locals 0

    .line 195
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mRemainingMemoryFormat:Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    .line 196
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->setMemory()V

    return-void
.end method

.method public updateMemoryType(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;J)V
    .locals 1

    .line 200
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    const/4 v0, 0x1

    .line 201
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->mStorageStatusChanged:Z

    .line 202
    invoke-virtual {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->onStorageSizeChanged(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;J)V

    return-void
.end method
