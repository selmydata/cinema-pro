.class public interface abstract Lcom/sonyericsson/mediaproxy/content/Capability;
.super Ljava/lang/Object;
.source "Capability.java"


# static fields
.field public static final NUM_OF_ROOT_FILTER:I = 0x9

.field public static final ROOT_FILTER_ALBUM:I = 0x1

.field public static final ROOT_FILTER_ALL:I = 0x0

.field public static final ROOT_FILTER_ARTIST:I = 0x2

.field public static final ROOT_FILTER_FOLDER:I = 0x8

.field public static final ROOT_FILTER_GENRE:I = 0x3

.field public static final ROOT_FILTER_PLAYLIST:I = 0x6

.field public static final ROOT_FILTER_RATING:I = 0x7

.field public static final ROOT_FILTER_RECENTLY_ADDED:I = 0x5

.field public static final ROOT_FILTER_RELEASE_YEAR:I = 0x4


# virtual methods
.method public abstract getRootFilter()[I
.end method

.method public abstract isSyncLyricsSupported()Z
.end method
