.class Lcom/sonymobile/album/cinema/common/view/ClickTicker$1;
.super Landroid/os/Handler;
.source "ClickTicker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/common/view/ClickTicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Landroid/os/Looper;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 0

    .line 48
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    const/4 p0, 0x0

    .line 49
    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/view/ClickTicker;->-$$Nest$sfputsDisallow(Z)V

    return-void
.end method
