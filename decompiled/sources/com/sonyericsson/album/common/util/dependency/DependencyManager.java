package com.sonyericsson.album.common.util.dependency;

import android.content.Context;
import android.os.Build;
import java.lang.reflect.InvocationTargetException;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class DependencyManager {
    private static final Map<Dependency, CacheItem> sCacheResult = new HashMap();

    private DependencyManager() {
    }

    public static boolean isAvailable(Dependency dependency) {
        try {
            if (dependency.getClz().getDeclaredConstructor(new Class[0]).newInstance(new Object[0]).isContextRequired()) {
                throw new IllegalArgumentException(dependency + " requires a context");
            }
            boolean z = validate(dependency, (Context) null) == ValidationResult.VALID;
            return DependencyNegationSet.contains(dependency) ? !z : z;
        } catch (IllegalAccessException e) {
            throw new IllegalArgumentException("IllegalAccessException when trying to validate " + dependency + ", " + e.getMessage());
        } catch (InstantiationException e2) {
            throw new IllegalArgumentException("InstantiationException when trying to validate " + dependency + ", " + e2.getMessage());
        } catch (NoSuchMethodException e3) {
            throw new IllegalArgumentException("NoSuchMethodException when trying to validate " + dependency + ", " + e3.getMessage());
        } catch (InvocationTargetException e4) {
            throw new IllegalArgumentException("InvocationTargetException when trying to validate " + dependency + ", " + e4.getMessage());
        }
    }

    public static boolean isAvailable(Context context, Dependency dependency) {
        boolean z = validate(dependency, context) == ValidationResult.VALID;
        return DependencyNegationSet.contains(dependency) ? !z : z;
    }

    public static void refresh(Context context) {
        DependencyLogger.m59d("Refreshing dependencies : \n");
        Map<Dependency, CacheItem> map = sCacheResult;
        synchronized (map) {
            for (CacheItem cacheItem : map.values()) {
                if (cacheItem != null && cacheItem.getCacheCondition() == CachingRule.ALWAYS_BUT_REFRESH) {
                    ValidationResult validationResultValidate = validate(cacheItem.getDependency(), context);
                    DependencyLogger.m59d("Refreshing item " + cacheItem.getDependency() + " with previous result : " + cacheItem.getValidationResult() + " and new result : " + validationResultValidate);
                    cacheItem.setValidationResult(validationResultValidate);
                }
            }
        }
    }

    public static void dump(Set<? extends Dependency> set) {
        StringBuilder sb = new StringBuilder("SDK version is : ");
        sb.append(Build.VERSION.SDK_INT);
        sb.append("\nDependencies are : ");
        synchronized (sCacheResult) {
            for (Dependency dependency : set) {
                sb.append("\n");
                sb.append(dependency);
                sb.append(" with cached value of ");
                CacheItem cacheItem = sCacheResult.get(dependency);
                sb.append(cacheItem == null ? "None" : cacheItem.getValidationResult().name());
                try {
                    try {
                        CachingRule cacheCondition = dependency.getClz().getDeclaredConstructor(new Class[0]).newInstance(new Object[0]).getCacheCondition();
                        sb.append(" CacheCondition : ");
                        sb.append(cacheCondition);
                    } catch (IllegalAccessException e) {
                        throw new RuntimeException("Failed to access dependency class " + e.getMessage());
                    } catch (NoSuchMethodException e2) {
                        throw new RuntimeException("Failed to method dependency class " + e2.getMessage());
                    }
                } catch (InstantiationException e3) {
                    throw new RuntimeException("Failed to instantiate dependency class " + e3.getMessage());
                } catch (InvocationTargetException e4) {
                    throw new RuntimeException("Failed to target dependency class " + e4.getMessage());
                }
            }
        }
        DependencyLogger.m59d(sb.toString());
    }

    public static void validate(Context context, Set<? extends Dependency> set) {
        Iterator<? extends Dependency> it = set.iterator();
        while (it.hasNext()) {
            validate(it.next(), context);
        }
    }

    public static void clearCache() {
        Map<Dependency, CacheItem> map = sCacheResult;
        synchronized (map) {
            map.clear();
        }
    }

    private static ValidationResult validate(Dependency dependency, Context context) {
        CacheItem cacheItem;
        Map<Dependency, CacheItem> map = sCacheResult;
        synchronized (map) {
            cacheItem = map.get(dependency);
            long jNanoTime = System.nanoTime();
            DependencyLogger.m59d("Currently validating " + dependency + " from cache we got " + cacheItem);
            if (cacheItem == null) {
                try {
                    try {
                        try {
                            try {
                                DependencyDescriber dependencyDescriberNewInstance = dependency.getClz().getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
                                ValidationResult validationResultValidate = dependencyDescriberNewInstance.validate(context);
                                if (validationResultValidate != null) {
                                    cacheItem = new CacheItem(validationResultValidate, dependencyDescriberNewInstance.getCacheCondition(), dependency);
                                } else {
                                    DependencyLogger.m59d("Result error in dependency " + dependencyDescriberNewInstance.toString() + " There was no result from this!!");
                                    cacheItem = new CacheItem(ValidationResult.VALIDATION_ERROR, dependencyDescriberNewInstance.getCacheCondition(), dependency);
                                }
                            } catch (InstantiationException e) {
                                throw new RuntimeException("Failed to instantiate dependency class " + e.getMessage());
                            }
                        } catch (InvocationTargetException e2) {
                            throw new RuntimeException("Failed to target dependency class " + e2.getMessage());
                        }
                    } catch (IllegalAccessException e3) {
                        throw new RuntimeException("Failed to access dependency class " + e3.getMessage());
                    }
                } catch (NoSuchMethodException e4) {
                    throw new RuntimeException("Failed to method dependency class " + e4.getMessage());
                }
            }
            if (cacheItem.getCacheCondition() != CachingRule.NEVER) {
                map.put(dependency, cacheItem);
            }
            StringBuilder sb = new StringBuilder("Done validating ");
            sb.append(dependency);
            sb.append("\nCurrent cache size is ");
            sb.append(map.size());
            sb.append("\nand time spent ");
            sb.append(System.nanoTime() - jNanoTime).append(" (ns)");
            DependencyLogger.m59d(sb.toString());
        }
        return cacheItem.getValidationResult();
    }
}
