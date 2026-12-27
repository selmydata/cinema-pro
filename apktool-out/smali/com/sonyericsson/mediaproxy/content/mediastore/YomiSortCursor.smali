.class Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;
.super Landroid/database/CursorWrapper;
.source "YomiSortCursor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;
    }
.end annotation


# static fields
.field private static final YOMI_COLUMN:Ljava/lang/String; = "yomi"

.field private static final YOMI_COLUMN_INDEX:I = 0x2710


# instance fields
.field public comparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final mCursor:Landroid/database/Cursor;

.field private mPosition:I

.field private final mSortList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/database/Cursor;Landroid/database/Cursor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 87
    invoke-direct {p0, p1}, Landroid/database/CursorWrapper;-><init>(Landroid/database/Cursor;)V

    .line 27
    new-instance p6, Ljava/util/ArrayList;

    invoke-direct {p6}, Ljava/util/ArrayList;-><init>()V

    iput-object p6, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->mSortList:Ljava/util/ArrayList;

    const/4 p6, -0x1

    .line 31
    iput p6, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->mPosition:I

    .line 41
    new-instance p6, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$1;

    invoke-direct {p6, p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$1;-><init>(Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;)V

    iput-object p6, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->comparator:Ljava/util/Comparator;

    if-eqz p1, :cond_6

    .line 93
    iput-object p1, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->mCursor:Landroid/database/Cursor;

    if-eqz p1, :cond_4

    .line 95
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result p6

    if-lez p6, :cond_4

    .line 97
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p3

    const/4 p6, 0x0

    const/4 v0, 0x0

    if-eqz p2, :cond_3

    .line 99
    invoke-interface {p2}, Landroid/database/Cursor;->getCount()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 111
    :cond_0
    invoke-interface {p2, p4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p4

    .line 112
    invoke-interface {p2, p5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p5

    const-wide/16 v1, -0x1

    move v3, v0

    .line 114
    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 115
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    :goto_1
    cmp-long v6, v4, v1

    if-lez v6, :cond_1

    .line 116
    invoke-interface {p2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 117
    invoke-interface {p2, p4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    goto :goto_1

    .line 120
    :cond_1
    new-instance v4, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;

    invoke-direct {v4, p6}, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;-><init>(Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$1;)V

    if-nez v6, :cond_2

    .line 122
    invoke-interface {p2, p5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;->orderby1:Ljava/lang/String;

    .line 125
    :cond_2
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;->orderby2:Ljava/lang/String;

    .line 126
    iput v3, v4, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;->oldPosition:I

    .line 127
    iget-object v5, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->mSortList:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    move p3, v0

    .line 100
    :goto_3
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p4

    if-eqz p4, :cond_4

    .line 101
    new-instance p4, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;

    invoke-direct {p4, p6}, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;-><init>(Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$1;)V

    .line 102
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p5

    iput-object p5, p4, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;->orderby2:Ljava/lang/String;

    .line 103
    iput p3, p4, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;->oldPosition:I

    .line 104
    iget-object p5, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->mSortList:Ljava/util/ArrayList;

    invoke-virtual {p5, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p3, p3, 0x1

    goto :goto_3

    :cond_4
    if-eqz p2, :cond_5

    .line 134
    invoke-interface {p2}, Landroid/database/Cursor;->close()V

    .line 137
    :cond_5
    iget-object p1, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->mSortList:Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->comparator:Ljava/util/Comparator;

    invoke-static {p1, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void

    .line 90
    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "cursor not allowed to be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getColumnIndex(Ljava/lang/String;)I
    .locals 1

    .line 194
    const-string v0, "yomi"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 p0, 0x2710

    goto :goto_0

    .line 197
    :cond_0
    invoke-super {p0, p1}, Landroid/database/CursorWrapper;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    :goto_0
    return p0
.end method

.method public getColumnIndexOrThrow(Ljava/lang/String;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 207
    const-string v0, "yomi"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 p0, 0x2710

    goto :goto_0

    .line 210
    :cond_0
    invoke-super {p0, p1}, Landroid/database/CursorWrapper;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p0

    :goto_0
    return p0
.end method

.method public getPosition()I
    .locals 0

    .line 162
    iget p0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->mPosition:I

    return p0
.end method

.method public getString(I)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x2710

    if-ne p1, v0, :cond_0

    .line 221
    iget-object p1, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->mSortList:Ljava/util/ArrayList;

    iget p0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->mPosition:I

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;

    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;->orderby1:Ljava/lang/String;

    goto :goto_0

    .line 223
    :cond_0
    invoke-super {p0, p1}, Landroid/database/CursorWrapper;->getString(I)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public move(I)Z
    .locals 1

    .line 167
    iget v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->mPosition:I

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->moveToPosition(I)Z

    move-result p0

    return p0
.end method

.method public moveToFirst()Z
    .locals 1

    const/4 v0, 0x0

    .line 172
    invoke-virtual {p0, v0}, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->moveToPosition(I)Z

    move-result p0

    return p0
.end method

.method public moveToLast()Z
    .locals 1

    .line 177
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->moveToPosition(I)Z

    move-result p0

    return p0
.end method

.method public moveToNext()Z
    .locals 1

    .line 182
    iget v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->mPosition:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->moveToPosition(I)Z

    move-result p0

    return p0
.end method

.method public moveToPosition(I)Z
    .locals 1

    if-ltz p1, :cond_0

    .line 142
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->mSortList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 143
    iput p1, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->mPosition:I

    .line 145
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->mSortList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;

    iget p1, p1, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;->oldPosition:I

    .line 146
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->mCursor:Landroid/database/Cursor;

    invoke-interface {p0, p1}, Landroid/database/Cursor;->moveToPosition(I)Z

    move-result p0

    return p0

    :cond_0
    if-gez p1, :cond_1

    const/4 v0, -0x1

    .line 150
    iput v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->mPosition:I

    .line 153
    :cond_1
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->mSortList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le p1, v0, :cond_2

    .line 154
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->mSortList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iput v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->mPosition:I

    .line 157
    :cond_2
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->mCursor:Landroid/database/Cursor;

    invoke-interface {p0, p1}, Landroid/database/Cursor;->moveToPosition(I)Z

    move-result p0

    return p0
.end method

.method public moveToPrevious()Z
    .locals 1

    .line 187
    iget v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->mPosition:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;->moveToPosition(I)Z

    move-result p0

    return p0
.end method
