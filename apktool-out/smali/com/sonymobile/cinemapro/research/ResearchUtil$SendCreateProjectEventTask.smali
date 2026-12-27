.class Lcom/sonymobile/cinemapro/research/ResearchUtil$SendCreateProjectEventTask;
.super Ljava/lang/Object;
.source "ResearchUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/research/ResearchUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SendCreateProjectEventTask"
.end annotation


# instance fields
.field private final mAction:Ljava/lang/String;

.field private final mStorageType:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 310
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 311
    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendCreateProjectEventTask;->mAction:Ljava/lang/String;

    .line 312
    iput-object p2, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendCreateProjectEventTask;->mStorageType:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/research/ResearchUtil$SendCreateProjectEventTask-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendCreateProjectEventTask;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 317
    iget-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendCreateProjectEventTask;->mAction:Ljava/lang/String;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendCreateProjectEventTask;->mStorageType:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendCreateProjectEvent(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
