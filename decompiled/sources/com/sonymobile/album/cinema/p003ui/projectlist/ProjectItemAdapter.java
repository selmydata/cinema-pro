package com.sonymobile.album.cinema.p003ui.projectlist;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.RecyclerView.ViewHolder;
import com.sonymobile.album.cinema.common.widget.SortedMapAdapter;
import com.sonymobile.album.cinema.p003ui.projectlist.ProjectBaseItem;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
abstract class ProjectItemAdapter<K, V extends ProjectBaseItem, VH extends RecyclerView.ViewHolder> extends SortedMapAdapter<K, V, VH> {
    private static final int MSG_NO_PROJECT = 1;
    Handler handler;
    private Thread mCheckProjectThread;

    abstract boolean checkProjectItem(V v);

    public ProjectItemAdapter(Class<V> cls) {
        super(cls);
        this.handler = new Handler(Looper.getMainLooper()) { // from class: com.sonymobile.album.cinema.ui.projectlist.ProjectItemAdapter.1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // android.os.Handler
            public void handleMessage(Message message) {
                if (message.obj != null) {
                    Map.Entry entry = (Map.Entry) message.obj;
                    ProjectItemAdapter.this.put(entry.getKey(), (ProjectBaseItem) entry.getValue());
                }
                if (message.what == 1) {
                    ProjectItemAdapter.this.clear();
                    ProjectItemAdapter.this.notifyDataSetChanged();
                }
            }
        };
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter, java.util.Map
    public V put(K k, V v) {
        if (v.isChecked) {
            return (V) super.put((Object) k, v);
        }
        if (checkProjectItem(v)) {
            v.isChecked = true;
            return (V) super.put((Object) k, v);
        }
        return (V) super.remove(k);
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter, java.util.Map
    public void putAll(final Map<? extends K, ? extends V> map) {
        Thread thread = new Thread(new Runnable() { // from class: com.sonymobile.album.cinema.ui.projectlist.ProjectItemAdapter.2
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.lang.Runnable
            public void run() {
                int i = 0;
                for (Map.Entry entry : ProjectItemAdapter.this.entryList(map)) {
                    if (Thread.currentThread().isInterrupted() || ProjectItemAdapter.this.getContext() == null) {
                        break;
                    }
                    if (ProjectItemAdapter.this.checkProjectItem((ProjectBaseItem) entry.getValue())) {
                        ((ProjectBaseItem) entry.getValue()).isChecked = true;
                        Message messageObtain = Message.obtain();
                        messageObtain.obj = entry;
                        ProjectItemAdapter.this.handler.sendMessage(messageObtain);
                        i++;
                    }
                }
                if (i == 0) {
                    Message messageObtain2 = Message.obtain();
                    messageObtain2.what = 1;
                    ProjectItemAdapter.this.handler.sendMessage(messageObtain2);
                }
            }
        });
        this.mCheckProjectThread = thread;
        thread.start();
    }

    public void doPause() {
        Thread thread = this.mCheckProjectThread;
        if (thread == null || !thread.isAlive()) {
            return;
        }
        this.mCheckProjectThread.interrupt();
    }
}
