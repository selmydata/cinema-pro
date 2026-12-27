package com.sonymobile.cinemapro.view.widget;

import android.R;
import android.content.Context;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.appcompat.widget.LinearLayoutCompat;
import com.sonyericsson.cameracommon.constants.CommonConstants;
import com.sonyericsson.cameracommon.storage.Storage;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.RecordingFileSizeMonitor;
import com.sonymobile.cinemapro.UpdateDisplayMonitor;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.setting.parameters.RemainingMemoryFormat;
import java.math.BigDecimal;
import java.util.Locale;
import java.util.Optional;

/* JADX INFO: loaded from: classes.dex */
public class MemoryView extends LinearLayoutCompat implements Storage.StorageStateListener, UpdateDisplayMonitor.UpdateDisplayListener, RecordingFileSizeMonitor.RecordingFileSizeChangedListener {
    private static final long BLINK_MILLIS = 500;
    private static final long REMAINING_TIME_LOW = 600;
    private long mAvailableSize;
    private boolean mIsLowStorage;
    private String mMemory;
    private ImageView mMemoryImageView;
    private TextView mMemoryTextView;
    private long mMinFileSize;
    private int mNormalColor;
    private RemainingMemoryFormat mRemainingMemoryFormat;
    private boolean mStorageStatusChanged;
    private StorageType mStorageType;
    private int mWarningColor;

    @Override // com.sonyericsson.cameracommon.storage.Storage.StorageStateListener
    public void onStorageStateChanged(StorageType storageType, Storage.StorageState storageState, Storage.StorageReadyState storageReadyState) {
    }

    public MemoryView(Context context) {
        super(context);
        this.mMemory = getContext().getString(C1007R.string.cinema_rec_strings_no_value_setting_hyphen_txt);
        this.mNormalColor = getContext().getColor(C1007R.color.cinema_pro_text_color_primary);
        this.mWarningColor = getContext().getColor(C1007R.color.cinema_pro_text_color_red);
        this.mStorageType = StorageType.UNKNOWN;
    }

    public MemoryView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mMemory = getContext().getString(C1007R.string.cinema_rec_strings_no_value_setting_hyphen_txt);
        this.mNormalColor = getContext().getColor(C1007R.color.cinema_pro_text_color_primary);
        this.mWarningColor = getContext().getColor(C1007R.color.cinema_pro_text_color_red);
        this.mStorageType = StorageType.UNKNOWN;
    }

    public MemoryView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mMemory = getContext().getString(C1007R.string.cinema_rec_strings_no_value_setting_hyphen_txt);
        this.mNormalColor = getContext().getColor(C1007R.color.cinema_pro_text_color_primary);
        this.mWarningColor = getContext().getColor(C1007R.color.cinema_pro_text_color_red);
        this.mStorageType = StorageType.UNKNOWN;
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        this.mMemoryTextView = (TextView) findViewById(C1007R.id.remaining_memory_value);
        this.mMemoryImageView = (ImageView) findViewById(C1007R.id.remaining_memory_icon);
        this.mStorageStatusChanged = true;
    }

    private void setMemory() {
        if (this.mRemainingMemoryFormat == RemainingMemoryFormat.TIME) {
            setMemoryByTime();
        } else {
            setMemoryByCapacity();
        }
    }

    private void setMemoryByCapacity() {
        this.mMemory = String.format(Locale.US, getContext().getString(C1007R.string.cinema_rec_1st_value_memory_txt), new BigDecimal(this.mAvailableSize / 1000000.0d).setScale(1, 4).toString());
    }

    private void setMemoryByTime() {
        Optional<Long> availableSecond = getAvailableSecond();
        if (availableSecond.isPresent()) {
            if (availableSecond.get().longValue() <= 0) {
                this.mMemory = String.format(Locale.US, getContext().getString(C1007R.string.cinema_rec_remaining_memory_time_empty_txt), new Object[0]);
            } else {
                if (availableSecond.get().longValue() < REMAINING_TIME_LOW) {
                    this.mMemory = String.format(Locale.US, getContext().getString(C1007R.string.cinema_rec_remaining_memory_time_low_txt), new Object[0]);
                    return;
                }
                this.mMemory = String.format(Locale.US, getContext().getString(C1007R.string.cinema_rec_remaining_memory_time_normal_txt), Long.valueOf((availableSecond.get().longValue() / 3600) % 24), Long.valueOf((((availableSecond.get().longValue() / 60) % 60) / 10) * 10));
            }
        }
    }

    private Optional<Long> getAvailableSecond() {
        long j = this.mMinFileSize;
        if (j <= 0) {
            return Optional.empty();
        }
        long j2 = this.mAvailableSize - CommonConstants.STORAGE_REMAIN_MIN;
        return Optional.of(Long.valueOf((j2 >= 0 ? j2 : 0L) / j));
    }

    private void setStorageStatus() {
        Optional<Long> availableSecond = getAvailableSecond();
        if (availableSecond.isPresent()) {
            boolean z = this.mIsLowStorage;
            boolean z2 = availableSecond.get().longValue() < REMAINING_TIME_LOW;
            this.mIsLowStorage = z2;
            if (z != z2) {
                this.mStorageStatusChanged = true;
            }
        }
    }

    private void updateMemory() {
        String str = (!this.mIsLowStorage || SystemClock.uptimeMillis() % 1000 >= BLINK_MILLIS) ? this.mMemory : "";
        if (!TextUtils.equals(str, this.mMemoryTextView.getText())) {
            this.mMemoryTextView.setText(str);
        }
        if (this.mStorageStatusChanged) {
            this.mStorageStatusChanged = false;
            this.mMemoryTextView.setTextColor(this.mIsLowStorage ? this.mWarningColor : this.mNormalColor);
            if (this.mStorageType == StorageType.INTERNAL) {
                this.mMemoryImageView.setImageResource(C1007R.drawable.cinemapro_internal_storage_icn);
            } else if (this.mStorageType == StorageType.EXTERNAL_CARD) {
                this.mMemoryImageView.setImageResource(C1007R.drawable.cinemapro_sdcard_icn);
            } else {
                this.mMemoryImageView.setImageResource(R.color.transparent);
            }
        }
    }

    @Override // com.sonyericsson.cameracommon.storage.Storage.StorageStateListener
    public void onStorageSizeChanged(StorageType storageType, long j) {
        if (storageType != this.mStorageType) {
            return;
        }
        this.mAvailableSize = j;
        if (j < 0) {
            this.mAvailableSize = 0L;
        }
        setMemory();
        setStorageStatus();
    }

    @Override // com.sonymobile.cinemapro.UpdateDisplayMonitor.UpdateDisplayListener
    public void onUpdateDisplayRequested() {
        updateMemory();
    }

    @Override // com.sonymobile.cinemapro.RecordingFileSizeMonitor.RecordingFileSizeChangedListener
    public void onRecordingFileSizeChanged(long j) {
        this.mMinFileSize = j;
        setMemory();
        setStorageStatus();
    }

    public void setRemainingMemoryFormatType(RemainingMemoryFormat remainingMemoryFormat) {
        this.mRemainingMemoryFormat = remainingMemoryFormat;
        setMemory();
    }

    public void updateMemoryType(StorageType storageType, long j) {
        this.mStorageType = storageType;
        this.mStorageStatusChanged = true;
        onStorageSizeChanged(storageType, j);
    }
}
