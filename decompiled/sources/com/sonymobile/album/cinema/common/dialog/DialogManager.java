package com.sonymobile.album.cinema.common.dialog;

import androidx.fragment.app.DialogFragment;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import com.sonymobile.album.cinema.common.util.TaskHolder;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class DialogManager {
    private final DialogManagerFragment mManager;

    private DialogManager(DialogManagerFragment dialogManagerFragment) {
        this.mManager = dialogManagerFragment;
    }

    public static DialogManager from(FragmentManager fragmentManager) {
        DialogManagerFragment dialogManagerFragment = (DialogManagerFragment) fragmentManager.findFragmentByTag(DialogManagerFragment.class.getName());
        if (dialogManagerFragment == null) {
            dialogManagerFragment = new DialogManagerFragment();
            fragmentManager.beginTransaction().add(dialogManagerFragment, DialogManagerFragment.class.getName()).commit();
            fragmentManager.executePendingTransactions();
        }
        return new DialogManager(dialogManagerFragment);
    }

    public void dismissDialog(String str) {
        this.mManager.dismissDialog(str);
    }

    public void dismissAllDialogs() {
        this.mManager.dismissAllDialogs();
    }

    public void dismissTransientDialog() {
        this.mManager.dismissTransientDialog();
    }

    public void showDialogForResult(DialogFragment dialogFragment, String str) {
        this.mManager.showDialog(dialogFragment, str, false, true);
    }

    public void showDialog(DialogFragment dialogFragment, String str) {
        this.mManager.showDialog(dialogFragment, str, false, false);
    }

    public void showTransientDialogForResult(DialogFragment dialogFragment, String str) {
        this.mManager.showDialog(dialogFragment, str, true, true);
    }

    public void showTransientDialog(DialogFragment dialogFragment, String str) {
        this.mManager.showDialog(dialogFragment, str, true, false);
    }

    public <T extends DialogFragment> T findDialog(String str) {
        return (T) this.mManager.findDialog(str);
    }

    public void setOnDialogResultListener(OnDialogResultListener onDialogResultListener) {
        this.mManager.setListener(onDialogResultListener);
    }

    public boolean isShowing(String str) {
        return this.mManager.isShowing(str);
    }

    public static final class DialogManagerFragment extends Fragment {
        private OnDialogResultListener mListener;
        private final TaskHolder mTaskHolder = new TaskHolder();

        @Override // androidx.fragment.app.Fragment
        public void onResume() {
            super.onResume();
            this.mTaskHolder.executeAll();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void dismissDialog(final String str) {
            runOnTime(new Runnable() { // from class: com.sonymobile.album.cinema.common.dialog.DialogManager.DialogManagerFragment.1
                @Override // java.lang.Runnable
                public void run() {
                    DialogManagerFragment.this.dismissDialogImpl(str);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void dismissDialogImpl(String str) {
            try {
                DialogFragment dialogFragmentFindDialog = findDialog(str);
                if (dialogFragmentFindDialog != null) {
                    dialogFragmentFindDialog.dismiss();
                }
            } catch (IllegalStateException unused) {
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void showDialog(final DialogFragment dialogFragment, final String str, final boolean z, final boolean z2) {
            runOnTime(new Runnable() { // from class: com.sonymobile.album.cinema.common.dialog.DialogManager.DialogManagerFragment.2
                @Override // java.lang.Runnable
                public void run() {
                    DialogManagerFragment.this.showDialogImpl(dialogFragment, str, z, z2);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void showDialogImpl(DialogFragment dialogFragment, String str, boolean z, boolean z2) {
            if (z) {
                dismissTransientDialog();
            } else {
                dismissDialogImpl(str);
            }
            try {
                getChildFragmentManager().executePendingTransactions();
                FragmentTransaction fragmentTransactionBeginTransaction = getChildFragmentManager().beginTransaction();
                for (DialogFragment dialogFragment2 : getDialogFragments()) {
                    if (!isTransient(dialogFragment2)) {
                        fragmentTransactionBeginTransaction.remove(dialogFragment2);
                    }
                }
                fragmentTransactionBeginTransaction.addToBackStack(null);
                if (z && (dialogFragment instanceof BaseDialogFragment)) {
                    ((BaseDialogFragment) dialogFragment).markTransient();
                }
                if (z2 && (dialogFragment instanceof BaseDialogFragment)) {
                    ((BaseDialogFragment) dialogFragment).markForResult();
                    ((BaseDialogFragment) dialogFragment).setListener(this.mListener);
                }
                dialogFragment.show(fragmentTransactionBeginTransaction, str);
            } catch (IllegalStateException unused) {
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void dismissAllDialogs() {
            runOnTime(new Runnable() { // from class: com.sonymobile.album.cinema.common.dialog.DialogManager.DialogManagerFragment.3
                @Override // java.lang.Runnable
                public void run() {
                    DialogManagerFragment.this.dismissAllDialogsImpl(false);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void dismissTransientDialog() {
            runOnTime(new Runnable() { // from class: com.sonymobile.album.cinema.common.dialog.DialogManager.DialogManagerFragment.4
                @Override // java.lang.Runnable
                public void run() {
                    DialogManagerFragment.this.dismissAllDialogsImpl(true);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void dismissAllDialogsImpl(boolean z) {
            try {
                for (DialogFragment dialogFragment : getDialogFragments()) {
                    if (isTransient(dialogFragment) == z) {
                        dialogFragment.dismiss();
                    }
                }
            } catch (IllegalStateException unused) {
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public <T extends DialogFragment> T findDialog(String str) {
            Fragment fragmentFindFragmentByTag = getChildFragmentManager().findFragmentByTag(str);
            if (!(fragmentFindFragmentByTag instanceof DialogFragment)) {
                return null;
            }
            T t = (T) fragmentFindFragmentByTag;
            if (t.getShowsDialog()) {
                return t;
            }
            return null;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public boolean isShowing(String str) {
            DialogFragment dialogFragmentFindDialog = findDialog(str);
            return (dialogFragmentFindDialog == null || dialogFragmentFindDialog.getDialog() == null || !dialogFragmentFindDialog.getDialog().isShowing()) ? false : true;
        }

        private boolean isTransient(DialogFragment dialogFragment) {
            return (dialogFragment instanceof BaseDialogFragment) && ((BaseDialogFragment) dialogFragment).isTransient();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setListener(OnDialogResultListener onDialogResultListener) {
            this.mListener = onDialogResultListener;
            for (DialogFragment dialogFragment : getDialogFragments()) {
                if (dialogFragment instanceof BaseDialogFragment) {
                    BaseDialogFragment baseDialogFragment = (BaseDialogFragment) dialogFragment;
                    if (baseDialogFragment.isForResult()) {
                        baseDialogFragment.setListener(onDialogResultListener);
                    }
                }
            }
        }

        private List<DialogFragment> getDialogFragments() {
            ArrayList arrayList = new ArrayList();
            List<Fragment> fragments = getChildFragmentManager().getFragments();
            if (fragments == null) {
                return arrayList;
            }
            for (Fragment fragment : fragments) {
                if (fragment instanceof DialogFragment) {
                    DialogFragment dialogFragment = (DialogFragment) fragment;
                    if (dialogFragment.getShowsDialog()) {
                        arrayList.add(dialogFragment);
                    }
                }
            }
            return arrayList;
        }

        private void runOnTime(Runnable runnable) {
            if (isResumed()) {
                runnable.run();
            } else {
                this.mTaskHolder.add(runnable);
            }
        }
    }
}
