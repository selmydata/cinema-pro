.class public Lcom/sonymobile/album/cinema/util/AndroidIntents;
.super Ljava/lang/Object;
.source "AndroidIntents.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static createAttachDataIntent(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;
    .locals 2

    .line 129
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.ATTACH_DATA"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 130
    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p0, 0x1

    .line 131
    invoke-virtual {v0, p0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    return-object v0
.end method

.method private static createChosenComponentIntentSender(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;I)Landroid/content/IntentSender;
    .locals 2

    .line 138
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/sonymobile/album/cinema/receiver/ChosenComponentReceiver;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 139
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    if-eqz p2, :cond_0

    .line 141
    const-string p1, "com.sonymobile.album.cinema.intent.extra.SCREEN_NAME"

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->name()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_0
    if-eqz p3, :cond_1

    .line 144
    const-string p1, "com.sonymobile.album.cinema.intent.extra.CONTENT_TYPE"

    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->name()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 146
    :cond_1
    const-string p1, "com.sonymobile.album.cinema.intent.extra.NUMBER_OF_CONTENTS"

    invoke-virtual {v0, p1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/16 p1, 0x28c

    const/high16 p2, 0xc000000

    .line 147
    invoke-static {p0, p1, v0, p2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 151
    invoke-virtual {p0}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static createSendActionIntent(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;
    .locals 2

    .line 111
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 112
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 113
    const-string p1, "android.intent.extra.STREAM"

    invoke-virtual {v0, p1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 p0, 0x1

    .line 114
    invoke-virtual {v0, p0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    return-object v0
.end method

.method private static createSendMultipleActionIntent(Ljava/util/ArrayList;Ljava/lang/String;)Landroid/content/Intent;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Landroid/content/Intent;"
        }
    .end annotation

    .line 120
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 121
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 122
    const-string p1, "android.intent.action.SEND_MULTIPLE"

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 123
    const-string p1, "android.intent.extra.STREAM"

    invoke-virtual {v0, p1, p0}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    const/4 p0, 0x1

    .line 124
    invoke-virtual {v0, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    return-object v0
.end method

.method private static startActivity(Landroid/content/Context;Landroid/content/Intent;)Z
    .locals 0

    .line 93
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public static startAppSettingsActivity(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .line 34
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 35
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 36
    invoke-static {p0, v0}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->startActivity(Landroid/content/Context;Landroid/content/Intent;)Z

    return-void
.end method

.method public static startAttachDataChooserActivity(Landroid/content/Context;Ljava/lang/CharSequence;Landroid/net/Uri;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V
    .locals 2

    .line 103
    const-string v0, "com.sonymobile.album.cinema.intent.action.ATTACH_DATA_COMPONENT_CHOSE"

    const/4 v1, 0x1

    invoke-static {p0, v0, p4, p5, v1}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->createChosenComponentIntentSender(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;I)Landroid/content/IntentSender;

    move-result-object p4

    .line 106
    invoke-static {p2, p3}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->createAttachDataIntent(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    .line 107
    invoke-static {p2, p1, p4}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;Landroid/content/IntentSender;)Landroid/content/Intent;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->startActivity(Landroid/content/Context;Landroid/content/Intent;)Z

    return-void
.end method

.method public static startSendActivity(Landroid/content/Context;Landroid/content/ComponentName;Landroid/net/Uri;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V
    .locals 7

    const/4 v0, 0x1

    .line 66
    new-array v3, v0, [Landroid/net/Uri;

    const/4 v0, 0x0

    aput-object p2, v3, v0

    move-object v1, p0

    move-object v2, p1

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-static/range {v1 .. v6}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->startSendActivity(Landroid/content/Context;Landroid/content/ComponentName;[Landroid/net/Uri;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V

    return-void
.end method

.method private static startSendActivity(Landroid/content/Context;Landroid/content/ComponentName;[Landroid/net/Uri;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V
    .locals 2

    .line 74
    array-length v0, p2

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    .line 75
    aget-object v0, p2, v0

    invoke-static {v0, p3}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->createSendActionIntent(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p3

    goto :goto_0

    .line 77
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 78
    invoke-static {v0, p2}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 79
    invoke-static {v0, p3}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->createSendMultipleActionIntent(Ljava/util/ArrayList;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p3

    .line 81
    :goto_0
    invoke-virtual {p3, p1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 82
    invoke-static {p0, p3}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->startActivity(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 83
    invoke-static {}, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->create()Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;

    move-result-object p0

    .line 84
    invoke-virtual {p0, p4}, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->from(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;

    move-result-object p0

    .line 85
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->to(Landroid/content/ComponentName;)Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;

    move-result-object p0

    array-length p1, p2

    .line 86
    invoke-virtual {p0, p5, p1}, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->contents(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;I)Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;

    move-result-object p0

    .line 87
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddSendActionEvent;->send()V

    :cond_1
    return-void
.end method

.method public static startSendChooserActivity(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V
    .locals 2

    const/4 v0, 0x1

    .line 42
    new-array v0, v0, [Landroid/net/Uri;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-static {p0, v0, p2, p3, p4}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->startSendChooserActivity(Landroid/content/Context;[Landroid/net/Uri;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V

    return-void
.end method

.method public static startSendChooserActivity(Landroid/content/Context;[Landroid/net/Uri;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V
    .locals 2

    .line 49
    const-string v0, "com.sonymobile.album.cinema.intent.action.SEND_COMPONENT_CHOSE"

    array-length v1, p1

    invoke-static {p0, v0, p3, p4, v1}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->createChosenComponentIntentSender(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;I)Landroid/content/IntentSender;

    move-result-object p3

    .line 52
    array-length p4, p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p4, v0, :cond_0

    const/4 p4, 0x0

    .line 53
    aget-object p1, p1, p4

    invoke-static {p1, p2}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->createSendActionIntent(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 54
    invoke-static {p1, v1, p3}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;Landroid/content/IntentSender;)Landroid/content/Intent;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->startActivity(Landroid/content/Context;Landroid/content/Intent;)Z

    goto :goto_0

    .line 56
    :cond_0
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    .line 57
    invoke-static {p4, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 58
    invoke-static {p4, p2}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->createSendMultipleActionIntent(Ljava/util/ArrayList;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 59
    invoke-static {p1, v1, p3}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;Landroid/content/IntentSender;)Landroid/content/Intent;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->startActivity(Landroid/content/Context;Landroid/content/Intent;)Z

    :goto_0
    return-void
.end method
