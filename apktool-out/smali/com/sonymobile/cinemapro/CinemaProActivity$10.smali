.class Lcom/sonymobile/cinemapro/CinemaProActivity$10;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Lcom/sonyericsson/cameracommon/activity/OnActivityResultListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;->startProjectPickerActivityForResult()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V
    .locals 0

    .line 1956
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$10;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)Z
    .locals 2

    const/16 v0, 0x15

    const/4 v1, 0x1

    if-ne p1, v0, :cond_3

    const/4 p1, -0x1

    if-ne p2, p1, :cond_2

    .line 1961
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$10;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    sget-object p2, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;->COMPLETED:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fputmStartPickerActivityState(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;)V

    .line 1962
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$10;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    const/4 p2, 0x0

    if-nez p3, :cond_0

    move-object v0, p2

    goto :goto_0

    :cond_0
    const-string v0, "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fputmLoadProjectName(Lcom/sonymobile/cinemapro/CinemaProActivity;Ljava/lang/String;)V

    .line 1964
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$10;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    if-nez p3, :cond_1

    goto :goto_1

    :cond_1
    const-string p2, "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

    const-class v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {p3, p2, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    :goto_1
    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fputmLoadStorageType(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 1967
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->updateCreateProjectStatus(Z)V

    goto :goto_2

    .line 1969
    :cond_2
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$10;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    sget-object p2, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;->NONE:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fputmStartPickerActivityState(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;)V

    .line 1970
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$10;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$mresetLoadProjectInfo(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    .line 1971
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p1

    sget-object p2, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;->CANCEL:Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

    iget-object p3, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$10;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p3}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmLoadStorageType(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendCreateProjectEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 1974
    :goto_2
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$10;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmIsPaused(Lcom/sonymobile/cinemapro/CinemaProActivity;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 1975
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$10;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$mloadProject(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    :cond_3
    return v1
.end method
