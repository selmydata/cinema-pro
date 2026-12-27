package com.sonymobile.cinemapro.view.tutorial;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStub;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.ViewFlipper;
import androidx.core.view.GravityCompat;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.common.util.CamLog;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class TutorialController {
    private static final boolean TRACE = true;
    private OnClickButtonListener mButtonListener;
    private TutorialContainerView mContainer;
    private final Context mContext;
    private final ViewGroup mRootView;
    private ViewFlipper mViewFlipper;
    private boolean mIsOpened = false;
    private final TutorialFactory mTutorialFactory = new TutorialFactory();

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.view.tutorial.TutorialController$1 */
    static /* synthetic */ class C13541 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$view$tutorial$TutorialController$DisplayTrigger */
        static final /* synthetic */ int[] f312x8bc6e7b9 = new int[DisplayTrigger.values().length];
    }

    public enum DisplayTrigger {
        SETUP_WIZARD
    }

    public interface OnClickButtonListener {
        void onClose(List<TutorialType> list);
    }

    public static class OpenType {
        public final boolean isReadMore;
        public final List<TutorialType> tutorialTypes;

        public OpenType(List<TutorialType> list, boolean z) {
            this.tutorialTypes = list;
            this.isReadMore = z;
        }

        public static OpenType create(DisplayTrigger displayTrigger) {
            ArrayList arrayList = new ArrayList();
            int i = C13541.f312x8bc6e7b9[displayTrigger.ordinal()];
            return new OpenType(arrayList, true);
        }
    }

    public TutorialController(ViewGroup viewGroup) {
        this.mRootView = viewGroup;
        this.mContext = viewGroup.getContext();
        prepareTutorial();
    }

    private void prepareTutorial() {
        TutorialContainerView tutorialContainerView = (TutorialContainerView) ((ViewStub) this.mRootView.findViewById(C1007R.id.tutorial_container_stub)).inflate().findViewById(C1007R.id.tutorial_container_view);
        this.mContainer = tutorialContainerView;
        ViewFlipper viewFlipper = tutorialContainerView.getViewFlipper();
        this.mViewFlipper = viewFlipper;
        if (viewFlipper == null) {
            this.mViewFlipper = (ViewFlipper) this.mContainer.findViewById(C1007R.id.flipper_view);
        }
    }

    public boolean open(OpenType openType, TutorialContentView.OnClickCloseButtonListener onClickCloseButtonListener) {
        if (isOpened()) {
            CamLog.m77d("open()  :  is already accepted.In the middle of starting to open tutorial...");
            return false;
        }
        if (!setContentToView(openType, onClickCloseButtonListener)) {
            return false;
        }
        if (getTutorialCount() != 0) {
            CamLog.m77d("open()  :  is requested.");
            this.mIsOpened = true;
            show();
        }
        return true;
    }

    private boolean setContentToView(OpenType openType, TutorialContentView.OnClickCloseButtonListener onClickCloseButtonListener) {
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (TutorialType tutorialType : openType.tutorialTypes) {
            TutorialContentView.TutorialContent tutorialContentCreate = this.mTutorialFactory.create(tutorialType);
            if (openType.isReadMore) {
                arrayList.add(tutorialType);
                arrayList2.add(tutorialContentCreate);
            }
        }
        if (arrayList.size() == 0) {
            return false;
        }
        if (arrayList.size() <= 0) {
            return true;
        }
        TutorialContentView.TutorialContent tutorialContentCreate2 = this.mTutorialFactory.create(arrayList, arrayList2);
        if (onClickCloseButtonListener == null) {
            onClickCloseButtonListener = new OnClickCloseButtonListenerImpl(tutorialContentCreate2);
        }
        addContent(tutorialContentCreate2, onClickCloseButtonListener);
        return true;
    }

    private void addContent(TutorialContentView.TutorialContent tutorialContent, TutorialContentView.OnClickCloseButtonListener onClickCloseButtonListener) {
        TutorialContainerView.TutorialView tutorialView = new TutorialContainerView.TutorialView(this.mContext);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        layoutParams.gravity = GravityCompat.START;
        tutorialView.setLayoutParams(layoutParams);
        this.mViewFlipper.addView(tutorialView);
        tutorialView.setContent(tutorialContent);
        tutorialView.setOnClickCloseButtonListener(onClickCloseButtonListener);
    }

    public void close() {
        CamLog.m77d("close()");
        this.mContainer.setVisibility(8);
        this.mIsOpened = false;
    }

    private void show() {
        CamLog.m77d("show()");
        this.mContainer.setVisibility(0);
    }

    public boolean isOpened() {
        return this.mIsOpened;
    }

    private int getTutorialCount() {
        ViewFlipper viewFlipper = this.mViewFlipper;
        if (viewFlipper == null) {
            return 0;
        }
        return viewFlipper.getChildCount();
    }

    public void doNextAction(TutorialType tutorialType) {
        CamLog.m77d("doNextAction()");
        if (hasNext(tutorialType)) {
            this.mViewFlipper.showNext();
        } else {
            close();
        }
    }

    public boolean hasNext(TutorialType tutorialType) {
        if (this.mViewFlipper != null && getTutorialCount() > 0) {
            List<TutorialType> tutorialTypes = ((TutorialContainerView.TutorialView) this.mViewFlipper.getChildAt(getTutorialCount() - 1)).getContent().getTutorialTypes();
            if (tutorialTypes.get(tutorialTypes.size() - 1) == tutorialType) {
                return false;
            }
        }
        return true;
    }

    private class OnClickCloseButtonListenerImpl implements TutorialContentView.OnClickCloseButtonListener {
        private final TutorialContentView.TutorialContent mTutorialContent;

        public OnClickCloseButtonListenerImpl(TutorialContentView.TutorialContent tutorialContent) {
            this.mTutorialContent = tutorialContent;
        }

        @Override // com.sonymobile.cinemapro.view.tutorial.TutorialContentView.OnClickCloseButtonListener
        public void onClickCloseButton(View view) {
            if (TutorialController.this.isOpened()) {
                TutorialType tutorialType = this.mTutorialContent.getCurrentTutorialPageInfo().type;
                if (view.getId() != C1007R.id.page_tutorial_gotit_button) {
                    return;
                }
                TutorialController.this.doNextAction(tutorialType);
                if (TutorialController.this.mButtonListener != null) {
                    TutorialController.this.mButtonListener.onClose(this.mTutorialContent.getTutorialTypes());
                }
            }
        }
    }

    public void setOnClickTutorialButtonListener(OnClickButtonListener onClickButtonListener) {
        this.mButtonListener = onClickButtonListener;
    }

    public boolean backToPreviousPage() {
        ImageView imageView;
        ViewFlipper viewFlipper = this.mViewFlipper;
        if (viewFlipper == null || (imageView = (ImageView) viewFlipper.findViewById(C1007R.id.page_tutorial_prev_icon_button)) == null || !imageView.isShown()) {
            return false;
        }
        imageView.callOnClick();
        return true;
    }
}
