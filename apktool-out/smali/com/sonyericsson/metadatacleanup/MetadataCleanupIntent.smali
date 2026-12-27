.class public Lcom/sonyericsson/metadatacleanup/MetadataCleanupIntent;
.super Ljava/lang/Object;
.source "MetadataCleanupIntent.java"


# static fields
.field public static final ACTION_METADATA_CHANGED:Ljava/lang/String; = "com.sonyericsson.metadatacleanup.intent.action.METADATA_CHANGED"

.field public static final ACTION_REQUEST_EDIT_METADATA:Ljava/lang/String; = "com.sonyericsson.metadatacleanup.intent.action.REQUEST_EDIT_METADATA"

.field public static final ACTION_REQUEST_METADATA_CLEANUP:Ljava/lang/String; = "com.sonyericsson.metadatacleanup.intent.action.REQUEST_METADATA_CLEANUP"

.field public static final ACTION_REQUEST_SINGLE_METADATA_CLEANUP:Ljava/lang/String; = "com.sonyericsson.metadatacleanup.intent.action.REQUEST_SINGLE_METADATA_CLEANUP"

.field public static final ACTION_RESULT_SINGLE_METADATA_CLEANUP:Ljava/lang/String; = "com.sonyericsson.metadatacleanup.intent.action.RESULT_SINGLE_METADATA_CLEANUP"

.field private static final COMPONENT_METADATACLEANUP_SERVICE:Landroid/content/ComponentName;

.field public static final EXTRA_AUDIO_ID:Ljava/lang/String; = "audio_id"

.field public static final EXTRA_SETTING_ARTIST_IMAGE:Ljava/lang/String; = "setting_artist_image"

.field public static final EXTRA_SETTING_AUDIO_METADATA:Ljava/lang/String; = "setting_audio_metadata"

.field public static final EXTRA_SETTING_COVERART:Ljava/lang/String; = "setting_coverart"

.field public static final EXTRA_SETTING_OVERWRITE:Ljava/lang/String; = "setting_overwrite"

.field public static final EXTRA_SETTING_SMFMF:Ljava/lang/String; = "setting_smfmf"

.field public static final EXTRA_SETTING_YOMI:Ljava/lang/String; = "setting_yomi"

.field public static final EXTRA_SMFMF_VERSION:Ljava/lang/String; = "smfmf_version"

.field private static final PREFIX_ACTION:Ljava/lang/String; = "com.sonyericsson.metadatacleanup.intent.action."


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 221
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.sonyericsson.metadatacleanup"

    const-string v2, "com.sonyericsson.metadatacleanup.MetadataCleanupService"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/sonyericsson/metadatacleanup/MetadataCleanupIntent;->COMPONENT_METADATACLEANUP_SERVICE:Landroid/content/ComponentName;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getServiceIntent()Landroid/content/Intent;
    .locals 3

    .line 229
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    sget-object v1, Lcom/sonyericsson/metadatacleanup/MetadataCleanupIntent;->COMPONENT_METADATACLEANUP_SERVICE:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    .line 230
    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 231
    const-string v1, "setting_artist_image"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 232
    const-string v1, "setting_audio_metadata"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 233
    const-string v1, "setting_coverart"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 234
    const-string v1, "setting_overwrite"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 235
    const-string v1, "setting_smfmf"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 236
    const-string v1, "setting_yomi"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    return-object v0
.end method
