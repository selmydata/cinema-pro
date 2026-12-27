package com.sonyericsson.mediaproxy.playerservice.manager;

import android.content.Context;
import android.util.Log;
import com.sonyericsson.mediaproxy.playerservice.IPlayerService;
import com.sonyericsson.mediaproxy.playerservice.common.Constants;
import com.sonyericsson.mediaproxy.playerservice.manager.dlna.DlnaPlayerServiceCreator;
import com.sonyericsson.mediaproxy.playerservice.manager.playanywhere.PlayAnywherePlayerServiceCreator;
import com.sonyericsson.mediaproxy.playerservice.manager.walkman.WalkmanDefaultPlayerServiceCreator;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class PlayerServiceManager {
    private static final boolean DOLOGGING = false;
    private static final int INVALID_INDEX = -1;
    public static final int INVALID_REQUEST_ID = -1;
    public static final int OUTPUT_TYPE_DEFAULT = 0;
    public static final int OUTPUT_TYPE_DLNA = 1;
    private static final int OUTPUT_TYPE_NUM = 3;
    public static final int OUTPUT_TYPE_PLAYANYWHERE = 2;
    private static final String PACKAGE_NAME_WALKMAN_PLAYER_SERVICE = "com.sony.walkman.media.service";
    private static PlayerServiceManager sInstance;
    private final List<PlayerServiceCreator> mCreators = new ArrayList();
    private int mCurrentRequestId;
    private Class<? extends PlayerServiceCreator> mDefaultPlayerServiceCreatorClass;

    public interface PlayerServiceListener {
        void onPlayerCreated(int i, IPlayerService iPlayerService);

        void onPlayerDisconnected(int i, IPlayerService iPlayerService);
    }

    private boolean isWalkmanPlayerServiceAvailable(Context context) {
        return false;
    }

    private PlayerServiceManager() {
    }

    public static PlayerServiceManager getInstance() {
        if (sInstance == null) {
            sInstance = new PlayerServiceManager();
        }
        return sInstance;
    }

    public int createPlayerService(Context context, int i, String str, PlayerServiceListener playerServiceListener) {
        PlayerServiceCreator playerServiceCreatorCreatePAPlayerService;
        if (context == null) {
            throw new IllegalArgumentException("Context not allowed to be null");
        }
        if (playerServiceListener == null) {
            throw new IllegalArgumentException("Listener not allowed to be null");
        }
        if (i < 0 || i >= 3) {
            throw new IllegalArgumentException("Output type is not available");
        }
        int i2 = this.mCurrentRequestId + 1;
        this.mCurrentRequestId = i2;
        if (i == 0) {
            playerServiceCreatorCreatePAPlayerService = createDefaultPlayerService(context, i2, str, playerServiceListener);
        } else if (i == 1) {
            playerServiceCreatorCreatePAPlayerService = createDlnaPlayerService(context, i2, str, playerServiceListener);
        } else {
            playerServiceCreatorCreatePAPlayerService = createPAPlayerService(context, i2, str, playerServiceListener);
        }
        if (playerServiceCreatorCreatePAPlayerService != null) {
            this.mCreators.add(playerServiceCreatorCreatePAPlayerService);
            playerServiceCreatorCreatePAPlayerService.create();
            return this.mCurrentRequestId;
        }
        throw new IllegalStateException("Failed to create PlayerServiceCreator.");
    }

    public void releasePlayerService(IPlayerService iPlayerService) {
        int iFind = find(iPlayerService);
        if (iFind != -1) {
            this.mCreators.get(iFind).disconnect();
            this.mCreators.remove(iFind);
        }
    }

    public void releasePlayerService(int i) {
        int iFind = find(i);
        if (iFind != -1) {
            this.mCreators.get(iFind).disconnect();
            this.mCreators.remove(iFind);
        }
    }

    public void setDefaultPlayerServiceCreator(Class<? extends PlayerServiceCreator> cls) {
        if (cls == null) {
            throw new IllegalArgumentException("Class not allowed to be null");
        }
        this.mDefaultPlayerServiceCreatorClass = cls;
    }

    private int find(IPlayerService iPlayerService) {
        for (int i = 0; i < this.mCreators.size(); i++) {
            if (this.mCreators.get(i).getPlayerService() == iPlayerService) {
                return i;
            }
        }
        return -1;
    }

    private int find(int i) {
        for (int i2 = 0; i2 < this.mCreators.size(); i2++) {
            if (this.mCreators.get(i2).getRequestId() == i) {
                return i2;
            }
        }
        return -1;
    }

    private PlayerServiceCreator createDefaultPlayerService(Context context, int i, String str, PlayerServiceListener playerServiceListener) {
        if (isWalkmanPlayerServiceAvailable(context)) {
            return new WalkmanDefaultPlayerServiceCreator(context, i, str, playerServiceListener);
        }
        Class<? extends PlayerServiceCreator> cls = this.mDefaultPlayerServiceCreatorClass;
        if (cls != null) {
            try {
                return cls.getConstructor(Context.class, Integer.TYPE, String.class, PlayerServiceListener.class).newInstance(context, Integer.valueOf(i), str, playerServiceListener);
            } catch (IllegalAccessException unused) {
                Log.e(Constants.LOG_TAG, "Failed to instantiate by illegal access.");
                return null;
            } catch (IllegalArgumentException unused2) {
                Log.e(Constants.LOG_TAG, "Argument is mismatch in calling function.");
                return null;
            } catch (InstantiationException unused3) {
                Log.e(Constants.LOG_TAG, "Failed to instantiate.");
                return null;
            } catch (NoSuchMethodException unused4) {
                Log.e(Constants.LOG_TAG, "Current class does not have such methood.");
                return null;
            } catch (InvocationTargetException unused5) {
                Log.e(Constants.LOG_TAG, "Failed to instantiate by invocation target.");
                return null;
            }
        }
        throw new IllegalStateException("PlayerServiceCreator does not register.");
    }

    private PlayerServiceCreator createDlnaPlayerService(Context context, int i, String str, PlayerServiceListener playerServiceListener) {
        return new DlnaPlayerServiceCreator(context, i, str, playerServiceListener);
    }

    private PlayerServiceCreator createPAPlayerService(Context context, int i, String str, PlayerServiceListener playerServiceListener) {
        return new PlayAnywherePlayerServiceCreator(context, i, str, playerServiceListener);
    }
}
