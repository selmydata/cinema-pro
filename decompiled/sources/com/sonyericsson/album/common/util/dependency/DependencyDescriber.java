package com.sonyericsson.album.common.util.dependency;

import android.content.Context;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class DependencyDescriber {
    private static final long DEFAULT_TIMEOUT_IN_MILLISECONDS = 500;
    private final boolean mRequiresContext;

    public abstract CachingRule getCacheCondition();

    protected abstract List<ResourceFactory.Resource> getResources(Context context);

    public long getTimeoutInMillis() {
        return DEFAULT_TIMEOUT_IN_MILLISECONDS;
    }

    protected DependencyDescriber(boolean z) {
        this.mRequiresContext = z;
    }

    boolean isContextRequired() {
        return this.mRequiresContext;
    }

    protected final ValidationResult validate(Context context) {
        ValidationResult validationResult = ValidationResult.VALIDATION_ERROR;
        List<ResourceFactory.Resource> resources = getResources(context);
        if (resources != null && resources.size() > 0) {
            return validateResources(resources, context);
        }
        DependencyLogger.m61e(ValidationResult.VALIDATION_ERROR.toString() + " while validating " + getClassName() + " because there is no resource information");
        return validationResult;
    }

    private String getClassName() {
        return getClass().getSimpleName();
    }

    private ValidationResult validateResources(List<ResourceFactory.Resource> list, Context context) {
        for (ResourceFactory.Resource resource : list) {
            ValidationResult validationResultIsAvailable = ValidationResult.VALIDATION_ERROR;
            try {
                validationResultIsAvailable = resource.isAvailable(context);
                DependencyLogger.m59d("Following resource " + resource.toString() + " was evaluated as : " + validationResultIsAvailable);
            } catch (Exception e) {
                DependencyLogger.m59d("Following resource " + resource.toString() + " caused an exception with message : " + e.getMessage());
            }
            if (validationResultIsAvailable != ValidationResult.VALID) {
                DependencyLogger.m59d("Following resource " + resource.toString() + " was not valid");
                return validationResultIsAvailable;
            }
        }
        return ValidationResult.VALID;
    }
}
