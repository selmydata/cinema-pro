.class public Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$ArtistImageInfo;
.super Ljava/lang/Object;
.source "MediaExtraStore.java"

# interfaces
.implements Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$ArtistImageInfoColumns;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/mediaextra/provider/MediaExtraStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ArtistImageInfo"
.end annotation


# static fields
.field public static final EXTERNAL_CONTENT_URI:Landroid/net/Uri;

.field public static final INTERNAL_CONTENT_URI:Landroid/net/Uri;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 253
    const-string v0, "internal"

    invoke-static {v0}, Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$ArtistImageInfo;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$ArtistImageInfo;->INTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 258
    const-string v0, "external"

    invoke-static {v0}, Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$ArtistImageInfo;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$ArtistImageInfo;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 238
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getContentUri(Ljava/lang/String;)Landroid/net/Uri;
    .locals 2

    .line 247
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "content://com.sonyericsson.mediaextra/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/artistimageinfo"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method
