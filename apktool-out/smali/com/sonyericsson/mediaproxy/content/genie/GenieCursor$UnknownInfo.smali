.class Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor$UnknownInfo;
.super Ljava/lang/Object;
.source "GenieCursor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "UnknownInfo"
.end annotation


# instance fields
.field private mColumnIndex:I

.field private final mString:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor$UnknownInfo;->mString:Ljava/lang/String;

    .line 40
    iput p2, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor$UnknownInfo;->mColumnIndex:I

    return-void
.end method


# virtual methods
.method getColumnIndex()I
    .locals 0

    .line 49
    iget p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor$UnknownInfo;->mColumnIndex:I

    return p0
.end method

.method getString()Ljava/lang/String;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor$UnknownInfo;->mString:Ljava/lang/String;

    return-object p0
.end method
