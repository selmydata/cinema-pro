package com.sonymobile.cinemapro.view.tutorial;

import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.SettingInfoActivity;
import kotlin.Metadata;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;

/* JADX INFO: compiled from: TutorialType.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0015\n\u0000\n\u0002\u0010\u0018\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0011\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B?\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\u0007\u0012\u0006\u0010\u000b\u001a\u00020\u0007\u0012\u0006\u0010\f\u001a\u00020\r¢\u0006\u0002\u0010\u000eR\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u000b\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0012R\u0011\u0010\n\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0012R\u0011\u0010\f\u001a\u00020\r¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0018R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u001aj\u0002\b\u001bj\u0002\b\u001cj\u0002\b\u001d¨\u0006\u001e"}, m89d2 = {"Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;", "", "pageNum", "", "mediaContentsResourceType", "Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;", "contentsImageIdList", "", "contentsCheckLoopingList", "", "contentsTitleIdList", "contentsDescriptionIdList", "layoutType", "Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;", "(Ljava/lang/String;IILcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;[I[Z[I[ILcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;)V", "getContentsCheckLoopingList", "()[Z", "getContentsDescriptionIdList", "()[I", "getContentsImageIdList", "getContentsTitleIdList", "getLayoutType", "()Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;", "getMediaContentsResourceType", "()Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;", "getPageNum", "()I", "CINEMA_WIZARD", "MIC_SETTING_WIZARD", "MFHDR_SETTING_WIZARD", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public enum TutorialType {
    CINEMA_WIZARD(4, PagingTutorialContentView.MediaContentsResourceType.VIDEO, new int[]{C1007R.raw.cine_rec_wizard_overview, C1007R.raw.cine_rec_wizard_howto_1, C1007R.raw.cine_rec_wizard_howto_2, C1007R.raw.cine_rec_wizard_howto_3}, new boolean[]{false, true, true, true}, new int[]{C1007R.string.cinema_rec_tutorial_title_overview_txt, C1007R.string.cinema_rec_tutorial_title_howto_1_txt, C1007R.string.cinema_rec_tutorial_title_howto_2_txt, C1007R.string.cinema_rec_tutorial_title_howto_3_txt}, new int[]{C1007R.string.cinema_rec_tutorial_contents_howto_0_txt, C1007R.string.cinema_rec_tutorial_contents_howto_1_txt, C1007R.string.cinema_rec_tutorial_contents_howto_2_txt, C1007R.string.cinema_rec_tutorial_contents_howto_3_txt}, SettingInfoActivity.LayoutType.INFO_PAGE_COMMON),
    MIC_SETTING_WIZARD(1, PagingTutorialContentView.MediaContentsResourceType.IMAGE, new int[]{C1007R.drawable.cinemapro_menu_info_mic_updated_icn}, new boolean[]{false}, new int[]{C1007R.string.cinema_rec_3rd_title_mic_txt}, new int[]{C1007R.string.cinema_rec_tutorial_contents_about_mic_txt}, SettingInfoActivity.LayoutType.INFO_PAGE_COMMON),
    MFHDR_SETTING_WIZARD(1, PagingTutorialContentView.MediaContentsResourceType.IMAGE, new int[]{-1}, new boolean[]{false}, new int[]{-1}, new int[]{-1}, SettingInfoActivity.LayoutType.INFO_PAGE_NO_IMAGE);

    private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());
    private final boolean[] contentsCheckLoopingList;
    private final int[] contentsDescriptionIdList;
    private final int[] contentsImageIdList;
    private final int[] contentsTitleIdList;
    private final SettingInfoActivity.LayoutType layoutType;
    private final PagingTutorialContentView.MediaContentsResourceType mediaContentsResourceType;
    private final int pageNum;

    public static EnumEntries<TutorialType> getEntries() {
        return $ENTRIES;
    }

    TutorialType(int i, PagingTutorialContentView.MediaContentsResourceType mediaContentsResourceType, int[] iArr, boolean[] zArr, int[] iArr2, int[] iArr3, SettingInfoActivity.LayoutType layoutType) {
        this.pageNum = i;
        this.mediaContentsResourceType = mediaContentsResourceType;
        this.contentsImageIdList = iArr;
        this.contentsCheckLoopingList = zArr;
        this.contentsTitleIdList = iArr2;
        this.contentsDescriptionIdList = iArr3;
        this.layoutType = layoutType;
    }

    public final int getPageNum() {
        return this.pageNum;
    }

    public final PagingTutorialContentView.MediaContentsResourceType getMediaContentsResourceType() {
        return this.mediaContentsResourceType;
    }

    public final int[] getContentsImageIdList() {
        return this.contentsImageIdList;
    }

    public final boolean[] getContentsCheckLoopingList() {
        return this.contentsCheckLoopingList;
    }

    public final int[] getContentsTitleIdList() {
        return this.contentsTitleIdList;
    }

    public final int[] getContentsDescriptionIdList() {
        return this.contentsDescriptionIdList;
    }

    public final SettingInfoActivity.LayoutType getLayoutType() {
        return this.layoutType;
    }
}
