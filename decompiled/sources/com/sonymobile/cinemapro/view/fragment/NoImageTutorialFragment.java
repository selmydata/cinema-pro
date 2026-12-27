package com.sonymobile.cinemapro.view.fragment;

import android.os.Bundle;
import android.text.method.ScrollingMovementMethod;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import com.sonyericsson.album.video.common.Constants;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.view.LayoutDependencyResolver;
import com.sonymobile.cinemapro.view.tutorial.TutorialType;
import java.io.Serializable;
import kotlin.Metadata;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: NoImageTutorialFragment.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\u0018\u0000 \u001b2\u00020\u0001:\u0002\u001b\u001cB\u0005¢\u0006\u0002\u0010\u0002J\u0010\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\fH\u0002J\b\u0010\r\u001a\u00020\u000eH\u0002J\u0012\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0004H\u0002J&\u0010\u0012\u001a\u0004\u0018\u00010\f2\u0006\u0010\u0013\u001a\u00020\u00142\b\u0010\u0015\u001a\u0004\u0018\u00010\u00162\b\u0010\u0017\u001a\u0004\u0018\u00010\u0018H\u0016J\u0010\u0010\u0019\u001a\u00020\n2\u0006\u0010\u001a\u001a\u00020\u0018H\u0016R\u001c\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\b¨\u0006\u001d"}, m89d2 = {"Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;", "Landroidx/fragment/app/Fragment;", "()V", "tutorialType", "Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;", "getTutorialType", "()Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;", "setTutorialType", "(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;)V", "adjustLayout", "", "view", "Landroid/view/View;", "getHdrTutorialDescription", "", "getInfoItem", "Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$InfoItem;", "type", "onCreateView", "inflater", "Landroid/view/LayoutInflater;", "container", "Landroid/view/ViewGroup;", "savedInstanceState", "Landroid/os/Bundle;", "onSaveInstanceState", "outState", "Companion", "InfoItem", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class NoImageTutorialFragment extends Fragment {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static final String STATE_KEY_TUTORIAL_TYPE = "state_key_tutorial_type";
    private TutorialType tutorialType;

    /* JADX INFO: compiled from: NoImageTutorialFragment.kt */
    @Metadata(m90k = 3, m91mv = {1, 9, 0}, m93xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[TutorialType.values().length];
            try {
                iArr[TutorialType.MFHDR_SETTING_WIZARD.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    @JvmStatic
    public static final Fragment newInstance(TutorialType tutorialType) {
        return INSTANCE.newInstance(tutorialType);
    }

    public final TutorialType getTutorialType() {
        return this.tutorialType;
    }

    public final void setTutorialType(TutorialType tutorialType) {
        this.tutorialType = tutorialType;
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        final View viewInflate = inflater.inflate(C1007R.layout.tutorial_no_image_layout, container, false);
        ViewGroup viewGroup = (ViewGroup) viewInflate.findViewById(C1007R.id.tutorial_no_image_root_view);
        ViewGroup.LayoutParams layoutParams = viewGroup.getLayoutParams();
        Intrinsics.checkNotNullExpressionValue(layoutParams, "getLayoutParams(...)");
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
        marginLayoutParams.setMargins(marginLayoutParams.leftMargin, marginLayoutParams.topMargin, LayoutDependencyResolver.getNavigationBarMargin(getContext()), marginLayoutParams.bottomMargin);
        viewGroup.setLayoutParams(marginLayoutParams);
        Bundle arguments = getArguments();
        if (arguments != null) {
            savedInstanceState = arguments;
        }
        if (savedInstanceState != null) {
            this.tutorialType = (TutorialType) savedInstanceState.getSerializable(STATE_KEY_TUTORIAL_TYPE, TutorialType.class);
        }
        InfoItem infoItem = getInfoItem(this.tutorialType);
        ((TextView) viewInflate.findViewById(C1007R.id.title)).setText(infoItem.getTitle());
        TextView textView = (TextView) viewInflate.findViewById(C1007R.id.description);
        textView.setText(infoItem.getDescription());
        textView.setMovementMethod(new ScrollingMovementMethod());
        ((TextView) viewInflate.findViewById(C1007R.id.gotit_button)).setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.fragment.NoImageTutorialFragment$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                NoImageTutorialFragment.onCreateView$lambda$2(this.f$0, view);
            }
        });
        viewInflate.post(new Runnable() { // from class: com.sonymobile.cinemapro.view.fragment.NoImageTutorialFragment$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                NoImageTutorialFragment.onCreateView$lambda$3(this.f$0, viewInflate);
            }
        });
        return viewInflate;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreateView$lambda$2(NoImageTutorialFragment this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        FragmentActivity activity = this$0.getActivity();
        if (activity != null) {
            activity.onBackPressed();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreateView$lambda$3(NoImageTutorialFragment this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNull(view);
        this$0.adjustLayout(view);
    }

    private final InfoItem getInfoItem(TutorialType type) {
        if (type != null && WhenMappings.$EnumSwitchMapping$0[type.ordinal()] == 1) {
            String string = getString(C1007R.string.cinema_rec_2nd_menu_hdr_quality_txt);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            return new InfoItem(string, getHdrTutorialDescription());
        }
        return new InfoItem("", "");
    }

    private final String getHdrTutorialDescription() {
        return getString(C1007R.string.cinema_rec_description_hdr_quality_txt) + "\n" + getString(C1007R.string.cinema_rec_dialog_detail_hdr_quality_txt) + "\n" + getString(C1007R.string.cinema_rec_description_hdr_caution_txt);
    }

    private final void adjustLayout(View view) {
        TextView textView = (TextView) view.findViewById(C1007R.id.description);
        textView.setPaddingRelative(textView.getPaddingStart(), textView.getPaddingTop(), (int) (((double) (textView.getWidth() - textView.getPaddingStart())) - (((double) LayoutDependencyResolver.getViewFinderSize(textView.getContext()).width()) * 0.65d)), textView.getPaddingBottom());
    }

    @Override // androidx.fragment.app.Fragment
    public void onSaveInstanceState(Bundle outState) {
        Intrinsics.checkNotNullParameter(outState, "outState");
        super.onSaveInstanceState(outState);
        outState.putSerializable(STATE_KEY_TUTORIAL_TYPE, this.tutorialType);
    }

    /* JADX INFO: compiled from: NoImageTutorialFragment.kt */
    @Metadata(m88d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003¢\u0006\u0002\u0010\u0005J\t\u0010\t\u001a\u00020\u0003HÆ\u0003J\t\u0010\n\u001a\u00020\u0003HÆ\u0003J\u001d\u0010\u000b\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\f\u001a\u00020\r2\b\u0010\u000e\u001a\u0004\u0018\u00010\u000fHÖ\u0003J\t\u0010\u0010\u001a\u00020\u0011HÖ\u0001J\t\u0010\u0012\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0007¨\u0006\u0013"}, m89d2 = {"Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$InfoItem;", "Ljava/io/Serializable;", Constants.Intent.KEY_TITLE_OLD, "", "description", "(Ljava/lang/String;Ljava/lang/String;)V", "getDescription", "()Ljava/lang/String;", "getTitle", "component1", "component2", "copy", "equals", "", "other", "", "hashCode", "", "toString", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final /* data */ class InfoItem implements Serializable {
        private final String description;
        private final String title;

        public static /* synthetic */ InfoItem copy$default(InfoItem infoItem, String str, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = infoItem.title;
            }
            if ((i & 2) != 0) {
                str2 = infoItem.description;
            }
            return infoItem.copy(str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getDescription() {
            return this.description;
        }

        public final InfoItem copy(String title, String description) {
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(description, "description");
            return new InfoItem(title, description);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof InfoItem)) {
                return false;
            }
            InfoItem infoItem = (InfoItem) other;
            return Intrinsics.areEqual(this.title, infoItem.title) && Intrinsics.areEqual(this.description, infoItem.description);
        }

        public int hashCode() {
            return (this.title.hashCode() * 31) + this.description.hashCode();
        }

        public String toString() {
            return "InfoItem(title=" + this.title + ", description=" + this.description + ")";
        }

        public InfoItem(String title, String description) {
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(description, "description");
            this.title = title;
            this.description = description;
        }

        public final String getDescription() {
            return this.description;
        }

        public final String getTitle() {
            return this.title;
        }
    }

    /* JADX INFO: compiled from: NoImageTutorialFragment.kt */
    @Metadata(m88d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0010\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\bH\u0007R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000¨\u0006\t"}, m89d2 = {"Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment$Companion;", "", "()V", "STATE_KEY_TUTORIAL_TYPE", "", "newInstance", "Landroidx/fragment/app/Fragment;", "tutorialType", "Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        @JvmStatic
        public final Fragment newInstance(TutorialType tutorialType) {
            Intrinsics.checkNotNullParameter(tutorialType, "tutorialType");
            NoImageTutorialFragment noImageTutorialFragment = new NoImageTutorialFragment();
            Bundle bundle = new Bundle();
            bundle.putSerializable(NoImageTutorialFragment.STATE_KEY_TUTORIAL_TYPE, tutorialType);
            noImageTutorialFragment.setArguments(bundle);
            return noImageTutorialFragment;
        }
    }
}
