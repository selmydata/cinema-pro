.class Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$1;
.super Ljava/lang/Object;
.source "YomiSortCursor.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;


# direct methods
.method constructor <init>(Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$1;->this$0:Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;)I
    .locals 2

    .line 46
    iget-object p0, p1, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;->orderby1:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    const/4 v0, -0x1

    if-eqz p0, :cond_4

    .line 47
    iget-object p0, p2, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;->orderby1:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    const/4 v1, 0x1

    if-eqz p0, :cond_3

    .line 49
    iget-object p0, p1, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;->orderby2:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 50
    iget-object p0, p2, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;->orderby2:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    .line 54
    :cond_1
    iget-object p0, p2, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;->orderby2:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_1

    .line 57
    :cond_2
    iget-object p0, p1, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;->orderby2:Ljava/lang/String;

    iget-object p1, p2, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;->orderby2:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    goto :goto_1

    :cond_3
    :goto_0
    move v0, v1

    goto :goto_1

    .line 64
    :cond_4
    iget-object p0, p2, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;->orderby1:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_5

    goto :goto_1

    .line 68
    :cond_5
    iget-object p0, p1, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;->orderby1:Ljava/lang/String;

    iget-object p1, p2, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;->orderby1:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    :goto_1
    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 41
    check-cast p1, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;

    check-cast p2, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;

    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$1;->compare(Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor$SortEntry;)I

    move-result p0

    return p0
.end method
