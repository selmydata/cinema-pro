.class public Lcom/sonymobile/album/cinema/receiver/ChosenComponentReceiver;
.super Landroid/content/BroadcastReceiver;
.source "ChosenComponentReceiver.java"


# static fields
.field public static final ACTION_ATTACH_DATA_COMPONENT_CHOSE:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.action.ATTACH_DATA_COMPONENT_CHOSE"

.field public static final ACTION_SEND_COMPONENT_CHOSE:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.action.SEND_COMPONENT_CHOSE"

.field public static final EXTRA_NUMBER_OF_CONTENTS:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.NUMBER_OF_CONTENTS"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    if-nez p2, :cond_0

    return-void

    .line 40
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p0

    const-string v0, "com.sonymobile.album.cinema.intent.action.SEND_COMPONENT_CHOSE"

    invoke-static {p0, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 41
    const-string p0, "android.intent.extra.CHOSEN_COMPONENT"

    const-class v0, Landroid/content/ComponentName;

    invoke-virtual {p2, p0, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/ComponentName;

    .line 43
    invoke-static {p1, p0}, Lcom/sonymobile/album/cinema/util/CinemaArchivePreferences;->setLatestSendActionDestination(Landroid/content/Context;Landroid/content/ComponentName;)V

    .line 44
    invoke-static {}, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->create()Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;

    move-result-object p1

    const-string v0, "com.sonymobile.album.cinema.intent.extra.SCREEN_NAME"

    .line 45
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->valueOf(Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {p1, v0}, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->from(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;

    move-result-object p1

    .line 47
    invoke-virtual {p1, p0}, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->to(Landroid/content/ComponentName;)Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;

    move-result-object p0

    const-string p1, "com.sonymobile.album.cinema.intent.extra.CONTENT_TYPE"

    .line 49
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    .line 48
    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->valueOf(Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    const-string v0, "com.sonymobile.album.cinema.intent.extra.NUMBER_OF_CONTENTS"

    const/4 v1, 0x0

    .line 51
    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    .line 48
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->contents(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;I)Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;

    move-result-object p0

    .line 52
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->send()V

    :cond_1
    return-void
.end method
