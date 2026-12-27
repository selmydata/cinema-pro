.class public final Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;
.super Ljava/lang/Object;
.source "CinemaSettingKeys.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Key"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final mName:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 179
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 180
    iput-object p1, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->mName:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getDefault()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 185
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->-$$Nest$sfgetsDefaultValuesMap()Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method getName()Ljava/lang/String;
    .locals 0

    .line 189
    iget-object p0, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->mName:Ljava/lang/String;

    return-object p0
.end method
