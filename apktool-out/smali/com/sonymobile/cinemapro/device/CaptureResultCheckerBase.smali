.class public abstract Lcom/sonymobile/cinemapro/device/CaptureResultCheckerBase;
.super Ljava/lang/Object;
.source "CaptureResultCheckerBase.java"


# instance fields
.field protected final mHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/os/Handler;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CaptureResultCheckerBase;->mHandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public abstract check(Lcom/sonymobile/cinemapro/device/CaptureResultHolder;)V
.end method
