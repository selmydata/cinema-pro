.class final Lcom/sonymobile/cinemapro/CinemaProActivity$PrivateDatabaseClearTask;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PrivateDatabaseClearTask"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V
    .locals 0

    .line 821
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$PrivateDatabaseClearTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/CinemaProActivity$PrivateDatabaseClearTask-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity$PrivateDatabaseClearTask;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 824
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->getInstance()Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$PrivateDatabaseClearTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->deletePrivateDatabase(Landroid/content/Context;)V

    return-void
.end method
