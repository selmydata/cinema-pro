.class Lcom/sonymobile/cinemapro/common/util/project/CinemaProject$1;
.super Ljava/lang/Object;
.source "CinemaProject.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->writeProjectParams(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$projectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 155
    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject$1;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject$1;->val$projectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 158
    iget-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject$1;->val$context:Landroid/content/Context;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject$1;->val$projectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject$1;->val$projectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-static {v0, v1, p0}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->-$$Nest$smwriteProjectParamsInternal(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    return-void
.end method
