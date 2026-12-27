.class Lcom/sonymobile/cinemapro/research/ResearchUtil$SendEventChangedSettingTask;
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
    name = "SendEventChangedSettingTask"
.end annotation


# instance fields
.field private final mAction:Ljava/lang/String;

.field private final mAfter:Ljava/lang/String;

.field private final mBefore:Ljava/lang/String;

.field private final mChangeLocation:Ljava/lang/String;

.field private final mSetting:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 270
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 271
    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendEventChangedSettingTask;->mSetting:Ljava/lang/String;

    .line 272
    iput-object p2, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendEventChangedSettingTask;->mBefore:Ljava/lang/String;

    .line 273
    iput-object p3, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendEventChangedSettingTask;->mAfter:Ljava/lang/String;

    .line 274
    iput-object p4, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendEventChangedSettingTask;->mAction:Ljava/lang/String;

    .line 275
    iput-object p5, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendEventChangedSettingTask;->mChangeLocation:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/research/ResearchUtil$SendEventChangedSettingTask-IA;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendEventChangedSettingTask;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 280
    iget-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendEventChangedSettingTask;->mSetting:Ljava/lang/String;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendEventChangedSettingTask;->mBefore:Ljava/lang/String;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendEventChangedSettingTask;->mAfter:Ljava/lang/String;

    iget-object v3, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendEventChangedSettingTask;->mAction:Ljava/lang/String;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendEventChangedSettingTask;->mChangeLocation:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
