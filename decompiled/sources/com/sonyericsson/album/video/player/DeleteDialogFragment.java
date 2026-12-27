package com.sonyericsson.album.video.player;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.app.DialogFragment;
import android.content.DialogInterface;
import android.net.Uri;
import android.os.Bundle;
import android.widget.Toast;
import com.sonyericsson.album.video.C0686R;
import com.sonyericsson.album.video.common.DeleteUtils;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes.dex */
public class DeleteDialogFragment extends DialogFragment {
    public static final String FRAGMENT_TAG = "DeleteDialogFragment";
    private static final String KEY_CONTENT_URI = "args_content_uri";
    private static final String KEY_URI = "args_uri";
    private Listener mListener;

    public interface Listener {
        void onFinish();
    }

    @Override // android.app.DialogFragment, android.content.DialogInterface.OnCancelListener
    public void onCancel(DialogInterface dialogInterface) {
    }

    public static DialogFragment newInstance(Uri uri, Listener listener) {
        DeleteDialogFragment deleteDialogFragment = new DeleteDialogFragment();
        deleteDialogFragment.setListener(listener);
        Bundle bundle = new Bundle();
        bundle.putParcelable(KEY_CONTENT_URI, uri);
        deleteDialogFragment.setArguments(bundle);
        return deleteDialogFragment;
    }

    @Override // android.app.DialogFragment
    public Dialog onCreateDialog(Bundle bundle) {
        Activity activity = getActivity();
        AlertDialog.Builder builder = new AlertDialog.Builder(getActivity());
        builder.setCancelable(false).setMessage(activity.getString(C0686R.string.mv_dialog_body_delete_video_txt)).setPositiveButton(C0686R.string.delete, new DialogInterfaceOnClickListenerC07072(activity)).setNegativeButton(C0686R.string.option_cancel, new DialogInterface.OnClickListener() { // from class: com.sonyericsson.album.video.player.DeleteDialogFragment.1
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                dialogInterface.cancel();
            }
        });
        return builder.create();
    }

    /* JADX INFO: renamed from: com.sonyericsson.album.video.player.DeleteDialogFragment$2 */
    class DialogInterfaceOnClickListenerC07072 implements DialogInterface.OnClickListener {
        final /* synthetic */ Activity val$activity;

        DialogInterfaceOnClickListenerC07072(Activity activity) {
            this.val$activity = activity;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            ExecutorService executorServiceNewSingleThreadExecutor = Executors.newSingleThreadExecutor();
            executorServiceNewSingleThreadExecutor.execute(new Runnable() { // from class: com.sonyericsson.album.video.player.DeleteDialogFragment.2.1
                @Override // java.lang.Runnable
                public void run() {
                    Uri uri = (Uri) DeleteDialogFragment.this.getArguments().getParcelable(DeleteDialogFragment.KEY_CONTENT_URI);
                    if (uri == null) {
                        return;
                    }
                    final boolean zDeleteItem = DeleteUtils.deleteItem(DialogInterfaceOnClickListenerC07072.this.val$activity, null, uri);
                    DialogInterfaceOnClickListenerC07072.this.val$activity.runOnUiThread(new Runnable() { // from class: com.sonyericsson.album.video.player.DeleteDialogFragment.2.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if (!zDeleteItem) {
                                Toast.makeText(DialogInterfaceOnClickListenerC07072.this.val$activity, C0686R.string.delete_failed_one, 0).show();
                            }
                            if (DeleteDialogFragment.this.mListener != null) {
                                DeleteDialogFragment.this.mListener.onFinish();
                            }
                        }
                    });
                }
            });
            executorServiceNewSingleThreadExecutor.shutdown();
        }
    }

    void setListener(Listener listener) {
        this.mListener = listener;
    }
}
