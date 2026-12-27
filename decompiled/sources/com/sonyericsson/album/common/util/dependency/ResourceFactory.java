package com.sonyericsson.album.common.util.dependency;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public final class ResourceFactory {

    public interface Resource {
        ValidationResult isAvailable(Context context);
    }

    private ResourceFactory() {
    }

    public static Resource createClassResource(String str) {
        return new ClassResource(str);
    }

    private static class ClassResource implements Resource {
        private final String mClassName;

        ClassResource(String str) {
            this.mClassName = str;
        }

        @Override // com.sonyericsson.album.common.util.dependency.ResourceFactory.Resource
        public ValidationResult isAvailable(Context context) {
            ValidationResult validationResult = ValidationResult.INVALID;
            try {
                Class.forName(this.mClassName);
                return ValidationResult.VALID;
            } catch (ClassNotFoundException e) {
                DependencyLogger.m59d("ClassNotFoundException " + e.getMessage());
                return validationResult;
            } catch (ExceptionInInitializerError e2) {
                DependencyLogger.m59d("ExceptionInInitializerError " + e2.getMessage());
                return validationResult;
            } catch (LinkageError e3) {
                DependencyLogger.m59d("LinkageError " + e3.getMessage());
                return validationResult;
            }
        }

        public String toString() {
            return "Resource type [Class] with arguments [Class] -> " + this.mClassName;
        }
    }
}
