.class public Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;
.super Ljava/lang/Object;
.source "SystemUiVisibilityWrapper.java"


# static fields
.field public static final BACKGROUND_OPACITY_DEFAULT:I = -0x1

.field public static final BACKGROUND_OPACITY_TRANSPARENT:I = -0x2

.field private static final SOMC_EXTENSION_MASK:I

.field private static final SYSTEM_UI_FLAG_DISABLE_ROUNDED_CORNERS:I

.field private static final SYSTEM_UI_FLAG_FULL_TRANSPARENCY:I

.field private static final SYSTEM_UI_FLAG_LIGHT:I

.field private static final SYSTEM_UI_FLAG_ROUNDED_CORNERS:I

.field private static final SYSTEM_UI_FLAG_SUPPRESS_NAVIGATION:I

.field private static final SYSTEM_UI_FLAG_TRANSPARENT:I


# instance fields
.field private mChangedMask:I

.field private mSystemUiVisibility:I

.field private final mView:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 127
    const-string v0, "SYSTEM_UI_FLAG_SUPPRESS_NAVIGATION"

    invoke-static {v0}, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->getValue(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_SUPPRESS_NAVIGATION:I

    .line 129
    const-string v1, "SYSTEM_UI_FLAG_TRANSPARENT"

    invoke-static {v1}, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->getValue(Ljava/lang/String;)I

    move-result v1

    sput v1, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_TRANSPARENT:I

    .line 130
    const-string v2, "SYSTEM_UI_FLAG_FULL_TRANSPARENCY"

    invoke-static {v2}, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->getValue(Ljava/lang/String;)I

    move-result v2

    sput v2, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_FULL_TRANSPARENCY:I

    .line 131
    const-string v3, "SYSTEM_UI_FLAG_ROUNDED_CORNERS"

    invoke-static {v3}, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->getValue(Ljava/lang/String;)I

    move-result v3

    sput v3, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_ROUNDED_CORNERS:I

    .line 133
    const-string v4, "SYSTEM_UI_FLAG_DISABLE_ROUNDED_CORNERS"

    invoke-static {v4}, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->getValue(Ljava/lang/String;)I

    move-result v4

    sput v4, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_DISABLE_ROUNDED_CORNERS:I

    .line 135
    const-string v5, "SYSTEM_UI_FLAG_LIGHT"

    invoke-static {v5}, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->getValue(Ljava/lang/String;)I

    move-result v5

    sput v5, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_LIGHT:I

    or-int/2addr v0, v1

    or-int/2addr v0, v2

    or-int/2addr v0, v3

    or-int/2addr v0, v4

    or-int/2addr v0, v5

    .line 137
    sput v0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SOMC_EXTENSION_MASK:I

    return-void
.end method

.method private constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 124
    iput v0, p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->mChangedMask:I

    .line 169
    iput-object p1, p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->mView:Landroid/view/View;

    .line 170
    invoke-virtual {p1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result p1

    iput p1, p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->mSystemUiVisibility:I

    return-void
.end method

.method private getFlag(I)Z
    .locals 0

    .line 239
    iget-object p0, p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->mView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result p0

    and-int/2addr p0, p1

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static getValue(Ljava/lang/String;)I
    .locals 1

    .line 153
    :try_start_0
    const-class v0, Landroid/view/View;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public static newInstance(Landroid/view/View;)Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;
    .locals 1

    .line 192
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 194
    new-instance v0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;

    invoke-direct {v0, p0}, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;-><init>(Landroid/view/View;)V

    return-object v0
.end method

.method private setFlag(IZ)V
    .locals 1

    if-eqz p2, :cond_0

    .line 223
    iget p2, p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->mSystemUiVisibility:I

    or-int/2addr p2, p1

    iput p2, p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->mSystemUiVisibility:I

    goto :goto_0

    .line 225
    :cond_0
    iget p2, p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->mSystemUiVisibility:I

    not-int v0, p1

    and-int/2addr p2, v0

    iput p2, p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->mSystemUiVisibility:I

    .line 229
    :goto_0
    iget p2, p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->mChangedMask:I

    or-int/2addr p1, p2

    iput p1, p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->mChangedMask:I

    return-void
.end method


# virtual methods
.method public apply()V
    .locals 3

    .line 205
    iget-object v0, p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v0

    .line 206
    iget v1, p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->mSystemUiVisibility:I

    iget v2, p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->mChangedMask:I

    and-int/2addr v1, v2

    not-int v2, v2

    and-int/2addr v0, v2

    or-int/2addr v0, v1

    .line 209
    iget-object v1, p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->mView:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    const/4 v0, 0x0

    .line 212
    iput v0, p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->mChangedMask:I

    return-void
.end method

.method public getLightBackground()Z
    .locals 1

    .line 461
    sget v0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_LIGHT:I

    invoke-direct {p0, v0}, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->getFlag(I)Z

    move-result p0

    return p0
.end method

.method public getRoundedCorners()Z
    .locals 1

    .line 480
    sget v0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_ROUNDED_CORNERS:I

    invoke-direct {p0, v0}, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->getFlag(I)Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_DISABLE_ROUNDED_CORNERS:I

    invoke-direct {p0, v0}, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->getFlag(I)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public getSuppressNavigationBar()Z
    .locals 1

    .line 419
    sget v0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_SUPPRESS_NAVIGATION:I

    invoke-direct {p0, v0}, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->getFlag(I)Z

    move-result p0

    return p0
.end method

.method public getSystemUiVisibility()I
    .locals 1

    .line 390
    iget-object p0, p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->mView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result p0

    sget v0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SOMC_EXTENSION_MASK:I

    not-int v0, v0

    and-int/2addr p0, v0

    return p0
.end method

.method public getTranslucentBackground()Z
    .locals 1

    .line 432
    sget v0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_TRANSPARENT:I

    invoke-direct {p0, v0}, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->getFlag(I)Z

    move-result p0

    return p0
.end method

.method public getTranslucentBackgroundOpacity()I
    .locals 1

    .line 447
    sget v0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_FULL_TRANSPARENCY:I

    invoke-direct {p0, v0}, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->getFlag(I)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, -0x2

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public getVisibilityFlag(I)Z
    .locals 1

    .line 406
    sget v0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SOMC_EXTENSION_MASK:I

    not-int v0, v0

    and-int/2addr p1, v0

    invoke-direct {p0, p1}, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->getFlag(I)Z

    move-result p0

    return p0
.end method

.method public setLightBackground(Z)Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;
    .locals 1

    .line 349
    sget v0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_LIGHT:I

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->setFlag(IZ)V

    return-object p0
.end method

.method public setRoundedCorners(Z)Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;
    .locals 1

    .line 370
    sget v0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_ROUNDED_CORNERS:I

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->setFlag(IZ)V

    .line 371
    sget v0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_DISABLE_ROUNDED_CORNERS:I

    xor-int/lit8 p1, p1, 0x1

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->setFlag(IZ)V

    return-object p0
.end method

.method public setSuppressNavigationBar(Z)Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;
    .locals 1

    .line 293
    sget v0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_SUPPRESS_NAVIGATION:I

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->setFlag(IZ)V

    return-object p0
.end method

.method public setSystemUiVisibility(I)Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;
    .locals 2

    .line 257
    sget v0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SOMC_EXTENSION_MASK:I

    not-int v1, v0

    and-int/2addr p1, v1

    iget v1, p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->mSystemUiVisibility:I

    and-int/2addr v1, v0

    or-int/2addr p1, v1

    iput p1, p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->mSystemUiVisibility:I

    .line 261
    iget p1, p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->mChangedMask:I

    not-int v0, v0

    or-int/2addr p1, v0

    iput p1, p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->mChangedMask:I

    return-object p0
.end method

.method public setTranslucentBackground(Z)Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;
    .locals 1

    .line 309
    sget v0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_TRANSPARENT:I

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->setFlag(IZ)V

    return-object p0
.end method

.method public setTranslucentBackgroundOpacity(I)Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;
    .locals 2

    const/4 v0, -0x1

    const/4 v1, -0x2

    if-eq p1, v0, :cond_0

    if-ne p1, v1, :cond_2

    .line 331
    :cond_0
    sget v0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_FULL_TRANSPARENCY:I

    if-ne p1, v1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-direct {p0, v0, p1}, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->setFlag(IZ)V

    :cond_2
    return-object p0
.end method

.method public setVisibilityFlag(IZ)Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;
    .locals 1

    .line 279
    sget v0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SOMC_EXTENSION_MASK:I

    not-int v0, v0

    and-int/2addr p1, v0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->setFlag(IZ)V

    return-object p0
.end method

.method public supportsLightBackground()Z
    .locals 0

    .line 528
    sget p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_LIGHT:I

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public supportsRoundedCorners()Z
    .locals 0

    .line 538
    sget p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_ROUNDED_CORNERS:I

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public supportsSuppressNavigationBar()Z
    .locals 0

    .line 491
    sget p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_SUPPRESS_NAVIGATION:I

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public supportsTranslucentBackground()Z
    .locals 0

    .line 501
    sget p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_TRANSPARENT:I

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public supportsTranslucentBackgroundOpacity(I)Z
    .locals 0

    const/4 p0, -0x1

    if-eq p1, p0, :cond_1

    .line 517
    sget p0, Lcom/sonymobile/ui/support/SystemUiVisibilityWrapper;->SYSTEM_UI_FLAG_FULL_TRANSPARENCY:I

    if-eqz p0, :cond_0

    const/4 p0, -0x2

    if-ne p1, p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
