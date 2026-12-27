package com.sonyericsson.album.video.player;

import android.app.AlertDialog;
import android.app.Dialog;
import android.app.DialogFragment;
import android.content.Context;
import android.content.DialogInterface;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.sonyericsson.album.video.C0686R;
import com.sonyericsson.album.video.metadata.common.VideoMetadata;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class PlayerDetailsFragment extends DialogFragment {
    private static final String BUNDLE_VIDEO_METADATA = "video_metadata";
    public static final String FRAGMENT_ID = "details_fragment";
    private static final int LISTVIEW_ID = 1;
    private PlayerDetailsManager mItemDetails;
    private DetailsAdapter mListAdapter;
    private ListView mListView;
    private VideoMetadata mVideoMetadata;

    public static PlayerDetailsFragment newInstance(VideoMetadata videoMetadata) {
        PlayerDetailsFragment playerDetailsFragment = new PlayerDetailsFragment();
        playerDetailsFragment.mVideoMetadata = videoMetadata;
        return playerDetailsFragment;
    }

    @Override // android.app.DialogFragment, android.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (bundle != null) {
            this.mVideoMetadata = (VideoMetadata) bundle.getParcelable(BUNDLE_VIDEO_METADATA, VideoMetadata.class);
        }
        PlayerDetailsManager playerDetailsManager = new PlayerDetailsManager(getActivity());
        this.mItemDetails = playerDetailsManager;
        VideoMetadata videoMetadata = this.mVideoMetadata;
        if (videoMetadata != null) {
            playerDetailsManager.setMetadata(videoMetadata);
        }
        ListView listView = new ListView(getActivity());
        this.mListView = listView;
        listView.setId(1);
        this.mListView.setCacheColorHint(0);
    }

    @Override // android.app.DialogFragment
    public Dialog onCreateDialog(Bundle bundle) {
        AlertDialog.Builder builder = new AlertDialog.Builder(getActivity());
        builder.setCancelable(false).setTitle(C0686R.string.mv_msg_details_title_txt).setPositiveButton(C0686R.string.mv_gui_close_txt, new DialogInterface.OnClickListener() { // from class: com.sonyericsson.album.video.player.PlayerDetailsFragment.1
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                dialogInterface.cancel();
            }
        });
        AlertDialog alertDialogCreate = builder.create();
        alertDialogCreate.setView(this.mListView);
        DetailsAdapter detailsAdapter = new DetailsAdapter(getActivity());
        this.mListAdapter = detailsAdapter;
        detailsAdapter.setDetails(this.mItemDetails.getDetails());
        this.mListView.setAdapter((ListAdapter) this.mListAdapter);
        this.mListView.setItemsCanFocus(true);
        this.mListView.setDividerHeight(0);
        return alertDialogCreate;
    }

    @Override // android.app.DialogFragment, android.app.Fragment
    public void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        VideoMetadata videoMetadata = this.mVideoMetadata;
        if (videoMetadata != null) {
            bundle.putParcelable(BUNDLE_VIDEO_METADATA, videoMetadata);
        }
    }

    @Override // android.app.Fragment
    public void onDestroy() {
        super.onDestroy();
        this.mItemDetails.destroy();
    }

    private static class DetailsAdapter extends BaseAdapter {
        private final Context mContext;
        private List<PlayerDetailsItem> mDetails;
        private final LayoutInflater mLayoutInflater;

        @Override // android.widget.Adapter
        public long getItemId(int i) {
            return i;
        }

        @Override // android.widget.BaseAdapter, android.widget.ListAdapter
        public boolean isEnabled(int i) {
            return false;
        }

        public DetailsAdapter(Context context) {
            this.mContext = context;
            this.mLayoutInflater = LayoutInflater.from(context);
        }

        public void setDetails(List<PlayerDetailsItem> list) {
            this.mDetails = list;
        }

        @Override // android.widget.Adapter
        public int getCount() {
            return this.mDetails.size();
        }

        @Override // android.widget.Adapter
        public Object getItem(int i) {
            return this.mDetails.get(i);
        }

        @Override // android.widget.Adapter
        public View getView(int i, View view, ViewGroup viewGroup) {
            if (view == null) {
                view = this.mLayoutInflater.inflate(C0686R.layout.player_detail_item, viewGroup, false);
            }
            TextView textView = (TextView) view.findViewById(C0686R.id.detail_text);
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) textView.getLayoutParams();
            marginLayoutParams.setMargins(0, 0, 0, 0);
            textView.setLayoutParams(marginLayoutParams);
            PlayerDetailsItem playerDetailsItem = this.mDetails.get(i);
            if (playerDetailsItem != null) {
                textView.setText(playerDetailsItem.getMessage());
                textView.setContentDescription(playerDetailsItem.getMessageDescription());
                setupDetailView(view, playerDetailsItem, textView);
            } else {
                textView.setText((CharSequence) null);
            }
            return view;
        }

        private void setupDetailView(View view, PlayerDetailsItem playerDetailsItem, TextView textView) {
            adjustTextViewPosition(textView);
        }

        private void adjustTextViewPosition(TextView textView) {
            float dimensionPixelSize = this.mContext.getResources().getDimensionPixelSize(C0686R.dimen.player_details_dialog_text_margin);
            int iAbs = (int) (dimensionPixelSize - ((Math.abs(this.mContext.getResources().getConfiguration().fontScale - 1.0f) * dimensionPixelSize) / 2.0f));
            ViewGroup.LayoutParams layoutParams = textView.getLayoutParams();
            ((RelativeLayout.LayoutParams) layoutParams).addRule(10, -1);
            ((ViewGroup.MarginLayoutParams) layoutParams).setMargins(0, 0, 0, iAbs);
            textView.setLayoutParams(layoutParams);
        }
    }
}
