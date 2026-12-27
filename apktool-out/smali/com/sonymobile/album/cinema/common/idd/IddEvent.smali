.class public Lcom/sonymobile/album/cinema/common/idd/IddEvent;
.super Ljava/lang/Object;
.source "IddEvent.java"


# instance fields
.field private mData:Lcom/google/protobuf/GeneratedMessageLite;

.field private mDump:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/google/protobuf/GeneratedMessageLite;Ljava/lang/String;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/idd/IddEvent;->mData:Lcom/google/protobuf/GeneratedMessageLite;

    .line 24
    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/idd/IddEvent;->mDump:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getProbeDump()Ljava/lang/String;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/idd/IddEvent;->mDump:Ljava/lang/String;

    return-object p0
.end method

.method public getProbeEvent()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/idd/IddEvent;->mData:Lcom/google/protobuf/GeneratedMessageLite;

    return-object p0
.end method
