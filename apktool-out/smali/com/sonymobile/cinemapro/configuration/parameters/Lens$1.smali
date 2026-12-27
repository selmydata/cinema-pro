.class Lcom/sonymobile/cinemapro/configuration/parameters/Lens$1;
.super Ljava/lang/Object;
.source "Lens.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->sort(Ljava/util/List;)[Lcom/sonymobile/cinemapro/configuration/parameters/Lens;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/sonymobile/cinemapro/configuration/parameters/Lens;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 166
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/sonymobile/cinemapro/configuration/parameters/Lens;Lcom/sonymobile/cinemapro/configuration/parameters/Lens;)I
    .locals 0

    .line 169
    invoke-static {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->-$$Nest$fgetmCapturingMode(Lcom/sonymobile/cinemapro/configuration/parameters/Lens;)Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getPriorityNum(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->-$$Nest$fgetmCapturingMode(Lcom/sonymobile/cinemapro/configuration/parameters/Lens;)Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object p1

    .line 170
    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getPriorityNum(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    sub-int/2addr p0, p1

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 166
    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    check-cast p2, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens$1;->compare(Lcom/sonymobile/cinemapro/configuration/parameters/Lens;Lcom/sonymobile/cinemapro/configuration/parameters/Lens;)I

    move-result p0

    return p0
.end method
