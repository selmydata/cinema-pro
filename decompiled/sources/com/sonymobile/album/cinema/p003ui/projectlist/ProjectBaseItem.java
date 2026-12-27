package com.sonymobile.album.cinema.p003ui.projectlist;

/* JADX INFO: loaded from: classes.dex */
class ProjectBaseItem {
    public boolean isChecked;
    public final long latestDataId;
    public final long latestDataTimestamp;
    public final String latestDataType;
    public final int numberOfClips;
    public final int numberOfScreenGrabs;
    public final String projectDirectoryName;
    public final String projectRelativePath;
    public final String projectVolumeName;

    public ProjectBaseItem(long j, String str, long j2, String str2, String str3, String str4, int i, int i2) {
        this.latestDataId = j;
        this.latestDataType = str;
        this.latestDataTimestamp = j2;
        this.projectVolumeName = str2;
        this.projectRelativePath = str3;
        this.projectDirectoryName = str4;
        this.numberOfClips = i;
        this.numberOfScreenGrabs = i2;
    }
}
