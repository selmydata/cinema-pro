package com.sonyericsson.album.video.player;

import com.sonyericsson.album.video.common.Logger;

/* JADX INFO: loaded from: classes.dex */
public interface PlayerTransitionManagerAccessible {
    PlayerTransitionManager getPlayerTransitionManager();

    public static class Accessor {
        public static PlayerTransitionManager get(Object obj) {
            if (obj == null) {
                return null;
            }
            try {
                return ((PlayerTransitionManagerAccessible) obj).getPlayerTransitionManager();
            } catch (ClassCastException unused) {
                Logger.m66e("Activity does not implement PlayerTransitionManagerAccessible");
                return null;
            }
        }
    }
}
