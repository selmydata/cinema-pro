package com.sonymobile.cinemapro.util.capability;

import androidx.exifinterface.media.ExifInterface;
import com.sonymobile.cinemapro.device.CameraInfo;
import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class ProductsSensorMap {
    public static final String PRODUCT_NAME_BAHAMUT = "BAHAMUT";
    public static final String PRODUCT_NAME_GRIFFIN = "GRIFFIN";
    public static final String PRODUCT_NAME_PDX_203 = "PDX-203";
    public static final String PRODUCT_NAME_PDX_206 = "PDX-206";
    public static final String PRODUCT_NAME_PDX_215 = "PDX-215";
    public static final String PRODUCT_NAME_PDX_217 = "PDX-217";
    public static final String PRODUCT_NAME_PDX_217_WITHOUT_TELE = "PDX-217_WITHOUT_TELE";
    public static final String PRODUCT_NAME_PDX_223 = "PDX-223";
    public static final String PRODUCT_NAME_PDX_224 = "PDX-224";
    public static final String PRODUCT_NAME_PDX_234 = "PDX-234";
    public static final String PRODUCT_NAME_PDX_237 = "PDX-237";
    public static final String PRODUCT_NAME_UNKNOWN = "Unknown";
    private static Map<String, Map<CameraInfo.CameraId, CameraInfo>> sMap;

    static {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        sMap = linkedHashMap;
        linkedHashMap.put(PRODUCT_NAME_UNKNOWN, new LinkedHashMap<CameraInfo.CameraId, CameraInfo>() { // from class: com.sonymobile.cinemapro.util.capability.ProductsSensorMap.1
            {
                put(CameraInfo.CameraId.PHYSICAL_1, new CameraInfo(CameraStaticParameters.SENSOR_NAME_UNKNOWN, ExifInterface.GPS_MEASUREMENT_2D));
                put(CameraInfo.CameraId.PHYSICAL_2, new CameraInfo(CameraStaticParameters.SENSOR_NAME_UNKNOWN, ExifInterface.GPS_MEASUREMENT_3D));
                put(CameraInfo.CameraId.PHYSICAL_3, new CameraInfo(CameraStaticParameters.SENSOR_NAME_UNKNOWN, "4"));
            }
        });
        sMap.put(PRODUCT_NAME_GRIFFIN, new LinkedHashMap<CameraInfo.CameraId, CameraInfo>() { // from class: com.sonymobile.cinemapro.util.capability.ProductsSensorMap.2
            {
                put(CameraInfo.CameraId.PHYSICAL_1, new CameraInfo(CameraStaticParameters.SENSOR_NAME_MILVUS, ExifInterface.GPS_MEASUREMENT_2D));
                put(CameraInfo.CameraId.PHYSICAL_2, new CameraInfo(CameraStaticParameters.SENSOR_NAME_MILVUS_PHYSICAL2, ExifInterface.GPS_MEASUREMENT_3D));
                put(CameraInfo.CameraId.PHYSICAL_3, new CameraInfo(CameraStaticParameters.SENSOR_NAME_GOBY, "4"));
            }
        });
        sMap.put(PRODUCT_NAME_BAHAMUT, new LinkedHashMap<CameraInfo.CameraId, CameraInfo>() { // from class: com.sonymobile.cinemapro.util.capability.ProductsSensorMap.3
            {
                put(CameraInfo.CameraId.PHYSICAL_1, new CameraInfo(CameraStaticParameters.SENSOR_NAME_VULTURE, ExifInterface.GPS_MEASUREMENT_2D));
                put(CameraInfo.CameraId.PHYSICAL_2, new CameraInfo(CameraStaticParameters.SENSOR_NAME_VULTURE_PHYSICAL2, ExifInterface.GPS_MEASUREMENT_3D));
                put(CameraInfo.CameraId.PHYSICAL_3, new CameraInfo(CameraStaticParameters.SENSOR_NAME_GOBY, "4"));
            }
        });
        sMap.put(PRODUCT_NAME_PDX_203, new LinkedHashMap<CameraInfo.CameraId, CameraInfo>() { // from class: com.sonymobile.cinemapro.util.capability.ProductsSensorMap.4
            {
                put(CameraInfo.CameraId.PHYSICAL_1, new CameraInfo(CameraStaticParameters.SENSOR_NAME_EIGER_PHYSICAL1, ExifInterface.GPS_MEASUREMENT_2D));
                put(CameraInfo.CameraId.PHYSICAL_2, new CameraInfo(CameraStaticParameters.SENSOR_NAME_EIGER_PHYSICAL2, ExifInterface.GPS_MEASUREMENT_3D));
                put(CameraInfo.CameraId.PHYSICAL_3, new CameraInfo(CameraStaticParameters.SENSOR_NAME_EIGER_PHYSICAL3, "4"));
            }
        });
        sMap.put(PRODUCT_NAME_PDX_206, new LinkedHashMap<CameraInfo.CameraId, CameraInfo>() { // from class: com.sonymobile.cinemapro.util.capability.ProductsSensorMap.5
            {
                put(CameraInfo.CameraId.PHYSICAL_1, new CameraInfo(CameraStaticParameters.SENSOR_NAME_CERVIN_PHYSICAL1, ExifInterface.GPS_MEASUREMENT_2D));
                put(CameraInfo.CameraId.PHYSICAL_2, new CameraInfo(CameraStaticParameters.SENSOR_NAME_CERVIN_PHYSICAL2, ExifInterface.GPS_MEASUREMENT_3D));
                put(CameraInfo.CameraId.PHYSICAL_3, new CameraInfo(CameraStaticParameters.SENSOR_NAME_CERVIN_PHYSICAL3, "4"));
            }
        });
        sMap.put(PRODUCT_NAME_PDX_215, new LinkedHashMap<CameraInfo.CameraId, CameraInfo>() { // from class: com.sonymobile.cinemapro.util.capability.ProductsSensorMap.6
            {
                put(CameraInfo.CameraId.PHYSICAL_1, new CameraInfo(CameraStaticParameters.SENSOR_NAME_HOHGANT_PHYSICAL1, ExifInterface.GPS_MEASUREMENT_2D));
                put(CameraInfo.CameraId.PHYSICAL_2, new CameraInfo(CameraStaticParameters.SENSOR_NAME_LOHNER_PHYSICAL, ExifInterface.GPS_MEASUREMENT_3D));
                put(CameraInfo.CameraId.PHYSICAL_3, new CameraInfo(CameraStaticParameters.SENSOR_NAME_HOHGANT_PHYSICAL2, "4"));
            }
        });
        sMap.put(PRODUCT_NAME_PDX_217, new LinkedHashMap<CameraInfo.CameraId, CameraInfo>() { // from class: com.sonymobile.cinemapro.util.capability.ProductsSensorMap.7
            {
                put(CameraInfo.CameraId.PHYSICAL_1, new CameraInfo(CameraStaticParameters.SENSOR_NAME_VOYAGER_PHYSICAL, ExifInterface.GPS_MEASUREMENT_2D));
                put(CameraInfo.CameraId.PHYSICAL_2, new CameraInfo(CameraStaticParameters.SENSOR_NAME_BERNER_PHYSICAL, ExifInterface.GPS_MEASUREMENT_3D));
                put(CameraInfo.CameraId.PHYSICAL_3, new CameraInfo(CameraStaticParameters.SENSOR_NAME_NIEDER_PHYSICAL, "4"));
            }
        });
        sMap.put(PRODUCT_NAME_PDX_217_WITHOUT_TELE, new LinkedHashMap<CameraInfo.CameraId, CameraInfo>() { // from class: com.sonymobile.cinemapro.util.capability.ProductsSensorMap.8
            {
                put(CameraInfo.CameraId.PHYSICAL_1, new CameraInfo(CameraStaticParameters.SENSOR_NAME_VOYAGER_PHYSICAL, ExifInterface.GPS_MEASUREMENT_2D));
                put(CameraInfo.CameraId.PHYSICAL_3, new CameraInfo(CameraStaticParameters.SENSOR_NAME_NIEDER_PHYSICAL, "4"));
            }
        });
        sMap.put(PRODUCT_NAME_PDX_223, new LinkedHashMap<CameraInfo.CameraId, CameraInfo>() { // from class: com.sonymobile.cinemapro.util.capability.ProductsSensorMap.9
            {
                put(CameraInfo.CameraId.PHYSICAL_1, new CameraInfo(CameraStaticParameters.SENSOR_NAME_CASTORE_PHYSICAL1, ExifInterface.GPS_MEASUREMENT_2D));
                put(CameraInfo.CameraId.PHYSICAL_2, new CameraInfo(CameraStaticParameters.SENSOR_NAME_CAMINO_PHYSICAL, ExifInterface.GPS_MEASUREMENT_3D));
                put(CameraInfo.CameraId.PHYSICAL_3, new CameraInfo(CameraStaticParameters.SENSOR_NAME_CASTORE_PHYSICAL2, "4"));
            }
        });
        sMap.put(PRODUCT_NAME_PDX_224, new LinkedHashMap<CameraInfo.CameraId, CameraInfo>() { // from class: com.sonymobile.cinemapro.util.capability.ProductsSensorMap.10
            {
                put(CameraInfo.CameraId.PHYSICAL_1, new CameraInfo(CameraStaticParameters.SENSOR_NAME_CRESTO_PHYSICAL1, ExifInterface.GPS_MEASUREMENT_2D));
                put(CameraInfo.CameraId.PHYSICAL_2, new CameraInfo(CameraStaticParameters.SENSOR_NAME_CRESTO_PHYSICAL2, ExifInterface.GPS_MEASUREMENT_3D));
                put(CameraInfo.CameraId.PHYSICAL_3, new CameraInfo(CameraStaticParameters.SENSOR_NAME_CRESTO_PHYSICAL3, "4"));
            }
        });
        sMap.put(PRODUCT_NAME_PDX_234, new LinkedHashMap<CameraInfo.CameraId, CameraInfo>() { // from class: com.sonymobile.cinemapro.util.capability.ProductsSensorMap.11
            {
                put(CameraInfo.CameraId.PHYSICAL_1, new CameraInfo(CameraStaticParameters.SENSOR_NAME_MAUNAKEA_PHYSICAL1, ExifInterface.GPS_MEASUREMENT_2D));
                put(CameraInfo.CameraId.PHYSICAL_2, new CameraInfo(CameraStaticParameters.SENSOR_NAME_CAMINO_PHYSICAL, ExifInterface.GPS_MEASUREMENT_3D));
                put(CameraInfo.CameraId.PHYSICAL_3, new CameraInfo(CameraStaticParameters.SENSOR_NAME_MAUNAKEA_PHYSICAL2, "4"));
            }
        });
        sMap.put(PRODUCT_NAME_PDX_237, new LinkedHashMap<CameraInfo.CameraId, CameraInfo>() { // from class: com.sonymobile.cinemapro.util.capability.ProductsSensorMap.12
            {
                put(CameraInfo.CameraId.PHYSICAL_1, new CameraInfo(CameraStaticParameters.SENSOR_NAME_MAUNAKEA_PHYSICAL1, ExifInterface.GPS_MEASUREMENT_2D));
                put(CameraInfo.CameraId.PHYSICAL_2, new CameraInfo(CameraStaticParameters.SENSOR_NAME_MAUNAKEA_PHYSICAL2, ExifInterface.GPS_MEASUREMENT_3D));
            }
        });
    }

    public static Map<CameraInfo.CameraId, CameraInfo> get(String str) {
        return sMap.get(str);
    }

    public static Map<String, Map<CameraInfo.CameraId, CameraInfo>> getAll() {
        return sMap;
    }
}
