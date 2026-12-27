package com.sonyericsson.album.common.util.dependency;

/* JADX INFO: loaded from: classes.dex */
public class CacheItem {
    private final Dependency mDependency;
    private final CachingRule mType;
    private ValidationResult mValidationResult;

    public CacheItem(ValidationResult validationResult, CachingRule cachingRule, Dependency dependency) {
        this.mValidationResult = validationResult;
        this.mType = cachingRule;
        this.mDependency = dependency;
    }

    public ValidationResult getValidationResult() {
        return this.mValidationResult;
    }

    public CachingRule getCacheCondition() {
        return this.mType;
    }

    public Dependency getDependency() {
        return this.mDependency;
    }

    public String toString() {
        return "ValidationResult is : " + this.mValidationResult + " CacheCondition is : " + this.mType + " Dependency " + this.mDependency.toString();
    }

    void setValidationResult(ValidationResult validationResult) {
        this.mValidationResult = validationResult;
    }
}
