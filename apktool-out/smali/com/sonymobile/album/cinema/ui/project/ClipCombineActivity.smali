.class public Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;
.super Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;
.source "ClipCombineActivity.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# static fields
.field private static final ACTION_COMBINE_CLIPS:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.action.COMBINE_CLIPS"

.field private static final ACTION_SHOW_PROGRESS:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.action.SHOW_PROGRESS"

.field private static final CANCEL_BUTTON_NONE:I = 0x0

.field public static final EXTRA_FORMAT:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.FORMAT"

.field private static final EXTRA_IS_TASK_CANCELLED:Ljava/lang/String; = "IS_TASK_CANCELLED"

.field private static final EXTRA_PARENT_INTENT:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.PARENT_INTENT"

.field public static final EXTRA_PROJECT_KEY:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.PROJECT_KEY"

.field private static final EXTRA_STORAGE_TYPE:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

.field private static final EXTRA_VIDEO_URIS:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.VIDEO_URIS"

.field public static final RESULT_ERROR:I = 0x1

.field public static final RESULT_ERROR_STORAGE_FULL:I = 0x2


# instance fields
.field private final mChangeListener:Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;

.field private mIsCancelled:Z

.field private final mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

.field private mService:Lcom/sonymobile/album/cinema/service/IVideoCombineService;


# direct methods
.method static bridge synthetic -$$Nest$fgetmIsCancelled(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mIsCancelled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmProgressDialogHelper(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;)Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIsCancelled(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mIsCancelled:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mcancelCombineService(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->cancelCombineService()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdismissProgressDialog(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->dismissProgressDialog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetResult(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;ILjava/lang/String;Landroid/net/Uri;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->setResult(ILjava/lang/String;Landroid/net/Uri;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowCancelingDialog(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->showCancelingDialog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowCombineDialog(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->showCombineDialog()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;-><init>()V

    .line 67
    new-instance v0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    .line 69
    new-instance v0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;-><init>(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mChangeListener:Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;

    const/4 v0, 0x0

    .line 126
    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mIsCancelled:Z

    return-void
.end method

.method private addListenerCombineService()V
    .locals 1

    .line 211
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mService:Lcom/sonymobile/album/cinema/service/IVideoCombineService;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mChangeListener:Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;

    invoke-interface {v0, p0}, Lcom/sonymobile/album/cinema/service/IVideoCombineService;->addListener(Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private cancelCombineService()V
    .locals 0

    .line 265
    :try_start_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mService:Lcom/sonymobile/album/cinema/service/IVideoCombineService;

    invoke-interface {p0}, Lcom/sonymobile/album/cinema/service/IVideoCombineService;->cancel()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private connect()V
    .locals 2

    .line 205
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/sonymobile/album/cinema/service/VideoCombineService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v1, 0x81

    .line 206
    invoke-virtual {p0, v0, p0, v1}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method

.method private dismissProgressDialog()V
    .locals 1

    .line 296
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 297
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->dismiss()V

    :cond_0
    return-void
.end method

.method public static getCombineClipsActionIntent(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;Ljava/util/ArrayList;Landroid/app/PendingIntent;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/content/Intent;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;",
            "Landroid/app/PendingIntent;",
            "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;",
            ")",
            "Landroid/content/Intent;"
        }
    .end annotation

    .line 130
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 131
    const-string p0, "com.sonymobile.album.cinema.intent.action.COMBINE_CLIPS"

    invoke-virtual {v0, p0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p0, 0x4000000

    .line 132
    invoke-virtual {v0, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 p0, 0x20000000

    .line 133
    invoke-virtual {v0, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 134
    const-string p0, "com.sonymobile.album.cinema.intent.extra.PROJECT_KEY"

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 135
    const-string p0, "com.sonymobile.album.cinema.intent.extra.FORMAT"

    invoke-virtual {v0, p0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    .line 136
    const-string p0, "com.sonymobile.album.cinema.intent.extra.VIDEO_URIS"

    invoke-virtual {v0, p0, p3}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 137
    const-string p0, "com.sonymobile.album.cinema.intent.extra.PARENT_INTENT"

    invoke-virtual {v0, p0, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 138
    const-string p0, "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

    invoke-virtual {v0, p0, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    return-object v0
.end method

.method public static getShowProgressActionIntent(Landroid/content/Context;Landroid/app/PendingIntent;)Landroid/content/Intent;
    .locals 2

    .line 143
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 p0, 0x4000000

    .line 144
    invoke-virtual {v0, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 p0, 0x20000000

    .line 145
    invoke-virtual {v0, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 146
    const-string p0, "com.sonymobile.album.cinema.intent.action.SHOW_PROGRESS"

    invoke-virtual {v0, p0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 147
    const-string p0, "com.sonymobile.album.cinema.intent.extra.PARENT_INTENT"

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    return-object v0
.end method

.method private isCombiningCombineService()Z
    .locals 0

    .line 227
    :try_start_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mService:Lcom/sonymobile/album/cinema/service/IVideoCombineService;

    invoke-interface {p0}, Lcom/sonymobile/album/cinema/service/IVideoCombineService;->isCombining()Z

    move-result p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method private removeListenerCombineService()V
    .locals 1

    .line 219
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mService:Lcom/sonymobile/album/cinema/service/IVideoCombineService;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mChangeListener:Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;

    invoke-interface {v0, p0}, Lcom/sonymobile/album/cinema/service/IVideoCombineService;->removeListener(Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private setResult(ILjava/lang/String;Landroid/net/Uri;)V
    .locals 2

    .line 302
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 303
    invoke-virtual {v0, p3}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 304
    const-string v1, "com.sonymobile.album.cinema.intent.extra.PROJECT_KEY"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 305
    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->setResult(ILandroid/content/Intent;)V

    .line 306
    invoke-static {p0, p3}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->releasePending(Landroid/content/Context;Landroid/net/Uri;)V

    return-void
.end method

.method private showCancelingDialog()V
    .locals 7

    .line 287
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 288
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    sget v2, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_create_txt:I

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_delete_progress_txt:I

    .line 291
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 289
    invoke-virtual/range {v1 .. v6}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->showWithHorizontalBar(ILandroid/content/DialogInterface$OnClickListener;ZILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method private showCombineDialog()V
    .locals 7

    .line 272
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 273
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    sget v2, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_create_txt:I

    new-instance v3, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$2;

    invoke-direct {v3, p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$2;-><init>(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;)V

    sget v5, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_button_cancel_txt:I

    const/4 v6, 0x0

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->showWithHorizontalBar(ILandroid/content/DialogInterface$OnClickListener;ZILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method private startCombine()V
    .locals 11

    .line 234
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.sonymobile.album.cinema.intent.extra.PROJECT_KEY"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 235
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.sonymobile.album.cinema.intent.extra.FORMAT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v4

    .line 237
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.sonymobile.album.cinema.intent.extra.VIDEO_URIS"

    const-class v2, Landroid/net/Uri;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getParcelableArrayListExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/ArrayList;

    move-result-object v6

    .line 239
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.sonymobile.album.cinema.intent.extra.PARENT_INTENT"

    const-class v2, Landroid/app/PendingIntent;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/app/PendingIntent;

    .line 241
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

    const-class v2, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-eqz v8, :cond_1

    if-eqz v3, :cond_1

    .line 242
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz v6, :cond_1

    .line 243
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 248
    :cond_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyyMMddHHmmss"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 249
    new-instance v1, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-direct {v1, v9, v10}, Ljava/util/Date;-><init>(J)V

    .line 250
    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 251
    const-string v1, ""

    .line 252
    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 253
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "MOV_CINEMA_FINAL_FILMS_"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "_"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ".mp4"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 256
    invoke-static {p0, v8, v1, v0}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->insertVideoMedia(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    .line 259
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static/range {v2 .. v8}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->start(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;Landroid/net/Uri;Ljava/util/ArrayList;Landroid/app/PendingIntent;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    return-void

    .line 244
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->finish()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 153
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onCreate(Landroid/os/Bundle;)V

    if-eqz p1, :cond_0

    .line 155
    const-string v0, "IS_TASK_CANCELLED"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mIsCancelled:Z

    .line 157
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->connect()V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 168
    invoke-super {p0}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onDestroy()V

    .line 170
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->dismissProgressDialog()V

    .line 171
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mService:Lcom/sonymobile/album/cinema/service/IVideoCombineService;

    if-eqz v0, :cond_0

    .line 172
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->removeListenerCombineService()V

    .line 173
    invoke-virtual {p0, p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->unbindService(Landroid/content/ServiceConnection;)V

    const/4 v0, 0x0

    .line 174
    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mService:Lcom/sonymobile/album/cinema/service/IVideoCombineService;

    :cond_0
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    .line 162
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 163
    const-string v0, "IS_TASK_CANCELLED"

    iget-boolean p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mIsCancelled:Z

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    .line 180
    check-cast p2, Lcom/sonymobile/album/cinema/service/IVideoCombineService;

    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mService:Lcom/sonymobile/album/cinema/service/IVideoCombineService;

    .line 182
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "com.sonymobile.album.cinema.intent.action.COMBINE_CLIPS"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 184
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->addListenerCombineService()V

    .line 185
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->isCombiningCombineService()Z

    move-result p1

    if-nez p1, :cond_2

    .line 186
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->startCombine()V

    goto :goto_0

    .line 188
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "com.sonymobile.album.cinema.intent.action.SHOW_PROGRESS"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 189
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->isCombiningCombineService()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 190
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->addListenerCombineService()V

    goto :goto_0

    .line 192
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->finish()V

    :cond_2
    :goto_0
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    const/4 p1, 0x0

    .line 200
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->mService:Lcom/sonymobile/album/cinema/service/IVideoCombineService;

    .line 201
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->finish()V

    return-void
.end method
