.class public Lcom/sonyericsson/album/video/common/ImageResource;
.super Ljava/lang/Object;
.source "ImageResource.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/sonyericsson/album/video/common/ImageResource;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mDefaultImageResourceId:I

.field private mHeight:I

.field private final mPackageName:Ljava/lang/String;

.field private final mResourceId:I

.field private final mScaleRate:F

.field private final mUri:Ljava/lang/String;

.field private mWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    new-instance v0, Lcom/sonyericsson/album/video/common/ImageResource$1;

    invoke-direct {v0}, Lcom/sonyericsson/album/video/common/ImageResource$1;-><init>()V

    sput-object v0, Lcom/sonyericsson/album/video/common/ImageResource;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/sonyericsson/album/video/common/ImageResource;->mResourceId:I

    .line 34
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/album/video/common/ImageResource;->mUri:Ljava/lang/String;

    .line 35
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/sonyericsson/album/video/common/ImageResource;->mDefaultImageResourceId:I

    .line 36
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/album/video/common/ImageResource;->mPackageName:Ljava/lang/String;

    .line 37
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lcom/sonyericsson/album/video/common/ImageResource;->mScaleRate:F

    .line 38
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/sonyericsson/album/video/common/ImageResource;->mWidth:I

    .line 39
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/sonyericsson/album/video/common/ImageResource;->mHeight:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/sonyericsson/album/video/common/ImageResource-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/common/ImageResource;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getApplicationIcon()Ljava/lang/String;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/sonyericsson/album/video/common/ImageResource;->mPackageName:Ljava/lang/String;

    return-object p0
.end method

.method public getResourceId()I
    .locals 0

    .line 56
    iget p0, p0, Lcom/sonyericsson/album/video/common/ImageResource;->mResourceId:I

    return p0
.end method

.method public getScaleRate()F
    .locals 0

    .line 68
    iget p0, p0, Lcom/sonyericsson/album/video/common/ImageResource;->mScaleRate:F

    return p0
.end method

.method public getUri()Ljava/lang/String;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/sonyericsson/album/video/common/ImageResource;->mUri:Ljava/lang/String;

    return-object p0
.end method

.method public isEmpty()Z
    .locals 1

    .line 72
    iget v0, p0, Lcom/sonyericsson/album/video/common/ImageResource;->mResourceId:I

    if-gtz v0, :cond_0

    iget-object v0, p0, Lcom/sonyericsson/album/video/common/ImageResource;->mUri:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/sonyericsson/album/video/common/ImageResource;->mPackageName:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 82
    iget p2, p0, Lcom/sonyericsson/album/video/common/ImageResource;->mResourceId:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 83
    iget-object p2, p0, Lcom/sonyericsson/album/video/common/ImageResource;->mUri:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 84
    iget p2, p0, Lcom/sonyericsson/album/video/common/ImageResource;->mDefaultImageResourceId:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 85
    iget-object p2, p0, Lcom/sonyericsson/album/video/common/ImageResource;->mPackageName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 86
    iget p2, p0, Lcom/sonyericsson/album/video/common/ImageResource;->mScaleRate:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 87
    iget p2, p0, Lcom/sonyericsson/album/video/common/ImageResource;->mWidth:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 88
    iget p0, p0, Lcom/sonyericsson/album/video/common/ImageResource;->mHeight:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
