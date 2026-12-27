package com.sonymobile.cinemapro.configuration.parameters;

import android.os.Parcelable;
import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.JsonSyntaxException;

/* JADX INFO: loaded from: classes.dex */
public abstract class ExtensionData implements Parcelable {
    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String serialize() {
        return new GsonBuilder().excludeFieldsWithoutExposeAnnotation().create().toJson(this);
    }

    public static ExtensionData deserialize(String str, Class<? extends ExtensionData> cls) {
        if (cls == WbExtensionData.class) {
            try {
                return (ExtensionData) new Gson().fromJson(str, (Class) cls);
            } catch (JsonSyntaxException unused) {
                return new WbExtensionData((OldWbExtensionData) new Gson().fromJson(str, OldWbExtensionData.class));
            }
        }
        return (ExtensionData) new Gson().fromJson(str, (Class) cls);
    }
}
