.class public Lcom/sonymobile/cinemapro/common/util/ArchiveIntents;
.super Ljava/lang/Object;
.source "ArchiveIntents.java"


# static fields
.field public static final ACTION_MIGRATE_CINEMA_PROJECT:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.action.MIGRATE_CINEMA_PROJECT"

.field private static final ACTION_PICK_CINEMA_PROJECT:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.action.PICK_CINEMA_PROJECT"

.field private static final ACTION_TOP_CINEMA_PROJECT:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.action.LAUNCH_ARCHIVE_TOP"

.field private static final ACTION_VIEW_CINEMA_PROJECT:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.action.VIEW_CINEMA_PROJECT"

.field private static final ACTION_VIEW_SCREEN_GRAB:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.action.VIEW_SCREEN_GRAB"

.field private static final EXTRA_ACCEPT_CTA_PRIVACY_POLICY_KEY:Ljava/lang/String; = "accept_cta_privacy_policy"

.field private static final EXTRA_IS_SHOW_OTHER_CONTENT:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.IS_SHOW_OTHER_CONTENT"

.field public static final EXTRA_PLAY_LIST_KEY:Ljava/lang/String; = "play_list"

.field public static final EXTRA_PLAY_LIST_ORDER_KEY:Ljava/lang/String; = "play_list_order"

.field public static final EXTRA_PROJECT_NAME_KEY:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME"

.field public static final EXTRA_STORAGE_TYPE:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

.field private static final EXTRA_SUGGEST_SHORTCUT:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.SUGGEST_SHORTCUT"

.field private static final MIME_TYPE_IMAGES:Ljava/lang/String; = "image/*"

.field private static final MIME_TYPE_VIDEOS:Ljava/lang/String; = "video/*"

.field private static final PLAYER_ACTIVITY_ACTION_VIEW:Ljava/lang/String; = "com.sonyericsson.album.video.action.VIEW"

.field private static final PLAYER_ACTIVITY_EXTRA_SCREEN_ORIENTATION_SENSOR:Ljava/lang/String; = "screen_orientation_sensor"

.field private static final PLAYER_ACTIVITY_EXTRA_VIEW_MODE:Ljava/lang/String; = "view_mode"

.field private static final PLAY_LIST_NUM_LIMIT:I = 0x3e8

.field private static final SCREEN_ORIENTATION_SENSOR:Z = true

.field private static final VIEW_MODE_CINEMA_VIEW:Ljava/lang/String; = "cinema_view"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static startPlayerActivity(Landroid/content/Context;Landroid/net/Uri;Ljava/util/ArrayList;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/net/Uri;",
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    .line 95
    const-string v0, "video/*"

    invoke-static {p6, v0}, Landroidx/core/content/MimeTypeFilter;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const-string v1, "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

    const-string v2, "accept_cta_privacy_policy"

    const-string v3, "play_list"

    if-eqz v0, :cond_0

    .line 96
    new-instance p3, Landroid/content/Intent;

    const-string v0, "com.sonyericsson.album.video.action.VIEW"

    invoke-direct {p3, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 97
    invoke-virtual {p3, p1, p6}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 98
    const-string p6, "screen_orientation_sensor"

    const/4 v0, 0x1

    invoke-virtual {p3, p6, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 100
    const-string p6, "view_mode"

    const-string v0, "cinema_view"

    invoke-virtual {p3, p6, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 101
    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/common/util/ArchiveIntents;->trimPlaylist(Landroid/net/Uri;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p3, v3, p1}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 102
    const-string p1, "play_list_order"

    invoke-virtual {p3, p1, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 103
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 104
    invoke-virtual {p3, v2, p7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 105
    invoke-virtual {p3, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 106
    invoke-virtual {p0, p3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 107
    :cond_0
    const-string p5, "image/*"

    invoke-static {p6, p5}, Landroidx/core/content/MimeTypeFilter;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p5

    if-eqz p5, :cond_1

    .line 108
    new-instance p5, Landroid/content/Intent;

    const-string v0, "com.sonymobile.album.cinema.intent.action.VIEW_SCREEN_GRAB"

    invoke-direct {p5, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 109
    invoke-virtual {p5, p1, p6}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 110
    const-string p6, "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME"

    invoke-virtual {p5, p6, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 111
    invoke-virtual {p5, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 112
    const-string p3, "com.sonymobile.album.cinema.intent.extra.SCREEN_NAME"

    sget-object p4, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->CLIP_SCREEN_GRAB_PLAYER:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {p5, p3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 113
    const-string p3, "com.sonymobile.album.cinema.intent.extra.CONTENT_TYPE"

    sget-object p4, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->CLIP_SCREEN_GRAB:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-virtual {p5, p3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 114
    const-string p3, "com.sonymobile.album.cinema.intent.extra.IS_SHOW_OTHER_CONTENT"

    const/4 p4, 0x0

    invoke-virtual {p5, p3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 115
    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/common/util/ArchiveIntents;->trimPlaylist(Landroid/net/Uri;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p5, v3, p1}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 116
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p5, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 117
    invoke-virtual {p5, v2, p7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 118
    invoke-virtual {p0, p5}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static startProjectActivity(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 2

    .line 131
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sonymobile.album.cinema.intent.action.VIEW_CINEMA_PROJECT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 132
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 133
    const-string v1, "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 134
    const-string p1, "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 135
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static startProjectPickerActivityForResult(Landroid/app/Activity;ILcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 2

    .line 147
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sonymobile.album.cinema.intent.action.PICK_CINEMA_PROJECT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 148
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 149
    const-string v1, "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 150
    invoke-virtual {p0, v0, p1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public static startTopActivity(Landroid/app/Activity;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 3

    .line 161
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sonymobile.album.cinema.intent.action.LAUNCH_ARCHIVE_TOP"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 162
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 163
    const-string v1, "com.sonymobile.album.cinema.intent.extra.SUGGEST_SHORTCUT"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 164
    const-string v1, "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 165
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static trimPlaylist(Landroid/net/Uri;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 185
    :cond_0
    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p0

    const/4 v1, -0x1

    if-ne p0, v1, :cond_1

    return-object v0

    .line 190
    :cond_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x3e8

    if-gt v0, v1, :cond_2

    return-object p1

    :cond_2
    const/16 v0, 0x1f4

    if-lt p0, v0, :cond_3

    .line 198
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, p0

    if-le v2, v0, :cond_3

    add-int/lit16 v1, p0, -0x1f4

    add-int/2addr p0, v0

    goto :goto_0

    :cond_3
    if-ge p0, v0, :cond_4

    const/4 p0, 0x0

    move v3, v1

    move v1, p0

    move p0, v3

    goto :goto_0

    .line 205
    :cond_4
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p0

    add-int/lit16 v1, p0, -0x3e8

    .line 206
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p0

    .line 209
    :goto_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p1, v1, p0}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method
