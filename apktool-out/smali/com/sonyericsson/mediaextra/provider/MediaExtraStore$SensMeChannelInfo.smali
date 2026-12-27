.class public Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$SensMeChannelInfo;
.super Ljava/lang/Object;
.source "MediaExtraStore.java"

# interfaces
.implements Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$SensMeChannelInfoColumns;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/mediaextra/provider/MediaExtraStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SensMeChannelInfo"
.end annotation


# static fields
.field public static final CONTENT_ITEM_TYPE:Ljava/lang/String; = "vnd.android.cursor.item/vnd.sonyericsson.sensmechannels"

.field public static final CONTENT_TYPE:Ljava/lang/String; = "vnd.android.cursor.dir/vnd.sonyericsson.sensmechannels"

.field public static final DEFAULT_SORT_ORDER:Ljava/lang/String; = "audio_id"

.field public static final EXTERNAL_CONTENT_URI:Landroid/net/Uri;

.field public static final INTERNAL_CONTENT_URI:Landroid/net/Uri;

.field public static final TYPE_DANCE:I = 0x320

.field public static final TYPE_DAYTIME:I = 0x66

.field public static final TYPE_EMOTIONAL:I = 0x2bc

.field public static final TYPE_ENERGETIC:I = 0xc8

.field public static final TYPE_EVENING:I = 0x67

.field public static final TYPE_EXTREME:I = 0x384

.field public static final TYPE_LOUNGE:I = 0x258

.field public static final TYPE_MELLOW:I = 0x1f4

.field public static final TYPE_MIDNIGHT:I = 0x69

.field public static final TYPE_MORNING:I = 0x65

.field public static final TYPE_NIGHT:I = 0x68

.field public static final TYPE_NONE:I = 0x0

.field public static final TYPE_RELAX:I = 0x12c

.field public static final TYPE_UPBEAT:I = 0x190


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 125
    const-string v0, "internal"

    invoke-static {v0}, Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$SensMeChannelInfo;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$SensMeChannelInfo;->INTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 130
    const-string v0, "external"

    invoke-static {v0}, Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$SensMeChannelInfo;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$SensMeChannelInfo;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getContentUri(Ljava/lang/String;)Landroid/net/Uri;
    .locals 2

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "content://com.sonyericsson.mediaextra/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/channels"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method public static getContentUri(Ljava/lang/String;I)Landroid/net/Uri;
    .locals 2

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "content://com.sonyericsson.mediaextra/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/channels/type/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method public static isValidChannelType(I)Z
    .locals 1

    if-eqz p0, :cond_0

    const/16 v0, 0xc8

    if-eq p0, v0, :cond_0

    const/16 v0, 0x12c

    if-eq p0, v0, :cond_0

    const/16 v0, 0x190

    if-eq p0, v0, :cond_0

    const/16 v0, 0x1f4

    if-eq p0, v0, :cond_0

    const/16 v0, 0x258

    if-eq p0, v0, :cond_0

    const/16 v0, 0x2bc

    if-eq p0, v0, :cond_0

    const/16 v0, 0x320

    if-eq p0, v0, :cond_0

    const/16 v0, 0x384

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return p0

    :cond_0
    :pswitch_0
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x65
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
