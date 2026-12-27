.class Lcom/sonymobile/cinemapro/setting/CinemaSettings$60;
.super Ljava/lang/Object;
.source "CinemaSettings.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/setting/CinemaSettings$GetOptionsCommand;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/setting/CinemaSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 460
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getOptions(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)[Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key<",
            "TT;>;)[TT;"
        }
    .end annotation

    .line 464
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->values()[Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    move-result-object p0

    check-cast p0, [Ljava/lang/Object;

    return-object p0
.end method
