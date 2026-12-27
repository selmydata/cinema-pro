.class public Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver;
.super Ljava/lang/Object;
.source "LayoutOrientationResolver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver$LayoutOrientationType;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "LayoutOrientationResolver"

.field private static final sInstance:Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver;


# instance fields
.field private mLayoutOrientation:Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver$LayoutOrientationType;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    new-instance v0, Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver;

    invoke-direct {v0}, Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver;-><init>()V

    sput-object v0, Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver;->sInstance:Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    sget-object v0, Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver$LayoutOrientationType;->LANDSCAPE:Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver$LayoutOrientationType;

    iput-object v0, p0, Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver;->mLayoutOrientation:Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver$LayoutOrientationType;

    return-void
.end method

.method public static getInstance()Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver;
    .locals 1

    .line 35
    sget-object v0, Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver;->sInstance:Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver;

    return-object v0
.end method


# virtual methods
.method public getOrientation()Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver$LayoutOrientationType;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver;->mLayoutOrientation:Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver$LayoutOrientationType;

    return-object p0
.end method

.method public getRectAccordingToLayoutOrientation(Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .locals 2

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 53
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver;->mLayoutOrientation:Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver$LayoutOrientationType;

    sget-object v0, Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver$LayoutOrientationType;->PORTRAIT:Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver$LayoutOrientationType;

    if-ne p0, v0, :cond_1

    .line 54
    new-instance p0, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    const/4 v1, 0x0

    invoke-direct {p0, v1, v1, v0, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    goto :goto_0

    .line 56
    :cond_1
    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0, p1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    :goto_0
    return-object p0
.end method
