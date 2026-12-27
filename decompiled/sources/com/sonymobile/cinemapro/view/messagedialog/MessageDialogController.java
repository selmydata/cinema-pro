package com.sonymobile.cinemapro.view.messagedialog;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.widget.CompoundButton;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class MessageDialogController {
    private final Context mContext;
    private DialogId mCurrentDialogId;
    private final MessageDialogOnCancelListener mOnCancelListener;
    private final MessageDialogOnClickListener mOnClickNegativeListener;
    private final MessageDialogOnClickListener mOnClickPositiveListener;
    private final MessageDialogOnDismissListener mOnDismissListener;
    private final MessageDialogOnOpenListener mOnOpenListener;
    private final List<MessageDialogRequest> mMessageList = new ArrayList();
    private final List<AlertDialog> mDialogList = new ArrayList();

    public interface MessageDialogOnCancelListener {
        void onCancel(MessageDialogRequest messageDialogRequest);
    }

    public interface MessageDialogOnClickListener {
        void onClick(MessageDialogRequest messageDialogRequest);
    }

    public interface MessageDialogOnDismissListener {
        void onDismiss(MessageDialogRequest messageDialogRequest);
    }

    public interface MessageDialogOnOpenListener {
        void onOpen(MessageDialogRequest messageDialogRequest);
    }

    private static class PriorityComparator implements Comparator<MessageDialogRequest>, Serializable {
        private PriorityComparator() {
        }

        @Override // java.util.Comparator
        public int compare(MessageDialogRequest messageDialogRequest, MessageDialogRequest messageDialogRequest2) {
            int i = messageDialogRequest.mDialogId.messagePriority.priority;
            int i2 = messageDialogRequest2.mDialogId.messagePriority.priority;
            if (i < i2) {
                return -1;
            }
            return i > i2 ? 1 : 0;
        }
    }

    public MessageDialogController(Activity activity, MessageDialogOnClickListener messageDialogOnClickListener, MessageDialogOnClickListener messageDialogOnClickListener2, MessageDialogOnCancelListener messageDialogOnCancelListener, MessageDialogOnDismissListener messageDialogOnDismissListener, MessageDialogOnOpenListener messageDialogOnOpenListener) {
        this.mContext = activity;
        this.mOnClickPositiveListener = messageDialogOnClickListener;
        this.mOnClickNegativeListener = messageDialogOnClickListener2;
        this.mOnCancelListener = messageDialogOnCancelListener;
        this.mOnDismissListener = messageDialogOnDismissListener;
        this.mOnOpenListener = messageDialogOnOpenListener;
    }

    public boolean request(MessageDialogRequest messageDialogRequest) {
        CamLog.m77d("request() E DLG_ID = " + messageDialogRequest.mDialogId);
        DialogId dialogId = this.mCurrentDialogId;
        if (dialogId != null && dialogId.messagePriority.priority == MessagePriority.IMMEDIATELY.priority) {
            CamLog.m77d("request() immediately priority dialog showing: " + this.mCurrentDialogId);
            return false;
        }
        if (this.mCurrentDialogId == messageDialogRequest.mDialogId) {
            CamLog.m77d("request() current showing");
            return true;
        }
        Iterator<MessageDialogRequest> it = this.mMessageList.iterator();
        while (it.hasNext()) {
            if (it.next().mDialogId == messageDialogRequest.mDialogId) {
                CamLog.m77d("request() already requested.");
                return true;
            }
        }
        this.mMessageList.add(messageDialogRequest);
        Collections.sort(this.mMessageList, new PriorityComparator());
        show();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void show() {
        if (this.mMessageList.isEmpty()) {
            return;
        }
        if (this.mCurrentDialogId != null) {
            if (this.mMessageList.get(0).mDialogId.messagePriority.priority != MessagePriority.IMMEDIATELY.priority) {
                CamLog.m77d("show() Message is shown");
                return;
            }
            int size = this.mDialogList.size() - 1;
            this.mDialogList.get(size).setOnDismissListener(null);
            this.mDialogList.get(size).dismiss();
            this.mDialogList.remove(size);
        }
        this.mDialogList.add(new MessageDialogBuilder().create(this.mContext, this.mMessageList.get(0), new OnClickPositiveListener(this.mMessageList.get(0)), new OnClickNegativeListener(this.mMessageList.get(0)), new OnCancelListener(this.mMessageList.get(0)), new OnDismissListener(this.mMessageList.get(0)), new CompoundButton.OnCheckedChangeListener() { // from class: com.sonymobile.cinemapro.view.messagedialog.MessageDialogController.1
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                CinemaSettings.getInstance().set(MessageDialogController.this.mCurrentDialogId.checkBoxKey, Boolean.valueOf(z));
            }
        }));
        this.mOnOpenListener.onOpen(this.mMessageList.get(0));
        List<AlertDialog> list = this.mDialogList;
        list.get(list.size() - 1).show();
        this.mCurrentDialogId = this.mMessageList.get(0).mDialogId;
        this.mMessageList.remove(0);
    }

    public void dismiss(DialogId dialogId) {
        if (this.mCurrentDialogId == dialogId) {
            this.mDialogList.get(0).dismiss();
            return;
        }
        for (MessageDialogRequest messageDialogRequest : this.mMessageList) {
            if (messageDialogRequest.mDialogId == dialogId) {
                this.mMessageList.remove(messageDialogRequest);
            }
        }
    }

    public boolean isOpened() {
        return this.mCurrentDialogId != null;
    }

    private class OnClickPositiveListener implements DialogInterface.OnClickListener {
        private final MessageDialogRequest mParameter;

        OnClickPositiveListener(MessageDialogRequest messageDialogRequest) {
            this.mParameter = messageDialogRequest;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            MessageDialogController.this.mOnClickPositiveListener.onClick(this.mParameter);
        }
    }

    private class OnClickNegativeListener implements DialogInterface.OnClickListener {
        private final MessageDialogRequest mParameter;

        OnClickNegativeListener(MessageDialogRequest messageDialogRequest) {
            this.mParameter = messageDialogRequest;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            MessageDialogController.this.mOnClickNegativeListener.onClick(this.mParameter);
        }
    }

    private class OnCancelListener implements DialogInterface.OnCancelListener {
        private final MessageDialogRequest mParameter;

        OnCancelListener(MessageDialogRequest messageDialogRequest) {
            this.mParameter = messageDialogRequest;
        }

        @Override // android.content.DialogInterface.OnCancelListener
        public void onCancel(DialogInterface dialogInterface) {
            MessageDialogController.this.mOnCancelListener.onCancel(this.mParameter);
        }
    }

    private class OnDismissListener implements DialogInterface.OnDismissListener {
        private final MessageDialogRequest mParameter;

        OnDismissListener(MessageDialogRequest messageDialogRequest) {
            this.mParameter = messageDialogRequest;
        }

        @Override // android.content.DialogInterface.OnDismissListener
        public void onDismiss(DialogInterface dialogInterface) {
            MessageDialogController.this.mOnDismissListener.onDismiss(this.mParameter);
            MessageDialogController.this.mDialogList.clear();
            MessageDialogController.this.mCurrentDialogId = null;
            MessageDialogController.this.show();
        }
    }
}
