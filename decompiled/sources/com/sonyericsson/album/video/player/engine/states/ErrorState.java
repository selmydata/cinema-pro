package com.sonyericsson.album.video.player.engine.states;

import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import com.sonyericsson.album.video.C0686R;
import com.sonyericsson.album.video.common.Constants;
import com.sonyericsson.album.video.common.MediaCodes;
import com.sonyericsson.album.video.common.RtspStatus;
import com.sonyericsson.album.video.player.engine.IMediaPlayerEngine;
import com.sonyericsson.mediaproxy.player.ErrorDetail;

/* JADX INFO: loaded from: classes.dex */
public class ErrorState extends State {
    private final Bundle mInfo;

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public int getAudioSessionId(IEngineControl iEngineControl) {
        return 0;
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public int getStateType() {
        return 7;
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void reset(IEngineControl iEngineControl) {
    }

    private ErrorState(Uri uri, int i, int i2, Bundle bundle, IEngineControl iEngineControl) {
        if (bundle != null) {
            this.mInfo = bundle;
            return;
        }
        Bundle bundle2 = new Bundle();
        this.mInfo = bundle2;
        bundle2.putParcelable(IMediaPlayerEngine.KEY_BUNDLE_CONTENT_URI, uri);
        if (i2 == -1004) {
            String string = uri != null ? uri.toString() : null;
            if (string != null && (string.startsWith(Constants.HTTP_SCHEME) || string.startsWith(Constants.HTTPS_SCHEME))) {
                bundle2.putString(IMediaPlayerEngine.KEY_BUNDLE_ERROR_MESSAGE, iEngineControl.getContext().getString(C0686R.string.mv_dialog_body_cannot_access_contents_txt));
            }
        }
        if (uri != null && Constants.RTSP_SCHEME.equals(uri.getScheme())) {
            setRtspStatusError(iEngineControl.getContext(), bundle2, i2);
            return;
        }
        ErrorDetail errorDetail = iEngineControl.getMediaPlayer().getErrorDetail();
        if (errorDetail != null && errorDetail.getMessage() != null) {
            bundle2.putString(IMediaPlayerEngine.KEY_BUNDLE_ERROR_TITLE, errorDetail.getTitle());
            bundle2.putString(IMediaPlayerEngine.KEY_BUNDLE_ERROR_MESSAGE, errorDetail.getMessage());
        } else {
            bundle2.putString(IMediaPlayerEngine.KEY_BUNDLE_ERROR_MESSAGE, iEngineControl.getContext().getString(MediaCodes.getErrorMessage(i2)));
        }
    }

    public static final ErrorState createState(Uri uri, int i, int i2, IEngineControl iEngineControl) {
        if (iEngineControl == null) {
            throw new IllegalArgumentException("IEngineControl must not be null");
        }
        return new ErrorState(uri, i, i2, null, iEngineControl);
    }

    public static final ErrorState createState(int i, int i2, Bundle bundle, IEngineControl iEngineControl) {
        if (iEngineControl == null) {
            throw new IllegalArgumentException("IEngineControl must not be null");
        }
        return new ErrorState(null, i, i2, bundle, iEngineControl);
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public Bundle getBundle() {
        return this.mInfo;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x001b  */
    /* JADX WARN: Code duplicated, block: B:14:0x001e  */
    /* JADX WARN: Code duplicated, block: B:15:0x0021  */
    private void setRtspStatusError(Context context, Bundle bundle, int i) {
        int i2;
        if (context == null || bundle == null) {
            return;
        }
        if (i != -4551) {
            switch (i) {
                case RtspStatus.SC_HTTP_VERSION_NOT_SUPPORTED /* -4505 */:
                case RtspStatus.SC_NOT_IMPLEMENTED /* -4501 */:
                    i2 = C0686R.string.mv_dialog_body_playback_error_unsupported_txt;
                    break;
                case RtspStatus.SC_GATEWAY_TIMEOUT /* -4504 */:
                    i2 = C0686R.string.mv_dialog_body_playback_error_timeout_txt;
                    break;
                case RtspStatus.SC_SERVICE_UNAVAILABLE /* -4503 */:
                case RtspStatus.SC_BAD_GATEWAY /* -4502 */:
                case RtspStatus.SC_INTERNAL_SERVER_ERROR /* -4500 */:
                    i2 = C0686R.string.mv_dialog_body_playback_error_invalid_txt;
                    break;
                default:
                    switch (i) {
                        case RtspStatus.SC_DESTINATION_UNREACHABLE /* -4462 */:
                        case RtspStatus.SC_ONLY_AGGREGATE_OPERATION_ALLOWED /* -4460 */:
                        case RtspStatus.SC_AGGREGATE_OPERATION_NOT_ALLOWED /* -4459 */:
                        case RtspStatus.SC_PARAMETER_IS_READ_ONLY /* -4458 */:
                        case RtspStatus.SC_INVALID_RANGE /* -4457 */:
                        case RtspStatus.SC_HEADER_FIELD_NOT_VALID_FOR_RESOURCE /* -4456 */:
                        case RtspStatus.SC_METHOD_NOT_VALID_IN_THIS_STATE /* -4455 */:
                        case RtspStatus.SC_CONFERENCE_NOT_FOUND /* -4452 */:
                            i2 = C0686R.string.mv_dialog_body_playback_error_invalid_txt;
                            break;
                        case RtspStatus.SC_UNSUPPORTED_TRANSPORT /* -4461 */:
                        case RtspStatus.SC_PARAMETER_NOT_UNDERSTOOD /* -4451 */:
                            i2 = C0686R.string.mv_dialog_body_playback_error_unsupported_txt;
                            break;
                        case RtspStatus.SC_SESSION_NOT_FOUND /* -4454 */:
                        case RtspStatus.SC_NOT_ENOUGH_BANDWIDTH /* -4453 */:
                            i2 = C0686R.string.mv_dialog_body_playback_error_timeout_txt;
                            break;
                        default:
                            switch (i) {
                                case RtspStatus.SC_UNSUPPORTED_MEDIA_TYPE /* -4415 */:
                                    i2 = C0686R.string.mv_dialog_body_playback_error_unsupported_txt;
                                    break;
                                default:
                                    switch (i) {
                                        case RtspStatus.SC_REQUEST_TIMEOUT /* -4408 */:
                                            i2 = C0686R.string.mv_dialog_body_playback_error_timeout_txt;
                                            break;
                                        case RtspStatus.SC_PROXY_AUTHENTICATION_REQUIRED /* -4407 */:
                                        case RtspStatus.SC_UNAUTHORIZED /* -4401 */:
                                            i2 = C0686R.string.mv_dialog_body_playback_error_unauthorized_txt;
                                            break;
                                        case RtspStatus.SC_NOT_ACCEPTABLE /* -4406 */:
                                        case RtspStatus.SC_METHOD_NOT_ALLOWED /* -4405 */:
                                        case RtspStatus.SC_NOT_FOUND /* -4404 */:
                                        case RtspStatus.SC_FORBIDDEN /* -4403 */:
                                        case RtspStatus.SC_PAYMENT_REQUIRED /* -4402 */:
                                        case RtspStatus.SC_BAD_REQUEST /* -4400 */:
                                            break;
                                        default:
                                            i2 = C0686R.string.mv_dialog_body_playback_error_unknown_txt;
                                            break;
                                    }
                                case RtspStatus.SC_REQUEST_TOO_LONG /* -4414 */:
                                case RtspStatus.SC_REQUEST_URI_TOO_LONG /* -4413 */:
                                case RtspStatus.SC_PRECONDITION_FAILED /* -4412 */:
                                case RtspStatus.SC_LENGTH_REQUIRED /* -4411 */:
                                case RtspStatus.SC_GONE /* -4410 */:
                                    i2 = C0686R.string.mv_dialog_body_playback_error_invalid_txt;
                                    break;
                            }
                            break;
                    }
                    break;
            }
        } else {
            i2 = C0686R.string.mv_dialog_body_playback_error_unsupported_txt;
        }
        String string = context.getString(C0686R.string.mv_dialog_title_playback_error_txt);
        String string2 = context.getString(i2);
        bundle.putString(IMediaPlayerEngine.KEY_BUNDLE_ERROR_TITLE, string);
        bundle.putString(IMediaPlayerEngine.KEY_BUNDLE_ERROR_MESSAGE, string2);
    }

    private void setNetworkError(Context context, Bundle bundle) {
        if (context == null || bundle == null) {
            return;
        }
        String string = context.getString(C0686R.string.mv_dialog_title_network_req_txt);
        String string2 = context.getString(C0686R.string.mv_dialog_body_network_req_txt);
        bundle.putString(IMediaPlayerEngine.KEY_BUNDLE_ERROR_TITLE, string);
        bundle.putString(IMediaPlayerEngine.KEY_BUNDLE_ERROR_MESSAGE, string2);
    }
}
