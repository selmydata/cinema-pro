package com.sonyericsson.album.video.player;

import android.content.Context;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import com.sonyericsson.album.video.C0686R;
import com.sonyericsson.album.video.common.Constants;
import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.album.video.common.UserSetting;
import com.sonyericsson.album.video.common.Utils;
import com.sonyericsson.album.video.metadata.common.VideoMetadata;
import com.sonyericsson.album.video.player.service.VideoPlayerControllerListener;
import com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper;
import com.sonyericsson.album.video.widget.ExpandController;

/* JADX INFO: loaded from: classes.dex */
public class PlayerControllerView extends RelativeLayout {
    private Capability mCapability;
    private TextView mCinemaDateTaken;
    private VideoPlayerControllerWrapper mController;
    private ImageView mExpandButton;
    private View mExpandButtonSelector;
    private ExpandController mExpandController;
    private PlayerControllerExpandView mExpandViewContoller;
    private final PlayerControllerExpandView.IPlayerControllerExpandViewListener mExpandViewListener;
    private IntentExtraMetadata mExtraMetadata;
    private FeedbackController mFeedbackController;
    private final FeedbackController.IFeedbackControllerListener mFeedbackControllerListener;
    private int mInflatedViewId;
    private boolean mIsInitialized;
    private IPlayerControllerViewListener mListener;
    private final VideoPlayerControllerListener mMediaPlayerListener;
    private boolean mNeedRewindOnPlaybackEnd;
    private final PlayPauseButton.OnAnimationListener mOnAnimationListener;
    private View.OnClickListener mOnClickListenerPlayButton;
    private View mPlayButton;
    private PlayPauseButton mPlayPauseButton;
    private TextView mProgressText;
    private SeekBarController mSeekBarController;
    private final SeekBarController.SeekBarControllerListener mSeekBarControllerListener;
    private TextView mTimingInfoView;
    private View mTitleAreaView;
    private PlayerControllerTitleInfo mTitleInfo;
    private VideoMetadata mVideoMetadata;
    private View mVideoOverlayBackground;
    private TextView mVideoTitle;
    private boolean mWinding;

    /* JADX INFO: renamed from: com.sonyericsson.album.video.player.PlayerControllerView$11 */
    static /* synthetic */ class C073011 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonyericsson$album$video$player$SeekBarController$SeekBarControllerListener$Event */
        static final /* synthetic */ int[] f114x7f96ede3;

        static {
            int[] iArr = new int[SeekBarController.SeekBarControllerListener.Event.values().length];
            f114x7f96ede3 = iArr;
            try {
                iArr[SeekBarController.SeekBarControllerListener.Event.PROGRESS_CHANGE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f114x7f96ede3[SeekBarController.SeekBarControllerListener.Event.START_SEEK.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f114x7f96ede3[SeekBarController.SeekBarControllerListener.Event.STOP_SEEK.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    public PlayerControllerView(Context context) {
        super(context);
        this.mInflatedViewId = -1;
        this.mExpandViewListener = new PlayerControllerExpandView.IPlayerControllerExpandViewListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.1
            @Override // com.sonyericsson.album.video.player.PlayerControllerExpandView.IPlayerControllerExpandViewListener
            public void onClick(PlayerControllerExpandView.ButtonType buttonType) {
                if (PlayerControllerView.this.mListener == null) {
                    return;
                }
                if (PlayerControllerExpandView.ButtonType.PlayMode.equals(buttonType)) {
                    PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_SHOW_PLAY_MODE, -1, true);
                } else if (PlayerControllerExpandView.ButtonType.ManualRotate.equals(buttonType)) {
                    PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_MANUAL_ROTATE, -1, true);
                }
                PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_SHOW_CONTROLLER, -1, true);
            }

            @Override // com.sonyericsson.album.video.player.PlayerControllerExpandView.IPlayerControllerExpandViewListener
            public void onTouch(MotionEvent motionEvent) {
                PlayerControllerView.this.showController(motionEvent);
            }
        };
        this.mOnClickListenerPlayButton = new View.OnClickListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PlayerControllerView.this.mListener != null) {
                    PlayerControllerView.this.mListener.onTogglePlayPause(!PlayerControllerView.this.mController.isPlaying());
                }
                if (!PlayerControllerView.this.mController.isPlaying()) {
                    PlayerControllerView.this.mController.play();
                } else {
                    PlayerControllerView.this.mController.pause();
                }
                PlayerControllerView.this.setFlashButtonEnabled();
            }
        };
        this.mMediaPlayerListener = new VideoPlayerControllerListenerWrapper() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.3
            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackStarted() {
                if (!PlayerControllerView.this.mIsInitialized) {
                    Logger.m70w("already destroyed");
                } else {
                    PlayerControllerView.this.changePlayState(true, true);
                    PlayerControllerView.this.setFlashButtonEnabled();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackPaused() {
                if (!PlayerControllerView.this.mIsInitialized) {
                    Logger.m70w("already destroyed");
                    return;
                }
                if (PlayerControllerView.this.mWinding) {
                    PlayerControllerView.this.mController.stopWinding();
                }
                PlayerControllerView.this.changePlayState(false, true);
                PlayerControllerView.this.setFlashButtonEnabled();
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onProgressUpdated(int i) {
                if (!PlayerControllerView.this.mIsInitialized) {
                    Logger.m70w("already destroyed");
                } else if (PlayerControllerView.this.mSeekBarController != null) {
                    PlayerControllerView.this.mSeekBarController.onProgressUpdated(i);
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onBuffering() {
                if (PlayerControllerView.this.mIsInitialized) {
                    return;
                }
                Logger.m70w("already destroyed");
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onDurationChange(int i) {
                if (!PlayerControllerView.this.mIsInitialized) {
                    Logger.m70w("already destroyed");
                    return;
                }
                if (PlayerControllerView.this.mSeekBarController != null) {
                    PlayerControllerView.this.mSeekBarController.setDuration(i);
                }
                if (PlayerControllerView.this.mExpandViewContoller != null) {
                    PlayerControllerView.this.mExpandViewContoller.updateFlashButtonsVisibility();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlayableRangeUpdated(int i) {
                if (PlayerControllerView.this.mIsInitialized) {
                    return;
                }
                Logger.m70w("already destroyed");
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onRelease() {
                if (PlayerControllerView.this.mIsInitialized) {
                    return;
                }
                Logger.m66e("already destroyed");
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onStartWinding(float f, boolean z) {
                PlayerControllerView.this.mWinding = true;
                if (PlayerControllerView.this.mListener != null) {
                    PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_START_WIND, 0, false);
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onStopWinding() {
                PlayerControllerView.this.mWinding = false;
                if (PlayerControllerView.this.mListener != null) {
                    PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_STOP_WIND, 0, false);
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onWinding() {
                PlayerControllerView.this.changePlayState(true, true);
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onFlashCompleted(int i, boolean z) {
                if (i >= 0 && PlayerControllerView.this.mFeedbackController != null) {
                    PlayerControllerView.this.mFeedbackController.showFlashFeedback(i, z);
                    if (PlayerControllerView.this.mExpandViewContoller != null) {
                        if (z) {
                            PlayerControllerView.this.mExpandViewContoller.setFlashButtonEnabled(true, PlayerControllerView.this.mExpandViewContoller.isFlashForwardButtonEnabled());
                        } else {
                            PlayerControllerView.this.mExpandViewContoller.setFlashButtonEnabled(PlayerControllerView.this.mExpandViewContoller.isFlashBackwardButtonEnabled(), true);
                        }
                    }
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onMediaPlaybackControlAction(int i) {
                if ((i == 4 || i == 5 || i == 9 || i == 10) && PlayerControllerView.this.mListener != null) {
                    PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_SHOW_CONTROLLER, 0, false);
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onTrackChangeStarted() {
                if (!PlayerControllerView.this.mIsInitialized) {
                    Logger.m70w("already destroyed");
                } else {
                    PlayerControllerView.this.hideCenterButtons();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackFinished() {
                if (PlayerControllerView.this.mNeedRewindOnPlaybackEnd) {
                    onPlaybackPaused();
                    PlayerControllerView.this.mController.seekTo(0);
                }
            }
        };
        this.mFeedbackControllerListener = new FeedbackController.IFeedbackControllerListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.4
            @Override // com.sonyericsson.album.video.player.FeedbackController.IFeedbackControllerListener
            public void onHideFeedback() {
                if (PlayerControllerView.this.mSeekBarController != null && !PlayerControllerView.this.mSeekBarController.isSeeking()) {
                    PlayerControllerView.this.setPlayPauseButtonVisibility(true);
                }
                PlayerControllerView.this.setFlashButtonEnabled();
            }

            @Override // com.sonyericsson.album.video.player.FeedbackController.IFeedbackControllerListener
            public void onShowFeedback() {
                PlayerControllerView.this.setPlayPauseButtonVisibility(false);
            }

            @Override // com.sonyericsson.album.video.player.FeedbackController.IFeedbackControllerListener
            public void onChangeFeedbackType(FeedbackController.FeedbackType feedbackType) {
                if (FeedbackController.FeedbackType.FlashBackwardFeedback.equals(feedbackType) || FeedbackController.FeedbackType.FlashForwardFeedback.equals(feedbackType)) {
                    return;
                }
                PlayerControllerView.this.setFlashButtonEnabled();
            }
        };
        this.mOnAnimationListener = new PlayPauseButton.OnAnimationListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.5
            @Override // com.sonyericsson.album.video.player.PlayPauseButton.OnAnimationListener
            public void onAnimationEnd() {
                if (PlayerControllerView.this.mVideoTitle != null && PlayerControllerView.this.getVisibility() == 0) {
                    PlayerControllerView.this.mVideoTitle.setEllipsize(TextUtils.TruncateAt.MARQUEE);
                }
                if (PlayerControllerView.this.mCinemaDateTaken == null || PlayerControllerView.this.getVisibility() != 0) {
                    return;
                }
                PlayerControllerView.this.mCinemaDateTaken.setEllipsize(TextUtils.TruncateAt.MARQUEE);
            }
        };
        this.mSeekBarControllerListener = new SeekBarController.SeekBarControllerListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.6
            @Override // com.sonyericsson.album.video.player.SeekBarController.SeekBarControllerListener
            public void onEvent(SeekBarController.SeekBarControllerListener.Event event, int i, boolean z) {
                int i2 = C073011.f114x7f96ede3[event.ordinal()];
                if (i2 == 1) {
                    PlayerControllerView.this.updateProgress(i, z);
                    return;
                }
                if (i2 != 2) {
                    if (i2 != 3) {
                        return;
                    }
                    PlayerControllerView.this.mProgressText.setVisibility(4);
                    PlayerControllerView.this.setPlayPauseButtonVisibility(true);
                    PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_STOP_SEEK, i, z);
                    return;
                }
                PlayerControllerView.this.mProgressText.setVisibility(0);
                PlayerControllerView.this.setPlayPauseButtonVisibility(false);
                PlayerControllerView.this.hideFeedback();
                PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_START_SEEK, i, z);
                if (PlayerControllerView.this.mExpandViewContoller != null) {
                    PlayerControllerView.this.mExpandViewContoller.setFlashButtonEnabled(true, true);
                }
            }
        };
    }

    public PlayerControllerView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mInflatedViewId = -1;
        this.mExpandViewListener = new PlayerControllerExpandView.IPlayerControllerExpandViewListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.1
            @Override // com.sonyericsson.album.video.player.PlayerControllerExpandView.IPlayerControllerExpandViewListener
            public void onClick(PlayerControllerExpandView.ButtonType buttonType) {
                if (PlayerControllerView.this.mListener == null) {
                    return;
                }
                if (PlayerControllerExpandView.ButtonType.PlayMode.equals(buttonType)) {
                    PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_SHOW_PLAY_MODE, -1, true);
                } else if (PlayerControllerExpandView.ButtonType.ManualRotate.equals(buttonType)) {
                    PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_MANUAL_ROTATE, -1, true);
                }
                PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_SHOW_CONTROLLER, -1, true);
            }

            @Override // com.sonyericsson.album.video.player.PlayerControllerExpandView.IPlayerControllerExpandViewListener
            public void onTouch(MotionEvent motionEvent) {
                PlayerControllerView.this.showController(motionEvent);
            }
        };
        this.mOnClickListenerPlayButton = new View.OnClickListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PlayerControllerView.this.mListener != null) {
                    PlayerControllerView.this.mListener.onTogglePlayPause(!PlayerControllerView.this.mController.isPlaying());
                }
                if (!PlayerControllerView.this.mController.isPlaying()) {
                    PlayerControllerView.this.mController.play();
                } else {
                    PlayerControllerView.this.mController.pause();
                }
                PlayerControllerView.this.setFlashButtonEnabled();
            }
        };
        this.mMediaPlayerListener = new VideoPlayerControllerListenerWrapper() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.3
            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackStarted() {
                if (!PlayerControllerView.this.mIsInitialized) {
                    Logger.m70w("already destroyed");
                } else {
                    PlayerControllerView.this.changePlayState(true, true);
                    PlayerControllerView.this.setFlashButtonEnabled();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackPaused() {
                if (!PlayerControllerView.this.mIsInitialized) {
                    Logger.m70w("already destroyed");
                    return;
                }
                if (PlayerControllerView.this.mWinding) {
                    PlayerControllerView.this.mController.stopWinding();
                }
                PlayerControllerView.this.changePlayState(false, true);
                PlayerControllerView.this.setFlashButtonEnabled();
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onProgressUpdated(int i) {
                if (!PlayerControllerView.this.mIsInitialized) {
                    Logger.m70w("already destroyed");
                } else if (PlayerControllerView.this.mSeekBarController != null) {
                    PlayerControllerView.this.mSeekBarController.onProgressUpdated(i);
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onBuffering() {
                if (PlayerControllerView.this.mIsInitialized) {
                    return;
                }
                Logger.m70w("already destroyed");
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onDurationChange(int i) {
                if (!PlayerControllerView.this.mIsInitialized) {
                    Logger.m70w("already destroyed");
                    return;
                }
                if (PlayerControllerView.this.mSeekBarController != null) {
                    PlayerControllerView.this.mSeekBarController.setDuration(i);
                }
                if (PlayerControllerView.this.mExpandViewContoller != null) {
                    PlayerControllerView.this.mExpandViewContoller.updateFlashButtonsVisibility();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlayableRangeUpdated(int i) {
                if (PlayerControllerView.this.mIsInitialized) {
                    return;
                }
                Logger.m70w("already destroyed");
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onRelease() {
                if (PlayerControllerView.this.mIsInitialized) {
                    return;
                }
                Logger.m66e("already destroyed");
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onStartWinding(float f, boolean z) {
                PlayerControllerView.this.mWinding = true;
                if (PlayerControllerView.this.mListener != null) {
                    PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_START_WIND, 0, false);
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onStopWinding() {
                PlayerControllerView.this.mWinding = false;
                if (PlayerControllerView.this.mListener != null) {
                    PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_STOP_WIND, 0, false);
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onWinding() {
                PlayerControllerView.this.changePlayState(true, true);
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onFlashCompleted(int i, boolean z) {
                if (i >= 0 && PlayerControllerView.this.mFeedbackController != null) {
                    PlayerControllerView.this.mFeedbackController.showFlashFeedback(i, z);
                    if (PlayerControllerView.this.mExpandViewContoller != null) {
                        if (z) {
                            PlayerControllerView.this.mExpandViewContoller.setFlashButtonEnabled(true, PlayerControllerView.this.mExpandViewContoller.isFlashForwardButtonEnabled());
                        } else {
                            PlayerControllerView.this.mExpandViewContoller.setFlashButtonEnabled(PlayerControllerView.this.mExpandViewContoller.isFlashBackwardButtonEnabled(), true);
                        }
                    }
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onMediaPlaybackControlAction(int i) {
                if ((i == 4 || i == 5 || i == 9 || i == 10) && PlayerControllerView.this.mListener != null) {
                    PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_SHOW_CONTROLLER, 0, false);
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onTrackChangeStarted() {
                if (!PlayerControllerView.this.mIsInitialized) {
                    Logger.m70w("already destroyed");
                } else {
                    PlayerControllerView.this.hideCenterButtons();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackFinished() {
                if (PlayerControllerView.this.mNeedRewindOnPlaybackEnd) {
                    onPlaybackPaused();
                    PlayerControllerView.this.mController.seekTo(0);
                }
            }
        };
        this.mFeedbackControllerListener = new FeedbackController.IFeedbackControllerListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.4
            @Override // com.sonyericsson.album.video.player.FeedbackController.IFeedbackControllerListener
            public void onHideFeedback() {
                if (PlayerControllerView.this.mSeekBarController != null && !PlayerControllerView.this.mSeekBarController.isSeeking()) {
                    PlayerControllerView.this.setPlayPauseButtonVisibility(true);
                }
                PlayerControllerView.this.setFlashButtonEnabled();
            }

            @Override // com.sonyericsson.album.video.player.FeedbackController.IFeedbackControllerListener
            public void onShowFeedback() {
                PlayerControllerView.this.setPlayPauseButtonVisibility(false);
            }

            @Override // com.sonyericsson.album.video.player.FeedbackController.IFeedbackControllerListener
            public void onChangeFeedbackType(FeedbackController.FeedbackType feedbackType) {
                if (FeedbackController.FeedbackType.FlashBackwardFeedback.equals(feedbackType) || FeedbackController.FeedbackType.FlashForwardFeedback.equals(feedbackType)) {
                    return;
                }
                PlayerControllerView.this.setFlashButtonEnabled();
            }
        };
        this.mOnAnimationListener = new PlayPauseButton.OnAnimationListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.5
            @Override // com.sonyericsson.album.video.player.PlayPauseButton.OnAnimationListener
            public void onAnimationEnd() {
                if (PlayerControllerView.this.mVideoTitle != null && PlayerControllerView.this.getVisibility() == 0) {
                    PlayerControllerView.this.mVideoTitle.setEllipsize(TextUtils.TruncateAt.MARQUEE);
                }
                if (PlayerControllerView.this.mCinemaDateTaken == null || PlayerControllerView.this.getVisibility() != 0) {
                    return;
                }
                PlayerControllerView.this.mCinemaDateTaken.setEllipsize(TextUtils.TruncateAt.MARQUEE);
            }
        };
        this.mSeekBarControllerListener = new SeekBarController.SeekBarControllerListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.6
            @Override // com.sonyericsson.album.video.player.SeekBarController.SeekBarControllerListener
            public void onEvent(SeekBarController.SeekBarControllerListener.Event event, int i, boolean z) {
                int i2 = C073011.f114x7f96ede3[event.ordinal()];
                if (i2 == 1) {
                    PlayerControllerView.this.updateProgress(i, z);
                    return;
                }
                if (i2 != 2) {
                    if (i2 != 3) {
                        return;
                    }
                    PlayerControllerView.this.mProgressText.setVisibility(4);
                    PlayerControllerView.this.setPlayPauseButtonVisibility(true);
                    PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_STOP_SEEK, i, z);
                    return;
                }
                PlayerControllerView.this.mProgressText.setVisibility(0);
                PlayerControllerView.this.setPlayPauseButtonVisibility(false);
                PlayerControllerView.this.hideFeedback();
                PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_START_SEEK, i, z);
                if (PlayerControllerView.this.mExpandViewContoller != null) {
                    PlayerControllerView.this.mExpandViewContoller.setFlashButtonEnabled(true, true);
                }
            }
        };
    }

    public PlayerControllerView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mInflatedViewId = -1;
        this.mExpandViewListener = new PlayerControllerExpandView.IPlayerControllerExpandViewListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.1
            @Override // com.sonyericsson.album.video.player.PlayerControllerExpandView.IPlayerControllerExpandViewListener
            public void onClick(PlayerControllerExpandView.ButtonType buttonType) {
                if (PlayerControllerView.this.mListener == null) {
                    return;
                }
                if (PlayerControllerExpandView.ButtonType.PlayMode.equals(buttonType)) {
                    PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_SHOW_PLAY_MODE, -1, true);
                } else if (PlayerControllerExpandView.ButtonType.ManualRotate.equals(buttonType)) {
                    PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_MANUAL_ROTATE, -1, true);
                }
                PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_SHOW_CONTROLLER, -1, true);
            }

            @Override // com.sonyericsson.album.video.player.PlayerControllerExpandView.IPlayerControllerExpandViewListener
            public void onTouch(MotionEvent motionEvent) {
                PlayerControllerView.this.showController(motionEvent);
            }
        };
        this.mOnClickListenerPlayButton = new View.OnClickListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PlayerControllerView.this.mListener != null) {
                    PlayerControllerView.this.mListener.onTogglePlayPause(!PlayerControllerView.this.mController.isPlaying());
                }
                if (!PlayerControllerView.this.mController.isPlaying()) {
                    PlayerControllerView.this.mController.play();
                } else {
                    PlayerControllerView.this.mController.pause();
                }
                PlayerControllerView.this.setFlashButtonEnabled();
            }
        };
        this.mMediaPlayerListener = new VideoPlayerControllerListenerWrapper() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.3
            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackStarted() {
                if (!PlayerControllerView.this.mIsInitialized) {
                    Logger.m70w("already destroyed");
                } else {
                    PlayerControllerView.this.changePlayState(true, true);
                    PlayerControllerView.this.setFlashButtonEnabled();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackPaused() {
                if (!PlayerControllerView.this.mIsInitialized) {
                    Logger.m70w("already destroyed");
                    return;
                }
                if (PlayerControllerView.this.mWinding) {
                    PlayerControllerView.this.mController.stopWinding();
                }
                PlayerControllerView.this.changePlayState(false, true);
                PlayerControllerView.this.setFlashButtonEnabled();
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onProgressUpdated(int i2) {
                if (!PlayerControllerView.this.mIsInitialized) {
                    Logger.m70w("already destroyed");
                } else if (PlayerControllerView.this.mSeekBarController != null) {
                    PlayerControllerView.this.mSeekBarController.onProgressUpdated(i2);
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onBuffering() {
                if (PlayerControllerView.this.mIsInitialized) {
                    return;
                }
                Logger.m70w("already destroyed");
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onDurationChange(int i2) {
                if (!PlayerControllerView.this.mIsInitialized) {
                    Logger.m70w("already destroyed");
                    return;
                }
                if (PlayerControllerView.this.mSeekBarController != null) {
                    PlayerControllerView.this.mSeekBarController.setDuration(i2);
                }
                if (PlayerControllerView.this.mExpandViewContoller != null) {
                    PlayerControllerView.this.mExpandViewContoller.updateFlashButtonsVisibility();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlayableRangeUpdated(int i2) {
                if (PlayerControllerView.this.mIsInitialized) {
                    return;
                }
                Logger.m70w("already destroyed");
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onRelease() {
                if (PlayerControllerView.this.mIsInitialized) {
                    return;
                }
                Logger.m66e("already destroyed");
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onStartWinding(float f, boolean z) {
                PlayerControllerView.this.mWinding = true;
                if (PlayerControllerView.this.mListener != null) {
                    PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_START_WIND, 0, false);
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onStopWinding() {
                PlayerControllerView.this.mWinding = false;
                if (PlayerControllerView.this.mListener != null) {
                    PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_STOP_WIND, 0, false);
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onWinding() {
                PlayerControllerView.this.changePlayState(true, true);
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onFlashCompleted(int i2, boolean z) {
                if (i2 >= 0 && PlayerControllerView.this.mFeedbackController != null) {
                    PlayerControllerView.this.mFeedbackController.showFlashFeedback(i2, z);
                    if (PlayerControllerView.this.mExpandViewContoller != null) {
                        if (z) {
                            PlayerControllerView.this.mExpandViewContoller.setFlashButtonEnabled(true, PlayerControllerView.this.mExpandViewContoller.isFlashForwardButtonEnabled());
                        } else {
                            PlayerControllerView.this.mExpandViewContoller.setFlashButtonEnabled(PlayerControllerView.this.mExpandViewContoller.isFlashBackwardButtonEnabled(), true);
                        }
                    }
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onMediaPlaybackControlAction(int i2) {
                if ((i2 == 4 || i2 == 5 || i2 == 9 || i2 == 10) && PlayerControllerView.this.mListener != null) {
                    PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_SHOW_CONTROLLER, 0, false);
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onTrackChangeStarted() {
                if (!PlayerControllerView.this.mIsInitialized) {
                    Logger.m70w("already destroyed");
                } else {
                    PlayerControllerView.this.hideCenterButtons();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackFinished() {
                if (PlayerControllerView.this.mNeedRewindOnPlaybackEnd) {
                    onPlaybackPaused();
                    PlayerControllerView.this.mController.seekTo(0);
                }
            }
        };
        this.mFeedbackControllerListener = new FeedbackController.IFeedbackControllerListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.4
            @Override // com.sonyericsson.album.video.player.FeedbackController.IFeedbackControllerListener
            public void onHideFeedback() {
                if (PlayerControllerView.this.mSeekBarController != null && !PlayerControllerView.this.mSeekBarController.isSeeking()) {
                    PlayerControllerView.this.setPlayPauseButtonVisibility(true);
                }
                PlayerControllerView.this.setFlashButtonEnabled();
            }

            @Override // com.sonyericsson.album.video.player.FeedbackController.IFeedbackControllerListener
            public void onShowFeedback() {
                PlayerControllerView.this.setPlayPauseButtonVisibility(false);
            }

            @Override // com.sonyericsson.album.video.player.FeedbackController.IFeedbackControllerListener
            public void onChangeFeedbackType(FeedbackController.FeedbackType feedbackType) {
                if (FeedbackController.FeedbackType.FlashBackwardFeedback.equals(feedbackType) || FeedbackController.FeedbackType.FlashForwardFeedback.equals(feedbackType)) {
                    return;
                }
                PlayerControllerView.this.setFlashButtonEnabled();
            }
        };
        this.mOnAnimationListener = new PlayPauseButton.OnAnimationListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.5
            @Override // com.sonyericsson.album.video.player.PlayPauseButton.OnAnimationListener
            public void onAnimationEnd() {
                if (PlayerControllerView.this.mVideoTitle != null && PlayerControllerView.this.getVisibility() == 0) {
                    PlayerControllerView.this.mVideoTitle.setEllipsize(TextUtils.TruncateAt.MARQUEE);
                }
                if (PlayerControllerView.this.mCinemaDateTaken == null || PlayerControllerView.this.getVisibility() != 0) {
                    return;
                }
                PlayerControllerView.this.mCinemaDateTaken.setEllipsize(TextUtils.TruncateAt.MARQUEE);
            }
        };
        this.mSeekBarControllerListener = new SeekBarController.SeekBarControllerListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.6
            @Override // com.sonyericsson.album.video.player.SeekBarController.SeekBarControllerListener
            public void onEvent(SeekBarController.SeekBarControllerListener.Event event, int i2, boolean z) {
                int i3 = C073011.f114x7f96ede3[event.ordinal()];
                if (i3 == 1) {
                    PlayerControllerView.this.updateProgress(i2, z);
                    return;
                }
                if (i3 != 2) {
                    if (i3 != 3) {
                        return;
                    }
                    PlayerControllerView.this.mProgressText.setVisibility(4);
                    PlayerControllerView.this.setPlayPauseButtonVisibility(true);
                    PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_STOP_SEEK, i2, z);
                    return;
                }
                PlayerControllerView.this.mProgressText.setVisibility(0);
                PlayerControllerView.this.setPlayPauseButtonVisibility(false);
                PlayerControllerView.this.hideFeedback();
                PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_START_SEEK, i2, z);
                if (PlayerControllerView.this.mExpandViewContoller != null) {
                    PlayerControllerView.this.mExpandViewContoller.setFlashButtonEnabled(true, true);
                }
            }
        };
    }

    public void init(VideoPlayerControllerWrapper videoPlayerControllerWrapper, Capability capability, IPlayerControllerViewListener iPlayerControllerViewListener, VideoMetadata videoMetadata, IntentExtraMetadata intentExtraMetadata, PlayerResumeParams playerResumeParams, PlayerViewsController playerViewsController, int i, SeekBar seekBar, boolean z, boolean z2, boolean z3) {
        if (videoPlayerControllerWrapper == null || capability == null || iPlayerControllerViewListener == null || intentExtraMetadata == null) {
            throw new IllegalArgumentException("No arguments can be null");
        }
        if (this.mIsInitialized) {
            Logger.m70w("already initialized");
            return;
        }
        this.mController = videoPlayerControllerWrapper;
        videoPlayerControllerWrapper.addListener(this.mMediaPlayerListener);
        this.mCapability = capability;
        this.mExtraMetadata = intentExtraMetadata;
        this.mVideoMetadata = videoMetadata;
        this.mTitleInfo = new PlayerControllerTitleInfo(getContext());
        this.mNeedRewindOnPlaybackEnd = z3;
        inflateChildView();
        this.mListener = iPlayerControllerViewListener;
        setupViews(this.mVideoMetadata, playerViewsController, i, seekBar, z2);
        SeekBarController seekBarController = this.mSeekBarController;
        if (seekBarController != null && playerResumeParams != null) {
            seekBarController.setDuration(playerResumeParams.getDuration());
            this.mSeekBarController.onProgressUpdated(playerResumeParams.getPlayPosition());
        }
        changePlayState(this.mController.isPlaying(), false);
        prepare(this.mVideoMetadata, this.mExtraMetadata);
        setExpandEnabled();
        setFlashButtonEnabled();
        this.mProgressText = (TextView) findViewById(C0686R.id.progress_text);
        this.mIsInitialized = true;
    }

    public void destroy() {
        if (this.mIsInitialized) {
            PlayPauseButton playPauseButton = this.mPlayPauseButton;
            if (playPauseButton != null) {
                playPauseButton.clearButtonAnimation();
                this.mPlayPauseButton = null;
            }
            VideoPlayerControllerWrapper videoPlayerControllerWrapper = this.mController;
            if (videoPlayerControllerWrapper != null) {
                videoPlayerControllerWrapper.removeListener(this.mMediaPlayerListener);
                this.mController = null;
            }
            PlayerControllerExpandView playerControllerExpandView = this.mExpandViewContoller;
            if (playerControllerExpandView != null) {
                playerControllerExpandView.setOnTouchListener(null);
                this.mExpandViewContoller.destroy();
                this.mExpandViewContoller = null;
            }
            ExpandController expandController = this.mExpandController;
            if (expandController != null) {
                expandController.destroy();
                this.mExpandController = null;
            }
            disableUserInput();
            this.mExtraMetadata = null;
            this.mSeekBarController = null;
            this.mFeedbackController = null;
            this.mIsInitialized = false;
        }
    }

    public void enableUserInput() {
        if (!this.mIsInitialized) {
            Logger.m70w("already destroyed");
            return;
        }
        this.mPlayButton.setOnClickListener(this.mOnClickListenerPlayButton);
        this.mPlayButton.setEnabled(true);
        this.mPlayButton.setFocusable(true);
        SeekBarController seekBarController = this.mSeekBarController;
        if (seekBarController != null) {
            seekBarController.enable();
        }
        PlayerControllerExpandView playerControllerExpandView = this.mExpandViewContoller;
        if (playerControllerExpandView != null) {
            playerControllerExpandView.setEnabled(true);
        }
    }

    public void disableUserInput() {
        if (!this.mIsInitialized) {
            Logger.m70w("already destroyed");
            return;
        }
        this.mPlayButton.setOnClickListener(null);
        this.mPlayButton.setEnabled(false);
        this.mPlayButton.setFocusable(false);
        SeekBarController seekBarController = this.mSeekBarController;
        if (seekBarController != null) {
            seekBarController.disable();
        }
        PlayerControllerExpandView playerControllerExpandView = this.mExpandViewContoller;
        if (playerControllerExpandView != null) {
            playerControllerExpandView.setEnabled(false);
        }
    }

    @Override // android.view.View
    public void setMinimumHeight(int i) {
        this.mVideoOverlayBackground.setMinimumHeight(i);
    }

    public void playButtonRequestFocus() {
        if (this.mIsInitialized) {
            this.mPlayButton.requestFocus();
        }
    }

    public void setNextFocus(View view) {
        if (this.mIsInitialized) {
            this.mPlayButton.setNextFocusLeftId(view.getId());
            this.mPlayButton.setNextFocusRightId(view.getId());
            view.setNextFocusUpId(this.mPlayButton.getId());
            view.setNextFocusDownId(this.mPlayButton.getId());
        }
    }

    @Override // android.view.View
    protected void onAnimationEnd() {
        super.onAnimationEnd();
        if (this.mVideoTitle != null) {
            if (getVisibility() != 0) {
                this.mVideoTitle.setEllipsize(null);
            } else {
                this.mVideoTitle.setEllipsize(TextUtils.TruncateAt.MARQUEE);
            }
        }
        if (this.mCinemaDateTaken != null) {
            if (getVisibility() != 0) {
                this.mCinemaDateTaken.setEllipsize(null);
                return;
            }
            this.mCinemaDateTaken.setEllipsize(TextUtils.TruncateAt.MARQUEE);
            if (this.mCinemaDateTaken.getVisibility() == 0) {
                this.mCinemaDateTaken.post(new Runnable() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.7
                    @Override // java.lang.Runnable
                    public void run() {
                        if (PlayerControllerView.this.mCinemaDateTaken.getLayout().getEllipsisCount(0) > 0) {
                            PlayerControllerView.this.mCinemaDateTaken.setPadding(0, PlayerControllerView.this.mCinemaDateTaken.getPaddingTop(), PlayerControllerView.this.mTimingInfoView.getPaddingRight(), PlayerControllerView.this.mTimingInfoView.getPaddingBottom());
                            PlayerControllerView.this.mTimingInfoView.setPadding(0, PlayerControllerView.this.mTimingInfoView.getPaddingTop(), PlayerControllerView.this.mTimingInfoView.getPaddingRight(), PlayerControllerView.this.mTimingInfoView.getPaddingBottom());
                            PlayerControllerView.this.mCinemaDateTaken.setSelected(true);
                        }
                    }
                });
            }
        }
    }

    public boolean isWinding() {
        return this.mWinding;
    }

    public boolean isSeeking() {
        SeekBarController seekBarController = this.mSeekBarController;
        if (seekBarController != null) {
            return seekBarController.isSeeking();
        }
        return false;
    }

    public boolean isPlaying() {
        VideoPlayerControllerWrapper videoPlayerControllerWrapper = this.mController;
        if (videoPlayerControllerWrapper != null) {
            return videoPlayerControllerWrapper.isPlaying();
        }
        return false;
    }

    int getCurrentProgress() {
        SeekBarController seekBarController = this.mSeekBarController;
        if (seekBarController != null) {
            return seekBarController.getCurrentProgress();
        }
        return 0;
    }

    private void inflateChildView() {
        int i = C0686R.layout.video_controller;
        if (this.mInflatedViewId != i) {
            if (getChildCount() > 0) {
                removeAllViews();
            }
            View.inflate(getContext(), i, this);
            this.mInflatedViewId = i;
        }
    }

    private void prepare(VideoMetadata videoMetadata, IntentExtraMetadata intentExtraMetadata) {
        PlayerControllerTitleInfo playerControllerTitleInfo = this.mTitleInfo;
        if (playerControllerTitleInfo != null) {
            String title = playerControllerTitleInfo.getTitle(videoMetadata, intentExtraMetadata);
            if (this.mVideoTitle != null && !TextUtils.isEmpty(title)) {
                this.mVideoTitle.setText(title);
            }
        }
        setCinemaDateTakenText(videoMetadata);
    }

    private void setupViews(VideoMetadata videoMetadata, PlayerViewsController playerViewsController, int i, SeekBar seekBar, boolean z) {
        setupTitleArea(videoMetadata, seekBar, i, playerViewsController, z);
        PlayPauseButton playPauseButton = (PlayPauseButton) findViewById(C0686R.id.video_play_button);
        this.mPlayPauseButton = playPauseButton;
        playPauseButton.setOnAnimationListener(this.mOnAnimationListener);
        PlayPauseButton playPauseButton2 = this.mPlayPauseButton;
        this.mPlayButton = playPauseButton2;
        playPauseButton2.setVisibility(0);
        View viewFindViewById = findViewById(C0686R.id.video_overlay_background);
        this.mVideoOverlayBackground = viewFindViewById;
        viewFindViewById.setFocusable(false);
        if (this.mCapability.isEnableSecFlash()) {
            createFeedbackController();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void changePlayState(boolean z, boolean z2) {
        int i;
        if (this.mPlayPauseButton != null) {
            if (z2) {
                TextView textView = this.mVideoTitle;
                if (textView != null) {
                    textView.setEllipsize(null);
                }
                TextView textView2 = this.mCinemaDateTaken;
                if (textView2 != null) {
                    textView2.setEllipsize(null);
                }
            }
            this.mPlayPauseButton.setPlaying(z, z2);
        } else {
            if (z) {
                i = C0686R.drawable.movie_playview_stop;
            } else {
                i = C0686R.drawable.movie_playview_play;
            }
            ((ImageButton) this.mPlayButton).setImageResource(i);
            this.mPlayButton.animate().start();
        }
        if (z) {
            this.mPlayButton.setContentDescription(getContext().getString(C0686R.string.mvp_accessibility_pause_txt));
        } else {
            this.mPlayButton.setContentDescription(getContext().getString(C0686R.string.mvp_accessibility_play_txt));
        }
    }

    public boolean isInitialized() {
        return this.mIsInitialized;
    }

    private void updateTitle(String str) {
        TextView textView = this.mVideoTitle;
        if (textView != null) {
            textView.setText(str);
        }
    }

    private void setTitleVisibility(boolean z) {
        TextView textView = this.mVideoTitle;
        if (textView != null) {
            if (z) {
                textView.setVisibility(0);
            } else {
                textView.setVisibility(8);
            }
        }
    }

    private void setCinemaDateTakenText(VideoMetadata videoMetadata) {
        if (videoMetadata != null) {
            long dateTaken = videoMetadata.getDateTaken();
            TextView textView = this.mCinemaDateTaken;
            if (textView == null || dateTaken <= 0) {
                return;
            }
            textView.setText(getContext().getString(C0686R.string.cine_arch_dnt_clip_taken_date_format_txt, Long.valueOf(dateTaken)));
        }
    }

    private void setCinemaDateTakenVisibility(boolean z) {
        TextView textView = this.mCinemaDateTaken;
        if (textView != null) {
            if (z) {
                textView.setVisibility(0);
            } else {
                textView.setVisibility(8);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setPlayPauseButtonVisibility(boolean z) {
        View view = this.mPlayButton;
        if (view != null) {
            if (z) {
                view.setVisibility(0);
            } else {
                view.setVisibility(8);
            }
        }
    }

    public void updateMetadata(VideoMetadata videoMetadata) {
        if (videoMetadata != null) {
            this.mVideoMetadata = videoMetadata;
            PlayerControllerTitleInfo playerControllerTitleInfo = this.mTitleInfo;
            if (playerControllerTitleInfo != null) {
                updateTitle(playerControllerTitleInfo.getTitle(videoMetadata, this.mExtraMetadata));
            }
            setCinemaDateTakenText(videoMetadata);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setFlashButtonEnabled() {
        if (this.mExpandViewContoller != null) {
            if (this.mController.isPlaying()) {
                this.mExpandViewContoller.setFlashButtonEnabled(true, true);
                return;
            }
            this.mExpandViewContoller.setFlashButtonEnabled(this.mExpandViewContoller.isFlashBackwardButtonEnabled(), this.mExpandViewContoller.isFlashForwardButtonEnabled());
        }
    }

    private void setExpandEnabled() {
        PlayerControllerExpandView playerControllerExpandView;
        if (this.mExpandController == null || (playerControllerExpandView = this.mExpandViewContoller) == null) {
            return;
        }
        boolean zIsExpandable = playerControllerExpandView.isExpandable();
        this.mExpandController.setEnable(zIsExpandable);
        this.mExpandController.expand(UserSetting.getInstance(getContext()).isOpenPlayerControllerExpand());
        setExpandButtonNextFocus(zIsExpandable);
    }

    private void setExpandButtonNextFocus(boolean z) {
        View view;
        SeekBarController seekBarController = this.mSeekBarController;
        View seekBar = seekBarController != null ? seekBarController.getSeekBar() : null;
        View view2 = this.mPlayButton;
        if (view2 == null || (view = this.mExpandButtonSelector) == null || seekBar == null) {
            return;
        }
        if (z) {
            view2.setNextFocusDownId(view.getId());
            this.mExpandButtonSelector.setNextFocusUpId(this.mPlayButton.getId());
            if (seekBar.getVisibility() == 0) {
                this.mExpandButtonSelector.setNextFocusDownId(seekBar.getId());
                seekBar.setNextFocusUpId(this.mExpandButtonSelector.getId());
                return;
            } else {
                this.mExpandButtonSelector.setNextFocusDownId(-1);
                return;
            }
        }
        view2.setNextFocusDownId(-1);
        seekBar.setNextFocusUpId(-1);
    }

    private void setExpandControllerEnable(boolean z) {
        ExpandController expandController = this.mExpandController;
        if (expandController != null) {
            expandController.setEnable(z);
            setExpandButtonNextFocus(z);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hideFeedback() {
        FeedbackController feedbackController = this.mFeedbackController;
        if (feedbackController != null) {
            feedbackController.hideFeedback();
        }
    }

    private void setUpExpandButton(View view, VideoMetadata videoMetadata, int i, PlayerViewsController playerViewsController, boolean z) {
        View view2;
        SeekBarController seekBarController;
        PlayerControllerExpandView playerControllerExpandView = (PlayerControllerExpandView) findViewById(C0686R.id.player_controller_expand_view);
        this.mExpandViewContoller = playerControllerExpandView;
        if (playerControllerExpandView != null && videoMetadata != null && (seekBarController = this.mSeekBarController) != null && playerViewsController != null) {
            playerControllerExpandView.init(this.mCapability, this.mExpandViewListener, seekBarController, this.mController, playerViewsController, i, z);
            this.mExpandViewContoller.setOnTouchListener(new View.OnTouchListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.8
                @Override // android.view.View.OnTouchListener
                public boolean onTouch(View view3, MotionEvent motionEvent) {
                    if (PlayerControllerView.this.mListener != null && motionEvent.getAction() == 0) {
                        PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_SHOW_CONTROLLER, -1, true);
                    }
                    return true;
                }
            });
        }
        this.mExpandButton = (ImageView) view.findViewById(C0686R.id.player_expand_icon);
        this.mExpandButtonSelector = view.findViewById(C0686R.id.player_expand_icon_selector);
        View viewFindViewById = findViewById(C0686R.id.video_controller_panel);
        if (this.mExpandViewContoller == null || this.mExpandButton == null || (view2 = this.mExpandButtonSelector) == null || viewFindViewById == null) {
            return;
        }
        view2.setOnTouchListener(new View.OnTouchListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.9
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view3, MotionEvent motionEvent) {
                PlayerControllerView.this.showController(motionEvent);
                return false;
            }
        });
        this.mExpandController = new ExpandController(getContext(), ExpandController.ExpandType.SCROLL, this.mExpandButton, this.mExpandViewContoller, viewFindViewById, this.mExpandButtonSelector, C0686R.drawable.mvp_controller_less_icn, C0686R.string.mvp_accessibility_less_txt, C0686R.drawable.mvp_controller_more_icn, C0686R.string.mvp_accessibility_more_txt, new ExpandController.OnExpandListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerView.10
            @Override // com.sonyericsson.album.video.widget.ExpandController.OnExpandListener
            public void onExpand(boolean z2, boolean z3) {
                if (z3) {
                    if (PlayerControllerView.this.mListener != null) {
                        PlayerControllerView.this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_SHOW_CONTROLLER, -1, true);
                    }
                    UserSetting.getInstance(PlayerControllerView.this.getContext()).writeAsync(Constants.IS_OPEN_PLAYER_CONTROLLER_EXPAND_PREFS, z2);
                }
            }
        }, UserSetting.getInstance(getContext()).isOpenPlayerControllerExpand());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showController(MotionEvent motionEvent) {
        if (this.mListener == null) {
            return;
        }
        int action = motionEvent.getAction();
        if (action == 0) {
            this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_KEEP_SHOWING_CONTROLLER, -1, true);
        } else {
            if (action != 1) {
                return;
            }
            this.mListener.onEvent(IPlayerControllerViewListener.Event.EVENT_SHOW_CONTROLLER, -1, true);
        }
    }

    void showSeekBarOnly() {
        setTitleVisibility(false);
        setCinemaDateTakenVisibility(false);
        if (this.mVideoMetadata != null) {
            setExpandControllerEnable(false);
        }
        PlayerControllerExpandView playerControllerExpandView = this.mExpandViewContoller;
        if (playerControllerExpandView != null) {
            playerControllerExpandView.setFlashButtonEnabled(false, false);
        }
        setPlayPauseButtonVisibility(false);
        hideFeedback();
    }

    void showAllController() {
        PlayerControllerExpandView playerControllerExpandView;
        setTitleVisibility(true);
        setCinemaDateTakenVisibility(true);
        if (this.mVideoMetadata != null && (playerControllerExpandView = this.mExpandViewContoller) != null) {
            setExpandControllerEnable(playerControllerExpandView.isExpandable());
        }
        setFlashButtonEnabled();
        setPlayPauseButtonVisibility(true);
    }

    void updateExpand(boolean z) {
        ExpandController expandController;
        if (this.mVideoMetadata == null || (expandController = this.mExpandController) == null) {
            return;
        }
        expandController.expand(z);
    }

    private void setupTitleArea(VideoMetadata videoMetadata, SeekBar seekBar, int i, PlayerViewsController playerViewsController, boolean z) {
        setupTitleAreaWithStandard(videoMetadata, seekBar, i, playerViewsController, z);
        if (this.mExpandViewContoller.isExpandable()) {
            alignTitleBottomEdge(this.mTitleAreaView, C0686R.id.title_view_group, C0686R.id.timing_view_group);
        }
        setTimingViewGroupWidth(this.mTitleAreaView);
    }

    private void setupTitleAreaWithStandard(VideoMetadata videoMetadata, SeekBar seekBar, int i, PlayerViewsController playerViewsController, boolean z) {
        View viewFindViewById = findViewById(C0686R.id.video_controller_title_area);
        this.mTitleAreaView = viewFindViewById;
        if (viewFindViewById == null) {
            this.mTitleAreaView = addTitleAreaView(C0686R.layout.video_controller_title_area);
        }
        View view = this.mTitleAreaView;
        if (view != null) {
            view.setVisibility(0);
            setupSeekBar(this.mTitleAreaView, C0686R.id.video_timing_info, seekBar);
            setUpExpandButton(this.mTitleAreaView, videoMetadata, i, playerViewsController, z);
            setupTitle(this.mTitleAreaView, C0686R.id.video_title);
            setupCinemaDateTaken(videoMetadata, this.mTitleAreaView, C0686R.id.cinema_datetaken);
        }
    }

    private View addTitleAreaView(int i) {
        ViewGroup viewGroup = (ViewGroup) findViewById(C0686R.id.player_controller_upper);
        if (viewGroup == null) {
            return null;
        }
        View viewInflate = LayoutInflater.from(getContext()).inflate(i, (ViewGroup) null, false);
        if (viewInflate != null) {
            viewGroup.addView(viewInflate, 0);
        }
        return viewInflate;
    }

    private void setupTitle(View view, int i) {
        TextView textView = (TextView) view.findViewById(i);
        this.mVideoTitle = textView;
        if (textView != null) {
            textView.setVisibility(0);
            this.mVideoTitle.setSelected(false);
        }
    }

    private void setupCinemaDateTaken(VideoMetadata videoMetadata, View view, int i) {
        if (Utils.isCinemaClip(videoMetadata)) {
            TextView textView = (TextView) view.findViewById(i);
            this.mCinemaDateTaken = textView;
            if (textView != null) {
                textView.setVisibility(0);
                this.mCinemaDateTaken.setSelected(false);
            }
        }
    }

    private void alignTitleBottomEdge(View view, int i, int i2) {
        RelativeLayout.LayoutParams layoutParams;
        if (view == null || !(view instanceof RelativeLayout)) {
            return;
        }
        View viewFindViewById = view.findViewById(i);
        View viewFindViewById2 = view.findViewById(i2);
        if (viewFindViewById == null || viewFindViewById2 == null || this.mExpandViewContoller == null || (layoutParams = (RelativeLayout.LayoutParams) viewFindViewById.getLayoutParams()) == null) {
            return;
        }
        layoutParams.addRule(8, i2);
        viewFindViewById.setLayoutParams(layoutParams);
    }

    private void setTimingViewGroupWidth(View view) {
        View viewFindViewById = view.findViewById(C0686R.id.timing_view_group);
        if (viewFindViewById == null || viewFindViewById.getLayoutParams() == null) {
            return;
        }
        ViewGroup.LayoutParams layoutParams = viewFindViewById.getLayoutParams();
        layoutParams.width = -2;
        viewFindViewById.setLayoutParams(layoutParams);
    }

    private void setupSeekBar(View view, int i, SeekBar seekBar) {
        if (seekBar == null && (seekBar = (SeekBar) findViewById(C0686R.id.video_seekbar)) == null) {
            return;
        }
        this.mTimingInfoView = (TextView) view.findViewById(i);
        this.mSeekBarController = new SeekBarController(getContext(), this.mController, this.mCapability, seekBar, this.mTimingInfoView, this.mSeekBarControllerListener);
    }

    private void createFeedbackController() {
        if (this.mFeedbackController != null) {
            return;
        }
        this.mFeedbackController = new FeedbackController(getContext(), findViewById(C0686R.id.feedback_with_icon_layout), (TextView) findViewById(C0686R.id.feed_back_text), (ImageView) findViewById(C0686R.id.feedback_icon), this.mFeedbackControllerListener);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateProgress(int i, boolean z) {
        this.mProgressText.setText(Utils.formatDuration(i / 1000, Utils.isLessThanOneHour(this.mController.getDuration())));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hideCenterButtons() {
        setPlayPauseButtonVisibility(false);
        hideFeedback();
    }
}
