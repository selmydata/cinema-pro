.class Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;
.super Ljava/lang/Object;
.source "YomiSortCursor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SortEntry"
.end annotation


# instance fields
.field oldPosition:I

.field orderby1:Ljava/lang/String;

.field orderby2:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const-string v0, ""

    iput-object v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;->orderby1:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$1;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;-><init>()V

    return-void
.end method
