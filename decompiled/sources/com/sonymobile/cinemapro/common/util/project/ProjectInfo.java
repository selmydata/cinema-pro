package com.sonymobile.cinemapro.common.util.project;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.JsonSyntaxException;
import com.google.gson.annotations.Expose;
import com.google.gson.annotations.SerializedName;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.storage.StorageType;

/* JADX INFO: loaded from: classes.dex */
public class ProjectInfo implements Parcelable, MemoryCacheManager.Cacheable {
    public static final Parcelable.Creator<ProjectInfo> CREATOR = new Parcelable.Creator<ProjectInfo>() { // from class: com.sonymobile.cinemapro.common.util.project.ProjectInfo.1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public ProjectInfo createFromParcel(Parcel parcel) {
            return new ProjectInfo(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public ProjectInfo[] newArray(int i) {
            return new ProjectInfo[i];
        }
    };
    private static final transient int FIRST_CLIP_ID = 0;
    public static final transient int VERSION = 2;

    @SerializedName("FpsSetting")
    @Expose
    public String fpsSetting;

    @SerializedName("FpsText")
    @Expose
    public String fpsText;
    public double fpsValue;

    @SerializedName("HasSettingsValue")
    @Expose
    private boolean mHasSettingsValue;

    @SerializedName("LastClipId")
    @Expose
    private int mLastClipId;

    @SerializedName("LookSetting")
    @Deprecated
    public String mLookSetting;

    @SerializedName("LookText")
    @Deprecated
    public String mLookText;

    @SerializedName("ProjectName")
    @Expose(serialize = false)
    private String mProjectName;

    @SerializedName("ProjectRelativePath")
    @Expose(serialize = false)
    private String mProjectRelativePath;

    @SerializedName("ScreenGrab")
    @Expose
    private boolean mScreenGrab;

    @SerializedName("StorageType")
    @Expose(serialize = false)
    private StorageType mStorageType;

    @SerializedName("Version")
    @Expose
    public int mVersion;

    @SerializedName("VideoCodecText")
    @Expose
    private String mVideoCodecText;

    @SerializedName("VideoHdrText")
    @Expose
    private String mVideoHdrText;

    @SerializedName("VideoCodecSetting")
    @Expose
    public String videoCodecSetting;

    @SerializedName("VideoHdrSetting")
    @Expose
    public String videoHdrSetting;

    @SerializedName("VideoSizeHeight")
    @Expose
    public int videoSizeHeight;

    @SerializedName("VideoSizeSetting")
    @Expose
    public String videoSizeSetting;

    @SerializedName("VideoSizeText")
    @Expose
    public String videoSizeText;

    @SerializedName("VideoSizeWidth")
    @Expose
    public int videoSizeWidth;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    @Override // com.sonymobile.cinemapro.common.util.project.MemoryCacheManager.Cacheable
    public int size() {
        return 1;
    }

    public ProjectInfo() {
    }

    public ProjectInfo(String str, StorageType storageType) {
        this.mVersion = 2;
        this.mProjectName = str;
        this.mProjectRelativePath = ProjectPathUtils.getProjectRelativePath(str);
        this.mStorageType = storageType;
        this.mLastClipId = 0;
    }

    private ProjectInfo(Parcel parcel) {
        this.mVersion = parcel.readInt();
        this.mProjectName = parcel.readString();
        this.mProjectRelativePath = parcel.readString();
        this.mLastClipId = parcel.readInt();
        this.mScreenGrab = parcel.readInt() == 1;
        boolean z = parcel.readInt() == 1;
        this.mHasSettingsValue = z;
        if (z) {
            this.videoSizeSetting = parcel.readString();
            this.videoSizeWidth = parcel.readInt();
            this.videoSizeHeight = parcel.readInt();
            this.videoSizeText = parcel.readString();
            this.fpsSetting = parcel.readString();
            this.fpsText = parcel.readString();
            this.videoHdrSetting = parcel.readString();
            this.mVideoHdrText = parcel.readString();
            this.videoCodecSetting = parcel.readString();
            this.mVideoCodecText = parcel.readString();
            return;
        }
        this.videoSizeSetting = null;
        this.videoSizeText = null;
        this.fpsSetting = null;
        this.fpsText = null;
        this.videoHdrSetting = null;
        this.mVideoHdrText = null;
        this.videoCodecSetting = null;
        this.mVideoCodecText = null;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeInt(this.mVersion);
        parcel.writeString(this.mProjectName);
        parcel.writeString(this.mProjectRelativePath);
        parcel.writeInt(this.mLastClipId);
        parcel.writeInt(this.mScreenGrab ? 1 : 0);
        parcel.writeInt(this.mHasSettingsValue ? 1 : 0);
        String str = this.videoSizeSetting;
        if (str != null) {
            parcel.writeString(str);
            parcel.writeInt(this.videoSizeWidth);
            parcel.writeInt(this.videoSizeHeight);
        }
        String str2 = this.videoSizeText;
        if (str2 != null) {
            parcel.writeString(str2);
        }
        String str3 = this.fpsSetting;
        if (str3 != null) {
            parcel.writeString(str3);
        }
        String str4 = this.fpsText;
        if (str4 != null) {
            parcel.writeString(str4);
        }
        String str5 = this.videoHdrSetting;
        if (str5 != null) {
            parcel.writeString(str5);
        }
        String str6 = this.mVideoHdrText;
        if (str6 != null) {
            parcel.writeString(str6);
        }
        String str7 = this.videoCodecSetting;
        if (str7 != null) {
            parcel.writeString(str7);
        }
        String str8 = this.mVideoCodecText;
        if (str8 != null) {
            parcel.writeString(str8);
        }
    }

    public void copyFrom(ProjectInfo projectInfo) {
        this.mVersion = projectInfo.mVersion;
        this.mProjectName = projectInfo.mProjectName;
        this.mProjectRelativePath = projectInfo.mProjectRelativePath;
        this.mLastClipId = projectInfo.mLastClipId;
        this.mHasSettingsValue = projectInfo.mHasSettingsValue;
        this.videoSizeSetting = projectInfo.videoSizeSetting;
        this.videoSizeWidth = projectInfo.videoSizeWidth;
        this.videoSizeHeight = projectInfo.videoSizeHeight;
        this.videoSizeText = projectInfo.videoSizeText;
        this.fpsSetting = projectInfo.fpsSetting;
        this.fpsText = projectInfo.fpsText;
        this.videoHdrSetting = projectInfo.videoHdrSetting;
        this.mVideoHdrText = projectInfo.mVideoHdrText;
        this.videoCodecSetting = projectInfo.videoCodecSetting;
        this.mVideoCodecText = projectInfo.mVideoCodecText;
        this.mScreenGrab = projectInfo.mScreenGrab;
        this.mStorageType = projectInfo.mStorageType;
    }

    public String getSerialized() {
        return new GsonBuilder().excludeFieldsWithoutExposeAnnotation().create().toJson(this);
    }

    public String getSerializedForPreference() {
        return new GsonBuilder().create().toJson(this);
    }

    public static ProjectInfo deserialize(String str) {
        try {
            return (ProjectInfo) new Gson().fromJson(str, ProjectInfo.class);
        } catch (JsonSyntaxException unused) {
            CamLog.m79e("Invalid type for json. value : " + str);
            return null;
        }
    }

    public String getProjectName() {
        return this.mProjectName;
    }

    public void setProjectName(String str) {
        this.mProjectName = str;
    }

    public String getProjectRelativePath() {
        return this.mProjectRelativePath;
    }

    public void setProjectRelativePath(String str) {
        this.mProjectRelativePath = str;
    }

    public int getLastClipId() {
        return this.mLastClipId;
    }

    public void setLastClipId(int i) {
        this.mLastClipId = i;
    }

    public boolean hasScreenGrab() {
        return this.mScreenGrab;
    }

    public void setHasScreenGrab(boolean z) {
        this.mScreenGrab = z;
    }

    public StorageType getStorageType() {
        return this.mStorageType;
    }

    public void setStorageType(StorageType storageType) {
        this.mStorageType = storageType;
    }

    public void setProjectSettings(String str, int i, int i2, String str2, String str3, String str4, String str5, String str6, String str7, String str8) {
        this.videoSizeSetting = str;
        this.videoSizeWidth = i;
        this.videoSizeHeight = i2;
        this.videoSizeText = str2;
        this.fpsSetting = str3;
        this.fpsText = str4;
        this.videoHdrSetting = str5;
        this.mVideoHdrText = str6;
        this.videoCodecSetting = str7;
        this.mVideoCodecText = str8;
        this.mHasSettingsValue = true;
    }

    public String toString() {
        return getClass().getSimpleName() + "{ProjectName=" + this.mProjectName + ", Path=" + this.mProjectRelativePath + (this.mHasSettingsValue ? ", hasSettingVales" : "") + "}";
    }
}
