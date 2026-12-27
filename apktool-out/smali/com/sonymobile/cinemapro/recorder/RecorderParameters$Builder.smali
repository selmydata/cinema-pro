.class public Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;
.super Ljava/lang/Object;
.source "RecorderParameters.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/recorder/RecorderParameters;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private final mParameters:Lcom/sonymobile/cinemapro/recorder/RecorderParameters;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/recorder/RecordingProfile;Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)V
    .locals 2

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 147
    new-instance v0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, v1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;-><init>(Lcom/sonymobile/cinemapro/recorder/RecordingProfile;Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;Lcom/sonymobile/cinemapro/recorder/RecorderParameters-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;->mParameters:Lcom/sonymobile/cinemapro/recorder/RecorderParameters;

    return-void
.end method


# virtual methods
.method public build()Lcom/sonymobile/cinemapro/recorder/RecorderParameters;
    .locals 0

    .line 186
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;->mParameters:Lcom/sonymobile/cinemapro/recorder/RecorderParameters;

    return-object p0
.end method

.method public setDataSpace(Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;)Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;->mParameters:Lcom/sonymobile/cinemapro/recorder/RecorderParameters;

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->-$$Nest$fputmDataSpace(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;)V

    return-object p0
.end method

.method public setHdr(Z)Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;
    .locals 1

    .line 181
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;->mParameters:Lcom/sonymobile/cinemapro/recorder/RecorderParameters;

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->-$$Nest$fputmIsHdr(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;Z)V

    return-object p0
.end method

.method public setLocation(Landroid/location/Location;)Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;->mParameters:Lcom/sonymobile/cinemapro/recorder/RecorderParameters;

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->-$$Nest$fputmLocation(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;Landroid/location/Location;)V

    return-object p0
.end method

.method public setMaxDuration(I)Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;->mParameters:Lcom/sonymobile/cinemapro/recorder/RecorderParameters;

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->-$$Nest$fputmMaxDuration(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;I)V

    return-object p0
.end method

.method public setMaxFileSize(J)Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;
    .locals 3

    .line 161
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;->mParameters:Lcom/sonymobile/cinemapro/recorder/RecorderParameters;

    const-wide v1, 0x3b9aca0000L

    invoke-static {p1, p2, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    invoke-static {v0, p1, p2}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->-$$Nest$fputmMaxFileSize(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;J)V

    return-object p0
.end method

.method public setMicrophoneEnabled(Z)Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;
    .locals 1

    .line 171
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;->mParameters:Lcom/sonymobile/cinemapro/recorder/RecorderParameters;

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->-$$Nest$fputmIsMicrophoneEnabled(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;Z)V

    return-object p0
.end method

.method public setOrientationHint(I)Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;->mParameters:Lcom/sonymobile/cinemapro/recorder/RecorderParameters;

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->-$$Nest$fputmOrientationHint(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;I)V

    return-object p0
.end method
