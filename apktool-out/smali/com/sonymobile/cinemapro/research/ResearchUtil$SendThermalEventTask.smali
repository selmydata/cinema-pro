.class Lcom/sonymobile/cinemapro/research/ResearchUtil$SendThermalEventTask;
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
    name = "SendThermalEventTask"
.end annotation


# instance fields
.field private final mForceQuit:Ljava/lang/String;

.field private final mThermalMitigation:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;Lcom/sonymobile/cinemapro/research/parameters/Event$ForceQuit;)V
    .locals 0

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 139
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendThermalEventTask;->mThermalMitigation:Ljava/lang/String;

    .line 140
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/research/parameters/Event$ForceQuit;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendThermalEventTask;->mForceQuit:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;Lcom/sonymobile/cinemapro/research/parameters/Event$ForceQuit;Lcom/sonymobile/cinemapro/research/ResearchUtil$SendThermalEventTask-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendThermalEventTask;-><init>(Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;Lcom/sonymobile/cinemapro/research/parameters/Event$ForceQuit;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendThermalEventTask;->mThermalMitigation:Ljava/lang/String;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendThermalEventTask;->mForceQuit:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendThermalEvent(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
