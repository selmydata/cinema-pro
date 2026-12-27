package com.sonymobile.cinemapro.view.tutorial;

import java.util.List;

/* JADX INFO: loaded from: classes.dex */
class TutorialFactory {

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.view.tutorial.TutorialFactory$1 */
    static /* synthetic */ class C13551 {
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$view$tutorial$TutorialType = new int[TutorialType.values().length];
    }

    public TutorialContentView.TutorialContent create(List<TutorialType> list, List<TutorialContentView.TutorialContent> list2) {
        return new PagingTutorialContentView.CustomTutorialContent(list, list2);
    }

    public TutorialContentView.TutorialContent create(TutorialType tutorialType) {
        int i = C13551.$SwitchMap$com$sonymobile$cinemapro$view$tutorial$TutorialType[tutorialType.ordinal()];
        return new PagingTutorialContentView.CommonTutorialContent(tutorialType);
    }
}
