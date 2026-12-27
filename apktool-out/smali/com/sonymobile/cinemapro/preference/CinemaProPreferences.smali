.class public Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;
.super Ljava/lang/Object;
.source "CinemaProPreferences.java"


# static fields
.field private static final PREFERENCE_NAME:Ljava/lang/String; = "cinema_pro_preferences"


# instance fields
.field private final mPreferences:Landroid/content/SharedPreferences;

.field private mPreferencesEditor:Landroid/content/SharedPreferences$Editor;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const-string v0, "cinema_pro_preferences"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->mPreferences:Landroid/content/SharedPreferences;

    return-void
.end method

.method private getEditor()Landroid/content/SharedPreferences$Editor;
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->mPreferencesEditor:Landroid/content/SharedPreferences$Editor;

    if-nez v0, :cond_0

    .line 166
    iget-object v0, p0, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->mPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->mPreferencesEditor:Landroid/content/SharedPreferences$Editor;

    .line 168
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->mPreferencesEditor:Landroid/content/SharedPreferences$Editor;

    return-object p0
.end method


# virtual methods
.method public apply()V
    .locals 0

    .line 143
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->getEditor()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public getAll()Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "*>;"
        }
    .end annotation

    .line 161
    iget-object p0, p0, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->mPreferences:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public getBoolean(Ljava/lang/String;Z)Z
    .locals 1

    .line 122
    :try_start_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->mPreferences:Landroid/content/SharedPreferences;

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 124
    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Invalid type for boolean. key : "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return p2
.end method

.method public getFloat(Ljava/lang/String;F)F
    .locals 1

    .line 96
    :try_start_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->mPreferences:Landroid/content/SharedPreferences;

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 98
    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Invalid type for float. key : "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return p2
.end method

.method public getInt(Ljava/lang/String;I)I
    .locals 1

    .line 70
    :try_start_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->mPreferences:Landroid/content/SharedPreferences;

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 72
    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Invalid type for int. key : "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return p2
.end method

.method public getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 44
    :try_start_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->mPreferences:Landroid/content/SharedPreferences;

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 46
    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Invalid type for string. key : "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return-object p2
.end method

.method public remove(Ljava/lang/String;)V
    .locals 0

    .line 152
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->getEditor()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method public setBoolean(Ljava/lang/String;Z)V
    .locals 0

    .line 136
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->getEditor()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method public setFloat(Ljava/lang/String;F)V
    .locals 0

    .line 110
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->getEditor()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method public setInt(Ljava/lang/String;I)V
    .locals 0

    .line 84
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->getEditor()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method public setString(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->getEditor()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    return-void
.end method
