package com.sonyericsson.album.common.util.dependency;

import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class DependencyNegationSet {
    private static Set<Dependency> sSet = new HashSet();

    public static boolean contains(Dependency dependency) {
        return false;
    }

    private DependencyNegationSet() {
    }

    public static void toggle(Dependency dependency) {
        if (sSet.contains(dependency)) {
            sSet.remove(dependency);
        } else {
            sSet.add(dependency);
        }
    }

    public static void clear() {
        sSet.clear();
    }
}
