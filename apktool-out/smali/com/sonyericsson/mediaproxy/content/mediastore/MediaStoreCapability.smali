.class public Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreCapability;
.super Ljava/lang/Object;
.source "MediaStoreCapability.java"

# interfaces
.implements Lcom/sonyericsson/mediaproxy/content/Capability;


# static fields
.field private static final ROOT_FILTER:[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x2

    const/4 v1, 0x6

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 19
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreCapability;->ROOT_FILTER:[I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getRootFilter()[I
    .locals 1

    .line 29
    sget-object p0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreCapability;->ROOT_FILTER:[I

    array-length v0, p0

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p0

    return-object p0
.end method

.method public isSyncLyricsSupported()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
