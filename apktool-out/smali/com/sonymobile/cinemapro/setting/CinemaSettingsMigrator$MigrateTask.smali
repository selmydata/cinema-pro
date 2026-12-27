.class Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator$MigrateTask;
.super Ljava/lang/Object;
.source "CinemaSettingsMigrator.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MigrateTask"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 267
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator$MigrateTask-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator$MigrateTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 271
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->-$$Nest$smmigrateInternal()V

    return-void
.end method
