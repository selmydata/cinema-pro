.class public Lcom/sonyericsson/album/idd/common/IddEvent;
.super Ljava/lang/Object;
.source "IddEvent.java"


# instance fields
.field private mData:Lcom/google/protobuf/GeneratedMessageLite;

.field private mDump:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/google/protobuf/GeneratedMessageLite;Ljava/lang/String;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/sonyericsson/album/idd/common/IddEvent;->mData:Lcom/google/protobuf/GeneratedMessageLite;

    .line 17
    iput-object p2, p0, Lcom/sonyericsson/album/idd/common/IddEvent;->mDump:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getProbeDump()Ljava/lang/String;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/sonyericsson/album/idd/common/IddEvent;->mDump:Ljava/lang/String;

    return-object p0
.end method

.method public getProbeEvent()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/sonyericsson/album/idd/common/IddEvent;->mData:Lcom/google/protobuf/GeneratedMessageLite;

    return-object p0
.end method
