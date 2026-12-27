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
public final class CinemaProArchive {
    public static void internalForceInit() {
    }

    public static void registerAllExtensions(ExtensionRegistryLite extensionRegistryLite) {
    }

    private CinemaProArchive() {
    }

    public static final class CinemaArchiveCommon extends GeneratedMessageLite {
        private static final CinemaArchiveCommon defaultInstance;
        private int memoizedSerializedSize;

        private void initFields() {
        }

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaArchiveCommon() {
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaArchiveCommon(boolean z) {
            this.memoizedSerializedSize = -1;
        }

        public static CinemaArchiveCommon getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaArchiveCommon getDefaultInstanceForType() {
            return defaultInstance;
        }

        public enum ScreenName implements Internal.EnumLite {
            CAMERA(0, 0),
            ALBUM(1, 1),
            APP_SHORTCUT(2, 2),
            TOP(3, 3),
            PROJECT_LIST(4, 4),
            PROJECT_PICKER(5, 5),
            CLIP_LIST(6, 6),
            CLIP_SCREEN_GRAB_LIST(7, 7),
            FINAL_FILM_LIST(8, 8),
            FINAL_FILM_SCREEN_GRAB_LIST(9, 9),
            CLIP_PLAYER(10, 10),
            CLIP_SCREEN_GRAB_PLAYER(11, 11),
            FINAL_FILM_PLAYER(12, 12),
            FINAL_FILM_SCREEN_GRAB_PLAYER(13, 13),
            CLIP_EDITOR(14, 14),
            FINAL_FILM_EDITOR(15, 15),
            UNKNOWN(16, 16);

            private static Internal.EnumLiteMap<ScreenName> internalValueMap = new Internal.EnumLiteMap<ScreenName>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaProArchive.CinemaArchiveCommon.ScreenName.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public ScreenName findValueByNumber(int i) {
                    return ScreenName.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static ScreenName valueOf(int i) {
                switch (i) {
                    case 0:
                        return CAMERA;
                    case 1:
                        return ALBUM;
                    case 2:
                        return APP_SHORTCUT;
                    case 3:
                        return TOP;
                    case 4:
                        return PROJECT_LIST;
                    case 5:
                        return PROJECT_PICKER;
                    case 6:
                        return CLIP_LIST;
                    case 7:
                        return CLIP_SCREEN_GRAB_LIST;
                    case 8:
                        return FINAL_FILM_LIST;
                    case 9:
                        return FINAL_FILM_SCREEN_GRAB_LIST;
                    case 10:
                        return CLIP_PLAYER;
                    case 11:
                        return CLIP_SCREEN_GRAB_PLAYER;
                    case 12:
                        return FINAL_FILM_PLAYER;
                    case 13:
                        return FINAL_FILM_SCREEN_GRAB_PLAYER;
                    case 14:
                        return CLIP_EDITOR;
                    case 15:
                        return FINAL_FILM_EDITOR;
                    case 16:
                        return UNKNOWN;
                    default:
                        return null;
                }
            }

            public static Internal.EnumLiteMap<ScreenName> internalGetValueMap() {
                return internalValueMap;
            }

            ScreenName(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum ContentType implements Internal.EnumLite {
            CLIP(0, 0),
            FINAL_FILM(1, 1),
            CLIP_SCREEN_GRAB(2, 2),
            FINAL_FILM_SCREEN_GRAB(3, 3),
            PROJECT(4, 4),
            CONTENTTYPE_UNKNOWN(5, 5);

            private static Internal.EnumLiteMap<ContentType> internalValueMap = new Internal.EnumLiteMap<ContentType>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaProArchive.CinemaArchiveCommon.ContentType.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public ContentType findValueByNumber(int i) {
                    return ContentType.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static ContentType valueOf(int i) {
                if (i == 0) {
                    return CLIP;
                }
                if (i == 1) {
                    return FINAL_FILM;
                }
                if (i == 2) {
                    return CLIP_SCREEN_GRAB;
                }
                if (i == 3) {
                    return FINAL_FILM_SCREEN_GRAB;
                }
                if (i == 4) {
                    return PROJECT;
                }
                if (i != 5) {
                    return null;
                }
                return CONTENTTYPE_UNKNOWN;
            }

            public static Internal.EnumLiteMap<ContentType> internalGetValueMap() {
                return internalValueMap;
            }

            ContentType(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum DestinationToSave implements Internal.EnumLite {
            EMMC(0, 0),
            SDCARD(1, 1);

            private static Internal.EnumLiteMap<DestinationToSave> internalValueMap = new Internal.EnumLiteMap<DestinationToSave>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaProArchive.CinemaArchiveCommon.DestinationToSave.1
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
        public static CinemaArchiveCommon parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveCommon parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveCommon parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveCommon parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveCommon parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveCommon parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaArchiveCommon parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaArchiveCommon parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveCommon parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaArchiveCommon parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaArchiveCommon cinemaArchiveCommon) {
            return newBuilder().mergeFrom(cinemaArchiveCommon);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaArchiveCommon, Builder> {
            private CinemaArchiveCommon result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaArchiveCommon();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaArchiveCommon internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaArchiveCommon();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveCommon getDefaultInstanceForType() {
                return CinemaArchiveCommon.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveCommon build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaArchiveCommon buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveCommon buildPartial() {
                CinemaArchiveCommon cinemaArchiveCommon = this.result;
                if (cinemaArchiveCommon == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaArchiveCommon;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaArchiveCommon cinemaArchiveCommon) {
                CinemaArchiveCommon.getDefaultInstance();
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
            CinemaArchiveCommon cinemaArchiveCommon = new CinemaArchiveCommon(true);
            defaultInstance = cinemaArchiveCommon;
            CinemaProArchive.internalForceInit();
            cinemaArchiveCommon.initFields();
        }
    }

    public static final class CinemaArchiveLaunched extends GeneratedMessageLite {
        public static final int LAUNCHED_FROM_FIELD_NUMBER = 1;
        public static final int NUMBER_OF_FINAL_FILMS_FIELD_NUMBER = 2;
        public static final int NUMBER_OF_PROJECTS_FIELD_NUMBER = 3;
        private static final CinemaArchiveLaunched defaultInstance;
        private boolean hasLaunchedFrom;
        private boolean hasNumberOfFinalFilms;
        private boolean hasNumberOfProjects;
        private CinemaArchiveCommon.ScreenName launchedFrom_;
        private int memoizedSerializedSize;
        private int numberOfFinalFilms_;
        private int numberOfProjects_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaArchiveLaunched() {
            this.numberOfFinalFilms_ = 0;
            this.numberOfProjects_ = 0;
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaArchiveLaunched(boolean z) {
            this.numberOfFinalFilms_ = 0;
            this.numberOfProjects_ = 0;
            this.memoizedSerializedSize = -1;
        }

        public static CinemaArchiveLaunched getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaArchiveLaunched getDefaultInstanceForType() {
            return defaultInstance;
        }

        public boolean hasLaunchedFrom() {
            return this.hasLaunchedFrom;
        }

        public CinemaArchiveCommon.ScreenName getLaunchedFrom() {
            return this.launchedFrom_;
        }

        public boolean hasNumberOfFinalFilms() {
            return this.hasNumberOfFinalFilms;
        }

        public int getNumberOfFinalFilms() {
            return this.numberOfFinalFilms_;
        }

        public boolean hasNumberOfProjects() {
            return this.hasNumberOfProjects;
        }

        public int getNumberOfProjects() {
            return this.numberOfProjects_;
        }

        private void initFields() {
            this.launchedFrom_ = CinemaArchiveCommon.ScreenName.CAMERA;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasLaunchedFrom()) {
                codedOutputStream.writeEnum(1, getLaunchedFrom().getNumber());
            }
            if (hasNumberOfFinalFilms()) {
                codedOutputStream.writeInt32(2, getNumberOfFinalFilms());
            }
            if (hasNumberOfProjects()) {
                codedOutputStream.writeInt32(3, getNumberOfProjects());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasLaunchedFrom() ? CodedOutputStream.computeEnumSize(1, getLaunchedFrom().getNumber()) : 0;
            if (hasNumberOfFinalFilms()) {
                iComputeEnumSize += CodedOutputStream.computeInt32Size(2, getNumberOfFinalFilms());
            }
            if (hasNumberOfProjects()) {
                iComputeEnumSize += CodedOutputStream.computeInt32Size(3, getNumberOfProjects());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveLaunched parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveLaunched parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveLaunched parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveLaunched parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveLaunched parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveLaunched parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaArchiveLaunched parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaArchiveLaunched parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveLaunched parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaArchiveLaunched parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaArchiveLaunched cinemaArchiveLaunched) {
            return newBuilder().mergeFrom(cinemaArchiveLaunched);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaArchiveLaunched, Builder> {
            private CinemaArchiveLaunched result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaArchiveLaunched();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaArchiveLaunched internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaArchiveLaunched();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveLaunched getDefaultInstanceForType() {
                return CinemaArchiveLaunched.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveLaunched build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaArchiveLaunched buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveLaunched buildPartial() {
                CinemaArchiveLaunched cinemaArchiveLaunched = this.result;
                if (cinemaArchiveLaunched == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaArchiveLaunched;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaArchiveLaunched cinemaArchiveLaunched) {
                if (cinemaArchiveLaunched == CinemaArchiveLaunched.getDefaultInstance()) {
                    return this;
                }
                if (cinemaArchiveLaunched.hasLaunchedFrom()) {
                    setLaunchedFrom(cinemaArchiveLaunched.getLaunchedFrom());
                }
                if (cinemaArchiveLaunched.hasNumberOfFinalFilms()) {
                    setNumberOfFinalFilms(cinemaArchiveLaunched.getNumberOfFinalFilms());
                }
                if (cinemaArchiveLaunched.hasNumberOfProjects()) {
                    setNumberOfProjects(cinemaArchiveLaunched.getNumberOfProjects());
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
                        CinemaArchiveCommon.ScreenName screenNameValueOf = CinemaArchiveCommon.ScreenName.valueOf(codedInputStream.readEnum());
                        if (screenNameValueOf != null) {
                            setLaunchedFrom(screenNameValueOf);
                        }
                    } else if (tag == 16) {
                        setNumberOfFinalFilms(codedInputStream.readInt32());
                    } else if (tag != 24) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        setNumberOfProjects(codedInputStream.readInt32());
                    }
                }
            }

            public boolean hasLaunchedFrom() {
                return this.result.hasLaunchedFrom();
            }

            public CinemaArchiveCommon.ScreenName getLaunchedFrom() {
                return this.result.getLaunchedFrom();
            }

            public Builder setLaunchedFrom(CinemaArchiveCommon.ScreenName screenName) {
                screenName.getClass();
                this.result.hasLaunchedFrom = true;
                this.result.launchedFrom_ = screenName;
                return this;
            }

            public Builder clearLaunchedFrom() {
                this.result.hasLaunchedFrom = false;
                this.result.launchedFrom_ = CinemaArchiveCommon.ScreenName.CAMERA;
                return this;
            }

            public boolean hasNumberOfFinalFilms() {
                return this.result.hasNumberOfFinalFilms();
            }

            public int getNumberOfFinalFilms() {
                return this.result.getNumberOfFinalFilms();
            }

            public Builder setNumberOfFinalFilms(int i) {
                this.result.hasNumberOfFinalFilms = true;
                this.result.numberOfFinalFilms_ = i;
                return this;
            }

            public Builder clearNumberOfFinalFilms() {
                this.result.hasNumberOfFinalFilms = false;
                this.result.numberOfFinalFilms_ = 0;
                return this;
            }

            public boolean hasNumberOfProjects() {
                return this.result.hasNumberOfProjects();
            }

            public int getNumberOfProjects() {
                return this.result.getNumberOfProjects();
            }

            public Builder setNumberOfProjects(int i) {
                this.result.hasNumberOfProjects = true;
                this.result.numberOfProjects_ = i;
                return this;
            }

            public Builder clearNumberOfProjects() {
                this.result.hasNumberOfProjects = false;
                this.result.numberOfProjects_ = 0;
                return this;
            }
        }

        static {
            CinemaArchiveLaunched cinemaArchiveLaunched = new CinemaArchiveLaunched(true);
            defaultInstance = cinemaArchiveLaunched;
            CinemaProArchive.internalForceInit();
            cinemaArchiveLaunched.initFields();
        }
    }

    public static final class CinemaArchiveScreenChanged extends GeneratedMessageLite {
        public static final int NUMBER_OF_CONTENTS_FIELD_NUMBER = 3;
        public static final int SCREEN_FROM_FIELD_NUMBER = 2;
        public static final int SCREEN_TO_FIELD_NUMBER = 1;
        private static final CinemaArchiveScreenChanged defaultInstance;
        private boolean hasNumberOfContents;
        private boolean hasScreenFrom;
        private boolean hasScreenTo;
        private int memoizedSerializedSize;
        private int numberOfContents_;
        private CinemaArchiveCommon.ScreenName screenFrom_;
        private CinemaArchiveCommon.ScreenName screenTo_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaArchiveScreenChanged() {
            this.numberOfContents_ = 0;
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaArchiveScreenChanged(boolean z) {
            this.numberOfContents_ = 0;
            this.memoizedSerializedSize = -1;
        }

        public static CinemaArchiveScreenChanged getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaArchiveScreenChanged getDefaultInstanceForType() {
            return defaultInstance;
        }

        public boolean hasScreenTo() {
            return this.hasScreenTo;
        }

        public CinemaArchiveCommon.ScreenName getScreenTo() {
            return this.screenTo_;
        }

        public boolean hasScreenFrom() {
            return this.hasScreenFrom;
        }

        public CinemaArchiveCommon.ScreenName getScreenFrom() {
            return this.screenFrom_;
        }

        public boolean hasNumberOfContents() {
            return this.hasNumberOfContents;
        }

        public int getNumberOfContents() {
            return this.numberOfContents_;
        }

        private void initFields() {
            this.screenTo_ = CinemaArchiveCommon.ScreenName.CAMERA;
            this.screenFrom_ = CinemaArchiveCommon.ScreenName.CAMERA;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasScreenTo()) {
                codedOutputStream.writeEnum(1, getScreenTo().getNumber());
            }
            if (hasScreenFrom()) {
                codedOutputStream.writeEnum(2, getScreenFrom().getNumber());
            }
            if (hasNumberOfContents()) {
                codedOutputStream.writeInt32(3, getNumberOfContents());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasScreenTo() ? CodedOutputStream.computeEnumSize(1, getScreenTo().getNumber()) : 0;
            if (hasScreenFrom()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(2, getScreenFrom().getNumber());
            }
            if (hasNumberOfContents()) {
                iComputeEnumSize += CodedOutputStream.computeInt32Size(3, getNumberOfContents());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveScreenChanged parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveScreenChanged parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveScreenChanged parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveScreenChanged parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveScreenChanged parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveScreenChanged parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaArchiveScreenChanged parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaArchiveScreenChanged parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveScreenChanged parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaArchiveScreenChanged parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaArchiveScreenChanged cinemaArchiveScreenChanged) {
            return newBuilder().mergeFrom(cinemaArchiveScreenChanged);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaArchiveScreenChanged, Builder> {
            private CinemaArchiveScreenChanged result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaArchiveScreenChanged();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaArchiveScreenChanged internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaArchiveScreenChanged();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveScreenChanged getDefaultInstanceForType() {
                return CinemaArchiveScreenChanged.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveScreenChanged build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaArchiveScreenChanged buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveScreenChanged buildPartial() {
                CinemaArchiveScreenChanged cinemaArchiveScreenChanged = this.result;
                if (cinemaArchiveScreenChanged == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaArchiveScreenChanged;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaArchiveScreenChanged cinemaArchiveScreenChanged) {
                if (cinemaArchiveScreenChanged == CinemaArchiveScreenChanged.getDefaultInstance()) {
                    return this;
                }
                if (cinemaArchiveScreenChanged.hasScreenTo()) {
                    setScreenTo(cinemaArchiveScreenChanged.getScreenTo());
                }
                if (cinemaArchiveScreenChanged.hasScreenFrom()) {
                    setScreenFrom(cinemaArchiveScreenChanged.getScreenFrom());
                }
                if (cinemaArchiveScreenChanged.hasNumberOfContents()) {
                    setNumberOfContents(cinemaArchiveScreenChanged.getNumberOfContents());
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
                        CinemaArchiveCommon.ScreenName screenNameValueOf = CinemaArchiveCommon.ScreenName.valueOf(codedInputStream.readEnum());
                        if (screenNameValueOf != null) {
                            setScreenTo(screenNameValueOf);
                        }
                    } else if (tag == 16) {
                        CinemaArchiveCommon.ScreenName screenNameValueOf2 = CinemaArchiveCommon.ScreenName.valueOf(codedInputStream.readEnum());
                        if (screenNameValueOf2 != null) {
                            setScreenFrom(screenNameValueOf2);
                        }
                    } else if (tag != 24) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        setNumberOfContents(codedInputStream.readInt32());
                    }
                }
            }

            public boolean hasScreenTo() {
                return this.result.hasScreenTo();
            }

            public CinemaArchiveCommon.ScreenName getScreenTo() {
                return this.result.getScreenTo();
            }

            public Builder setScreenTo(CinemaArchiveCommon.ScreenName screenName) {
                screenName.getClass();
                this.result.hasScreenTo = true;
                this.result.screenTo_ = screenName;
                return this;
            }

            public Builder clearScreenTo() {
                this.result.hasScreenTo = false;
                this.result.screenTo_ = CinemaArchiveCommon.ScreenName.CAMERA;
                return this;
            }

            public boolean hasScreenFrom() {
                return this.result.hasScreenFrom();
            }

            public CinemaArchiveCommon.ScreenName getScreenFrom() {
                return this.result.getScreenFrom();
            }

            public Builder setScreenFrom(CinemaArchiveCommon.ScreenName screenName) {
                screenName.getClass();
                this.result.hasScreenFrom = true;
                this.result.screenFrom_ = screenName;
                return this;
            }

            public Builder clearScreenFrom() {
                this.result.hasScreenFrom = false;
                this.result.screenFrom_ = CinemaArchiveCommon.ScreenName.CAMERA;
                return this;
            }

            public boolean hasNumberOfContents() {
                return this.result.hasNumberOfContents();
            }

            public int getNumberOfContents() {
                return this.result.getNumberOfContents();
            }

            public Builder setNumberOfContents(int i) {
                this.result.hasNumberOfContents = true;
                this.result.numberOfContents_ = i;
                return this;
            }

            public Builder clearNumberOfContents() {
                this.result.hasNumberOfContents = false;
                this.result.numberOfContents_ = 0;
                return this;
            }
        }

        static {
            CinemaArchiveScreenChanged cinemaArchiveScreenChanged = new CinemaArchiveScreenChanged(true);
            defaultInstance = cinemaArchiveScreenChanged;
            CinemaProArchive.internalForceInit();
            cinemaArchiveScreenChanged.initFields();
        }
    }

    public static final class CinemaArchiveFilmCreated extends GeneratedMessageLite {
        public static final int EVENT_TYPE_FIELD_NUMBER = 2;
        public static final int NUMBER_OF_CONTENTS_FIELD_NUMBER = 1;
        private static final CinemaArchiveFilmCreated defaultInstance;
        private CombineEventType eventType_;
        private boolean hasEventType;
        private boolean hasNumberOfContents;
        private int memoizedSerializedSize;
        private int numberOfContents_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaArchiveFilmCreated() {
            this.numberOfContents_ = 0;
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaArchiveFilmCreated(boolean z) {
            this.numberOfContents_ = 0;
            this.memoizedSerializedSize = -1;
        }

        public static CinemaArchiveFilmCreated getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaArchiveFilmCreated getDefaultInstanceForType() {
            return defaultInstance;
        }

        public enum CombineEventType implements Internal.EnumLite {
            START(0, 0),
            CANCEL(1, 1),
            FINISH(2, 2),
            ERROR(3, 3),
            UNKNOWN(4, 4);

            private static Internal.EnumLiteMap<CombineEventType> internalValueMap = new Internal.EnumLiteMap<CombineEventType>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaProArchive.CinemaArchiveFilmCreated.CombineEventType.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public CombineEventType findValueByNumber(int i) {
                    return CombineEventType.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static CombineEventType valueOf(int i) {
                if (i == 0) {
                    return START;
                }
                if (i == 1) {
                    return CANCEL;
                }
                if (i == 2) {
                    return FINISH;
                }
                if (i == 3) {
                    return ERROR;
                }
                if (i != 4) {
                    return null;
                }
                return UNKNOWN;
            }

            public static Internal.EnumLiteMap<CombineEventType> internalGetValueMap() {
                return internalValueMap;
            }

            CombineEventType(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public boolean hasNumberOfContents() {
            return this.hasNumberOfContents;
        }

        public int getNumberOfContents() {
            return this.numberOfContents_;
        }

        public boolean hasEventType() {
            return this.hasEventType;
        }

        public CombineEventType getEventType() {
            return this.eventType_;
        }

        private void initFields() {
            this.eventType_ = CombineEventType.START;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasNumberOfContents()) {
                codedOutputStream.writeInt32(1, getNumberOfContents());
            }
            if (hasEventType()) {
                codedOutputStream.writeEnum(2, getEventType().getNumber());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeInt32Size = hasNumberOfContents() ? CodedOutputStream.computeInt32Size(1, getNumberOfContents()) : 0;
            if (hasEventType()) {
                iComputeInt32Size += CodedOutputStream.computeEnumSize(2, getEventType().getNumber());
            }
            this.memoizedSerializedSize = iComputeInt32Size;
            return iComputeInt32Size;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveFilmCreated parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveFilmCreated parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveFilmCreated parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveFilmCreated parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveFilmCreated parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveFilmCreated parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaArchiveFilmCreated parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaArchiveFilmCreated parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveFilmCreated parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaArchiveFilmCreated parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaArchiveFilmCreated cinemaArchiveFilmCreated) {
            return newBuilder().mergeFrom(cinemaArchiveFilmCreated);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaArchiveFilmCreated, Builder> {
            private CinemaArchiveFilmCreated result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaArchiveFilmCreated();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaArchiveFilmCreated internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaArchiveFilmCreated();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveFilmCreated getDefaultInstanceForType() {
                return CinemaArchiveFilmCreated.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveFilmCreated build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaArchiveFilmCreated buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveFilmCreated buildPartial() {
                CinemaArchiveFilmCreated cinemaArchiveFilmCreated = this.result;
                if (cinemaArchiveFilmCreated == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaArchiveFilmCreated;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaArchiveFilmCreated cinemaArchiveFilmCreated) {
                if (cinemaArchiveFilmCreated == CinemaArchiveFilmCreated.getDefaultInstance()) {
                    return this;
                }
                if (cinemaArchiveFilmCreated.hasNumberOfContents()) {
                    setNumberOfContents(cinemaArchiveFilmCreated.getNumberOfContents());
                }
                if (cinemaArchiveFilmCreated.hasEventType()) {
                    setEventType(cinemaArchiveFilmCreated.getEventType());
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
                        setNumberOfContents(codedInputStream.readInt32());
                    } else if (tag != 16) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        CombineEventType combineEventTypeValueOf = CombineEventType.valueOf(codedInputStream.readEnum());
                        if (combineEventTypeValueOf != null) {
                            setEventType(combineEventTypeValueOf);
                        }
                    }
                }
            }

            public boolean hasNumberOfContents() {
                return this.result.hasNumberOfContents();
            }

            public int getNumberOfContents() {
                return this.result.getNumberOfContents();
            }

            public Builder setNumberOfContents(int i) {
                this.result.hasNumberOfContents = true;
                this.result.numberOfContents_ = i;
                return this;
            }

            public Builder clearNumberOfContents() {
                this.result.hasNumberOfContents = false;
                this.result.numberOfContents_ = 0;
                return this;
            }

            public boolean hasEventType() {
                return this.result.hasEventType();
            }

            public CombineEventType getEventType() {
                return this.result.getEventType();
            }

            public Builder setEventType(CombineEventType combineEventType) {
                combineEventType.getClass();
                this.result.hasEventType = true;
                this.result.eventType_ = combineEventType;
                return this;
            }

            public Builder clearEventType() {
                this.result.hasEventType = false;
                this.result.eventType_ = CombineEventType.START;
                return this;
            }
        }

        static {
            CinemaArchiveFilmCreated cinemaArchiveFilmCreated = new CinemaArchiveFilmCreated(true);
            defaultInstance = cinemaArchiveFilmCreated;
            CinemaProArchive.internalForceInit();
            cinemaArchiveFilmCreated.initFields();
        }
    }

    public static final class CinemaArchiveFlagAdded extends GeneratedMessageLite {
        public static final int CONTENT_TYPE_FIELD_NUMBER = 3;
        public static final int NUMBER_OF_CONTENTS_FIELD_NUMBER = 2;
        public static final int SCREEN_FIELD_NUMBER = 1;
        private static final CinemaArchiveFlagAdded defaultInstance;
        private CinemaArchiveCommon.ContentType contentType_;
        private boolean hasContentType;
        private boolean hasNumberOfContents;
        private boolean hasScreen;
        private int memoizedSerializedSize;
        private int numberOfContents_;
        private CinemaArchiveCommon.ScreenName screen_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaArchiveFlagAdded() {
            this.numberOfContents_ = 0;
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaArchiveFlagAdded(boolean z) {
            this.numberOfContents_ = 0;
            this.memoizedSerializedSize = -1;
        }

        public static CinemaArchiveFlagAdded getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaArchiveFlagAdded getDefaultInstanceForType() {
            return defaultInstance;
        }

        public boolean hasScreen() {
            return this.hasScreen;
        }

        public CinemaArchiveCommon.ScreenName getScreen() {
            return this.screen_;
        }

        public boolean hasNumberOfContents() {
            return this.hasNumberOfContents;
        }

        public int getNumberOfContents() {
            return this.numberOfContents_;
        }

        public boolean hasContentType() {
            return this.hasContentType;
        }

        public CinemaArchiveCommon.ContentType getContentType() {
            return this.contentType_;
        }

        private void initFields() {
            this.screen_ = CinemaArchiveCommon.ScreenName.CAMERA;
            this.contentType_ = CinemaArchiveCommon.ContentType.CLIP;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasScreen()) {
                codedOutputStream.writeEnum(1, getScreen().getNumber());
            }
            if (hasNumberOfContents()) {
                codedOutputStream.writeInt32(2, getNumberOfContents());
            }
            if (hasContentType()) {
                codedOutputStream.writeEnum(3, getContentType().getNumber());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasScreen() ? CodedOutputStream.computeEnumSize(1, getScreen().getNumber()) : 0;
            if (hasNumberOfContents()) {
                iComputeEnumSize += CodedOutputStream.computeInt32Size(2, getNumberOfContents());
            }
            if (hasContentType()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(3, getContentType().getNumber());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveFlagAdded parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveFlagAdded parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveFlagAdded parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveFlagAdded parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveFlagAdded parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveFlagAdded parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaArchiveFlagAdded parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaArchiveFlagAdded parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveFlagAdded parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaArchiveFlagAdded parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaArchiveFlagAdded cinemaArchiveFlagAdded) {
            return newBuilder().mergeFrom(cinemaArchiveFlagAdded);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaArchiveFlagAdded, Builder> {
            private CinemaArchiveFlagAdded result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaArchiveFlagAdded();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaArchiveFlagAdded internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaArchiveFlagAdded();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveFlagAdded getDefaultInstanceForType() {
                return CinemaArchiveFlagAdded.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveFlagAdded build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaArchiveFlagAdded buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveFlagAdded buildPartial() {
                CinemaArchiveFlagAdded cinemaArchiveFlagAdded = this.result;
                if (cinemaArchiveFlagAdded == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaArchiveFlagAdded;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaArchiveFlagAdded cinemaArchiveFlagAdded) {
                if (cinemaArchiveFlagAdded == CinemaArchiveFlagAdded.getDefaultInstance()) {
                    return this;
                }
                if (cinemaArchiveFlagAdded.hasScreen()) {
                    setScreen(cinemaArchiveFlagAdded.getScreen());
                }
                if (cinemaArchiveFlagAdded.hasNumberOfContents()) {
                    setNumberOfContents(cinemaArchiveFlagAdded.getNumberOfContents());
                }
                if (cinemaArchiveFlagAdded.hasContentType()) {
                    setContentType(cinemaArchiveFlagAdded.getContentType());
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
                        CinemaArchiveCommon.ScreenName screenNameValueOf = CinemaArchiveCommon.ScreenName.valueOf(codedInputStream.readEnum());
                        if (screenNameValueOf != null) {
                            setScreen(screenNameValueOf);
                        }
                    } else if (tag == 16) {
                        setNumberOfContents(codedInputStream.readInt32());
                    } else if (tag != 24) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        CinemaArchiveCommon.ContentType contentTypeValueOf = CinemaArchiveCommon.ContentType.valueOf(codedInputStream.readEnum());
                        if (contentTypeValueOf != null) {
                            setContentType(contentTypeValueOf);
                        }
                    }
                }
            }

            public boolean hasScreen() {
                return this.result.hasScreen();
            }

            public CinemaArchiveCommon.ScreenName getScreen() {
                return this.result.getScreen();
            }

            public Builder setScreen(CinemaArchiveCommon.ScreenName screenName) {
                screenName.getClass();
                this.result.hasScreen = true;
                this.result.screen_ = screenName;
                return this;
            }

            public Builder clearScreen() {
                this.result.hasScreen = false;
                this.result.screen_ = CinemaArchiveCommon.ScreenName.CAMERA;
                return this;
            }

            public boolean hasNumberOfContents() {
                return this.result.hasNumberOfContents();
            }

            public int getNumberOfContents() {
                return this.result.getNumberOfContents();
            }

            public Builder setNumberOfContents(int i) {
                this.result.hasNumberOfContents = true;
                this.result.numberOfContents_ = i;
                return this;
            }

            public Builder clearNumberOfContents() {
                this.result.hasNumberOfContents = false;
                this.result.numberOfContents_ = 0;
                return this;
            }

            public boolean hasContentType() {
                return this.result.hasContentType();
            }

            public CinemaArchiveCommon.ContentType getContentType() {
                return this.result.getContentType();
            }

            public Builder setContentType(CinemaArchiveCommon.ContentType contentType) {
                contentType.getClass();
                this.result.hasContentType = true;
                this.result.contentType_ = contentType;
                return this;
            }

            public Builder clearContentType() {
                this.result.hasContentType = false;
                this.result.contentType_ = CinemaArchiveCommon.ContentType.CLIP;
                return this;
            }
        }

        static {
            CinemaArchiveFlagAdded cinemaArchiveFlagAdded = new CinemaArchiveFlagAdded(true);
            defaultInstance = cinemaArchiveFlagAdded;
            CinemaProArchive.internalForceInit();
            cinemaArchiveFlagAdded.initFields();
        }
    }

    public static final class CinemaArchiveContentsDeleted extends GeneratedMessageLite {
        public static final int CONTENT_TYPE_FIELD_NUMBER = 3;
        public static final int NUMBER_OF_CONTENTS_FIELD_NUMBER = 2;
        public static final int SCREEN_FIELD_NUMBER = 1;
        private static final CinemaArchiveContentsDeleted defaultInstance;
        private CinemaArchiveCommon.ContentType contentType_;
        private boolean hasContentType;
        private boolean hasNumberOfContents;
        private boolean hasScreen;
        private int memoizedSerializedSize;
        private int numberOfContents_;
        private CinemaArchiveCommon.ScreenName screen_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaArchiveContentsDeleted() {
            this.numberOfContents_ = 0;
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaArchiveContentsDeleted(boolean z) {
            this.numberOfContents_ = 0;
            this.memoizedSerializedSize = -1;
        }

        public static CinemaArchiveContentsDeleted getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaArchiveContentsDeleted getDefaultInstanceForType() {
            return defaultInstance;
        }

        public boolean hasScreen() {
            return this.hasScreen;
        }

        public CinemaArchiveCommon.ScreenName getScreen() {
            return this.screen_;
        }

        public boolean hasNumberOfContents() {
            return this.hasNumberOfContents;
        }

        public int getNumberOfContents() {
            return this.numberOfContents_;
        }

        public boolean hasContentType() {
            return this.hasContentType;
        }

        public CinemaArchiveCommon.ContentType getContentType() {
            return this.contentType_;
        }

        private void initFields() {
            this.screen_ = CinemaArchiveCommon.ScreenName.CAMERA;
            this.contentType_ = CinemaArchiveCommon.ContentType.CLIP;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasScreen()) {
                codedOutputStream.writeEnum(1, getScreen().getNumber());
            }
            if (hasNumberOfContents()) {
                codedOutputStream.writeInt32(2, getNumberOfContents());
            }
            if (hasContentType()) {
                codedOutputStream.writeEnum(3, getContentType().getNumber());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasScreen() ? CodedOutputStream.computeEnumSize(1, getScreen().getNumber()) : 0;
            if (hasNumberOfContents()) {
                iComputeEnumSize += CodedOutputStream.computeInt32Size(2, getNumberOfContents());
            }
            if (hasContentType()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(3, getContentType().getNumber());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveContentsDeleted parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveContentsDeleted parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveContentsDeleted parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveContentsDeleted parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveContentsDeleted parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveContentsDeleted parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaArchiveContentsDeleted parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaArchiveContentsDeleted parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveContentsDeleted parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaArchiveContentsDeleted parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaArchiveContentsDeleted cinemaArchiveContentsDeleted) {
            return newBuilder().mergeFrom(cinemaArchiveContentsDeleted);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaArchiveContentsDeleted, Builder> {
            private CinemaArchiveContentsDeleted result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaArchiveContentsDeleted();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaArchiveContentsDeleted internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaArchiveContentsDeleted();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveContentsDeleted getDefaultInstanceForType() {
                return CinemaArchiveContentsDeleted.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveContentsDeleted build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaArchiveContentsDeleted buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveContentsDeleted buildPartial() {
                CinemaArchiveContentsDeleted cinemaArchiveContentsDeleted = this.result;
                if (cinemaArchiveContentsDeleted == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaArchiveContentsDeleted;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaArchiveContentsDeleted cinemaArchiveContentsDeleted) {
                if (cinemaArchiveContentsDeleted == CinemaArchiveContentsDeleted.getDefaultInstance()) {
                    return this;
                }
                if (cinemaArchiveContentsDeleted.hasScreen()) {
                    setScreen(cinemaArchiveContentsDeleted.getScreen());
                }
                if (cinemaArchiveContentsDeleted.hasNumberOfContents()) {
                    setNumberOfContents(cinemaArchiveContentsDeleted.getNumberOfContents());
                }
                if (cinemaArchiveContentsDeleted.hasContentType()) {
                    setContentType(cinemaArchiveContentsDeleted.getContentType());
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
                        CinemaArchiveCommon.ScreenName screenNameValueOf = CinemaArchiveCommon.ScreenName.valueOf(codedInputStream.readEnum());
                        if (screenNameValueOf != null) {
                            setScreen(screenNameValueOf);
                        }
                    } else if (tag == 16) {
                        setNumberOfContents(codedInputStream.readInt32());
                    } else if (tag != 24) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        CinemaArchiveCommon.ContentType contentTypeValueOf = CinemaArchiveCommon.ContentType.valueOf(codedInputStream.readEnum());
                        if (contentTypeValueOf != null) {
                            setContentType(contentTypeValueOf);
                        }
                    }
                }
            }

            public boolean hasScreen() {
                return this.result.hasScreen();
            }

            public CinemaArchiveCommon.ScreenName getScreen() {
                return this.result.getScreen();
            }

            public Builder setScreen(CinemaArchiveCommon.ScreenName screenName) {
                screenName.getClass();
                this.result.hasScreen = true;
                this.result.screen_ = screenName;
                return this;
            }

            public Builder clearScreen() {
                this.result.hasScreen = false;
                this.result.screen_ = CinemaArchiveCommon.ScreenName.CAMERA;
                return this;
            }

            public boolean hasNumberOfContents() {
                return this.result.hasNumberOfContents();
            }

            public int getNumberOfContents() {
                return this.result.getNumberOfContents();
            }

            public Builder setNumberOfContents(int i) {
                this.result.hasNumberOfContents = true;
                this.result.numberOfContents_ = i;
                return this;
            }

            public Builder clearNumberOfContents() {
                this.result.hasNumberOfContents = false;
                this.result.numberOfContents_ = 0;
                return this;
            }

            public boolean hasContentType() {
                return this.result.hasContentType();
            }

            public CinemaArchiveCommon.ContentType getContentType() {
                return this.result.getContentType();
            }

            public Builder setContentType(CinemaArchiveCommon.ContentType contentType) {
                contentType.getClass();
                this.result.hasContentType = true;
                this.result.contentType_ = contentType;
                return this;
            }

            public Builder clearContentType() {
                this.result.hasContentType = false;
                this.result.contentType_ = CinemaArchiveCommon.ContentType.CLIP;
                return this;
            }
        }

        static {
            CinemaArchiveContentsDeleted cinemaArchiveContentsDeleted = new CinemaArchiveContentsDeleted(true);
            defaultInstance = cinemaArchiveContentsDeleted;
            CinemaProArchive.internalForceInit();
            cinemaArchiveContentsDeleted.initFields();
        }
    }

    public static final class CinemaArchiveContentsShared extends GeneratedMessageLite {
        public static final int CONTENT_TYPE_FIELD_NUMBER = 4;
        public static final int NUMBER_OF_CONTENTS_FIELD_NUMBER = 2;
        public static final int SCREEN_FIELD_NUMBER = 1;
        public static final int SHARE_TO_FIELD_NUMBER = 3;
        private static final CinemaArchiveContentsShared defaultInstance;
        private CinemaArchiveCommon.ContentType contentType_;
        private boolean hasContentType;
        private boolean hasNumberOfContents;
        private boolean hasScreen;
        private boolean hasShareTo;
        private int memoizedSerializedSize;
        private int numberOfContents_;
        private CinemaArchiveCommon.ScreenName screen_;
        private String shareTo_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaArchiveContentsShared() {
            this.numberOfContents_ = 0;
            this.shareTo_ = "";
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaArchiveContentsShared(boolean z) {
            this.numberOfContents_ = 0;
            this.shareTo_ = "";
            this.memoizedSerializedSize = -1;
        }

        public static CinemaArchiveContentsShared getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaArchiveContentsShared getDefaultInstanceForType() {
            return defaultInstance;
        }

        public boolean hasScreen() {
            return this.hasScreen;
        }

        public CinemaArchiveCommon.ScreenName getScreen() {
            return this.screen_;
        }

        public boolean hasNumberOfContents() {
            return this.hasNumberOfContents;
        }

        public int getNumberOfContents() {
            return this.numberOfContents_;
        }

        public boolean hasShareTo() {
            return this.hasShareTo;
        }

        public String getShareTo() {
            return this.shareTo_;
        }

        public boolean hasContentType() {
            return this.hasContentType;
        }

        public CinemaArchiveCommon.ContentType getContentType() {
            return this.contentType_;
        }

        private void initFields() {
            this.screen_ = CinemaArchiveCommon.ScreenName.CAMERA;
            this.contentType_ = CinemaArchiveCommon.ContentType.CLIP;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasScreen()) {
                codedOutputStream.writeEnum(1, getScreen().getNumber());
            }
            if (hasNumberOfContents()) {
                codedOutputStream.writeInt32(2, getNumberOfContents());
            }
            if (hasShareTo()) {
                codedOutputStream.writeString(3, getShareTo());
            }
            if (hasContentType()) {
                codedOutputStream.writeEnum(4, getContentType().getNumber());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasScreen() ? CodedOutputStream.computeEnumSize(1, getScreen().getNumber()) : 0;
            if (hasNumberOfContents()) {
                iComputeEnumSize += CodedOutputStream.computeInt32Size(2, getNumberOfContents());
            }
            if (hasShareTo()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(3, getShareTo());
            }
            if (hasContentType()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(4, getContentType().getNumber());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveContentsShared parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveContentsShared parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveContentsShared parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveContentsShared parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveContentsShared parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveContentsShared parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaArchiveContentsShared parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaArchiveContentsShared parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveContentsShared parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaArchiveContentsShared parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaArchiveContentsShared cinemaArchiveContentsShared) {
            return newBuilder().mergeFrom(cinemaArchiveContentsShared);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaArchiveContentsShared, Builder> {
            private CinemaArchiveContentsShared result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaArchiveContentsShared();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaArchiveContentsShared internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaArchiveContentsShared();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveContentsShared getDefaultInstanceForType() {
                return CinemaArchiveContentsShared.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveContentsShared build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaArchiveContentsShared buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveContentsShared buildPartial() {
                CinemaArchiveContentsShared cinemaArchiveContentsShared = this.result;
                if (cinemaArchiveContentsShared == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaArchiveContentsShared;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaArchiveContentsShared cinemaArchiveContentsShared) {
                if (cinemaArchiveContentsShared == CinemaArchiveContentsShared.getDefaultInstance()) {
                    return this;
                }
                if (cinemaArchiveContentsShared.hasScreen()) {
                    setScreen(cinemaArchiveContentsShared.getScreen());
                }
                if (cinemaArchiveContentsShared.hasNumberOfContents()) {
                    setNumberOfContents(cinemaArchiveContentsShared.getNumberOfContents());
                }
                if (cinemaArchiveContentsShared.hasShareTo()) {
                    setShareTo(cinemaArchiveContentsShared.getShareTo());
                }
                if (cinemaArchiveContentsShared.hasContentType()) {
                    setContentType(cinemaArchiveContentsShared.getContentType());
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
                        CinemaArchiveCommon.ScreenName screenNameValueOf = CinemaArchiveCommon.ScreenName.valueOf(codedInputStream.readEnum());
                        if (screenNameValueOf != null) {
                            setScreen(screenNameValueOf);
                        }
                    } else if (tag == 16) {
                        setNumberOfContents(codedInputStream.readInt32());
                    } else if (tag == 26) {
                        setShareTo(codedInputStream.readString());
                    } else if (tag != 32) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        CinemaArchiveCommon.ContentType contentTypeValueOf = CinemaArchiveCommon.ContentType.valueOf(codedInputStream.readEnum());
                        if (contentTypeValueOf != null) {
                            setContentType(contentTypeValueOf);
                        }
                    }
                }
            }

            public boolean hasScreen() {
                return this.result.hasScreen();
            }

            public CinemaArchiveCommon.ScreenName getScreen() {
                return this.result.getScreen();
            }

            public Builder setScreen(CinemaArchiveCommon.ScreenName screenName) {
                screenName.getClass();
                this.result.hasScreen = true;
                this.result.screen_ = screenName;
                return this;
            }

            public Builder clearScreen() {
                this.result.hasScreen = false;
                this.result.screen_ = CinemaArchiveCommon.ScreenName.CAMERA;
                return this;
            }

            public boolean hasNumberOfContents() {
                return this.result.hasNumberOfContents();
            }

            public int getNumberOfContents() {
                return this.result.getNumberOfContents();
            }

            public Builder setNumberOfContents(int i) {
                this.result.hasNumberOfContents = true;
                this.result.numberOfContents_ = i;
                return this;
            }

            public Builder clearNumberOfContents() {
                this.result.hasNumberOfContents = false;
                this.result.numberOfContents_ = 0;
                return this;
            }

            public boolean hasShareTo() {
                return this.result.hasShareTo();
            }

            public String getShareTo() {
                return this.result.getShareTo();
            }

            public Builder setShareTo(String str) {
                str.getClass();
                this.result.hasShareTo = true;
                this.result.shareTo_ = str;
                return this;
            }

            public Builder clearShareTo() {
                this.result.hasShareTo = false;
                this.result.shareTo_ = CinemaArchiveContentsShared.getDefaultInstance().getShareTo();
                return this;
            }

            public boolean hasContentType() {
                return this.result.hasContentType();
            }

            public CinemaArchiveCommon.ContentType getContentType() {
                return this.result.getContentType();
            }

            public Builder setContentType(CinemaArchiveCommon.ContentType contentType) {
                contentType.getClass();
                this.result.hasContentType = true;
                this.result.contentType_ = contentType;
                return this;
            }

            public Builder clearContentType() {
                this.result.hasContentType = false;
                this.result.contentType_ = CinemaArchiveCommon.ContentType.CLIP;
                return this;
            }
        }

        static {
            CinemaArchiveContentsShared cinemaArchiveContentsShared = new CinemaArchiveContentsShared(true);
            defaultInstance = cinemaArchiveContentsShared;
            CinemaProArchive.internalForceInit();
            cinemaArchiveContentsShared.initFields();
        }
    }

    public static final class CinemaArchiveContentsPlayed extends GeneratedMessageLite {
        public static final int CONTENT_TYPE_FIELD_NUMBER = 1;
        public static final int DESTINATION_TO_SAVE_FIELD_NUMBER = 3;
        public static final int FROM_FIELD_NUMBER = 2;
        public static final int HIGH_REFRESH_RATE_CHANGED_FIELD_NUMBER = 4;
        private static final CinemaArchiveContentsPlayed defaultInstance;
        private CinemaArchiveCommon.ContentType contentType_;
        private CinemaArchiveCommon.DestinationToSave destinationToSave_;
        private LaunchAppName from_;
        private boolean hasContentType;
        private boolean hasDestinationToSave;
        private boolean hasFrom;
        private boolean hasHighRefreshRateChanged;
        private boolean highRefreshRateChanged_;
        private int memoizedSerializedSize;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaArchiveContentsPlayed() {
            this.highRefreshRateChanged_ = false;
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaArchiveContentsPlayed(boolean z) {
            this.highRefreshRateChanged_ = false;
            this.memoizedSerializedSize = -1;
        }

        public static CinemaArchiveContentsPlayed getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaArchiveContentsPlayed getDefaultInstanceForType() {
            return defaultInstance;
        }

        public enum LaunchAppName implements Internal.EnumLite {
            CINEMA(0, 0),
            PHOTOS(1, 1),
            OFFLINE_PHOTOS(2, 2),
            UNKNOWN(3, 3);

            private static Internal.EnumLiteMap<LaunchAppName> internalValueMap = new Internal.EnumLiteMap<LaunchAppName>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaProArchive.CinemaArchiveContentsPlayed.LaunchAppName.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public LaunchAppName findValueByNumber(int i) {
                    return LaunchAppName.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static LaunchAppName valueOf(int i) {
                if (i == 0) {
                    return CINEMA;
                }
                if (i == 1) {
                    return PHOTOS;
                }
                if (i == 2) {
                    return OFFLINE_PHOTOS;
                }
                if (i != 3) {
                    return null;
                }
                return UNKNOWN;
            }

            public static Internal.EnumLiteMap<LaunchAppName> internalGetValueMap() {
                return internalValueMap;
            }

            LaunchAppName(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public boolean hasContentType() {
            return this.hasContentType;
        }

        public CinemaArchiveCommon.ContentType getContentType() {
            return this.contentType_;
        }

        public boolean hasFrom() {
            return this.hasFrom;
        }

        public LaunchAppName getFrom() {
            return this.from_;
        }

        public boolean hasDestinationToSave() {
            return this.hasDestinationToSave;
        }

        public CinemaArchiveCommon.DestinationToSave getDestinationToSave() {
            return this.destinationToSave_;
        }

        public boolean hasHighRefreshRateChanged() {
            return this.hasHighRefreshRateChanged;
        }

        public boolean getHighRefreshRateChanged() {
            return this.highRefreshRateChanged_;
        }

        private void initFields() {
            this.contentType_ = CinemaArchiveCommon.ContentType.CLIP;
            this.from_ = LaunchAppName.CINEMA;
            this.destinationToSave_ = CinemaArchiveCommon.DestinationToSave.EMMC;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasContentType()) {
                codedOutputStream.writeEnum(1, getContentType().getNumber());
            }
            if (hasFrom()) {
                codedOutputStream.writeEnum(2, getFrom().getNumber());
            }
            if (hasDestinationToSave()) {
                codedOutputStream.writeEnum(3, getDestinationToSave().getNumber());
            }
            if (hasHighRefreshRateChanged()) {
                codedOutputStream.writeBool(4, getHighRefreshRateChanged());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasContentType() ? CodedOutputStream.computeEnumSize(1, getContentType().getNumber()) : 0;
            if (hasFrom()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(2, getFrom().getNumber());
            }
            if (hasDestinationToSave()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(3, getDestinationToSave().getNumber());
            }
            if (hasHighRefreshRateChanged()) {
                iComputeEnumSize += CodedOutputStream.computeBoolSize(4, getHighRefreshRateChanged());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveContentsPlayed parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveContentsPlayed parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveContentsPlayed parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveContentsPlayed parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveContentsPlayed parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveContentsPlayed parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaArchiveContentsPlayed parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaArchiveContentsPlayed parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveContentsPlayed parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaArchiveContentsPlayed parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaArchiveContentsPlayed cinemaArchiveContentsPlayed) {
            return newBuilder().mergeFrom(cinemaArchiveContentsPlayed);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaArchiveContentsPlayed, Builder> {
            private CinemaArchiveContentsPlayed result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaArchiveContentsPlayed();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaArchiveContentsPlayed internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaArchiveContentsPlayed();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveContentsPlayed getDefaultInstanceForType() {
                return CinemaArchiveContentsPlayed.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveContentsPlayed build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaArchiveContentsPlayed buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveContentsPlayed buildPartial() {
                CinemaArchiveContentsPlayed cinemaArchiveContentsPlayed = this.result;
                if (cinemaArchiveContentsPlayed == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaArchiveContentsPlayed;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaArchiveContentsPlayed cinemaArchiveContentsPlayed) {
                if (cinemaArchiveContentsPlayed == CinemaArchiveContentsPlayed.getDefaultInstance()) {
                    return this;
                }
                if (cinemaArchiveContentsPlayed.hasContentType()) {
                    setContentType(cinemaArchiveContentsPlayed.getContentType());
                }
                if (cinemaArchiveContentsPlayed.hasFrom()) {
                    setFrom(cinemaArchiveContentsPlayed.getFrom());
                }
                if (cinemaArchiveContentsPlayed.hasDestinationToSave()) {
                    setDestinationToSave(cinemaArchiveContentsPlayed.getDestinationToSave());
                }
                if (cinemaArchiveContentsPlayed.hasHighRefreshRateChanged()) {
                    setHighRefreshRateChanged(cinemaArchiveContentsPlayed.getHighRefreshRateChanged());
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
                        CinemaArchiveCommon.ContentType contentTypeValueOf = CinemaArchiveCommon.ContentType.valueOf(codedInputStream.readEnum());
                        if (contentTypeValueOf != null) {
                            setContentType(contentTypeValueOf);
                        }
                    } else if (tag == 16) {
                        LaunchAppName launchAppNameValueOf = LaunchAppName.valueOf(codedInputStream.readEnum());
                        if (launchAppNameValueOf != null) {
                            setFrom(launchAppNameValueOf);
                        }
                    } else if (tag == 24) {
                        CinemaArchiveCommon.DestinationToSave destinationToSaveValueOf = CinemaArchiveCommon.DestinationToSave.valueOf(codedInputStream.readEnum());
                        if (destinationToSaveValueOf != null) {
                            setDestinationToSave(destinationToSaveValueOf);
                        }
                    } else if (tag != 32) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        setHighRefreshRateChanged(codedInputStream.readBool());
                    }
                }
            }

            public boolean hasContentType() {
                return this.result.hasContentType();
            }

            public CinemaArchiveCommon.ContentType getContentType() {
                return this.result.getContentType();
            }

            public Builder setContentType(CinemaArchiveCommon.ContentType contentType) {
                contentType.getClass();
                this.result.hasContentType = true;
                this.result.contentType_ = contentType;
                return this;
            }

            public Builder clearContentType() {
                this.result.hasContentType = false;
                this.result.contentType_ = CinemaArchiveCommon.ContentType.CLIP;
                return this;
            }

            public boolean hasFrom() {
                return this.result.hasFrom();
            }

            public LaunchAppName getFrom() {
                return this.result.getFrom();
            }

            public Builder setFrom(LaunchAppName launchAppName) {
                launchAppName.getClass();
                this.result.hasFrom = true;
                this.result.from_ = launchAppName;
                return this;
            }

            public Builder clearFrom() {
                this.result.hasFrom = false;
                this.result.from_ = LaunchAppName.CINEMA;
                return this;
            }

            public boolean hasDestinationToSave() {
                return this.result.hasDestinationToSave();
            }

            public CinemaArchiveCommon.DestinationToSave getDestinationToSave() {
                return this.result.getDestinationToSave();
            }

            public Builder setDestinationToSave(CinemaArchiveCommon.DestinationToSave destinationToSave) {
                destinationToSave.getClass();
                this.result.hasDestinationToSave = true;
                this.result.destinationToSave_ = destinationToSave;
                return this;
            }

            public Builder clearDestinationToSave() {
                this.result.hasDestinationToSave = false;
                this.result.destinationToSave_ = CinemaArchiveCommon.DestinationToSave.EMMC;
                return this;
            }

            public boolean hasHighRefreshRateChanged() {
                return this.result.hasHighRefreshRateChanged();
            }

            public boolean getHighRefreshRateChanged() {
                return this.result.getHighRefreshRateChanged();
            }

            public Builder setHighRefreshRateChanged(boolean z) {
                this.result.hasHighRefreshRateChanged = true;
                this.result.highRefreshRateChanged_ = z;
                return this;
            }

            public Builder clearHighRefreshRateChanged() {
                this.result.hasHighRefreshRateChanged = false;
                this.result.highRefreshRateChanged_ = false;
                return this;
            }
        }

        static {
            CinemaArchiveContentsPlayed cinemaArchiveContentsPlayed = new CinemaArchiveContentsPlayed(true);
            defaultInstance = cinemaArchiveContentsPlayed;
            CinemaProArchive.internalForceInit();
            cinemaArchiveContentsPlayed.initFields();
        }
    }

    public static final class CinemaArchiveEditorLaunched extends GeneratedMessageLite {
        public static final int IS_FIRST_TRIM_FIELD_NUMBER = 1;
        private static final CinemaArchiveEditorLaunched defaultInstance;
        private boolean hasIsFirstTrim;
        private boolean isFirstTrim_;
        private int memoizedSerializedSize;

        private void initFields() {
        }

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaArchiveEditorLaunched() {
            this.isFirstTrim_ = false;
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaArchiveEditorLaunched(boolean z) {
            this.isFirstTrim_ = false;
            this.memoizedSerializedSize = -1;
        }

        public static CinemaArchiveEditorLaunched getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaArchiveEditorLaunched getDefaultInstanceForType() {
            return defaultInstance;
        }

        public boolean hasIsFirstTrim() {
            return this.hasIsFirstTrim;
        }

        public boolean getIsFirstTrim() {
            return this.isFirstTrim_;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasIsFirstTrim()) {
                codedOutputStream.writeBool(1, getIsFirstTrim());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeBoolSize = hasIsFirstTrim() ? CodedOutputStream.computeBoolSize(1, getIsFirstTrim()) : 0;
            this.memoizedSerializedSize = iComputeBoolSize;
            return iComputeBoolSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveEditorLaunched parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveEditorLaunched parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveEditorLaunched parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveEditorLaunched parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveEditorLaunched parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveEditorLaunched parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaArchiveEditorLaunched parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaArchiveEditorLaunched parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveEditorLaunched parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaArchiveEditorLaunched parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaArchiveEditorLaunched cinemaArchiveEditorLaunched) {
            return newBuilder().mergeFrom(cinemaArchiveEditorLaunched);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaArchiveEditorLaunched, Builder> {
            private CinemaArchiveEditorLaunched result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaArchiveEditorLaunched();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaArchiveEditorLaunched internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaArchiveEditorLaunched();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveEditorLaunched getDefaultInstanceForType() {
                return CinemaArchiveEditorLaunched.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveEditorLaunched build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaArchiveEditorLaunched buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveEditorLaunched buildPartial() {
                CinemaArchiveEditorLaunched cinemaArchiveEditorLaunched = this.result;
                if (cinemaArchiveEditorLaunched == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaArchiveEditorLaunched;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaArchiveEditorLaunched cinemaArchiveEditorLaunched) {
                if (cinemaArchiveEditorLaunched != CinemaArchiveEditorLaunched.getDefaultInstance() && cinemaArchiveEditorLaunched.hasIsFirstTrim()) {
                    setIsFirstTrim(cinemaArchiveEditorLaunched.getIsFirstTrim());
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
                    if (tag != 8) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        setIsFirstTrim(codedInputStream.readBool());
                    }
                }
            }

            public boolean hasIsFirstTrim() {
                return this.result.hasIsFirstTrim();
            }

            public boolean getIsFirstTrim() {
                return this.result.getIsFirstTrim();
            }

            public Builder setIsFirstTrim(boolean z) {
                this.result.hasIsFirstTrim = true;
                this.result.isFirstTrim_ = z;
                return this;
            }

            public Builder clearIsFirstTrim() {
                this.result.hasIsFirstTrim = false;
                this.result.isFirstTrim_ = false;
                return this;
            }
        }

        static {
            CinemaArchiveEditorLaunched cinemaArchiveEditorLaunched = new CinemaArchiveEditorLaunched(true);
            defaultInstance = cinemaArchiveEditorLaunched;
            CinemaProArchive.internalForceInit();
            cinemaArchiveEditorLaunched.initFields();
        }
    }

    public static final class CinemaArchiveClipListSorted extends GeneratedMessageLite {
        public static final int SORT_BY_FIELD_NUMBER = 1;
        private static final CinemaArchiveClipListSorted defaultInstance;
        private boolean hasSortBy;
        private int memoizedSerializedSize;
        private SortKey sortBy_;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaArchiveClipListSorted() {
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaArchiveClipListSorted(boolean z) {
            this.memoizedSerializedSize = -1;
        }

        public static CinemaArchiveClipListSorted getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaArchiveClipListSorted getDefaultInstanceForType() {
            return defaultInstance;
        }

        public enum SortKey implements Internal.EnumLite {
            DATE(0, 0),
            UNKNOWN(1, 1);

            private static Internal.EnumLiteMap<SortKey> internalValueMap = new Internal.EnumLiteMap<SortKey>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaProArchive.CinemaArchiveClipListSorted.SortKey.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public SortKey findValueByNumber(int i) {
                    return SortKey.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static SortKey valueOf(int i) {
                if (i == 0) {
                    return DATE;
                }
                if (i != 1) {
                    return null;
                }
                return UNKNOWN;
            }

            public static Internal.EnumLiteMap<SortKey> internalGetValueMap() {
                return internalValueMap;
            }

            SortKey(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public boolean hasSortBy() {
            return this.hasSortBy;
        }

        public SortKey getSortBy() {
            return this.sortBy_;
        }

        private void initFields() {
            this.sortBy_ = SortKey.DATE;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasSortBy()) {
                codedOutputStream.writeEnum(1, getSortBy().getNumber());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasSortBy() ? CodedOutputStream.computeEnumSize(1, getSortBy().getNumber()) : 0;
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveClipListSorted parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveClipListSorted parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveClipListSorted parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveClipListSorted parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveClipListSorted parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveClipListSorted parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaArchiveClipListSorted parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaArchiveClipListSorted parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveClipListSorted parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaArchiveClipListSorted parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaArchiveClipListSorted cinemaArchiveClipListSorted) {
            return newBuilder().mergeFrom(cinemaArchiveClipListSorted);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaArchiveClipListSorted, Builder> {
            private CinemaArchiveClipListSorted result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaArchiveClipListSorted();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaArchiveClipListSorted internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaArchiveClipListSorted();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveClipListSorted getDefaultInstanceForType() {
                return CinemaArchiveClipListSorted.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveClipListSorted build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaArchiveClipListSorted buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveClipListSorted buildPartial() {
                CinemaArchiveClipListSorted cinemaArchiveClipListSorted = this.result;
                if (cinemaArchiveClipListSorted == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaArchiveClipListSorted;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaArchiveClipListSorted cinemaArchiveClipListSorted) {
                if (cinemaArchiveClipListSorted != CinemaArchiveClipListSorted.getDefaultInstance() && cinemaArchiveClipListSorted.hasSortBy()) {
                    setSortBy(cinemaArchiveClipListSorted.getSortBy());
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
                    if (tag != 8) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        SortKey sortKeyValueOf = SortKey.valueOf(codedInputStream.readEnum());
                        if (sortKeyValueOf != null) {
                            setSortBy(sortKeyValueOf);
                        }
                    }
                }
            }

            public boolean hasSortBy() {
                return this.result.hasSortBy();
            }

            public SortKey getSortBy() {
                return this.result.getSortBy();
            }

            public Builder setSortBy(SortKey sortKey) {
                sortKey.getClass();
                this.result.hasSortBy = true;
                this.result.sortBy_ = sortKey;
                return this;
            }

            public Builder clearSortBy() {
                this.result.hasSortBy = false;
                this.result.sortBy_ = SortKey.DATE;
                return this;
            }
        }

        static {
            CinemaArchiveClipListSorted cinemaArchiveClipListSorted = new CinemaArchiveClipListSorted(true);
            defaultInstance = cinemaArchiveClipListSorted;
            CinemaProArchive.internalForceInit();
            cinemaArchiveClipListSorted.initFields();
        }
    }

    public static final class CinemaArchiveProjectTitleEdited extends GeneratedMessageLite {
        public static final int IS_EDIT_COMPLETED_FIELD_NUMBER = 1;
        private static final CinemaArchiveProjectTitleEdited defaultInstance;
        private boolean hasIsEditCompleted;
        private boolean isEditCompleted_;
        private int memoizedSerializedSize;

        private void initFields() {
        }

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaArchiveProjectTitleEdited() {
            this.isEditCompleted_ = false;
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaArchiveProjectTitleEdited(boolean z) {
            this.isEditCompleted_ = false;
            this.memoizedSerializedSize = -1;
        }

        public static CinemaArchiveProjectTitleEdited getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaArchiveProjectTitleEdited getDefaultInstanceForType() {
            return defaultInstance;
        }

        public boolean hasIsEditCompleted() {
            return this.hasIsEditCompleted;
        }

        public boolean getIsEditCompleted() {
            return this.isEditCompleted_;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasIsEditCompleted()) {
                codedOutputStream.writeBool(1, getIsEditCompleted());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeBoolSize = hasIsEditCompleted() ? CodedOutputStream.computeBoolSize(1, getIsEditCompleted()) : 0;
            this.memoizedSerializedSize = iComputeBoolSize;
            return iComputeBoolSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveProjectTitleEdited parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveProjectTitleEdited parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveProjectTitleEdited parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveProjectTitleEdited parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveProjectTitleEdited parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveProjectTitleEdited parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaArchiveProjectTitleEdited parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaArchiveProjectTitleEdited parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchiveProjectTitleEdited parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaArchiveProjectTitleEdited parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaArchiveProjectTitleEdited cinemaArchiveProjectTitleEdited) {
            return newBuilder().mergeFrom(cinemaArchiveProjectTitleEdited);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaArchiveProjectTitleEdited, Builder> {
            private CinemaArchiveProjectTitleEdited result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaArchiveProjectTitleEdited();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaArchiveProjectTitleEdited internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaArchiveProjectTitleEdited();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveProjectTitleEdited getDefaultInstanceForType() {
                return CinemaArchiveProjectTitleEdited.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveProjectTitleEdited build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaArchiveProjectTitleEdited buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchiveProjectTitleEdited buildPartial() {
                CinemaArchiveProjectTitleEdited cinemaArchiveProjectTitleEdited = this.result;
                if (cinemaArchiveProjectTitleEdited == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaArchiveProjectTitleEdited;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaArchiveProjectTitleEdited cinemaArchiveProjectTitleEdited) {
                if (cinemaArchiveProjectTitleEdited != CinemaArchiveProjectTitleEdited.getDefaultInstance() && cinemaArchiveProjectTitleEdited.hasIsEditCompleted()) {
                    setIsEditCompleted(cinemaArchiveProjectTitleEdited.getIsEditCompleted());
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
                    if (tag != 8) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        setIsEditCompleted(codedInputStream.readBool());
                    }
                }
            }

            public boolean hasIsEditCompleted() {
                return this.result.hasIsEditCompleted();
            }

            public boolean getIsEditCompleted() {
                return this.result.getIsEditCompleted();
            }

            public Builder setIsEditCompleted(boolean z) {
                this.result.hasIsEditCompleted = true;
                this.result.isEditCompleted_ = z;
                return this;
            }

            public Builder clearIsEditCompleted() {
                this.result.hasIsEditCompleted = false;
                this.result.isEditCompleted_ = false;
                return this;
            }
        }

        static {
            CinemaArchiveProjectTitleEdited cinemaArchiveProjectTitleEdited = new CinemaArchiveProjectTitleEdited(true);
            defaultInstance = cinemaArchiveProjectTitleEdited;
            CinemaProArchive.internalForceInit();
            cinemaArchiveProjectTitleEdited.initFields();
        }
    }

    public static final class CinemaArchivePlayerClosed extends GeneratedMessageLite {
        public static final int CLOSED_BY_FIELD_NUMBER = 2;
        public static final int CONTENT_TYPE_FIELD_NUMBER = 1;
        private static final CinemaArchivePlayerClosed defaultInstance;
        private ClosedBy closedBy_;
        private CinemaArchiveCommon.ContentType contentType_;
        private boolean hasClosedBy;
        private boolean hasContentType;
        private int memoizedSerializedSize;

        @Override // com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return true;
        }

        private CinemaArchivePlayerClosed() {
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private CinemaArchivePlayerClosed(boolean z) {
            this.memoizedSerializedSize = -1;
        }

        public static CinemaArchivePlayerClosed getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public CinemaArchivePlayerClosed getDefaultInstanceForType() {
            return defaultInstance;
        }

        public enum ClosedBy implements Internal.EnumLite {
            SWIPE(0, 0),
            BACK_KEY(1, 1);

            private static Internal.EnumLiteMap<ClosedBy> internalValueMap = new Internal.EnumLiteMap<ClosedBy>() { // from class: com.sonyericsson.idd.probe.android.camera.CinemaProArchive.CinemaArchivePlayerClosed.ClosedBy.1
                @Override // com.google.protobuf.Internal.EnumLiteMap
                public ClosedBy findValueByNumber(int i) {
                    return ClosedBy.valueOf(i);
                }
            };
            private final int index;
            private final int value;

            @Override // com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static ClosedBy valueOf(int i) {
                if (i == 0) {
                    return SWIPE;
                }
                if (i != 1) {
                    return null;
                }
                return BACK_KEY;
            }

            public static Internal.EnumLiteMap<ClosedBy> internalGetValueMap() {
                return internalValueMap;
            }

            ClosedBy(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public boolean hasContentType() {
            return this.hasContentType;
        }

        public CinemaArchiveCommon.ContentType getContentType() {
            return this.contentType_;
        }

        public boolean hasClosedBy() {
            return this.hasClosedBy;
        }

        public ClosedBy getClosedBy() {
            return this.closedBy_;
        }

        private void initFields() {
            this.contentType_ = CinemaArchiveCommon.ContentType.CLIP;
            this.closedBy_ = ClosedBy.SWIPE;
        }

        @Override // com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasContentType()) {
                codedOutputStream.writeEnum(1, getContentType().getNumber());
            }
            if (hasClosedBy()) {
                codedOutputStream.writeEnum(2, getClosedBy().getNumber());
            }
        }

        @Override // com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasContentType() ? CodedOutputStream.computeEnumSize(1, getContentType().getNumber()) : 0;
            if (hasClosedBy()) {
                iComputeEnumSize += CodedOutputStream.computeEnumSize(2, getClosedBy().getNumber());
            }
            this.memoizedSerializedSize = iComputeEnumSize;
            return iComputeEnumSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchivePlayerClosed parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchivePlayerClosed parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchivePlayerClosed parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchivePlayerClosed parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchivePlayerClosed parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchivePlayerClosed parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static CinemaArchivePlayerClosed parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static CinemaArchivePlayerClosed parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static CinemaArchivePlayerClosed parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static CinemaArchivePlayerClosed parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(CinemaArchivePlayerClosed cinemaArchivePlayerClosed) {
            return newBuilder().mergeFrom(cinemaArchivePlayerClosed);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessageLite.Builder<CinemaArchivePlayerClosed, Builder> {
            private CinemaArchivePlayerClosed result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new CinemaArchivePlayerClosed();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public CinemaArchivePlayerClosed internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new CinemaArchivePlayerClosed();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchivePlayerClosed getDefaultInstanceForType() {
                return CinemaArchivePlayerClosed.getDefaultInstance();
            }

            @Override // com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchivePlayerClosed build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException(this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public CinemaArchivePlayerClosed buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException(this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public CinemaArchivePlayerClosed buildPartial() {
                CinemaArchivePlayerClosed cinemaArchivePlayerClosed = this.result;
                if (cinemaArchivePlayerClosed == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return cinemaArchivePlayerClosed;
            }

            @Override // com.google.protobuf.GeneratedMessageLite.Builder
            public Builder mergeFrom(CinemaArchivePlayerClosed cinemaArchivePlayerClosed) {
                if (cinemaArchivePlayerClosed == CinemaArchivePlayerClosed.getDefaultInstance()) {
                    return this;
                }
                if (cinemaArchivePlayerClosed.hasContentType()) {
                    setContentType(cinemaArchivePlayerClosed.getContentType());
                }
                if (cinemaArchivePlayerClosed.hasClosedBy()) {
                    setClosedBy(cinemaArchivePlayerClosed.getClosedBy());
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
                        CinemaArchiveCommon.ContentType contentTypeValueOf = CinemaArchiveCommon.ContentType.valueOf(codedInputStream.readEnum());
                        if (contentTypeValueOf != null) {
                            setContentType(contentTypeValueOf);
                        }
                    } else if (tag != 16) {
                        if (!parseUnknownField(codedInputStream, extensionRegistryLite, tag)) {
                            return this;
                        }
                    } else {
                        ClosedBy closedByValueOf = ClosedBy.valueOf(codedInputStream.readEnum());
                        if (closedByValueOf != null) {
                            setClosedBy(closedByValueOf);
                        }
                    }
                }
            }

            public boolean hasContentType() {
                return this.result.hasContentType();
            }

            public CinemaArchiveCommon.ContentType getContentType() {
                return this.result.getContentType();
            }

            public Builder setContentType(CinemaArchiveCommon.ContentType contentType) {
                contentType.getClass();
                this.result.hasContentType = true;
                this.result.contentType_ = contentType;
                return this;
            }

            public Builder clearContentType() {
                this.result.hasContentType = false;
                this.result.contentType_ = CinemaArchiveCommon.ContentType.CLIP;
                return this;
            }

            public boolean hasClosedBy() {
                return this.result.hasClosedBy();
            }

            public ClosedBy getClosedBy() {
                return this.result.getClosedBy();
            }

            public Builder setClosedBy(ClosedBy closedBy) {
                closedBy.getClass();
                this.result.hasClosedBy = true;
                this.result.closedBy_ = closedBy;
                return this;
            }

            public Builder clearClosedBy() {
                this.result.hasClosedBy = false;
                this.result.closedBy_ = ClosedBy.SWIPE;
                return this;
            }
        }

        static {
            CinemaArchivePlayerClosed cinemaArchivePlayerClosed = new CinemaArchivePlayerClosed(true);
            defaultInstance = cinemaArchivePlayerClosed;
            CinemaProArchive.internalForceInit();
            cinemaArchivePlayerClosed.initFields();
        }
    }
}
