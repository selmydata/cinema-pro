.class public Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;
.super Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;
.source "RotateActionTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/ui/action/RotateActionTask$Callback;
    }
.end annotation


# static fields
.field public static final REQUEST_CONTENTS_ACCESS:I = 0x3e8


# instance fields
.field private final mCallBack:Lcom/sonymobile/album/cinema/ui/action/RotateActionTask$Callback;

.field private final mContentResolver:Landroid/content/ContentResolver;

.field private final mContext:Landroid/content/Context;

.field protected mPair:Landroidx/core/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/core/util/Pair<",
            "Landroid/net/Uri;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/sonymobile/album/cinema/ui/action/RotateActionTask$Callback;Landroidx/core/util/Pair;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/sonymobile/album/cinema/ui/action/RotateActionTask$Callback;",
            "Landroidx/core/util/Pair<",
            "Landroid/net/Uri;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;-><init>()V

    .line 46
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;->mContext:Landroid/content/Context;

    .line 47
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;->mContentResolver:Landroid/content/ContentResolver;

    .line 48
    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;->mCallBack:Lcom/sonymobile/album/cinema/ui/action/RotateActionTask$Callback;

    .line 49
    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;->mPair:Landroidx/core/util/Pair;

    return-void
.end method

.method private rotate(Landroid/net/Uri;I)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 63
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;->mContentResolver:Landroid/content/ContentResolver;

    const-string v2, "rw"

    invoke-virtual {v1, p1, v2}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    if-nez p1, :cond_2

    if-eqz p1, :cond_1

    .line 68
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/app/RecoverableSecurityException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return v0

    .line 67
    :cond_2
    :try_start_1
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-static {v1, p2}, Lcom/sonymobile/album/cinema/util/ExifUtils;->setOrientationInDegree(Ljava/io/FileDescriptor;I)Z

    move-result p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_3

    .line 68
    :try_start_2
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Landroid/app/RecoverableSecurityException; {:try_start_2 .. :try_end_2} :catch_0

    :cond_3
    return p2

    :catchall_0
    move-exception p2

    if-eqz p1, :cond_4

    .line 63
    :try_start_3
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_0
    throw p2
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Landroid/app/RecoverableSecurityException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p1

    .line 71
    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;->mCallBack:Lcom/sonymobile/album/cinema/ui/action/RotateActionTask$Callback;

    if-eqz p2, :cond_5

    .line 72
    invoke-virtual {p1}, Landroid/app/RecoverableSecurityException;->getUserAction()Landroid/app/RemoteAction;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/RemoteAction;->getActionIntent()Landroid/app/PendingIntent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object p1

    .line 73
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;->mCallBack:Lcom/sonymobile/album/cinema/ui/action/RotateActionTask$Callback;

    invoke-interface {p0, p1}, Lcom/sonymobile/album/cinema/ui/action/RotateActionTask$Callback;->onContentsAccessFailed(Landroid/content/IntentSender;)V

    :catch_1
    :cond_5
    return v0
.end method


# virtual methods
.method protected doInBackground()V
    .locals 2

    .line 54
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;->mPair:Landroidx/core/util/Pair;

    iget-object v0, v0, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Landroid/net/Uri;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;->mPair:Landroidx/core/util/Pair;

    iget-object v1, v1, Landroidx/core/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;->rotate(Landroid/net/Uri;I)Z

    move-result p0

    if-nez p0, :cond_0

    .line 55
    const-string p0, "Rotate action failed."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    :cond_0
    return-void
.end method
