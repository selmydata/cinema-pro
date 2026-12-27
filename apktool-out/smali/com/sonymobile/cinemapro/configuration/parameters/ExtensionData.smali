.class public abstract Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;
.super Ljava/lang/Object;
.source "ExtensionData.java"

# interfaces
.implements Landroid/os/Parcelable;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static deserialize(Ljava/lang/String;Ljava/lang/Class;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;",
            ">;)",
            "Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;"
        }
    .end annotation

    .line 37
    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;

    if-ne p1, v0, :cond_0

    .line 39
    :try_start_0
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v0, p0, p1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;
    :try_end_0
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 41
    :catch_0
    new-instance p1, Lcom/google/gson/Gson;

    invoke-direct {p1}, Lcom/google/gson/Gson;-><init>()V

    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/OldWbExtensionData;

    .line 42
    invoke-virtual {p1, p0, v0}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/OldWbExtensionData;

    .line 43
    new-instance p1, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;-><init>(Lcom/sonymobile/cinemapro/configuration/parameters/OldWbExtensionData;)V

    return-object p1

    .line 46
    :cond_0
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v0, p0, p1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;

    return-object p0
.end method


# virtual methods
.method public describeContents()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public serialize()Ljava/lang/String;
    .locals 1

    .line 27
    new-instance v0, Lcom/google/gson/GsonBuilder;

    invoke-direct {v0}, Lcom/google/gson/GsonBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->excludeFieldsWithoutExposeAnnotation()Lcom/google/gson/GsonBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->create()Lcom/google/gson/Gson;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
