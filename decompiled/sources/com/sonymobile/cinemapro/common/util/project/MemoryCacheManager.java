package com.sonymobile.cinemapro.common.util.project;

import android.os.Bundle;
import android.util.LruCache;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;

/* JADX INFO: loaded from: classes.dex */
public class MemoryCacheManager {
    private static final float DEFAULT_CACHE_SIZE_IN_PERCENT = 0.2f;
    private static final String DEFAULT_RETAIN_FRAGMENT_TAG = "mem_cache_manager_default_storage";
    private final LruCache<String, Cacheable> mMemoryCache;

    public interface Cacheable {
        int size();
    }

    public static MemoryCacheManager getInstance(FragmentActivity fragmentActivity) {
        return getInstance(fragmentActivity, DEFAULT_RETAIN_FRAGMENT_TAG);
    }

    public static MemoryCacheManager getInstance(FragmentActivity fragmentActivity, String str) {
        return getInstance(fragmentActivity, str, Config.getDefault());
    }

    public static MemoryCacheManager getInstance(FragmentActivity fragmentActivity, String str, Config config) {
        RetainFragment retainFragment = getRetainFragment(fragmentActivity.getSupportFragmentManager(), str);
        MemoryCacheManager cache = retainFragment.getCache();
        if (cache != null) {
            return cache;
        }
        MemoryCacheManager memoryCacheManager = new MemoryCacheManager(config);
        retainFragment.setCache(memoryCacheManager);
        return memoryCacheManager;
    }

    private MemoryCacheManager(Config config) {
        this.mMemoryCache = new LruCache<String, Cacheable>(config.size) { // from class: com.sonymobile.cinemapro.common.util.project.MemoryCacheManager.1
            /* JADX INFO: Access modifiers changed from: protected */
            @Override // android.util.LruCache
            public int sizeOf(String str, Cacheable cacheable) {
                return cacheable.size();
            }
        };
    }

    public void put(String str, Cacheable cacheable) {
        if (str == null || cacheable == null) {
            return;
        }
        this.mMemoryCache.put(str, cacheable);
    }

    public Cacheable get(String str) {
        if (str == null) {
            return null;
        }
        return this.mMemoryCache.get(str);
    }

    public Cacheable remove(String str) {
        if (str == null) {
            return null;
        }
        return this.mMemoryCache.remove(str);
    }

    public void clear() {
        this.mMemoryCache.evictAll();
    }

    private static RetainFragment getRetainFragment(FragmentManager fragmentManager, String str) {
        RetainFragment retainFragment = (RetainFragment) fragmentManager.findFragmentByTag(str);
        if (retainFragment != null) {
            return retainFragment;
        }
        RetainFragment retainFragment2 = new RetainFragment();
        fragmentManager.beginTransaction().add(retainFragment2, str).commitAllowingStateLoss();
        return retainFragment2;
    }

    public static class Config {
        public int size;

        public void setSizeInPercent(float f) {
            this.size = Math.round((f * Runtime.getRuntime().maxMemory()) / 1024.0f);
        }

        public static Config getDefault() {
            Config config = new Config();
            config.setSizeInPercent(MemoryCacheManager.DEFAULT_CACHE_SIZE_IN_PERCENT);
            return config;
        }
    }

    public static class RetainFragment extends Fragment {
        private MemoryCacheManager mCache;

        @Override // androidx.fragment.app.Fragment
        public void onCreate(Bundle bundle) {
            super.onCreate(bundle);
            setRetainInstance(true);
        }

        @Override // androidx.fragment.app.Fragment
        public void onDestroy() {
            MemoryCacheManager memoryCacheManager = this.mCache;
            if (memoryCacheManager != null) {
                memoryCacheManager.clear();
            }
            super.onDestroy();
        }

        @Override // androidx.fragment.app.Fragment, android.content.ComponentCallbacks
        public void onLowMemory() {
            MemoryCacheManager memoryCacheManager = this.mCache;
            if (memoryCacheManager != null) {
                memoryCacheManager.clear();
            }
            super.onLowMemory();
        }

        public void setCache(MemoryCacheManager memoryCacheManager) {
            this.mCache = memoryCacheManager;
        }

        public MemoryCacheManager getCache() {
            return this.mCache;
        }
    }
}
