.class public final Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "CinemaProArchive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;",
        ">;"
    }
.end annotation


# instance fields
.field private result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;


# direct methods
.method static bridge synthetic -$$Nest$mbuildParsed(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smcreate()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;
    .locals 1

    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    move-result-object v0

    return-object v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 2707
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>()V

    return-void
.end method

.method private buildParsed()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 2748
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2752
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    move-result-object p0

    return-object p0

    .line 2749
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    .line 2750
    invoke-virtual {p0}, Lcom/google/protobuf/UninitializedMessageException;->asInvalidProtocolBufferException()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private static create()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;
    .locals 3

    .line 2710
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;-><init>()V

    .line 2711
    new-instance v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed-IA;)V

    iput-object v1, v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic build()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 2701
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    move-result-object p0

    return-object p0
.end method

.method public build()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;
    .locals 1

    .line 2740
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2741
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    invoke-static {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->newUninitializedMessageException(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/UninitializedMessageException;

    move-result-object p0

    throw p0

    .line 2743
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic buildPartial()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 2701
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    move-result-object p0

    return-object p0
.end method

.method public buildPartial()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;
    .locals 2

    .line 2756
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 2761
    iput-object v1, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    return-object v0

    .line 2757
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "build() has already been called on this Builder."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic clear()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 2701
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clear()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;
    .locals 2

    .line 2720
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    if-eqz v0, :cond_0

    .line 2724
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;-><init>(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed-IA;)V

    iput-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    return-object p0

    .line 2721
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot call clear() after build()."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public clearContentType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;
    .locals 2

    .line 2846
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->-$$Nest$fputhasContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;Z)V

    .line 2847
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;->CLIP:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->-$$Nest$fputcontentType_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)V

    return-object p0
.end method

.method public clearDestinationToSave()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;
    .locals 2

    .line 2888
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->-$$Nest$fputhasDestinationToSave(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;Z)V

    .line 2889
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;->EMMC:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->-$$Nest$fputdestinationToSave_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;)V

    return-object p0
.end method

.method public clearFrom()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;
    .locals 2

    .line 2867
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->-$$Nest$fputhasFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;Z)V

    .line 2868
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->CINEMA:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->-$$Nest$fputfrom_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;)V

    return-object p0
.end method

.method public clearHighRefreshRateChanged()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;
    .locals 2

    .line 2906
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->-$$Nest$fputhasHighRefreshRateChanged(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;Z)V

    .line 2907
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->-$$Nest$fputhighRefreshRateChanged_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;Z)V

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/AbstractMessageLite$Builder;
    .locals 0

    .line 2701
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 2701
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Lcom/google/protobuf/MessageLite$Builder;
    .locals 0

    .line 2701
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;
    .locals 1

    .line 2729
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->create()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 2701
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->clone()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public getContentType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;
    .locals 0

    .line 2835
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->getContentType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 2701
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;
    .locals 0

    .line 2701
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultInstanceForType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;
    .locals 0

    .line 2733
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    move-result-object p0

    return-object p0
.end method

.method public getDestinationToSave()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;
    .locals 0

    .line 2877
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->getDestinationToSave()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;

    move-result-object p0

    return-object p0
.end method

.method public getFrom()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;
    .locals 0

    .line 2856
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->getFrom()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    move-result-object p0

    return-object p0
.end method

.method public getHighRefreshRateChanged()Z
    .locals 0

    .line 2898
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->getHighRefreshRateChanged()Z

    move-result p0

    return p0
.end method

.method public hasContentType()Z
    .locals 0

    .line 2832
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->hasContentType()Z

    move-result p0

    return p0
.end method

.method public hasDestinationToSave()Z
    .locals 0

    .line 2874
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->hasDestinationToSave()Z

    move-result p0

    return p0
.end method

.method public hasFrom()Z
    .locals 0

    .line 2853
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->hasFrom()Z

    move-result p0

    return p0
.end method

.method public hasHighRefreshRateChanged()Z
    .locals 0

    .line 2895
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->hasHighRefreshRateChanged()Z

    move-result p0

    return p0
.end method

.method protected bridge synthetic internalGetResult()Lcom/google/protobuf/GeneratedMessageLite;
    .locals 0

    .line 2701
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    move-result-object p0

    return-object p0
.end method

.method protected internalGetResult()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;
    .locals 0

    .line 2716
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    return-object p0
.end method

.method public isInitialized()Z
    .locals 0

    .line 2737
    iget-object p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->isInitialized()Z

    move-result p0

    return p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/AbstractMessageLite$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2701
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/GeneratedMessageLite$Builder;
    .locals 0

    .line 2701
    check-cast p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/MessageLite$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2701
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    move-result-object p0

    return-object p0
.end method

.method public mergeFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2787
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    if-eqz v0, :cond_5

    const/16 v1, 0x8

    if-eq v0, v1, :cond_4

    const/16 v1, 0x10

    if-eq v0, v1, :cond_3

    const/16 v1, 0x18

    if-eq v0, v1, :cond_2

    const/16 v1, 0x20

    if-eq v0, v1, :cond_1

    .line 2792
    invoke-virtual {p0, p1, p2, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->parseUnknownField(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 2822
    :cond_1
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readBool()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->setHighRefreshRateChanged(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    goto :goto_0

    .line 2814
    :cond_2
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2815
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2817
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->setDestinationToSave(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    goto :goto_0

    .line 2806
    :cond_3
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2807
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2809
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->setFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    goto :goto_0

    .line 2798
    :cond_4
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    .line 2799
    invoke-static {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;->valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2801
    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->setContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    goto :goto_0

    :cond_5
    return-object p0
.end method

.method public mergeFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;
    .locals 1

    .line 2766
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->getDefaultInstance()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return-object p0

    .line 2767
    :cond_0
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->hasContentType()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2768
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->getContentType()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->setContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    .line 2770
    :cond_1
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->hasFrom()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2771
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->getFrom()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->setFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    .line 2773
    :cond_2
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->hasDestinationToSave()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2774
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->getDestinationToSave()Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->setDestinationToSave(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    .line 2776
    :cond_3
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->hasHighRefreshRateChanged()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 2777
    invoke-virtual {p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->getHighRefreshRateChanged()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->setHighRefreshRateChanged(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;

    :cond_4
    return-object p0
.end method

.method public setContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;
    .locals 2

    .line 2839
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2841
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->-$$Nest$fputhasContentType(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;Z)V

    .line 2842
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->-$$Nest$fputcontentType_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$ContentType;)V

    return-object p0
.end method

.method public setDestinationToSave(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;
    .locals 2

    .line 2881
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2883
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->-$$Nest$fputhasDestinationToSave(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;Z)V

    .line 2884
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->-$$Nest$fputdestinationToSave_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveCommon$DestinationToSave;)V

    return-object p0
.end method

.method public setFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;
    .locals 2

    .line 2860
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2862
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->-$$Nest$fputhasFrom(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;Z)V

    .line 2863
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->-$$Nest$fputfrom_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$LaunchAppName;)V

    return-object p0
.end method

.method public setHighRefreshRateChanged(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;
    .locals 2

    .line 2901
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->-$$Nest$fputhasHighRefreshRateChanged(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;Z)V

    .line 2902
    iget-object v0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed$Builder;->result:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;

    invoke-static {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;->-$$Nest$fputhighRefreshRateChanged_(Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveContentsPlayed;Z)V

    return-object p0
.end method
