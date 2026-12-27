.class public final enum Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;
.super Ljava/lang/Enum;
.source "CinemaProActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "LifeCycleIds"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

.field public static final enum ON_CREATE:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

.field public static final enum ON_DESTROY:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

.field public static final enum ON_PAUSE:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

.field public static final enum ON_RESTART:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

.field public static final enum ON_RESUME:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

.field public static final enum ON_START:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

.field public static final enum ON_STOP:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;


# instance fields
.field private final mLog:Ljava/lang/String;

.field private final mPerformanceIds:Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;
    .locals 7

    .line 356
    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_CREATE:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    sget-object v1, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_START:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    sget-object v2, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_RESTART:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    sget-object v3, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_RESUME:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    sget-object v4, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_PAUSE:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    sget-object v5, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_STOP:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    sget-object v6, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_DESTROY:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    filled-new-array/range {v0 .. v6}, [Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$fgetmPerformanceIds(Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;)Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->mPerformanceIds:Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 357
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    sget-object v1, Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;->ON_CREATE:Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;

    const-string v2, "onCreate()"

    const-string v3, "ON_CREATE"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;-><init>(Ljava/lang/String;ILcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;Ljava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_CREATE:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    .line 360
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    sget-object v1, Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;->ON_START:Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;

    const-string v2, "onStart()"

    const-string v3, "ON_START"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;-><init>(Ljava/lang/String;ILcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;Ljava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_START:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    .line 363
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    sget-object v1, Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;->ON_RESTART:Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;

    const-string v2, "onRestart()"

    const-string v3, "ON_RESTART"

    const/4 v4, 0x2

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;-><init>(Ljava/lang/String;ILcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;Ljava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_RESTART:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    .line 366
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    sget-object v1, Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;->ON_RESUME:Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;

    const-string v2, "onResume()"

    const-string v3, "ON_RESUME"

    const/4 v4, 0x3

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;-><init>(Ljava/lang/String;ILcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;Ljava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_RESUME:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    .line 369
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    sget-object v1, Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;->ON_PAUSE:Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;

    const-string v2, "onPause()"

    const-string v3, "ON_PAUSE"

    const/4 v4, 0x4

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;-><init>(Ljava/lang/String;ILcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;Ljava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_PAUSE:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    .line 372
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    sget-object v1, Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;->ON_STOP:Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;

    const-string v2, "onStop()"

    const-string v3, "ON_STOP"

    const/4 v4, 0x5

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;-><init>(Ljava/lang/String;ILcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;Ljava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_STOP:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    .line 375
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    sget-object v1, Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;->ON_DESTROY:Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;

    const-string v2, "onDestroy()"

    const-string v3, "ON_DESTROY"

    const/4 v4, 0x6

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;-><init>(Ljava/lang/String;ILcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;Ljava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_DESTROY:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    .line 356
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->$values()[Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->$VALUES:[Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 385
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 386
    iput-object p3, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->mPerformanceIds:Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;

    .line 387
    iput-object p4, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->mLog:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;
    .locals 1

    .line 356
    const-class v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;
    .locals 1

    .line 356
    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->$VALUES:[Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 0

    .line 392
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->mLog:Ljava/lang/String;

    return-object p0
.end method
