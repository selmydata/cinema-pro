package com.sonyericsson.album.video.player.subtitle;

import android.content.Context;
import android.graphics.Rect;
import android.media.MediaPlayer;
import android.media.TimedText;
import android.text.TextUtils;
import com.sonyericsson.album.video.C0686R;
import com.sonyericsson.album.video.common.Constants;
import com.sonyericsson.album.video.player.subtitle.timedtext.SubSamplesInfo;
import com.sonyericsson.album.video.player.subtitle.timedtext.TimedTextInfo;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public class TimedTextSubtitleAdapter implements ISubtitleAdapter, MediaPlayer.OnTimedTextListener {
    private static final SubSamplesInfo EMPTY_SUBSAMPLES_INFO = new SubSamplesInfo(new byte[0], 0);
    private static final String PTAG_CLOSE_STR = "</p>";
    private static final String PTAG_OPEN_POSTFIX_STR = "\">\n";
    private static final String PTAG_OPEN_PREFIX_STR = "<p begin=\"00:00:00.00\" end=\"";
    private static final String PTAG_TIME_FORMAT = "%d:%02d:%02d.%02d";
    private final Context mContext;
    private SubtitleData mCurrentInfo;
    private final SrtTagConverter mFilter = new SrtTagConverter();
    private byte[] mPostTtmlTemplate;
    private byte[] mPreTtmpTemplate;

    @Override // com.sonyericsson.album.video.player.subtitle.ISubtitleAdapter
    public boolean isClosedCaptionSubtitle(int i) {
        return false;
    }

    public TimedTextSubtitleAdapter(Context context) {
        if (context == null) {
            throw new IllegalArgumentException("context cannot be null!");
        }
        this.mContext = context;
        this.mCurrentInfo = null;
    }

    @Override // com.sonyericsson.album.video.player.subtitle.ISubtitleAdapter
    public SubtitleData getSubtitleData(int i) {
        return this.mCurrentInfo;
    }

    @Override // com.sonyericsson.album.video.player.subtitle.ISubtitleAdapter
    public void clear() {
        this.mCurrentInfo = null;
    }

    @Override // android.media.MediaPlayer.OnTimedTextListener
    public void onTimedText(MediaPlayer mediaPlayer, TimedText timedText) {
        if (timedText == null || TextUtils.isEmpty(timedText.getText())) {
            this.mCurrentInfo = null;
        } else {
            this.mCurrentInfo = TimedTextDecoder.decode(generateTimedTextInfo(mediaPlayer, timedText));
        }
    }

    private TimedTextInfo generateTimedTextInfo(MediaPlayer mediaPlayer, TimedText timedText) {
        return new TimedTextInfo(29.97f, mediaPlayer.getCurrentPosition(), mediaPlayer.getDuration(), 0, mediaPlayer.getVideoWidth(), mediaPlayer.getVideoHeight(), generateTimedText(mediaPlayer.getCurrentPosition(), mediaPlayer.getDuration(), timedText.getText(), timedText.getBounds()), EMPTY_SUBSAMPLES_INFO);
    }

    private com.sonyericsson.album.video.player.subtitle.timedtext.TimedText generateTimedText(int i, int i2, String str, Rect rect) {
        prepareTemplate();
        byte[] bytes = (((PTAG_OPEN_PREFIX_STR + getTtmlDurationString(i2)) + PTAG_OPEN_POSTFIX_STR) + this.mFilter.convertContentString(str) + PTAG_CLOSE_STR).getBytes();
        byte[] bArr = this.mPreTtmpTemplate;
        int length = bArr.length + bytes.length + this.mPostTtmlTemplate.length;
        byte[] bArr2 = new byte[length];
        System.arraycopy(bArr, 0, bArr2, 0, bArr.length);
        System.arraycopy(bytes, 0, bArr2, this.mPreTtmpTemplate.length, bytes.length);
        byte[] bArr3 = this.mPostTtmlTemplate;
        System.arraycopy(bArr3, 0, bArr2, this.mPreTtmpTemplate.length + bytes.length, bArr3.length);
        return new com.sonyericsson.album.video.player.subtitle.timedtext.TimedText(0, bArr2, length);
    }

    private void prepareTemplate() {
        if (this.mPreTtmpTemplate == null) {
            this.mPreTtmpTemplate = readRawBytes(this.mContext, C0686R.raw.ttml_template_for_srt_pre);
        }
        if (this.mPostTtmlTemplate == null) {
            this.mPostTtmlTemplate = readRawBytes(this.mContext, C0686R.raw.ttml_template_for_srt_post);
        }
    }

    private byte[] readRawBytes(Context context, int i) {
        InputStream inputStreamOpenRawResource = context.getResources().openRawResource(i);
        if (inputStreamOpenRawResource == null) {
            throw new IllegalArgumentException("Resource does not exist!!");
        }
        try {
            try {
                int iAvailable = inputStreamOpenRawResource.available();
                byte[] bArr = new byte[iAvailable];
                for (int i2 = 0; i2 < iAvailable; i2 += inputStreamOpenRawResource.read(bArr, i2, iAvailable - i2)) {
                }
                try {
                    inputStreamOpenRawResource.close();
                    return bArr;
                } catch (IOException unused) {
                    return bArr;
                }
            } catch (IOException unused2) {
                return null;
            }
        } catch (IOException unused3) {
            inputStreamOpenRawResource.close();
            return null;
        } catch (Throwable th) {
            try {
                inputStreamOpenRawResource.close();
            } catch (IOException unused4) {
            }
            throw th;
        }
    }

    private String getTtmlDurationString(int i) {
        int i2 = i / 3600000;
        int i3 = i % 3600000;
        int i4 = i3 / Constants.ONE_MINUTE;
        int i5 = i3 % Constants.ONE_MINUTE;
        return String.format(null, PTAG_TIME_FORMAT, Integer.valueOf(i2), Integer.valueOf(i4), Integer.valueOf(i5 / 1000), Integer.valueOf((i5 % 1000) / 10));
    }

    @Override // com.sonyericsson.album.video.player.subtitle.ISubtitleAdapter
    public SubtitleData.Type getDataType() {
        return SubtitleData.Type.TIMED_TEXT;
    }
}
