.class public Lcom/sonyericsson/mediaproxy/content/genie/GenieCapability;
.super Ljava/lang/Object;
.source "GenieCapability.java"

# interfaces
.implements Lcom/sonyericsson/mediaproxy/content/Capability;


# static fields
.field private static final ROOT_FILTER:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x9

    .line 20
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/sonyericsson/mediaproxy/content/genie/GenieCapability;->ROOT_FILTER:[I

    return-void

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getRootFilter()[I
    .locals 1

    .line 34
    sget-object p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieCapability;->ROOT_FILTER:[I

    array-length v0, p0

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p0

    return-object p0
.end method

.method public isSyncLyricsSupported()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method
