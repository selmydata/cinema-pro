.class public Lcom/sonymobile/album/cinema/common/view/ClickTicker;
.super Ljava/lang/Object;
.source "ClickTicker.java"


# static fields
.field private static final RATIO:J = 0x1f4L

.field private static sDisallow:Z = false

.field private static final sHandler:Landroid/os/Handler;


# direct methods
.method static bridge synthetic -$$Nest$sfputsDisallow(Z)V
    .locals 0

    sput-boolean p0, Lcom/sonymobile/album/cinema/common/view/ClickTicker;->sDisallow:Z

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 44
    new-instance v0, Lcom/sonymobile/album/cinema/common/view/ClickTicker$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/sonymobile/album/cinema/common/view/ClickTicker$1;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/sonymobile/album/cinema/common/view/ClickTicker;->sHandler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static tick()Z
    .locals 5

    .line 55
    sget-boolean v0, Lcom/sonymobile/album/cinema/common/view/ClickTicker;->sDisallow:Z

    if-nez v0, :cond_0

    const/4 v1, 0x1

    .line 59
    sput-boolean v1, Lcom/sonymobile/album/cinema/common/view/ClickTicker;->sDisallow:Z

    .line 60
    sget-object v1, Lcom/sonymobile/album/cinema/common/view/ClickTicker;->sHandler:Landroid/os/Handler;

    const/4 v2, 0x0

    const-wide/16 v3, 0x1f4

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_0
    return v0
.end method
