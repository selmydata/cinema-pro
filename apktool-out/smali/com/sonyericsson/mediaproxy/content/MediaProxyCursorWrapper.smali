.class public abstract Lcom/sonyericsson/mediaproxy/content/MediaProxyCursorWrapper;
.super Landroid/database/CursorWrapper;
.source "MediaProxyCursorWrapper.java"


# instance fields
.field private final mColumnNames:[Ljava/lang/String;

.field private final mIsGenieCursor:Z

.field private final mYomiColumnName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/database/Cursor;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 33
    invoke-direct {p0, p1}, Landroid/database/CursorWrapper;-><init>(Landroid/database/Cursor;)V

    if-eqz p2, :cond_1

    .line 39
    array-length v0, p2

    invoke-static {p2, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    iput-object p2, p0, Lcom/sonyericsson/mediaproxy/content/MediaProxyCursorWrapper;->mColumnNames:[Ljava/lang/String;

    .line 40
    iput-object p3, p0, Lcom/sonyericsson/mediaproxy/content/MediaProxyCursorWrapper;->mYomiColumnName:Ljava/lang/String;

    .line 42
    instance-of p1, p1, Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 43
    iput-boolean p1, p0, Lcom/sonyericsson/mediaproxy/content/MediaProxyCursorWrapper;->mIsGenieCursor:Z

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 45
    iput-boolean p1, p0, Lcom/sonyericsson/mediaproxy/content/MediaProxyCursorWrapper;->mIsGenieCursor:Z

    :goto_0
    return-void

    .line 36
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Column names are not allowed to be null."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getColumnCount()I
    .locals 1

    .line 51
    iget-boolean v0, p0, Lcom/sonyericsson/mediaproxy/content/MediaProxyCursorWrapper;->mIsGenieCursor:Z

    if-eqz v0, :cond_0

    .line 52
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/MediaProxyCursorWrapper;->getWrappedCursor()Landroid/database/Cursor;

    move-result-object p0

    invoke-interface {p0}, Landroid/database/Cursor;->getColumnCount()I

    move-result p0

    return p0

    .line 54
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/MediaProxyCursorWrapper;->mColumnNames:[Ljava/lang/String;

    array-length p0, p0

    return p0
.end method

.method public getColumnIndex(Ljava/lang/String;)I
    .locals 3

    .line 61
    iget-boolean v0, p0, Lcom/sonyericsson/mediaproxy/content/MediaProxyCursorWrapper;->mIsGenieCursor:Z

    if-eqz v0, :cond_0

    .line 62
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/MediaProxyCursorWrapper;->getWrappedCursor()Landroid/database/Cursor;

    move-result-object p0

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    goto :goto_1

    .line 65
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/content/MediaProxyCursorWrapper;->mYomiColumnName:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 66
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/MediaProxyCursorWrapper;->getWrappedCursor()Landroid/database/Cursor;

    move-result-object p0

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 69
    :goto_0
    iget-object v1, p0, Lcom/sonyericsson/mediaproxy/content/MediaProxyCursorWrapper;->mColumnNames:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_3

    .line 70
    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    move p0, v0

    goto :goto_1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, -0x1

    :goto_1
    return p0
.end method

.method public getColumnIndexOrThrow(Ljava/lang/String;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 107
    invoke-virtual {p0, p1}, Lcom/sonyericsson/mediaproxy/content/MediaProxyCursorWrapper;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    return p0

    .line 109
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown column name: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getColumnName(I)Ljava/lang/String;
    .locals 1

    .line 84
    iget-boolean v0, p0, Lcom/sonyericsson/mediaproxy/content/MediaProxyCursorWrapper;->mIsGenieCursor:Z

    if-eqz v0, :cond_0

    .line 85
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/MediaProxyCursorWrapper;->getWrappedCursor()Landroid/database/Cursor;

    move-result-object p0

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    if-ltz p1, :cond_1

    .line 88
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/MediaProxyCursorWrapper;->mColumnNames:[Ljava/lang/String;

    array-length v0, p0

    if-ge p1, v0, :cond_1

    .line 89
    aget-object p0, p0, p1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public getColumnNames()[Ljava/lang/String;
    .locals 1

    .line 98
    iget-boolean v0, p0, Lcom/sonyericsson/mediaproxy/content/MediaProxyCursorWrapper;->mIsGenieCursor:Z

    if-eqz v0, :cond_0

    .line 99
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/MediaProxyCursorWrapper;->getWrappedCursor()Landroid/database/Cursor;

    move-result-object p0

    invoke-interface {p0}, Landroid/database/Cursor;->getColumnNames()[Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 102
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/MediaProxyCursorWrapper;->mColumnNames:[Ljava/lang/String;

    array-length v0, p0

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method
