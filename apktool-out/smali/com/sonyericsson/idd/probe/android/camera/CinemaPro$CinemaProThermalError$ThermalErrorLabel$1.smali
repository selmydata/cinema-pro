.class Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel$1;
.super Ljava/lang/Object;
.source "CinemaPro.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLiteMap;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/protobuf/Internal$EnumLiteMap<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 5689
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic findValueByNumber(I)Lcom/google/protobuf/Internal$EnumLite;
    .locals 0

    .line 5689
    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel$1;->findValueByNumber(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;

    move-result-object p0

    return-object p0
.end method

.method public findValueByNumber(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;
    .locals 0

    .line 5691
    invoke-static {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;

    move-result-object p0

    return-object p0
.end method
