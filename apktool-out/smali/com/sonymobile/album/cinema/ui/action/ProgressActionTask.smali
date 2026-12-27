.class public abstract Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;
.super Ljava/lang/Object;
.source "ProgressActionTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;,
        Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;
    }
.end annotation


# instance fields
.field private mHandler:Landroid/os/Handler;

.field private mMax:I

.field private mProgress:I

.field private mProgressObserver:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;

.field private mStatus:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;


# direct methods
.method static bridge synthetic -$$Nest$fgetmMax(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->mMax:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmProgress(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->mProgress:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmProgressObserver(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;)Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->mProgressObserver:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmMax(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;I)V
    .locals 0

    iput p1, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->mMax:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmProgress(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;I)V
    .locals 0

    iput p1, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->mProgress:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmProgressObserver(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->mProgressObserver:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    sget-object v0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;->PENDING:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->mStatus:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    .line 41
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method private final getStatus()Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;
    .locals 0

    .line 108
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->mStatus:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    return-object p0
.end method

.method private runOnUiThread(Ljava/lang/Runnable;)V
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method protected abstract doInBackground()V
.end method

.method protected varargs publishProgress([Ljava/lang/Integer;)V
    .locals 1

    .line 46
    new-instance v0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$1;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$1;-><init>(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;[Ljava/lang/Integer;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public registerProgressObserver(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;)V
    .locals 3

    .line 84
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->getStatus()Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 86
    iget v1, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->mProgress:I

    iget v2, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->mMax:I

    invoke-interface {p1, v0, v1, v2}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;->onProgress(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;II)V

    .line 89
    :cond_0
    sget-object v1, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;->FINISHED:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    if-eq v0, v1, :cond_1

    .line 90
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->mProgressObserver:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;

    :cond_1
    return-void
.end method

.method public run()V
    .locals 1

    .line 60
    sget-object v0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;->RUNNING:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->mStatus:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    .line 61
    new-instance v0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$2;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$2;-><init>(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 69
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->doInBackground()V

    .line 70
    sget-object v0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;->FINISHED:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->mStatus:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    .line 71
    new-instance v0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$3;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$3;-><init>(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public unregisterProgressObserver()V
    .locals 1

    const/4 v0, 0x0

    .line 96
    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->mProgressObserver:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;

    return-void
.end method
