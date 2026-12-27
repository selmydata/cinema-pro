package com.sonymobile.cinemapro.configuration.parameters;

import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import java.lang.reflect.InvocationTargetException;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public class UserSettingValueHolder<T extends UserSettingValue> {
    public static final String DELIMITER = "-";
    public static final String NO_VALUE = "NO_VALUE";
    public static final String REGULAR_EXPRESSION = "@";
    public static final String REPLACEMENT_MINUS = "%";
    public static final int STORED_POSITION_CURRENT_VALUE = 1;
    public static final int STORED_POSITION_FLOAT_VALUE = 6;
    public static final int STORED_POSITION_INT_VALUE = 4;
    public static final int STORED_POSITION_ORIGINAL_VALUE = 2;
    public static final int STORED_POSITION_PARAMETER_STATE = 0;
    public static final int STORED_POSITION_RECOMMENDED_VALUE = 3;
    public static final int STORED_POSITION_STRING_VALUE = 5;
    public static final String TAG = "UserSettingValueHolder";
    private boolean mChanged;
    private T mDefaultValue;
    private float mFloatValue;
    private int mIntValue;
    private T[] mOptions;
    private UserSettingValueHolder<T>.ParameterState mState;
    private String mStringValue;

    public UserSettingValueHolder(T t) {
        if (t == null) {
            CamLog.m77d("Create UserSettingValueHolder with null default value ");
        }
        this.mDefaultValue = t;
        NormalState normalState = new NormalState(t, null, null);
        this.mState = normalState;
        if (normalState.getCurrentValue() instanceof UserSettingIntValue) {
            this.mIntValue = ((UserSettingIntValue) this.mState.getCurrentValue()).getInitialIntValue();
        }
        if (this.mState.getCurrentValue() instanceof UserSettingStringValue) {
            this.mStringValue = ((UserSettingStringValue) this.mState.getCurrentValue()).getInitialStringValue();
        }
        if (this.mState.getCurrentValue() instanceof UserSettingFloatValue) {
            this.mFloatValue = ((UserSettingFloatValue) this.mState.getCurrentValue()).getInitialFloatValue();
        }
        onApplied();
    }

    public void setOptions(T[] tArr) {
        this.mOptions = (T[]) ((UserSettingValue[]) tArr.clone());
    }

    public T[] getOptions() {
        T[] tArr = this.mOptions;
        if (tArr != null) {
            return (T[]) ((UserSettingValue[]) tArr.clone());
        }
        return null;
    }

    public void set(T t) {
        this.mState.setCurrentValue(t);
    }

    public T get() {
        return (T) this.mState.getCurrentValue();
    }

    public T getOriginalValue() {
        return (T) this.mState.getOriginalValue();
    }

    public T getRecommendedValue() {
        return (T) this.mState.getRecommendedValue();
    }

    public boolean forceChange(T t) {
        return this.mState.forceChange(t);
    }

    public boolean reset() {
        return this.mState.reset();
    }

    public void applyRecommendedValue(T t) {
        this.mState.applyRecommendedValue(t);
    }

    public void applyCurrentValue() {
        this.mState.applyCurrentValue();
    }

    public T setDefaultValue() {
        this.mState.setCurrentValue(this.mDefaultValue);
        return this.mDefaultValue;
    }

    public T updateDefaultValue(T t) {
        this.mDefaultValue = t;
        return t;
    }

    public T getDefaultValue() {
        return this.mDefaultValue;
    }

    public boolean hasChanged() {
        return this.mChanged;
    }

    public void onApplied() {
        this.mChanged = false;
    }

    public void canChanged() {
        this.mChanged = true;
    }

    private abstract class ParameterState {
        protected T mCurrentValue;
        protected T mOriginalValue;
        protected T mRecommendedValue;

        public abstract void applyCurrentValue();

        public abstract void applyRecommendedValue(T t);

        public abstract boolean forceChange(T t);

        public abstract boolean reset();

        public ParameterState() {
        }

        public ParameterState(T t, T t2, T t3) {
            setCurrentValue(t);
            setOriginalValue(t2);
            setRecommendedValue(t3);
        }

        public void dumpStackTrace() {
            StackTraceElement[] stackTrace = Thread.currentThread().getStackTrace();
            CamLog.m77d("## dump stack trace ...");
            for (int i = 1; i < stackTrace.length; i++) {
                CamLog.m77d("trace:" + stackTrace[i].getClassName() + "#" + stackTrace[i].getMethodName());
            }
        }

        public final void setCurrentValue(T t) {
            if (this.mCurrentValue != t) {
                UserSettingValueHolder.this.mChanged = true;
            }
            if (t == null) {
                CamLog.m77d("[" + getClass().getSimpleName() + "] setCurrentValue() mCurrentValue: null");
                dumpStackTrace();
            }
            this.mCurrentValue = t;
        }

        public final T getCurrentValue() {
            return this.mCurrentValue;
        }

        public final T getOriginalValue() {
            return this.mOriginalValue;
        }

        public final void setOriginalValue(T t) {
            this.mOriginalValue = t;
        }

        public final T getRecommendedValue() {
            return this.mRecommendedValue;
        }

        public final void setRecommendedValue(T t) {
            this.mRecommendedValue = t;
        }
    }

    private class NormalState extends UserSettingValueHolder<T>.ParameterState {
        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValueHolder.ParameterState
        public void applyCurrentValue() {
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValueHolder.ParameterState
        public boolean reset() {
            return false;
        }

        public NormalState() {
            super();
        }

        public NormalState(T t, T t2, T t3) {
            super(t, t2, t3);
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValueHolder.ParameterState
        public boolean forceChange(T t) {
            UserSettingValueHolder userSettingValueHolder = UserSettingValueHolder.this;
            UserSettingValueHolder userSettingValueHolder2 = UserSettingValueHolder.this;
            userSettingValueHolder.mState = new ForceChangedState(t, userSettingValueHolder2.get(), null);
            UserSettingValueHolder.this.mChanged = true;
            return true;
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValueHolder.ParameterState
        public void applyRecommendedValue(T t) {
            UserSettingValueHolder userSettingValueHolder = UserSettingValueHolder.this;
            UserSettingValueHolder userSettingValueHolder2 = UserSettingValueHolder.this;
            userSettingValueHolder.mState = new ForceChangedState(t, userSettingValueHolder2.get(), t);
            UserSettingValueHolder.this.mChanged = true;
        }
    }

    private class ForceChangedState extends UserSettingValueHolder<T>.ParameterState {
        public ForceChangedState() {
            super();
        }

        public ForceChangedState(T t, T t2, T t3) {
            super(t, t2, t3);
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValueHolder.ParameterState
        public boolean forceChange(T t) {
            setCurrentValue(t);
            return false;
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValueHolder.ParameterState
        public boolean reset() {
            UserSettingValueHolder.this.mState = new NormalState(this.mCurrentValue, null, null);
            UserSettingValueHolder.this.mChanged = true;
            return true;
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValueHolder.ParameterState
        public void applyRecommendedValue(T t) {
            setCurrentValue(t);
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValueHolder.ParameterState
        public void applyCurrentValue() {
            if (this.mRecommendedValue != null) {
                setCurrentValue(this.mRecommendedValue);
            }
        }
    }

    public String createValueString() {
        String str;
        StringBuilder sb = new StringBuilder();
        sb.append(this.mState.getClass().getName());
        sb.append(DELIMITER);
        sb.append(serialize(this.mState.getCurrentValue()));
        sb.append(DELIMITER);
        sb.append(serialize(this.mState.getOriginalValue()));
        sb.append(DELIMITER);
        sb.append(serialize(this.mState.getRecommendedValue()));
        sb.append(DELIMITER);
        if (this.mState.getCurrentValue() instanceof UserSettingIntValue) {
            sb.append(this.mIntValue);
        } else {
            sb.append(NO_VALUE);
        }
        sb.append(DELIMITER);
        if ((this.mState.getCurrentValue() instanceof UserSettingStringValue) && (str = this.mStringValue) != null) {
            sb.append(str.replace(DELIMITER, REPLACEMENT_MINUS));
        } else {
            sb.append(NO_VALUE);
        }
        sb.append(DELIMITER);
        if (this.mState.getCurrentValue() instanceof UserSettingFloatValue) {
            sb.append(this.mFloatValue);
        } else {
            sb.append(NO_VALUE);
        }
        return sb.toString();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void parseValueString(String str) {
        UserSettingValueHolder<T>.ParameterState parameterState;
        UserSettingValue userSettingValueDeserialize;
        if (str == null || this.mChanged) {
            return;
        }
        String[] strArrSplit = str.split(DELIMITER);
        if (strArrSplit.length < 4 || (parameterState = getParameterState(strArrSplit[0])) == 0 || (userSettingValueDeserialize = deserialize(strArrSplit[1])) == null) {
            return;
        }
        UserSettingValue userSettingValueDeserialize2 = deserialize(strArrSplit[2]);
        UserSettingValue userSettingValueDeserialize3 = deserialize(strArrSplit[3]);
        if ((userSettingValueDeserialize instanceof UserSettingIntValue) && strArrSplit.length > 4) {
            try {
                this.mIntValue = Integer.parseInt(strArrSplit[4]);
            } catch (NumberFormatException e) {
                if (CamLog.DEBUG) {
                    CamLog.m76d("parseInt failed", e);
                }
            }
        }
        if ((userSettingValueDeserialize instanceof UserSettingStringValue) && strArrSplit.length > 5) {
            String strReplace = strArrSplit[5].replace(REPLACEMENT_MINUS, DELIMITER);
            if (!NO_VALUE.equals(strReplace)) {
                this.mStringValue = strReplace;
            }
        }
        if ((userSettingValueDeserialize instanceof UserSettingFloatValue) && strArrSplit.length > 6) {
            try {
                this.mFloatValue = Float.parseFloat(strArrSplit[6]);
            } catch (NumberFormatException e2) {
                if (CamLog.DEBUG) {
                    CamLog.m76d("parseInt failed", e2);
                }
            }
        }
        parameterState.setCurrentValue(userSettingValueDeserialize);
        parameterState.setOriginalValue(userSettingValueDeserialize2);
        parameterState.setRecommendedValue(userSettingValueDeserialize3);
        this.mState = parameterState;
    }

    private String serialize(T t) {
        if (t == null) {
            return NO_VALUE;
        }
        return t.getClass().getName() + "@" + t.toString();
    }

    private T deserialize(String str) {
        if (str.equals(NO_VALUE)) {
            return null;
        }
        String[] strArrSplit = str.split("@");
        if (strArrSplit.length < 2) {
            return null;
        }
        try {
            return (T) Enum.valueOf(Class.forName(strArrSplit[0]), strArrSplit[1]);
        } catch (ClassCastException e) {
            if (!CamLog.VERBOSE) {
                return null;
            }
            CamLog.m84w("deserialize failed.", e);
            return null;
        } catch (ClassNotFoundException e2) {
            if (!CamLog.VERBOSE) {
                return null;
            }
            CamLog.m84w("deserialize failed.", e2);
            return null;
        } catch (IllegalArgumentException e3) {
            if (!CamLog.VERBOSE) {
                return null;
            }
            CamLog.m84w("deserialize failed.", e3);
            return null;
        } catch (LinkageError e4) {
            if (!CamLog.VERBOSE) {
                return null;
            }
            CamLog.m84w("deserialize failed.", e4);
            return null;
        }
    }

    private UserSettingValueHolder<T>.ParameterState getParameterState(String str) {
        try {
            return (ParameterState) Class.forName(str).getConstructor(getClass()).newInstance(this);
        } catch (ClassCastException e) {
            if (CamLog.VERBOSE) {
                CamLog.m76d("getParameterState failed", e);
            }
            return null;
        } catch (ClassNotFoundException e2) {
            if (CamLog.VERBOSE) {
                CamLog.m76d("getParameterState failed", e2);
            }
            return null;
        } catch (IllegalAccessException e3) {
            if (CamLog.VERBOSE) {
                CamLog.m76d("getParameterState failed", e3);
            }
            return null;
        } catch (IllegalArgumentException e4) {
            if (CamLog.VERBOSE) {
                CamLog.m76d("getParameterState failed", e4);
            }
            return null;
        } catch (InstantiationException e5) {
            if (CamLog.VERBOSE) {
                CamLog.m76d("getParameterState failed", e5);
            }
            return null;
        } catch (LinkageError e6) {
            if (CamLog.VERBOSE) {
                CamLog.m76d("getParameterState failed", e6);
            }
            return null;
        } catch (NoSuchMethodException e7) {
            if (CamLog.VERBOSE) {
                CamLog.m76d("getParameterState failed", e7);
            }
            return null;
        } catch (SecurityException e8) {
            if (CamLog.VERBOSE) {
                CamLog.m76d("getParameterState failed", e8);
            }
            return null;
        } catch (InvocationTargetException e9) {
            if (CamLog.VERBOSE) {
                CamLog.m76d("getParameterState failed", e9);
            }
            return null;
        }
    }

    public String toString() {
        UserSettingValueHolder<T>.ParameterState parameterState = this.mState;
        if (parameterState == null) {
            return super.toString();
        }
        return String.format("%s(%s|%s|%s)", parameterState.getClass().getSimpleName(), Objects.toString(this.mState.getCurrentValue(), NO_VALUE), Objects.toString(this.mState.getOriginalValue(), NO_VALUE), Objects.toString(this.mState.getRecommendedValue(), NO_VALUE));
    }

    public void setInt(int i) {
        this.mIntValue = i;
    }

    public int getInt() {
        return this.mIntValue;
    }

    public void setFloat(float f) {
        this.mFloatValue = f;
    }

    public float getFloat() {
        return this.mFloatValue;
    }

    public void setString(String str) {
        this.mStringValue = str;
    }

    public String getString() {
        return this.mStringValue;
    }
}
