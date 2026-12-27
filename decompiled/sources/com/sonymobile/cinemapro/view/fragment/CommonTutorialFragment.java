package com.sonymobile.cinemapro.view.fragment;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.SettingInfoActivity;
import com.sonymobile.cinemapro.view.LayoutDependencyResolver;
import com.sonymobile.cinemapro.view.tutorial.TutorialController;
import com.sonymobile.cinemapro.view.tutorial.TutorialType;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class CommonTutorialFragment extends Fragment {
    private ViewGroup mRootView = null;
    private TutorialController mTutorial = null;
    private TutorialType mTutorialType = null;
    private final TutorialController.OnClickButtonListener mOnClickTutorialButtonListener = new TutorialController.OnClickButtonListener() { // from class: com.sonymobile.cinemapro.view.fragment.CommonTutorialFragment.1
        @Override // com.sonymobile.cinemapro.view.tutorial.TutorialController.OnClickButtonListener
        public void onClose(List<TutorialType> list) {
            CommonTutorialFragment.this.mTutorial.close();
            CommonTutorialFragment.this.getActivity().onBackPressed();
        }
    };

    public static CommonTutorialFragment newInstance(TutorialType tutorialType) {
        Bundle bundle = new Bundle();
        CommonTutorialFragment commonTutorialFragment = new CommonTutorialFragment();
        bundle.putSerializable(SettingInfoActivity.KEY_TUTORIAL_TYPE, tutorialType);
        commonTutorialFragment.setArguments(bundle);
        return commonTutorialFragment;
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(C1007R.layout.tutorial_common_layout, viewGroup, false);
        ViewGroup viewGroup2 = (ViewGroup) viewInflate.findViewById(C1007R.id.tutorial_root_view);
        this.mRootView = viewGroup2;
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) viewGroup2.getLayoutParams();
        marginLayoutParams.setMargins(marginLayoutParams.leftMargin, marginLayoutParams.topMargin, LayoutDependencyResolver.getNavigationBarMargin(getContext()), marginLayoutParams.bottomMargin);
        this.mRootView.setLayoutParams(marginLayoutParams);
        this.mTutorialType = (TutorialType) getArguments().getSerializable(SettingInfoActivity.KEY_TUTORIAL_TYPE, TutorialType.class);
        return viewInflate;
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        TutorialController tutorialController = new TutorialController(this.mRootView);
        this.mTutorial = tutorialController;
        tutorialController.setOnClickTutorialButtonListener(this.mOnClickTutorialButtonListener);
        ArrayList arrayList = new ArrayList();
        arrayList.add(this.mTutorialType);
        this.mTutorial.open(new TutorialController.OpenType(arrayList, true), null);
    }
}
