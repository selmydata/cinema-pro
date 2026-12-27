package com.sonyericsson.idd.probe.android.camera;

import com.google.protobuf.ByteString;
import com.google.protobuf.CodedInputStream;
import com.google.protobuf.CodedOutputStream;
import com.google.protobuf.ExtensionRegistryLite;
import com.google.protobuf.GeneratedMessageLite;
import com.google.protobuf.Internal;
import com.google.protobuf.InvalidProtocolBufferException;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class CinemaPro {
    public static void internalForceInit() {
    }

    public static void registerAllExtensions(ExtensionRegistryLite extensionRegistryLite) {
    }

    private CinemaPro() {
    }

    public static final class CinemaProCommon extends GeneratedMessageLite {
        private static final CinemaProCommon defaultInstance;
        private int memoizedSerializedSize;

        private void initFields() {
        }

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaProCommon() {
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaProCommon(boolean z) {
            this.memoizedSerializedSize = -1;
        }

        public static CinemaProCommon getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaProCommon getDefaultInstanceForType() {
            return defaultInstance;
        }

        public enum LaunchedBy implements Internal.EnumLite {
            HOME(0, 0),
            CINEMA_ARCHIVE(1, 1);

            private static Internal.EnumLiteMap<LaunchedBy> internalValueMap = new Internal.EnumLiteMap<LaunchedBy>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProCommon.LaunchedBy.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public LaunchedBy findValueByNumber(int i) {
                    return LaunchedBy.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static LaunchedBy valueOf(int i) {
                if (i == 0) {
                    return HOME;
                }
                if (i != 1) {
                    return null;
                }
                return CINEMA_ARCHIVE;
            }

            public static Internal.EnumLiteMap<LaunchedBy> internalGetValueMap() {
                return internalValueMap;
            }

            LaunchedBy(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum OnOff implements Internal.EnumLite {
            ON(0, 0),
            OFF(1, 1);

            private static Internal.EnumLiteMap<OnOff> internalValueMap = new Internal.EnumLiteMap<OnOff>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProCommon.OnOff.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public OnOff findValueByNumber(int i) {
                    return OnOff.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static OnOff valueOf(int i) {
                if (i == 0) {
                    return ON;
                }
                if (i != 1) {
                    return null;
                }
                return OFF;
            }

            public static Internal.EnumLiteMap<OnOff> internalGetValueMap() {
                return internalValueMap;
            }

            OnOff(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            this.memoizedSerializedSize = 0;
            return 0;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProCommon parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProCommon parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProCommon parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProCommon parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProCommon parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProCommon parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaProCommon parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaProCommon parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProCommon parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaProCommon parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaProCommon cinemaProCommon) {
            return newBuilder().mergeFrom(cinemaProCommon);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaProCommon, Builder> {
            private CinemaProCommon result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaProCommon();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaProCommon internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaProCommon();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProCommon getDefaultInstanceForType() {
                return CinemaProCommon.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProCommon build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaProCommon buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProCommon buildPartial() {
                CinemaProCommon cinemaProCommon = this.result;
                if (cinemaProCommon == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaProCommon;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaProCommon cinemaProCommon) {
                CinemaProCommon.getDefaultInstance();
                return this;
            }

            @Override // com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                int tag;
                do {
                    tag = codedInputStream.readTag();
                    if (tag == 0) {
                        break;
                    }
                } while (parseUnknownField(codedInputStream, extensionRegistryLite, tag));
                return this;
            }
        }

        static {
            CinemaProCommon cinemaProCommon = new CinemaProCommon(true);
            defaultInstance = cinemaProCommon;
            CinemaPro.internalForceInit();
            cinemaProCommon.initFields();
        }
    }

    public static final class CinemaProSetting extends GeneratedMessageLite {
        public static final int AUDIO_LEVEL_FIELD_NUMBER = 1;
        public static final int CAMERA_KEY_FIELD_NUMBER = 17;
        public static final int DESTINATION_TO_SAVE_FIELD_NUMBER = 20;
        public static final int DISP_FIELD_NUMBER = 34;
        public static final int FOCUS_MARKER_FIELD_NUMBER = 3;
        public static final int FOCUS_RANGE_FIELD_NUMBER = 4;
        public static final int FPS_FIELD_NUMBER = 5;
        public static final int FRAME_LINE_FIELD_NUMBER = 2;
        public static final int GRID_LINE_FIELD_NUMBER = 6;
        public static final int HDR_QUALITY_FIELD_NUMBER = 25;
        public static final int HISTOGRAM_FIELD_NUMBER = 33;
        public static final int HORIZONTAL_LEVEL_METER_FIELD_NUMBER = 7;
        public static final int IRIS_FIELD_NUMBER = 23;
        public static final int ISO_FIELD_NUMBER = 8;
        public static final int LENS_FIELD_NUMBER = 9;
        public static final int LOOK_FIELD_NUMBER = 10;
        public static final int METERED_MANUAL_FIELD_NUMBER = 11;
        public static final int MIC_FIELD_NUMBER = 21;
        public static final int PEAKING_COLOR_FIELD_NUMBER = 31;
        public static final int PEAKING_FIELD_NUMBER = 30;
        public static final int RECORD_BUTTON_POSITION_FIELD_NUMBER = 18;
        public static final int REMAINING_MEMORY_FIELD_NUMBER = 22;
        public static final int SHUTTER_SPEED_FIELD_NUMBER = 13;
        public static final int TALKBACK_FIELD_NUMBER = 32;
        public static final int TEMPERATURE_FIELD_NUMBER = 26;
        public static final int TIPS_FIELD_NUMBER = 24;
        public static final int VIDEO_SIZE_FIELD_NUMBER = 12;
        public static final int VIDEO_STABILIZER_FIELD_NUMBER = 14;
        public static final int VOLUME_KEY_FIELD_NUMBER = 19;
        public static final int WHITE_BALANCE_AB_FIELD_NUMBER = 28;
        public static final int WHITE_BALANCE_FIELD_NUMBER = 15;
        public static final int WHITE_BALANCE_GM_FIELD_NUMBER = 29;
        public static final int WHITE_BALANCE_MODE_FIELD_NUMBER = 27;
        public static final int WIND_NOISE_REDUCTION_FIELD_NUMBER = 16;
        private static final CinemaProSetting defaultInstance;
        private AudioLevel audioLevel_;
        private CameraKey cameraKey_;
        private DestinationToSave destinationToSave_;
        private CinemaProCommon.OnOff disp_;
        private CinemaProCommon.OnOff focusMarker_;
        private String focusRange_;
        private Fps fps_;
        private FrameLine frameLine_;
        private CinemaProCommon.OnOff gridLine_;
        private boolean hasAudioLevel;
        private boolean hasCameraKey;
        private boolean hasDestinationToSave;
        private boolean hasDisp;
        private boolean hasFocusMarker;
        private boolean hasFocusRange;
        private boolean hasFps;
        private boolean hasFrameLine;
        private boolean hasGridLine;
        private boolean hasHdrQuality;
        private boolean hasHistogram;
        private boolean hasHorizontalLevelMeter;
        private boolean hasIris;
        private boolean hasIso;
        private boolean hasLens;
        private boolean hasLook;
        private boolean hasMeteredManual;
        private boolean hasMic;
        private boolean hasPeaking;
        private boolean hasPeakingColor;
        private boolean hasRecordButtonPosition;
        private boolean hasRemainingMemory;
        private boolean hasShutterSpeed;
        private boolean hasTalkback;
        private boolean hasTemperature;
        private boolean hasTips;
        private boolean hasVideoSize;
        private boolean hasVideoStabilizer;
        private boolean hasVolumeKey;
        private boolean hasWhiteBalance;
        private boolean hasWhiteBalanceAb;
        private boolean hasWhiteBalanceGm;
        private boolean hasWhiteBalanceMode;
        private boolean hasWindNoiseReduction;
        private HdrQuality hdrQuality_;
        private CinemaProCommon.OnOff histogram_;
        private CinemaProCommon.OnOff horizontalLevelMeter_;
        private Iris iris_;
        private Iso iso_;
        private Lens lens_;
        private Look look_;
        private int memoizedSerializedSize;
        private CinemaProCommon.OnOff meteredManual_;
        private Mic mic_;
        private PeakingColor peakingColor_;
        private CinemaProCommon.OnOff peaking_;
        private RecordButtonPosition recordButtonPosition_;
        private RemainingMemory remainingMemory_;
        private ShutterSpeed shutterSpeed_;
        private CinemaProCommon.OnOff talkback_;
        private int temperature_;
        private String tips_;
        private VideoSize videoSize_;
        private CinemaProCommon.OnOff videoStabilizer_;
        private VolumeKey volumeKey_;
        private String whiteBalanceAb_;
        private String whiteBalanceGm_;
        private WhiteBalanceMode whiteBalanceMode_;
        private WhiteBalance whiteBalance_;
        private String windNoiseReduction_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaProSetting() {
            this.focusRange_ = "";
            this.windNoiseReduction_ = "";
            this.tips_ = "";
            this.temperature_ = 0;
            this.whiteBalanceAb_ = "";
            this.whiteBalanceGm_ = "";
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaProSetting(boolean z) {
            this.focusRange_ = "";
            this.windNoiseReduction_ = "";
            this.tips_ = "";
            this.temperature_ = 0;
            this.whiteBalanceAb_ = "";
            this.whiteBalanceGm_ = "";
            this.memoizedSerializedSize = -1;
        }

        public static CinemaProSetting getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaProSetting getDefaultInstanceForType() {
            return defaultInstance;
        }

        public enum AudioLevel implements Internal.EnumLite {
            LEVEL_0(0, 0),
            LEVEL_1(1, 1),
            LEVEL_2(2, 2),
            LEVEL_3(3, 3),
            LEVEL_4(4, 4),
            LEVEL_5(5, 5),
            LEVEL_6(6, 6),
            LEVEL_7(7, 7),
            LEVEL_8(8, 8),
            LEVEL_9(9, 9),
            LEVEL_10(10, 10);

            private static Internal.EnumLiteMap<AudioLevel> internalValueMap = new Internal.EnumLiteMap<AudioLevel>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProSetting.AudioLevel.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public AudioLevel findValueByNumber(int i) {
                    return AudioLevel.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static AudioLevel valueOf(int i) {
                switch (i) {
                    case 0:
                        return LEVEL_0;
                    case 1:
                        return LEVEL_1;
                    case 2:
                        return LEVEL_2;
                    case 3:
                        return LEVEL_3;
                    case 4:
                        return LEVEL_4;
                    case 5:
                        return LEVEL_5;
                    case 6:
                        return LEVEL_6;
                    case 7:
                        return LEVEL_7;
                    case 8:
                        return LEVEL_8;
                    case 9:
                        return LEVEL_9;
                    case 10:
                        return LEVEL_10;
                    default:
                        return null;
                }
            }

            public static Internal.EnumLiteMap<AudioLevel> internalGetValueMap() {
                return internalValueMap;
            }

            AudioLevel(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum DestinationToSave implements Internal.EnumLite {
            EMMC(0, 0),
            SDCARD(1, 1);

            private static Internal.EnumLiteMap<DestinationToSave> internalValueMap = new Internal.EnumLiteMap<DestinationToSave>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProSetting.DestinationToSave.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public DestinationToSave findValueByNumber(int i) {
                    return DestinationToSave.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static DestinationToSave valueOf(int i) {
                if (i == 0) {
                    return EMMC;
                }
                if (i != 1) {
                    return null;
                }
                return SDCARD;
            }

            public static Internal.EnumLiteMap<DestinationToSave> internalGetValueMap() {
                return internalValueMap;
            }

            DestinationToSave(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum FrameLine implements Internal.EnumLite {
            _2_39_1(0, 0),
            _2_00_1(1, 1),
            _16_9(2, 2),
            _4_3(3, 3),
            FRAMELINE_OFF(4, 4);

            private static Internal.EnumLiteMap<FrameLine> internalValueMap = new Internal.EnumLiteMap<FrameLine>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProSetting.FrameLine.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public FrameLine findValueByNumber(int i) {
                    return FrameLine.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static FrameLine valueOf(int i) {
                if (i == 0) {
                    return _2_39_1;
                }
                if (i == 1) {
                    return _2_00_1;
                }
                if (i == 2) {
                    return _16_9;
                }
                if (i == 3) {
                    return _4_3;
                }
                if (i != 4) {
                    return null;
                }
                return FRAMELINE_OFF;
            }

            public static Internal.EnumLiteMap<FrameLine> internalGetValueMap() {
                return internalValueMap;
            }

            FrameLine(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum Fps implements Internal.EnumLite {
            FPS_24(0, 0),
            FPS_25(1, 1),
            FPS_30(2, 2),
            FPS_60(3, 3),
            FPS_120(4, 4);

            private static Internal.EnumLiteMap<Fps> internalValueMap = new Internal.EnumLiteMap<Fps>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProSetting.Fps.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public Fps findValueByNumber(int i) {
                    return Fps.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static Fps valueOf(int i) {
                if (i == 0) {
                    return FPS_24;
                }
                if (i == 1) {
                    return FPS_25;
                }
                if (i == 2) {
                    return FPS_30;
                }
                if (i == 3) {
                    return FPS_60;
                }
                if (i != 4) {
                    return null;
                }
                return FPS_120;
            }

            public static Internal.EnumLiteMap<Fps> internalGetValueMap() {
                return internalValueMap;
            }

            Fps(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum Iso implements Internal.EnumLite {
            ISO_AUTO(0, 0),
            ISO_25(1, 1),
            ISO_32(2, 2),
            ISO_40(3, 3),
            ISO_50(4, 4),
            ISO_64(5, 5),
            ISO_80(6, 6),
            ISO_100(7, 7),
            ISO_125(8, 8),
            ISO_160(9, 9),
            ISO_200(10, 10),
            ISO_250(11, 11),
            ISO_320(12, 12),
            ISO_400(13, 13),
            ISO_500(14, 14),
            ISO_640(15, 15),
            ISO_800(16, 16),
            ISO_1000(17, 17),
            ISO_1250(18, 18),
            ISO_1600(19, 19),
            ISO_2000(20, 20),
            ISO_2500(21, 21),
            ISO_3200(22, 22);

            private static Internal.EnumLiteMap<Iso> internalValueMap = new Internal.EnumLiteMap<Iso>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProSetting.Iso.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public Iso findValueByNumber(int i) {
                    return Iso.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static Iso valueOf(int i) {
                switch (i) {
                    case 0:
                        return ISO_AUTO;
                    case 1:
                        return ISO_25;
                    case 2:
                        return ISO_32;
                    case 3:
                        return ISO_40;
                    case 4:
                        return ISO_50;
                    case 5:
                        return ISO_64;
                    case 6:
                        return ISO_80;
                    case 7:
                        return ISO_100;
                    case 8:
                        return ISO_125;
                    case 9:
                        return ISO_160;
                    case 10:
                        return ISO_200;
                    case 11:
                        return ISO_250;
                    case 12:
                        return ISO_320;
                    case 13:
                        return ISO_400;
                    case 14:
                        return ISO_500;
                    case 15:
                        return ISO_640;
                    case 16:
                        return ISO_800;
                    case 17:
                        return ISO_1000;
                    case 18:
                        return ISO_1250;
                    case 19:
                        return ISO_1600;
                    case 20:
                        return ISO_2000;
                    case 21:
                        return ISO_2500;
                    case 22:
                        return ISO_3200;
                    default:
                        return null;
                }
            }

            public static Internal.EnumLiteMap<Iso> internalGetValueMap() {
                return internalValueMap;
            }

            Iso(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum Lens implements Internal.EnumLite {
            LENS_1(0, 0),
            LENS_2(1, 1),
            LENS_3(2, 2),
            LENS_4(3, 3),
            LENS_WIDE(4, 4),
            LENS_TELE(5, 5),
            LENS_ULTRA_WIDE(6, 6),
            LENS_TELE_PERI(7, 7);

            private static Internal.EnumLiteMap<Lens> internalValueMap = new Internal.EnumLiteMap<Lens>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProSetting.Lens.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public Lens findValueByNumber(int i) {
                    return Lens.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static Lens valueOf(int i) {
                switch (i) {
                    case 0:
                        return LENS_1;
                    case 1:
                        return LENS_2;
                    case 2:
                        return LENS_3;
                    case 3:
                        return LENS_4;
                    case 4:
                        return LENS_WIDE;
                    case 5:
                        return LENS_TELE;
                    case 6:
                        return LENS_ULTRA_WIDE;
                    case 7:
                        return LENS_TELE_PERI;
                    default:
                        return null;
                }
            }

            public static Internal.EnumLiteMap<Lens> internalGetValueMap() {
                return internalValueMap;
            }

            Lens(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum Look implements Internal.EnumLite {
            LOOK_01(0, 0),
            LOOK_02(1, 1),
            LOOK_03(2, 2),
            LOOK_04(3, 3),
            LOOK_05(4, 4),
            LOOK_06(5, 5),
            LOOK_07(6, 6),
            LOOK_08(7, 7),
            LOOK_OFF(8, 8);

            private static Internal.EnumLiteMap<Look> internalValueMap = new Internal.EnumLiteMap<Look>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProSetting.Look.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public Look findValueByNumber(int i) {
                    return Look.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static Look valueOf(int i) {
                switch (i) {
                    case 0:
                        return LOOK_01;
                    case 1:
                        return LOOK_02;
                    case 2:
                        return LOOK_03;
                    case 3:
                        return LOOK_04;
                    case 4:
                        return LOOK_05;
                    case 5:
                        return LOOK_06;
                    case 6:
                        return LOOK_07;
                    case 7:
                        return LOOK_08;
                    case 8:
                        return LOOK_OFF;
                    default:
                        return null;
                }
            }

            public static Internal.EnumLiteMap<Look> internalGetValueMap() {
                return internalValueMap;
            }

            Look(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum Mic implements Internal.EnumLite {
            INTERNAL(0, 0),
            EXTERNAL(1, 1),
            INTERNAL_LR(2, 2),
            INTERNAL_REAR(3, 3);

            private static Internal.EnumLiteMap<Mic> internalValueMap = new Internal.EnumLiteMap<Mic>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProSetting.Mic.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public Mic findValueByNumber(int i) {
                    return Mic.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static Mic valueOf(int i) {
                if (i == 0) {
                    return INTERNAL;
                }
                if (i == 1) {
                    return EXTERNAL;
                }
                if (i == 2) {
                    return INTERNAL_LR;
                }
                if (i != 3) {
                    return null;
                }
                return INTERNAL_REAR;
            }

            public static Internal.EnumLiteMap<Mic> internalGetValueMap() {
                return internalValueMap;
            }

            Mic(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum VideoSize implements Internal.EnumLite {
            _3840_1644(0, 0),
            _2520_1080(1, 1);

            private static Internal.EnumLiteMap<VideoSize> internalValueMap = new Internal.EnumLiteMap<VideoSize>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProSetting.VideoSize.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public VideoSize findValueByNumber(int i) {
                    return VideoSize.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static VideoSize valueOf(int i) {
                if (i == 0) {
                    return _3840_1644;
                }
                if (i != 1) {
                    return null;
                }
                return _2520_1080;
            }

            public static Internal.EnumLiteMap<VideoSize> internalGetValueMap() {
                return internalValueMap;
            }

            VideoSize(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum RemainingMemory implements Internal.EnumLite {
            FILE_SIZE(0, 0),
            REMAIN_TIME(1, 1);

            private static Internal.EnumLiteMap<RemainingMemory> internalValueMap = new Internal.EnumLiteMap<RemainingMemory>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProSetting.RemainingMemory.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public RemainingMemory findValueByNumber(int i) {
                    return RemainingMemory.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static RemainingMemory valueOf(int i) {
                if (i == 0) {
                    return FILE_SIZE;
                }
                if (i != 1) {
                    return null;
                }
                return REMAIN_TIME;
            }

            public static Internal.EnumLiteMap<RemainingMemory> internalGetValueMap() {
                return internalValueMap;
            }

            RemainingMemory(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum ShutterSpeed implements Internal.EnumLite {
            SHUTTERSPEED_AUTO(0, 0),
            D360_0(1, 1),
            D300_0(2, 2),
            D225_0(3, 3),
            D180_0(4, 4),
            D172_8(5, 5),
            D150_0(6, 6),
            D144_0(7, 7),
            D112_5(8, 8),
            D90_0(9, 9),
            D72_0(10, 10),
            D56_3(11, 11),
            D45_0(12, 12),
            D36_0(13, 13),
            D28_1(14, 14),
            D22_5(15, 15),
            D18_0(16, 16),
            D14_1(17, 17),
            D11_2(18, 18),
            D9_0(19, 19),
            D7_2(20, 20),
            D5_6(21, 21),
            D4_5(22, 22),
            D3_6(23, 23),
            D2_8(24, 24),
            D2_3(25, 25),
            D1_8(26, 26),
            D1_4(27, 27);

            private static Internal.EnumLiteMap<ShutterSpeed> internalValueMap = new Internal.EnumLiteMap<ShutterSpeed>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProSetting.ShutterSpeed.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public ShutterSpeed findValueByNumber(int i) {
                    return ShutterSpeed.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static ShutterSpeed valueOf(int i) {
                switch (i) {
                    case 0:
                        return SHUTTERSPEED_AUTO;
                    case 1:
                        return D360_0;
                    case 2:
                        return D300_0;
                    case 3:
                        return D225_0;
                    case 4:
                        return D180_0;
                    case 5:
                        return D172_8;
                    case 6:
                        return D150_0;
                    case 7:
                        return D144_0;
                    case 8:
                        return D112_5;
                    case 9:
                        return D90_0;
                    case 10:
                        return D72_0;
                    case 11:
                        return D56_3;
                    case 12:
                        return D45_0;
                    case 13:
                        return D36_0;
                    case 14:
                        return D28_1;
                    case 15:
                        return D22_5;
                    case 16:
                        return D18_0;
                    case 17:
                        return D14_1;
                    case 18:
                        return D11_2;
                    case 19:
                        return D9_0;
                    case 20:
                        return D7_2;
                    case 21:
                        return D5_6;
                    case 22:
                        return D4_5;
                    case 23:
                        return D3_6;
                    case 24:
                        return D2_8;
                    case 25:
                        return D2_3;
                    case 26:
                        return D1_8;
                    case 27:
                        return D1_4;
                    default:
                        return null;
                }
            }

            public static Internal.EnumLiteMap<ShutterSpeed> internalGetValueMap() {
                return internalValueMap;
            }

            ShutterSpeed(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum WhiteBalance implements Internal.EnumLite {
            CUSTOM(0, 0),
            WHITEBALANCE_AUTO(1, 1),
            INCANDESCENT(2, 2),
            FLUORESCENT(3, 3),
            DAYLIGHT(4, 4),
            CLOUDY_DAYLIGHT(5, 5),
            SHADE(6, 6),
            TEMP_1(7, 7),
            TEMP_2(8, 8),
            TEMP_3(9, 9);

            private static Internal.EnumLiteMap<WhiteBalance> internalValueMap = new Internal.EnumLiteMap<WhiteBalance>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProSetting.WhiteBalance.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public WhiteBalance findValueByNumber(int i) {
                    return WhiteBalance.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static WhiteBalance valueOf(int i) {
                switch (i) {
                    case 0:
                        return CUSTOM;
                    case 1:
                        return WHITEBALANCE_AUTO;
                    case 2:
                        return INCANDESCENT;
                    case 3:
                        return FLUORESCENT;
                    case 4:
                        return DAYLIGHT;
                    case 5:
                        return CLOUDY_DAYLIGHT;
                    case 6:
                        return SHADE;
                    case 7:
                        return TEMP_1;
                    case 8:
                        return TEMP_2;
                    case 9:
                        return TEMP_3;
                    default:
                        return null;
                }
            }

            public static Internal.EnumLiteMap<WhiteBalance> internalGetValueMap() {
                return internalValueMap;
            }

            WhiteBalance(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum VolumeKey implements Internal.EnumLite {
            VOLUMEKEY_RECORDING(0, 0),
            VOLUMEKEY_VOLUME(1, 1),
            VOLUMEKEY_OFF(2, 2),
            VOLUMEKEY_FOCUS(3, 3);

            private static Internal.EnumLiteMap<VolumeKey> internalValueMap = new Internal.EnumLiteMap<VolumeKey>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProSetting.VolumeKey.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public VolumeKey findValueByNumber(int i) {
                    return VolumeKey.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static VolumeKey valueOf(int i) {
                if (i == 0) {
                    return VOLUMEKEY_RECORDING;
                }
                if (i == 1) {
                    return VOLUMEKEY_VOLUME;
                }
                if (i == 2) {
                    return VOLUMEKEY_OFF;
                }
                if (i != 3) {
                    return null;
                }
                return VOLUMEKEY_FOCUS;
            }

            public static Internal.EnumLiteMap<VolumeKey> internalGetValueMap() {
                return internalValueMap;
            }

            VolumeKey(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum CameraKey implements Internal.EnumLite {
            CAMERAKEY_RECORDING(0, 0),
            CAMERAKEY_GRAB(1, 1),
            CAMERAKEY_OFF(2, 2);

            private static Internal.EnumLiteMap<CameraKey> internalValueMap = new Internal.EnumLiteMap<CameraKey>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProSetting.CameraKey.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public CameraKey findValueByNumber(int i) {
                    return CameraKey.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static CameraKey valueOf(int i) {
                if (i == 0) {
                    return CAMERAKEY_RECORDING;
                }
                if (i == 1) {
                    return CAMERAKEY_GRAB;
                }
                if (i != 2) {
                    return null;
                }
                return CAMERAKEY_OFF;
            }

            public static Internal.EnumLiteMap<CameraKey> internalGetValueMap() {
                return internalValueMap;
            }

            CameraKey(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum RecordButtonPosition implements Internal.EnumLite {
            LOWER(0, 0),
            UPPER(1, 1);

            private static Internal.EnumLiteMap<RecordButtonPosition> internalValueMap = new Internal.EnumLiteMap<RecordButtonPosition>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProSetting.RecordButtonPosition.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public RecordButtonPosition findValueByNumber(int i) {
                    return RecordButtonPosition.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static RecordButtonPosition valueOf(int i) {
                if (i == 0) {
                    return LOWER;
                }
                if (i != 1) {
                    return null;
                }
                return UPPER;
            }

            public static Internal.EnumLiteMap<RecordButtonPosition> internalGetValueMap() {
                return internalValueMap;
            }

            RecordButtonPosition(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum Iris implements Internal.EnumLite {
            F_1_6(0, 0),
            F_1_7(1, 1),
            F_2_0(2, 2),
            F_2_2(3, 3),
            F_2_3(4, 4),
            F_2_4(5, 5),
            F_2_8(6, 6),
            F_4_0(7, 7),
            F_1_9(8, 8),
            F_2_5(9, 9),
            F_2_6(10, 10),
            F_2_7(11, 11);

            private static Internal.EnumLiteMap<Iris> internalValueMap = new Internal.EnumLiteMap<Iris>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProSetting.Iris.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public Iris findValueByNumber(int i) {
                    return Iris.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static Iris valueOf(int i) {
                switch (i) {
                    case 0:
                        return F_1_6;
                    case 1:
                        return F_1_7;
                    case 2:
                        return F_2_0;
                    case 3:
                        return F_2_2;
                    case 4:
                        return F_2_3;
                    case 5:
                        return F_2_4;
                    case 6:
                        return F_2_8;
                    case 7:
                        return F_4_0;
                    case 8:
                        return F_1_9;
                    case 9:
                        return F_2_5;
                    case 10:
                        return F_2_6;
                    case 11:
                        return F_2_7;
                    default:
                        return null;
                }
            }

            public static Internal.EnumLiteMap<Iris> internalGetValueMap() {
                return internalValueMap;
            }

            Iris(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum HdrQuality implements Internal.EnumLite {
            HIGH(0, 0),
            STANDARD(1, 1);

            private static Internal.EnumLiteMap<HdrQuality> internalValueMap = new Internal.EnumLiteMap<HdrQuality>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProSetting.HdrQuality.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public HdrQuality findValueByNumber(int i) {
                    return HdrQuality.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static HdrQuality valueOf(int i) {
                if (i == 0) {
                    return HIGH;
                }
                if (i != 1) {
                    return null;
                }
                return STANDARD;
            }

            public static Internal.EnumLiteMap<HdrQuality> internalGetValueMap() {
                return internalValueMap;
            }

            HdrQuality(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum WhiteBalanceMode implements Internal.EnumLite {
            PRESET(0, 0),
            TEMPERATURE(1, 1);

            private static Internal.EnumLiteMap<WhiteBalanceMode> internalValueMap = new Internal.EnumLiteMap<WhiteBalanceMode>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProSetting.WhiteBalanceMode.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public WhiteBalanceMode findValueByNumber(int i) {
                    return WhiteBalanceMode.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static WhiteBalanceMode valueOf(int i) {
                if (i == 0) {
                    return PRESET;
                }
                if (i != 1) {
                    return null;
                }
                return TEMPERATURE;
            }

            public static Internal.EnumLiteMap<WhiteBalanceMode> internalGetValueMap() {
                return internalValueMap;
            }

            WhiteBalanceMode(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum PeakingColor implements Internal.EnumLite {
            WHITE(0, 0),
            RED(1, 1),
            YELLOW(2, 2),
            BLUE(3, 3);

            private static Internal.EnumLiteMap<PeakingColor> internalValueMap = new Internal.EnumLiteMap<PeakingColor>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProSetting.PeakingColor.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public PeakingColor findValueByNumber(int i) {
                    return PeakingColor.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static PeakingColor valueOf(int i) {
                if (i == 0) {
                    return WHITE;
                }
                if (i == 1) {
                    return RED;
                }
                if (i == 2) {
                    return YELLOW;
                }
                if (i != 3) {
                    return null;
                }
                return BLUE;
            }

            public static Internal.EnumLiteMap<PeakingColor> internalGetValueMap() {
                return internalValueMap;
            }

            PeakingColor(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public boolean hasAudioLevel() {
            return this.hasAudioLevel;
        }

        public AudioLevel getAudioLevel() {
            return this.audioLevel_;
        }

        public boolean hasFrameLine() {
            return this.hasFrameLine;
        }

        public FrameLine getFrameLine() {
            return this.frameLine_;
        }

        public boolean hasFocusMarker() {
            return this.hasFocusMarker;
        }

        public CinemaProCommon.OnOff getFocusMarker() {
            return this.focusMarker_;
        }

        public boolean hasFocusRange() {
            return this.hasFocusRange;
        }

        public String getFocusRange() {
            return this.focusRange_;
        }

        public boolean hasFps() {
            return this.hasFps;
        }

        public Fps getFps() {
            return this.fps_;
        }

        public boolean hasGridLine() {
            return this.hasGridLine;
        }

        public CinemaProCommon.OnOff getGridLine() {
            return this.gridLine_;
        }

        public boolean hasHorizontalLevelMeter() {
            return this.hasHorizontalLevelMeter;
        }

        public CinemaProCommon.OnOff getHorizontalLevelMeter() {
            return this.horizontalLevelMeter_;
        }

        public boolean hasIso() {
            return this.hasIso;
        }

        public Iso getIso() {
            return this.iso_;
        }

        public boolean hasLens() {
            return this.hasLens;
        }

        public Lens getLens() {
            return this.lens_;
        }

        public boolean hasLook() {
            return this.hasLook;
        }

        public Look getLook() {
            return this.look_;
        }

        public boolean hasMeteredManual() {
            return this.hasMeteredManual;
        }

        public CinemaProCommon.OnOff getMeteredManual() {
            return this.meteredManual_;
        }

        public boolean hasVideoSize() {
            return this.hasVideoSize;
        }

        public VideoSize getVideoSize() {
            return this.videoSize_;
        }

        public boolean hasShutterSpeed() {
            return this.hasShutterSpeed;
        }

        public ShutterSpeed getShutterSpeed() {
            return this.shutterSpeed_;
        }

        public boolean hasVideoStabilizer() {
            return this.hasVideoStabilizer;
        }

        public CinemaProCommon.OnOff getVideoStabilizer() {
            return this.videoStabilizer_;
        }

        public boolean hasWhiteBalance() {
            return this.hasWhiteBalance;
        }

        public WhiteBalance getWhiteBalance() {
            return this.whiteBalance_;
        }

        public boolean hasWindNoiseReduction() {
            return this.hasWindNoiseReduction;
        }

        public String getWindNoiseReduction() {
            return this.windNoiseReduction_;
        }

        public boolean hasCameraKey() {
            return this.hasCameraKey;
        }

        public CameraKey getCameraKey() {
            return this.cameraKey_;
        }

        public boolean hasRecordButtonPosition() {
            return this.hasRecordButtonPosition;
        }

        public RecordButtonPosition getRecordButtonPosition() {
            return this.recordButtonPosition_;
        }

        public boolean hasVolumeKey() {
            return this.hasVolumeKey;
        }

        public VolumeKey getVolumeKey() {
            return this.volumeKey_;
        }

        public boolean hasDestinationToSave() {
            return this.hasDestinationToSave;
        }

        public DestinationToSave getDestinationToSave() {
            return this.destinationToSave_;
        }

        public boolean hasMic() {
            return this.hasMic;
        }

        public Mic getMic() {
            return this.mic_;
        }

        public boolean hasRemainingMemory() {
            return this.hasRemainingMemory;
        }

        public RemainingMemory getRemainingMemory() {
            return this.remainingMemory_;
        }

        public boolean hasIris() {
            return this.hasIris;
        }

        public Iris getIris() {
            return this.iris_;
        }

        public boolean hasTips() {
            return this.hasTips;
        }

        public String getTips() {
            return this.tips_;
        }

        public boolean hasHdrQuality() {
            return this.hasHdrQuality;
        }

        public HdrQuality getHdrQuality() {
            return this.hdrQuality_;
        }

        public boolean hasTemperature() {
            return this.hasTemperature;
        }

        public int getTemperature() {
            return this.temperature_;
        }

        public boolean hasWhiteBalanceMode() {
            return this.hasWhiteBalanceMode;
        }

        public WhiteBalanceMode getWhiteBalanceMode() {
            return this.whiteBalanceMode_;
        }

        public boolean hasWhiteBalanceAb() {
            return this.hasWhiteBalanceAb;
        }

        public String getWhiteBalanceAb() {
            return this.whiteBalanceAb_;
        }

        public boolean hasWhiteBalanceGm() {
            return this.hasWhiteBalanceGm;
        }

        public String getWhiteBalanceGm() {
            return this.whiteBalanceGm_;
        }

        public boolean hasPeaking() {
            return this.hasPeaking;
        }

        public CinemaProCommon.OnOff getPeaking() {
            return this.peaking_;
        }

        public boolean hasPeakingColor() {
            return this.hasPeakingColor;
        }

        public PeakingColor getPeakingColor() {
            return this.peakingColor_;
        }

        public boolean hasTalkback() {
            return this.hasTalkback;
        }

        public CinemaProCommon.OnOff getTalkback() {
            return this.talkback_;
        }

        public boolean hasHistogram() {
            return this.hasHistogram;
        }

        public CinemaProCommon.OnOff getHistogram() {
            return this.histogram_;
        }

        public boolean hasDisp() {
            return this.hasDisp;
        }

        public CinemaProCommon.OnOff getDisp() {
            return this.disp_;
        }

        private void initFields() {
            this.audioLevel_ = AudioLevel.LEVEL_0;
            this.frameLine_ = FrameLine._2_39_1;
            this.focusMarker_ = CinemaProCommon.OnOff.ON;
            this.fps_ = Fps.FPS_24;
            this.gridLine_ = CinemaProCommon.OnOff.ON;
            this.horizontalLevelMeter_ = CinemaProCommon.OnOff.ON;
            this.iso_ = Iso.ISO_AUTO;
            this.lens_ = Lens.LENS_1;
            this.look_ = Look.LOOK_01;
            this.meteredManual_ = CinemaProCommon.OnOff.ON;
            this.videoSize_ = VideoSize._3840_1644;
            this.shutterSpeed_ = ShutterSpeed.SHUTTERSPEED_AUTO;
            this.videoStabilizer_ = CinemaProCommon.OnOff.ON;
            this.whiteBalance_ = WhiteBalance.CUSTOM;
            this.cameraKey_ = CameraKey.CAMERAKEY_RECORDING;
            this.recordButtonPosition_ = RecordButtonPosition.LOWER;
            this.volumeKey_ = VolumeKey.VOLUMEKEY_RECORDING;
            this.destinationToSave_ = DestinationToSave.EMMC;
            this.mic_ = Mic.INTERNAL;
            this.remainingMemory_ = RemainingMemory.FILE_SIZE;
            this.iris_ = Iris.F_1_6;
            this.hdrQuality_ = HdrQuality.HIGH;
            this.whiteBalanceMode_ = WhiteBalanceMode.PRESET;
            this.peaking_ = CinemaProCommon.OnOff.ON;
            this.peakingColor_ = PeakingColor.WHITE;
            this.talkback_ = CinemaProCommon.OnOff.ON;
            this.histogram_ = CinemaProCommon.OnOff.ON;
            this.disp_ = CinemaProCommon.OnOff.ON;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasAudioLevel()) {
                codedOutputStream.writeEnum(1, getAudioLevel().getNumber());
            }
            if (hasFrameLine()) {
                codedOutputStream.writeEnum(2, getFrameLine().getNumber());
            }
            if (hasFocusMarker()) {
                codedOutputStream.writeEnum(3, getFocusMarker().getNumber());
            }
            if (hasFocusRange()) {
                codedOutputStream.writeString(4, getFocusRange());
            }
            if (hasFps()) {
                codedOutputStream.writeEnum(5, getFps().getNumber());
            }
            if (hasGridLine()) {
                codedOutputStream.writeEnum(6, getGridLine().getNumber());
            }
            if (hasHorizontalLevelMeter()) {
                codedOutputStream.writeEnum(7, getHorizontalLevelMeter().getNumber());
            }
            if (hasIso()) {
                codedOutputStream.writeEnum(8, getIso().getNumber());
            }
            if (hasLens()) {
                codedOutputStream.writeEnum(9, getLens().getNumber());
            }
            if (hasLook()) {
                codedOutputStream.writeEnum(10, getLook().getNumber());
            }
            if (hasMeteredManual()) {
                codedOutputStream.writeEnum(11, getMeteredManual().getNumber());
            }
            if (hasVideoSize()) {
                codedOutputStream.writeEnum(12, getVideoSize().getNumber());
            }
            if (hasShutterSpeed()) {
                codedOutputStream.writeEnum(13, getShutterSpeed().getNumber());
            }
            if (hasVideoStabilizer()) {
                codedOutputStream.writeEnum(14, getVideoStabilizer().getNumber());
            }
            if (hasWhiteBalance()) {
                codedOutputStream.writeEnum(15, getWhiteBalance().getNumber());
            }
            if (hasWindNoiseReduction()) {
                codedOutputStream.writeString(16, getWindNoiseReduction());
            }
            if (hasCameraKey()) {
                codedOutputStream.writeEnum(17, getCameraKey().getNumber());
            }
            if (hasRecordButtonPosition()) {
                codedOutputStream.writeEnum(18, getRecordButtonPosition().getNumber());
            }
            if (hasVolumeKey()) {
                codedOutputStream.writeEnum(19, getVolumeKey().getNumber());
            }
            if (hasDestinationToSave()) {
                codedOutputStream.writeEnum(20, getDestinationToSave().getNumber());
            }
            if (hasMic()) {
                codedOutputStream.writeEnum(21, getMic().getNumber());
            }
            if (hasRemainingMemory()) {
                codedOutputStream.writeEnum(22, getRemainingMemory().getNumber());
            }
            if (hasIris()) {
                codedOutputStream.writeEnum(23, getIris().getNumber());
            }
            if (hasTips()) {
                codedOutputStream.writeString(24, getTips());
            }
            if (hasHdrQuality()) {
                codedOutputStream.writeEnum(25, getHdrQuality().getNumber());
            }
            if (hasTemperature()) {
                codedOutputStream.writeUInt32(26, getTemperature());
            }
            if (hasWhiteBalanceMode()) {
                codedOutputStream.writeEnum(27, getWhiteBalanceMode().getNumber());
            }
            if (hasWhiteBalanceAb()) {
                codedOutputStream.writeString(28, getWhiteBalanceAb());
            }
            if (hasWhiteBalanceGm()) {
                codedOutputStream.writeString(29, getWhiteBalanceGm());
            }
            if (hasPeaking()) {
                codedOutputStream.writeEnum(30, getPeaking().getNumber());
            }
            if (hasPeakingColor()) {
                codedOutputStream.writeEnum(31, getPeakingColor().getNumber());
            }
            if (hasTalkback()) {
                codedOutputStream.writeEnum(32, getTalkback().getNumber());
            }
            if (hasHistogram()) {
                codedOutputStream.writeEnum(33, getHistogram().getNumber());
            }
            if (hasDisp()) {
                codedOutputStream.writeEnum(34, getDisp().getNumber());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasAudioLevel() ? CodedOutputStream.computeEnumSize(1, getAudioLevel().getNumber()) : 0;
            if (hasFrameLine()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(2, getFrameLine().getNumber());
            }
            if (hasFocusMarker()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(3, getFocusMarker().getNumber());
            }
            if (hasFocusRange()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(4, getFocusRange());
            }
            if (hasFps()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(5, getFps().getNumber());
            }
            if (hasGridLine()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(6, getGridLine().getNumber());
            }
            if (hasHorizontalLevelMeter()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(7, getHorizontalLevelMeter().getNumber());
            }
            if (hasIso()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(8, getIso().getNumber());
            }
            if (hasLens()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(9, getLens().getNumber());
            }
            if (hasLook()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(10, getLook().getNumber());
            }
            if (hasMeteredManual()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(11, getMeteredManual().getNumber());
            }
            if (hasVideoSize()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(12, getVideoSize().getNumber());
            }
            if (hasShutterSpeed()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(13, getShutterSpeed().getNumber());
            }
            if (hasVideoStabilizer()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(14, getVideoStabilizer().getNumber());
            }
            if (hasWhiteBalance()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(15, getWhiteBalance().getNumber());
            }
            if (hasWindNoiseReduction()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(16, getWindNoiseReduction());
            }
            if (hasCameraKey()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(17, getCameraKey().getNumber());
            }
            if (hasRecordButtonPosition()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(18, getRecordButtonPosition().getNumber());
            }
            if (hasVolumeKey()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(19, getVolumeKey().getNumber());
            }
            if (hasDestinationToSave()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(20, getDestinationToSave().getNumber());
            }
            if (hasMic()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(21, getMic().getNumber());
            }
            if (hasRemainingMemory()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(22, getRemainingMemory().getNumber());
            }
            if (hasIris()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(23, getIris().getNumber());
            }
            if (hasTips()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(24, getTips());
            }
            if (hasHdrQuality()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(25, getHdrQuality().getNumber());
            }
            if (hasTemperature()) {
                iComputeEnumSize += CodedOutputStream.computeUInt32Size(26, getTemperature());
            }
            if (hasWhiteBalanceMode()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(27, getWhiteBalanceMode().getNumber());
            }
            if (hasWhiteBalanceAb()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(28, getWhiteBalanceAb());
            }
            if (hasWhiteBalanceGm()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(29, getWhiteBalanceGm());
            }
            if (hasPeaking()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(30, getPeaking().getNumber());
            }
            if (hasPeakingColor()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(31, getPeakingColor().getNumber());
            }
            if (hasTalkback()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(32, getTalkback().getNumber());
            }
            if (hasHistogram()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(33, getHistogram().getNumber());
            }
            if (hasDisp()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(34, getDisp().getNumber());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProSetting parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProSetting parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProSetting parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProSetting parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProSetting parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProSetting parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaProSetting parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaProSetting parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProSetting parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaProSetting parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaProSetting cinemaProSetting) {
            return newBuilder().mergeFrom(cinemaProSetting);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaProSetting, Builder> {
            private CinemaProSetting result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaProSetting();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaProSetting internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaProSetting();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProSetting getDefaultInstanceForType() {
                return CinemaProSetting.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProSetting build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaProSetting buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProSetting buildPartial() {
                CinemaProSetting cinemaProSetting = this.result;
                if (cinemaProSetting == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaProSetting;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaProSetting cinemaProSetting) {
                if (cinemaProSetting == CinemaProSetting.getDefaultInstance()) {
                    return this;
                }
                if (cinemaProSetting.hasAudioLevel()) {
                    setAudioLevel(cinemaProSetting.getAudioLevel());
                }
                if (cinemaProSetting.hasFrameLine()) {
                    setFrameLine(cinemaProSetting.getFrameLine());
                }
                if (cinemaProSetting.hasFocusMarker()) {
                    setFocusMarker(cinemaProSetting.getFocusMarker());
                }
                if (cinemaProSetting.hasFocusRange()) {
                    setFocusRange(cinemaProSetting.getFocusRange());
                }
                if (cinemaProSetting.hasFps()) {
                    setFps(cinemaProSetting.getFps());
                }
                if (cinemaProSetting.hasGridLine()) {
                    setGridLine(cinemaProSetting.getGridLine());
                }
                if (cinemaProSetting.hasHorizontalLevelMeter()) {
                    setHorizontalLevelMeter(cinemaProSetting.getHorizontalLevelMeter());
                }
                if (cinemaProSetting.hasIso()) {
                    setIso(cinemaProSetting.getIso());
                }
                if (cinemaProSetting.hasLens()) {
                    setLens(cinemaProSetting.getLens());
                }
                if (cinemaProSetting.hasLook()) {
                    setLook(cinemaProSetting.getLook());
                }
                if (cinemaProSetting.hasMeteredManual()) {
                    setMeteredManual(cinemaProSetting.getMeteredManual());
                }
                if (cinemaProSetting.hasVideoSize()) {
                    setVideoSize(cinemaProSetting.getVideoSize());
                }
                if (cinemaProSetting.hasShutterSpeed()) {
                    setShutterSpeed(cinemaProSetting.getShutterSpeed());
                }
                if (cinemaProSetting.hasVideoStabilizer()) {
                    setVideoStabilizer(cinemaProSetting.getVideoStabilizer());
                }
                if (cinemaProSetting.hasWhiteBalance()) {
                    setWhiteBalance(cinemaProSetting.getWhiteBalance());
                }
                if (cinemaProSetting.hasWindNoiseReduction()) {
                    setWindNoiseReduction(cinemaProSetting.getWindNoiseReduction());
                }
                if (cinemaProSetting.hasCameraKey()) {
                    setCameraKey(cinemaProSetting.getCameraKey());
                }
                if (cinemaProSetting.hasRecordButtonPosition()) {
                    setRecordButtonPosition(cinemaProSetting.getRecordButtonPosition());
                }
                if (cinemaProSetting.hasVolumeKey()) {
                    setVolumeKey(cinemaProSetting.getVolumeKey());
                }
                if (cinemaProSetting.hasDestinationToSave()) {
                    setDestinationToSave(cinemaProSetting.getDestinationToSave());
                }
                if (cinemaProSetting.hasMic()) {
                    setMic(cinemaProSetting.getMic());
                }
                if (cinemaProSetting.hasRemainingMemory()) {
                    setRemainingMemory(cinemaProSetting.getRemainingMemory());
                }
                if (cinemaProSetting.hasIris()) {
                    setIris(cinemaProSetting.getIris());
                }
                if (cinemaProSetting.hasTips()) {
                    setTips(cinemaProSetting.getTips());
                }
                if (cinemaProSetting.hasHdrQuality()) {
                    setHdrQuality(cinemaProSetting.getHdrQuality());
                }
                if (cinemaProSetting.hasTemperature()) {
                    setTemperature(cinemaProSetting.getTemperature());
                }
                if (cinemaProSetting.hasWhiteBalanceMode()) {
                    setWhiteBalanceMode(cinemaProSetting.getWhiteBalanceMode());
                }
                if (cinemaProSetting.hasWhiteBalanceAb()) {
                    setWhiteBalanceAb(cinemaProSetting.getWhiteBalanceAb());
                }
                if (cinemaProSetting.hasWhiteBalanceGm()) {
                    setWhiteBalanceGm(cinemaProSetting.getWhiteBalanceGm());
                }
                if (cinemaProSetting.hasPeaking()) {
                    setPeaking(cinemaProSetting.getPeaking());
                }
                if (cinemaProSetting.hasPeakingColor()) {
                    setPeakingColor(cinemaProSetting.getPeakingColor());
                }
                if (cinemaProSetting.hasTalkback()) {
                    setTalkback(cinemaProSetting.getTalkback());
                }
                if (cinemaProSetting.hasHistogram()) {
                    setHistogram(cinemaProSetting.getHistogram());
                }
                if (cinemaProSetting.hasDisp()) {
                    setDisp(cinemaProSetting.getDisp());
                }
                return this;
            }

            @Override // com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                while (true) {
                    int tag = codedInputStream.readTag();
                    switch (tag) {
                        case 0:
                            return this;
                        case 8:
                            AudioLevel audioLevelValueOf = AudioLevel.valueOf(codedInputStream.readEnum());
                            if (audioLevelValueOf != null) {
                                setAudioLevel(audioLevelValueOf);
                            }
                            break;
                        case 16:
                            FrameLine frameLineValueOf = FrameLine.valueOf(codedInputStream.readEnum());
                            if (frameLineValueOf != null) {
                                setFrameLine(frameLineValueOf);
                            }
                            break;
                        case 24:
                            CinemaProCommon.OnOff onOffValueOf = CinemaProCommon.OnOff.valueOf(codedInputStream.readEnum());
                            if (onOffValueOf != null) {
                                setFocusMarker(onOffValueOf);
                            }
                            break;
                        case 34:
                            setFocusRange(codedInputStream.readString());
                            break;
                        case 40:
                            Fps fpsValueOf = Fps.valueOf(codedInputStream.readEnum());
                            if (fpsValueOf != null) {
                                setFps(fpsValueOf);
                            }
                            break;
                        case 48:
                            CinemaProCommon.OnOff onOffValueOf2 = CinemaProCommon.OnOff.valueOf(codedInputStream.readEnum());
                            if (onOffValueOf2 != null) {
                                setGridLine(onOffValueOf2);
                            }
                            break;
                        case 56:
                            CinemaProCommon.OnOff onOffValueOf3 = CinemaProCommon.OnOff.valueOf(codedInputStream.readEnum());
                            if (onOffValueOf3 != null) {
                                setHorizontalLevelMeter(onOffValueOf3);
                            }
                            break;
                        case 64:
                            Iso isoValueOf = Iso.valueOf(codedInputStream.readEnum());
                            if (isoValueOf != null) {
                                setIso(isoValueOf);
                            }
                            break;
                        case 72:
                            Lens lensValueOf = Lens.valueOf(codedInputStream.readEnum());
                            if (lensValueOf != null) {
                                setLens(lensValueOf);
                            }
                            break;
                        case 80:
                            Look lookValueOf = Look.valueOf(codedInputStream.readEnum());
                            if (lookValueOf != null) {
                                setLook(lookValueOf);
                            }
                            break;
                        case 88:
                            CinemaProCommon.OnOff onOffValueOf4 = CinemaProCommon.OnOff.valueOf(codedInputStream.readEnum());
                            if (onOffValueOf4 != null) {
                                setMeteredManual(onOffValueOf4);
                            }
                            break;
                        case 96:
                            VideoSize videoSizeValueOf = VideoSize.valueOf(codedInputStream.readEnum());
                            if (videoSizeValueOf != null) {
                                setVideoSize(videoSizeValueOf);
                            }
                            break;
                        case 104:
                            ShutterSpeed shutterSpeedValueOf = ShutterSpeed.valueOf(codedInputStream.readEnum());
                            if (shutterSpeedValueOf != null) {
                                setShutterSpeed(shutterSpeedValueOf);
                            }
                            break;
                        case 112:
                            CinemaProCommon.OnOff onOffValueOf5 = CinemaProCommon.OnOff.valueOf(codedInputStream.readEnum());
                            if (onOffValueOf5 != null) {
                                setVideoStabilizer(onOffValueOf5);
                            }
                            break;
                        case 120:
                            WhiteBalance whiteBalanceValueOf = WhiteBalance.valueOf(codedInputStream.readEnum());
                            if (whiteBalanceValueOf != null) {
                                setWhiteBalance(whiteBalanceValueOf);
                            }
                            break;
                        case 130:
                            setWindNoiseReduction(codedInputStream.readString());
                            break;
                        case 136:
                            CameraKey cameraKeyValueOf = CameraKey.valueOf(codedInputStream.readEnum());
                            if (cameraKeyValueOf != null) {
                                setCameraKey(cameraKeyValueOf);
                            }
                            break;
                        case 144:
                            RecordButtonPosition recordButtonPositionValueOf = RecordButtonPosition.valueOf(codedInputStream.readEnum());
                            if (recordButtonPositionValueOf != null) {
                                setRecordButtonPosition(recordButtonPositionValueOf);
                            }
                            break;
                        case 152:
                            VolumeKey volumeKeyValueOf = VolumeKey.valueOf(codedInputStream.readEnum());
                            if (volumeKeyValueOf != null) {
                                setVolumeKey(volumeKeyValueOf);
                            }
                            break;
                        case 160:
                            DestinationToSave destinationToSaveValueOf = DestinationToSave.valueOf(codedInputStream.readEnum());
                            if (destinationToSaveValueOf != null) {
                                setDestinationToSave(destinationToSaveValueOf);
                            }
                            break;
                        case 168:
                            Mic micValueOf = Mic.valueOf(codedInputStream.readEnum());
                            if (micValueOf != null) {
                                setMic(micValueOf);
                            }
                            break;
                        case 176:
                            RemainingMemory remainingMemoryValueOf = RemainingMemory.valueOf(codedInputStream.readEnum());
                            if (remainingMemoryValueOf != null) {
                                setRemainingMemory(remainingMemoryValueOf);
                            }
                            break;
                        case 184:
                            Iris irisValueOf = Iris.valueOf(codedInputStream.readEnum());
                            if (irisValueOf != null) {
                                setIris(irisValueOf);
                            }
                            break;
                        case 194:
                            setTips(codedInputStream.readString());
                            break;
                        case 200:
                            HdrQuality hdrQualityValueOf = HdrQuality.valueOf(codedInputStream.readEnum());
                            if (hdrQualityValueOf != null) {
                                setHdrQuality(hdrQualityValueOf);
                            }
                            break;
                        case 208:
                            setTemperature(codedInputStream.readUInt32());
                            break;
                        case 216:
                            WhiteBalanceMode whiteBalanceModeValueOf = WhiteBalanceMode.valueOf(codedInputStream.readEnum());
                            if (whiteBalanceModeValueOf != null) {
                                setWhiteBalanceMode(whiteBalanceModeValueOf);
                            }
                            break;
                        case 226:
                            setWhiteBalanceAb(codedInputStream.readString());
                            break;
                        case 234:
                            setWhiteBalanceGm(codedInputStream.readString());
                            break;
                        case 240:
                            CinemaProCommon.OnOff onOffValueOf6 = CinemaProCommon.OnOff.valueOf(codedInputStream.readEnum());
                            if (onOffValueOf6 != null) {
                                setPeaking(onOffValueOf6);
                            }
                            break;
                        case 248:
                            PeakingColor peakingColorValueOf = PeakingColor.valueOf(codedInputStream.readEnum());
                            if (peakingColorValueOf != null) {
                                setPeakingColor(peakingColorValueOf);
                            }
                            break;
                        case 256:
                            CinemaProCommon.OnOff onOffValueOf7 = CinemaProCommon.OnOff.valueOf(codedInputStream.readEnum());
                            if (onOffValueOf7 != null) {
                                setTalkback(onOffValueOf7);
                            }
                            break;
                        case 264:
                            CinemaProCommon.OnOff onOffValueOf8 = CinemaProCommon.OnOff.valueOf(codedInputStream.readEnum());
                            if (onOffValueOf8 != null) {
                                setHistogram(onOffValueOf8);
                            }
                            break;
                        case 272:
                            CinemaProCommon.OnOff onOffValueOf9 = CinemaProCommon.OnOff.valueOf(codedInputStream.readEnum());
                            if (onOffValueOf9 != null) {
                                setDisp(onOffValueOf9);
                            }
                            break;
                        default:
                            if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                                return this;
                            }
                            break;
                            break;
                    }
                }
            }

            public boolean hasAudioLevel() {
                return this.result.hasAudioLevel();
            }

            public AudioLevel getAudioLevel() {
                return this.result.getAudioLevel();
            }

            public Builder setAudioLevel(AudioLevel audioLevel) {
                audioLevel.getClass();
                this.result.hasAudioLevel = true;
                this.result.audioLevel_ = audioLevel;
                return this;
            }

            public Builder clearAudioLevel() {
                this.result.hasAudioLevel = false;
                this.result.audioLevel_ = AudioLevel.LEVEL_0;
                return this;
            }

            public boolean hasFrameLine() {
                return this.result.hasFrameLine();
            }

            public FrameLine getFrameLine() {
                return this.result.getFrameLine();
            }

            public Builder setFrameLine(FrameLine frameLine) {
                frameLine.getClass();
                this.result.hasFrameLine = true;
                this.result.frameLine_ = frameLine;
                return this;
            }

            public Builder clearFrameLine() {
                this.result.hasFrameLine = false;
                this.result.frameLine_ = FrameLine._2_39_1;
                return this;
            }

            public boolean hasFocusMarker() {
                return this.result.hasFocusMarker();
            }

            public CinemaProCommon.OnOff getFocusMarker() {
                return this.result.getFocusMarker();
            }

            public Builder setFocusMarker(CinemaProCommon.OnOff onOff) {
                onOff.getClass();
                this.result.hasFocusMarker = true;
                this.result.focusMarker_ = onOff;
                return this;
            }

            public Builder clearFocusMarker() {
                this.result.hasFocusMarker = false;
                this.result.focusMarker_ = CinemaProCommon.OnOff.ON;
                return this;
            }

            public boolean hasFocusRange() {
                return this.result.hasFocusRange();
            }

            public String getFocusRange() {
                return this.result.getFocusRange();
            }

            public Builder setFocusRange(String str) {
                str.getClass();
                this.result.hasFocusRange = true;
                this.result.focusRange_ = str;
                return this;
            }

            public Builder clearFocusRange() {
                this.result.hasFocusRange = false;
                this.result.focusRange_ = CinemaProSetting.getDefaultInstance().getFocusRange();
                return this;
            }

            public boolean hasFps() {
                return this.result.hasFps();
            }

            public Fps getFps() {
                return this.result.getFps();
            }

            public Builder setFps(Fps fps) {
                fps.getClass();
                this.result.hasFps = true;
                this.result.fps_ = fps;
                return this;
            }

            public Builder clearFps() {
                this.result.hasFps = false;
                this.result.fps_ = Fps.FPS_24;
                return this;
            }

            public boolean hasGridLine() {
                return this.result.hasGridLine();
            }

            public CinemaProCommon.OnOff getGridLine() {
                return this.result.getGridLine();
            }

            public Builder setGridLine(CinemaProCommon.OnOff onOff) {
                onOff.getClass();
                this.result.hasGridLine = true;
                this.result.gridLine_ = onOff;
                return this;
            }

            public Builder clearGridLine() {
                this.result.hasGridLine = false;
                this.result.gridLine_ = CinemaProCommon.OnOff.ON;
                return this;
            }

            public boolean hasHorizontalLevelMeter() {
                return this.result.hasHorizontalLevelMeter();
            }

            public CinemaProCommon.OnOff getHorizontalLevelMeter() {
                return this.result.getHorizontalLevelMeter();
            }

            public Builder setHorizontalLevelMeter(CinemaProCommon.OnOff onOff) {
                onOff.getClass();
                this.result.hasHorizontalLevelMeter = true;
                this.result.horizontalLevelMeter_ = onOff;
                return this;
            }

            public Builder clearHorizontalLevelMeter() {
                this.result.hasHorizontalLevelMeter = false;
                this.result.horizontalLevelMeter_ = CinemaProCommon.OnOff.ON;
                return this;
            }

            public boolean hasIso() {
                return this.result.hasIso();
            }

            public Iso getIso() {
                return this.result.getIso();
            }

            public Builder setIso(Iso iso) {
                iso.getClass();
                this.result.hasIso = true;
                this.result.iso_ = iso;
                return this;
            }

            public Builder clearIso() {
                this.result.hasIso = false;
                this.result.iso_ = Iso.ISO_AUTO;
                return this;
            }

            public boolean hasLens() {
                return this.result.hasLens();
            }

            public Lens getLens() {
                return this.result.getLens();
            }

            public Builder setLens(Lens lens) {
                lens.getClass();
                this.result.hasLens = true;
                this.result.lens_ = lens;
                return this;
            }

            public Builder clearLens() {
                this.result.hasLens = false;
                this.result.lens_ = Lens.LENS_1;
                return this;
            }

            public boolean hasLook() {
                return this.result.hasLook();
            }

            public Look getLook() {
                return this.result.getLook();
            }

            public Builder setLook(Look look) {
                look.getClass();
                this.result.hasLook = true;
                this.result.look_ = look;
                return this;
            }

            public Builder clearLook() {
                this.result.hasLook = false;
                this.result.look_ = Look.LOOK_01;
                return this;
            }

            public boolean hasMeteredManual() {
                return this.result.hasMeteredManual();
            }

            public CinemaProCommon.OnOff getMeteredManual() {
                return this.result.getMeteredManual();
            }

            public Builder setMeteredManual(CinemaProCommon.OnOff onOff) {
                onOff.getClass();
                this.result.hasMeteredManual = true;
                this.result.meteredManual_ = onOff;
                return this;
            }

            public Builder clearMeteredManual() {
                this.result.hasMeteredManual = false;
                this.result.meteredManual_ = CinemaProCommon.OnOff.ON;
                return this;
            }

            public boolean hasVideoSize() {
                return this.result.hasVideoSize();
            }

            public VideoSize getVideoSize() {
                return this.result.getVideoSize();
            }

            public Builder setVideoSize(VideoSize videoSize) {
                videoSize.getClass();
                this.result.hasVideoSize = true;
                this.result.videoSize_ = videoSize;
                return this;
            }

            public Builder clearVideoSize() {
                this.result.hasVideoSize = false;
                this.result.videoSize_ = VideoSize._3840_1644;
                return this;
            }

            public boolean hasShutterSpeed() {
                return this.result.hasShutterSpeed();
            }

            public ShutterSpeed getShutterSpeed() {
                return this.result.getShutterSpeed();
            }

            public Builder setShutterSpeed(ShutterSpeed shutterSpeed) {
                shutterSpeed.getClass();
                this.result.hasShutterSpeed = true;
                this.result.shutterSpeed_ = shutterSpeed;
                return this;
            }

            public Builder clearShutterSpeed() {
                this.result.hasShutterSpeed = false;
                this.result.shutterSpeed_ = ShutterSpeed.SHUTTERSPEED_AUTO;
                return this;
            }

            public boolean hasVideoStabilizer() {
                return this.result.hasVideoStabilizer();
            }

            public CinemaProCommon.OnOff getVideoStabilizer() {
                return this.result.getVideoStabilizer();
            }

            public Builder setVideoStabilizer(CinemaProCommon.OnOff onOff) {
                onOff.getClass();
                this.result.hasVideoStabilizer = true;
                this.result.videoStabilizer_ = onOff;
                return this;
            }

            public Builder clearVideoStabilizer() {
                this.result.hasVideoStabilizer = false;
                this.result.videoStabilizer_ = CinemaProCommon.OnOff.ON;
                return this;
            }

            public boolean hasWhiteBalance() {
                return this.result.hasWhiteBalance();
            }

            public WhiteBalance getWhiteBalance() {
                return this.result.getWhiteBalance();
            }

            public Builder setWhiteBalance(WhiteBalance whiteBalance) {
                whiteBalance.getClass();
                this.result.hasWhiteBalance = true;
                this.result.whiteBalance_ = whiteBalance;
                return this;
            }

            public Builder clearWhiteBalance() {
                this.result.hasWhiteBalance = false;
                this.result.whiteBalance_ = WhiteBalance.CUSTOM;
                return this;
            }

            public boolean hasWindNoiseReduction() {
                return this.result.hasWindNoiseReduction();
            }

            public String getWindNoiseReduction() {
                return this.result.getWindNoiseReduction();
            }

            public Builder setWindNoiseReduction(String str) {
                str.getClass();
                this.result.hasWindNoiseReduction = true;
                this.result.windNoiseReduction_ = str;
                return this;
            }

            public Builder clearWindNoiseReduction() {
                this.result.hasWindNoiseReduction = false;
                this.result.windNoiseReduction_ = CinemaProSetting.getDefaultInstance().getWindNoiseReduction();
                return this;
            }

            public boolean hasCameraKey() {
                return this.result.hasCameraKey();
            }

            public CameraKey getCameraKey() {
                return this.result.getCameraKey();
            }

            public Builder setCameraKey(CameraKey cameraKey) {
                cameraKey.getClass();
                this.result.hasCameraKey = true;
                this.result.cameraKey_ = cameraKey;
                return this;
            }

            public Builder clearCameraKey() {
                this.result.hasCameraKey = false;
                this.result.cameraKey_ = CameraKey.CAMERAKEY_RECORDING;
                return this;
            }

            public boolean hasRecordButtonPosition() {
                return this.result.hasRecordButtonPosition();
            }

            public RecordButtonPosition getRecordButtonPosition() {
                return this.result.getRecordButtonPosition();
            }

            public Builder setRecordButtonPosition(RecordButtonPosition recordButtonPosition) {
                recordButtonPosition.getClass();
                this.result.hasRecordButtonPosition = true;
                this.result.recordButtonPosition_ = recordButtonPosition;
                return this;
            }

            public Builder clearRecordButtonPosition() {
                this.result.hasRecordButtonPosition = false;
                this.result.recordButtonPosition_ = RecordButtonPosition.LOWER;
                return this;
            }

            public boolean hasVolumeKey() {
                return this.result.hasVolumeKey();
            }

            public VolumeKey getVolumeKey() {
                return this.result.getVolumeKey();
            }

            public Builder setVolumeKey(VolumeKey volumeKey) {
                volumeKey.getClass();
                this.result.hasVolumeKey = true;
                this.result.volumeKey_ = volumeKey;
                return this;
            }

            public Builder clearVolumeKey() {
                this.result.hasVolumeKey = false;
                this.result.volumeKey_ = VolumeKey.VOLUMEKEY_RECORDING;
                return this;
            }

            public boolean hasDestinationToSave() {
                return this.result.hasDestinationToSave();
            }

            public DestinationToSave getDestinationToSave() {
                return this.result.getDestinationToSave();
            }

            public Builder setDestinationToSave(DestinationToSave destinationToSave) {
                destinationToSave.getClass();
                this.result.hasDestinationToSave = true;
                this.result.destinationToSave_ = destinationToSave;
                return this;
            }

            public Builder clearDestinationToSave() {
                this.result.hasDestinationToSave = false;
                this.result.destinationToSave_ = DestinationToSave.EMMC;
                return this;
            }

            public boolean hasMic() {
                return this.result.hasMic();
            }

            public Mic getMic() {
                return this.result.getMic();
            }

            public Builder setMic(Mic mic) {
                mic.getClass();
                this.result.hasMic = true;
                this.result.mic_ = mic;
                return this;
            }

            public Builder clearMic() {
                this.result.hasMic = false;
                this.result.mic_ = Mic.INTERNAL;
                return this;
            }

            public boolean hasRemainingMemory() {
                return this.result.hasRemainingMemory();
            }

            public RemainingMemory getRemainingMemory() {
                return this.result.getRemainingMemory();
            }

            public Builder setRemainingMemory(RemainingMemory remainingMemory) {
                remainingMemory.getClass();
                this.result.hasRemainingMemory = true;
                this.result.remainingMemory_ = remainingMemory;
                return this;
            }

            public Builder clearRemainingMemory() {
                this.result.hasRemainingMemory = false;
                this.result.remainingMemory_ = RemainingMemory.FILE_SIZE;
                return this;
            }

            public boolean hasIris() {
                return this.result.hasIris();
            }

            public Iris getIris() {
                return this.result.getIris();
            }

            public Builder setIris(Iris iris) {
                iris.getClass();
                this.result.hasIris = true;
                this.result.iris_ = iris;
                return this;
            }

            public Builder clearIris() {
                this.result.hasIris = false;
                this.result.iris_ = Iris.F_1_6;
                return this;
            }

            public boolean hasTips() {
                return this.result.hasTips();
            }

            public String getTips() {
                return this.result.getTips();
            }

            public Builder setTips(String str) {
                str.getClass();
                this.result.hasTips = true;
                this.result.tips_ = str;
                return this;
            }

            public Builder clearTips() {
                this.result.hasTips = false;
                this.result.tips_ = CinemaProSetting.getDefaultInstance().getTips();
                return this;
            }

            public boolean hasHdrQuality() {
                return this.result.hasHdrQuality();
            }

            public HdrQuality getHdrQuality() {
                return this.result.getHdrQuality();
            }

            public Builder setHdrQuality(HdrQuality hdrQuality) {
                hdrQuality.getClass();
                this.result.hasHdrQuality = true;
                this.result.hdrQuality_ = hdrQuality;
                return this;
            }

            public Builder clearHdrQuality() {
                this.result.hasHdrQuality = false;
                this.result.hdrQuality_ = HdrQuality.HIGH;
                return this;
            }

            public boolean hasTemperature() {
                return this.result.hasTemperature();
            }

            public int getTemperature() {
                return this.result.getTemperature();
            }

            public Builder setTemperature(int i) {
                this.result.hasTemperature = true;
                this.result.temperature_ = i;
                return this;
            }

            public Builder clearTemperature() {
                this.result.hasTemperature = false;
                this.result.temperature_ = 0;
                return this;
            }

            public boolean hasWhiteBalanceMode() {
                return this.result.hasWhiteBalanceMode();
            }

            public WhiteBalanceMode getWhiteBalanceMode() {
                return this.result.getWhiteBalanceMode();
            }

            public Builder setWhiteBalanceMode(WhiteBalanceMode whiteBalanceMode) {
                whiteBalanceMode.getClass();
                this.result.hasWhiteBalanceMode = true;
                this.result.whiteBalanceMode_ = whiteBalanceMode;
                return this;
            }

            public Builder clearWhiteBalanceMode() {
                this.result.hasWhiteBalanceMode = false;
                this.result.whiteBalanceMode_ = WhiteBalanceMode.PRESET;
                return this;
            }

            public boolean hasWhiteBalanceAb() {
                return this.result.hasWhiteBalanceAb();
            }

            public String getWhiteBalanceAb() {
                return this.result.getWhiteBalanceAb();
            }

            public Builder setWhiteBalanceAb(String str) {
                str.getClass();
                this.result.hasWhiteBalanceAb = true;
                this.result.whiteBalanceAb_ = str;
                return this;
            }

            public Builder clearWhiteBalanceAb() {
                this.result.hasWhiteBalanceAb = false;
                this.result.whiteBalanceAb_ = CinemaProSetting.getDefaultInstance().getWhiteBalanceAb();
                return this;
            }

            public boolean hasWhiteBalanceGm() {
                return this.result.hasWhiteBalanceGm();
            }

            public String getWhiteBalanceGm() {
                return this.result.getWhiteBalanceGm();
            }

            public Builder setWhiteBalanceGm(String str) {
                str.getClass();
                this.result.hasWhiteBalanceGm = true;
                this.result.whiteBalanceGm_ = str;
                return this;
            }

            public Builder clearWhiteBalanceGm() {
                this.result.hasWhiteBalanceGm = false;
                this.result.whiteBalanceGm_ = CinemaProSetting.getDefaultInstance().getWhiteBalanceGm();
                return this;
            }

            public boolean hasPeaking() {
                return this.result.hasPeaking();
            }

            public CinemaProCommon.OnOff getPeaking() {
                return this.result.getPeaking();
            }

            public Builder setPeaking(CinemaProCommon.OnOff onOff) {
                onOff.getClass();
                this.result.hasPeaking = true;
                this.result.peaking_ = onOff;
                return this;
            }

            public Builder clearPeaking() {
                this.result.hasPeaking = false;
                this.result.peaking_ = CinemaProCommon.OnOff.ON;
                return this;
            }

            public boolean hasPeakingColor() {
                return this.result.hasPeakingColor();
            }

            public PeakingColor getPeakingColor() {
                return this.result.getPeakingColor();
            }

            public Builder setPeakingColor(PeakingColor peakingColor) {
                peakingColor.getClass();
                this.result.hasPeakingColor = true;
                this.result.peakingColor_ = peakingColor;
                return this;
            }

            public Builder clearPeakingColor() {
                this.result.hasPeakingColor = false;
                this.result.peakingColor_ = PeakingColor.WHITE;
                return this;
            }

            public boolean hasTalkback() {
                return this.result.hasTalkback();
            }

            public CinemaProCommon.OnOff getTalkback() {
                return this.result.getTalkback();
            }

            public Builder setTalkback(CinemaProCommon.OnOff onOff) {
                onOff.getClass();
                this.result.hasTalkback = true;
                this.result.talkback_ = onOff;
                return this;
            }

            public Builder clearTalkback() {
                this.result.hasTalkback = false;
                this.result.talkback_ = CinemaProCommon.OnOff.ON;
                return this;
            }

            public boolean hasHistogram() {
                return this.result.hasHistogram();
            }

            public CinemaProCommon.OnOff getHistogram() {
                return this.result.getHistogram();
            }

            public Builder setHistogram(CinemaProCommon.OnOff onOff) {
                onOff.getClass();
                this.result.hasHistogram = true;
                this.result.histogram_ = onOff;
                return this;
            }

            public Builder clearHistogram() {
                this.result.hasHistogram = false;
                this.result.histogram_ = CinemaProCommon.OnOff.ON;
                return this;
            }

            public boolean hasDisp() {
                return this.result.hasDisp();
            }

            public CinemaProCommon.OnOff getDisp() {
                return this.result.getDisp();
            }

            public Builder setDisp(CinemaProCommon.OnOff onOff) {
                onOff.getClass();
                this.result.hasDisp = true;
                this.result.disp_ = onOff;
                return this;
            }

            public Builder clearDisp() {
                this.result.hasDisp = false;
                this.result.disp_ = CinemaProCommon.OnOff.ON;
                return this;
            }
        }

        static {
            CinemaProSetting cinemaProSetting = new CinemaProSetting(true);
            defaultInstance = cinemaProSetting;
            CinemaPro.internalForceInit();
            cinemaProSetting.initFields();
        }
    }

    public static final class CinemaProEnvironment extends GeneratedMessageLite {
        public static final int AWB_LOCK_FIELD_NUMBER = 1;
        public static final int CAPTURE_TRIGGER_FIELD_NUMBER = 8;
        public static final int HISTOGRAM_FIELD_NUMBER = 2;
        public static final int IS_DIALOG_SHOWN_FIELD_NUMBER = 9;
        public static final int IS_FAVORITE_FIELD_NUMBER = 4;
        public static final int LONG_FRAMES_FIELD_NUMBER = 3;
        public static final int PULL_FOCUS_FIELD_NUMBER = 5;
        public static final int REC_TIME_FIELD_NUMBER = 6;
        public static final int STOP_FACTOR_FIELD_NUMBER = 7;
        public static final int ZOOM_FIELD_NUMBER = 10;
        public static final int ZOOM_TIMES_FIELD_NUMBER = 11;
        private static final CinemaProEnvironment defaultInstance;
        private CinemaProCommon.OnOff awbLock_;
        private CaptureTrigger captureTrigger_;
        private boolean hasAwbLock;
        private boolean hasCaptureTrigger;
        private boolean hasHistogram;
        private boolean hasIsDialogShown;
        private boolean hasIsFavorite;
        private boolean hasLongFrames;
        private boolean hasPullFocus;
        private boolean hasRecTime;
        private boolean hasStopFactor;
        private boolean hasZoom;
        private boolean hasZoomTimes;
        private String histogram_;
        private boolean isDialogShown_;
        private boolean isFavorite_;
        private String longFrames_;
        private int memoizedSerializedSize;
        private int pullFocus_;
        private int recTime_;
        private StopOperation stopFactor_;
        private int zoomTimes_;
        private String zoom_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaProEnvironment() {
            this.histogram_ = "";
            this.longFrames_ = "";
            this.isFavorite_ = false;
            this.pullFocus_ = 0;
            this.recTime_ = 0;
            this.isDialogShown_ = false;
            this.zoom_ = "";
            this.zoomTimes_ = 0;
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaProEnvironment(boolean z) {
            this.histogram_ = "";
            this.longFrames_ = "";
            this.isFavorite_ = false;
            this.pullFocus_ = 0;
            this.recTime_ = 0;
            this.isDialogShown_ = false;
            this.zoom_ = "";
            this.zoomTimes_ = 0;
            this.memoizedSerializedSize = -1;
        }

        public static CinemaProEnvironment getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaProEnvironment getDefaultInstanceForType() {
            return defaultInstance;
        }

        public enum StopOperation implements Internal.EnumLite {
            USER_STOP(0, 0),
            THERMAL_STOP(1, 1);

            private static Internal.EnumLiteMap<StopOperation> internalValueMap = new Internal.EnumLiteMap<StopOperation>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProEnvironment.StopOperation.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public StopOperation findValueByNumber(int i) {
                    return StopOperation.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static StopOperation valueOf(int i) {
                if (i == 0) {
                    return USER_STOP;
                }
                if (i != 1) {
                    return null;
                }
                return THERMAL_STOP;
            }

            public static Internal.EnumLiteMap<StopOperation> internalGetValueMap() {
                return internalValueMap;
            }

            StopOperation(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum CaptureTrigger implements Internal.EnumLite {
            SW_BUTTON(0, 0),
            CAMERA_KEY(1, 1),
            VOLUME_KEY(2, 2);

            private static Internal.EnumLiteMap<CaptureTrigger> internalValueMap = new Internal.EnumLiteMap<CaptureTrigger>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProEnvironment.CaptureTrigger.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public CaptureTrigger findValueByNumber(int i) {
                    return CaptureTrigger.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static CaptureTrigger valueOf(int i) {
                if (i == 0) {
                    return SW_BUTTON;
                }
                if (i == 1) {
                    return CAMERA_KEY;
                }
                if (i != 2) {
                    return null;
                }
                return VOLUME_KEY;
            }

            public static Internal.EnumLiteMap<CaptureTrigger> internalGetValueMap() {
                return internalValueMap;
            }

            CaptureTrigger(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public boolean hasAwbLock() {
            return this.hasAwbLock;
        }

        public CinemaProCommon.OnOff getAwbLock() {
            return this.awbLock_;
        }

        public boolean hasHistogram() {
            return this.hasHistogram;
        }

        public String getHistogram() {
            return this.histogram_;
        }

        public boolean hasLongFrames() {
            return this.hasLongFrames;
        }

        public String getLongFrames() {
            return this.longFrames_;
        }

        public boolean hasIsFavorite() {
            return this.hasIsFavorite;
        }

        public boolean getIsFavorite() {
            return this.isFavorite_;
        }

        public boolean hasPullFocus() {
            return this.hasPullFocus;
        }

        public int getPullFocus() {
            return this.pullFocus_;
        }

        public boolean hasRecTime() {
            return this.hasRecTime;
        }

        public int getRecTime() {
            return this.recTime_;
        }

        public boolean hasStopFactor() {
            return this.hasStopFactor;
        }

        public StopOperation getStopFactor() {
            return this.stopFactor_;
        }

        public boolean hasCaptureTrigger() {
            return this.hasCaptureTrigger;
        }

        public CaptureTrigger getCaptureTrigger() {
            return this.captureTrigger_;
        }

        public boolean hasIsDialogShown() {
            return this.hasIsDialogShown;
        }

        public boolean getIsDialogShown() {
            return this.isDialogShown_;
        }

        public boolean hasZoom() {
            return this.hasZoom;
        }

        public String getZoom() {
            return this.zoom_;
        }

        public boolean hasZoomTimes() {
            return this.hasZoomTimes;
        }

        public int getZoomTimes() {
            return this.zoomTimes_;
        }

        private void initFields() {
            this.awbLock_ = CinemaProCommon.OnOff.ON;
            this.stopFactor_ = StopOperation.USER_STOP;
            this.captureTrigger_ = CaptureTrigger.SW_BUTTON;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasAwbLock()) {
                codedOutputStream.writeEnum(1, getAwbLock().getNumber());
            }
            if (hasHistogram()) {
                codedOutputStream.writeString(2, getHistogram());
            }
            if (hasLongFrames()) {
                codedOutputStream.writeString(3, getLongFrames());
            }
            if (hasIsFavorite()) {
                codedOutputStream.writeBool(4, getIsFavorite());
            }
            if (hasPullFocus()) {
                codedOutputStream.writeInt32(5, getPullFocus());
            }
            if (hasRecTime()) {
                codedOutputStream.writeInt32(6, getRecTime());
            }
            if (hasStopFactor()) {
                codedOutputStream.writeEnum(7, getStopFactor().getNumber());
            }
            if (hasCaptureTrigger()) {
                codedOutputStream.writeEnum(8, getCaptureTrigger().getNumber());
            }
            if (hasIsDialogShown()) {
                codedOutputStream.writeBool(9, getIsDialogShown());
            }
            if (hasZoom()) {
                codedOutputStream.writeString(10, getZoom());
            }
            if (hasZoomTimes()) {
                codedOutputStream.writeInt32(11, getZoomTimes());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasAwbLock() ? CodedOutputStream.computeEnumSize(1, getAwbLock().getNumber()) : 0;
            if (hasHistogram()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(2, getHistogram());
            }
            if (hasLongFrames()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(3, getLongFrames());
            }
            if (hasIsFavorite()) {
                iComputeEnumSize += CodedOutputStream.computeBoolSize(4, getIsFavorite());
            }
            if (hasPullFocus()) {
                iComputeEnumSize += CodedOutputStream.computeInt32Size(5, getPullFocus());
            }
            if (hasRecTime()) {
                iComputeEnumSize += CodedOutputStream.computeInt32Size(6, getRecTime());
            }
            if (hasStopFactor()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(7, getStopFactor().getNumber());
            }
            if (hasCaptureTrigger()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(8, getCaptureTrigger().getNumber());
            }
            if (hasIsDialogShown()) {
                iComputeEnumSize += CodedOutputStream.computeBoolSize(9, getIsDialogShown());
            }
            if (hasZoom()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(10, getZoom());
            }
            if (hasZoomTimes()) {
                iComputeEnumSize += CodedOutputStream.computeInt32Size(11, getZoomTimes());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProEnvironment parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProEnvironment parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProEnvironment parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProEnvironment parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProEnvironment parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProEnvironment parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaProEnvironment parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaProEnvironment parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProEnvironment parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaProEnvironment parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaProEnvironment cinemaProEnvironment) {
            return newBuilder().mergeFrom(cinemaProEnvironment);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaProEnvironment, Builder> {
            private CinemaProEnvironment result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaProEnvironment();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaProEnvironment internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaProEnvironment();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProEnvironment getDefaultInstanceForType() {
                return CinemaProEnvironment.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProEnvironment build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaProEnvironment buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProEnvironment buildPartial() {
                CinemaProEnvironment cinemaProEnvironment = this.result;
                if (cinemaProEnvironment == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaProEnvironment;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaProEnvironment cinemaProEnvironment) {
                if (cinemaProEnvironment == CinemaProEnvironment.getDefaultInstance()) {
                    return this;
                }
                if (cinemaProEnvironment.hasAwbLock()) {
                    setAwbLock(cinemaProEnvironment.getAwbLock());
                }
                if (cinemaProEnvironment.hasHistogram()) {
                    setHistogram(cinemaProEnvironment.getHistogram());
                }
                if (cinemaProEnvironment.hasLongFrames()) {
                    setLongFrames(cinemaProEnvironment.getLongFrames());
                }
                if (cinemaProEnvironment.hasIsFavorite()) {
                    setIsFavorite(cinemaProEnvironment.getIsFavorite());
                }
                if (cinemaProEnvironment.hasPullFocus()) {
                    setPullFocus(cinemaProEnvironment.getPullFocus());
                }
                if (cinemaProEnvironment.hasRecTime()) {
                    setRecTime(cinemaProEnvironment.getRecTime());
                }
                if (cinemaProEnvironment.hasStopFactor()) {
                    setStopFactor(cinemaProEnvironment.getStopFactor());
                }
                if (cinemaProEnvironment.hasCaptureTrigger()) {
                    setCaptureTrigger(cinemaProEnvironment.getCaptureTrigger());
                }
                if (cinemaProEnvironment.hasIsDialogShown()) {
                    setIsDialogShown(cinemaProEnvironment.getIsDialogShown());
                }
                if (cinemaProEnvironment.hasZoom()) {
                    setZoom(cinemaProEnvironment.getZoom());
                }
                if (cinemaProEnvironment.hasZoomTimes()) {
                    setZoomTimes(cinemaProEnvironment.getZoomTimes());
                }
                return this;
            }

            @Override // com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                while (true) {
                    int tag = codedInputStream.readTag();
                    switch (tag) {
                        case 0:
                            return this;
                        case 8:
                            CinemaProCommon.OnOff onOffValueOf = CinemaProCommon.OnOff.valueOf(codedInputStream.readEnum());
                            if (onOffValueOf != null) {
                                setAwbLock(onOffValueOf);
                            }
                            break;
                        case 18:
                            setHistogram(codedInputStream.readString());
                            break;
                        case 26:
                            setLongFrames(codedInputStream.readString());
                            break;
                        case 32:
                            setIsFavorite(codedInputStream.readBool());
                            break;
                        case 40:
                            setPullFocus(codedInputStream.readInt32());
                            break;
                        case 48:
                            setRecTime(codedInputStream.readInt32());
                            break;
                        case 56:
                            StopOperation stopOperationValueOf = StopOperation.valueOf(codedInputStream.readEnum());
                            if (stopOperationValueOf != null) {
                                setStopFactor(stopOperationValueOf);
                            }
                            break;
                        case 64:
                            CaptureTrigger captureTriggerValueOf = CaptureTrigger.valueOf(codedInputStream.readEnum());
                            if (captureTriggerValueOf != null) {
                                setCaptureTrigger(captureTriggerValueOf);
                            }
                            break;
                        case 72:
                            setIsDialogShown(codedInputStream.readBool());
                            break;
                        case 82:
                            setZoom(codedInputStream.readString());
                            break;
                        case 88:
                            setZoomTimes(codedInputStream.readInt32());
                            break;
                        default:
                            if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                                return this;
                            }
                            break;
                            break;
                    }
                }
            }

            public boolean hasAwbLock() {
                return this.result.hasAwbLock();
            }

            public CinemaProCommon.OnOff getAwbLock() {
                return this.result.getAwbLock();
            }

            public Builder setAwbLock(CinemaProCommon.OnOff onOff) {
                onOff.getClass();
                this.result.hasAwbLock = true;
                this.result.awbLock_ = onOff;
                return this;
            }

            public Builder clearAwbLock() {
                this.result.hasAwbLock = false;
                this.result.awbLock_ = CinemaProCommon.OnOff.ON;
                return this;
            }

            public boolean hasHistogram() {
                return this.result.hasHistogram();
            }

            public String getHistogram() {
                return this.result.getHistogram();
            }

            public Builder setHistogram(String str) {
                str.getClass();
                this.result.hasHistogram = true;
                this.result.histogram_ = str;
                return this;
            }

            public Builder clearHistogram() {
                this.result.hasHistogram = false;
                this.result.histogram_ = CinemaProEnvironment.getDefaultInstance().getHistogram();
                return this;
            }

            public boolean hasLongFrames() {
                return this.result.hasLongFrames();
            }

            public String getLongFrames() {
                return this.result.getLongFrames();
            }

            public Builder setLongFrames(String str) {
                str.getClass();
                this.result.hasLongFrames = true;
                this.result.longFrames_ = str;
                return this;
            }

            public Builder clearLongFrames() {
                this.result.hasLongFrames = false;
                this.result.longFrames_ = CinemaProEnvironment.getDefaultInstance().getLongFrames();
                return this;
            }

            public boolean hasIsFavorite() {
                return this.result.hasIsFavorite();
            }

            public boolean getIsFavorite() {
                return this.result.getIsFavorite();
            }

            public Builder setIsFavorite(boolean z) {
                this.result.hasIsFavorite = true;
                this.result.isFavorite_ = z;
                return this;
            }

            public Builder clearIsFavorite() {
                this.result.hasIsFavorite = false;
                this.result.isFavorite_ = false;
                return this;
            }

            public boolean hasPullFocus() {
                return this.result.hasPullFocus();
            }

            public int getPullFocus() {
                return this.result.getPullFocus();
            }

            public Builder setPullFocus(int i) {
                this.result.hasPullFocus = true;
                this.result.pullFocus_ = i;
                return this;
            }

            public Builder clearPullFocus() {
                this.result.hasPullFocus = false;
                this.result.pullFocus_ = 0;
                return this;
            }

            public boolean hasRecTime() {
                return this.result.hasRecTime();
            }

            public int getRecTime() {
                return this.result.getRecTime();
            }

            public Builder setRecTime(int i) {
                this.result.hasRecTime = true;
                this.result.recTime_ = i;
                return this;
            }

            public Builder clearRecTime() {
                this.result.hasRecTime = false;
                this.result.recTime_ = 0;
                return this;
            }

            public boolean hasStopFactor() {
                return this.result.hasStopFactor();
            }

            public StopOperation getStopFactor() {
                return this.result.getStopFactor();
            }

            public Builder setStopFactor(StopOperation stopOperation) {
                stopOperation.getClass();
                this.result.hasStopFactor = true;
                this.result.stopFactor_ = stopOperation;
                return this;
            }

            public Builder clearStopFactor() {
                this.result.hasStopFactor = false;
                this.result.stopFactor_ = StopOperation.USER_STOP;
                return this;
            }

            public boolean hasCaptureTrigger() {
                return this.result.hasCaptureTrigger();
            }

            public CaptureTrigger getCaptureTrigger() {
                return this.result.getCaptureTrigger();
            }

            public Builder setCaptureTrigger(CaptureTrigger captureTrigger) {
                captureTrigger.getClass();
                this.result.hasCaptureTrigger = true;
                this.result.captureTrigger_ = captureTrigger;
                return this;
            }

            public Builder clearCaptureTrigger() {
                this.result.hasCaptureTrigger = false;
                this.result.captureTrigger_ = CaptureTrigger.SW_BUTTON;
                return this;
            }

            public boolean hasIsDialogShown() {
                return this.result.hasIsDialogShown();
            }

            public boolean getIsDialogShown() {
                return this.result.getIsDialogShown();
            }

            public Builder setIsDialogShown(boolean z) {
                this.result.hasIsDialogShown = true;
                this.result.isDialogShown_ = z;
                return this;
            }

            public Builder clearIsDialogShown() {
                this.result.hasIsDialogShown = false;
                this.result.isDialogShown_ = false;
                return this;
            }

            public boolean hasZoom() {
                return this.result.hasZoom();
            }

            public String getZoom() {
                return this.result.getZoom();
            }

            public Builder setZoom(String str) {
                str.getClass();
                this.result.hasZoom = true;
                this.result.zoom_ = str;
                return this;
            }

            public Builder clearZoom() {
                this.result.hasZoom = false;
                this.result.zoom_ = CinemaProEnvironment.getDefaultInstance().getZoom();
                return this;
            }

            public boolean hasZoomTimes() {
                return this.result.hasZoomTimes();
            }

            public int getZoomTimes() {
                return this.result.getZoomTimes();
            }

            public Builder setZoomTimes(int i) {
                this.result.hasZoomTimes = true;
                this.result.zoomTimes_ = i;
                return this;
            }

            public Builder clearZoomTimes() {
                this.result.hasZoomTimes = false;
                this.result.zoomTimes_ = 0;
                return this;
            }
        }

        static {
            CinemaProEnvironment cinemaProEnvironment = new CinemaProEnvironment(true);
            defaultInstance = cinemaProEnvironment;
            CinemaPro.internalForceInit();
            cinemaProEnvironment.initFields();
        }
    }

    public static final class CinemaProLaunched extends GeneratedMessageLite {
        public static final int LAUNCHED_BY_FIELD_NUMBER = 1;
        public static final int MODE_FIELD_NUMBER = 2;
        public static final int TALKBACK_FIELD_NUMBER = 3;
        private static final CinemaProLaunched defaultInstance;
        private boolean hasLaunchedBy;
        private boolean hasMode;
        private boolean hasTalkback;
        private CinemaProCommon.LaunchedBy launchedBy_;
        private int memoizedSerializedSize;
        private String mode_;
        private CinemaProCommon.OnOff talkback_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaProLaunched() {
            this.mode_ = "";
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaProLaunched(boolean z) {
            this.mode_ = "";
            this.memoizedSerializedSize = -1;
        }

        public static CinemaProLaunched getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaProLaunched getDefaultInstanceForType() {
            return defaultInstance;
        }

        public boolean hasLaunchedBy() {
            return this.hasLaunchedBy;
        }

        public CinemaProCommon.LaunchedBy getLaunchedBy() {
            return this.launchedBy_;
        }

        public boolean hasMode() {
            return this.hasMode;
        }

        public String getMode() {
            return this.mode_;
        }

        public boolean hasTalkback() {
            return this.hasTalkback;
        }

        public CinemaProCommon.OnOff getTalkback() {
            return this.talkback_;
        }

        private void initFields() {
            this.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
            this.talkback_ = CinemaProCommon.OnOff.ON;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasLaunchedBy()) {
                codedOutputStream.writeEnum(1, getLaunchedBy().getNumber());
            }
            if (hasMode()) {
                codedOutputStream.writeString(2, getMode());
            }
            if (hasTalkback()) {
                codedOutputStream.writeEnum(3, getTalkback().getNumber());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasLaunchedBy() ? CodedOutputStream.computeEnumSize(1, getLaunchedBy().getNumber()) : 0;
            if (hasMode()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(2, getMode());
            }
            if (hasTalkback()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(3, getTalkback().getNumber());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProLaunched parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProLaunched parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProLaunched parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProLaunched parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProLaunched parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProLaunched parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaProLaunched parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaProLaunched parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProLaunched parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaProLaunched parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaProLaunched cinemaProLaunched) {
            return newBuilder().mergeFrom(cinemaProLaunched);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaProLaunched, Builder> {
            private CinemaProLaunched result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaProLaunched();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaProLaunched internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaProLaunched();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProLaunched getDefaultInstanceForType() {
                return CinemaProLaunched.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProLaunched build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaProLaunched buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProLaunched buildPartial() {
                CinemaProLaunched cinemaProLaunched = this.result;
                if (cinemaProLaunched == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaProLaunched;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaProLaunched cinemaProLaunched) {
                if (cinemaProLaunched == CinemaProLaunched.getDefaultInstance()) {
                    return this;
                }
                if (cinemaProLaunched.hasLaunchedBy()) {
                    setLaunchedBy(cinemaProLaunched.getLaunchedBy());
                }
                if (cinemaProLaunched.hasMode()) {
                    setMode(cinemaProLaunched.getMode());
                }
                if (cinemaProLaunched.hasTalkback()) {
                    setTalkback(cinemaProLaunched.getTalkback());
                }
                return this;
            }

            @Override // com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        return this;
                    }
                    if (tag == 8) {
                        CinemaProCommon.LaunchedBy launchedByValueOf = CinemaProCommon.LaunchedBy.valueOf(codedInputStream.readEnum());
                        if (launchedByValueOf != null) {
                            setLaunchedBy(launchedByValueOf);
                        }
                    } else if (tag == 18) {
                        setMode(codedInputStream.readString());
                    } else if (tag != 24) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        CinemaProCommon.OnOff onOffValueOf = CinemaProCommon.OnOff.valueOf(codedInputStream.readEnum());
                        if (onOffValueOf != null) {
                            setTalkback(onOffValueOf);
                        }
                    }
                }
            }

            public boolean hasLaunchedBy() {
                return this.result.hasLaunchedBy();
            }

            public CinemaProCommon.LaunchedBy getLaunchedBy() {
                return this.result.getLaunchedBy();
            }

            public Builder setLaunchedBy(CinemaProCommon.LaunchedBy launchedBy) {
                launchedBy.getClass();
                this.result.hasLaunchedBy = true;
                this.result.launchedBy_ = launchedBy;
                return this;
            }

            public Builder clearLaunchedBy() {
                this.result.hasLaunchedBy = false;
                this.result.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
                return this;
            }

            public boolean hasMode() {
                return this.result.hasMode();
            }

            public String getMode() {
                return this.result.getMode();
            }

            public Builder setMode(String str) {
                str.getClass();
                this.result.hasMode = true;
                this.result.mode_ = str;
                return this;
            }

            public Builder clearMode() {
                this.result.hasMode = false;
                this.result.mode_ = CinemaProLaunched.getDefaultInstance().getMode();
                return this;
            }

            public boolean hasTalkback() {
                return this.result.hasTalkback();
            }

            public CinemaProCommon.OnOff getTalkback() {
                return this.result.getTalkback();
            }

            public Builder setTalkback(CinemaProCommon.OnOff onOff) {
                onOff.getClass();
                this.result.hasTalkback = true;
                this.result.talkback_ = onOff;
                return this;
            }

            public Builder clearTalkback() {
                this.result.hasTalkback = false;
                this.result.talkback_ = CinemaProCommon.OnOff.ON;
                return this;
            }
        }

        static {
            CinemaProLaunched cinemaProLaunched = new CinemaProLaunched(true);
            defaultInstance = cinemaProLaunched;
            CinemaPro.internalForceInit();
            cinemaProLaunched.initFields();
        }
    }

    public static final class CinemaProProjectCreated extends GeneratedMessageLite {
        public static final int ACTION_FIELD_NUMBER = 3;
        public static final int DESTINATION_TO_SAVE_FIELD_NUMBER = 4;
        public static final int LAUNCHED_BY_FIELD_NUMBER = 1;
        public static final int MODE_FIELD_NUMBER = 2;
        private static final CinemaProProjectCreated defaultInstance;
        private CreateProjectAction action_;
        private CinemaProSetting.DestinationToSave destinationToSave_;
        private boolean hasAction;
        private boolean hasDestinationToSave;
        private boolean hasLaunchedBy;
        private boolean hasMode;
        private CinemaProCommon.LaunchedBy launchedBy_;
        private int memoizedSerializedSize;
        private String mode_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaProProjectCreated() {
            this.mode_ = "";
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaProProjectCreated(boolean z) {
            this.mode_ = "";
            this.memoizedSerializedSize = -1;
        }

        public static CinemaProProjectCreated getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaProProjectCreated getDefaultInstanceForType() {
            return defaultInstance;
        }

        public enum CreateProjectAction implements Internal.EnumLite {
            CREATE(0, 0),
            CANCEL(1, 1),
            LOAD(2, 2);

            private static Internal.EnumLiteMap<CreateProjectAction> internalValueMap = new Internal.EnumLiteMap<CreateProjectAction>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProProjectCreated.CreateProjectAction.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public CreateProjectAction findValueByNumber(int i) {
                    return CreateProjectAction.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static CreateProjectAction valueOf(int i) {
                if (i == 0) {
                    return CREATE;
                }
                if (i == 1) {
                    return CANCEL;
                }
                if (i != 2) {
                    return null;
                }
                return LOAD;
            }

            public static Internal.EnumLiteMap<CreateProjectAction> internalGetValueMap() {
                return internalValueMap;
            }

            CreateProjectAction(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public boolean hasLaunchedBy() {
            return this.hasLaunchedBy;
        }

        public CinemaProCommon.LaunchedBy getLaunchedBy() {
            return this.launchedBy_;
        }

        public boolean hasMode() {
            return this.hasMode;
        }

        public String getMode() {
            return this.mode_;
        }

        public boolean hasAction() {
            return this.hasAction;
        }

        public CreateProjectAction getAction() {
            return this.action_;
        }

        public boolean hasDestinationToSave() {
            return this.hasDestinationToSave;
        }

        public CinemaProSetting.DestinationToSave getDestinationToSave() {
            return this.destinationToSave_;
        }

        private void initFields() {
            this.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
            this.action_ = CreateProjectAction.CREATE;
            this.destinationToSave_ = CinemaProSetting.DestinationToSave.EMMC;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasLaunchedBy()) {
                codedOutputStream.writeEnum(1, getLaunchedBy().getNumber());
            }
            if (hasMode()) {
                codedOutputStream.writeString(2, getMode());
            }
            if (hasAction()) {
                codedOutputStream.writeEnum(3, getAction().getNumber());
            }
            if (hasDestinationToSave()) {
                codedOutputStream.writeEnum(4, getDestinationToSave().getNumber());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasLaunchedBy() ? CodedOutputStream.computeEnumSize(1, getLaunchedBy().getNumber()) : 0;
            if (hasMode()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(2, getMode());
            }
            if (hasAction()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(3, getAction().getNumber());
            }
            if (hasDestinationToSave()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(4, getDestinationToSave().getNumber());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProProjectCreated parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProProjectCreated parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProProjectCreated parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProProjectCreated parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProProjectCreated parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProProjectCreated parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaProProjectCreated parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaProProjectCreated parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProProjectCreated parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaProProjectCreated parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaProProjectCreated cinemaProProjectCreated) {
            return newBuilder().mergeFrom(cinemaProProjectCreated);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaProProjectCreated, Builder> {
            private CinemaProProjectCreated result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaProProjectCreated();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaProProjectCreated internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaProProjectCreated();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProProjectCreated getDefaultInstanceForType() {
                return CinemaProProjectCreated.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProProjectCreated build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaProProjectCreated buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProProjectCreated buildPartial() {
                CinemaProProjectCreated cinemaProProjectCreated = this.result;
                if (cinemaProProjectCreated == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaProProjectCreated;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaProProjectCreated cinemaProProjectCreated) {
                if (cinemaProProjectCreated == CinemaProProjectCreated.getDefaultInstance()) {
                    return this;
                }
                if (cinemaProProjectCreated.hasLaunchedBy()) {
                    setLaunchedBy(cinemaProProjectCreated.getLaunchedBy());
                }
                if (cinemaProProjectCreated.hasMode()) {
                    setMode(cinemaProProjectCreated.getMode());
                }
                if (cinemaProProjectCreated.hasAction()) {
                    setAction(cinemaProProjectCreated.getAction());
                }
                if (cinemaProProjectCreated.hasDestinationToSave()) {
                    setDestinationToSave(cinemaProProjectCreated.getDestinationToSave());
                }
                return this;
            }

            @Override // com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        return this;
                    }
                    if (tag == 8) {
                        CinemaProCommon.LaunchedBy launchedByValueOf = CinemaProCommon.LaunchedBy.valueOf(codedInputStream.readEnum());
                        if (launchedByValueOf != null) {
                            setLaunchedBy(launchedByValueOf);
                        }
                    } else if (tag == 18) {
                        setMode(codedInputStream.readString());
                    } else if (tag == 24) {
                        CreateProjectAction createProjectActionValueOf = CreateProjectAction.valueOf(codedInputStream.readEnum());
                        if (createProjectActionValueOf != null) {
                            setAction(createProjectActionValueOf);
                        }
                    } else if (tag != 32) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        CinemaProSetting.DestinationToSave destinationToSaveValueOf = CinemaProSetting.DestinationToSave.valueOf(codedInputStream.readEnum());
                        if (destinationToSaveValueOf != null) {
                            setDestinationToSave(destinationToSaveValueOf);
                        }
                    }
                }
            }

            public boolean hasLaunchedBy() {
                return this.result.hasLaunchedBy();
            }

            public CinemaProCommon.LaunchedBy getLaunchedBy() {
                return this.result.getLaunchedBy();
            }

            public Builder setLaunchedBy(CinemaProCommon.LaunchedBy launchedBy) {
                launchedBy.getClass();
                this.result.hasLaunchedBy = true;
                this.result.launchedBy_ = launchedBy;
                return this;
            }

            public Builder clearLaunchedBy() {
                this.result.hasLaunchedBy = false;
                this.result.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
                return this;
            }

            public boolean hasMode() {
                return this.result.hasMode();
            }

            public String getMode() {
                return this.result.getMode();
            }

            public Builder setMode(String str) {
                str.getClass();
                this.result.hasMode = true;
                this.result.mode_ = str;
                return this;
            }

            public Builder clearMode() {
                this.result.hasMode = false;
                this.result.mode_ = CinemaProProjectCreated.getDefaultInstance().getMode();
                return this;
            }

            public boolean hasAction() {
                return this.result.hasAction();
            }

            public CreateProjectAction getAction() {
                return this.result.getAction();
            }

            public Builder setAction(CreateProjectAction createProjectAction) {
                createProjectAction.getClass();
                this.result.hasAction = true;
                this.result.action_ = createProjectAction;
                return this;
            }

            public Builder clearAction() {
                this.result.hasAction = false;
                this.result.action_ = CreateProjectAction.CREATE;
                return this;
            }

            public boolean hasDestinationToSave() {
                return this.result.hasDestinationToSave();
            }

            public CinemaProSetting.DestinationToSave getDestinationToSave() {
                return this.result.getDestinationToSave();
            }

            public Builder setDestinationToSave(CinemaProSetting.DestinationToSave destinationToSave) {
                destinationToSave.getClass();
                this.result.hasDestinationToSave = true;
                this.result.destinationToSave_ = destinationToSave;
                return this;
            }

            public Builder clearDestinationToSave() {
                this.result.hasDestinationToSave = false;
                this.result.destinationToSave_ = CinemaProSetting.DestinationToSave.EMMC;
                return this;
            }
        }

        static {
            CinemaProProjectCreated cinemaProProjectCreated = new CinemaProProjectCreated(true);
            defaultInstance = cinemaProProjectCreated;
            CinemaPro.internalForceInit();
            cinemaProProjectCreated.initFields();
        }
    }

    public static final class CinemaProVideoRecorded extends GeneratedMessageLite {
        public static final int ENVIRONMENT_FIELD_NUMBER = 4;
        public static final int LAUNCHED_BY_FIELD_NUMBER = 1;
        public static final int MODE_FIELD_NUMBER = 2;
        public static final int SETTING_FIELD_NUMBER = 3;
        private static final CinemaProVideoRecorded defaultInstance;
        private CinemaProEnvironment environment_;
        private boolean hasEnvironment;
        private boolean hasLaunchedBy;
        private boolean hasMode;
        private boolean hasSetting;
        private CinemaProCommon.LaunchedBy launchedBy_;
        private int memoizedSerializedSize;
        private String mode_;
        private CinemaProSetting setting_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaProVideoRecorded() {
            this.mode_ = "";
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaProVideoRecorded(boolean z) {
            this.mode_ = "";
            this.memoizedSerializedSize = -1;
        }

        public static CinemaProVideoRecorded getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaProVideoRecorded getDefaultInstanceForType() {
            return defaultInstance;
        }

        public boolean hasLaunchedBy() {
            return this.hasLaunchedBy;
        }

        public CinemaProCommon.LaunchedBy getLaunchedBy() {
            return this.launchedBy_;
        }

        public boolean hasMode() {
            return this.hasMode;
        }

        public String getMode() {
            return this.mode_;
        }

        public boolean hasSetting() {
            return this.hasSetting;
        }

        public CinemaProSetting getSetting() {
            return this.setting_;
        }

        public boolean hasEnvironment() {
            return this.hasEnvironment;
        }

        public CinemaProEnvironment getEnvironment() {
            return this.environment_;
        }

        private void initFields() {
            this.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
            this.setting_ = CinemaProSetting.getDefaultInstance();
            this.environment_ = CinemaProEnvironment.getDefaultInstance();
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasLaunchedBy()) {
                codedOutputStream.writeEnum(1, getLaunchedBy().getNumber());
            }
            if (hasMode()) {
                codedOutputStream.writeString(2, getMode());
            }
            if (hasSetting()) {
                codedOutputStream.writeMessage(3, getSetting());
            }
            if (hasEnvironment()) {
                codedOutputStream.writeMessage(4, getEnvironment());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasLaunchedBy() ? CodedOutputStream.computeEnumSize(1, getLaunchedBy().getNumber()) : 0;
            if (hasMode()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(2, getMode());
            }
            if (hasSetting()) {
                iComputeEnumSize += CodedOutputStream.computeMessageSize(3, getSetting());
            }
            if (hasEnvironment()) {
                iComputeEnumSize += CodedOutputStream.computeMessageSize(4, getEnvironment());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProVideoRecorded parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProVideoRecorded parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProVideoRecorded parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProVideoRecorded parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProVideoRecorded parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProVideoRecorded parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaProVideoRecorded parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaProVideoRecorded parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProVideoRecorded parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaProVideoRecorded parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaProVideoRecorded cinemaProVideoRecorded) {
            return newBuilder().mergeFrom(cinemaProVideoRecorded);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaProVideoRecorded, Builder> {
            private CinemaProVideoRecorded result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaProVideoRecorded();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaProVideoRecorded internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaProVideoRecorded();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProVideoRecorded getDefaultInstanceForType() {
                return CinemaProVideoRecorded.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProVideoRecorded build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaProVideoRecorded buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProVideoRecorded buildPartial() {
                CinemaProVideoRecorded cinemaProVideoRecorded = this.result;
                if (cinemaProVideoRecorded == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaProVideoRecorded;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaProVideoRecorded cinemaProVideoRecorded) {
                if (cinemaProVideoRecorded == CinemaProVideoRecorded.getDefaultInstance()) {
                    return this;
                }
                if (cinemaProVideoRecorded.hasLaunchedBy()) {
                    setLaunchedBy(cinemaProVideoRecorded.getLaunchedBy());
                }
                if (cinemaProVideoRecorded.hasMode()) {
                    setMode(cinemaProVideoRecorded.getMode());
                }
                if (cinemaProVideoRecorded.hasSetting()) {
                    mergeSetting(cinemaProVideoRecorded.getSetting());
                }
                if (cinemaProVideoRecorded.hasEnvironment()) {
                    mergeEnvironment(cinemaProVideoRecorded.getEnvironment());
                }
                return this;
            }

            @Override // com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        return this;
                    }
                    if (tag == 8) {
                        CinemaProCommon.LaunchedBy launchedByValueOf = CinemaProCommon.LaunchedBy.valueOf(codedInputStream.readEnum());
                        if (launchedByValueOf != null) {
                            setLaunchedBy(launchedByValueOf);
                        }
                    } else if (tag == 18) {
                        setMode(codedInputStream.readString());
                    } else if (tag == 26) {
                        CinemaProSetting.Builder builderNewBuilder = CinemaProSetting.newBuilder();
                        if (hasSetting()) {
                            builderNewBuilder.mergeFrom(getSetting());
                        }
                        codedInputStream.readMessage(builderNewBuilder, extensionRegistryLite);
                        setSetting(builderNewBuilder.buildPartial());
                    } else if (tag != 34) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        CinemaProEnvironment.Builder builderNewBuilder2 = CinemaProEnvironment.newBuilder();
                        if (hasEnvironment()) {
                            builderNewBuilder2.mergeFrom(getEnvironment());
                        }
                        codedInputStream.readMessage(builderNewBuilder2, extensionRegistryLite);
                        setEnvironment(builderNewBuilder2.buildPartial());
                    }
                }
            }

            public boolean hasLaunchedBy() {
                return this.result.hasLaunchedBy();
            }

            public CinemaProCommon.LaunchedBy getLaunchedBy() {
                return this.result.getLaunchedBy();
            }

            public Builder setLaunchedBy(CinemaProCommon.LaunchedBy launchedBy) {
                launchedBy.getClass();
                this.result.hasLaunchedBy = true;
                this.result.launchedBy_ = launchedBy;
                return this;
            }

            public Builder clearLaunchedBy() {
                this.result.hasLaunchedBy = false;
                this.result.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
                return this;
            }

            public boolean hasMode() {
                return this.result.hasMode();
            }

            public String getMode() {
                return this.result.getMode();
            }

            public Builder setMode(String str) {
                str.getClass();
                this.result.hasMode = true;
                this.result.mode_ = str;
                return this;
            }

            public Builder clearMode() {
                this.result.hasMode = false;
                this.result.mode_ = CinemaProVideoRecorded.getDefaultInstance().getMode();
                return this;
            }

            public boolean hasSetting() {
                return this.result.hasSetting();
            }

            public CinemaProSetting getSetting() {
                return this.result.getSetting();
            }

            public Builder setSetting(CinemaProSetting cinemaProSetting) {
                cinemaProSetting.getClass();
                this.result.hasSetting = true;
                this.result.setting_ = cinemaProSetting;
                return this;
            }

            public Builder setSetting(CinemaProSetting.Builder builder) {
                this.result.hasSetting = true;
                this.result.setting_ = builder.build();
                return this;
            }

            public Builder mergeSetting(CinemaProSetting cinemaProSetting) {
                if (this.result.hasSetting() && this.result.setting_ != CinemaProSetting.getDefaultInstance()) {
                    CinemaProVideoRecorded cinemaProVideoRecorded = this.result;
                    cinemaProVideoRecorded.setting_ = CinemaProSetting.newBuilder(cinemaProVideoRecorded.setting_).mergeFrom(cinemaProSetting).buildPartial();
                } else {
                    this.result.setting_ = cinemaProSetting;
                }
                this.result.hasSetting = true;
                return this;
            }

            public Builder clearSetting() {
                this.result.hasSetting = false;
                this.result.setting_ = CinemaProSetting.getDefaultInstance();
                return this;
            }

            public boolean hasEnvironment() {
                return this.result.hasEnvironment();
            }

            public CinemaProEnvironment getEnvironment() {
                return this.result.getEnvironment();
            }

            public Builder setEnvironment(CinemaProEnvironment cinemaProEnvironment) {
                cinemaProEnvironment.getClass();
                this.result.hasEnvironment = true;
                this.result.environment_ = cinemaProEnvironment;
                return this;
            }

            public Builder setEnvironment(CinemaProEnvironment.Builder builder) {
                this.result.hasEnvironment = true;
                this.result.environment_ = builder.build();
                return this;
            }

            public Builder mergeEnvironment(CinemaProEnvironment cinemaProEnvironment) {
                if (this.result.hasEnvironment() && this.result.environment_ != CinemaProEnvironment.getDefaultInstance()) {
                    CinemaProVideoRecorded cinemaProVideoRecorded = this.result;
                    cinemaProVideoRecorded.environment_ = CinemaProEnvironment.newBuilder(cinemaProVideoRecorded.environment_).mergeFrom(cinemaProEnvironment).buildPartial();
                } else {
                    this.result.environment_ = cinemaProEnvironment;
                }
                this.result.hasEnvironment = true;
                return this;
            }

            public Builder clearEnvironment() {
                this.result.hasEnvironment = false;
                this.result.environment_ = CinemaProEnvironment.getDefaultInstance();
                return this;
            }
        }

        static {
            CinemaProVideoRecorded cinemaProVideoRecorded = new CinemaProVideoRecorded(true);
            defaultInstance = cinemaProVideoRecorded;
            CinemaPro.internalForceInit();
            cinemaProVideoRecorded.initFields();
        }
    }

    public static final class CinemaProSettingChanged extends GeneratedMessageLite {
        public static final int ACTION_FIELD_NUMBER = 6;
        public static final int AFTER_FIELD_NUMBER = 5;
        public static final int BEFORE_FIELD_NUMBER = 4;
        public static final int CHANGE_LOCATION_FIELD_NUMBER = 7;
        public static final int LAUNCHED_BY_FIELD_NUMBER = 1;
        public static final int MODE_FIELD_NUMBER = 2;
        public static final int SETTING_FIELD_NUMBER = 3;
        private static final CinemaProSettingChanged defaultInstance;
        private ChangeSettingAction action_;
        private String after_;
        private String before_;
        private ChangeLocation changeLocation_;
        private boolean hasAction;
        private boolean hasAfter;
        private boolean hasBefore;
        private boolean hasChangeLocation;
        private boolean hasLaunchedBy;
        private boolean hasMode;
        private boolean hasSetting;
        private CinemaProCommon.LaunchedBy launchedBy_;
        private int memoizedSerializedSize;
        private String mode_;
        private String setting_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaProSettingChanged() {
            this.mode_ = "";
            this.setting_ = "";
            this.before_ = "";
            this.after_ = "";
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaProSettingChanged(boolean z) {
            this.mode_ = "";
            this.setting_ = "";
            this.before_ = "";
            this.after_ = "";
            this.memoizedSerializedSize = -1;
        }

        public static CinemaProSettingChanged getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaProSettingChanged getDefaultInstanceForType() {
            return defaultInstance;
        }

        public enum ChangeSettingAction implements Internal.EnumLite {
            SET(0, 0),
            CANCEL(1, 1);

            private static Internal.EnumLiteMap<ChangeSettingAction> internalValueMap = new Internal.EnumLiteMap<ChangeSettingAction>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProSettingChanged.ChangeSettingAction.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public ChangeSettingAction findValueByNumber(int i) {
                    return ChangeSettingAction.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static ChangeSettingAction valueOf(int i) {
                if (i == 0) {
                    return SET;
                }
                if (i != 1) {
                    return null;
                }
                return CANCEL;
            }

            public static Internal.EnumLiteMap<ChangeSettingAction> internalGetValueMap() {
                return internalValueMap;
            }

            ChangeSettingAction(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum ChangeLocation implements Internal.EnumLite {
            MENU(0, 0),
            ZOOM_SLIDER(1, 1),
            T_W_BUTTON(2, 2),
            VOLUME_KEY(3, 3),
            AUTO_BUTTON(4, 4),
            PREVIEW_FOOTER(5, 5),
            PREVIEW_TAB(6, 6);

            private static Internal.EnumLiteMap<ChangeLocation> internalValueMap = new Internal.EnumLiteMap<ChangeLocation>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProSettingChanged.ChangeLocation.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public ChangeLocation findValueByNumber(int i) {
                    return ChangeLocation.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static ChangeLocation valueOf(int i) {
                switch (i) {
                    case 0:
                        return MENU;
                    case 1:
                        return ZOOM_SLIDER;
                    case 2:
                        return T_W_BUTTON;
                    case 3:
                        return VOLUME_KEY;
                    case 4:
                        return AUTO_BUTTON;
                    case 5:
                        return PREVIEW_FOOTER;
                    case 6:
                        return PREVIEW_TAB;
                    default:
                        return null;
                }
            }

            public static Internal.EnumLiteMap<ChangeLocation> internalGetValueMap() {
                return internalValueMap;
            }

            ChangeLocation(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public boolean hasLaunchedBy() {
            return this.hasLaunchedBy;
        }

        public CinemaProCommon.LaunchedBy getLaunchedBy() {
            return this.launchedBy_;
        }

        public boolean hasMode() {
            return this.hasMode;
        }

        public String getMode() {
            return this.mode_;
        }

        public boolean hasSetting() {
            return this.hasSetting;
        }

        public String getSetting() {
            return this.setting_;
        }

        public boolean hasBefore() {
            return this.hasBefore;
        }

        public String getBefore() {
            return this.before_;
        }

        public boolean hasAfter() {
            return this.hasAfter;
        }

        public String getAfter() {
            return this.after_;
        }

        public boolean hasAction() {
            return this.hasAction;
        }

        public ChangeSettingAction getAction() {
            return this.action_;
        }

        public boolean hasChangeLocation() {
            return this.hasChangeLocation;
        }

        public ChangeLocation getChangeLocation() {
            return this.changeLocation_;
        }

        private void initFields() {
            this.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
            this.action_ = ChangeSettingAction.SET;
            this.changeLocation_ = ChangeLocation.MENU;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasLaunchedBy()) {
                codedOutputStream.writeEnum(1, getLaunchedBy().getNumber());
            }
            if (hasMode()) {
                codedOutputStream.writeString(2, getMode());
            }
            if (hasSetting()) {
                codedOutputStream.writeString(3, getSetting());
            }
            if (hasBefore()) {
                codedOutputStream.writeString(4, getBefore());
            }
            if (hasAfter()) {
                codedOutputStream.writeString(5, getAfter());
            }
            if (hasAction()) {
                codedOutputStream.writeEnum(6, getAction().getNumber());
            }
            if (hasChangeLocation()) {
                codedOutputStream.writeEnum(7, getChangeLocation().getNumber());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasLaunchedBy() ? CodedOutputStream.computeEnumSize(1, getLaunchedBy().getNumber()) : 0;
            if (hasMode()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(2, getMode());
            }
            if (hasSetting()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(3, getSetting());
            }
            if (hasBefore()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(4, getBefore());
            }
            if (hasAfter()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(5, getAfter());
            }
            if (hasAction()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(6, getAction().getNumber());
            }
            if (hasChangeLocation()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(7, getChangeLocation().getNumber());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProSettingChanged parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProSettingChanged parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProSettingChanged parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProSettingChanged parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProSettingChanged parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProSettingChanged parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaProSettingChanged parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaProSettingChanged parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProSettingChanged parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaProSettingChanged parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaProSettingChanged cinemaProSettingChanged) {
            return newBuilder().mergeFrom(cinemaProSettingChanged);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaProSettingChanged, Builder> {
            private CinemaProSettingChanged result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaProSettingChanged();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaProSettingChanged internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaProSettingChanged();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProSettingChanged getDefaultInstanceForType() {
                return CinemaProSettingChanged.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProSettingChanged build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaProSettingChanged buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProSettingChanged buildPartial() {
                CinemaProSettingChanged cinemaProSettingChanged = this.result;
                if (cinemaProSettingChanged == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaProSettingChanged;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaProSettingChanged cinemaProSettingChanged) {
                if (cinemaProSettingChanged == CinemaProSettingChanged.getDefaultInstance()) {
                    return this;
                }
                if (cinemaProSettingChanged.hasLaunchedBy()) {
                    setLaunchedBy(cinemaProSettingChanged.getLaunchedBy());
                }
                if (cinemaProSettingChanged.hasMode()) {
                    setMode(cinemaProSettingChanged.getMode());
                }
                if (cinemaProSettingChanged.hasSetting()) {
                    setSetting(cinemaProSettingChanged.getSetting());
                }
                if (cinemaProSettingChanged.hasBefore()) {
                    setBefore(cinemaProSettingChanged.getBefore());
                }
                if (cinemaProSettingChanged.hasAfter()) {
                    setAfter(cinemaProSettingChanged.getAfter());
                }
                if (cinemaProSettingChanged.hasAction()) {
                    setAction(cinemaProSettingChanged.getAction());
                }
                if (cinemaProSettingChanged.hasChangeLocation()) {
                    setChangeLocation(cinemaProSettingChanged.getChangeLocation());
                }
                return this;
            }

            @Override // com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        return this;
                    }
                    if (tag == 8) {
                        CinemaProCommon.LaunchedBy launchedByValueOf = CinemaProCommon.LaunchedBy.valueOf(codedInputStream.readEnum());
                        if (launchedByValueOf != null) {
                            setLaunchedBy(launchedByValueOf);
                        }
                    } else if (tag == 18) {
                        setMode(codedInputStream.readString());
                    } else if (tag == 26) {
                        setSetting(codedInputStream.readString());
                    } else if (tag == 34) {
                        setBefore(codedInputStream.readString());
                    } else if (tag == 42) {
                        setAfter(codedInputStream.readString());
                    } else if (tag == 48) {
                        ChangeSettingAction changeSettingActionValueOf = ChangeSettingAction.valueOf(codedInputStream.readEnum());
                        if (changeSettingActionValueOf != null) {
                            setAction(changeSettingActionValueOf);
                        }
                    } else if (tag != 56) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        ChangeLocation changeLocationValueOf = ChangeLocation.valueOf(codedInputStream.readEnum());
                        if (changeLocationValueOf != null) {
                            setChangeLocation(changeLocationValueOf);
                        }
                    }
                }
            }

            public boolean hasLaunchedBy() {
                return this.result.hasLaunchedBy();
            }

            public CinemaProCommon.LaunchedBy getLaunchedBy() {
                return this.result.getLaunchedBy();
            }

            public Builder setLaunchedBy(CinemaProCommon.LaunchedBy launchedBy) {
                launchedBy.getClass();
                this.result.hasLaunchedBy = true;
                this.result.launchedBy_ = launchedBy;
                return this;
            }

            public Builder clearLaunchedBy() {
                this.result.hasLaunchedBy = false;
                this.result.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
                return this;
            }

            public boolean hasMode() {
                return this.result.hasMode();
            }

            public String getMode() {
                return this.result.getMode();
            }

            public Builder setMode(String str) {
                str.getClass();
                this.result.hasMode = true;
                this.result.mode_ = str;
                return this;
            }

            public Builder clearMode() {
                this.result.hasMode = false;
                this.result.mode_ = CinemaProSettingChanged.getDefaultInstance().getMode();
                return this;
            }

            public boolean hasSetting() {
                return this.result.hasSetting();
            }

            public String getSetting() {
                return this.result.getSetting();
            }

            public Builder setSetting(String str) {
                str.getClass();
                this.result.hasSetting = true;
                this.result.setting_ = str;
                return this;
            }

            public Builder clearSetting() {
                this.result.hasSetting = false;
                this.result.setting_ = CinemaProSettingChanged.getDefaultInstance().getSetting();
                return this;
            }

            public boolean hasBefore() {
                return this.result.hasBefore();
            }

            public String getBefore() {
                return this.result.getBefore();
            }

            public Builder setBefore(String str) {
                str.getClass();
                this.result.hasBefore = true;
                this.result.before_ = str;
                return this;
            }

            public Builder clearBefore() {
                this.result.hasBefore = false;
                this.result.before_ = CinemaProSettingChanged.getDefaultInstance().getBefore();
                return this;
            }

            public boolean hasAfter() {
                return this.result.hasAfter();
            }

            public String getAfter() {
                return this.result.getAfter();
            }

            public Builder setAfter(String str) {
                str.getClass();
                this.result.hasAfter = true;
                this.result.after_ = str;
                return this;
            }

            public Builder clearAfter() {
                this.result.hasAfter = false;
                this.result.after_ = CinemaProSettingChanged.getDefaultInstance().getAfter();
                return this;
            }

            public boolean hasAction() {
                return this.result.hasAction();
            }

            public ChangeSettingAction getAction() {
                return this.result.getAction();
            }

            public Builder setAction(ChangeSettingAction changeSettingAction) {
                changeSettingAction.getClass();
                this.result.hasAction = true;
                this.result.action_ = changeSettingAction;
                return this;
            }

            public Builder clearAction() {
                this.result.hasAction = false;
                this.result.action_ = ChangeSettingAction.SET;
                return this;
            }

            public boolean hasChangeLocation() {
                return this.result.hasChangeLocation();
            }

            public ChangeLocation getChangeLocation() {
                return this.result.getChangeLocation();
            }

            public Builder setChangeLocation(ChangeLocation changeLocation) {
                changeLocation.getClass();
                this.result.hasChangeLocation = true;
                this.result.changeLocation_ = changeLocation;
                return this;
            }

            public Builder clearChangeLocation() {
                this.result.hasChangeLocation = false;
                this.result.changeLocation_ = ChangeLocation.MENU;
                return this;
            }
        }

        static {
            CinemaProSettingChanged cinemaProSettingChanged = new CinemaProSettingChanged(true);
            defaultInstance = cinemaProSettingChanged;
            CinemaPro.internalForceInit();
            cinemaProSettingChanged.initFields();
        }
    }

    public static final class CinemaProThermalError extends GeneratedMessageLite {
        public static final int ACTION_FIELD_NUMBER = 3;
        public static final int LABEL_FIELD_NUMBER = 4;
        public static final int LAUNCHED_BY_FIELD_NUMBER = 1;
        public static final int MODE_FIELD_NUMBER = 2;
        private static final CinemaProThermalError defaultInstance;
        private ThermalErrorAction action_;
        private boolean hasAction;
        private boolean hasLabel;
        private boolean hasLaunchedBy;
        private boolean hasMode;
        private ThermalErrorLabel label_;
        private CinemaProCommon.LaunchedBy launchedBy_;
        private int memoizedSerializedSize;
        private String mode_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaProThermalError() {
            this.mode_ = "";
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaProThermalError(boolean z) {
            this.mode_ = "";
            this.memoizedSerializedSize = -1;
        }

        public static CinemaProThermalError getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaProThermalError getDefaultInstanceForType() {
            return defaultInstance;
        }

        public enum ThermalErrorAction implements Internal.EnumLite {
            FAIL_TO_START(0, 0),
            FORCE_QUIT(1, 1),
            HEATED_OVER_COOLING_LOW_ON_STARTUP(2, 2),
            HEATED_OVER_COOLING_LOW(3, 3),
            HEATED_OVER_COOLING_ULTRA_LOW_ON_STARTUP(4, 4),
            HEATED_OVER_COOLING_ULTRA_LOW(5, 5);

            private static Internal.EnumLiteMap<ThermalErrorAction> internalValueMap = new Internal.EnumLiteMap<ThermalErrorAction>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProThermalError.ThermalErrorAction.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public ThermalErrorAction findValueByNumber(int i) {
                    return ThermalErrorAction.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static ThermalErrorAction valueOf(int i) {
                if (i == 0) {
                    return FAIL_TO_START;
                }
                if (i == 1) {
                    return FORCE_QUIT;
                }
                if (i == 2) {
                    return HEATED_OVER_COOLING_LOW_ON_STARTUP;
                }
                if (i == 3) {
                    return HEATED_OVER_COOLING_LOW;
                }
                if (i == 4) {
                    return HEATED_OVER_COOLING_ULTRA_LOW_ON_STARTUP;
                }
                if (i != 5) {
                    return null;
                }
                return HEATED_OVER_COOLING_ULTRA_LOW;
            }

            public static Internal.EnumLiteMap<ThermalErrorAction> internalGetValueMap() {
                return internalValueMap;
            }

            ThermalErrorAction(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum ThermalErrorLabel implements Internal.EnumLite {
            DURING_PREVIEW(0, 0),
            DURING_RECORDING(1, 1);

            private static Internal.EnumLiteMap<ThermalErrorLabel> internalValueMap = new Internal.EnumLiteMap<ThermalErrorLabel>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProThermalError.ThermalErrorLabel.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public ThermalErrorLabel findValueByNumber(int i) {
                    return ThermalErrorLabel.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static ThermalErrorLabel valueOf(int i) {
                if (i == 0) {
                    return DURING_PREVIEW;
                }
                if (i != 1) {
                    return null;
                }
                return DURING_RECORDING;
            }

            public static Internal.EnumLiteMap<ThermalErrorLabel> internalGetValueMap() {
                return internalValueMap;
            }

            ThermalErrorLabel(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public boolean hasLaunchedBy() {
            return this.hasLaunchedBy;
        }

        public CinemaProCommon.LaunchedBy getLaunchedBy() {
            return this.launchedBy_;
        }

        public boolean hasMode() {
            return this.hasMode;
        }

        public String getMode() {
            return this.mode_;
        }

        public boolean hasAction() {
            return this.hasAction;
        }

        public ThermalErrorAction getAction() {
            return this.action_;
        }

        public boolean hasLabel() {
            return this.hasLabel;
        }

        public ThermalErrorLabel getLabel() {
            return this.label_;
        }

        private void initFields() {
            this.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
            this.action_ = ThermalErrorAction.FAIL_TO_START;
            this.label_ = ThermalErrorLabel.DURING_PREVIEW;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasLaunchedBy()) {
                codedOutputStream.writeEnum(1, getLaunchedBy().getNumber());
            }
            if (hasMode()) {
                codedOutputStream.writeString(2, getMode());
            }
            if (hasAction()) {
                codedOutputStream.writeEnum(3, getAction().getNumber());
            }
            if (hasLabel()) {
                codedOutputStream.writeEnum(4, getLabel().getNumber());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasLaunchedBy() ? CodedOutputStream.computeEnumSize(1, getLaunchedBy().getNumber()) : 0;
            if (hasMode()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(2, getMode());
            }
            if (hasAction()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(3, getAction().getNumber());
            }
            if (hasLabel()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(4, getLabel().getNumber());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProThermalError parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProThermalError parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProThermalError parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProThermalError parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProThermalError parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProThermalError parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaProThermalError parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaProThermalError parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProThermalError parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaProThermalError parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaProThermalError cinemaProThermalError) {
            return newBuilder().mergeFrom(cinemaProThermalError);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaProThermalError, Builder> {
            private CinemaProThermalError result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaProThermalError();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaProThermalError internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaProThermalError();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProThermalError getDefaultInstanceForType() {
                return CinemaProThermalError.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProThermalError build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaProThermalError buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProThermalError buildPartial() {
                CinemaProThermalError cinemaProThermalError = this.result;
                if (cinemaProThermalError == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaProThermalError;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaProThermalError cinemaProThermalError) {
                if (cinemaProThermalError == CinemaProThermalError.getDefaultInstance()) {
                    return this;
                }
                if (cinemaProThermalError.hasLaunchedBy()) {
                    setLaunchedBy(cinemaProThermalError.getLaunchedBy());
                }
                if (cinemaProThermalError.hasMode()) {
                    setMode(cinemaProThermalError.getMode());
                }
                if (cinemaProThermalError.hasAction()) {
                    setAction(cinemaProThermalError.getAction());
                }
                if (cinemaProThermalError.hasLabel()) {
                    setLabel(cinemaProThermalError.getLabel());
                }
                return this;
            }

            @Override // com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        return this;
                    }
                    if (tag == 8) {
                        CinemaProCommon.LaunchedBy launchedByValueOf = CinemaProCommon.LaunchedBy.valueOf(codedInputStream.readEnum());
                        if (launchedByValueOf != null) {
                            setLaunchedBy(launchedByValueOf);
                        }
                    } else if (tag == 18) {
                        setMode(codedInputStream.readString());
                    } else if (tag == 24) {
                        ThermalErrorAction thermalErrorActionValueOf = ThermalErrorAction.valueOf(codedInputStream.readEnum());
                        if (thermalErrorActionValueOf != null) {
                            setAction(thermalErrorActionValueOf);
                        }
                    } else if (tag != 32) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        ThermalErrorLabel thermalErrorLabelValueOf = ThermalErrorLabel.valueOf(codedInputStream.readEnum());
                        if (thermalErrorLabelValueOf != null) {
                            setLabel(thermalErrorLabelValueOf);
                        }
                    }
                }
            }

            public boolean hasLaunchedBy() {
                return this.result.hasLaunchedBy();
            }

            public CinemaProCommon.LaunchedBy getLaunchedBy() {
                return this.result.getLaunchedBy();
            }

            public Builder setLaunchedBy(CinemaProCommon.LaunchedBy launchedBy) {
                launchedBy.getClass();
                this.result.hasLaunchedBy = true;
                this.result.launchedBy_ = launchedBy;
                return this;
            }

            public Builder clearLaunchedBy() {
                this.result.hasLaunchedBy = false;
                this.result.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
                return this;
            }

            public boolean hasMode() {
                return this.result.hasMode();
            }

            public String getMode() {
                return this.result.getMode();
            }

            public Builder setMode(String str) {
                str.getClass();
                this.result.hasMode = true;
                this.result.mode_ = str;
                return this;
            }

            public Builder clearMode() {
                this.result.hasMode = false;
                this.result.mode_ = CinemaProThermalError.getDefaultInstance().getMode();
                return this;
            }

            public boolean hasAction() {
                return this.result.hasAction();
            }

            public ThermalErrorAction getAction() {
                return this.result.getAction();
            }

            public Builder setAction(ThermalErrorAction thermalErrorAction) {
                thermalErrorAction.getClass();
                this.result.hasAction = true;
                this.result.action_ = thermalErrorAction;
                return this;
            }

            public Builder clearAction() {
                this.result.hasAction = false;
                this.result.action_ = ThermalErrorAction.FAIL_TO_START;
                return this;
            }

            public boolean hasLabel() {
                return this.result.hasLabel();
            }

            public ThermalErrorLabel getLabel() {
                return this.result.getLabel();
            }

            public Builder setLabel(ThermalErrorLabel thermalErrorLabel) {
                thermalErrorLabel.getClass();
                this.result.hasLabel = true;
                this.result.label_ = thermalErrorLabel;
                return this;
            }

            public Builder clearLabel() {
                this.result.hasLabel = false;
                this.result.label_ = ThermalErrorLabel.DURING_PREVIEW;
                return this;
            }
        }

        static {
            CinemaProThermalError cinemaProThermalError = new CinemaProThermalError(true);
            defaultInstance = cinemaProThermalError;
            CinemaPro.internalForceInit();
            cinemaProThermalError.initFields();
        }
    }

    public static final class CinemaProAwbLocked extends GeneratedMessageLite {
        public static final int LAUNCHED_BY_FIELD_NUMBER = 1;
        public static final int MODE_FIELD_NUMBER = 2;
        private static final CinemaProAwbLocked defaultInstance;
        private boolean hasLaunchedBy;
        private boolean hasMode;
        private CinemaProCommon.LaunchedBy launchedBy_;
        private int memoizedSerializedSize;
        private String mode_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaProAwbLocked() {
            this.mode_ = "";
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaProAwbLocked(boolean z) {
            this.mode_ = "";
            this.memoizedSerializedSize = -1;
        }

        public static CinemaProAwbLocked getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaProAwbLocked getDefaultInstanceForType() {
            return defaultInstance;
        }

        public boolean hasLaunchedBy() {
            return this.hasLaunchedBy;
        }

        public CinemaProCommon.LaunchedBy getLaunchedBy() {
            return this.launchedBy_;
        }

        public boolean hasMode() {
            return this.hasMode;
        }

        public String getMode() {
            return this.mode_;
        }

        private void initFields() {
            this.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasLaunchedBy()) {
                codedOutputStream.writeEnum(1, getLaunchedBy().getNumber());
            }
            if (hasMode()) {
                codedOutputStream.writeString(2, getMode());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasLaunchedBy() ? CodedOutputStream.computeEnumSize(1, getLaunchedBy().getNumber()) : 0;
            if (hasMode()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(2, getMode());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAwbLocked parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAwbLocked parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAwbLocked parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAwbLocked parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAwbLocked parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAwbLocked parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaProAwbLocked parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaProAwbLocked parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAwbLocked parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaProAwbLocked parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaProAwbLocked cinemaProAwbLocked) {
            return newBuilder().mergeFrom(cinemaProAwbLocked);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaProAwbLocked, Builder> {
            private CinemaProAwbLocked result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaProAwbLocked();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaProAwbLocked internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaProAwbLocked();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProAwbLocked getDefaultInstanceForType() {
                return CinemaProAwbLocked.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProAwbLocked build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaProAwbLocked buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProAwbLocked buildPartial() {
                CinemaProAwbLocked cinemaProAwbLocked = this.result;
                if (cinemaProAwbLocked == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaProAwbLocked;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaProAwbLocked cinemaProAwbLocked) {
                if (cinemaProAwbLocked == CinemaProAwbLocked.getDefaultInstance()) {
                    return this;
                }
                if (cinemaProAwbLocked.hasLaunchedBy()) {
                    setLaunchedBy(cinemaProAwbLocked.getLaunchedBy());
                }
                if (cinemaProAwbLocked.hasMode()) {
                    setMode(cinemaProAwbLocked.getMode());
                }
                return this;
            }

            @Override // com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        return this;
                    }
                    if (tag == 8) {
                        CinemaProCommon.LaunchedBy launchedByValueOf = CinemaProCommon.LaunchedBy.valueOf(codedInputStream.readEnum());
                        if (launchedByValueOf != null) {
                            setLaunchedBy(launchedByValueOf);
                        }
                    } else if (tag != 18) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        setMode(codedInputStream.readString());
                    }
                }
            }

            public boolean hasLaunchedBy() {
                return this.result.hasLaunchedBy();
            }

            public CinemaProCommon.LaunchedBy getLaunchedBy() {
                return this.result.getLaunchedBy();
            }

            public Builder setLaunchedBy(CinemaProCommon.LaunchedBy launchedBy) {
                launchedBy.getClass();
                this.result.hasLaunchedBy = true;
                this.result.launchedBy_ = launchedBy;
                return this;
            }

            public Builder clearLaunchedBy() {
                this.result.hasLaunchedBy = false;
                this.result.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
                return this;
            }

            public boolean hasMode() {
                return this.result.hasMode();
            }

            public String getMode() {
                return this.result.getMode();
            }

            public Builder setMode(String str) {
                str.getClass();
                this.result.hasMode = true;
                this.result.mode_ = str;
                return this;
            }

            public Builder clearMode() {
                this.result.hasMode = false;
                this.result.mode_ = CinemaProAwbLocked.getDefaultInstance().getMode();
                return this;
            }
        }

        static {
            CinemaProAwbLocked cinemaProAwbLocked = new CinemaProAwbLocked(true);
            defaultInstance = cinemaProAwbLocked;
            CinemaPro.internalForceInit();
            cinemaProAwbLocked.initFields();
        }
    }

    public static final class CinemaProAutoPowerOffNotification extends GeneratedMessageLite {
        public static final int IS_RESUMED_FIELD_NUMBER = 3;
        public static final int LAUNCHED_BY_FIELD_NUMBER = 1;
        public static final int MODE_FIELD_NUMBER = 2;
        private static final CinemaProAutoPowerOffNotification defaultInstance;
        private boolean hasIsResumed;
        private boolean hasLaunchedBy;
        private boolean hasMode;
        private boolean isResumed_;
        private CinemaProCommon.LaunchedBy launchedBy_;
        private int memoizedSerializedSize;
        private String mode_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaProAutoPowerOffNotification() {
            this.mode_ = "";
            this.isResumed_ = false;
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaProAutoPowerOffNotification(boolean z) {
            this.mode_ = "";
            this.isResumed_ = false;
            this.memoizedSerializedSize = -1;
        }

        public static CinemaProAutoPowerOffNotification getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaProAutoPowerOffNotification getDefaultInstanceForType() {
            return defaultInstance;
        }

        public boolean hasLaunchedBy() {
            return this.hasLaunchedBy;
        }

        public CinemaProCommon.LaunchedBy getLaunchedBy() {
            return this.launchedBy_;
        }

        public boolean hasMode() {
            return this.hasMode;
        }

        public String getMode() {
            return this.mode_;
        }

        public boolean hasIsResumed() {
            return this.hasIsResumed;
        }

        public boolean getIsResumed() {
            return this.isResumed_;
        }

        private void initFields() {
            this.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasLaunchedBy()) {
                codedOutputStream.writeEnum(1, getLaunchedBy().getNumber());
            }
            if (hasMode()) {
                codedOutputStream.writeString(2, getMode());
            }
            if (hasIsResumed()) {
                codedOutputStream.writeBool(3, getIsResumed());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasLaunchedBy() ? CodedOutputStream.computeEnumSize(1, getLaunchedBy().getNumber()) : 0;
            if (hasMode()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(2, getMode());
            }
            if (hasIsResumed()) {
                iComputeEnumSize += CodedOutputStream.computeBoolSize(3, getIsResumed());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAutoPowerOffNotification parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAutoPowerOffNotification parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAutoPowerOffNotification parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAutoPowerOffNotification parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAutoPowerOffNotification parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAutoPowerOffNotification parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaProAutoPowerOffNotification parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaProAutoPowerOffNotification parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAutoPowerOffNotification parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaProAutoPowerOffNotification parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaProAutoPowerOffNotification cinemaProAutoPowerOffNotification) {
            return newBuilder().mergeFrom(cinemaProAutoPowerOffNotification);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaProAutoPowerOffNotification, Builder> {
            private CinemaProAutoPowerOffNotification result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaProAutoPowerOffNotification();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaProAutoPowerOffNotification internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaProAutoPowerOffNotification();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProAutoPowerOffNotification getDefaultInstanceForType() {
                return CinemaProAutoPowerOffNotification.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProAutoPowerOffNotification build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaProAutoPowerOffNotification buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProAutoPowerOffNotification buildPartial() {
                CinemaProAutoPowerOffNotification cinemaProAutoPowerOffNotification = this.result;
                if (cinemaProAutoPowerOffNotification == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaProAutoPowerOffNotification;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaProAutoPowerOffNotification cinemaProAutoPowerOffNotification) {
                if (cinemaProAutoPowerOffNotification == CinemaProAutoPowerOffNotification.getDefaultInstance()) {
                    return this;
                }
                if (cinemaProAutoPowerOffNotification.hasLaunchedBy()) {
                    setLaunchedBy(cinemaProAutoPowerOffNotification.getLaunchedBy());
                }
                if (cinemaProAutoPowerOffNotification.hasMode()) {
                    setMode(cinemaProAutoPowerOffNotification.getMode());
                }
                if (cinemaProAutoPowerOffNotification.hasIsResumed()) {
                    setIsResumed(cinemaProAutoPowerOffNotification.getIsResumed());
                }
                return this;
            }

            @Override // com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        return this;
                    }
                    if (tag == 8) {
                        CinemaProCommon.LaunchedBy launchedByValueOf = CinemaProCommon.LaunchedBy.valueOf(codedInputStream.readEnum());
                        if (launchedByValueOf != null) {
                            setLaunchedBy(launchedByValueOf);
                        }
                    } else if (tag == 18) {
                        setMode(codedInputStream.readString());
                    } else if (tag != 24) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        setIsResumed(codedInputStream.readBool());
                    }
                }
            }

            public boolean hasLaunchedBy() {
                return this.result.hasLaunchedBy();
            }

            public CinemaProCommon.LaunchedBy getLaunchedBy() {
                return this.result.getLaunchedBy();
            }

            public Builder setLaunchedBy(CinemaProCommon.LaunchedBy launchedBy) {
                launchedBy.getClass();
                this.result.hasLaunchedBy = true;
                this.result.launchedBy_ = launchedBy;
                return this;
            }

            public Builder clearLaunchedBy() {
                this.result.hasLaunchedBy = false;
                this.result.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
                return this;
            }

            public boolean hasMode() {
                return this.result.hasMode();
            }

            public String getMode() {
                return this.result.getMode();
            }

            public Builder setMode(String str) {
                str.getClass();
                this.result.hasMode = true;
                this.result.mode_ = str;
                return this;
            }

            public Builder clearMode() {
                this.result.hasMode = false;
                this.result.mode_ = CinemaProAutoPowerOffNotification.getDefaultInstance().getMode();
                return this;
            }

            public boolean hasIsResumed() {
                return this.result.hasIsResumed();
            }

            public boolean getIsResumed() {
                return this.result.getIsResumed();
            }

            public Builder setIsResumed(boolean z) {
                this.result.hasIsResumed = true;
                this.result.isResumed_ = z;
                return this;
            }

            public Builder clearIsResumed() {
                this.result.hasIsResumed = false;
                this.result.isResumed_ = false;
                return this;
            }
        }

        static {
            CinemaProAutoPowerOffNotification cinemaProAutoPowerOffNotification = new CinemaProAutoPowerOffNotification(true);
            defaultInstance = cinemaProAutoPowerOffNotification;
            CinemaPro.internalForceInit();
            cinemaProAutoPowerOffNotification.initFields();
        }
    }

    public static final class CinemaProCalibrationFinished extends GeneratedMessageLite {
        public static final int LAUNCHED_BY_FIELD_NUMBER = 1;
        public static final int MODE_FIELD_NUMBER = 2;
        private static final CinemaProCalibrationFinished defaultInstance;
        private boolean hasLaunchedBy;
        private boolean hasMode;
        private CinemaProCommon.LaunchedBy launchedBy_;
        private int memoizedSerializedSize;
        private String mode_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaProCalibrationFinished() {
            this.mode_ = "";
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaProCalibrationFinished(boolean z) {
            this.mode_ = "";
            this.memoizedSerializedSize = -1;
        }

        public static CinemaProCalibrationFinished getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaProCalibrationFinished getDefaultInstanceForType() {
            return defaultInstance;
        }

        public boolean hasLaunchedBy() {
            return this.hasLaunchedBy;
        }

        public CinemaProCommon.LaunchedBy getLaunchedBy() {
            return this.launchedBy_;
        }

        public boolean hasMode() {
            return this.hasMode;
        }

        public String getMode() {
            return this.mode_;
        }

        private void initFields() {
            this.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasLaunchedBy()) {
                codedOutputStream.writeEnum(1, getLaunchedBy().getNumber());
            }
            if (hasMode()) {
                codedOutputStream.writeString(2, getMode());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasLaunchedBy() ? CodedOutputStream.computeEnumSize(1, getLaunchedBy().getNumber()) : 0;
            if (hasMode()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(2, getMode());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProCalibrationFinished parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProCalibrationFinished parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProCalibrationFinished parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProCalibrationFinished parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProCalibrationFinished parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProCalibrationFinished parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaProCalibrationFinished parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaProCalibrationFinished parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProCalibrationFinished parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaProCalibrationFinished parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaProCalibrationFinished cinemaProCalibrationFinished) {
            return newBuilder().mergeFrom(cinemaProCalibrationFinished);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaProCalibrationFinished, Builder> {
            private CinemaProCalibrationFinished result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaProCalibrationFinished();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaProCalibrationFinished internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaProCalibrationFinished();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProCalibrationFinished getDefaultInstanceForType() {
                return CinemaProCalibrationFinished.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProCalibrationFinished build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaProCalibrationFinished buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProCalibrationFinished buildPartial() {
                CinemaProCalibrationFinished cinemaProCalibrationFinished = this.result;
                if (cinemaProCalibrationFinished == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaProCalibrationFinished;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaProCalibrationFinished cinemaProCalibrationFinished) {
                if (cinemaProCalibrationFinished == CinemaProCalibrationFinished.getDefaultInstance()) {
                    return this;
                }
                if (cinemaProCalibrationFinished.hasLaunchedBy()) {
                    setLaunchedBy(cinemaProCalibrationFinished.getLaunchedBy());
                }
                if (cinemaProCalibrationFinished.hasMode()) {
                    setMode(cinemaProCalibrationFinished.getMode());
                }
                return this;
            }

            @Override // com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        return this;
                    }
                    if (tag == 8) {
                        CinemaProCommon.LaunchedBy launchedByValueOf = CinemaProCommon.LaunchedBy.valueOf(codedInputStream.readEnum());
                        if (launchedByValueOf != null) {
                            setLaunchedBy(launchedByValueOf);
                        }
                    } else if (tag != 18) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        setMode(codedInputStream.readString());
                    }
                }
            }

            public boolean hasLaunchedBy() {
                return this.result.hasLaunchedBy();
            }

            public CinemaProCommon.LaunchedBy getLaunchedBy() {
                return this.result.getLaunchedBy();
            }

            public Builder setLaunchedBy(CinemaProCommon.LaunchedBy launchedBy) {
                launchedBy.getClass();
                this.result.hasLaunchedBy = true;
                this.result.launchedBy_ = launchedBy;
                return this;
            }

            public Builder clearLaunchedBy() {
                this.result.hasLaunchedBy = false;
                this.result.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
                return this;
            }

            public boolean hasMode() {
                return this.result.hasMode();
            }

            public String getMode() {
                return this.result.getMode();
            }

            public Builder setMode(String str) {
                str.getClass();
                this.result.hasMode = true;
                this.result.mode_ = str;
                return this;
            }

            public Builder clearMode() {
                this.result.hasMode = false;
                this.result.mode_ = CinemaProCalibrationFinished.getDefaultInstance().getMode();
                return this;
            }
        }

        static {
            CinemaProCalibrationFinished cinemaProCalibrationFinished = new CinemaProCalibrationFinished(true);
            defaultInstance = cinemaProCalibrationFinished;
            CinemaPro.internalForceInit();
            cinemaProCalibrationFinished.initFields();
        }
    }

    public static final class CinemaProCwbSet extends GeneratedMessageLite {
        public static final int LAUNCHED_BY_FIELD_NUMBER = 1;
        public static final int MODE_FIELD_NUMBER = 2;
        private static final CinemaProCwbSet defaultInstance;
        private boolean hasLaunchedBy;
        private boolean hasMode;
        private CinemaProCommon.LaunchedBy launchedBy_;
        private int memoizedSerializedSize;
        private String mode_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaProCwbSet() {
            this.mode_ = "";
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaProCwbSet(boolean z) {
            this.mode_ = "";
            this.memoizedSerializedSize = -1;
        }

        public static CinemaProCwbSet getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaProCwbSet getDefaultInstanceForType() {
            return defaultInstance;
        }

        public boolean hasLaunchedBy() {
            return this.hasLaunchedBy;
        }

        public CinemaProCommon.LaunchedBy getLaunchedBy() {
            return this.launchedBy_;
        }

        public boolean hasMode() {
            return this.hasMode;
        }

        public String getMode() {
            return this.mode_;
        }

        private void initFields() {
            this.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasLaunchedBy()) {
                codedOutputStream.writeEnum(1, getLaunchedBy().getNumber());
            }
            if (hasMode()) {
                codedOutputStream.writeString(2, getMode());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasLaunchedBy() ? CodedOutputStream.computeEnumSize(1, getLaunchedBy().getNumber()) : 0;
            if (hasMode()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(2, getMode());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProCwbSet parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProCwbSet parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProCwbSet parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProCwbSet parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProCwbSet parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProCwbSet parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaProCwbSet parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaProCwbSet parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProCwbSet parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaProCwbSet parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaProCwbSet cinemaProCwbSet) {
            return newBuilder().mergeFrom(cinemaProCwbSet);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaProCwbSet, Builder> {
            private CinemaProCwbSet result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaProCwbSet();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaProCwbSet internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaProCwbSet();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProCwbSet getDefaultInstanceForType() {
                return CinemaProCwbSet.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProCwbSet build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaProCwbSet buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProCwbSet buildPartial() {
                CinemaProCwbSet cinemaProCwbSet = this.result;
                if (cinemaProCwbSet == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaProCwbSet;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaProCwbSet cinemaProCwbSet) {
                if (cinemaProCwbSet == CinemaProCwbSet.getDefaultInstance()) {
                    return this;
                }
                if (cinemaProCwbSet.hasLaunchedBy()) {
                    setLaunchedBy(cinemaProCwbSet.getLaunchedBy());
                }
                if (cinemaProCwbSet.hasMode()) {
                    setMode(cinemaProCwbSet.getMode());
                }
                return this;
            }

            @Override // com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        return this;
                    }
                    if (tag == 8) {
                        CinemaProCommon.LaunchedBy launchedByValueOf = CinemaProCommon.LaunchedBy.valueOf(codedInputStream.readEnum());
                        if (launchedByValueOf != null) {
                            setLaunchedBy(launchedByValueOf);
                        }
                    } else if (tag != 18) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        setMode(codedInputStream.readString());
                    }
                }
            }

            public boolean hasLaunchedBy() {
                return this.result.hasLaunchedBy();
            }

            public CinemaProCommon.LaunchedBy getLaunchedBy() {
                return this.result.getLaunchedBy();
            }

            public Builder setLaunchedBy(CinemaProCommon.LaunchedBy launchedBy) {
                launchedBy.getClass();
                this.result.hasLaunchedBy = true;
                this.result.launchedBy_ = launchedBy;
                return this;
            }

            public Builder clearLaunchedBy() {
                this.result.hasLaunchedBy = false;
                this.result.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
                return this;
            }

            public boolean hasMode() {
                return this.result.hasMode();
            }

            public String getMode() {
                return this.result.getMode();
            }

            public Builder setMode(String str) {
                str.getClass();
                this.result.hasMode = true;
                this.result.mode_ = str;
                return this;
            }

            public Builder clearMode() {
                this.result.hasMode = false;
                this.result.mode_ = CinemaProCwbSet.getDefaultInstance().getMode();
                return this;
            }
        }

        static {
            CinemaProCwbSet cinemaProCwbSet = new CinemaProCwbSet(true);
            defaultInstance = cinemaProCwbSet;
            CinemaPro.internalForceInit();
            cinemaProCwbSet.initFields();
        }
    }

    public static final class CinemaProAbgmChanged extends GeneratedMessageLite {
        public static final int AB_FIELD_NUMBER = 3;
        public static final int GM_FIELD_NUMBER = 4;
        public static final int LAUNCHED_BY_FIELD_NUMBER = 1;
        public static final int MODE_FIELD_NUMBER = 2;
        public static final int TARGET_FIELD_NUMBER = 5;
        private static final CinemaProAbgmChanged defaultInstance;
        private String ab_;
        private String gm_;
        private boolean hasAb;
        private boolean hasGm;
        private boolean hasLaunchedBy;
        private boolean hasMode;
        private boolean hasTarget;
        private CinemaProCommon.LaunchedBy launchedBy_;
        private int memoizedSerializedSize;
        private String mode_;
        private CinemaProSetting.WhiteBalance target_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaProAbgmChanged() {
            this.mode_ = "";
            this.ab_ = "";
            this.gm_ = "";
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaProAbgmChanged(boolean z) {
            this.mode_ = "";
            this.ab_ = "";
            this.gm_ = "";
            this.memoizedSerializedSize = -1;
        }

        public static CinemaProAbgmChanged getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaProAbgmChanged getDefaultInstanceForType() {
            return defaultInstance;
        }

        public boolean hasLaunchedBy() {
            return this.hasLaunchedBy;
        }

        public CinemaProCommon.LaunchedBy getLaunchedBy() {
            return this.launchedBy_;
        }

        public boolean hasMode() {
            return this.hasMode;
        }

        public String getMode() {
            return this.mode_;
        }

        public boolean hasAb() {
            return this.hasAb;
        }

        public String getAb() {
            return this.ab_;
        }

        public boolean hasGm() {
            return this.hasGm;
        }

        public String getGm() {
            return this.gm_;
        }

        public boolean hasTarget() {
            return this.hasTarget;
        }

        public CinemaProSetting.WhiteBalance getTarget() {
            return this.target_;
        }

        private void initFields() {
            this.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
            this.target_ = CinemaProSetting.WhiteBalance.CUSTOM;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasLaunchedBy()) {
                codedOutputStream.writeEnum(1, getLaunchedBy().getNumber());
            }
            if (hasMode()) {
                codedOutputStream.writeString(2, getMode());
            }
            if (hasAb()) {
                codedOutputStream.writeString(3, getAb());
            }
            if (hasGm()) {
                codedOutputStream.writeString(4, getGm());
            }
            if (hasTarget()) {
                codedOutputStream.writeEnum(5, getTarget().getNumber());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasLaunchedBy() ? CodedOutputStream.computeEnumSize(1, getLaunchedBy().getNumber()) : 0;
            if (hasMode()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(2, getMode());
            }
            if (hasAb()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(3, getAb());
            }
            if (hasGm()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(4, getGm());
            }
            if (hasTarget()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(5, getTarget().getNumber());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAbgmChanged parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAbgmChanged parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAbgmChanged parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAbgmChanged parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAbgmChanged parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAbgmChanged parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaProAbgmChanged parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaProAbgmChanged parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAbgmChanged parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaProAbgmChanged parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaProAbgmChanged cinemaProAbgmChanged) {
            return newBuilder().mergeFrom(cinemaProAbgmChanged);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaProAbgmChanged, Builder> {
            private CinemaProAbgmChanged result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaProAbgmChanged();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaProAbgmChanged internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaProAbgmChanged();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProAbgmChanged getDefaultInstanceForType() {
                return CinemaProAbgmChanged.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProAbgmChanged build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaProAbgmChanged buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProAbgmChanged buildPartial() {
                CinemaProAbgmChanged cinemaProAbgmChanged = this.result;
                if (cinemaProAbgmChanged == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaProAbgmChanged;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaProAbgmChanged cinemaProAbgmChanged) {
                if (cinemaProAbgmChanged == CinemaProAbgmChanged.getDefaultInstance()) {
                    return this;
                }
                if (cinemaProAbgmChanged.hasLaunchedBy()) {
                    setLaunchedBy(cinemaProAbgmChanged.getLaunchedBy());
                }
                if (cinemaProAbgmChanged.hasMode()) {
                    setMode(cinemaProAbgmChanged.getMode());
                }
                if (cinemaProAbgmChanged.hasAb()) {
                    setAb(cinemaProAbgmChanged.getAb());
                }
                if (cinemaProAbgmChanged.hasGm()) {
                    setGm(cinemaProAbgmChanged.getGm());
                }
                if (cinemaProAbgmChanged.hasTarget()) {
                    setTarget(cinemaProAbgmChanged.getTarget());
                }
                return this;
            }

            @Override // com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        return this;
                    }
                    if (tag == 8) {
                        CinemaProCommon.LaunchedBy launchedByValueOf = CinemaProCommon.LaunchedBy.valueOf(codedInputStream.readEnum());
                        if (launchedByValueOf != null) {
                            setLaunchedBy(launchedByValueOf);
                        }
                    } else if (tag == 18) {
                        setMode(codedInputStream.readString());
                    } else if (tag == 26) {
                        setAb(codedInputStream.readString());
                    } else if (tag == 34) {
                        setGm(codedInputStream.readString());
                    } else if (tag != 40) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        CinemaProSetting.WhiteBalance whiteBalanceValueOf = CinemaProSetting.WhiteBalance.valueOf(codedInputStream.readEnum());
                        if (whiteBalanceValueOf != null) {
                            setTarget(whiteBalanceValueOf);
                        }
                    }
                }
            }

            public boolean hasLaunchedBy() {
                return this.result.hasLaunchedBy();
            }

            public CinemaProCommon.LaunchedBy getLaunchedBy() {
                return this.result.getLaunchedBy();
            }

            public Builder setLaunchedBy(CinemaProCommon.LaunchedBy launchedBy) {
                launchedBy.getClass();
                this.result.hasLaunchedBy = true;
                this.result.launchedBy_ = launchedBy;
                return this;
            }

            public Builder clearLaunchedBy() {
                this.result.hasLaunchedBy = false;
                this.result.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
                return this;
            }

            public boolean hasMode() {
                return this.result.hasMode();
            }

            public String getMode() {
                return this.result.getMode();
            }

            public Builder setMode(String str) {
                str.getClass();
                this.result.hasMode = true;
                this.result.mode_ = str;
                return this;
            }

            public Builder clearMode() {
                this.result.hasMode = false;
                this.result.mode_ = CinemaProAbgmChanged.getDefaultInstance().getMode();
                return this;
            }

            public boolean hasAb() {
                return this.result.hasAb();
            }

            public String getAb() {
                return this.result.getAb();
            }

            public Builder setAb(String str) {
                str.getClass();
                this.result.hasAb = true;
                this.result.ab_ = str;
                return this;
            }

            public Builder clearAb() {
                this.result.hasAb = false;
                this.result.ab_ = CinemaProAbgmChanged.getDefaultInstance().getAb();
                return this;
            }

            public boolean hasGm() {
                return this.result.hasGm();
            }

            public String getGm() {
                return this.result.getGm();
            }

            public Builder setGm(String str) {
                str.getClass();
                this.result.hasGm = true;
                this.result.gm_ = str;
                return this;
            }

            public Builder clearGm() {
                this.result.hasGm = false;
                this.result.gm_ = CinemaProAbgmChanged.getDefaultInstance().getGm();
                return this;
            }

            public boolean hasTarget() {
                return this.result.hasTarget();
            }

            public CinemaProSetting.WhiteBalance getTarget() {
                return this.result.getTarget();
            }

            public Builder setTarget(CinemaProSetting.WhiteBalance whiteBalance) {
                whiteBalance.getClass();
                this.result.hasTarget = true;
                this.result.target_ = whiteBalance;
                return this;
            }

            public Builder clearTarget() {
                this.result.hasTarget = false;
                this.result.target_ = CinemaProSetting.WhiteBalance.CUSTOM;
                return this;
            }
        }

        static {
            CinemaProAbgmChanged cinemaProAbgmChanged = new CinemaProAbgmChanged(true);
            defaultInstance = cinemaProAbgmChanged;
            CinemaPro.internalForceInit();
            cinemaProAbgmChanged.initFields();
        }
    }

    public static final class CinemaProPhotoGrabbed extends GeneratedMessageLite {
        public static final int ENVIRONMENT_FIELD_NUMBER = 4;
        public static final int LAUNCHED_BY_FIELD_NUMBER = 1;
        public static final int MODE_FIELD_NUMBER = 2;
        public static final int SETTING_FIELD_NUMBER = 3;
        private static final CinemaProPhotoGrabbed defaultInstance;
        private CinemaProEnvironment environment_;
        private boolean hasEnvironment;
        private boolean hasLaunchedBy;
        private boolean hasMode;
        private boolean hasSetting;
        private CinemaProCommon.LaunchedBy launchedBy_;
        private int memoizedSerializedSize;
        private String mode_;
        private CinemaProSetting setting_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaProPhotoGrabbed() {
            this.mode_ = "";
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaProPhotoGrabbed(boolean z) {
            this.mode_ = "";
            this.memoizedSerializedSize = -1;
        }

        public static CinemaProPhotoGrabbed getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaProPhotoGrabbed getDefaultInstanceForType() {
            return defaultInstance;
        }

        public boolean hasLaunchedBy() {
            return this.hasLaunchedBy;
        }

        public CinemaProCommon.LaunchedBy getLaunchedBy() {
            return this.launchedBy_;
        }

        public boolean hasMode() {
            return this.hasMode;
        }

        public String getMode() {
            return this.mode_;
        }

        public boolean hasSetting() {
            return this.hasSetting;
        }

        public CinemaProSetting getSetting() {
            return this.setting_;
        }

        public boolean hasEnvironment() {
            return this.hasEnvironment;
        }

        public CinemaProEnvironment getEnvironment() {
            return this.environment_;
        }

        private void initFields() {
            this.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
            this.setting_ = CinemaProSetting.getDefaultInstance();
            this.environment_ = CinemaProEnvironment.getDefaultInstance();
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasLaunchedBy()) {
                codedOutputStream.writeEnum(1, getLaunchedBy().getNumber());
            }
            if (hasMode()) {
                codedOutputStream.writeString(2, getMode());
            }
            if (hasSetting()) {
                codedOutputStream.writeMessage(3, getSetting());
            }
            if (hasEnvironment()) {
                codedOutputStream.writeMessage(4, getEnvironment());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasLaunchedBy() ? CodedOutputStream.computeEnumSize(1, getLaunchedBy().getNumber()) : 0;
            if (hasMode()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(2, getMode());
            }
            if (hasSetting()) {
                iComputeEnumSize += CodedOutputStream.computeMessageSize(3, getSetting());
            }
            if (hasEnvironment()) {
                iComputeEnumSize += CodedOutputStream.computeMessageSize(4, getEnvironment());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProPhotoGrabbed parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProPhotoGrabbed parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProPhotoGrabbed parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProPhotoGrabbed parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProPhotoGrabbed parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProPhotoGrabbed parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaProPhotoGrabbed parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaProPhotoGrabbed parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProPhotoGrabbed parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaProPhotoGrabbed parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaProPhotoGrabbed cinemaProPhotoGrabbed) {
            return newBuilder().mergeFrom(cinemaProPhotoGrabbed);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaProPhotoGrabbed, Builder> {
            private CinemaProPhotoGrabbed result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaProPhotoGrabbed();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaProPhotoGrabbed internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaProPhotoGrabbed();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProPhotoGrabbed getDefaultInstanceForType() {
                return CinemaProPhotoGrabbed.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProPhotoGrabbed build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaProPhotoGrabbed buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProPhotoGrabbed buildPartial() {
                CinemaProPhotoGrabbed cinemaProPhotoGrabbed = this.result;
                if (cinemaProPhotoGrabbed == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaProPhotoGrabbed;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaProPhotoGrabbed cinemaProPhotoGrabbed) {
                if (cinemaProPhotoGrabbed == CinemaProPhotoGrabbed.getDefaultInstance()) {
                    return this;
                }
                if (cinemaProPhotoGrabbed.hasLaunchedBy()) {
                    setLaunchedBy(cinemaProPhotoGrabbed.getLaunchedBy());
                }
                if (cinemaProPhotoGrabbed.hasMode()) {
                    setMode(cinemaProPhotoGrabbed.getMode());
                }
                if (cinemaProPhotoGrabbed.hasSetting()) {
                    mergeSetting(cinemaProPhotoGrabbed.getSetting());
                }
                if (cinemaProPhotoGrabbed.hasEnvironment()) {
                    mergeEnvironment(cinemaProPhotoGrabbed.getEnvironment());
                }
                return this;
            }

            @Override // com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        return this;
                    }
                    if (tag == 8) {
                        CinemaProCommon.LaunchedBy launchedByValueOf = CinemaProCommon.LaunchedBy.valueOf(codedInputStream.readEnum());
                        if (launchedByValueOf != null) {
                            setLaunchedBy(launchedByValueOf);
                        }
                    } else if (tag == 18) {
                        setMode(codedInputStream.readString());
                    } else if (tag == 26) {
                        CinemaProSetting.Builder builderNewBuilder = CinemaProSetting.newBuilder();
                        if (hasSetting()) {
                            builderNewBuilder.mergeFrom(getSetting());
                        }
                        codedInputStream.readMessage(builderNewBuilder, extensionRegistryLite);
                        setSetting(builderNewBuilder.buildPartial());
                    } else if (tag != 34) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        CinemaProEnvironment.Builder builderNewBuilder2 = CinemaProEnvironment.newBuilder();
                        if (hasEnvironment()) {
                            builderNewBuilder2.mergeFrom(getEnvironment());
                        }
                        codedInputStream.readMessage(builderNewBuilder2, extensionRegistryLite);
                        setEnvironment(builderNewBuilder2.buildPartial());
                    }
                }
            }

            public boolean hasLaunchedBy() {
                return this.result.hasLaunchedBy();
            }

            public CinemaProCommon.LaunchedBy getLaunchedBy() {
                return this.result.getLaunchedBy();
            }

            public Builder setLaunchedBy(CinemaProCommon.LaunchedBy launchedBy) {
                launchedBy.getClass();
                this.result.hasLaunchedBy = true;
                this.result.launchedBy_ = launchedBy;
                return this;
            }

            public Builder clearLaunchedBy() {
                this.result.hasLaunchedBy = false;
                this.result.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
                return this;
            }

            public boolean hasMode() {
                return this.result.hasMode();
            }

            public String getMode() {
                return this.result.getMode();
            }

            public Builder setMode(String str) {
                str.getClass();
                this.result.hasMode = true;
                this.result.mode_ = str;
                return this;
            }

            public Builder clearMode() {
                this.result.hasMode = false;
                this.result.mode_ = CinemaProPhotoGrabbed.getDefaultInstance().getMode();
                return this;
            }

            public boolean hasSetting() {
                return this.result.hasSetting();
            }

            public CinemaProSetting getSetting() {
                return this.result.getSetting();
            }

            public Builder setSetting(CinemaProSetting cinemaProSetting) {
                cinemaProSetting.getClass();
                this.result.hasSetting = true;
                this.result.setting_ = cinemaProSetting;
                return this;
            }

            public Builder setSetting(CinemaProSetting.Builder builder) {
                this.result.hasSetting = true;
                this.result.setting_ = builder.build();
                return this;
            }

            public Builder mergeSetting(CinemaProSetting cinemaProSetting) {
                if (this.result.hasSetting() && this.result.setting_ != CinemaProSetting.getDefaultInstance()) {
                    CinemaProPhotoGrabbed cinemaProPhotoGrabbed = this.result;
                    cinemaProPhotoGrabbed.setting_ = CinemaProSetting.newBuilder(cinemaProPhotoGrabbed.setting_).mergeFrom(cinemaProSetting).buildPartial();
                } else {
                    this.result.setting_ = cinemaProSetting;
                }
                this.result.hasSetting = true;
                return this;
            }

            public Builder clearSetting() {
                this.result.hasSetting = false;
                this.result.setting_ = CinemaProSetting.getDefaultInstance();
                return this;
            }

            public boolean hasEnvironment() {
                return this.result.hasEnvironment();
            }

            public CinemaProEnvironment getEnvironment() {
                return this.result.getEnvironment();
            }

            public Builder setEnvironment(CinemaProEnvironment cinemaProEnvironment) {
                cinemaProEnvironment.getClass();
                this.result.hasEnvironment = true;
                this.result.environment_ = cinemaProEnvironment;
                return this;
            }

            public Builder setEnvironment(CinemaProEnvironment.Builder builder) {
                this.result.hasEnvironment = true;
                this.result.environment_ = builder.build();
                return this;
            }

            public Builder mergeEnvironment(CinemaProEnvironment cinemaProEnvironment) {
                if (this.result.hasEnvironment() && this.result.environment_ != CinemaProEnvironment.getDefaultInstance()) {
                    CinemaProPhotoGrabbed cinemaProPhotoGrabbed = this.result;
                    cinemaProPhotoGrabbed.environment_ = CinemaProEnvironment.newBuilder(cinemaProPhotoGrabbed.environment_).mergeFrom(cinemaProEnvironment).buildPartial();
                } else {
                    this.result.environment_ = cinemaProEnvironment;
                }
                this.result.hasEnvironment = true;
                return this;
            }

            public Builder clearEnvironment() {
                this.result.hasEnvironment = false;
                this.result.environment_ = CinemaProEnvironment.getDefaultInstance();
                return this;
            }
        }

        static {
            CinemaProPhotoGrabbed cinemaProPhotoGrabbed = new CinemaProPhotoGrabbed(true);
            defaultInstance = cinemaProPhotoGrabbed;
            CinemaPro.internalForceInit();
            cinemaProPhotoGrabbed.initFields();
        }
    }

    public static final class CinemaProAbgmReset extends GeneratedMessageLite {
        public static final int LAUNCHED_BY_FIELD_NUMBER = 1;
        public static final int MODE_FIELD_NUMBER = 2;
        private static final CinemaProAbgmReset defaultInstance;
        private boolean hasLaunchedBy;
        private boolean hasMode;
        private CinemaProCommon.LaunchedBy launchedBy_;
        private int memoizedSerializedSize;
        private String mode_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaProAbgmReset() {
            this.mode_ = "";
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaProAbgmReset(boolean z) {
            this.mode_ = "";
            this.memoizedSerializedSize = -1;
        }

        public static CinemaProAbgmReset getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaProAbgmReset getDefaultInstanceForType() {
            return defaultInstance;
        }

        public boolean hasLaunchedBy() {
            return this.hasLaunchedBy;
        }

        public CinemaProCommon.LaunchedBy getLaunchedBy() {
            return this.launchedBy_;
        }

        public boolean hasMode() {
            return this.hasMode;
        }

        public String getMode() {
            return this.mode_;
        }

        private void initFields() {
            this.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasLaunchedBy()) {
                codedOutputStream.writeEnum(1, getLaunchedBy().getNumber());
            }
            if (hasMode()) {
                codedOutputStream.writeString(2, getMode());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasLaunchedBy() ? CodedOutputStream.computeEnumSize(1, getLaunchedBy().getNumber()) : 0;
            if (hasMode()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(2, getMode());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAbgmReset parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAbgmReset parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAbgmReset parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAbgmReset parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAbgmReset parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAbgmReset parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaProAbgmReset parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaProAbgmReset parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProAbgmReset parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaProAbgmReset parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaProAbgmReset cinemaProAbgmReset) {
            return newBuilder().mergeFrom(cinemaProAbgmReset);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaProAbgmReset, Builder> {
            private CinemaProAbgmReset result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaProAbgmReset();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaProAbgmReset internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaProAbgmReset();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProAbgmReset getDefaultInstanceForType() {
                return CinemaProAbgmReset.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProAbgmReset build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaProAbgmReset buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProAbgmReset buildPartial() {
                CinemaProAbgmReset cinemaProAbgmReset = this.result;
                if (cinemaProAbgmReset == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaProAbgmReset;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaProAbgmReset cinemaProAbgmReset) {
                if (cinemaProAbgmReset == CinemaProAbgmReset.getDefaultInstance()) {
                    return this;
                }
                if (cinemaProAbgmReset.hasLaunchedBy()) {
                    setLaunchedBy(cinemaProAbgmReset.getLaunchedBy());
                }
                if (cinemaProAbgmReset.hasMode()) {
                    setMode(cinemaProAbgmReset.getMode());
                }
                return this;
            }

            @Override // com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        return this;
                    }
                    if (tag == 8) {
                        CinemaProCommon.LaunchedBy launchedByValueOf = CinemaProCommon.LaunchedBy.valueOf(codedInputStream.readEnum());
                        if (launchedByValueOf != null) {
                            setLaunchedBy(launchedByValueOf);
                        }
                    } else if (tag != 18) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        setMode(codedInputStream.readString());
                    }
                }
            }

            public boolean hasLaunchedBy() {
                return this.result.hasLaunchedBy();
            }

            public CinemaProCommon.LaunchedBy getLaunchedBy() {
                return this.result.getLaunchedBy();
            }

            public Builder setLaunchedBy(CinemaProCommon.LaunchedBy launchedBy) {
                launchedBy.getClass();
                this.result.hasLaunchedBy = true;
                this.result.launchedBy_ = launchedBy;
                return this;
            }

            public Builder clearLaunchedBy() {
                this.result.hasLaunchedBy = false;
                this.result.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
                return this;
            }

            public boolean hasMode() {
                return this.result.hasMode();
            }

            public String getMode() {
                return this.result.getMode();
            }

            public Builder setMode(String str) {
                str.getClass();
                this.result.hasMode = true;
                this.result.mode_ = str;
                return this;
            }

            public Builder clearMode() {
                this.result.hasMode = false;
                this.result.mode_ = CinemaProAbgmReset.getDefaultInstance().getMode();
                return this;
            }
        }

        static {
            CinemaProAbgmReset cinemaProAbgmReset = new CinemaProAbgmReset(true);
            defaultInstance = cinemaProAbgmReset;
            CinemaPro.internalForceInit();
            cinemaProAbgmReset.initFields();
        }
    }

    public static final class CinemaProDialogClosed extends GeneratedMessageLite {
        public static final int DLG_NUMBER_FIELD_NUMBER = 3;
        public static final int LAUNCHED_BY_FIELD_NUMBER = 1;
        public static final int MODE_FIELD_NUMBER = 2;
        private static final CinemaProDialogClosed defaultInstance;
        private int dlgNumber_;
        private boolean hasDlgNumber;
        private boolean hasLaunchedBy;
        private boolean hasMode;
        private CinemaProCommon.LaunchedBy launchedBy_;
        private int memoizedSerializedSize;
        private String mode_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaProDialogClosed() {
            this.mode_ = "";
            this.dlgNumber_ = 0;
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaProDialogClosed(boolean z) {
            this.mode_ = "";
            this.dlgNumber_ = 0;
            this.memoizedSerializedSize = -1;
        }

        public static CinemaProDialogClosed getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaProDialogClosed getDefaultInstanceForType() {
            return defaultInstance;
        }

        public boolean hasLaunchedBy() {
            return this.hasLaunchedBy;
        }

        public CinemaProCommon.LaunchedBy getLaunchedBy() {
            return this.launchedBy_;
        }

        public boolean hasMode() {
            return this.hasMode;
        }

        public String getMode() {
            return this.mode_;
        }

        public boolean hasDlgNumber() {
            return this.hasDlgNumber;
        }

        public int getDlgNumber() {
            return this.dlgNumber_;
        }

        private void initFields() {
            this.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasLaunchedBy()) {
                codedOutputStream.writeEnum(1, getLaunchedBy().getNumber());
            }
            if (hasMode()) {
                codedOutputStream.writeString(2, getMode());
            }
            if (hasDlgNumber()) {
                codedOutputStream.writeUInt32(3, getDlgNumber());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasLaunchedBy() ? CodedOutputStream.computeEnumSize(1, getLaunchedBy().getNumber()) : 0;
            if (hasMode()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(2, getMode());
            }
            if (hasDlgNumber()) {
                iComputeEnumSize += CodedOutputStream.computeUInt32Size(3, getDlgNumber());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProDialogClosed parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProDialogClosed parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProDialogClosed parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProDialogClosed parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProDialogClosed parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProDialogClosed parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaProDialogClosed parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaProDialogClosed parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProDialogClosed parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaProDialogClosed parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaProDialogClosed cinemaProDialogClosed) {
            return newBuilder().mergeFrom(cinemaProDialogClosed);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaProDialogClosed, Builder> {
            private CinemaProDialogClosed result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaProDialogClosed();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaProDialogClosed internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaProDialogClosed();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProDialogClosed getDefaultInstanceForType() {
                return CinemaProDialogClosed.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProDialogClosed build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaProDialogClosed buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProDialogClosed buildPartial() {
                CinemaProDialogClosed cinemaProDialogClosed = this.result;
                if (cinemaProDialogClosed == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaProDialogClosed;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaProDialogClosed cinemaProDialogClosed) {
                if (cinemaProDialogClosed == CinemaProDialogClosed.getDefaultInstance()) {
                    return this;
                }
                if (cinemaProDialogClosed.hasLaunchedBy()) {
                    setLaunchedBy(cinemaProDialogClosed.getLaunchedBy());
                }
                if (cinemaProDialogClosed.hasMode()) {
                    setMode(cinemaProDialogClosed.getMode());
                }
                if (cinemaProDialogClosed.hasDlgNumber()) {
                    setDlgNumber(cinemaProDialogClosed.getDlgNumber());
                }
                return this;
            }

            @Override // com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        return this;
                    }
                    if (tag == 8) {
                        CinemaProCommon.LaunchedBy launchedByValueOf = CinemaProCommon.LaunchedBy.valueOf(codedInputStream.readEnum());
                        if (launchedByValueOf != null) {
                            setLaunchedBy(launchedByValueOf);
                        }
                    } else if (tag == 18) {
                        setMode(codedInputStream.readString());
                    } else if (tag != 24) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        setDlgNumber(codedInputStream.readUInt32());
                    }
                }
            }

            public boolean hasLaunchedBy() {
                return this.result.hasLaunchedBy();
            }

            public CinemaProCommon.LaunchedBy getLaunchedBy() {
                return this.result.getLaunchedBy();
            }

            public Builder setLaunchedBy(CinemaProCommon.LaunchedBy launchedBy) {
                launchedBy.getClass();
                this.result.hasLaunchedBy = true;
                this.result.launchedBy_ = launchedBy;
                return this;
            }

            public Builder clearLaunchedBy() {
                this.result.hasLaunchedBy = false;
                this.result.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
                return this;
            }

            public boolean hasMode() {
                return this.result.hasMode();
            }

            public String getMode() {
                return this.result.getMode();
            }

            public Builder setMode(String str) {
                str.getClass();
                this.result.hasMode = true;
                this.result.mode_ = str;
                return this;
            }

            public Builder clearMode() {
                this.result.hasMode = false;
                this.result.mode_ = CinemaProDialogClosed.getDefaultInstance().getMode();
                return this;
            }

            public boolean hasDlgNumber() {
                return this.result.hasDlgNumber();
            }

            public int getDlgNumber() {
                return this.result.getDlgNumber();
            }

            public Builder setDlgNumber(int i) {
                this.result.hasDlgNumber = true;
                this.result.dlgNumber_ = i;
                return this;
            }

            public Builder clearDlgNumber() {
                this.result.hasDlgNumber = false;
                this.result.dlgNumber_ = 0;
                return this;
            }
        }

        static {
            CinemaProDialogClosed cinemaProDialogClosed = new CinemaProDialogClosed(true);
            defaultInstance = cinemaProDialogClosed;
            CinemaPro.internalForceInit();
            cinemaProDialogClosed.initFields();
        }
    }

    public static final class CinemaProFocusChanged extends GeneratedMessageLite {
        public static final int AF_KEY_FIELD_NUMBER = 3;
        public static final int IS_RECORDING_FIELD_NUMBER = 4;
        public static final int LAUNCHED_BY_FIELD_NUMBER = 1;
        public static final int MODE_FIELD_NUMBER = 2;
        private static final CinemaProFocusChanged defaultInstance;
        private AfKey afKey_;
        private boolean hasAfKey;
        private boolean hasIsRecording;
        private boolean hasLaunchedBy;
        private boolean hasMode;
        private boolean isRecording_;
        private CinemaProCommon.LaunchedBy launchedBy_;
        private int memoizedSerializedSize;
        private String mode_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaProFocusChanged() {
            this.mode_ = "";
            this.isRecording_ = false;
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaProFocusChanged(boolean z) {
            this.mode_ = "";
            this.isRecording_ = false;
            this.memoizedSerializedSize = -1;
        }

        public static CinemaProFocusChanged getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaProFocusChanged getDefaultInstanceForType() {
            return defaultInstance;
        }

        public enum AfKey implements Internal.EnumLite {
            POS_A(0, 0),
            POS_B(1, 1),
            VOL_PLUS(2, 2),
            VOL_MINUS(3, 3),
            UP(4, 4),
            DOWN(5, 5),
            CENTER(6, 6);

            private static Internal.EnumLiteMap<AfKey> internalValueMap = new Internal.EnumLiteMap<AfKey>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaPro.CinemaProFocusChanged.AfKey.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public AfKey findValueByNumber(int i) {
                    return AfKey.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static AfKey valueOf(int i) {
                switch (i) {
                    case 0:
                        return POS_A;
                    case 1:
                        return POS_B;
                    case 2:
                        return VOL_PLUS;
                    case 3:
                        return VOL_MINUS;
                    case 4:
                        return UP;
                    case 5:
                        return DOWN;
                    case 6:
                        return CENTER;
                    default:
                        return null;
                }
            }

            public static Internal.EnumLiteMap<AfKey> internalGetValueMap() {
                return internalValueMap;
            }

            AfKey(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public boolean hasLaunchedBy() {
            return this.hasLaunchedBy;
        }

        public CinemaProCommon.LaunchedBy getLaunchedBy() {
            return this.launchedBy_;
        }

        public boolean hasMode() {
            return this.hasMode;
        }

        public String getMode() {
            return this.mode_;
        }

        public boolean hasAfKey() {
            return this.hasAfKey;
        }

        public AfKey getAfKey() {
            return this.afKey_;
        }

        public boolean hasIsRecording() {
            return this.hasIsRecording;
        }

        public boolean getIsRecording() {
            return this.isRecording_;
        }

        private void initFields() {
            this.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
            this.afKey_ = AfKey.POS_A;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasLaunchedBy()) {
                codedOutputStream.writeEnum(1, getLaunchedBy().getNumber());
            }
            if (hasMode()) {
                codedOutputStream.writeString(2, getMode());
            }
            if (hasAfKey()) {
                codedOutputStream.writeEnum(3, getAfKey().getNumber());
            }
            if (hasIsRecording()) {
                codedOutputStream.writeBool(4, getIsRecording());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasLaunchedBy() ? CodedOutputStream.computeEnumSize(1, getLaunchedBy().getNumber()) : 0;
            if (hasMode()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(2, getMode());
            }
            if (hasAfKey()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(3, getAfKey().getNumber());
            }
            if (hasIsRecording()) {
                iComputeEnumSize += CodedOutputStream.computeBoolSize(4, getIsRecording());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProFocusChanged parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProFocusChanged parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProFocusChanged parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProFocusChanged parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProFocusChanged parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProFocusChanged parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaProFocusChanged parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaProFocusChanged parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProFocusChanged parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaProFocusChanged parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaProFocusChanged cinemaProFocusChanged) {
            return newBuilder().mergeFrom(cinemaProFocusChanged);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaProFocusChanged, Builder> {
            private CinemaProFocusChanged result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaProFocusChanged();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaProFocusChanged internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaProFocusChanged();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProFocusChanged getDefaultInstanceForType() {
                return CinemaProFocusChanged.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProFocusChanged build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaProFocusChanged buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProFocusChanged buildPartial() {
                CinemaProFocusChanged cinemaProFocusChanged = this.result;
                if (cinemaProFocusChanged == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaProFocusChanged;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaProFocusChanged cinemaProFocusChanged) {
                if (cinemaProFocusChanged == CinemaProFocusChanged.getDefaultInstance()) {
                    return this;
                }
                if (cinemaProFocusChanged.hasLaunchedBy()) {
                    setLaunchedBy(cinemaProFocusChanged.getLaunchedBy());
                }
                if (cinemaProFocusChanged.hasMode()) {
                    setMode(cinemaProFocusChanged.getMode());
                }
                if (cinemaProFocusChanged.hasAfKey()) {
                    setAfKey(cinemaProFocusChanged.getAfKey());
                }
                if (cinemaProFocusChanged.hasIsRecording()) {
                    setIsRecording(cinemaProFocusChanged.getIsRecording());
                }
                return this;
            }

            @Override // com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        return this;
                    }
                    if (tag == 8) {
                        CinemaProCommon.LaunchedBy launchedByValueOf = CinemaProCommon.LaunchedBy.valueOf(codedInputStream.readEnum());
                        if (launchedByValueOf != null) {
                            setLaunchedBy(launchedByValueOf);
                        }
                    } else if (tag == 18) {
                        setMode(codedInputStream.readString());
                    } else if (tag == 24) {
                        AfKey afKeyValueOf = AfKey.valueOf(codedInputStream.readEnum());
                        if (afKeyValueOf != null) {
                            setAfKey(afKeyValueOf);
                        }
                    } else if (tag != 32) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        setIsRecording(codedInputStream.readBool());
                    }
                }
            }

            public boolean hasLaunchedBy() {
                return this.result.hasLaunchedBy();
            }

            public CinemaProCommon.LaunchedBy getLaunchedBy() {
                return this.result.getLaunchedBy();
            }

            public Builder setLaunchedBy(CinemaProCommon.LaunchedBy launchedBy) {
                launchedBy.getClass();
                this.result.hasLaunchedBy = true;
                this.result.launchedBy_ = launchedBy;
                return this;
            }

            public Builder clearLaunchedBy() {
                this.result.hasLaunchedBy = false;
                this.result.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
                return this;
            }

            public boolean hasMode() {
                return this.result.hasMode();
            }

            public String getMode() {
                return this.result.getMode();
            }

            public Builder setMode(String str) {
                str.getClass();
                this.result.hasMode = true;
                this.result.mode_ = str;
                return this;
            }

            public Builder clearMode() {
                this.result.hasMode = false;
                this.result.mode_ = CinemaProFocusChanged.getDefaultInstance().getMode();
                return this;
            }

            public boolean hasAfKey() {
                return this.result.hasAfKey();
            }

            public AfKey getAfKey() {
                return this.result.getAfKey();
            }

            public Builder setAfKey(AfKey afKey) {
                afKey.getClass();
                this.result.hasAfKey = true;
                this.result.afKey_ = afKey;
                return this;
            }

            public Builder clearAfKey() {
                this.result.hasAfKey = false;
                this.result.afKey_ = AfKey.POS_A;
                return this;
            }

            public boolean hasIsRecording() {
                return this.result.hasIsRecording();
            }

            public boolean getIsRecording() {
                return this.result.getIsRecording();
            }

            public Builder setIsRecording(boolean z) {
                this.result.hasIsRecording = true;
                this.result.isRecording_ = z;
                return this;
            }

            public Builder clearIsRecording() {
                this.result.hasIsRecording = false;
                this.result.isRecording_ = false;
                return this;
            }
        }

        static {
            CinemaProFocusChanged cinemaProFocusChanged = new CinemaProFocusChanged(true);
            defaultInstance = cinemaProFocusChanged;
            CinemaPro.internalForceInit();
            cinemaProFocusChanged.initFields();
        }
    }

    public static final class CinemaProMemory extends GeneratedMessageLite {
        public static final int ACTION_FIELD_NUMBER = 4;
        public static final int LAUNCHED_BY_FIELD_NUMBER = 1;
        public static final int MEMORY_OR_RECALL_FIELD_NUMBER = 5;
        public static final int MODE_FIELD_NUMBER = 2;
        public static final int SETTING_FIELD_NUMBER = 3;
        private static final CinemaProMemory defaultInstance;
        private String action_;
        private boolean hasAction;
        private boolean hasLaunchedBy;
        private boolean hasMemoryOrRecall;
        private boolean hasMode;
        private boolean hasSetting;
        private CinemaProCommon.LaunchedBy launchedBy_;
        private int memoizedSerializedSize;
        private String memoryOrRecall_;
        private String mode_;
        private CinemaProSetting setting_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaProMemory() {
            this.mode_ = "";
            this.action_ = "";
            this.memoryOrRecall_ = "";
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaProMemory(boolean z) {
            this.mode_ = "";
            this.action_ = "";
            this.memoryOrRecall_ = "";
            this.memoizedSerializedSize = -1;
        }

        public static CinemaProMemory getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaProMemory getDefaultInstanceForType() {
            return defaultInstance;
        }

        public boolean hasLaunchedBy() {
            return this.hasLaunchedBy;
        }

        public CinemaProCommon.LaunchedBy getLaunchedBy() {
            return this.launchedBy_;
        }

        public boolean hasMode() {
            return this.hasMode;
        }

        public String getMode() {
            return this.mode_;
        }

        public boolean hasSetting() {
            return this.hasSetting;
        }

        public CinemaProSetting getSetting() {
            return this.setting_;
        }

        public boolean hasAction() {
            return this.hasAction;
        }

        public String getAction() {
            return this.action_;
        }

        public boolean hasMemoryOrRecall() {
            return this.hasMemoryOrRecall;
        }

        public String getMemoryOrRecall() {
            return this.memoryOrRecall_;
        }

        private void initFields() {
            this.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
            this.setting_ = CinemaProSetting.getDefaultInstance();
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasLaunchedBy()) {
                codedOutputStream.writeEnum(1, getLaunchedBy().getNumber());
            }
            if (hasMode()) {
                codedOutputStream.writeString(2, getMode());
            }
            if (hasSetting()) {
                codedOutputStream.writeMessage(3, getSetting());
            }
            if (hasAction()) {
                codedOutputStream.writeString(4, getAction());
            }
            if (hasMemoryOrRecall()) {
                codedOutputStream.writeString(5, getMemoryOrRecall());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasLaunchedBy() ? CodedOutputStream.computeEnumSize(1, getLaunchedBy().getNumber()) : 0;
            if (hasMode()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(2, getMode());
            }
            if (hasSetting()) {
                iComputeEnumSize += CodedOutputStream.computeMessageSize(3, getSetting());
            }
            if (hasAction()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(4, getAction());
            }
            if (hasMemoryOrRecall()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(5, getMemoryOrRecall());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProMemory parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProMemory parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProMemory parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProMemory parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProMemory parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProMemory parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaProMemory parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaProMemory parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaProMemory parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaProMemory parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaProMemory cinemaProMemory) {
            return newBuilder().mergeFrom(cinemaProMemory);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaProMemory, Builder> {
            private CinemaProMemory result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaProMemory();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaProMemory internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaProMemory();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProMemory getDefaultInstanceForType() {
                return CinemaProMemory.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProMemory build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaProMemory buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaProMemory buildPartial() {
                CinemaProMemory cinemaProMemory = this.result;
                if (cinemaProMemory == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaProMemory;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaProMemory cinemaProMemory) {
                if (cinemaProMemory == CinemaProMemory.getDefaultInstance()) {
                    return this;
                }
                if (cinemaProMemory.hasLaunchedBy()) {
                    setLaunchedBy(cinemaProMemory.getLaunchedBy());
                }
                if (cinemaProMemory.hasMode()) {
                    setMode(cinemaProMemory.getMode());
                }
                if (cinemaProMemory.hasSetting()) {
                    mergeSetting(cinemaProMemory.getSetting());
                }
                if (cinemaProMemory.hasAction()) {
                    setAction(cinemaProMemory.getAction());
                }
                if (cinemaProMemory.hasMemoryOrRecall()) {
                    setMemoryOrRecall(cinemaProMemory.getMemoryOrRecall());
                }
                return this;
            }

            @Override // com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        return this;
                    }
                    if (tag == 8) {
                        CinemaProCommon.LaunchedBy launchedByValueOf = CinemaProCommon.LaunchedBy.valueOf(codedInputStream.readEnum());
                        if (launchedByValueOf != null) {
                            setLaunchedBy(launchedByValueOf);
                        }
                    } else if (tag == 18) {
                        setMode(codedInputStream.readString());
                    } else if (tag == 26) {
                        CinemaProSetting.Builder builderNewBuilder = CinemaProSetting.newBuilder();
                        if (hasSetting()) {
                            builderNewBuilder.mergeFrom(getSetting());
                        }
                        codedInputStream.readMessage(builderNewBuilder, extensionRegistryLite);
                        setSetting(builderNewBuilder.buildPartial());
                    } else if (tag == 34) {
                        setAction(codedInputStream.readString());
                    } else if (tag != 42) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        setMemoryOrRecall(codedInputStream.readString());
                    }
                }
            }

            public boolean hasLaunchedBy() {
                return this.result.hasLaunchedBy();
            }

            public CinemaProCommon.LaunchedBy getLaunchedBy() {
                return this.result.getLaunchedBy();
            }

            public Builder setLaunchedBy(CinemaProCommon.LaunchedBy launchedBy) {
                launchedBy.getClass();
                this.result.hasLaunchedBy = true;
                this.result.launchedBy_ = launchedBy;
                return this;
            }

            public Builder clearLaunchedBy() {
                this.result.hasLaunchedBy = false;
                this.result.launchedBy_ = CinemaProCommon.LaunchedBy.HOME;
                return this;
            }

            public boolean hasMode() {
                return this.result.hasMode();
            }

            public String getMode() {
                return this.result.getMode();
            }

            public Builder setMode(String str) {
                str.getClass();
                this.result.hasMode = true;
                this.result.mode_ = str;
                return this;
            }

            public Builder clearMode() {
                this.result.hasMode = false;
                this.result.mode_ = CinemaProMemory.getDefaultInstance().getMode();
                return this;
            }

            public boolean hasSetting() {
                return this.result.hasSetting();
            }

            public CinemaProSetting getSetting() {
                return this.result.getSetting();
            }

            public Builder setSetting(CinemaProSetting cinemaProSetting) {
                cinemaProSetting.getClass();
                this.result.hasSetting = true;
                this.result.setting_ = cinemaProSetting;
                return this;
            }

            public Builder setSetting(CinemaProSetting.Builder builder) {
                this.result.hasSetting = true;
                this.result.setting_ = builder.build();
                return this;
            }

            public Builder mergeSetting(CinemaProSetting cinemaProSetting) {
                if (this.result.hasSetting() && this.result.setting_ != CinemaProSetting.getDefaultInstance()) {
                    CinemaProMemory cinemaProMemory = this.result;
                    cinemaProMemory.setting_ = CinemaProSetting.newBuilder(cinemaProMemory.setting_).mergeFrom(cinemaProSetting).buildPartial();
                } else {
                    this.result.setting_ = cinemaProSetting;
                }
                this.result.hasSetting = true;
                return this;
            }

            public Builder clearSetting() {
                this.result.hasSetting = false;
                this.result.setting_ = CinemaProSetting.getDefaultInstance();
                return this;
            }

            public boolean hasAction() {
                return this.result.hasAction();
            }

            public String getAction() {
                return this.result.getAction();
            }

            public Builder setAction(String str) {
                str.getClass();
                this.result.hasAction = true;
                this.result.action_ = str;
                return this;
            }

            public Builder clearAction() {
                this.result.hasAction = false;
                this.result.action_ = CinemaProMemory.getDefaultInstance().getAction();
                return this;
            }

            public boolean hasMemoryOrRecall() {
                return this.result.hasMemoryOrRecall();
            }

            public String getMemoryOrRecall() {
                return this.result.getMemoryOrRecall();
            }

            public Builder setMemoryOrRecall(String str) {
                str.getClass();
                this.result.hasMemoryOrRecall = true;
                this.result.memoryOrRecall_ = str;
                return this;
            }

            public Builder clearMemoryOrRecall() {
                this.result.hasMemoryOrRecall = false;
                this.result.memoryOrRecall_ = CinemaProMemory.getDefaultInstance().getMemoryOrRecall();
                return this;
            }
        }

        static {
            CinemaProMemory cinemaProMemory = new CinemaProMemory(true);
            defaultInstance = cinemaProMemory;
            CinemaPro.internalForceInit();
            cinemaProMemory.initFields();
        }
    }
}
