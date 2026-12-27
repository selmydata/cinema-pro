.class public Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor;
.super Landroid/database/CursorWrapper;
.source "GenieCursor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor$UnknownInfo;
    }
.end annotation


# static fields
.field private static final SMFMF_NONE:I = -0x1

.field private static final SMFMF_V1:I = 0x1

.field private static final SMFMF_V2:I = 0x2


# instance fields
.field private final mType:I

.field private mUnknown:Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor$UnknownInfo;


# direct methods
.method public constructor <init>(ILandroid/database/Cursor;Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor$UnknownInfo;)V
    .locals 0

    .line 54
    invoke-direct {p0, p2}, Landroid/database/CursorWrapper;-><init>(Landroid/database/Cursor;)V

    .line 56
    iput p1, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor;->mType:I

    .line 57
    iput-object p3, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor;->mUnknown:Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor$UnknownInfo;

    return-void
.end method

.method private getSmfmfVersion()I
    .locals 2

    .line 117
    const-string v0, "smfmf_12tonev1_state"

    invoke-super {p0, v0}, Landroid/database/CursorWrapper;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 118
    invoke-super {p0, v0}, Landroid/database/CursorWrapper;->getInt(I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 121
    const-string v0, "smfmf_12tonev2_state"

    invoke-super {p0, v0}, Landroid/database/CursorWrapper;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 122
    invoke-super {p0, v0}, Landroid/database/CursorWrapper;->getInt(I)I

    move-result p0

    if-ne p0, v1, :cond_1

    const/4 v1, 0x2

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    :cond_1
    :goto_0
    return v1
.end method


# virtual methods
.method public getColumnIndex(Ljava/lang/String;)I
    .locals 1

    .line 64
    iget v0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor;->mType:I

    invoke-static {v0, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToRawColumnName(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 66
    invoke-super {p0, p1}, Landroid/database/CursorWrapper;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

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

    .line 77
    iget v0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor;->mType:I

    invoke-static {v0, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToRawColumnName(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 79
    invoke-super {p0, p1}, Landroid/database/CursorWrapper;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 81
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public getInt(I)I
    .locals 1

    .line 106
    const-string v0, "smfmf_versions"

    invoke-super {p0, v0}, Landroid/database/CursorWrapper;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    if-ne p1, v0, :cond_0

    .line 107
    invoke-direct {p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor;->getSmfmfVersion()I

    move-result p0

    return p0

    .line 110
    :cond_0
    invoke-super {p0, p1}, Landroid/database/CursorWrapper;->getInt(I)I

    move-result p0

    return p0
.end method

.method public getString(I)Ljava/lang/String;
    .locals 2

    .line 89
    invoke-super {p0, p1}, Landroid/database/CursorWrapper;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 91
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor;->mUnknown:Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor$UnknownInfo;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor$UnknownInfo;->getColumnIndex()I

    move-result v1

    if-ne p1, v1, :cond_0

    .line 93
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor;->mUnknown:Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor$UnknownInfo;

    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor$UnknownInfo;->getString()Ljava/lang/String;

    move-result-object v0

    .line 96
    :cond_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v0, 0x0

    :cond_1
    return-object v0
.end method
