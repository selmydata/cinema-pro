.class public Lcom/sonyericsson/album/video/common/ChosenShareComponentReceiver;
.super Landroid/content/BroadcastReceiver;
.source "ChosenShareComponentReceiver.java"


# static fields
.field public static final ACTION_CHOOSE_COMPONENT:Ljava/lang/String; = "com.sonyericsson.album.video.intent.action.CHOOSE_SHARE_COMPONENT"

.field public static final REQUEST_SEND_CHOSEN_COMPONENT:I = 0x519

.field public static final SHARE_CONTENT_PATH_EXTRA:Ljava/lang/String; = "share_content_path_extra"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    if-nez p2, :cond_0

    return-void

    .line 28
    :cond_0
    const-string p0, "android.intent.extra.CHOSEN_COMPONENT"

    const-class p1, Landroid/content/ComponentName;

    invoke-virtual {p2, p0, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/ComponentName;

    .line 30
    const-string p1, "share_content_path_extra"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 32
    invoke-static {p1, p0}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->trackShareEventIfNeeded(Ljava/lang/String;Landroid/content/ComponentName;)Z

    :cond_1
    return-void
.end method
