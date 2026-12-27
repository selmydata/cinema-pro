.class public Lcom/sonymobile/cinemapro/common/util/CinemaProPreferences;
.super Ljava/lang/Object;
.source "CinemaProPreferences.java"


# static fields
.field private static final CINEMAPRO_PREFERENCES_NAME:Ljava/lang/String; = "cinema_pro_preferences"

.field private static final KEY_ACCEPT_CTA_PRIVACY_POLICY:Ljava/lang/String; = "accept_cta_privacy_policy"

.field private static final LAST_PROJECT_NAME:Ljava/lang/String; = "last_project_name"

.field private static final LAST_STORAGE_TYPE:Ljava/lang/String; = "last_storage_type"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getCinemaProPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 52
    const-string v0, "cinema_pro_preferences"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static getLastProjectName(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 35
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CinemaProPreferences;->getCinemaProPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 36
    const-string v0, "last_project_name"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getLastStorageType(Landroid/content/Context;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 2

    .line 46
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CinemaProPreferences;->getCinemaProPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 47
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->name()Ljava/lang/String;

    move-result-object v0

    const-string v1, "last_storage_type"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 48
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->name()Ljava/lang/String;

    move-result-object v0

    .line 47
    invoke-static {p0, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 48
    sget-object p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    :goto_0
    return-object p0
.end method

.method public static getPrivacyPolicyValue(Landroid/content/Context;)Z
    .locals 2

    .line 56
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CinemaProPreferences;->getCinemaProPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 57
    const-string v0, "accept_cta_privacy_policy"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static setLastProjectName(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 29
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CinemaProPreferences;->getCinemaProPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "last_project_name"

    .line 30
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 31
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static setLastStorageType(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 1

    .line 40
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CinemaProPreferences;->getCinemaProPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "last_storage_type"

    .line 41
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->name()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 42
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
