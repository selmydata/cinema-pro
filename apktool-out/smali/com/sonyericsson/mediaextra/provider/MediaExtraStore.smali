.class public final Lcom/sonyericsson/mediaextra/provider/MediaExtraStore;
.super Ljava/lang/Object;
.source "MediaExtraStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$AudioInfo;,
        Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$AudioInfoColumns;,
        Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$SmfmfInfo;,
        Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$SmfmfInfoColumns;,
        Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$ArtistFaceInfo;,
        Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$ArtistFaceInfoColumns;,
        Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$AlbumYomi;,
        Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$AlbumYomiColumns;,
        Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$ArtistYomi;,
        Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$ArtistYomiColumns;,
        Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$ArtistImageInfo;,
        Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$ArtistImageInfoColumns;,
        Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$SensMeChannelInfo;,
        Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$SensMeChannelInfoColumns;
    }
.end annotation


# static fields
.field public static final AUTHORITY:Ljava/lang/String; = "com.sonyericsson.mediaextra"

.field public static final CONTENT_AUTHORITY_SLASH:Ljava/lang/String; = "content://com.sonyericsson.mediaextra/"

.field public static final MEDIAEXTRA_SCANNER_VOLUME:Ljava/lang/String; = "volume"

.field private static final SLASH_ARTISTFACEINFO:Ljava/lang/String; = "/artistfaceinfo"

.field private static final SLASH_ARTISTIMAGEINFO:Ljava/lang/String; = "/artistimageinfo"

.field private static final SLASH_AUDIOINFO:Ljava/lang/String; = "/audioinfo"

.field private static final SLASH_CHANNELS:Ljava/lang/String; = "/channels"

.field private static final SLASH_CHANNELS_TYPE:Ljava/lang/String; = "/channels/type/"

.field private static final SLASH_SMFMFINFO:Ljava/lang/String; = "/smfmfinfo"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getMediaExtraScannerUri()Landroid/net/Uri;
    .locals 1

    .line 74
    const-string v0, "content://com.sonyericsson.mediaextra/none/mediaextra_scanner"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method
