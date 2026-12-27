.class public Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;
.super Ljava/lang/Object;
.source "ProjectInfo.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;",
            ">;"
        }
    .end annotation
.end field

.field private static final transient FIRST_CLIP_ID:I = 0x0

.field public static final transient VERSION:I = 0x2


# instance fields
.field public fpsSetting:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/Expose;
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "FpsSetting"
    .end annotation
.end field

.field public fpsText:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/Expose;
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "FpsText"
    .end annotation
.end field

.field public fpsValue:D

.field private mHasSettingsValue:Z
    .annotation runtime Lcom/google/gson/annotations/Expose;
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "HasSettingsValue"
    .end annotation
.end field

.field private mLastClipId:I
    .annotation runtime Lcom/google/gson/annotations/Expose;
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "LastClipId"
    .end annotation
.end field

.field public mLookSetting:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "LookSetting"
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public mLookText:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "LookText"
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private mProjectName:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/Expose;
        serialize = false
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "ProjectName"
    .end annotation
.end field

.field private mProjectRelativePath:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/Expose;
        serialize = false
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "ProjectRelativePath"
    .end annotation
.end field

.field private mScreenGrab:Z
    .annotation runtime Lcom/google/gson/annotations/Expose;
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "ScreenGrab"
    .end annotation
.end field

.field private mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .annotation runtime Lcom/google/gson/annotations/Expose;
        serialize = false
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "StorageType"
    .end annotation
.end field

.field public mVersion:I
    .annotation runtime Lcom/google/gson/annotations/Expose;
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "Version"
    .end annotation
.end field

.field private mVideoCodecText:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/Expose;
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "VideoCodecText"
    .end annotation
.end field

.field private mVideoHdrText:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/Expose;
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "VideoHdrText"
    .end annotation
.end field

.field public videoCodecSetting:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/Expose;
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "VideoCodecSetting"
    .end annotation
.end field

.field public videoHdrSetting:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/Expose;
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "VideoHdrSetting"
    .end annotation
.end field

.field public videoSizeHeight:I
    .annotation runtime Lcom/google/gson/annotations/Expose;
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "VideoSizeHeight"
    .end annotation
.end field

.field public videoSizeSetting:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/Expose;
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "VideoSizeSetting"
    .end annotation
.end field

.field public videoSizeText:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/Expose;
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "VideoSizeText"
    .end annotation
.end field

.field public videoSizeWidth:I
    .annotation runtime Lcom/google/gson/annotations/Expose;
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "VideoSizeWidth"
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 165
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo$1;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo$1;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 136
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mVersion:I

    .line 137
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mProjectName:Ljava/lang/String;

    .line 138
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mProjectRelativePath:Ljava/lang/String;

    .line 139
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mLastClipId:I

    .line 140
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mScreenGrab:Z

    .line 141
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-ne v0, v2, :cond_1

    move v1, v2

    :cond_1
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mHasSettingsValue:Z

    if-eqz v1, :cond_2

    .line 143
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeSetting:Ljava/lang/String;

    .line 144
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeWidth:I

    .line 145
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeHeight:I

    .line 146
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeText:Ljava/lang/String;

    .line 147
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->fpsSetting:Ljava/lang/String;

    .line 148
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->fpsText:Ljava/lang/String;

    .line 149
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoHdrSetting:Ljava/lang/String;

    .line 150
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mVideoHdrText:Ljava/lang/String;

    .line 151
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoCodecSetting:Ljava/lang/String;

    .line 152
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mVideoCodecText:Ljava/lang/String;

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    .line 154
    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeSetting:Ljava/lang/String;

    .line 155
    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeText:Ljava/lang/String;

    .line 156
    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->fpsSetting:Ljava/lang/String;

    .line 157
    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->fpsText:Ljava/lang/String;

    .line 158
    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoHdrSetting:Ljava/lang/String;

    .line 159
    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mVideoHdrText:Ljava/lang/String;

    .line 160
    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoCodecSetting:Ljava/lang/String;

    .line 161
    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mVideoCodecText:Ljava/lang/String;

    :goto_1
    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 1

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 128
    iput v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mVersion:I

    .line 129
    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mProjectName:Ljava/lang/String;

    .line 130
    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mProjectRelativePath:Ljava/lang/String;

    .line 131
    iput-object p2, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    const/4 p1, 0x0

    .line 132
    iput p1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mLastClipId:I

    return-void
.end method

.method public static deserialize(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;
    .locals 2

    .line 253
    :try_start_0
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    const-class v1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {v0, p0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;
    :try_end_0
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 255
    :catch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid type for json. value : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public copyFrom(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 1

    .line 224
    iget v0, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mVersion:I

    iput v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mVersion:I

    .line 225
    iget-object v0, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mProjectName:Ljava/lang/String;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mProjectName:Ljava/lang/String;

    .line 226
    iget-object v0, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mProjectRelativePath:Ljava/lang/String;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mProjectRelativePath:Ljava/lang/String;

    .line 227
    iget v0, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mLastClipId:I

    iput v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mLastClipId:I

    .line 228
    iget-boolean v0, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mHasSettingsValue:Z

    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mHasSettingsValue:Z

    .line 229
    iget-object v0, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeSetting:Ljava/lang/String;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeSetting:Ljava/lang/String;

    .line 230
    iget v0, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeWidth:I

    iput v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeWidth:I

    .line 231
    iget v0, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeHeight:I

    iput v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeHeight:I

    .line 232
    iget-object v0, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeText:Ljava/lang/String;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeText:Ljava/lang/String;

    .line 233
    iget-object v0, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->fpsSetting:Ljava/lang/String;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->fpsSetting:Ljava/lang/String;

    .line 234
    iget-object v0, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->fpsText:Ljava/lang/String;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->fpsText:Ljava/lang/String;

    .line 235
    iget-object v0, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoHdrSetting:Ljava/lang/String;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoHdrSetting:Ljava/lang/String;

    .line 236
    iget-object v0, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mVideoHdrText:Ljava/lang/String;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mVideoHdrText:Ljava/lang/String;

    .line 237
    iget-object v0, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoCodecSetting:Ljava/lang/String;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoCodecSetting:Ljava/lang/String;

    .line 238
    iget-object v0, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mVideoCodecText:Ljava/lang/String;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mVideoCodecText:Ljava/lang/String;

    .line 239
    iget-boolean v0, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mScreenGrab:Z

    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mScreenGrab:Z

    .line 240
    iget-object p1, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-void
.end method

.method public describeContents()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getLastClipId()I
    .locals 0

    .line 277
    iget p0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mLastClipId:I

    return p0
.end method

.method public getProjectName()Ljava/lang/String;
    .locals 0

    .line 261
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mProjectName:Ljava/lang/String;

    return-object p0
.end method

.method public getProjectRelativePath()Ljava/lang/String;
    .locals 0

    .line 269
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mProjectRelativePath:Ljava/lang/String;

    return-object p0
.end method

.method public getSerialized()Ljava/lang/String;
    .locals 1

    .line 244
    new-instance v0, Lcom/google/gson/GsonBuilder;

    invoke-direct {v0}, Lcom/google/gson/GsonBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->excludeFieldsWithoutExposeAnnotation()Lcom/google/gson/GsonBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->create()Lcom/google/gson/Gson;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSerializedForPreference()Ljava/lang/String;
    .locals 1

    .line 248
    new-instance v0, Lcom/google/gson/GsonBuilder;

    invoke-direct {v0}, Lcom/google/gson/GsonBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->create()Lcom/google/gson/Gson;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 0

    .line 293
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-object p0
.end method

.method public hasScreenGrab()Z
    .locals 0

    .line 285
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mScreenGrab:Z

    return p0
.end method

.method public setHasScreenGrab(Z)V
    .locals 0

    .line 289
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mScreenGrab:Z

    return-void
.end method

.method public setLastClipId(I)V
    .locals 0

    .line 281
    iput p1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mLastClipId:I

    return-void
.end method

.method public setProjectName(Ljava/lang/String;)V
    .locals 0

    .line 265
    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mProjectName:Ljava/lang/String;

    return-void
.end method

.method public setProjectRelativePath(Ljava/lang/String;)V
    .locals 0

    .line 273
    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mProjectRelativePath:Ljava/lang/String;

    return-void
.end method

.method public setProjectSettings(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 304
    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeSetting:Ljava/lang/String;

    .line 305
    iput p2, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeWidth:I

    .line 306
    iput p3, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeHeight:I

    .line 307
    iput-object p4, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeText:Ljava/lang/String;

    .line 309
    iput-object p5, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->fpsSetting:Ljava/lang/String;

    .line 310
    iput-object p6, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->fpsText:Ljava/lang/String;

    .line 312
    iput-object p7, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoHdrSetting:Ljava/lang/String;

    .line 313
    iput-object p8, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mVideoHdrText:Ljava/lang/String;

    .line 315
    iput-object p9, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoCodecSetting:Ljava/lang/String;

    .line 316
    iput-object p10, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mVideoCodecText:Ljava/lang/String;

    const/4 p1, 0x1

    .line 318
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mHasSettingsValue:Z

    return-void
.end method

.method public setStorageType(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 0

    .line 297
    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-void
.end method

.method public size()I
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 323
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "{ProjectName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mProjectName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Path="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mProjectRelativePath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 324
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mHasSettingsValue:Z

    if-eqz p0, :cond_0

    const-string p0, ", hasSettingVales"

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "}"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 184
    iget p2, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mVersion:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 185
    iget-object p2, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mProjectName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 186
    iget-object p2, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mProjectRelativePath:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 187
    iget p2, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mLastClipId:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 188
    iget-boolean p2, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mScreenGrab:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 189
    iget-boolean p2, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mHasSettingsValue:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 190
    iget-object p2, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeSetting:Ljava/lang/String;

    if-eqz p2, :cond_0

    .line 191
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 192
    iget p2, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeWidth:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 193
    iget p2, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeHeight:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 195
    :cond_0
    iget-object p2, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeText:Ljava/lang/String;

    if-eqz p2, :cond_1

    .line 196
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 198
    :cond_1
    iget-object p2, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->fpsSetting:Ljava/lang/String;

    if-eqz p2, :cond_2

    .line 199
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 201
    :cond_2
    iget-object p2, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->fpsText:Ljava/lang/String;

    if-eqz p2, :cond_3

    .line 202
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 204
    :cond_3
    iget-object p2, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoHdrSetting:Ljava/lang/String;

    if-eqz p2, :cond_4

    .line 205
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 207
    :cond_4
    iget-object p2, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mVideoHdrText:Ljava/lang/String;

    if-eqz p2, :cond_5

    .line 208
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 210
    :cond_5
    iget-object p2, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoCodecSetting:Ljava/lang/String;

    if-eqz p2, :cond_6

    .line 211
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 213
    :cond_6
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mVideoCodecText:Ljava/lang/String;

    if-eqz p0, :cond_7

    .line 214
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    :cond_7
    return-void
.end method
