.class public Lcom/sonyericsson/album/common/util/SdkVersion$VERSION_CODES;
.super Ljava/lang/Object;
.source "SdkVersion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/album/common/util/SdkVersion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "VERSION_CODES"
.end annotation


# static fields
.field public static final P:I = 0x1c


# instance fields
.field final synthetic this$0:Lcom/sonyericsson/album/common/util/SdkVersion;


# direct methods
.method public constructor <init>(Lcom/sonyericsson/album/common/util/SdkVersion;)V
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/sonyericsson/album/common/util/SdkVersion$VERSION_CODES;->this$0:Lcom/sonyericsson/album/common/util/SdkVersion;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
