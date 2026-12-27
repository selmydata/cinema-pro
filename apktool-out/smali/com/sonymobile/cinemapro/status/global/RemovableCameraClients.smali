.class public Lcom/sonymobile/cinemapro/status/global/RemovableCameraClients;
.super Lcom/sonymobile/cinemapro/status/IntegerValue;
.source "RemovableCameraClients.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/status/GlobalCameraStatusValue;


# static fields
.field public static final DEFAULT_VALUE:I = 0x0

.field public static final KEY:Ljava/lang/String; = "removable_camera_clients"

.field private static REQUIRED_PROVIDER_VERSION:I = 0xe


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/status/IntegerValue;-><init>(I)V

    return-void
.end method


# virtual methods
.method public getKey()Ljava/lang/String;
    .locals 0

    .line 32
    const-string p0, "removable_camera_clients"

    return-object p0
.end method

.method public minRequiredVersion()I
    .locals 0

    .line 37
    sget p0, Lcom/sonymobile/cinemapro/status/global/RemovableCameraClients;->REQUIRED_PROVIDER_VERSION:I

    return p0
.end method
