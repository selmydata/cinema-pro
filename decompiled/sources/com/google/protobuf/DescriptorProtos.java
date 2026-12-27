package com.google.protobuf;

import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class DescriptorProtos {
    private static Descriptors.FileDescriptor descriptor;

    /* JADX INFO: renamed from: internal_static_google_protobuf_DescriptorProto_ExtensionRange_descriptor */
    private static Descriptors.Descriptor f65x1458f8d;

    /* JADX INFO: renamed from: internal_static_google_protobuf_DescriptorProto_ExtensionRange_fieldAccessorTable */
    private static GeneratedMessage.FieldAccessorTable f66xf366d90b;
    private static Descriptors.Descriptor internal_static_google_protobuf_DescriptorProto_descriptor;

    /* JADX INFO: renamed from: internal_static_google_protobuf_DescriptorProto_fieldAccessorTable */
    private static GeneratedMessage.FieldAccessorTable f67x907d0bf0;
    private static Descriptors.Descriptor internal_static_google_protobuf_EnumDescriptorProto_descriptor;

    /* JADX INFO: renamed from: internal_static_google_protobuf_EnumDescriptorProto_fieldAccessorTable */
    private static GeneratedMessage.FieldAccessorTable f68x9945f651;
    private static Descriptors.Descriptor internal_static_google_protobuf_EnumOptions_descriptor;
    private static GeneratedMessage.FieldAccessorTable internal_static_google_protobuf_EnumOptions_fieldAccessorTable;

    /* JADX INFO: renamed from: internal_static_google_protobuf_EnumValueDescriptorProto_descriptor */
    private static Descriptors.Descriptor f69xf18031a8;

    /* JADX INFO: renamed from: internal_static_google_protobuf_EnumValueDescriptorProto_fieldAccessorTable */
    private static GeneratedMessage.FieldAccessorTable f70xfb173026;
    private static Descriptors.Descriptor internal_static_google_protobuf_EnumValueOptions_descriptor;

    /* JADX INFO: renamed from: internal_static_google_protobuf_EnumValueOptions_fieldAccessorTable */
    private static GeneratedMessage.FieldAccessorTable f71xdf65a421;
    private static Descriptors.Descriptor internal_static_google_protobuf_FieldDescriptorProto_descriptor;

    /* JADX INFO: renamed from: internal_static_google_protobuf_FieldDescriptorProto_fieldAccessorTable */
    private static GeneratedMessage.FieldAccessorTable f72x4734b330;
    private static Descriptors.Descriptor internal_static_google_protobuf_FieldOptions_descriptor;
    private static GeneratedMessage.FieldAccessorTable internal_static_google_protobuf_FieldOptions_fieldAccessorTable;
    private static Descriptors.Descriptor internal_static_google_protobuf_FileDescriptorProto_descriptor;

    /* JADX INFO: renamed from: internal_static_google_protobuf_FileDescriptorProto_fieldAccessorTable */
    private static GeneratedMessage.FieldAccessorTable f73x4b52780c;
    private static Descriptors.Descriptor internal_static_google_protobuf_FileDescriptorSet_descriptor;

    /* JADX INFO: renamed from: internal_static_google_protobuf_FileDescriptorSet_fieldAccessorTable */
    private static GeneratedMessage.FieldAccessorTable f74x15a6a952;
    private static Descriptors.Descriptor internal_static_google_protobuf_FileOptions_descriptor;
    private static GeneratedMessage.FieldAccessorTable internal_static_google_protobuf_FileOptions_fieldAccessorTable;
    private static Descriptors.Descriptor internal_static_google_protobuf_MessageOptions_descriptor;

    /* JADX INFO: renamed from: internal_static_google_protobuf_MessageOptions_fieldAccessorTable */
    private static GeneratedMessage.FieldAccessorTable f75x9c0b3d38;
    private static Descriptors.Descriptor internal_static_google_protobuf_MethodDescriptorProto_descriptor;

    /* JADX INFO: renamed from: internal_static_google_protobuf_MethodDescriptorProto_fieldAccessorTable */
    private static GeneratedMessage.FieldAccessorTable f76xc5331ef1;
    private static Descriptors.Descriptor internal_static_google_protobuf_MethodOptions_descriptor;
    private static GeneratedMessage.FieldAccessorTable internal_static_google_protobuf_MethodOptions_fieldAccessorTable;

    /* JADX INFO: renamed from: internal_static_google_protobuf_ServiceDescriptorProto_descriptor */
    private static Descriptors.Descriptor f77x158c73ed;

    /* JADX INFO: renamed from: internal_static_google_protobuf_ServiceDescriptorProto_fieldAccessorTable */
    private static GeneratedMessage.FieldAccessorTable f78xee335d6b;
    private static Descriptors.Descriptor internal_static_google_protobuf_ServiceOptions_descriptor;

    /* JADX INFO: renamed from: internal_static_google_protobuf_ServiceOptions_fieldAccessorTable */
    private static GeneratedMessage.FieldAccessorTable f79x371e666;

    /* JADX INFO: renamed from: internal_static_google_protobuf_UninterpretedOption_NamePart_descriptor */
    private static Descriptors.Descriptor f80xb111d23c;

    /* JADX INFO: renamed from: internal_static_google_protobuf_UninterpretedOption_NamePart_fieldAccessorTable */
    private static GeneratedMessage.FieldAccessorTable f81x1698fcba;
    private static Descriptors.Descriptor internal_static_google_protobuf_UninterpretedOption_descriptor;

    /* JADX INFO: renamed from: internal_static_google_protobuf_UninterpretedOption_fieldAccessorTable */
    private static GeneratedMessage.FieldAccessorTable f82x2101041;

    public static void internalForceInit() {
    }

    public static void registerAllExtensions(ExtensionRegistry extensionRegistry) {
    }

    private DescriptorProtos() {
    }

    public static final class FileDescriptorSet extends GeneratedMessage {
        public static final int FILE_FIELD_NUMBER = 1;
        private static final FileDescriptorSet defaultInstance;
        private List<FileDescriptorProto> file_;
        private int memoizedSerializedSize;

        private void initFields() {
        }

        private FileDescriptorSet() {
            this.file_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private FileDescriptorSet(boolean z) {
            this.file_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
        }

        public static FileDescriptorSet getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public FileDescriptorSet getDefaultInstanceForType() {
            return defaultInstance;
        }

        public static final Descriptors.Descriptor getDescriptor() {
            return DescriptorProtos.internal_static_google_protobuf_FileDescriptorSet_descriptor;
        }

        @Override // com.google.protobuf.GeneratedMessage
        protected GeneratedMessage.FieldAccessorTable internalGetFieldAccessorTable() {
            return DescriptorProtos.f74x15a6a952;
        }

        public List<FileDescriptorProto> getFileList() {
            return this.file_;
        }

        public int getFileCount() {
            return this.file_.size();
        }

        public FileDescriptorProto getFile(int i) {
            return this.file_.get(i);
        }

        @Override // com.google.protobuf.GeneratedMessage, com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            Iterator<FileDescriptorProto> it = getFileList().iterator();
            while (it.hasNext()) {
                if (!it.next().isInitialized()) {
                    return false;
                }
            }
            return true;
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            Iterator<FileDescriptorProto> it = getFileList().iterator();
            while (it.hasNext()) {
                codedOutputStream.writeMessage(1, it.next());
            }
            getUnknownFields().writeTo(codedOutputStream);
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            Iterator<FileDescriptorProto> it = getFileList().iterator();
            int iComputeMessageSize = 0;
            while (it.hasNext()) {
                iComputeMessageSize += CodedOutputStream.computeMessageSize(1, it.next());
            }
            int serializedSize = iComputeMessageSize + getUnknownFields().getSerializedSize();
            this.memoizedSerializedSize = serializedSize;
            return serializedSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FileDescriptorSet parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FileDescriptorSet parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FileDescriptorSet parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FileDescriptorSet parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FileDescriptorSet parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FileDescriptorSet parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static FileDescriptorSet parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static FileDescriptorSet parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FileDescriptorSet parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static FileDescriptorSet parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(FileDescriptorSet fileDescriptorSet) {
            return newBuilder().mergeFrom(fileDescriptorSet);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessage.Builder<Builder> {
            private FileDescriptorSet result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new FileDescriptorSet();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessage.Builder
            public FileDescriptorSet internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new FileDescriptorSet();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.Message.Builder
            public Descriptors.Descriptor getDescriptorForType() {
                return FileDescriptorSet.getDescriptor();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public FileDescriptorSet getDefaultInstanceForType() {
                return FileDescriptorSet.getDefaultInstance();
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public FileDescriptorSet build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public FileDescriptorSet buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public FileDescriptorSet buildPartial() {
                FileDescriptorSet fileDescriptorSet = this.result;
                if (fileDescriptorSet != null) {
                    if (fileDescriptorSet.file_ != Collections.EMPTY_LIST) {
                        FileDescriptorSet fileDescriptorSet2 = this.result;
                        fileDescriptorSet2.file_ = Collections.unmodifiableList(fileDescriptorSet2.file_);
                    }
                    FileDescriptorSet fileDescriptorSet3 = this.result;
                    this.result = null;
                    return fileDescriptorSet3;
                }
                throw new IllegalStateException("build() has already been called on this Builder.");
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(Message message) {
                if (message instanceof FileDescriptorSet) {
                    return mergeFrom((FileDescriptorSet) message);
                }
                super.mergeFrom(message);
                return this;
            }

            public Builder mergeFrom(FileDescriptorSet fileDescriptorSet) {
                if (fileDescriptorSet == FileDescriptorSet.getDefaultInstance()) {
                    return this;
                }
                if (!fileDescriptorSet.file_.isEmpty()) {
                    if (this.result.file_.isEmpty()) {
                        this.result.file_ = new ArrayList();
                    }
                    this.result.file_.addAll(fileDescriptorSet.file_);
                }
                mergeUnknownFields(fileDescriptorSet.getUnknownFields());
                return this;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                UnknownFieldSet.Builder builderNewBuilder = UnknownFieldSet.newBuilder(getUnknownFields());
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        setUnknownFields(builderNewBuilder.build());
                        return this;
                    }
                    if (tag != 10) {
                        if (!parseUnknownField(codedInputStream, builderNewBuilder, extensionRegistryLite, tag)) {
                            setUnknownFields(builderNewBuilder.build());
                            return this;
                        }
                    } else {
                        FileDescriptorProto.Builder builderNewBuilder2 = FileDescriptorProto.newBuilder();
                        codedInputStream.readMessage(builderNewBuilder2, extensionRegistryLite);
                        addFile(builderNewBuilder2.buildPartial());
                    }
                }
            }

            public List<FileDescriptorProto> getFileList() {
                return Collections.unmodifiableList(this.result.file_);
            }

            public int getFileCount() {
                return this.result.getFileCount();
            }

            public FileDescriptorProto getFile(int i) {
                return this.result.getFile(i);
            }

            public Builder setFile(int i, FileDescriptorProto fileDescriptorProto) {
                fileDescriptorProto.getClass();
                this.result.file_.set(i, fileDescriptorProto);
                return this;
            }

            public Builder setFile(int i, FileDescriptorProto.Builder builder) {
                this.result.file_.set(i, builder.build());
                return this;
            }

            public Builder addFile(FileDescriptorProto fileDescriptorProto) {
                fileDescriptorProto.getClass();
                if (this.result.file_.isEmpty()) {
                    this.result.file_ = new ArrayList();
                }
                this.result.file_.add(fileDescriptorProto);
                return this;
            }

            public Builder addFile(FileDescriptorProto.Builder builder) {
                if (this.result.file_.isEmpty()) {
                    this.result.file_ = new ArrayList();
                }
                this.result.file_.add(builder.build());
                return this;
            }

            public Builder addAllFile(Iterable<? extends FileDescriptorProto> iterable) {
                if (this.result.file_.isEmpty()) {
                    this.result.file_ = new ArrayList();
                }
                GeneratedMessage.Builder.addAll(iterable, this.result.file_);
                return this;
            }

            public Builder clearFile() {
                this.result.file_ = Collections.emptyList();
                return this;
            }
        }

        static {
            FileDescriptorSet fileDescriptorSet = new FileDescriptorSet(true);
            defaultInstance = fileDescriptorSet;
            DescriptorProtos.internalForceInit();
            fileDescriptorSet.initFields();
        }
    }

    public static final class FileDescriptorProto extends GeneratedMessage {
        public static final int DEPENDENCY_FIELD_NUMBER = 3;
        public static final int ENUM_TYPE_FIELD_NUMBER = 5;
        public static final int EXTENSION_FIELD_NUMBER = 7;
        public static final int MESSAGE_TYPE_FIELD_NUMBER = 4;
        public static final int NAME_FIELD_NUMBER = 1;
        public static final int OPTIONS_FIELD_NUMBER = 8;
        public static final int PACKAGE_FIELD_NUMBER = 2;
        public static final int SERVICE_FIELD_NUMBER = 6;
        private static final FileDescriptorProto defaultInstance;
        private List<String> dependency_;
        private List<EnumDescriptorProto> enumType_;
        private List<FieldDescriptorProto> extension_;
        private boolean hasName;
        private boolean hasOptions;
        private boolean hasPackage;
        private int memoizedSerializedSize;
        private List<DescriptorProto> messageType_;
        private String name_;
        private FileOptions options_;
        private String package_;
        private List<ServiceDescriptorProto> service_;

        private FileDescriptorProto() {
            this.name_ = "";
            this.package_ = "";
            this.dependency_ = Collections.emptyList();
            this.messageType_ = Collections.emptyList();
            this.enumType_ = Collections.emptyList();
            this.service_ = Collections.emptyList();
            this.extension_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private FileDescriptorProto(boolean z) {
            this.name_ = "";
            this.package_ = "";
            this.dependency_ = Collections.emptyList();
            this.messageType_ = Collections.emptyList();
            this.enumType_ = Collections.emptyList();
            this.service_ = Collections.emptyList();
            this.extension_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
        }

        public static FileDescriptorProto getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public FileDescriptorProto getDefaultInstanceForType() {
            return defaultInstance;
        }

        public static final Descriptors.Descriptor getDescriptor() {
            return DescriptorProtos.internal_static_google_protobuf_FileDescriptorProto_descriptor;
        }

        @Override // com.google.protobuf.GeneratedMessage
        protected GeneratedMessage.FieldAccessorTable internalGetFieldAccessorTable() {
            return DescriptorProtos.f73x4b52780c;
        }

        public boolean hasName() {
            return this.hasName;
        }

        public String getName() {
            return this.name_;
        }

        public boolean hasPackage() {
            return this.hasPackage;
        }

        public String getPackage() {
            return this.package_;
        }

        public List<String> getDependencyList() {
            return this.dependency_;
        }

        public int getDependencyCount() {
            return this.dependency_.size();
        }

        public String getDependency(int i) {
            return this.dependency_.get(i);
        }

        public List<DescriptorProto> getMessageTypeList() {
            return this.messageType_;
        }

        public int getMessageTypeCount() {
            return this.messageType_.size();
        }

        public DescriptorProto getMessageType(int i) {
            return this.messageType_.get(i);
        }

        public List<EnumDescriptorProto> getEnumTypeList() {
            return this.enumType_;
        }

        public int getEnumTypeCount() {
            return this.enumType_.size();
        }

        public EnumDescriptorProto getEnumType(int i) {
            return this.enumType_.get(i);
        }

        public List<ServiceDescriptorProto> getServiceList() {
            return this.service_;
        }

        public int getServiceCount() {
            return this.service_.size();
        }

        public ServiceDescriptorProto getService(int i) {
            return this.service_.get(i);
        }

        public List<FieldDescriptorProto> getExtensionList() {
            return this.extension_;
        }

        public int getExtensionCount() {
            return this.extension_.size();
        }

        public FieldDescriptorProto getExtension(int i) {
            return this.extension_.get(i);
        }

        public boolean hasOptions() {
            return this.hasOptions;
        }

        public FileOptions getOptions() {
            return this.options_;
        }

        private void initFields() {
            this.options_ = FileOptions.getDefaultInstance();
        }

        @Override // com.google.protobuf.GeneratedMessage, com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            Iterator<DescriptorProto> it = getMessageTypeList().iterator();
            while (it.hasNext()) {
                if (!it.next().isInitialized()) {
                    return false;
                }
            }
            Iterator<EnumDescriptorProto> it2 = getEnumTypeList().iterator();
            while (it2.hasNext()) {
                if (!it2.next().isInitialized()) {
                    return false;
                }
            }
            Iterator<ServiceDescriptorProto> it3 = getServiceList().iterator();
            while (it3.hasNext()) {
                if (!it3.next().isInitialized()) {
                    return false;
                }
            }
            Iterator<FieldDescriptorProto> it4 = getExtensionList().iterator();
            while (it4.hasNext()) {
                if (!it4.next().isInitialized()) {
                    return false;
                }
            }
            return !hasOptions() || getOptions().isInitialized();
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasName()) {
                codedOutputStream.writeString(1, getName());
            }
            if (hasPackage()) {
                codedOutputStream.writeString(2, getPackage());
            }
            Iterator<String> it = getDependencyList().iterator();
            while (it.hasNext()) {
                codedOutputStream.writeString(3, it.next());
            }
            Iterator<DescriptorProto> it2 = getMessageTypeList().iterator();
            while (it2.hasNext()) {
                codedOutputStream.writeMessage(4, it2.next());
            }
            Iterator<EnumDescriptorProto> it3 = getEnumTypeList().iterator();
            while (it3.hasNext()) {
                codedOutputStream.writeMessage(5, it3.next());
            }
            Iterator<ServiceDescriptorProto> it4 = getServiceList().iterator();
            while (it4.hasNext()) {
                codedOutputStream.writeMessage(6, it4.next());
            }
            Iterator<FieldDescriptorProto> it5 = getExtensionList().iterator();
            while (it5.hasNext()) {
                codedOutputStream.writeMessage(7, it5.next());
            }
            if (hasOptions()) {
                codedOutputStream.writeMessage(8, getOptions());
            }
            getUnknownFields().writeTo(codedOutputStream);
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeStringSizeNoTag = 0;
            int iComputeStringSize = hasName() ? CodedOutputStream.computeStringSize(1, getName()) : 0;
            if (hasPackage()) {
                iComputeStringSize += CodedOutputStream.computeStringSize(2, getPackage());
            }
            Iterator<String> it = getDependencyList().iterator();
            while (it.hasNext()) {
                iComputeStringSizeNoTag += CodedOutputStream.computeStringSizeNoTag(it.next());
            }
            int size = iComputeStringSize + iComputeStringSizeNoTag + getDependencyList().size();
            Iterator<DescriptorProto> it2 = getMessageTypeList().iterator();
            while (it2.hasNext()) {
                size += CodedOutputStream.computeMessageSize(4, it2.next());
            }
            Iterator<EnumDescriptorProto> it3 = getEnumTypeList().iterator();
            while (it3.hasNext()) {
                size += CodedOutputStream.computeMessageSize(5, it3.next());
            }
            Iterator<ServiceDescriptorProto> it4 = getServiceList().iterator();
            while (it4.hasNext()) {
                size += CodedOutputStream.computeMessageSize(6, it4.next());
            }
            Iterator<FieldDescriptorProto> it5 = getExtensionList().iterator();
            while (it5.hasNext()) {
                size += CodedOutputStream.computeMessageSize(7, it5.next());
            }
            if (hasOptions()) {
                size += CodedOutputStream.computeMessageSize(8, getOptions());
            }
            int serializedSize = size + getUnknownFields().getSerializedSize();
            this.memoizedSerializedSize = serializedSize;
            return serializedSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FileDescriptorProto parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FileDescriptorProto parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FileDescriptorProto parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FileDescriptorProto parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FileDescriptorProto parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FileDescriptorProto parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static FileDescriptorProto parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static FileDescriptorProto parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FileDescriptorProto parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static FileDescriptorProto parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(FileDescriptorProto fileDescriptorProto) {
            return newBuilder().mergeFrom(fileDescriptorProto);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessage.Builder<Builder> {
            private FileDescriptorProto result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new FileDescriptorProto();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessage.Builder
            public FileDescriptorProto internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new FileDescriptorProto();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.Message.Builder
            public Descriptors.Descriptor getDescriptorForType() {
                return FileDescriptorProto.getDescriptor();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public FileDescriptorProto getDefaultInstanceForType() {
                return FileDescriptorProto.getDefaultInstance();
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public FileDescriptorProto build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public FileDescriptorProto buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public FileDescriptorProto buildPartial() {
                FileDescriptorProto fileDescriptorProto = this.result;
                if (fileDescriptorProto != null) {
                    if (fileDescriptorProto.dependency_ != Collections.EMPTY_LIST) {
                        FileDescriptorProto fileDescriptorProto2 = this.result;
                        fileDescriptorProto2.dependency_ = Collections.unmodifiableList(fileDescriptorProto2.dependency_);
                    }
                    if (this.result.messageType_ != Collections.EMPTY_LIST) {
                        FileDescriptorProto fileDescriptorProto3 = this.result;
                        fileDescriptorProto3.messageType_ = Collections.unmodifiableList(fileDescriptorProto3.messageType_);
                    }
                    if (this.result.enumType_ != Collections.EMPTY_LIST) {
                        FileDescriptorProto fileDescriptorProto4 = this.result;
                        fileDescriptorProto4.enumType_ = Collections.unmodifiableList(fileDescriptorProto4.enumType_);
                    }
                    if (this.result.service_ != Collections.EMPTY_LIST) {
                        FileDescriptorProto fileDescriptorProto5 = this.result;
                        fileDescriptorProto5.service_ = Collections.unmodifiableList(fileDescriptorProto5.service_);
                    }
                    if (this.result.extension_ != Collections.EMPTY_LIST) {
                        FileDescriptorProto fileDescriptorProto6 = this.result;
                        fileDescriptorProto6.extension_ = Collections.unmodifiableList(fileDescriptorProto6.extension_);
                    }
                    FileDescriptorProto fileDescriptorProto7 = this.result;
                    this.result = null;
                    return fileDescriptorProto7;
                }
                throw new IllegalStateException("build() has already been called on this Builder.");
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(Message message) {
                if (message instanceof FileDescriptorProto) {
                    return mergeFrom((FileDescriptorProto) message);
                }
                super.mergeFrom(message);
                return this;
            }

            public Builder mergeFrom(FileDescriptorProto fileDescriptorProto) {
                if (fileDescriptorProto == FileDescriptorProto.getDefaultInstance()) {
                    return this;
                }
                if (fileDescriptorProto.hasName()) {
                    setName(fileDescriptorProto.getName());
                }
                if (fileDescriptorProto.hasPackage()) {
                    setPackage(fileDescriptorProto.getPackage());
                }
                if (!fileDescriptorProto.dependency_.isEmpty()) {
                    if (this.result.dependency_.isEmpty()) {
                        this.result.dependency_ = new ArrayList();
                    }
                    this.result.dependency_.addAll(fileDescriptorProto.dependency_);
                }
                if (!fileDescriptorProto.messageType_.isEmpty()) {
                    if (this.result.messageType_.isEmpty()) {
                        this.result.messageType_ = new ArrayList();
                    }
                    this.result.messageType_.addAll(fileDescriptorProto.messageType_);
                }
                if (!fileDescriptorProto.enumType_.isEmpty()) {
                    if (this.result.enumType_.isEmpty()) {
                        this.result.enumType_ = new ArrayList();
                    }
                    this.result.enumType_.addAll(fileDescriptorProto.enumType_);
                }
                if (!fileDescriptorProto.service_.isEmpty()) {
                    if (this.result.service_.isEmpty()) {
                        this.result.service_ = new ArrayList();
                    }
                    this.result.service_.addAll(fileDescriptorProto.service_);
                }
                if (!fileDescriptorProto.extension_.isEmpty()) {
                    if (this.result.extension_.isEmpty()) {
                        this.result.extension_ = new ArrayList();
                    }
                    this.result.extension_.addAll(fileDescriptorProto.extension_);
                }
                if (fileDescriptorProto.hasOptions()) {
                    mergeOptions(fileDescriptorProto.getOptions());
                }
                mergeUnknownFields(fileDescriptorProto.getUnknownFields());
                return this;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                UnknownFieldSet.Builder builderNewBuilder = UnknownFieldSet.newBuilder(getUnknownFields());
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        setUnknownFields(builderNewBuilder.build());
                        return this;
                    }
                    if (tag == 10) {
                        setName(codedInputStream.readString());
                    } else if (tag == 18) {
                        setPackage(codedInputStream.readString());
                    } else if (tag == 26) {
                        addDependency(codedInputStream.readString());
                    } else if (tag == 34) {
                        DescriptorProto.Builder builderNewBuilder2 = DescriptorProto.newBuilder();
                        codedInputStream.readMessage(builderNewBuilder2, extensionRegistryLite);
                        addMessageType(builderNewBuilder2.buildPartial());
                    } else if (tag == 42) {
                        EnumDescriptorProto.Builder builderNewBuilder3 = EnumDescriptorProto.newBuilder();
                        codedInputStream.readMessage(builderNewBuilder3, extensionRegistryLite);
                        addEnumType(builderNewBuilder3.buildPartial());
                    } else if (tag == 50) {
                        ServiceDescriptorProto.Builder builderNewBuilder4 = ServiceDescriptorProto.newBuilder();
                        codedInputStream.readMessage(builderNewBuilder4, extensionRegistryLite);
                        addService(builderNewBuilder4.buildPartial());
                    } else if (tag == 58) {
                        FieldDescriptorProto.Builder builderNewBuilder5 = FieldDescriptorProto.newBuilder();
                        codedInputStream.readMessage(builderNewBuilder5, extensionRegistryLite);
                        addExtension(builderNewBuilder5.buildPartial());
                    } else if (tag != 66) {
                        if (!parseUnknownField(codedInputStream, builderNewBuilder, extensionRegistryLite, tag)) {
                            setUnknownFields(builderNewBuilder.build());
                            return this;
                        }
                    } else {
                        FileOptions.Builder builderNewBuilder6 = FileOptions.newBuilder();
                        if (hasOptions()) {
                            builderNewBuilder6.mergeFrom(getOptions());
                        }
                        codedInputStream.readMessage(builderNewBuilder6, extensionRegistryLite);
                        setOptions(builderNewBuilder6.buildPartial());
                    }
                }
            }

            public boolean hasName() {
                return this.result.hasName();
            }

            public String getName() {
                return this.result.getName();
            }

            public Builder setName(String str) {
                str.getClass();
                this.result.hasName = true;
                this.result.name_ = str;
                return this;
            }

            public Builder clearName() {
                this.result.hasName = false;
                this.result.name_ = FileDescriptorProto.getDefaultInstance().getName();
                return this;
            }

            public boolean hasPackage() {
                return this.result.hasPackage();
            }

            public String getPackage() {
                return this.result.getPackage();
            }

            public Builder setPackage(String str) {
                str.getClass();
                this.result.hasPackage = true;
                this.result.package_ = str;
                return this;
            }

            public Builder clearPackage() {
                this.result.hasPackage = false;
                this.result.package_ = FileDescriptorProto.getDefaultInstance().getPackage();
                return this;
            }

            public List<String> getDependencyList() {
                return Collections.unmodifiableList(this.result.dependency_);
            }

            public int getDependencyCount() {
                return this.result.getDependencyCount();
            }

            public String getDependency(int i) {
                return this.result.getDependency(i);
            }

            public Builder setDependency(int i, String str) {
                str.getClass();
                this.result.dependency_.set(i, str);
                return this;
            }

            public Builder addDependency(String str) {
                str.getClass();
                if (this.result.dependency_.isEmpty()) {
                    this.result.dependency_ = new ArrayList();
                }
                this.result.dependency_.add(str);
                return this;
            }

            public Builder addAllDependency(Iterable<? extends String> iterable) {
                if (this.result.dependency_.isEmpty()) {
                    this.result.dependency_ = new ArrayList();
                }
                GeneratedMessage.Builder.addAll(iterable, this.result.dependency_);
                return this;
            }

            public Builder clearDependency() {
                this.result.dependency_ = Collections.emptyList();
                return this;
            }

            public List<DescriptorProto> getMessageTypeList() {
                return Collections.unmodifiableList(this.result.messageType_);
            }

            public int getMessageTypeCount() {
                return this.result.getMessageTypeCount();
            }

            public DescriptorProto getMessageType(int i) {
                return this.result.getMessageType(i);
            }

            public Builder setMessageType(int i, DescriptorProto descriptorProto) {
                descriptorProto.getClass();
                this.result.messageType_.set(i, descriptorProto);
                return this;
            }

            public Builder setMessageType(int i, DescriptorProto.Builder builder) {
                this.result.messageType_.set(i, builder.build());
                return this;
            }

            public Builder addMessageType(DescriptorProto descriptorProto) {
                descriptorProto.getClass();
                if (this.result.messageType_.isEmpty()) {
                    this.result.messageType_ = new ArrayList();
                }
                this.result.messageType_.add(descriptorProto);
                return this;
            }

            public Builder addMessageType(DescriptorProto.Builder builder) {
                if (this.result.messageType_.isEmpty()) {
                    this.result.messageType_ = new ArrayList();
                }
                this.result.messageType_.add(builder.build());
                return this;
            }

            public Builder addAllMessageType(Iterable<? extends DescriptorProto> iterable) {
                if (this.result.messageType_.isEmpty()) {
                    this.result.messageType_ = new ArrayList();
                }
                GeneratedMessage.Builder.addAll(iterable, this.result.messageType_);
                return this;
            }

            public Builder clearMessageType() {
                this.result.messageType_ = Collections.emptyList();
                return this;
            }

            public List<EnumDescriptorProto> getEnumTypeList() {
                return Collections.unmodifiableList(this.result.enumType_);
            }

            public int getEnumTypeCount() {
                return this.result.getEnumTypeCount();
            }

            public EnumDescriptorProto getEnumType(int i) {
                return this.result.getEnumType(i);
            }

            public Builder setEnumType(int i, EnumDescriptorProto enumDescriptorProto) {
                enumDescriptorProto.getClass();
                this.result.enumType_.set(i, enumDescriptorProto);
                return this;
            }

            public Builder setEnumType(int i, EnumDescriptorProto.Builder builder) {
                this.result.enumType_.set(i, builder.build());
                return this;
            }

            public Builder addEnumType(EnumDescriptorProto enumDescriptorProto) {
                enumDescriptorProto.getClass();
                if (this.result.enumType_.isEmpty()) {
                    this.result.enumType_ = new ArrayList();
                }
                this.result.enumType_.add(enumDescriptorProto);
                return this;
            }

            public Builder addEnumType(EnumDescriptorProto.Builder builder) {
                if (this.result.enumType_.isEmpty()) {
                    this.result.enumType_ = new ArrayList();
                }
                this.result.enumType_.add(builder.build());
                return this;
            }

            public Builder addAllEnumType(Iterable<? extends EnumDescriptorProto> iterable) {
                if (this.result.enumType_.isEmpty()) {
                    this.result.enumType_ = new ArrayList();
                }
                GeneratedMessage.Builder.addAll(iterable, this.result.enumType_);
                return this;
            }

            public Builder clearEnumType() {
                this.result.enumType_ = Collections.emptyList();
                return this;
            }

            public List<ServiceDescriptorProto> getServiceList() {
                return Collections.unmodifiableList(this.result.service_);
            }

            public int getServiceCount() {
                return this.result.getServiceCount();
            }

            public ServiceDescriptorProto getService(int i) {
                return this.result.getService(i);
            }

            public Builder setService(int i, ServiceDescriptorProto serviceDescriptorProto) {
                serviceDescriptorProto.getClass();
                this.result.service_.set(i, serviceDescriptorProto);
                return this;
            }

            public Builder setService(int i, ServiceDescriptorProto.Builder builder) {
                this.result.service_.set(i, builder.build());
                return this;
            }

            public Builder addService(ServiceDescriptorProto serviceDescriptorProto) {
                serviceDescriptorProto.getClass();
                if (this.result.service_.isEmpty()) {
                    this.result.service_ = new ArrayList();
                }
                this.result.service_.add(serviceDescriptorProto);
                return this;
            }

            public Builder addService(ServiceDescriptorProto.Builder builder) {
                if (this.result.service_.isEmpty()) {
                    this.result.service_ = new ArrayList();
                }
                this.result.service_.add(builder.build());
                return this;
            }

            public Builder addAllService(Iterable<? extends ServiceDescriptorProto> iterable) {
                if (this.result.service_.isEmpty()) {
                    this.result.service_ = new ArrayList();
                }
                GeneratedMessage.Builder.addAll(iterable, this.result.service_);
                return this;
            }

            public Builder clearService() {
                this.result.service_ = Collections.emptyList();
                return this;
            }

            public List<FieldDescriptorProto> getExtensionList() {
                return Collections.unmodifiableList(this.result.extension_);
            }

            public int getExtensionCount() {
                return this.result.getExtensionCount();
            }

            public FieldDescriptorProto getExtension(int i) {
                return this.result.getExtension(i);
            }

            public Builder setExtension(int i, FieldDescriptorProto fieldDescriptorProto) {
                fieldDescriptorProto.getClass();
                this.result.extension_.set(i, fieldDescriptorProto);
                return this;
            }

            public Builder setExtension(int i, FieldDescriptorProto.Builder builder) {
                this.result.extension_.set(i, builder.build());
                return this;
            }

            public Builder addExtension(FieldDescriptorProto fieldDescriptorProto) {
                fieldDescriptorProto.getClass();
                if (this.result.extension_.isEmpty()) {
                    this.result.extension_ = new ArrayList();
                }
                this.result.extension_.add(fieldDescriptorProto);
                return this;
            }

            public Builder addExtension(FieldDescriptorProto.Builder builder) {
                if (this.result.extension_.isEmpty()) {
                    this.result.extension_ = new ArrayList();
                }
                this.result.extension_.add(builder.build());
                return this;
            }

            public Builder addAllExtension(Iterable<? extends FieldDescriptorProto> iterable) {
                if (this.result.extension_.isEmpty()) {
                    this.result.extension_ = new ArrayList();
                }
                GeneratedMessage.Builder.addAll(iterable, this.result.extension_);
                return this;
            }

            public Builder clearExtension() {
                this.result.extension_ = Collections.emptyList();
                return this;
            }

            public boolean hasOptions() {
                return this.result.hasOptions();
            }

            public FileOptions getOptions() {
                return this.result.getOptions();
            }

            public Builder setOptions(FileOptions fileOptions) {
                fileOptions.getClass();
                this.result.hasOptions = true;
                this.result.options_ = fileOptions;
                return this;
            }

            public Builder setOptions(FileOptions.Builder builder) {
                this.result.hasOptions = true;
                this.result.options_ = builder.build();
                return this;
            }

            public Builder mergeOptions(FileOptions fileOptions) {
                if (!this.result.hasOptions() || this.result.options_ == FileOptions.getDefaultInstance()) {
                    this.result.options_ = fileOptions;
                } else {
                    FileDescriptorProto fileDescriptorProto = this.result;
                    fileDescriptorProto.options_ = FileOptions.newBuilder(fileDescriptorProto.options_).mergeFrom(fileOptions).buildPartial();
                }
                this.result.hasOptions = true;
                return this;
            }

            public Builder clearOptions() {
                this.result.hasOptions = false;
                this.result.options_ = FileOptions.getDefaultInstance();
                return this;
            }
        }

        static {
            FileDescriptorProto fileDescriptorProto = new FileDescriptorProto(true);
            defaultInstance = fileDescriptorProto;
            DescriptorProtos.internalForceInit();
            fileDescriptorProto.initFields();
        }
    }

    public static final class DescriptorProto extends GeneratedMessage {
        public static final int ENUM_TYPE_FIELD_NUMBER = 4;
        public static final int EXTENSION_FIELD_NUMBER = 6;
        public static final int EXTENSION_RANGE_FIELD_NUMBER = 5;
        public static final int FIELD_FIELD_NUMBER = 2;
        public static final int NAME_FIELD_NUMBER = 1;
        public static final int NESTED_TYPE_FIELD_NUMBER = 3;
        public static final int OPTIONS_FIELD_NUMBER = 7;
        private static final DescriptorProto defaultInstance;
        private List<EnumDescriptorProto> enumType_;
        private List<ExtensionRange> extensionRange_;
        private List<FieldDescriptorProto> extension_;
        private List<FieldDescriptorProto> field_;
        private boolean hasName;
        private boolean hasOptions;
        private int memoizedSerializedSize;
        private String name_;
        private List<DescriptorProto> nestedType_;
        private MessageOptions options_;

        private DescriptorProto() {
            this.name_ = "";
            this.field_ = Collections.emptyList();
            this.extension_ = Collections.emptyList();
            this.nestedType_ = Collections.emptyList();
            this.enumType_ = Collections.emptyList();
            this.extensionRange_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private DescriptorProto(boolean z) {
            this.name_ = "";
            this.field_ = Collections.emptyList();
            this.extension_ = Collections.emptyList();
            this.nestedType_ = Collections.emptyList();
            this.enumType_ = Collections.emptyList();
            this.extensionRange_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
        }

        public static DescriptorProto getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public DescriptorProto getDefaultInstanceForType() {
            return defaultInstance;
        }

        public static final Descriptors.Descriptor getDescriptor() {
            return DescriptorProtos.internal_static_google_protobuf_DescriptorProto_descriptor;
        }

        @Override // com.google.protobuf.GeneratedMessage
        protected GeneratedMessage.FieldAccessorTable internalGetFieldAccessorTable() {
            return DescriptorProtos.f67x907d0bf0;
        }

        public static final class ExtensionRange extends GeneratedMessage {
            public static final int END_FIELD_NUMBER = 2;
            public static final int START_FIELD_NUMBER = 1;
            private static final ExtensionRange defaultInstance;
            private int end_;
            private boolean hasEnd;
            private boolean hasStart;
            private int memoizedSerializedSize;
            private int start_;

            private void initFields() {
            }

            @Override // com.google.protobuf.GeneratedMessage, com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
            public final boolean isInitialized() {
                return true;
            }

            private ExtensionRange() {
                this.start_ = 0;
                this.end_ = 0;
                this.memoizedSerializedSize = -1;
                initFields();
            }

            private ExtensionRange(boolean z) {
                this.start_ = 0;
                this.end_ = 0;
                this.memoizedSerializedSize = -1;
            }

            public static ExtensionRange getDefaultInstance() {
                return defaultInstance;
            }

            @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
            public ExtensionRange getDefaultInstanceForType() {
                return defaultInstance;
            }

            public static final Descriptors.Descriptor getDescriptor() {
                return DescriptorProtos.f65x1458f8d;
            }

            @Override // com.google.protobuf.GeneratedMessage
            protected GeneratedMessage.FieldAccessorTable internalGetFieldAccessorTable() {
                return DescriptorProtos.f66xf366d90b;
            }

            public boolean hasStart() {
                return this.hasStart;
            }

            public int getStart() {
                return this.start_;
            }

            public boolean hasEnd() {
                return this.hasEnd;
            }

            public int getEnd() {
                return this.end_;
            }

            @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
            public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
                getSerializedSize();
                if (hasStart()) {
                    codedOutputStream.writeInt32(1, getStart());
                }
                if (hasEnd()) {
                    codedOutputStream.writeInt32(2, getEnd());
                }
                getUnknownFields().writeTo(codedOutputStream);
            }

            @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
            public int getSerializedSize() {
                int i = this.memoizedSerializedSize;
                if (i != -1) {
                    return i;
                }
                int iComputeInt32Size = hasStart() ? CodedOutputStream.computeInt32Size(1, getStart()) : 0;
                if (hasEnd()) {
                    iComputeInt32Size += CodedOutputStream.computeInt32Size(2, getEnd());
                }
                int serializedSize = iComputeInt32Size + getUnknownFields().getSerializedSize();
                this.memoizedSerializedSize = serializedSize;
                return serializedSize;
            }

            /* JADX WARN: Multi-variable type inference failed */
            public static ExtensionRange parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
                return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
            }

            /* JADX WARN: Multi-variable type inference failed */
            public static ExtensionRange parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
                return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
            }

            /* JADX WARN: Multi-variable type inference failed */
            public static ExtensionRange parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
                return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
            }

            /* JADX WARN: Multi-variable type inference failed */
            public static ExtensionRange parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
                return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
            }

            /* JADX WARN: Multi-variable type inference failed */
            public static ExtensionRange parseFrom(InputStream inputStream) throws IOException {
                return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
            }

            /* JADX WARN: Multi-variable type inference failed */
            public static ExtensionRange parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
            }

            public static ExtensionRange parseDelimitedFrom(InputStream inputStream) throws IOException {
                Builder builderNewBuilder = newBuilder();
                if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                    return builderNewBuilder.buildParsed();
                }
                return null;
            }

            public static ExtensionRange parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                Builder builderNewBuilder = newBuilder();
                if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                    return builderNewBuilder.buildParsed();
                }
                return null;
            }

            /* JADX WARN: Multi-variable type inference failed */
            public static ExtensionRange parseFrom(CodedInputStream codedInputStream) throws IOException {
                return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
            }

            public static ExtensionRange parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
            }

            public static Builder newBuilder() {
                return Builder.create();
            }

            @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
            public Builder newBuilderForType() {
                return newBuilder();
            }

            public static Builder newBuilder(ExtensionRange extensionRange) {
                return newBuilder().mergeFrom(extensionRange);
            }

            @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
            public Builder toBuilder() {
                return newBuilder(this);
            }

            public static final class Builder extends GeneratedMessage.Builder<Builder> {
                private ExtensionRange result;

                private Builder() {
                }

                /* JADX INFO: Access modifiers changed from: private */
                public static Builder create() {
                    Builder builder = new Builder();
                    builder.result = new ExtensionRange();
                    return builder;
                }

                /* JADX INFO: Access modifiers changed from: protected */
                @Override // com.google.protobuf.GeneratedMessage.Builder
                public ExtensionRange internalGetResult() {
                    return this.result;
                }

                @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
                public Builder clear() {
                    if (this.result == null) {
                        throw new IllegalStateException("Cannot call clear() after build().");
                    }
                    this.result = new ExtensionRange();
                    return this;
                }

                @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder
                /* JADX INFO: renamed from: clone */
                public Builder mo125clone() {
                    return create().mergeFrom(this.result);
                }

                @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.Message.Builder
                public Descriptors.Descriptor getDescriptorForType() {
                    return ExtensionRange.getDescriptor();
                }

                @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
                public ExtensionRange getDefaultInstanceForType() {
                    return ExtensionRange.getDefaultInstance();
                }

                @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.MessageLite.Builder
                public boolean isInitialized() {
                    return this.result.isInitialized();
                }

                @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
                public ExtensionRange build() {
                    if (this.result != null && !isInitialized()) {
                        throw newUninitializedMessageException((Message) this.result);
                    }
                    return buildPartial();
                }

                /* JADX INFO: Access modifiers changed from: private */
                public ExtensionRange buildParsed() throws InvalidProtocolBufferException {
                    if (!isInitialized()) {
                        throw newUninitializedMessageException((Message) this.result).asInvalidProtocolBufferException();
                    }
                    return buildPartial();
                }

                @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
                public ExtensionRange buildPartial() {
                    ExtensionRange extensionRange = this.result;
                    if (extensionRange == null) {
                        throw new IllegalStateException("build() has already been called on this Builder.");
                    }
                    this.result = null;
                    return extensionRange;
                }

                @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.Message.Builder
                public Builder mergeFrom(Message message) {
                    if (message instanceof ExtensionRange) {
                        return mergeFrom((ExtensionRange) message);
                    }
                    super.mergeFrom(message);
                    return this;
                }

                public Builder mergeFrom(ExtensionRange extensionRange) {
                    if (extensionRange == ExtensionRange.getDefaultInstance()) {
                        return this;
                    }
                    if (extensionRange.hasStart()) {
                        setStart(extensionRange.getStart());
                    }
                    if (extensionRange.hasEnd()) {
                        setEnd(extensionRange.getEnd());
                    }
                    mergeUnknownFields(extensionRange.getUnknownFields());
                    return this;
                }

                @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
                public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                    UnknownFieldSet.Builder builderNewBuilder = UnknownFieldSet.newBuilder(getUnknownFields());
                    while (true) {
                        int tag = codedInputStream.readTag();
                        if (tag == 0) {
                            setUnknownFields(builderNewBuilder.build());
                            return this;
                        }
                        if (tag == 8) {
                            setStart(codedInputStream.readInt32());
                        } else if (tag != 16) {
                            if (!parseUnknownField(codedInputStream, builderNewBuilder, extensionRegistryLite, tag)) {
                                setUnknownFields(builderNewBuilder.build());
                                return this;
                            }
                        } else {
                            setEnd(codedInputStream.readInt32());
                        }
                    }
                }

                public boolean hasStart() {
                    return this.result.hasStart();
                }

                public int getStart() {
                    return this.result.getStart();
                }

                public Builder setStart(int i) {
                    this.result.hasStart = true;
                    this.result.start_ = i;
                    return this;
                }

                public Builder clearStart() {
                    this.result.hasStart = false;
                    this.result.start_ = 0;
                    return this;
                }

                public boolean hasEnd() {
                    return this.result.hasEnd();
                }

                public int getEnd() {
                    return this.result.getEnd();
                }

                public Builder setEnd(int i) {
                    this.result.hasEnd = true;
                    this.result.end_ = i;
                    return this;
                }

                public Builder clearEnd() {
                    this.result.hasEnd = false;
                    this.result.end_ = 0;
                    return this;
                }
            }

            static {
                ExtensionRange extensionRange = new ExtensionRange(true);
                defaultInstance = extensionRange;
                DescriptorProtos.internalForceInit();
                extensionRange.initFields();
            }
        }

        public boolean hasName() {
            return this.hasName;
        }

        public String getName() {
            return this.name_;
        }

        public List<FieldDescriptorProto> getFieldList() {
            return this.field_;
        }

        public int getFieldCount() {
            return this.field_.size();
        }

        public FieldDescriptorProto getField(int i) {
            return this.field_.get(i);
        }

        public List<FieldDescriptorProto> getExtensionList() {
            return this.extension_;
        }

        public int getExtensionCount() {
            return this.extension_.size();
        }

        public FieldDescriptorProto getExtension(int i) {
            return this.extension_.get(i);
        }

        public List<DescriptorProto> getNestedTypeList() {
            return this.nestedType_;
        }

        public int getNestedTypeCount() {
            return this.nestedType_.size();
        }

        public DescriptorProto getNestedType(int i) {
            return this.nestedType_.get(i);
        }

        public List<EnumDescriptorProto> getEnumTypeList() {
            return this.enumType_;
        }

        public int getEnumTypeCount() {
            return this.enumType_.size();
        }

        public EnumDescriptorProto getEnumType(int i) {
            return this.enumType_.get(i);
        }

        public List<ExtensionRange> getExtensionRangeList() {
            return this.extensionRange_;
        }

        public int getExtensionRangeCount() {
            return this.extensionRange_.size();
        }

        public ExtensionRange getExtensionRange(int i) {
            return this.extensionRange_.get(i);
        }

        public boolean hasOptions() {
            return this.hasOptions;
        }

        public MessageOptions getOptions() {
            return this.options_;
        }

        private void initFields() {
            this.options_ = MessageOptions.getDefaultInstance();
        }

        @Override // com.google.protobuf.GeneratedMessage, com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            Iterator<FieldDescriptorProto> it = getFieldList().iterator();
            while (it.hasNext()) {
                if (!it.next().isInitialized()) {
                    return false;
                }
            }
            Iterator<FieldDescriptorProto> it2 = getExtensionList().iterator();
            while (it2.hasNext()) {
                if (!it2.next().isInitialized()) {
                    return false;
                }
            }
            Iterator<DescriptorProto> it3 = getNestedTypeList().iterator();
            while (it3.hasNext()) {
                if (!it3.next().isInitialized()) {
                    return false;
                }
            }
            Iterator<EnumDescriptorProto> it4 = getEnumTypeList().iterator();
            while (it4.hasNext()) {
                if (!it4.next().isInitialized()) {
                    return false;
                }
            }
            return !hasOptions() || getOptions().isInitialized();
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasName()) {
                codedOutputStream.writeString(1, getName());
            }
            Iterator<FieldDescriptorProto> it = getFieldList().iterator();
            while (it.hasNext()) {
                codedOutputStream.writeMessage(2, it.next());
            }
            Iterator<DescriptorProto> it2 = getNestedTypeList().iterator();
            while (it2.hasNext()) {
                codedOutputStream.writeMessage(3, it2.next());
            }
            Iterator<EnumDescriptorProto> it3 = getEnumTypeList().iterator();
            while (it3.hasNext()) {
                codedOutputStream.writeMessage(4, it3.next());
            }
            Iterator<ExtensionRange> it4 = getExtensionRangeList().iterator();
            while (it4.hasNext()) {
                codedOutputStream.writeMessage(5, it4.next());
            }
            Iterator<FieldDescriptorProto> it5 = getExtensionList().iterator();
            while (it5.hasNext()) {
                codedOutputStream.writeMessage(6, it5.next());
            }
            if (hasOptions()) {
                codedOutputStream.writeMessage(7, getOptions());
            }
            getUnknownFields().writeTo(codedOutputStream);
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeStringSize = hasName() ? CodedOutputStream.computeStringSize(1, getName()) : 0;
            Iterator<FieldDescriptorProto> it = getFieldList().iterator();
            while (it.hasNext()) {
                iComputeStringSize += CodedOutputStream.computeMessageSize(2, it.next());
            }
            Iterator<DescriptorProto> it2 = getNestedTypeList().iterator();
            while (it2.hasNext()) {
                iComputeStringSize += CodedOutputStream.computeMessageSize(3, it2.next());
            }
            Iterator<EnumDescriptorProto> it3 = getEnumTypeList().iterator();
            while (it3.hasNext()) {
                iComputeStringSize += CodedOutputStream.computeMessageSize(4, it3.next());
            }
            Iterator<ExtensionRange> it4 = getExtensionRangeList().iterator();
            while (it4.hasNext()) {
                iComputeStringSize += CodedOutputStream.computeMessageSize(5, it4.next());
            }
            Iterator<FieldDescriptorProto> it5 = getExtensionList().iterator();
            while (it5.hasNext()) {
                iComputeStringSize += CodedOutputStream.computeMessageSize(6, it5.next());
            }
            if (hasOptions()) {
                iComputeStringSize += CodedOutputStream.computeMessageSize(7, getOptions());
            }
            int serializedSize = iComputeStringSize + getUnknownFields().getSerializedSize();
            this.memoizedSerializedSize = serializedSize;
            return serializedSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static DescriptorProto parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static DescriptorProto parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static DescriptorProto parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static DescriptorProto parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static DescriptorProto parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static DescriptorProto parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static DescriptorProto parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static DescriptorProto parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static DescriptorProto parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static DescriptorProto parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(DescriptorProto descriptorProto) {
            return newBuilder().mergeFrom(descriptorProto);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessage.Builder<Builder> {
            private DescriptorProto result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new DescriptorProto();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessage.Builder
            public DescriptorProto internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new DescriptorProto();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.Message.Builder
            public Descriptors.Descriptor getDescriptorForType() {
                return DescriptorProto.getDescriptor();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public DescriptorProto getDefaultInstanceForType() {
                return DescriptorProto.getDefaultInstance();
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public DescriptorProto build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public DescriptorProto buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public DescriptorProto buildPartial() {
                DescriptorProto descriptorProto = this.result;
                if (descriptorProto != null) {
                    if (descriptorProto.field_ != Collections.EMPTY_LIST) {
                        DescriptorProto descriptorProto2 = this.result;
                        descriptorProto2.field_ = Collections.unmodifiableList(descriptorProto2.field_);
                    }
                    if (this.result.extension_ != Collections.EMPTY_LIST) {
                        DescriptorProto descriptorProto3 = this.result;
                        descriptorProto3.extension_ = Collections.unmodifiableList(descriptorProto3.extension_);
                    }
                    if (this.result.nestedType_ != Collections.EMPTY_LIST) {
                        DescriptorProto descriptorProto4 = this.result;
                        descriptorProto4.nestedType_ = Collections.unmodifiableList(descriptorProto4.nestedType_);
                    }
                    if (this.result.enumType_ != Collections.EMPTY_LIST) {
                        DescriptorProto descriptorProto5 = this.result;
                        descriptorProto5.enumType_ = Collections.unmodifiableList(descriptorProto5.enumType_);
                    }
                    if (this.result.extensionRange_ != Collections.EMPTY_LIST) {
                        DescriptorProto descriptorProto6 = this.result;
                        descriptorProto6.extensionRange_ = Collections.unmodifiableList(descriptorProto6.extensionRange_);
                    }
                    DescriptorProto descriptorProto7 = this.result;
                    this.result = null;
                    return descriptorProto7;
                }
                throw new IllegalStateException("build() has already been called on this Builder.");
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(Message message) {
                if (message instanceof DescriptorProto) {
                    return mergeFrom((DescriptorProto) message);
                }
                super.mergeFrom(message);
                return this;
            }

            public Builder mergeFrom(DescriptorProto descriptorProto) {
                if (descriptorProto == DescriptorProto.getDefaultInstance()) {
                    return this;
                }
                if (descriptorProto.hasName()) {
                    setName(descriptorProto.getName());
                }
                if (!descriptorProto.field_.isEmpty()) {
                    if (this.result.field_.isEmpty()) {
                        this.result.field_ = new ArrayList();
                    }
                    this.result.field_.addAll(descriptorProto.field_);
                }
                if (!descriptorProto.extension_.isEmpty()) {
                    if (this.result.extension_.isEmpty()) {
                        this.result.extension_ = new ArrayList();
                    }
                    this.result.extension_.addAll(descriptorProto.extension_);
                }
                if (!descriptorProto.nestedType_.isEmpty()) {
                    if (this.result.nestedType_.isEmpty()) {
                        this.result.nestedType_ = new ArrayList();
                    }
                    this.result.nestedType_.addAll(descriptorProto.nestedType_);
                }
                if (!descriptorProto.enumType_.isEmpty()) {
                    if (this.result.enumType_.isEmpty()) {
                        this.result.enumType_ = new ArrayList();
                    }
                    this.result.enumType_.addAll(descriptorProto.enumType_);
                }
                if (!descriptorProto.extensionRange_.isEmpty()) {
                    if (this.result.extensionRange_.isEmpty()) {
                        this.result.extensionRange_ = new ArrayList();
                    }
                    this.result.extensionRange_.addAll(descriptorProto.extensionRange_);
                }
                if (descriptorProto.hasOptions()) {
                    mergeOptions(descriptorProto.getOptions());
                }
                mergeUnknownFields(descriptorProto.getUnknownFields());
                return this;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                UnknownFieldSet.Builder builderNewBuilder = UnknownFieldSet.newBuilder(getUnknownFields());
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        setUnknownFields(builderNewBuilder.build());
                        return this;
                    }
                    if (tag == 10) {
                        setName(codedInputStream.readString());
                    } else if (tag == 18) {
                        FieldDescriptorProto.Builder builderNewBuilder2 = FieldDescriptorProto.newBuilder();
                        codedInputStream.readMessage(builderNewBuilder2, extensionRegistryLite);
                        addField(builderNewBuilder2.buildPartial());
                    } else if (tag == 26) {
                        Builder builderNewBuilder3 = DescriptorProto.newBuilder();
                        codedInputStream.readMessage(builderNewBuilder3, extensionRegistryLite);
                        addNestedType(builderNewBuilder3.buildPartial());
                    } else if (tag == 34) {
                        EnumDescriptorProto.Builder builderNewBuilder4 = EnumDescriptorProto.newBuilder();
                        codedInputStream.readMessage(builderNewBuilder4, extensionRegistryLite);
                        addEnumType(builderNewBuilder4.buildPartial());
                    } else if (tag == 42) {
                        ExtensionRange.Builder builderNewBuilder5 = ExtensionRange.newBuilder();
                        codedInputStream.readMessage(builderNewBuilder5, extensionRegistryLite);
                        addExtensionRange(builderNewBuilder5.buildPartial());
                    } else if (tag == 50) {
                        FieldDescriptorProto.Builder builderNewBuilder6 = FieldDescriptorProto.newBuilder();
                        codedInputStream.readMessage(builderNewBuilder6, extensionRegistryLite);
                        addExtension(builderNewBuilder6.buildPartial());
                    } else if (tag != 58) {
                        if (!parseUnknownField(codedInputStream, builderNewBuilder, extensionRegistryLite, tag)) {
                            setUnknownFields(builderNewBuilder.build());
                            return this;
                        }
                    } else {
                        MessageOptions.Builder builderNewBuilder7 = MessageOptions.newBuilder();
                        if (hasOptions()) {
                            builderNewBuilder7.mergeFrom(getOptions());
                        }
                        codedInputStream.readMessage(builderNewBuilder7, extensionRegistryLite);
                        setOptions(builderNewBuilder7.buildPartial());
                    }
                }
            }

            public boolean hasName() {
                return this.result.hasName();
            }

            public String getName() {
                return this.result.getName();
            }

            public Builder setName(String str) {
                str.getClass();
                this.result.hasName = true;
                this.result.name_ = str;
                return this;
            }

            public Builder clearName() {
                this.result.hasName = false;
                this.result.name_ = DescriptorProto.getDefaultInstance().getName();
                return this;
            }

            public List<FieldDescriptorProto> getFieldList() {
                return Collections.unmodifiableList(this.result.field_);
            }

            public int getFieldCount() {
                return this.result.getFieldCount();
            }

            public FieldDescriptorProto getField(int i) {
                return this.result.getField(i);
            }

            public Builder setField(int i, FieldDescriptorProto fieldDescriptorProto) {
                fieldDescriptorProto.getClass();
                this.result.field_.set(i, fieldDescriptorProto);
                return this;
            }

            public Builder setField(int i, FieldDescriptorProto.Builder builder) {
                this.result.field_.set(i, builder.build());
                return this;
            }

            public Builder addField(FieldDescriptorProto fieldDescriptorProto) {
                fieldDescriptorProto.getClass();
                if (this.result.field_.isEmpty()) {
                    this.result.field_ = new ArrayList();
                }
                this.result.field_.add(fieldDescriptorProto);
                return this;
            }

            public Builder addField(FieldDescriptorProto.Builder builder) {
                if (this.result.field_.isEmpty()) {
                    this.result.field_ = new ArrayList();
                }
                this.result.field_.add(builder.build());
                return this;
            }

            public Builder addAllField(Iterable<? extends FieldDescriptorProto> iterable) {
                if (this.result.field_.isEmpty()) {
                    this.result.field_ = new ArrayList();
                }
                GeneratedMessage.Builder.addAll(iterable, this.result.field_);
                return this;
            }

            public Builder clearField() {
                this.result.field_ = Collections.emptyList();
                return this;
            }

            public List<FieldDescriptorProto> getExtensionList() {
                return Collections.unmodifiableList(this.result.extension_);
            }

            public int getExtensionCount() {
                return this.result.getExtensionCount();
            }

            public FieldDescriptorProto getExtension(int i) {
                return this.result.getExtension(i);
            }

            public Builder setExtension(int i, FieldDescriptorProto fieldDescriptorProto) {
                fieldDescriptorProto.getClass();
                this.result.extension_.set(i, fieldDescriptorProto);
                return this;
            }

            public Builder setExtension(int i, FieldDescriptorProto.Builder builder) {
                this.result.extension_.set(i, builder.build());
                return this;
            }

            public Builder addExtension(FieldDescriptorProto fieldDescriptorProto) {
                fieldDescriptorProto.getClass();
                if (this.result.extension_.isEmpty()) {
                    this.result.extension_ = new ArrayList();
                }
                this.result.extension_.add(fieldDescriptorProto);
                return this;
            }

            public Builder addExtension(FieldDescriptorProto.Builder builder) {
                if (this.result.extension_.isEmpty()) {
                    this.result.extension_ = new ArrayList();
                }
                this.result.extension_.add(builder.build());
                return this;
            }

            public Builder addAllExtension(Iterable<? extends FieldDescriptorProto> iterable) {
                if (this.result.extension_.isEmpty()) {
                    this.result.extension_ = new ArrayList();
                }
                GeneratedMessage.Builder.addAll(iterable, this.result.extension_);
                return this;
            }

            public Builder clearExtension() {
                this.result.extension_ = Collections.emptyList();
                return this;
            }

            public List<DescriptorProto> getNestedTypeList() {
                return Collections.unmodifiableList(this.result.nestedType_);
            }

            public int getNestedTypeCount() {
                return this.result.getNestedTypeCount();
            }

            public DescriptorProto getNestedType(int i) {
                return this.result.getNestedType(i);
            }

            public Builder setNestedType(int i, DescriptorProto descriptorProto) {
                descriptorProto.getClass();
                this.result.nestedType_.set(i, descriptorProto);
                return this;
            }

            public Builder setNestedType(int i, Builder builder) {
                this.result.nestedType_.set(i, builder.build());
                return this;
            }

            public Builder addNestedType(DescriptorProto descriptorProto) {
                descriptorProto.getClass();
                if (this.result.nestedType_.isEmpty()) {
                    this.result.nestedType_ = new ArrayList();
                }
                this.result.nestedType_.add(descriptorProto);
                return this;
            }

            public Builder addNestedType(Builder builder) {
                if (this.result.nestedType_.isEmpty()) {
                    this.result.nestedType_ = new ArrayList();
                }
                this.result.nestedType_.add(builder.build());
                return this;
            }

            public Builder addAllNestedType(Iterable<? extends DescriptorProto> iterable) {
                if (this.result.nestedType_.isEmpty()) {
                    this.result.nestedType_ = new ArrayList();
                }
                GeneratedMessage.Builder.addAll(iterable, this.result.nestedType_);
                return this;
            }

            public Builder clearNestedType() {
                this.result.nestedType_ = Collections.emptyList();
                return this;
            }

            public List<EnumDescriptorProto> getEnumTypeList() {
                return Collections.unmodifiableList(this.result.enumType_);
            }

            public int getEnumTypeCount() {
                return this.result.getEnumTypeCount();
            }

            public EnumDescriptorProto getEnumType(int i) {
                return this.result.getEnumType(i);
            }

            public Builder setEnumType(int i, EnumDescriptorProto enumDescriptorProto) {
                enumDescriptorProto.getClass();
                this.result.enumType_.set(i, enumDescriptorProto);
                return this;
            }

            public Builder setEnumType(int i, EnumDescriptorProto.Builder builder) {
                this.result.enumType_.set(i, builder.build());
                return this;
            }

            public Builder addEnumType(EnumDescriptorProto enumDescriptorProto) {
                enumDescriptorProto.getClass();
                if (this.result.enumType_.isEmpty()) {
                    this.result.enumType_ = new ArrayList();
                }
                this.result.enumType_.add(enumDescriptorProto);
                return this;
            }

            public Builder addEnumType(EnumDescriptorProto.Builder builder) {
                if (this.result.enumType_.isEmpty()) {
                    this.result.enumType_ = new ArrayList();
                }
                this.result.enumType_.add(builder.build());
                return this;
            }

            public Builder addAllEnumType(Iterable<? extends EnumDescriptorProto> iterable) {
                if (this.result.enumType_.isEmpty()) {
                    this.result.enumType_ = new ArrayList();
                }
                GeneratedMessage.Builder.addAll(iterable, this.result.enumType_);
                return this;
            }

            public Builder clearEnumType() {
                this.result.enumType_ = Collections.emptyList();
                return this;
            }

            public List<ExtensionRange> getExtensionRangeList() {
                return Collections.unmodifiableList(this.result.extensionRange_);
            }

            public int getExtensionRangeCount() {
                return this.result.getExtensionRangeCount();
            }

            public ExtensionRange getExtensionRange(int i) {
                return this.result.getExtensionRange(i);
            }

            public Builder setExtensionRange(int i, ExtensionRange extensionRange) {
                extensionRange.getClass();
                this.result.extensionRange_.set(i, extensionRange);
                return this;
            }

            public Builder setExtensionRange(int i, ExtensionRange.Builder builder) {
                this.result.extensionRange_.set(i, builder.build());
                return this;
            }

            public Builder addExtensionRange(ExtensionRange extensionRange) {
                extensionRange.getClass();
                if (this.result.extensionRange_.isEmpty()) {
                    this.result.extensionRange_ = new ArrayList();
                }
                this.result.extensionRange_.add(extensionRange);
                return this;
            }

            public Builder addExtensionRange(ExtensionRange.Builder builder) {
                if (this.result.extensionRange_.isEmpty()) {
                    this.result.extensionRange_ = new ArrayList();
                }
                this.result.extensionRange_.add(builder.build());
                return this;
            }

            public Builder addAllExtensionRange(Iterable<? extends ExtensionRange> iterable) {
                if (this.result.extensionRange_.isEmpty()) {
                    this.result.extensionRange_ = new ArrayList();
                }
                GeneratedMessage.Builder.addAll(iterable, this.result.extensionRange_);
                return this;
            }

            public Builder clearExtensionRange() {
                this.result.extensionRange_ = Collections.emptyList();
                return this;
            }

            public boolean hasOptions() {
                return this.result.hasOptions();
            }

            public MessageOptions getOptions() {
                return this.result.getOptions();
            }

            public Builder setOptions(MessageOptions messageOptions) {
                messageOptions.getClass();
                this.result.hasOptions = true;
                this.result.options_ = messageOptions;
                return this;
            }

            public Builder setOptions(MessageOptions.Builder builder) {
                this.result.hasOptions = true;
                this.result.options_ = builder.build();
                return this;
            }

            public Builder mergeOptions(MessageOptions messageOptions) {
                if (!this.result.hasOptions() || this.result.options_ == MessageOptions.getDefaultInstance()) {
                    this.result.options_ = messageOptions;
                } else {
                    DescriptorProto descriptorProto = this.result;
                    descriptorProto.options_ = MessageOptions.newBuilder(descriptorProto.options_).mergeFrom(messageOptions).buildPartial();
                }
                this.result.hasOptions = true;
                return this;
            }

            public Builder clearOptions() {
                this.result.hasOptions = false;
                this.result.options_ = MessageOptions.getDefaultInstance();
                return this;
            }
        }

        static {
            DescriptorProto descriptorProto = new DescriptorProto(true);
            defaultInstance = descriptorProto;
            DescriptorProtos.internalForceInit();
            descriptorProto.initFields();
        }
    }

    public static final class FieldDescriptorProto extends GeneratedMessage {
        public static final int DEFAULT_VALUE_FIELD_NUMBER = 7;
        public static final int EXTENDEE_FIELD_NUMBER = 2;
        public static final int LABEL_FIELD_NUMBER = 4;
        public static final int NAME_FIELD_NUMBER = 1;
        public static final int NUMBER_FIELD_NUMBER = 3;
        public static final int OPTIONS_FIELD_NUMBER = 8;
        public static final int TYPE_FIELD_NUMBER = 5;
        public static final int TYPE_NAME_FIELD_NUMBER = 6;
        private static final FieldDescriptorProto defaultInstance;
        private String defaultValue_;
        private String extendee_;
        private boolean hasDefaultValue;
        private boolean hasExtendee;
        private boolean hasLabel;
        private boolean hasName;
        private boolean hasNumber;
        private boolean hasOptions;
        private boolean hasType;
        private boolean hasTypeName;
        private Label label_;
        private int memoizedSerializedSize;
        private String name_;
        private int number_;
        private FieldOptions options_;
        private String typeName_;
        private Type type_;

        private FieldDescriptorProto() {
            this.name_ = "";
            this.number_ = 0;
            this.typeName_ = "";
            this.extendee_ = "";
            this.defaultValue_ = "";
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private FieldDescriptorProto(boolean z) {
            this.name_ = "";
            this.number_ = 0;
            this.typeName_ = "";
            this.extendee_ = "";
            this.defaultValue_ = "";
            this.memoizedSerializedSize = -1;
        }

        public static FieldDescriptorProto getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public FieldDescriptorProto getDefaultInstanceForType() {
            return defaultInstance;
        }

        public static final Descriptors.Descriptor getDescriptor() {
            return DescriptorProtos.internal_static_google_protobuf_FieldDescriptorProto_descriptor;
        }

        @Override // com.google.protobuf.GeneratedMessage
        protected GeneratedMessage.FieldAccessorTable internalGetFieldAccessorTable() {
            return DescriptorProtos.f72x4734b330;
        }

        public enum Type implements ProtocolMessageEnum {
            TYPE_DOUBLE(0, 1),
            TYPE_FLOAT(1, 2),
            TYPE_INT64(2, 3),
            TYPE_UINT64(3, 4),
            TYPE_INT32(4, 5),
            TYPE_FIXED64(5, 6),
            TYPE_FIXED32(6, 7),
            TYPE_BOOL(7, 8),
            TYPE_STRING(8, 9),
            TYPE_GROUP(9, 10),
            TYPE_MESSAGE(10, 11),
            TYPE_BYTES(11, 12),
            TYPE_UINT32(12, 13),
            TYPE_ENUM(13, 14),
            TYPE_SFIXED32(14, 15),
            TYPE_SFIXED64(15, 16),
            TYPE_SINT32(16, 17),
            TYPE_SINT64(17, 18);

            private static final Type[] VALUES;
            private static Internal.EnumLiteMap<Type> internalValueMap;
            private final int index;
            private final int value;

            static {
                Type type = TYPE_DOUBLE;
                Type type2 = TYPE_FLOAT;
                Type type3 = TYPE_INT64;
                Type type4 = TYPE_UINT64;
                Type type5 = TYPE_INT32;
                Type type6 = TYPE_FIXED64;
                Type type7 = TYPE_FIXED32;
                Type type8 = TYPE_BOOL;
                Type type9 = TYPE_STRING;
                Type type10 = TYPE_GROUP;
                Type type11 = TYPE_MESSAGE;
                Type type12 = TYPE_BYTES;
                Type type13 = TYPE_UINT32;
                Type type14 = TYPE_ENUM;
                Type type15 = TYPE_SFIXED32;
                Type type16 = TYPE_SFIXED64;
                Type type17 = TYPE_SINT32;
                Type type18 = TYPE_SINT64;
                internalValueMap = new Internal.EnumLiteMap<Type>() { // from class: com.google.protobuf.DescriptorProtos.FieldDescriptorProto.Type.1
                    @Override // com.google.protobuf.Internal.EnumLiteMap
                    public Type findValueByNumber(int i) {
                        return Type.valueOf(i);
                    }
                };
                VALUES = new Type[]{type, type2, type3, type4, type5, type6, type7, type8, type9, type10, type11, type12, type13, type14, type15, type16, type17, type18};
                DescriptorProtos.getDescriptor();
            }

            @Override // com.google.protobuf.ProtocolMessageEnum, com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static Type valueOf(int i) {
                switch (i) {
                    case 1:
                        return TYPE_DOUBLE;
                    case 2:
                        return TYPE_FLOAT;
                    case 3:
                        return TYPE_INT64;
                    case 4:
                        return TYPE_UINT64;
                    case 5:
                        return TYPE_INT32;
                    case 6:
                        return TYPE_FIXED64;
                    case 7:
                        return TYPE_FIXED32;
                    case 8:
                        return TYPE_BOOL;
                    case 9:
                        return TYPE_STRING;
                    case 10:
                        return TYPE_GROUP;
                    case 11:
                        return TYPE_MESSAGE;
                    case 12:
                        return TYPE_BYTES;
                    case 13:
                        return TYPE_UINT32;
                    case 14:
                        return TYPE_ENUM;
                    case 15:
                        return TYPE_SFIXED32;
                    case 16:
                        return TYPE_SFIXED64;
                    case 17:
                        return TYPE_SINT32;
                    case 18:
                        return TYPE_SINT64;
                    default:
                        return null;
                }
            }

            public static Internal.EnumLiteMap<Type> internalGetValueMap() {
                return internalValueMap;
            }

            @Override // com.google.protobuf.ProtocolMessageEnum
            public final Descriptors.EnumValueDescriptor getValueDescriptor() {
                return getDescriptor().getValues().get(this.index);
            }

            @Override // com.google.protobuf.ProtocolMessageEnum
            public final Descriptors.EnumDescriptor getDescriptorForType() {
                return getDescriptor();
            }

            public static final Descriptors.EnumDescriptor getDescriptor() {
                return FieldDescriptorProto.getDescriptor().getEnumTypes().get(0);
            }

            public static Type valueOf(Descriptors.EnumValueDescriptor enumValueDescriptor) {
                if (enumValueDescriptor.getType() != getDescriptor()) {
                    throw new IllegalArgumentException("EnumValueDescriptor is not for this type.");
                }
                return VALUES[enumValueDescriptor.getIndex()];
            }

            Type(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public enum Label implements ProtocolMessageEnum {
            LABEL_OPTIONAL(0, 1),
            LABEL_REQUIRED(1, 2),
            LABEL_REPEATED(2, 3);

            private static final Label[] VALUES;
            private static Internal.EnumLiteMap<Label> internalValueMap;
            private final int index;
            private final int value;

            static {
                Label label = LABEL_OPTIONAL;
                Label label2 = LABEL_REQUIRED;
                Label label3 = LABEL_REPEATED;
                internalValueMap = new Internal.EnumLiteMap<Label>() { // from class: com.google.protobuf.DescriptorProtos.FieldDescriptorProto.Label.1
                    @Override // com.google.protobuf.Internal.EnumLiteMap
                    public Label findValueByNumber(int i) {
                        return Label.valueOf(i);
                    }
                };
                VALUES = new Label[]{label, label2, label3};
                DescriptorProtos.getDescriptor();
            }

            @Override // com.google.protobuf.ProtocolMessageEnum, com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static Label valueOf(int i) {
                if (i == 1) {
                    return LABEL_OPTIONAL;
                }
                if (i == 2) {
                    return LABEL_REQUIRED;
                }
                if (i != 3) {
                    return null;
                }
                return LABEL_REPEATED;
            }

            public static Internal.EnumLiteMap<Label> internalGetValueMap() {
                return internalValueMap;
            }

            @Override // com.google.protobuf.ProtocolMessageEnum
            public final Descriptors.EnumValueDescriptor getValueDescriptor() {
                return getDescriptor().getValues().get(this.index);
            }

            @Override // com.google.protobuf.ProtocolMessageEnum
            public final Descriptors.EnumDescriptor getDescriptorForType() {
                return getDescriptor();
            }

            public static final Descriptors.EnumDescriptor getDescriptor() {
                return FieldDescriptorProto.getDescriptor().getEnumTypes().get(1);
            }

            public static Label valueOf(Descriptors.EnumValueDescriptor enumValueDescriptor) {
                if (enumValueDescriptor.getType() != getDescriptor()) {
                    throw new IllegalArgumentException("EnumValueDescriptor is not for this type.");
                }
                return VALUES[enumValueDescriptor.getIndex()];
            }

            Label(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public boolean hasName() {
            return this.hasName;
        }

        public String getName() {
            return this.name_;
        }

        public boolean hasNumber() {
            return this.hasNumber;
        }

        public int getNumber() {
            return this.number_;
        }

        public boolean hasLabel() {
            return this.hasLabel;
        }

        public Label getLabel() {
            return this.label_;
        }

        public boolean hasType() {
            return this.hasType;
        }

        public Type getType() {
            return this.type_;
        }

        public boolean hasTypeName() {
            return this.hasTypeName;
        }

        public String getTypeName() {
            return this.typeName_;
        }

        public boolean hasExtendee() {
            return this.hasExtendee;
        }

        public String getExtendee() {
            return this.extendee_;
        }

        public boolean hasDefaultValue() {
            return this.hasDefaultValue;
        }

        public String getDefaultValue() {
            return this.defaultValue_;
        }

        public boolean hasOptions() {
            return this.hasOptions;
        }

        public FieldOptions getOptions() {
            return this.options_;
        }

        private void initFields() {
            this.label_ = Label.LABEL_OPTIONAL;
            this.type_ = Type.TYPE_DOUBLE;
            this.options_ = FieldOptions.getDefaultInstance();
        }

        @Override // com.google.protobuf.GeneratedMessage, com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return !hasOptions() || getOptions().isInitialized();
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasName()) {
                codedOutputStream.writeString(1, getName());
            }
            if (hasExtendee()) {
                codedOutputStream.writeString(2, getExtendee());
            }
            if (hasNumber()) {
                codedOutputStream.writeInt32(3, getNumber());
            }
            if (hasLabel()) {
                codedOutputStream.writeEnum(4, getLabel().getNumber());
            }
            if (hasType()) {
                codedOutputStream.writeEnum(5, getType().getNumber());
            }
            if (hasTypeName()) {
                codedOutputStream.writeString(6, getTypeName());
            }
            if (hasDefaultValue()) {
                codedOutputStream.writeString(7, getDefaultValue());
            }
            if (hasOptions()) {
                codedOutputStream.writeMessage(8, getOptions());
            }
            getUnknownFields().writeTo(codedOutputStream);
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeStringSize = hasName() ? CodedOutputStream.computeStringSize(1, getName()) : 0;
            if (hasExtendee()) {
                iComputeStringSize += CodedOutputStream.computeStringSize(2, getExtendee());
            }
            if (hasNumber()) {
                iComputeStringSize += CodedOutputStream.computeInt32Size(3, getNumber());
            }
            if (hasLabel()) {
                iComputeStringSize += CodedOutputStream.computeEnumSize(4, getLabel().getNumber());
            }
            if (hasType()) {
                iComputeStringSize += CodedOutputStream.computeEnumSize(5, getType().getNumber());
            }
            if (hasTypeName()) {
                iComputeStringSize += CodedOutputStream.computeStringSize(6, getTypeName());
            }
            if (hasDefaultValue()) {
                iComputeStringSize += CodedOutputStream.computeStringSize(7, getDefaultValue());
            }
            if (hasOptions()) {
                iComputeStringSize += CodedOutputStream.computeMessageSize(8, getOptions());
            }
            int serializedSize = iComputeStringSize + getUnknownFields().getSerializedSize();
            this.memoizedSerializedSize = serializedSize;
            return serializedSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FieldDescriptorProto parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FieldDescriptorProto parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FieldDescriptorProto parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FieldDescriptorProto parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FieldDescriptorProto parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FieldDescriptorProto parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static FieldDescriptorProto parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static FieldDescriptorProto parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FieldDescriptorProto parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static FieldDescriptorProto parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(FieldDescriptorProto fieldDescriptorProto) {
            return newBuilder().mergeFrom(fieldDescriptorProto);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessage.Builder<Builder> {
            private FieldDescriptorProto result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new FieldDescriptorProto();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessage.Builder
            public FieldDescriptorProto internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new FieldDescriptorProto();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.Message.Builder
            public Descriptors.Descriptor getDescriptorForType() {
                return FieldDescriptorProto.getDescriptor();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public FieldDescriptorProto getDefaultInstanceForType() {
                return FieldDescriptorProto.getDefaultInstance();
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public FieldDescriptorProto build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public FieldDescriptorProto buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public FieldDescriptorProto buildPartial() {
                FieldDescriptorProto fieldDescriptorProto = this.result;
                if (fieldDescriptorProto == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return fieldDescriptorProto;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(Message message) {
                if (message instanceof FieldDescriptorProto) {
                    return mergeFrom((FieldDescriptorProto) message);
                }
                super.mergeFrom(message);
                return this;
            }

            public Builder mergeFrom(FieldDescriptorProto fieldDescriptorProto) {
                if (fieldDescriptorProto == FieldDescriptorProto.getDefaultInstance()) {
                    return this;
                }
                if (fieldDescriptorProto.hasName()) {
                    setName(fieldDescriptorProto.getName());
                }
                if (fieldDescriptorProto.hasNumber()) {
                    setNumber(fieldDescriptorProto.getNumber());
                }
                if (fieldDescriptorProto.hasLabel()) {
                    setLabel(fieldDescriptorProto.getLabel());
                }
                if (fieldDescriptorProto.hasType()) {
                    setType(fieldDescriptorProto.getType());
                }
                if (fieldDescriptorProto.hasTypeName()) {
                    setTypeName(fieldDescriptorProto.getTypeName());
                }
                if (fieldDescriptorProto.hasExtendee()) {
                    setExtendee(fieldDescriptorProto.getExtendee());
                }
                if (fieldDescriptorProto.hasDefaultValue()) {
                    setDefaultValue(fieldDescriptorProto.getDefaultValue());
                }
                if (fieldDescriptorProto.hasOptions()) {
                    mergeOptions(fieldDescriptorProto.getOptions());
                }
                mergeUnknownFields(fieldDescriptorProto.getUnknownFields());
                return this;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                UnknownFieldSet.Builder builderNewBuilder = UnknownFieldSet.newBuilder(getUnknownFields());
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        setUnknownFields(builderNewBuilder.build());
                        return this;
                    }
                    if (tag == 10) {
                        setName(codedInputStream.readString());
                    } else if (tag == 18) {
                        setExtendee(codedInputStream.readString());
                    } else if (tag == 24) {
                        setNumber(codedInputStream.readInt32());
                    } else if (tag == 32) {
                        int i = codedInputStream.readEnum();
                        Label labelValueOf = Label.valueOf(i);
                        if (labelValueOf == null) {
                            builderNewBuilder.mergeVarintField(4, i);
                        } else {
                            setLabel(labelValueOf);
                        }
                    } else if (tag == 40) {
                        int i2 = codedInputStream.readEnum();
                        Type typeValueOf = Type.valueOf(i2);
                        if (typeValueOf == null) {
                            builderNewBuilder.mergeVarintField(5, i2);
                        } else {
                            setType(typeValueOf);
                        }
                    } else if (tag == 50) {
                        setTypeName(codedInputStream.readString());
                    } else if (tag == 58) {
                        setDefaultValue(codedInputStream.readString());
                    } else if (tag != 66) {
                        if (!parseUnknownField(codedInputStream, builderNewBuilder, extensionRegistryLite, tag)) {
                            setUnknownFields(builderNewBuilder.build());
                            return this;
                        }
                    } else {
                        FieldOptions.Builder builderNewBuilder2 = FieldOptions.newBuilder();
                        if (hasOptions()) {
                            builderNewBuilder2.mergeFrom(getOptions());
                        }
                        codedInputStream.readMessage(builderNewBuilder2, extensionRegistryLite);
                        setOptions(builderNewBuilder2.buildPartial());
                    }
                }
            }

            public boolean hasName() {
                return this.result.hasName();
            }

            public String getName() {
                return this.result.getName();
            }

            public Builder setName(String str) {
                str.getClass();
                this.result.hasName = true;
                this.result.name_ = str;
                return this;
            }

            public Builder clearName() {
                this.result.hasName = false;
                this.result.name_ = FieldDescriptorProto.getDefaultInstance().getName();
                return this;
            }

            public boolean hasNumber() {
                return this.result.hasNumber();
            }

            public int getNumber() {
                return this.result.getNumber();
            }

            public Builder setNumber(int i) {
                this.result.hasNumber = true;
                this.result.number_ = i;
                return this;
            }

            public Builder clearNumber() {
                this.result.hasNumber = false;
                this.result.number_ = 0;
                return this;
            }

            public boolean hasLabel() {
                return this.result.hasLabel();
            }

            public Label getLabel() {
                return this.result.getLabel();
            }

            public Builder setLabel(Label label) {
                label.getClass();
                this.result.hasLabel = true;
                this.result.label_ = label;
                return this;
            }

            public Builder clearLabel() {
                this.result.hasLabel = false;
                this.result.label_ = Label.LABEL_OPTIONAL;
                return this;
            }

            public boolean hasType() {
                return this.result.hasType();
            }

            public Type getType() {
                return this.result.getType();
            }

            public Builder setType(Type type) {
                type.getClass();
                this.result.hasType = true;
                this.result.type_ = type;
                return this;
            }

            public Builder clearType() {
                this.result.hasType = false;
                this.result.type_ = Type.TYPE_DOUBLE;
                return this;
            }

            public boolean hasTypeName() {
                return this.result.hasTypeName();
            }

            public String getTypeName() {
                return this.result.getTypeName();
            }

            public Builder setTypeName(String str) {
                str.getClass();
                this.result.hasTypeName = true;
                this.result.typeName_ = str;
                return this;
            }

            public Builder clearTypeName() {
                this.result.hasTypeName = false;
                this.result.typeName_ = FieldDescriptorProto.getDefaultInstance().getTypeName();
                return this;
            }

            public boolean hasExtendee() {
                return this.result.hasExtendee();
            }

            public String getExtendee() {
                return this.result.getExtendee();
            }

            public Builder setExtendee(String str) {
                str.getClass();
                this.result.hasExtendee = true;
                this.result.extendee_ = str;
                return this;
            }

            public Builder clearExtendee() {
                this.result.hasExtendee = false;
                this.result.extendee_ = FieldDescriptorProto.getDefaultInstance().getExtendee();
                return this;
            }

            public boolean hasDefaultValue() {
                return this.result.hasDefaultValue();
            }

            public String getDefaultValue() {
                return this.result.getDefaultValue();
            }

            public Builder setDefaultValue(String str) {
                str.getClass();
                this.result.hasDefaultValue = true;
                this.result.defaultValue_ = str;
                return this;
            }

            public Builder clearDefaultValue() {
                this.result.hasDefaultValue = false;
                this.result.defaultValue_ = FieldDescriptorProto.getDefaultInstance().getDefaultValue();
                return this;
            }

            public boolean hasOptions() {
                return this.result.hasOptions();
            }

            public FieldOptions getOptions() {
                return this.result.getOptions();
            }

            public Builder setOptions(FieldOptions fieldOptions) {
                fieldOptions.getClass();
                this.result.hasOptions = true;
                this.result.options_ = fieldOptions;
                return this;
            }

            public Builder setOptions(FieldOptions.Builder builder) {
                this.result.hasOptions = true;
                this.result.options_ = builder.build();
                return this;
            }

            public Builder mergeOptions(FieldOptions fieldOptions) {
                if (!this.result.hasOptions() || this.result.options_ == FieldOptions.getDefaultInstance()) {
                    this.result.options_ = fieldOptions;
                } else {
                    FieldDescriptorProto fieldDescriptorProto = this.result;
                    fieldDescriptorProto.options_ = FieldOptions.newBuilder(fieldDescriptorProto.options_).mergeFrom(fieldOptions).buildPartial();
                }
                this.result.hasOptions = true;
                return this;
            }

            public Builder clearOptions() {
                this.result.hasOptions = false;
                this.result.options_ = FieldOptions.getDefaultInstance();
                return this;
            }
        }

        static {
            FieldDescriptorProto fieldDescriptorProto = new FieldDescriptorProto(true);
            defaultInstance = fieldDescriptorProto;
            DescriptorProtos.internalForceInit();
            fieldDescriptorProto.initFields();
        }
    }

    public static final class EnumDescriptorProto extends GeneratedMessage {
        public static final int NAME_FIELD_NUMBER = 1;
        public static final int OPTIONS_FIELD_NUMBER = 3;
        public static final int VALUE_FIELD_NUMBER = 2;
        private static final EnumDescriptorProto defaultInstance;
        private boolean hasName;
        private boolean hasOptions;
        private int memoizedSerializedSize;
        private String name_;
        private EnumOptions options_;
        private List<EnumValueDescriptorProto> value_;

        private EnumDescriptorProto() {
            this.name_ = "";
            this.value_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private EnumDescriptorProto(boolean z) {
            this.name_ = "";
            this.value_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
        }

        public static EnumDescriptorProto getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public EnumDescriptorProto getDefaultInstanceForType() {
            return defaultInstance;
        }

        public static final Descriptors.Descriptor getDescriptor() {
            return DescriptorProtos.internal_static_google_protobuf_EnumDescriptorProto_descriptor;
        }

        @Override // com.google.protobuf.GeneratedMessage
        protected GeneratedMessage.FieldAccessorTable internalGetFieldAccessorTable() {
            return DescriptorProtos.f68x9945f651;
        }

        public boolean hasName() {
            return this.hasName;
        }

        public String getName() {
            return this.name_;
        }

        public List<EnumValueDescriptorProto> getValueList() {
            return this.value_;
        }

        public int getValueCount() {
            return this.value_.size();
        }

        public EnumValueDescriptorProto getValue(int i) {
            return this.value_.get(i);
        }

        public boolean hasOptions() {
            return this.hasOptions;
        }

        public EnumOptions getOptions() {
            return this.options_;
        }

        private void initFields() {
            this.options_ = EnumOptions.getDefaultInstance();
        }

        @Override // com.google.protobuf.GeneratedMessage, com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            Iterator<EnumValueDescriptorProto> it = getValueList().iterator();
            while (it.hasNext()) {
                if (!it.next().isInitialized()) {
                    return false;
                }
            }
            return !hasOptions() || getOptions().isInitialized();
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasName()) {
                codedOutputStream.writeString(1, getName());
            }
            Iterator<EnumValueDescriptorProto> it = getValueList().iterator();
            while (it.hasNext()) {
                codedOutputStream.writeMessage(2, it.next());
            }
            if (hasOptions()) {
                codedOutputStream.writeMessage(3, getOptions());
            }
            getUnknownFields().writeTo(codedOutputStream);
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeStringSize = hasName() ? CodedOutputStream.computeStringSize(1, getName()) : 0;
            Iterator<EnumValueDescriptorProto> it = getValueList().iterator();
            while (it.hasNext()) {
                iComputeStringSize += CodedOutputStream.computeMessageSize(2, it.next());
            }
            if (hasOptions()) {
                iComputeStringSize += CodedOutputStream.computeMessageSize(3, getOptions());
            }
            int serializedSize = iComputeStringSize + getUnknownFields().getSerializedSize();
            this.memoizedSerializedSize = serializedSize;
            return serializedSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumDescriptorProto parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumDescriptorProto parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumDescriptorProto parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumDescriptorProto parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumDescriptorProto parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumDescriptorProto parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static EnumDescriptorProto parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static EnumDescriptorProto parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumDescriptorProto parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static EnumDescriptorProto parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(EnumDescriptorProto enumDescriptorProto) {
            return newBuilder().mergeFrom(enumDescriptorProto);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessage.Builder<Builder> {
            private EnumDescriptorProto result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new EnumDescriptorProto();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessage.Builder
            public EnumDescriptorProto internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new EnumDescriptorProto();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.Message.Builder
            public Descriptors.Descriptor getDescriptorForType() {
                return EnumDescriptorProto.getDescriptor();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public EnumDescriptorProto getDefaultInstanceForType() {
                return EnumDescriptorProto.getDefaultInstance();
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public EnumDescriptorProto build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public EnumDescriptorProto buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public EnumDescriptorProto buildPartial() {
                EnumDescriptorProto enumDescriptorProto = this.result;
                if (enumDescriptorProto != null) {
                    if (enumDescriptorProto.value_ != Collections.EMPTY_LIST) {
                        EnumDescriptorProto enumDescriptorProto2 = this.result;
                        enumDescriptorProto2.value_ = Collections.unmodifiableList(enumDescriptorProto2.value_);
                    }
                    EnumDescriptorProto enumDescriptorProto3 = this.result;
                    this.result = null;
                    return enumDescriptorProto3;
                }
                throw new IllegalStateException("build() has already been called on this Builder.");
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(Message message) {
                if (message instanceof EnumDescriptorProto) {
                    return mergeFrom((EnumDescriptorProto) message);
                }
                super.mergeFrom(message);
                return this;
            }

            public Builder mergeFrom(EnumDescriptorProto enumDescriptorProto) {
                if (enumDescriptorProto == EnumDescriptorProto.getDefaultInstance()) {
                    return this;
                }
                if (enumDescriptorProto.hasName()) {
                    setName(enumDescriptorProto.getName());
                }
                if (!enumDescriptorProto.value_.isEmpty()) {
                    if (this.result.value_.isEmpty()) {
                        this.result.value_ = new ArrayList();
                    }
                    this.result.value_.addAll(enumDescriptorProto.value_);
                }
                if (enumDescriptorProto.hasOptions()) {
                    mergeOptions(enumDescriptorProto.getOptions());
                }
                mergeUnknownFields(enumDescriptorProto.getUnknownFields());
                return this;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                UnknownFieldSet.Builder builderNewBuilder = UnknownFieldSet.newBuilder(getUnknownFields());
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        setUnknownFields(builderNewBuilder.build());
                        return this;
                    }
                    if (tag == 10) {
                        setName(codedInputStream.readString());
                    } else if (tag == 18) {
                        EnumValueDescriptorProto.Builder builderNewBuilder2 = EnumValueDescriptorProto.newBuilder();
                        codedInputStream.readMessage(builderNewBuilder2, extensionRegistryLite);
                        addValue(builderNewBuilder2.buildPartial());
                    } else if (tag != 26) {
                        if (!parseUnknownField(codedInputStream, builderNewBuilder, extensionRegistryLite, tag)) {
                            setUnknownFields(builderNewBuilder.build());
                            return this;
                        }
                    } else {
                        EnumOptions.Builder builderNewBuilder3 = EnumOptions.newBuilder();
                        if (hasOptions()) {
                            builderNewBuilder3.mergeFrom(getOptions());
                        }
                        codedInputStream.readMessage(builderNewBuilder3, extensionRegistryLite);
                        setOptions(builderNewBuilder3.buildPartial());
                    }
                }
            }

            public boolean hasName() {
                return this.result.hasName();
            }

            public String getName() {
                return this.result.getName();
            }

            public Builder setName(String str) {
                str.getClass();
                this.result.hasName = true;
                this.result.name_ = str;
                return this;
            }

            public Builder clearName() {
                this.result.hasName = false;
                this.result.name_ = EnumDescriptorProto.getDefaultInstance().getName();
                return this;
            }

            public List<EnumValueDescriptorProto> getValueList() {
                return Collections.unmodifiableList(this.result.value_);
            }

            public int getValueCount() {
                return this.result.getValueCount();
            }

            public EnumValueDescriptorProto getValue(int i) {
                return this.result.getValue(i);
            }

            public Builder setValue(int i, EnumValueDescriptorProto enumValueDescriptorProto) {
                enumValueDescriptorProto.getClass();
                this.result.value_.set(i, enumValueDescriptorProto);
                return this;
            }

            public Builder setValue(int i, EnumValueDescriptorProto.Builder builder) {
                this.result.value_.set(i, builder.build());
                return this;
            }

            public Builder addValue(EnumValueDescriptorProto enumValueDescriptorProto) {
                enumValueDescriptorProto.getClass();
                if (this.result.value_.isEmpty()) {
                    this.result.value_ = new ArrayList();
                }
                this.result.value_.add(enumValueDescriptorProto);
                return this;
            }

            public Builder addValue(EnumValueDescriptorProto.Builder builder) {
                if (this.result.value_.isEmpty()) {
                    this.result.value_ = new ArrayList();
                }
                this.result.value_.add(builder.build());
                return this;
            }

            public Builder addAllValue(Iterable<? extends EnumValueDescriptorProto> iterable) {
                if (this.result.value_.isEmpty()) {
                    this.result.value_ = new ArrayList();
                }
                GeneratedMessage.Builder.addAll(iterable, this.result.value_);
                return this;
            }

            public Builder clearValue() {
                this.result.value_ = Collections.emptyList();
                return this;
            }

            public boolean hasOptions() {
                return this.result.hasOptions();
            }

            public EnumOptions getOptions() {
                return this.result.getOptions();
            }

            public Builder setOptions(EnumOptions enumOptions) {
                enumOptions.getClass();
                this.result.hasOptions = true;
                this.result.options_ = enumOptions;
                return this;
            }

            public Builder setOptions(EnumOptions.Builder builder) {
                this.result.hasOptions = true;
                this.result.options_ = builder.build();
                return this;
            }

            public Builder mergeOptions(EnumOptions enumOptions) {
                if (!this.result.hasOptions() || this.result.options_ == EnumOptions.getDefaultInstance()) {
                    this.result.options_ = enumOptions;
                } else {
                    EnumDescriptorProto enumDescriptorProto = this.result;
                    enumDescriptorProto.options_ = EnumOptions.newBuilder(enumDescriptorProto.options_).mergeFrom(enumOptions).buildPartial();
                }
                this.result.hasOptions = true;
                return this;
            }

            public Builder clearOptions() {
                this.result.hasOptions = false;
                this.result.options_ = EnumOptions.getDefaultInstance();
                return this;
            }
        }

        static {
            EnumDescriptorProto enumDescriptorProto = new EnumDescriptorProto(true);
            defaultInstance = enumDescriptorProto;
            DescriptorProtos.internalForceInit();
            enumDescriptorProto.initFields();
        }
    }

    public static final class EnumValueDescriptorProto extends GeneratedMessage {
        public static final int NAME_FIELD_NUMBER = 1;
        public static final int NUMBER_FIELD_NUMBER = 2;
        public static final int OPTIONS_FIELD_NUMBER = 3;
        private static final EnumValueDescriptorProto defaultInstance;
        private boolean hasName;
        private boolean hasNumber;
        private boolean hasOptions;
        private int memoizedSerializedSize;
        private String name_;
        private int number_;
        private EnumValueOptions options_;

        private EnumValueDescriptorProto() {
            this.name_ = "";
            this.number_ = 0;
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private EnumValueDescriptorProto(boolean z) {
            this.name_ = "";
            this.number_ = 0;
            this.memoizedSerializedSize = -1;
        }

        public static EnumValueDescriptorProto getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public EnumValueDescriptorProto getDefaultInstanceForType() {
            return defaultInstance;
        }

        public static final Descriptors.Descriptor getDescriptor() {
            return DescriptorProtos.f69xf18031a8;
        }

        @Override // com.google.protobuf.GeneratedMessage
        protected GeneratedMessage.FieldAccessorTable internalGetFieldAccessorTable() {
            return DescriptorProtos.f70xfb173026;
        }

        public boolean hasName() {
            return this.hasName;
        }

        public String getName() {
            return this.name_;
        }

        public boolean hasNumber() {
            return this.hasNumber;
        }

        public int getNumber() {
            return this.number_;
        }

        public boolean hasOptions() {
            return this.hasOptions;
        }

        public EnumValueOptions getOptions() {
            return this.options_;
        }

        private void initFields() {
            this.options_ = EnumValueOptions.getDefaultInstance();
        }

        @Override // com.google.protobuf.GeneratedMessage, com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return !hasOptions() || getOptions().isInitialized();
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasName()) {
                codedOutputStream.writeString(1, getName());
            }
            if (hasNumber()) {
                codedOutputStream.writeInt32(2, getNumber());
            }
            if (hasOptions()) {
                codedOutputStream.writeMessage(3, getOptions());
            }
            getUnknownFields().writeTo(codedOutputStream);
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeStringSize = hasName() ? CodedOutputStream.computeStringSize(1, getName()) : 0;
            if (hasNumber()) {
                iComputeStringSize += CodedOutputStream.computeInt32Size(2, getNumber());
            }
            if (hasOptions()) {
                iComputeStringSize += CodedOutputStream.computeMessageSize(3, getOptions());
            }
            int serializedSize = iComputeStringSize + getUnknownFields().getSerializedSize();
            this.memoizedSerializedSize = serializedSize;
            return serializedSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumValueDescriptorProto parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumValueDescriptorProto parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumValueDescriptorProto parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumValueDescriptorProto parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumValueDescriptorProto parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumValueDescriptorProto parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static EnumValueDescriptorProto parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static EnumValueDescriptorProto parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumValueDescriptorProto parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static EnumValueDescriptorProto parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(EnumValueDescriptorProto enumValueDescriptorProto) {
            return newBuilder().mergeFrom(enumValueDescriptorProto);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessage.Builder<Builder> {
            private EnumValueDescriptorProto result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new EnumValueDescriptorProto();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessage.Builder
            public EnumValueDescriptorProto internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new EnumValueDescriptorProto();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.Message.Builder
            public Descriptors.Descriptor getDescriptorForType() {
                return EnumValueDescriptorProto.getDescriptor();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public EnumValueDescriptorProto getDefaultInstanceForType() {
                return EnumValueDescriptorProto.getDefaultInstance();
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public EnumValueDescriptorProto build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public EnumValueDescriptorProto buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public EnumValueDescriptorProto buildPartial() {
                EnumValueDescriptorProto enumValueDescriptorProto = this.result;
                if (enumValueDescriptorProto == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return enumValueDescriptorProto;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(Message message) {
                if (message instanceof EnumValueDescriptorProto) {
                    return mergeFrom((EnumValueDescriptorProto) message);
                }
                super.mergeFrom(message);
                return this;
            }

            public Builder mergeFrom(EnumValueDescriptorProto enumValueDescriptorProto) {
                if (enumValueDescriptorProto == EnumValueDescriptorProto.getDefaultInstance()) {
                    return this;
                }
                if (enumValueDescriptorProto.hasName()) {
                    setName(enumValueDescriptorProto.getName());
                }
                if (enumValueDescriptorProto.hasNumber()) {
                    setNumber(enumValueDescriptorProto.getNumber());
                }
                if (enumValueDescriptorProto.hasOptions()) {
                    mergeOptions(enumValueDescriptorProto.getOptions());
                }
                mergeUnknownFields(enumValueDescriptorProto.getUnknownFields());
                return this;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                UnknownFieldSet.Builder builderNewBuilder = UnknownFieldSet.newBuilder(getUnknownFields());
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        setUnknownFields(builderNewBuilder.build());
                        return this;
                    }
                    if (tag == 10) {
                        setName(codedInputStream.readString());
                    } else if (tag == 16) {
                        setNumber(codedInputStream.readInt32());
                    } else if (tag != 26) {
                        if (!parseUnknownField(codedInputStream, builderNewBuilder, extensionRegistryLite, tag)) {
                            setUnknownFields(builderNewBuilder.build());
                            return this;
                        }
                    } else {
                        EnumValueOptions.Builder builderNewBuilder2 = EnumValueOptions.newBuilder();
                        if (hasOptions()) {
                            builderNewBuilder2.mergeFrom(getOptions());
                        }
                        codedInputStream.readMessage(builderNewBuilder2, extensionRegistryLite);
                        setOptions(builderNewBuilder2.buildPartial());
                    }
                }
            }

            public boolean hasName() {
                return this.result.hasName();
            }

            public String getName() {
                return this.result.getName();
            }

            public Builder setName(String str) {
                str.getClass();
                this.result.hasName = true;
                this.result.name_ = str;
                return this;
            }

            public Builder clearName() {
                this.result.hasName = false;
                this.result.name_ = EnumValueDescriptorProto.getDefaultInstance().getName();
                return this;
            }

            public boolean hasNumber() {
                return this.result.hasNumber();
            }

            public int getNumber() {
                return this.result.getNumber();
            }

            public Builder setNumber(int i) {
                this.result.hasNumber = true;
                this.result.number_ = i;
                return this;
            }

            public Builder clearNumber() {
                this.result.hasNumber = false;
                this.result.number_ = 0;
                return this;
            }

            public boolean hasOptions() {
                return this.result.hasOptions();
            }

            public EnumValueOptions getOptions() {
                return this.result.getOptions();
            }

            public Builder setOptions(EnumValueOptions enumValueOptions) {
                enumValueOptions.getClass();
                this.result.hasOptions = true;
                this.result.options_ = enumValueOptions;
                return this;
            }

            public Builder setOptions(EnumValueOptions.Builder builder) {
                this.result.hasOptions = true;
                this.result.options_ = builder.build();
                return this;
            }

            public Builder mergeOptions(EnumValueOptions enumValueOptions) {
                if (!this.result.hasOptions() || this.result.options_ == EnumValueOptions.getDefaultInstance()) {
                    this.result.options_ = enumValueOptions;
                } else {
                    EnumValueDescriptorProto enumValueDescriptorProto = this.result;
                    enumValueDescriptorProto.options_ = EnumValueOptions.newBuilder(enumValueDescriptorProto.options_).mergeFrom(enumValueOptions).buildPartial();
                }
                this.result.hasOptions = true;
                return this;
            }

            public Builder clearOptions() {
                this.result.hasOptions = false;
                this.result.options_ = EnumValueOptions.getDefaultInstance();
                return this;
            }
        }

        static {
            EnumValueDescriptorProto enumValueDescriptorProto = new EnumValueDescriptorProto(true);
            defaultInstance = enumValueDescriptorProto;
            DescriptorProtos.internalForceInit();
            enumValueDescriptorProto.initFields();
        }
    }

    public static final class ServiceDescriptorProto extends GeneratedMessage {
        public static final int METHOD_FIELD_NUMBER = 2;
        public static final int NAME_FIELD_NUMBER = 1;
        public static final int OPTIONS_FIELD_NUMBER = 3;
        private static final ServiceDescriptorProto defaultInstance;
        private boolean hasName;
        private boolean hasOptions;
        private int memoizedSerializedSize;
        private List<MethodDescriptorProto> method_;
        private String name_;
        private ServiceOptions options_;

        private ServiceDescriptorProto() {
            this.name_ = "";
            this.method_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private ServiceDescriptorProto(boolean z) {
            this.name_ = "";
            this.method_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
        }

        public static ServiceDescriptorProto getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public ServiceDescriptorProto getDefaultInstanceForType() {
            return defaultInstance;
        }

        public static final Descriptors.Descriptor getDescriptor() {
            return DescriptorProtos.f77x158c73ed;
        }

        @Override // com.google.protobuf.GeneratedMessage
        protected GeneratedMessage.FieldAccessorTable internalGetFieldAccessorTable() {
            return DescriptorProtos.f78xee335d6b;
        }

        public boolean hasName() {
            return this.hasName;
        }

        public String getName() {
            return this.name_;
        }

        public List<MethodDescriptorProto> getMethodList() {
            return this.method_;
        }

        public int getMethodCount() {
            return this.method_.size();
        }

        public MethodDescriptorProto getMethod(int i) {
            return this.method_.get(i);
        }

        public boolean hasOptions() {
            return this.hasOptions;
        }

        public ServiceOptions getOptions() {
            return this.options_;
        }

        private void initFields() {
            this.options_ = ServiceOptions.getDefaultInstance();
        }

        @Override // com.google.protobuf.GeneratedMessage, com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            Iterator<MethodDescriptorProto> it = getMethodList().iterator();
            while (it.hasNext()) {
                if (!it.next().isInitialized()) {
                    return false;
                }
            }
            return !hasOptions() || getOptions().isInitialized();
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasName()) {
                codedOutputStream.writeString(1, getName());
            }
            Iterator<MethodDescriptorProto> it = getMethodList().iterator();
            while (it.hasNext()) {
                codedOutputStream.writeMessage(2, it.next());
            }
            if (hasOptions()) {
                codedOutputStream.writeMessage(3, getOptions());
            }
            getUnknownFields().writeTo(codedOutputStream);
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeStringSize = hasName() ? CodedOutputStream.computeStringSize(1, getName()) : 0;
            Iterator<MethodDescriptorProto> it = getMethodList().iterator();
            while (it.hasNext()) {
                iComputeStringSize += CodedOutputStream.computeMessageSize(2, it.next());
            }
            if (hasOptions()) {
                iComputeStringSize += CodedOutputStream.computeMessageSize(3, getOptions());
            }
            int serializedSize = iComputeStringSize + getUnknownFields().getSerializedSize();
            this.memoizedSerializedSize = serializedSize;
            return serializedSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static ServiceDescriptorProto parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static ServiceDescriptorProto parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static ServiceDescriptorProto parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static ServiceDescriptorProto parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static ServiceDescriptorProto parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static ServiceDescriptorProto parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static ServiceDescriptorProto parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static ServiceDescriptorProto parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static ServiceDescriptorProto parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static ServiceDescriptorProto parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(ServiceDescriptorProto serviceDescriptorProto) {
            return newBuilder().mergeFrom(serviceDescriptorProto);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessage.Builder<Builder> {
            private ServiceDescriptorProto result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new ServiceDescriptorProto();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessage.Builder
            public ServiceDescriptorProto internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new ServiceDescriptorProto();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.Message.Builder
            public Descriptors.Descriptor getDescriptorForType() {
                return ServiceDescriptorProto.getDescriptor();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public ServiceDescriptorProto getDefaultInstanceForType() {
                return ServiceDescriptorProto.getDefaultInstance();
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public ServiceDescriptorProto build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public ServiceDescriptorProto buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public ServiceDescriptorProto buildPartial() {
                ServiceDescriptorProto serviceDescriptorProto = this.result;
                if (serviceDescriptorProto != null) {
                    if (serviceDescriptorProto.method_ != Collections.EMPTY_LIST) {
                        ServiceDescriptorProto serviceDescriptorProto2 = this.result;
                        serviceDescriptorProto2.method_ = Collections.unmodifiableList(serviceDescriptorProto2.method_);
                    }
                    ServiceDescriptorProto serviceDescriptorProto3 = this.result;
                    this.result = null;
                    return serviceDescriptorProto3;
                }
                throw new IllegalStateException("build() has already been called on this Builder.");
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(Message message) {
                if (message instanceof ServiceDescriptorProto) {
                    return mergeFrom((ServiceDescriptorProto) message);
                }
                super.mergeFrom(message);
                return this;
            }

            public Builder mergeFrom(ServiceDescriptorProto serviceDescriptorProto) {
                if (serviceDescriptorProto == ServiceDescriptorProto.getDefaultInstance()) {
                    return this;
                }
                if (serviceDescriptorProto.hasName()) {
                    setName(serviceDescriptorProto.getName());
                }
                if (!serviceDescriptorProto.method_.isEmpty()) {
                    if (this.result.method_.isEmpty()) {
                        this.result.method_ = new ArrayList();
                    }
                    this.result.method_.addAll(serviceDescriptorProto.method_);
                }
                if (serviceDescriptorProto.hasOptions()) {
                    mergeOptions(serviceDescriptorProto.getOptions());
                }
                mergeUnknownFields(serviceDescriptorProto.getUnknownFields());
                return this;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                UnknownFieldSet.Builder builderNewBuilder = UnknownFieldSet.newBuilder(getUnknownFields());
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        setUnknownFields(builderNewBuilder.build());
                        return this;
                    }
                    if (tag == 10) {
                        setName(codedInputStream.readString());
                    } else if (tag == 18) {
                        MethodDescriptorProto.Builder builderNewBuilder2 = MethodDescriptorProto.newBuilder();
                        codedInputStream.readMessage(builderNewBuilder2, extensionRegistryLite);
                        addMethod(builderNewBuilder2.buildPartial());
                    } else if (tag != 26) {
                        if (!parseUnknownField(codedInputStream, builderNewBuilder, extensionRegistryLite, tag)) {
                            setUnknownFields(builderNewBuilder.build());
                            return this;
                        }
                    } else {
                        ServiceOptions.Builder builderNewBuilder3 = ServiceOptions.newBuilder();
                        if (hasOptions()) {
                            builderNewBuilder3.mergeFrom(getOptions());
                        }
                        codedInputStream.readMessage(builderNewBuilder3, extensionRegistryLite);
                        setOptions(builderNewBuilder3.buildPartial());
                    }
                }
            }

            public boolean hasName() {
                return this.result.hasName();
            }

            public String getName() {
                return this.result.getName();
            }

            public Builder setName(String str) {
                str.getClass();
                this.result.hasName = true;
                this.result.name_ = str;
                return this;
            }

            public Builder clearName() {
                this.result.hasName = false;
                this.result.name_ = ServiceDescriptorProto.getDefaultInstance().getName();
                return this;
            }

            public List<MethodDescriptorProto> getMethodList() {
                return Collections.unmodifiableList(this.result.method_);
            }

            public int getMethodCount() {
                return this.result.getMethodCount();
            }

            public MethodDescriptorProto getMethod(int i) {
                return this.result.getMethod(i);
            }

            public Builder setMethod(int i, MethodDescriptorProto methodDescriptorProto) {
                methodDescriptorProto.getClass();
                this.result.method_.set(i, methodDescriptorProto);
                return this;
            }

            public Builder setMethod(int i, MethodDescriptorProto.Builder builder) {
                this.result.method_.set(i, builder.build());
                return this;
            }

            public Builder addMethod(MethodDescriptorProto methodDescriptorProto) {
                methodDescriptorProto.getClass();
                if (this.result.method_.isEmpty()) {
                    this.result.method_ = new ArrayList();
                }
                this.result.method_.add(methodDescriptorProto);
                return this;
            }

            public Builder addMethod(MethodDescriptorProto.Builder builder) {
                if (this.result.method_.isEmpty()) {
                    this.result.method_ = new ArrayList();
                }
                this.result.method_.add(builder.build());
                return this;
            }

            public Builder addAllMethod(Iterable<? extends MethodDescriptorProto> iterable) {
                if (this.result.method_.isEmpty()) {
                    this.result.method_ = new ArrayList();
                }
                GeneratedMessage.Builder.addAll(iterable, this.result.method_);
                return this;
            }

            public Builder clearMethod() {
                this.result.method_ = Collections.emptyList();
                return this;
            }

            public boolean hasOptions() {
                return this.result.hasOptions();
            }

            public ServiceOptions getOptions() {
                return this.result.getOptions();
            }

            public Builder setOptions(ServiceOptions serviceOptions) {
                serviceOptions.getClass();
                this.result.hasOptions = true;
                this.result.options_ = serviceOptions;
                return this;
            }

            public Builder setOptions(ServiceOptions.Builder builder) {
                this.result.hasOptions = true;
                this.result.options_ = builder.build();
                return this;
            }

            public Builder mergeOptions(ServiceOptions serviceOptions) {
                if (!this.result.hasOptions() || this.result.options_ == ServiceOptions.getDefaultInstance()) {
                    this.result.options_ = serviceOptions;
                } else {
                    ServiceDescriptorProto serviceDescriptorProto = this.result;
                    serviceDescriptorProto.options_ = ServiceOptions.newBuilder(serviceDescriptorProto.options_).mergeFrom(serviceOptions).buildPartial();
                }
                this.result.hasOptions = true;
                return this;
            }

            public Builder clearOptions() {
                this.result.hasOptions = false;
                this.result.options_ = ServiceOptions.getDefaultInstance();
                return this;
            }
        }

        static {
            ServiceDescriptorProto serviceDescriptorProto = new ServiceDescriptorProto(true);
            defaultInstance = serviceDescriptorProto;
            DescriptorProtos.internalForceInit();
            serviceDescriptorProto.initFields();
        }
    }

    public static final class MethodDescriptorProto extends GeneratedMessage {
        public static final int INPUT_TYPE_FIELD_NUMBER = 2;
        public static final int NAME_FIELD_NUMBER = 1;
        public static final int OPTIONS_FIELD_NUMBER = 4;
        public static final int OUTPUT_TYPE_FIELD_NUMBER = 3;
        private static final MethodDescriptorProto defaultInstance;
        private boolean hasInputType;
        private boolean hasName;
        private boolean hasOptions;
        private boolean hasOutputType;
        private String inputType_;
        private int memoizedSerializedSize;
        private String name_;
        private MethodOptions options_;
        private String outputType_;

        private MethodDescriptorProto() {
            this.name_ = "";
            this.inputType_ = "";
            this.outputType_ = "";
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private MethodDescriptorProto(boolean z) {
            this.name_ = "";
            this.inputType_ = "";
            this.outputType_ = "";
            this.memoizedSerializedSize = -1;
        }

        public static MethodDescriptorProto getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public MethodDescriptorProto getDefaultInstanceForType() {
            return defaultInstance;
        }

        public static final Descriptors.Descriptor getDescriptor() {
            return DescriptorProtos.internal_static_google_protobuf_MethodDescriptorProto_descriptor;
        }

        @Override // com.google.protobuf.GeneratedMessage
        protected GeneratedMessage.FieldAccessorTable internalGetFieldAccessorTable() {
            return DescriptorProtos.f76xc5331ef1;
        }

        public boolean hasName() {
            return this.hasName;
        }

        public String getName() {
            return this.name_;
        }

        public boolean hasInputType() {
            return this.hasInputType;
        }

        public String getInputType() {
            return this.inputType_;
        }

        public boolean hasOutputType() {
            return this.hasOutputType;
        }

        public String getOutputType() {
            return this.outputType_;
        }

        public boolean hasOptions() {
            return this.hasOptions;
        }

        public MethodOptions getOptions() {
            return this.options_;
        }

        private void initFields() {
            this.options_ = MethodOptions.getDefaultInstance();
        }

        @Override // com.google.protobuf.GeneratedMessage, com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            return !hasOptions() || getOptions().isInitialized();
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            if (hasName()) {
                codedOutputStream.writeString(1, getName());
            }
            if (hasInputType()) {
                codedOutputStream.writeString(2, getInputType());
            }
            if (hasOutputType()) {
                codedOutputStream.writeString(3, getOutputType());
            }
            if (hasOptions()) {
                codedOutputStream.writeMessage(4, getOptions());
            }
            getUnknownFields().writeTo(codedOutputStream);
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeStringSize = hasName() ? CodedOutputStream.computeStringSize(1, getName()) : 0;
            if (hasInputType()) {
                iComputeStringSize += CodedOutputStream.computeStringSize(2, getInputType());
            }
            if (hasOutputType()) {
                iComputeStringSize += CodedOutputStream.computeStringSize(3, getOutputType());
            }
            if (hasOptions()) {
                iComputeStringSize += CodedOutputStream.computeMessageSize(4, getOptions());
            }
            int serializedSize = iComputeStringSize + getUnknownFields().getSerializedSize();
            this.memoizedSerializedSize = serializedSize;
            return serializedSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static MethodDescriptorProto parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static MethodDescriptorProto parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static MethodDescriptorProto parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static MethodDescriptorProto parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static MethodDescriptorProto parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static MethodDescriptorProto parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static MethodDescriptorProto parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static MethodDescriptorProto parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static MethodDescriptorProto parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static MethodDescriptorProto parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(MethodDescriptorProto methodDescriptorProto) {
            return newBuilder().mergeFrom(methodDescriptorProto);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessage.Builder<Builder> {
            private MethodDescriptorProto result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new MethodDescriptorProto();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessage.Builder
            public MethodDescriptorProto internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new MethodDescriptorProto();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.Message.Builder
            public Descriptors.Descriptor getDescriptorForType() {
                return MethodDescriptorProto.getDescriptor();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public MethodDescriptorProto getDefaultInstanceForType() {
                return MethodDescriptorProto.getDefaultInstance();
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public MethodDescriptorProto build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public MethodDescriptorProto buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public MethodDescriptorProto buildPartial() {
                MethodDescriptorProto methodDescriptorProto = this.result;
                if (methodDescriptorProto == null) {
                    throw new IllegalStateException("build() has already been called on this Builder.");
                }
                this.result = null;
                return methodDescriptorProto;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(Message message) {
                if (message instanceof MethodDescriptorProto) {
                    return mergeFrom((MethodDescriptorProto) message);
                }
                super.mergeFrom(message);
                return this;
            }

            public Builder mergeFrom(MethodDescriptorProto methodDescriptorProto) {
                if (methodDescriptorProto == MethodDescriptorProto.getDefaultInstance()) {
                    return this;
                }
                if (methodDescriptorProto.hasName()) {
                    setName(methodDescriptorProto.getName());
                }
                if (methodDescriptorProto.hasInputType()) {
                    setInputType(methodDescriptorProto.getInputType());
                }
                if (methodDescriptorProto.hasOutputType()) {
                    setOutputType(methodDescriptorProto.getOutputType());
                }
                if (methodDescriptorProto.hasOptions()) {
                    mergeOptions(methodDescriptorProto.getOptions());
                }
                mergeUnknownFields(methodDescriptorProto.getUnknownFields());
                return this;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                UnknownFieldSet.Builder builderNewBuilder = UnknownFieldSet.newBuilder(getUnknownFields());
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        setUnknownFields(builderNewBuilder.build());
                        return this;
                    }
                    if (tag == 10) {
                        setName(codedInputStream.readString());
                    } else if (tag == 18) {
                        setInputType(codedInputStream.readString());
                    } else if (tag == 26) {
                        setOutputType(codedInputStream.readString());
                    } else if (tag != 34) {
                        if (!parseUnknownField(codedInputStream, builderNewBuilder, extensionRegistryLite, tag)) {
                            setUnknownFields(builderNewBuilder.build());
                            return this;
                        }
                    } else {
                        MethodOptions.Builder builderNewBuilder2 = MethodOptions.newBuilder();
                        if (hasOptions()) {
                            builderNewBuilder2.mergeFrom(getOptions());
                        }
                        codedInputStream.readMessage(builderNewBuilder2, extensionRegistryLite);
                        setOptions(builderNewBuilder2.buildPartial());
                    }
                }
            }

            public boolean hasName() {
                return this.result.hasName();
            }

            public String getName() {
                return this.result.getName();
            }

            public Builder setName(String str) {
                str.getClass();
                this.result.hasName = true;
                this.result.name_ = str;
                return this;
            }

            public Builder clearName() {
                this.result.hasName = false;
                this.result.name_ = MethodDescriptorProto.getDefaultInstance().getName();
                return this;
            }

            public boolean hasInputType() {
                return this.result.hasInputType();
            }

            public String getInputType() {
                return this.result.getInputType();
            }

            public Builder setInputType(String str) {
                str.getClass();
                this.result.hasInputType = true;
                this.result.inputType_ = str;
                return this;
            }

            public Builder clearInputType() {
                this.result.hasInputType = false;
                this.result.inputType_ = MethodDescriptorProto.getDefaultInstance().getInputType();
                return this;
            }

            public boolean hasOutputType() {
                return this.result.hasOutputType();
            }

            public String getOutputType() {
                return this.result.getOutputType();
            }

            public Builder setOutputType(String str) {
                str.getClass();
                this.result.hasOutputType = true;
                this.result.outputType_ = str;
                return this;
            }

            public Builder clearOutputType() {
                this.result.hasOutputType = false;
                this.result.outputType_ = MethodDescriptorProto.getDefaultInstance().getOutputType();
                return this;
            }

            public boolean hasOptions() {
                return this.result.hasOptions();
            }

            public MethodOptions getOptions() {
                return this.result.getOptions();
            }

            public Builder setOptions(MethodOptions methodOptions) {
                methodOptions.getClass();
                this.result.hasOptions = true;
                this.result.options_ = methodOptions;
                return this;
            }

            public Builder setOptions(MethodOptions.Builder builder) {
                this.result.hasOptions = true;
                this.result.options_ = builder.build();
                return this;
            }

            public Builder mergeOptions(MethodOptions methodOptions) {
                if (!this.result.hasOptions() || this.result.options_ == MethodOptions.getDefaultInstance()) {
                    this.result.options_ = methodOptions;
                } else {
                    MethodDescriptorProto methodDescriptorProto = this.result;
                    methodDescriptorProto.options_ = MethodOptions.newBuilder(methodDescriptorProto.options_).mergeFrom(methodOptions).buildPartial();
                }
                this.result.hasOptions = true;
                return this;
            }

            public Builder clearOptions() {
                this.result.hasOptions = false;
                this.result.options_ = MethodOptions.getDefaultInstance();
                return this;
            }
        }

        static {
            MethodDescriptorProto methodDescriptorProto = new MethodDescriptorProto(true);
            defaultInstance = methodDescriptorProto;
            DescriptorProtos.internalForceInit();
            methodDescriptorProto.initFields();
        }
    }

    public static final class FileOptions extends GeneratedMessage.ExtendableMessage<FileOptions> {
        public static final int CC_GENERIC_SERVICES_FIELD_NUMBER = 16;
        public static final int JAVA_GENERIC_SERVICES_FIELD_NUMBER = 17;
        public static final int JAVA_MULTIPLE_FILES_FIELD_NUMBER = 10;
        public static final int JAVA_OUTER_CLASSNAME_FIELD_NUMBER = 8;
        public static final int JAVA_PACKAGE_FIELD_NUMBER = 1;
        public static final int OPTIMIZE_FOR_FIELD_NUMBER = 9;
        public static final int PY_GENERIC_SERVICES_FIELD_NUMBER = 18;
        public static final int UNINTERPRETED_OPTION_FIELD_NUMBER = 999;
        private static final FileOptions defaultInstance;
        private boolean ccGenericServices_;
        private boolean hasCcGenericServices;
        private boolean hasJavaGenericServices;
        private boolean hasJavaMultipleFiles;
        private boolean hasJavaOuterClassname;
        private boolean hasJavaPackage;
        private boolean hasOptimizeFor;
        private boolean hasPyGenericServices;
        private boolean javaGenericServices_;
        private boolean javaMultipleFiles_;
        private String javaOuterClassname_;
        private String javaPackage_;
        private int memoizedSerializedSize;
        private OptimizeMode optimizeFor_;
        private boolean pyGenericServices_;
        private List<UninterpretedOption> uninterpretedOption_;

        private FileOptions() {
            this.javaPackage_ = "";
            this.javaOuterClassname_ = "";
            this.javaMultipleFiles_ = false;
            this.ccGenericServices_ = true;
            this.javaGenericServices_ = true;
            this.pyGenericServices_ = true;
            this.uninterpretedOption_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private FileOptions(boolean z) {
            this.javaPackage_ = "";
            this.javaOuterClassname_ = "";
            this.javaMultipleFiles_ = false;
            this.ccGenericServices_ = true;
            this.javaGenericServices_ = true;
            this.pyGenericServices_ = true;
            this.uninterpretedOption_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
        }

        public static FileOptions getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public FileOptions getDefaultInstanceForType() {
            return defaultInstance;
        }

        public static final Descriptors.Descriptor getDescriptor() {
            return DescriptorProtos.internal_static_google_protobuf_FileOptions_descriptor;
        }

        @Override // com.google.protobuf.GeneratedMessage
        protected GeneratedMessage.FieldAccessorTable internalGetFieldAccessorTable() {
            return DescriptorProtos.internal_static_google_protobuf_FileOptions_fieldAccessorTable;
        }

        public enum OptimizeMode implements ProtocolMessageEnum {
            SPEED(0, 1),
            CODE_SIZE(1, 2),
            LITE_RUNTIME(2, 3);

            private static final OptimizeMode[] VALUES;
            private static Internal.EnumLiteMap<OptimizeMode> internalValueMap;
            private final int index;
            private final int value;

            static {
                OptimizeMode optimizeMode = SPEED;
                OptimizeMode optimizeMode2 = CODE_SIZE;
                OptimizeMode optimizeMode3 = LITE_RUNTIME;
                internalValueMap = new Internal.EnumLiteMap<OptimizeMode>() { // from class: com.google.protobuf.DescriptorProtos.FileOptions.OptimizeMode.1
                    @Override // com.google.protobuf.Internal.EnumLiteMap
                    public OptimizeMode findValueByNumber(int i) {
                        return OptimizeMode.valueOf(i);
                    }
                };
                VALUES = new OptimizeMode[]{optimizeMode, optimizeMode2, optimizeMode3};
                DescriptorProtos.getDescriptor();
            }

            @Override // com.google.protobuf.ProtocolMessageEnum, com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static OptimizeMode valueOf(int i) {
                if (i == 1) {
                    return SPEED;
                }
                if (i == 2) {
                    return CODE_SIZE;
                }
                if (i != 3) {
                    return null;
                }
                return LITE_RUNTIME;
            }

            public static Internal.EnumLiteMap<OptimizeMode> internalGetValueMap() {
                return internalValueMap;
            }

            @Override // com.google.protobuf.ProtocolMessageEnum
            public final Descriptors.EnumValueDescriptor getValueDescriptor() {
                return getDescriptor().getValues().get(this.index);
            }

            @Override // com.google.protobuf.ProtocolMessageEnum
            public final Descriptors.EnumDescriptor getDescriptorForType() {
                return getDescriptor();
            }

            public static final Descriptors.EnumDescriptor getDescriptor() {
                return FileOptions.getDescriptor().getEnumTypes().get(0);
            }

            public static OptimizeMode valueOf(Descriptors.EnumValueDescriptor enumValueDescriptor) {
                if (enumValueDescriptor.getType() != getDescriptor()) {
                    throw new IllegalArgumentException("EnumValueDescriptor is not for this type.");
                }
                return VALUES[enumValueDescriptor.getIndex()];
            }

            OptimizeMode(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public boolean hasJavaPackage() {
            return this.hasJavaPackage;
        }

        public String getJavaPackage() {
            return this.javaPackage_;
        }

        public boolean hasJavaOuterClassname() {
            return this.hasJavaOuterClassname;
        }

        public String getJavaOuterClassname() {
            return this.javaOuterClassname_;
        }

        public boolean hasJavaMultipleFiles() {
            return this.hasJavaMultipleFiles;
        }

        public boolean getJavaMultipleFiles() {
            return this.javaMultipleFiles_;
        }

        public boolean hasOptimizeFor() {
            return this.hasOptimizeFor;
        }

        public OptimizeMode getOptimizeFor() {
            return this.optimizeFor_;
        }

        public boolean hasCcGenericServices() {
            return this.hasCcGenericServices;
        }

        public boolean getCcGenericServices() {
            return this.ccGenericServices_;
        }

        public boolean hasJavaGenericServices() {
            return this.hasJavaGenericServices;
        }

        public boolean getJavaGenericServices() {
            return this.javaGenericServices_;
        }

        public boolean hasPyGenericServices() {
            return this.hasPyGenericServices;
        }

        public boolean getPyGenericServices() {
            return this.pyGenericServices_;
        }

        public List<UninterpretedOption> getUninterpretedOptionList() {
            return this.uninterpretedOption_;
        }

        public int getUninterpretedOptionCount() {
            return this.uninterpretedOption_.size();
        }

        public UninterpretedOption getUninterpretedOption(int i) {
            return this.uninterpretedOption_.get(i);
        }

        private void initFields() {
            this.optimizeFor_ = OptimizeMode.SPEED;
        }

        @Override // com.google.protobuf.GeneratedMessage.ExtendableMessage, com.google.protobuf.GeneratedMessage, com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            Iterator<UninterpretedOption> it = getUninterpretedOptionList().iterator();
            while (it.hasNext()) {
                if (!it.next().isInitialized()) {
                    return false;
                }
            }
            return extensionsAreInitialized();
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            GeneratedMessage.ExtendableMessage<MessageType>.ExtensionWriter extensionWriterNewExtensionWriter = newExtensionWriter();
            if (hasJavaPackage()) {
                codedOutputStream.writeString(1, getJavaPackage());
            }
            if (hasJavaOuterClassname()) {
                codedOutputStream.writeString(8, getJavaOuterClassname());
            }
            if (hasOptimizeFor()) {
                codedOutputStream.writeEnum(9, getOptimizeFor().getNumber());
            }
            if (hasJavaMultipleFiles()) {
                codedOutputStream.writeBool(10, getJavaMultipleFiles());
            }
            if (hasCcGenericServices()) {
                codedOutputStream.writeBool(16, getCcGenericServices());
            }
            if (hasJavaGenericServices()) {
                codedOutputStream.writeBool(17, getJavaGenericServices());
            }
            if (hasPyGenericServices()) {
                codedOutputStream.writeBool(18, getPyGenericServices());
            }
            Iterator<UninterpretedOption> it = getUninterpretedOptionList().iterator();
            while (it.hasNext()) {
                codedOutputStream.writeMessage(999, it.next());
            }
            extensionWriterNewExtensionWriter.writeUntil(536870912, codedOutputStream);
            getUnknownFields().writeTo(codedOutputStream);
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeStringSize = hasJavaPackage() ? CodedOutputStream.computeStringSize(1, getJavaPackage()) : 0;
            if (hasJavaOuterClassname()) {
                iComputeStringSize += CodedOutputStream.computeStringSize(8, getJavaOuterClassname());
            }
            if (hasOptimizeFor()) {
                iComputeStringSize += CodedOutputStream.computeEnumSize(9, getOptimizeFor().getNumber());
            }
            if (hasJavaMultipleFiles()) {
                iComputeStringSize += CodedOutputStream.computeBoolSize(10, getJavaMultipleFiles());
            }
            if (hasCcGenericServices()) {
                iComputeStringSize += CodedOutputStream.computeBoolSize(16, getCcGenericServices());
            }
            if (hasJavaGenericServices()) {
                iComputeStringSize += CodedOutputStream.computeBoolSize(17, getJavaGenericServices());
            }
            if (hasPyGenericServices()) {
                iComputeStringSize += CodedOutputStream.computeBoolSize(18, getPyGenericServices());
            }
            Iterator<UninterpretedOption> it = getUninterpretedOptionList().iterator();
            while (it.hasNext()) {
                iComputeStringSize += CodedOutputStream.computeMessageSize(999, it.next());
            }
            int iExtensionsSerializedSize = iComputeStringSize + extensionsSerializedSize() + getUnknownFields().getSerializedSize();
            this.memoizedSerializedSize = iExtensionsSerializedSize;
            return iExtensionsSerializedSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FileOptions parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FileOptions parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FileOptions parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FileOptions parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FileOptions parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FileOptions parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static FileOptions parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static FileOptions parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FileOptions parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static FileOptions parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(FileOptions fileOptions) {
            return newBuilder().mergeFrom(fileOptions);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessage.ExtendableBuilder<FileOptions, Builder> {
            private FileOptions result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new FileOptions();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessage.ExtendableBuilder, com.google.protobuf.GeneratedMessage.Builder
            public FileOptions internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new FileOptions();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessage.ExtendableBuilder, com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.Message.Builder
            public Descriptors.Descriptor getDescriptorForType() {
                return FileOptions.getDescriptor();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public FileOptions getDefaultInstanceForType() {
                return FileOptions.getDefaultInstance();
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public FileOptions build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public FileOptions buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public FileOptions buildPartial() {
                FileOptions fileOptions = this.result;
                if (fileOptions != null) {
                    if (fileOptions.uninterpretedOption_ != Collections.EMPTY_LIST) {
                        FileOptions fileOptions2 = this.result;
                        fileOptions2.uninterpretedOption_ = Collections.unmodifiableList(fileOptions2.uninterpretedOption_);
                    }
                    FileOptions fileOptions3 = this.result;
                    this.result = null;
                    return fileOptions3;
                }
                throw new IllegalStateException("build() has already been called on this Builder.");
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(Message message) {
                if (message instanceof FileOptions) {
                    return mergeFrom((FileOptions) message);
                }
                super.mergeFrom(message);
                return this;
            }

            public Builder mergeFrom(FileOptions fileOptions) {
                if (fileOptions == FileOptions.getDefaultInstance()) {
                    return this;
                }
                if (fileOptions.hasJavaPackage()) {
                    setJavaPackage(fileOptions.getJavaPackage());
                }
                if (fileOptions.hasJavaOuterClassname()) {
                    setJavaOuterClassname(fileOptions.getJavaOuterClassname());
                }
                if (fileOptions.hasJavaMultipleFiles()) {
                    setJavaMultipleFiles(fileOptions.getJavaMultipleFiles());
                }
                if (fileOptions.hasOptimizeFor()) {
                    setOptimizeFor(fileOptions.getOptimizeFor());
                }
                if (fileOptions.hasCcGenericServices()) {
                    setCcGenericServices(fileOptions.getCcGenericServices());
                }
                if (fileOptions.hasJavaGenericServices()) {
                    setJavaGenericServices(fileOptions.getJavaGenericServices());
                }
                if (fileOptions.hasPyGenericServices()) {
                    setPyGenericServices(fileOptions.getPyGenericServices());
                }
                if (!fileOptions.uninterpretedOption_.isEmpty()) {
                    if (this.result.uninterpretedOption_.isEmpty()) {
                        this.result.uninterpretedOption_ = new ArrayList();
                    }
                    this.result.uninterpretedOption_.addAll(fileOptions.uninterpretedOption_);
                }
                mergeExtensionFields(fileOptions);
                mergeUnknownFields(fileOptions.getUnknownFields());
                return this;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                UnknownFieldSet.Builder builderNewBuilder = UnknownFieldSet.newBuilder(getUnknownFields());
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        setUnknownFields(builderNewBuilder.build());
                        return this;
                    }
                    if (tag == 10) {
                        setJavaPackage(codedInputStream.readString());
                    } else if (tag == 66) {
                        setJavaOuterClassname(codedInputStream.readString());
                    } else if (tag == 72) {
                        int i = codedInputStream.readEnum();
                        OptimizeMode optimizeModeValueOf = OptimizeMode.valueOf(i);
                        if (optimizeModeValueOf == null) {
                            builderNewBuilder.mergeVarintField(9, i);
                        } else {
                            setOptimizeFor(optimizeModeValueOf);
                        }
                    } else if (tag == 80) {
                        setJavaMultipleFiles(codedInputStream.readBool());
                    } else if (tag == 128) {
                        setCcGenericServices(codedInputStream.readBool());
                    } else if (tag == 136) {
                        setJavaGenericServices(codedInputStream.readBool());
                    } else if (tag == 144) {
                        setPyGenericServices(codedInputStream.readBool());
                    } else if (tag != 7994) {
                        if (!parseUnknownField(codedInputStream, builderNewBuilder, extensionRegistryLite, tag)) {
                            setUnknownFields(builderNewBuilder.build());
                            return this;
                        }
                    } else {
                        UninterpretedOption.Builder builderNewBuilder2 = UninterpretedOption.newBuilder();
                        codedInputStream.readMessage(builderNewBuilder2, extensionRegistryLite);
                        addUninterpretedOption(builderNewBuilder2.buildPartial());
                    }
                }
            }

            public boolean hasJavaPackage() {
                return this.result.hasJavaPackage();
            }

            public String getJavaPackage() {
                return this.result.getJavaPackage();
            }

            public Builder setJavaPackage(String str) {
                str.getClass();
                this.result.hasJavaPackage = true;
                this.result.javaPackage_ = str;
                return this;
            }

            public Builder clearJavaPackage() {
                this.result.hasJavaPackage = false;
                this.result.javaPackage_ = FileOptions.getDefaultInstance().getJavaPackage();
                return this;
            }

            public boolean hasJavaOuterClassname() {
                return this.result.hasJavaOuterClassname();
            }

            public String getJavaOuterClassname() {
                return this.result.getJavaOuterClassname();
            }

            public Builder setJavaOuterClassname(String str) {
                str.getClass();
                this.result.hasJavaOuterClassname = true;
                this.result.javaOuterClassname_ = str;
                return this;
            }

            public Builder clearJavaOuterClassname() {
                this.result.hasJavaOuterClassname = false;
                this.result.javaOuterClassname_ = FileOptions.getDefaultInstance().getJavaOuterClassname();
                return this;
            }

            public boolean hasJavaMultipleFiles() {
                return this.result.hasJavaMultipleFiles();
            }

            public boolean getJavaMultipleFiles() {
                return this.result.getJavaMultipleFiles();
            }

            public Builder setJavaMultipleFiles(boolean z) {
                this.result.hasJavaMultipleFiles = true;
                this.result.javaMultipleFiles_ = z;
                return this;
            }

            public Builder clearJavaMultipleFiles() {
                this.result.hasJavaMultipleFiles = false;
                this.result.javaMultipleFiles_ = false;
                return this;
            }

            public boolean hasOptimizeFor() {
                return this.result.hasOptimizeFor();
            }

            public OptimizeMode getOptimizeFor() {
                return this.result.getOptimizeFor();
            }

            public Builder setOptimizeFor(OptimizeMode optimizeMode) {
                optimizeMode.getClass();
                this.result.hasOptimizeFor = true;
                this.result.optimizeFor_ = optimizeMode;
                return this;
            }

            public Builder clearOptimizeFor() {
                this.result.hasOptimizeFor = false;
                this.result.optimizeFor_ = OptimizeMode.SPEED;
                return this;
            }

            public boolean hasCcGenericServices() {
                return this.result.hasCcGenericServices();
            }

            public boolean getCcGenericServices() {
                return this.result.getCcGenericServices();
            }

            public Builder setCcGenericServices(boolean z) {
                this.result.hasCcGenericServices = true;
                this.result.ccGenericServices_ = z;
                return this;
            }

            public Builder clearCcGenericServices() {
                this.result.hasCcGenericServices = false;
                this.result.ccGenericServices_ = true;
                return this;
            }

            public boolean hasJavaGenericServices() {
                return this.result.hasJavaGenericServices();
            }

            public boolean getJavaGenericServices() {
                return this.result.getJavaGenericServices();
            }

            public Builder setJavaGenericServices(boolean z) {
                this.result.hasJavaGenericServices = true;
                this.result.javaGenericServices_ = z;
                return this;
            }

            public Builder clearJavaGenericServices() {
                this.result.hasJavaGenericServices = false;
                this.result.javaGenericServices_ = true;
                return this;
            }

            public boolean hasPyGenericServices() {
                return this.result.hasPyGenericServices();
            }

            public boolean getPyGenericServices() {
                return this.result.getPyGenericServices();
            }

            public Builder setPyGenericServices(boolean z) {
                this.result.hasPyGenericServices = true;
                this.result.pyGenericServices_ = z;
                return this;
            }

            public Builder clearPyGenericServices() {
                this.result.hasPyGenericServices = false;
                this.result.pyGenericServices_ = true;
                return this;
            }

            public List<UninterpretedOption> getUninterpretedOptionList() {
                return Collections.unmodifiableList(this.result.uninterpretedOption_);
            }

            public int getUninterpretedOptionCount() {
                return this.result.getUninterpretedOptionCount();
            }

            public UninterpretedOption getUninterpretedOption(int i) {
                return this.result.getUninterpretedOption(i);
            }

            public Builder setUninterpretedOption(int i, UninterpretedOption uninterpretedOption) {
                uninterpretedOption.getClass();
                this.result.uninterpretedOption_.set(i, uninterpretedOption);
                return this;
            }

            public Builder setUninterpretedOption(int i, UninterpretedOption.Builder builder) {
                this.result.uninterpretedOption_.set(i, builder.build());
                return this;
            }

            public Builder addUninterpretedOption(UninterpretedOption uninterpretedOption) {
                uninterpretedOption.getClass();
                if (this.result.uninterpretedOption_.isEmpty()) {
                    this.result.uninterpretedOption_ = new ArrayList();
                }
                this.result.uninterpretedOption_.add(uninterpretedOption);
                return this;
            }

            public Builder addUninterpretedOption(UninterpretedOption.Builder builder) {
                if (this.result.uninterpretedOption_.isEmpty()) {
                    this.result.uninterpretedOption_ = new ArrayList();
                }
                this.result.uninterpretedOption_.add(builder.build());
                return this;
            }

            public Builder addAllUninterpretedOption(Iterable<? extends UninterpretedOption> iterable) {
                if (this.result.uninterpretedOption_.isEmpty()) {
                    this.result.uninterpretedOption_ = new ArrayList();
                }
                GeneratedMessage.ExtendableBuilder.addAll(iterable, this.result.uninterpretedOption_);
                return this;
            }

            public Builder clearUninterpretedOption() {
                this.result.uninterpretedOption_ = Collections.emptyList();
                return this;
            }
        }

        static {
            FileOptions fileOptions = new FileOptions(true);
            defaultInstance = fileOptions;
            DescriptorProtos.internalForceInit();
            fileOptions.initFields();
        }
    }

    public static final class MessageOptions extends GeneratedMessage.ExtendableMessage<MessageOptions> {
        public static final int MESSAGE_SET_WIRE_FORMAT_FIELD_NUMBER = 1;
        public static final int NO_STANDARD_DESCRIPTOR_ACCESSOR_FIELD_NUMBER = 2;
        public static final int UNINTERPRETED_OPTION_FIELD_NUMBER = 999;
        private static final MessageOptions defaultInstance;
        private boolean hasMessageSetWireFormat;
        private boolean hasNoStandardDescriptorAccessor;
        private int memoizedSerializedSize;
        private boolean messageSetWireFormat_;
        private boolean noStandardDescriptorAccessor_;
        private List<UninterpretedOption> uninterpretedOption_;

        private void initFields() {
        }

        private MessageOptions() {
            this.messageSetWireFormat_ = false;
            this.noStandardDescriptorAccessor_ = false;
            this.uninterpretedOption_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private MessageOptions(boolean z) {
            this.messageSetWireFormat_ = false;
            this.noStandardDescriptorAccessor_ = false;
            this.uninterpretedOption_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
        }

        public static MessageOptions getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public MessageOptions getDefaultInstanceForType() {
            return defaultInstance;
        }

        public static final Descriptors.Descriptor getDescriptor() {
            return DescriptorProtos.internal_static_google_protobuf_MessageOptions_descriptor;
        }

        @Override // com.google.protobuf.GeneratedMessage
        protected GeneratedMessage.FieldAccessorTable internalGetFieldAccessorTable() {
            return DescriptorProtos.f75x9c0b3d38;
        }

        public boolean hasMessageSetWireFormat() {
            return this.hasMessageSetWireFormat;
        }

        public boolean getMessageSetWireFormat() {
            return this.messageSetWireFormat_;
        }

        public boolean hasNoStandardDescriptorAccessor() {
            return this.hasNoStandardDescriptorAccessor;
        }

        public boolean getNoStandardDescriptorAccessor() {
            return this.noStandardDescriptorAccessor_;
        }

        public List<UninterpretedOption> getUninterpretedOptionList() {
            return this.uninterpretedOption_;
        }

        public int getUninterpretedOptionCount() {
            return this.uninterpretedOption_.size();
        }

        public UninterpretedOption getUninterpretedOption(int i) {
            return this.uninterpretedOption_.get(i);
        }

        @Override // com.google.protobuf.GeneratedMessage.ExtendableMessage, com.google.protobuf.GeneratedMessage, com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            Iterator<UninterpretedOption> it = getUninterpretedOptionList().iterator();
            while (it.hasNext()) {
                if (!it.next().isInitialized()) {
                    return false;
                }
            }
            return extensionsAreInitialized();
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            GeneratedMessage.ExtendableMessage<MessageType>.ExtensionWriter extensionWriterNewExtensionWriter = newExtensionWriter();
            if (hasMessageSetWireFormat()) {
                codedOutputStream.writeBool(1, getMessageSetWireFormat());
            }
            if (hasNoStandardDescriptorAccessor()) {
                codedOutputStream.writeBool(2, getNoStandardDescriptorAccessor());
            }
            Iterator<UninterpretedOption> it = getUninterpretedOptionList().iterator();
            while (it.hasNext()) {
                codedOutputStream.writeMessage(999, it.next());
            }
            extensionWriterNewExtensionWriter.writeUntil(536870912, codedOutputStream);
            getUnknownFields().writeTo(codedOutputStream);
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeBoolSize = hasMessageSetWireFormat() ? CodedOutputStream.computeBoolSize(1, getMessageSetWireFormat()) : 0;
            if (hasNoStandardDescriptorAccessor()) {
                iComputeBoolSize += CodedOutputStream.computeBoolSize(2, getNoStandardDescriptorAccessor());
            }
            Iterator<UninterpretedOption> it = getUninterpretedOptionList().iterator();
            while (it.hasNext()) {
                iComputeBoolSize += CodedOutputStream.computeMessageSize(999, it.next());
            }
            int iExtensionsSerializedSize = iComputeBoolSize + extensionsSerializedSize() + getUnknownFields().getSerializedSize();
            this.memoizedSerializedSize = iExtensionsSerializedSize;
            return iExtensionsSerializedSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static MessageOptions parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static MessageOptions parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static MessageOptions parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static MessageOptions parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static MessageOptions parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static MessageOptions parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static MessageOptions parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static MessageOptions parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static MessageOptions parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static MessageOptions parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(MessageOptions messageOptions) {
            return newBuilder().mergeFrom(messageOptions);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessage.ExtendableBuilder<MessageOptions, Builder> {
            private MessageOptions result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new MessageOptions();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessage.ExtendableBuilder, com.google.protobuf.GeneratedMessage.Builder
            public MessageOptions internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new MessageOptions();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessage.ExtendableBuilder, com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.Message.Builder
            public Descriptors.Descriptor getDescriptorForType() {
                return MessageOptions.getDescriptor();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public MessageOptions getDefaultInstanceForType() {
                return MessageOptions.getDefaultInstance();
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public MessageOptions build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public MessageOptions buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public MessageOptions buildPartial() {
                MessageOptions messageOptions = this.result;
                if (messageOptions != null) {
                    if (messageOptions.uninterpretedOption_ != Collections.EMPTY_LIST) {
                        MessageOptions messageOptions2 = this.result;
                        messageOptions2.uninterpretedOption_ = Collections.unmodifiableList(messageOptions2.uninterpretedOption_);
                    }
                    MessageOptions messageOptions3 = this.result;
                    this.result = null;
                    return messageOptions3;
                }
                throw new IllegalStateException("build() has already been called on this Builder.");
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(Message message) {
                if (message instanceof MessageOptions) {
                    return mergeFrom((MessageOptions) message);
                }
                super.mergeFrom(message);
                return this;
            }

            public Builder mergeFrom(MessageOptions messageOptions) {
                if (messageOptions == MessageOptions.getDefaultInstance()) {
                    return this;
                }
                if (messageOptions.hasMessageSetWireFormat()) {
                    setMessageSetWireFormat(messageOptions.getMessageSetWireFormat());
                }
                if (messageOptions.hasNoStandardDescriptorAccessor()) {
                    setNoStandardDescriptorAccessor(messageOptions.getNoStandardDescriptorAccessor());
                }
                if (!messageOptions.uninterpretedOption_.isEmpty()) {
                    if (this.result.uninterpretedOption_.isEmpty()) {
                        this.result.uninterpretedOption_ = new ArrayList();
                    }
                    this.result.uninterpretedOption_.addAll(messageOptions.uninterpretedOption_);
                }
                mergeExtensionFields(messageOptions);
                mergeUnknownFields(messageOptions.getUnknownFields());
                return this;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                UnknownFieldSet.Builder builderNewBuilder = UnknownFieldSet.newBuilder(getUnknownFields());
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        setUnknownFields(builderNewBuilder.build());
                        return this;
                    }
                    if (tag == 8) {
                        setMessageSetWireFormat(codedInputStream.readBool());
                    } else if (tag == 16) {
                        setNoStandardDescriptorAccessor(codedInputStream.readBool());
                    } else if (tag != 7994) {
                        if (!parseUnknownField(codedInputStream, builderNewBuilder, extensionRegistryLite, tag)) {
                            setUnknownFields(builderNewBuilder.build());
                            return this;
                        }
                    } else {
                        UninterpretedOption.Builder builderNewBuilder2 = UninterpretedOption.newBuilder();
                        codedInputStream.readMessage(builderNewBuilder2, extensionRegistryLite);
                        addUninterpretedOption(builderNewBuilder2.buildPartial());
                    }
                }
            }

            public boolean hasMessageSetWireFormat() {
                return this.result.hasMessageSetWireFormat();
            }

            public boolean getMessageSetWireFormat() {
                return this.result.getMessageSetWireFormat();
            }

            public Builder setMessageSetWireFormat(boolean z) {
                this.result.hasMessageSetWireFormat = true;
                this.result.messageSetWireFormat_ = z;
                return this;
            }

            public Builder clearMessageSetWireFormat() {
                this.result.hasMessageSetWireFormat = false;
                this.result.messageSetWireFormat_ = false;
                return this;
            }

            public boolean hasNoStandardDescriptorAccessor() {
                return this.result.hasNoStandardDescriptorAccessor();
            }

            public boolean getNoStandardDescriptorAccessor() {
                return this.result.getNoStandardDescriptorAccessor();
            }

            public Builder setNoStandardDescriptorAccessor(boolean z) {
                this.result.hasNoStandardDescriptorAccessor = true;
                this.result.noStandardDescriptorAccessor_ = z;
                return this;
            }

            public Builder clearNoStandardDescriptorAccessor() {
                this.result.hasNoStandardDescriptorAccessor = false;
                this.result.noStandardDescriptorAccessor_ = false;
                return this;
            }

            public List<UninterpretedOption> getUninterpretedOptionList() {
                return Collections.unmodifiableList(this.result.uninterpretedOption_);
            }

            public int getUninterpretedOptionCount() {
                return this.result.getUninterpretedOptionCount();
            }

            public UninterpretedOption getUninterpretedOption(int i) {
                return this.result.getUninterpretedOption(i);
            }

            public Builder setUninterpretedOption(int i, UninterpretedOption uninterpretedOption) {
                uninterpretedOption.getClass();
                this.result.uninterpretedOption_.set(i, uninterpretedOption);
                return this;
            }

            public Builder setUninterpretedOption(int i, UninterpretedOption.Builder builder) {
                this.result.uninterpretedOption_.set(i, builder.build());
                return this;
            }

            public Builder addUninterpretedOption(UninterpretedOption uninterpretedOption) {
                uninterpretedOption.getClass();
                if (this.result.uninterpretedOption_.isEmpty()) {
                    this.result.uninterpretedOption_ = new ArrayList();
                }
                this.result.uninterpretedOption_.add(uninterpretedOption);
                return this;
            }

            public Builder addUninterpretedOption(UninterpretedOption.Builder builder) {
                if (this.result.uninterpretedOption_.isEmpty()) {
                    this.result.uninterpretedOption_ = new ArrayList();
                }
                this.result.uninterpretedOption_.add(builder.build());
                return this;
            }

            public Builder addAllUninterpretedOption(Iterable<? extends UninterpretedOption> iterable) {
                if (this.result.uninterpretedOption_.isEmpty()) {
                    this.result.uninterpretedOption_ = new ArrayList();
                }
                GeneratedMessage.ExtendableBuilder.addAll(iterable, this.result.uninterpretedOption_);
                return this;
            }

            public Builder clearUninterpretedOption() {
                this.result.uninterpretedOption_ = Collections.emptyList();
                return this;
            }
        }

        static {
            MessageOptions messageOptions = new MessageOptions(true);
            defaultInstance = messageOptions;
            DescriptorProtos.internalForceInit();
            messageOptions.initFields();
        }
    }

    public static final class FieldOptions extends GeneratedMessage.ExtendableMessage<FieldOptions> {
        public static final int CTYPE_FIELD_NUMBER = 1;
        public static final int DEPRECATED_FIELD_NUMBER = 3;
        public static final int EXPERIMENTAL_MAP_KEY_FIELD_NUMBER = 9;
        public static final int PACKED_FIELD_NUMBER = 2;
        public static final int UNINTERPRETED_OPTION_FIELD_NUMBER = 999;
        private static final FieldOptions defaultInstance;
        private CType ctype_;
        private boolean deprecated_;
        private String experimentalMapKey_;
        private boolean hasCtype;
        private boolean hasDeprecated;
        private boolean hasExperimentalMapKey;
        private boolean hasPacked;
        private int memoizedSerializedSize;
        private boolean packed_;
        private List<UninterpretedOption> uninterpretedOption_;

        private FieldOptions() {
            this.packed_ = false;
            this.deprecated_ = false;
            this.experimentalMapKey_ = "";
            this.uninterpretedOption_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private FieldOptions(boolean z) {
            this.packed_ = false;
            this.deprecated_ = false;
            this.experimentalMapKey_ = "";
            this.uninterpretedOption_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
        }

        public static FieldOptions getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public FieldOptions getDefaultInstanceForType() {
            return defaultInstance;
        }

        public static final Descriptors.Descriptor getDescriptor() {
            return DescriptorProtos.internal_static_google_protobuf_FieldOptions_descriptor;
        }

        @Override // com.google.protobuf.GeneratedMessage
        protected GeneratedMessage.FieldAccessorTable internalGetFieldAccessorTable() {
            return DescriptorProtos.internal_static_google_protobuf_FieldOptions_fieldAccessorTable;
        }

        public enum CType implements ProtocolMessageEnum {
            STRING(0, 0),
            CORD(1, 1),
            STRING_PIECE(2, 2);

            private static final CType[] VALUES;
            private static Internal.EnumLiteMap<CType> internalValueMap;
            private final int index;
            private final int value;

            static {
                CType cType = STRING;
                CType cType2 = CORD;
                CType cType3 = STRING_PIECE;
                internalValueMap = new Internal.EnumLiteMap<CType>() { // from class: com.google.protobuf.DescriptorProtos.FieldOptions.CType.1
                    @Override // com.google.protobuf.Internal.EnumLiteMap
                    public CType findValueByNumber(int i) {
                        return CType.valueOf(i);
                    }
                };
                VALUES = new CType[]{cType, cType2, cType3};
                DescriptorProtos.getDescriptor();
            }

            @Override // com.google.protobuf.ProtocolMessageEnum, com.google.protobuf.Internal.EnumLite
            public final int getNumber() {
                return this.value;
            }

            public static CType valueOf(int i) {
                if (i == 0) {
                    return STRING;
                }
                if (i == 1) {
                    return CORD;
                }
                if (i != 2) {
                    return null;
                }
                return STRING_PIECE;
            }

            public static Internal.EnumLiteMap<CType> internalGetValueMap() {
                return internalValueMap;
            }

            @Override // com.google.protobuf.ProtocolMessageEnum
            public final Descriptors.EnumValueDescriptor getValueDescriptor() {
                return getDescriptor().getValues().get(this.index);
            }

            @Override // com.google.protobuf.ProtocolMessageEnum
            public final Descriptors.EnumDescriptor getDescriptorForType() {
                return getDescriptor();
            }

            public static final Descriptors.EnumDescriptor getDescriptor() {
                return FieldOptions.getDescriptor().getEnumTypes().get(0);
            }

            public static CType valueOf(Descriptors.EnumValueDescriptor enumValueDescriptor) {
                if (enumValueDescriptor.getType() != getDescriptor()) {
                    throw new IllegalArgumentException("EnumValueDescriptor is not for this type.");
                }
                return VALUES[enumValueDescriptor.getIndex()];
            }

            CType(int i, int i2) {
                this.index = i;
                this.value = i2;
            }
        }

        public boolean hasCtype() {
            return this.hasCtype;
        }

        public CType getCtype() {
            return this.ctype_;
        }

        public boolean hasPacked() {
            return this.hasPacked;
        }

        public boolean getPacked() {
            return this.packed_;
        }

        public boolean hasDeprecated() {
            return this.hasDeprecated;
        }

        public boolean getDeprecated() {
            return this.deprecated_;
        }

        public boolean hasExperimentalMapKey() {
            return this.hasExperimentalMapKey;
        }

        public String getExperimentalMapKey() {
            return this.experimentalMapKey_;
        }

        public List<UninterpretedOption> getUninterpretedOptionList() {
            return this.uninterpretedOption_;
        }

        public int getUninterpretedOptionCount() {
            return this.uninterpretedOption_.size();
        }

        public UninterpretedOption getUninterpretedOption(int i) {
            return this.uninterpretedOption_.get(i);
        }

        private void initFields() {
            this.ctype_ = CType.STRING;
        }

        @Override // com.google.protobuf.GeneratedMessage.ExtendableMessage, com.google.protobuf.GeneratedMessage, com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            Iterator<UninterpretedOption> it = getUninterpretedOptionList().iterator();
            while (it.hasNext()) {
                if (!it.next().isInitialized()) {
                    return false;
                }
            }
            return extensionsAreInitialized();
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            GeneratedMessage.ExtendableMessage<MessageType>.ExtensionWriter extensionWriterNewExtensionWriter = newExtensionWriter();
            if (hasCtype()) {
                codedOutputStream.writeEnum(1, getCtype().getNumber());
            }
            if (hasPacked()) {
                codedOutputStream.writeBool(2, getPacked());
            }
            if (hasDeprecated()) {
                codedOutputStream.writeBool(3, getDeprecated());
            }
            if (hasExperimentalMapKey()) {
                codedOutputStream.writeString(9, getExperimentalMapKey());
            }
            Iterator<UninterpretedOption> it = getUninterpretedOptionList().iterator();
            while (it.hasNext()) {
                codedOutputStream.writeMessage(999, it.next());
            }
            extensionWriterNewExtensionWriter.writeUntil(536870912, codedOutputStream);
            getUnknownFields().writeTo(codedOutputStream);
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            int iComputeEnumSize = hasCtype() ? CodedOutputStream.computeEnumSize(1, getCtype().getNumber()) : 0;
            if (hasPacked()) {
                iComputeEnumSize += CodedOutputStream.computeBoolSize(2, getPacked());
            }
            if (hasDeprecated()) {
                iComputeEnumSize += CodedOutputStream.computeBoolSize(3, getDeprecated());
            }
            if (hasExperimentalMapKey()) {
                iComputeEnumSize += CodedOutputStream.computeStringSize(9, getExperimentalMapKey());
            }
            Iterator<UninterpretedOption> it = getUninterpretedOptionList().iterator();
            while (it.hasNext()) {
                iComputeEnumSize += CodedOutputStream.computeMessageSize(999, it.next());
            }
            int iExtensionsSerializedSize = iComputeEnumSize + extensionsSerializedSize() + getUnknownFields().getSerializedSize();
            this.memoizedSerializedSize = iExtensionsSerializedSize;
            return iExtensionsSerializedSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FieldOptions parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FieldOptions parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FieldOptions parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FieldOptions parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FieldOptions parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FieldOptions parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static FieldOptions parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static FieldOptions parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static FieldOptions parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static FieldOptions parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(FieldOptions fieldOptions) {
            return newBuilder().mergeFrom(fieldOptions);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessage.ExtendableBuilder<FieldOptions, Builder> {
            private FieldOptions result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new FieldOptions();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessage.ExtendableBuilder, com.google.protobuf.GeneratedMessage.Builder
            public FieldOptions internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new FieldOptions();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessage.ExtendableBuilder, com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.Message.Builder
            public Descriptors.Descriptor getDescriptorForType() {
                return FieldOptions.getDescriptor();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public FieldOptions getDefaultInstanceForType() {
                return FieldOptions.getDefaultInstance();
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public FieldOptions build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public FieldOptions buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public FieldOptions buildPartial() {
                FieldOptions fieldOptions = this.result;
                if (fieldOptions != null) {
                    if (fieldOptions.uninterpretedOption_ != Collections.EMPTY_LIST) {
                        FieldOptions fieldOptions2 = this.result;
                        fieldOptions2.uninterpretedOption_ = Collections.unmodifiableList(fieldOptions2.uninterpretedOption_);
                    }
                    FieldOptions fieldOptions3 = this.result;
                    this.result = null;
                    return fieldOptions3;
                }
                throw new IllegalStateException("build() has already been called on this Builder.");
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(Message message) {
                if (message instanceof FieldOptions) {
                    return mergeFrom((FieldOptions) message);
                }
                super.mergeFrom(message);
                return this;
            }

            public Builder mergeFrom(FieldOptions fieldOptions) {
                if (fieldOptions == FieldOptions.getDefaultInstance()) {
                    return this;
                }
                if (fieldOptions.hasCtype()) {
                    setCtype(fieldOptions.getCtype());
                }
                if (fieldOptions.hasPacked()) {
                    setPacked(fieldOptions.getPacked());
                }
                if (fieldOptions.hasDeprecated()) {
                    setDeprecated(fieldOptions.getDeprecated());
                }
                if (fieldOptions.hasExperimentalMapKey()) {
                    setExperimentalMapKey(fieldOptions.getExperimentalMapKey());
                }
                if (!fieldOptions.uninterpretedOption_.isEmpty()) {
                    if (this.result.uninterpretedOption_.isEmpty()) {
                        this.result.uninterpretedOption_ = new ArrayList();
                    }
                    this.result.uninterpretedOption_.addAll(fieldOptions.uninterpretedOption_);
                }
                mergeExtensionFields(fieldOptions);
                mergeUnknownFields(fieldOptions.getUnknownFields());
                return this;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                UnknownFieldSet.Builder builderNewBuilder = UnknownFieldSet.newBuilder(getUnknownFields());
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        setUnknownFields(builderNewBuilder.build());
                        return this;
                    }
                    if (tag == 8) {
                        int i = codedInputStream.readEnum();
                        CType cTypeValueOf = CType.valueOf(i);
                        if (cTypeValueOf == null) {
                            builderNewBuilder.mergeVarintField(1, i);
                        } else {
                            setCtype(cTypeValueOf);
                        }
                    } else if (tag == 16) {
                        setPacked(codedInputStream.readBool());
                    } else if (tag == 24) {
                        setDeprecated(codedInputStream.readBool());
                    } else if (tag == 74) {
                        setExperimentalMapKey(codedInputStream.readString());
                    } else if (tag != 7994) {
                        if (!parseUnknownField(codedInputStream, builderNewBuilder, extensionRegistryLite, tag)) {
                            setUnknownFields(builderNewBuilder.build());
                            return this;
                        }
                    } else {
                        UninterpretedOption.Builder builderNewBuilder2 = UninterpretedOption.newBuilder();
                        codedInputStream.readMessage(builderNewBuilder2, extensionRegistryLite);
                        addUninterpretedOption(builderNewBuilder2.buildPartial());
                    }
                }
            }

            public boolean hasCtype() {
                return this.result.hasCtype();
            }

            public CType getCtype() {
                return this.result.getCtype();
            }

            public Builder setCtype(CType cType) {
                cType.getClass();
                this.result.hasCtype = true;
                this.result.ctype_ = cType;
                return this;
            }

            public Builder clearCtype() {
                this.result.hasCtype = false;
                this.result.ctype_ = CType.STRING;
                return this;
            }

            public boolean hasPacked() {
                return this.result.hasPacked();
            }

            public boolean getPacked() {
                return this.result.getPacked();
            }

            public Builder setPacked(boolean z) {
                this.result.hasPacked = true;
                this.result.packed_ = z;
                return this;
            }

            public Builder clearPacked() {
                this.result.hasPacked = false;
                this.result.packed_ = false;
                return this;
            }

            public boolean hasDeprecated() {
                return this.result.hasDeprecated();
            }

            public boolean getDeprecated() {
                return this.result.getDeprecated();
            }

            public Builder setDeprecated(boolean z) {
                this.result.hasDeprecated = true;
                this.result.deprecated_ = z;
                return this;
            }

            public Builder clearDeprecated() {
                this.result.hasDeprecated = false;
                this.result.deprecated_ = false;
                return this;
            }

            public boolean hasExperimentalMapKey() {
                return this.result.hasExperimentalMapKey();
            }

            public String getExperimentalMapKey() {
                return this.result.getExperimentalMapKey();
            }

            public Builder setExperimentalMapKey(String str) {
                str.getClass();
                this.result.hasExperimentalMapKey = true;
                this.result.experimentalMapKey_ = str;
                return this;
            }

            public Builder clearExperimentalMapKey() {
                this.result.hasExperimentalMapKey = false;
                this.result.experimentalMapKey_ = FieldOptions.getDefaultInstance().getExperimentalMapKey();
                return this;
            }

            public List<UninterpretedOption> getUninterpretedOptionList() {
                return Collections.unmodifiableList(this.result.uninterpretedOption_);
            }

            public int getUninterpretedOptionCount() {
                return this.result.getUninterpretedOptionCount();
            }

            public UninterpretedOption getUninterpretedOption(int i) {
                return this.result.getUninterpretedOption(i);
            }

            public Builder setUninterpretedOption(int i, UninterpretedOption uninterpretedOption) {
                uninterpretedOption.getClass();
                this.result.uninterpretedOption_.set(i, uninterpretedOption);
                return this;
            }

            public Builder setUninterpretedOption(int i, UninterpretedOption.Builder builder) {
                this.result.uninterpretedOption_.set(i, builder.build());
                return this;
            }

            public Builder addUninterpretedOption(UninterpretedOption uninterpretedOption) {
                uninterpretedOption.getClass();
                if (this.result.uninterpretedOption_.isEmpty()) {
                    this.result.uninterpretedOption_ = new ArrayList();
                }
                this.result.uninterpretedOption_.add(uninterpretedOption);
                return this;
            }

            public Builder addUninterpretedOption(UninterpretedOption.Builder builder) {
                if (this.result.uninterpretedOption_.isEmpty()) {
                    this.result.uninterpretedOption_ = new ArrayList();
                }
                this.result.uninterpretedOption_.add(builder.build());
                return this;
            }

            public Builder addAllUninterpretedOption(Iterable<? extends UninterpretedOption> iterable) {
                if (this.result.uninterpretedOption_.isEmpty()) {
                    this.result.uninterpretedOption_ = new ArrayList();
                }
                GeneratedMessage.ExtendableBuilder.addAll(iterable, this.result.uninterpretedOption_);
                return this;
            }

            public Builder clearUninterpretedOption() {
                this.result.uninterpretedOption_ = Collections.emptyList();
                return this;
            }
        }

        static {
            FieldOptions fieldOptions = new FieldOptions(true);
            defaultInstance = fieldOptions;
            DescriptorProtos.internalForceInit();
            fieldOptions.initFields();
        }
    }

    public static final class EnumOptions extends GeneratedMessage.ExtendableMessage<EnumOptions> {
        public static final int UNINTERPRETED_OPTION_FIELD_NUMBER = 999;
        private static final EnumOptions defaultInstance;
        private int memoizedSerializedSize;
        private List<UninterpretedOption> uninterpretedOption_;

        private void initFields() {
        }

        private EnumOptions() {
            this.uninterpretedOption_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private EnumOptions(boolean z) {
            this.uninterpretedOption_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
        }

        public static EnumOptions getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public EnumOptions getDefaultInstanceForType() {
            return defaultInstance;
        }

        public static final Descriptors.Descriptor getDescriptor() {
            return DescriptorProtos.internal_static_google_protobuf_EnumOptions_descriptor;
        }

        @Override // com.google.protobuf.GeneratedMessage
        protected GeneratedMessage.FieldAccessorTable internalGetFieldAccessorTable() {
            return DescriptorProtos.internal_static_google_protobuf_EnumOptions_fieldAccessorTable;
        }

        public List<UninterpretedOption> getUninterpretedOptionList() {
            return this.uninterpretedOption_;
        }

        public int getUninterpretedOptionCount() {
            return this.uninterpretedOption_.size();
        }

        public UninterpretedOption getUninterpretedOption(int i) {
            return this.uninterpretedOption_.get(i);
        }

        @Override // com.google.protobuf.GeneratedMessage.ExtendableMessage, com.google.protobuf.GeneratedMessage, com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            Iterator<UninterpretedOption> it = getUninterpretedOptionList().iterator();
            while (it.hasNext()) {
                if (!it.next().isInitialized()) {
                    return false;
                }
            }
            return extensionsAreInitialized();
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            GeneratedMessage.ExtendableMessage<MessageType>.ExtensionWriter extensionWriterNewExtensionWriter = newExtensionWriter();
            Iterator<UninterpretedOption> it = getUninterpretedOptionList().iterator();
            while (it.hasNext()) {
                codedOutputStream.writeMessage(999, it.next());
            }
            extensionWriterNewExtensionWriter.writeUntil(536870912, codedOutputStream);
            getUnknownFields().writeTo(codedOutputStream);
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            Iterator<UninterpretedOption> it = getUninterpretedOptionList().iterator();
            int iComputeMessageSize = 0;
            while (it.hasNext()) {
                iComputeMessageSize += CodedOutputStream.computeMessageSize(999, it.next());
            }
            int iExtensionsSerializedSize = iComputeMessageSize + extensionsSerializedSize() + getUnknownFields().getSerializedSize();
            this.memoizedSerializedSize = iExtensionsSerializedSize;
            return iExtensionsSerializedSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumOptions parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumOptions parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumOptions parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumOptions parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumOptions parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumOptions parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static EnumOptions parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static EnumOptions parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumOptions parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static EnumOptions parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(EnumOptions enumOptions) {
            return newBuilder().mergeFrom(enumOptions);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessage.ExtendableBuilder<EnumOptions, Builder> {
            private EnumOptions result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new EnumOptions();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessage.ExtendableBuilder, com.google.protobuf.GeneratedMessage.Builder
            public EnumOptions internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new EnumOptions();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessage.ExtendableBuilder, com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.Message.Builder
            public Descriptors.Descriptor getDescriptorForType() {
                return EnumOptions.getDescriptor();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public EnumOptions getDefaultInstanceForType() {
                return EnumOptions.getDefaultInstance();
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public EnumOptions build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public EnumOptions buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public EnumOptions buildPartial() {
                EnumOptions enumOptions = this.result;
                if (enumOptions != null) {
                    if (enumOptions.uninterpretedOption_ != Collections.EMPTY_LIST) {
                        EnumOptions enumOptions2 = this.result;
                        enumOptions2.uninterpretedOption_ = Collections.unmodifiableList(enumOptions2.uninterpretedOption_);
                    }
                    EnumOptions enumOptions3 = this.result;
                    this.result = null;
                    return enumOptions3;
                }
                throw new IllegalStateException("build() has already been called on this Builder.");
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(Message message) {
                if (message instanceof EnumOptions) {
                    return mergeFrom((EnumOptions) message);
                }
                super.mergeFrom(message);
                return this;
            }

            public Builder mergeFrom(EnumOptions enumOptions) {
                if (enumOptions == EnumOptions.getDefaultInstance()) {
                    return this;
                }
                if (!enumOptions.uninterpretedOption_.isEmpty()) {
                    if (this.result.uninterpretedOption_.isEmpty()) {
                        this.result.uninterpretedOption_ = new ArrayList();
                    }
                    this.result.uninterpretedOption_.addAll(enumOptions.uninterpretedOption_);
                }
                mergeExtensionFields(enumOptions);
                mergeUnknownFields(enumOptions.getUnknownFields());
                return this;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                UnknownFieldSet.Builder builderNewBuilder = UnknownFieldSet.newBuilder(getUnknownFields());
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        setUnknownFields(builderNewBuilder.build());
                        return this;
                    }
                    if (tag != 7994) {
                        if (!parseUnknownField(codedInputStream, builderNewBuilder, extensionRegistryLite, tag)) {
                            setUnknownFields(builderNewBuilder.build());
                            return this;
                        }
                    } else {
                        UninterpretedOption.Builder builderNewBuilder2 = UninterpretedOption.newBuilder();
                        codedInputStream.readMessage(builderNewBuilder2, extensionRegistryLite);
                        addUninterpretedOption(builderNewBuilder2.buildPartial());
                    }
                }
            }

            public List<UninterpretedOption> getUninterpretedOptionList() {
                return Collections.unmodifiableList(this.result.uninterpretedOption_);
            }

            public int getUninterpretedOptionCount() {
                return this.result.getUninterpretedOptionCount();
            }

            public UninterpretedOption getUninterpretedOption(int i) {
                return this.result.getUninterpretedOption(i);
            }

            public Builder setUninterpretedOption(int i, UninterpretedOption uninterpretedOption) {
                uninterpretedOption.getClass();
                this.result.uninterpretedOption_.set(i, uninterpretedOption);
                return this;
            }

            public Builder setUninterpretedOption(int i, UninterpretedOption.Builder builder) {
                this.result.uninterpretedOption_.set(i, builder.build());
                return this;
            }

            public Builder addUninterpretedOption(UninterpretedOption uninterpretedOption) {
                uninterpretedOption.getClass();
                if (this.result.uninterpretedOption_.isEmpty()) {
                    this.result.uninterpretedOption_ = new ArrayList();
                }
                this.result.uninterpretedOption_.add(uninterpretedOption);
                return this;
            }

            public Builder addUninterpretedOption(UninterpretedOption.Builder builder) {
                if (this.result.uninterpretedOption_.isEmpty()) {
                    this.result.uninterpretedOption_ = new ArrayList();
                }
                this.result.uninterpretedOption_.add(builder.build());
                return this;
            }

            public Builder addAllUninterpretedOption(Iterable<? extends UninterpretedOption> iterable) {
                if (this.result.uninterpretedOption_.isEmpty()) {
                    this.result.uninterpretedOption_ = new ArrayList();
                }
                GeneratedMessage.ExtendableBuilder.addAll(iterable, this.result.uninterpretedOption_);
                return this;
            }

            public Builder clearUninterpretedOption() {
                this.result.uninterpretedOption_ = Collections.emptyList();
                return this;
            }
        }

        static {
            EnumOptions enumOptions = new EnumOptions(true);
            defaultInstance = enumOptions;
            DescriptorProtos.internalForceInit();
            enumOptions.initFields();
        }
    }

    public static final class EnumValueOptions extends GeneratedMessage.ExtendableMessage<EnumValueOptions> {
        public static final int UNINTERPRETED_OPTION_FIELD_NUMBER = 999;
        private static final EnumValueOptions defaultInstance;
        private int memoizedSerializedSize;
        private List<UninterpretedOption> uninterpretedOption_;

        private void initFields() {
        }

        private EnumValueOptions() {
            this.uninterpretedOption_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private EnumValueOptions(boolean z) {
            this.uninterpretedOption_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
        }

        public static EnumValueOptions getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public EnumValueOptions getDefaultInstanceForType() {
            return defaultInstance;
        }

        public static final Descriptors.Descriptor getDescriptor() {
            return DescriptorProtos.internal_static_google_protobuf_EnumValueOptions_descriptor;
        }

        @Override // com.google.protobuf.GeneratedMessage
        protected GeneratedMessage.FieldAccessorTable internalGetFieldAccessorTable() {
            return DescriptorProtos.f71xdf65a421;
        }

        public List<UninterpretedOption> getUninterpretedOptionList() {
            return this.uninterpretedOption_;
        }

        public int getUninterpretedOptionCount() {
            return this.uninterpretedOption_.size();
        }

        public UninterpretedOption getUninterpretedOption(int i) {
            return this.uninterpretedOption_.get(i);
        }

        @Override // com.google.protobuf.GeneratedMessage.ExtendableMessage, com.google.protobuf.GeneratedMessage, com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            Iterator<UninterpretedOption> it = getUninterpretedOptionList().iterator();
            while (it.hasNext()) {
                if (!it.next().isInitialized()) {
                    return false;
                }
            }
            return extensionsAreInitialized();
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            GeneratedMessage.ExtendableMessage<MessageType>.ExtensionWriter extensionWriterNewExtensionWriter = newExtensionWriter();
            Iterator<UninterpretedOption> it = getUninterpretedOptionList().iterator();
            while (it.hasNext()) {
                codedOutputStream.writeMessage(999, it.next());
            }
            extensionWriterNewExtensionWriter.writeUntil(536870912, codedOutputStream);
            getUnknownFields().writeTo(codedOutputStream);
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            Iterator<UninterpretedOption> it = getUninterpretedOptionList().iterator();
            int iComputeMessageSize = 0;
            while (it.hasNext()) {
                iComputeMessageSize += CodedOutputStream.computeMessageSize(999, it.next());
            }
            int iExtensionsSerializedSize = iComputeMessageSize + extensionsSerializedSize() + getUnknownFields().getSerializedSize();
            this.memoizedSerializedSize = iExtensionsSerializedSize;
            return iExtensionsSerializedSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumValueOptions parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumValueOptions parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumValueOptions parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumValueOptions parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumValueOptions parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumValueOptions parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static EnumValueOptions parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static EnumValueOptions parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static EnumValueOptions parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static EnumValueOptions parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(EnumValueOptions enumValueOptions) {
            return newBuilder().mergeFrom(enumValueOptions);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessage.ExtendableBuilder<EnumValueOptions, Builder> {
            private EnumValueOptions result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new EnumValueOptions();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessage.ExtendableBuilder, com.google.protobuf.GeneratedMessage.Builder
            public EnumValueOptions internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new EnumValueOptions();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessage.ExtendableBuilder, com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.Message.Builder
            public Descriptors.Descriptor getDescriptorForType() {
                return EnumValueOptions.getDescriptor();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public EnumValueOptions getDefaultInstanceForType() {
                return EnumValueOptions.getDefaultInstance();
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public EnumValueOptions build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public EnumValueOptions buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public EnumValueOptions buildPartial() {
                EnumValueOptions enumValueOptions = this.result;
                if (enumValueOptions != null) {
                    if (enumValueOptions.uninterpretedOption_ != Collections.EMPTY_LIST) {
                        EnumValueOptions enumValueOptions2 = this.result;
                        enumValueOptions2.uninterpretedOption_ = Collections.unmodifiableList(enumValueOptions2.uninterpretedOption_);
                    }
                    EnumValueOptions enumValueOptions3 = this.result;
                    this.result = null;
                    return enumValueOptions3;
                }
                throw new IllegalStateException("build() has already been called on this Builder.");
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(Message message) {
                if (message instanceof EnumValueOptions) {
                    return mergeFrom((EnumValueOptions) message);
                }
                super.mergeFrom(message);
                return this;
            }

            public Builder mergeFrom(EnumValueOptions enumValueOptions) {
                if (enumValueOptions == EnumValueOptions.getDefaultInstance()) {
                    return this;
                }
                if (!enumValueOptions.uninterpretedOption_.isEmpty()) {
                    if (this.result.uninterpretedOption_.isEmpty()) {
                        this.result.uninterpretedOption_ = new ArrayList();
                    }
                    this.result.uninterpretedOption_.addAll(enumValueOptions.uninterpretedOption_);
                }
                mergeExtensionFields(enumValueOptions);
                mergeUnknownFields(enumValueOptions.getUnknownFields());
                return this;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                UnknownFieldSet.Builder builderNewBuilder = UnknownFieldSet.newBuilder(getUnknownFields());
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        setUnknownFields(builderNewBuilder.build());
                        return this;
                    }
                    if (tag != 7994) {
                        if (!parseUnknownField(codedInputStream, builderNewBuilder, extensionRegistryLite, tag)) {
                            setUnknownFields(builderNewBuilder.build());
                            return this;
                        }
                    } else {
                        UninterpretedOption.Builder builderNewBuilder2 = UninterpretedOption.newBuilder();
                        codedInputStream.readMessage(builderNewBuilder2, extensionRegistryLite);
                        addUninterpretedOption(builderNewBuilder2.buildPartial());
                    }
                }
            }

            public List<UninterpretedOption> getUninterpretedOptionList() {
                return Collections.unmodifiableList(this.result.uninterpretedOption_);
            }

            public int getUninterpretedOptionCount() {
                return this.result.getUninterpretedOptionCount();
            }

            public UninterpretedOption getUninterpretedOption(int i) {
                return this.result.getUninterpretedOption(i);
            }

            public Builder setUninterpretedOption(int i, UninterpretedOption uninterpretedOption) {
                uninterpretedOption.getClass();
                this.result.uninterpretedOption_.set(i, uninterpretedOption);
                return this;
            }

            public Builder setUninterpretedOption(int i, UninterpretedOption.Builder builder) {
                this.result.uninterpretedOption_.set(i, builder.build());
                return this;
            }

            public Builder addUninterpretedOption(UninterpretedOption uninterpretedOption) {
                uninterpretedOption.getClass();
                if (this.result.uninterpretedOption_.isEmpty()) {
                    this.result.uninterpretedOption_ = new ArrayList();
                }
                this.result.uninterpretedOption_.add(uninterpretedOption);
                return this;
            }

            public Builder addUninterpretedOption(UninterpretedOption.Builder builder) {
                if (this.result.uninterpretedOption_.isEmpty()) {
                    this.result.uninterpretedOption_ = new ArrayList();
                }
                this.result.uninterpretedOption_.add(builder.build());
                return this;
            }

            public Builder addAllUninterpretedOption(Iterable<? extends UninterpretedOption> iterable) {
                if (this.result.uninterpretedOption_.isEmpty()) {
                    this.result.uninterpretedOption_ = new ArrayList();
                }
                GeneratedMessage.ExtendableBuilder.addAll(iterable, this.result.uninterpretedOption_);
                return this;
            }

            public Builder clearUninterpretedOption() {
                this.result.uninterpretedOption_ = Collections.emptyList();
                return this;
            }
        }

        static {
            EnumValueOptions enumValueOptions = new EnumValueOptions(true);
            defaultInstance = enumValueOptions;
            DescriptorProtos.internalForceInit();
            enumValueOptions.initFields();
        }
    }

    public static final class ServiceOptions extends GeneratedMessage.ExtendableMessage<ServiceOptions> {
        public static final int UNINTERPRETED_OPTION_FIELD_NUMBER = 999;
        private static final ServiceOptions defaultInstance;
        private int memoizedSerializedSize;
        private List<UninterpretedOption> uninterpretedOption_;

        private void initFields() {
        }

        private ServiceOptions() {
            this.uninterpretedOption_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private ServiceOptions(boolean z) {
            this.uninterpretedOption_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
        }

        public static ServiceOptions getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public ServiceOptions getDefaultInstanceForType() {
            return defaultInstance;
        }

        public static final Descriptors.Descriptor getDescriptor() {
            return DescriptorProtos.internal_static_google_protobuf_ServiceOptions_descriptor;
        }

        @Override // com.google.protobuf.GeneratedMessage
        protected GeneratedMessage.FieldAccessorTable internalGetFieldAccessorTable() {
            return DescriptorProtos.f79x371e666;
        }

        public List<UninterpretedOption> getUninterpretedOptionList() {
            return this.uninterpretedOption_;
        }

        public int getUninterpretedOptionCount() {
            return this.uninterpretedOption_.size();
        }

        public UninterpretedOption getUninterpretedOption(int i) {
            return this.uninterpretedOption_.get(i);
        }

        @Override // com.google.protobuf.GeneratedMessage.ExtendableMessage, com.google.protobuf.GeneratedMessage, com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            Iterator<UninterpretedOption> it = getUninterpretedOptionList().iterator();
            while (it.hasNext()) {
                if (!it.next().isInitialized()) {
                    return false;
                }
            }
            return extensionsAreInitialized();
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            GeneratedMessage.ExtendableMessage<MessageType>.ExtensionWriter extensionWriterNewExtensionWriter = newExtensionWriter();
            Iterator<UninterpretedOption> it = getUninterpretedOptionList().iterator();
            while (it.hasNext()) {
                codedOutputStream.writeMessage(999, it.next());
            }
            extensionWriterNewExtensionWriter.writeUntil(536870912, codedOutputStream);
            getUnknownFields().writeTo(codedOutputStream);
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            Iterator<UninterpretedOption> it = getUninterpretedOptionList().iterator();
            int iComputeMessageSize = 0;
            while (it.hasNext()) {
                iComputeMessageSize += CodedOutputStream.computeMessageSize(999, it.next());
            }
            int iExtensionsSerializedSize = iComputeMessageSize + extensionsSerializedSize() + getUnknownFields().getSerializedSize();
            this.memoizedSerializedSize = iExtensionsSerializedSize;
            return iExtensionsSerializedSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static ServiceOptions parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static ServiceOptions parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static ServiceOptions parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static ServiceOptions parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static ServiceOptions parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static ServiceOptions parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static ServiceOptions parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static ServiceOptions parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static ServiceOptions parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static ServiceOptions parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(ServiceOptions serviceOptions) {
            return newBuilder().mergeFrom(serviceOptions);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessage.ExtendableBuilder<ServiceOptions, Builder> {
            private ServiceOptions result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new ServiceOptions();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessage.ExtendableBuilder, com.google.protobuf.GeneratedMessage.Builder
            public ServiceOptions internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new ServiceOptions();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessage.ExtendableBuilder, com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.Message.Builder
            public Descriptors.Descriptor getDescriptorForType() {
                return ServiceOptions.getDescriptor();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public ServiceOptions getDefaultInstanceForType() {
                return ServiceOptions.getDefaultInstance();
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public ServiceOptions build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public ServiceOptions buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public ServiceOptions buildPartial() {
                ServiceOptions serviceOptions = this.result;
                if (serviceOptions != null) {
                    if (serviceOptions.uninterpretedOption_ != Collections.EMPTY_LIST) {
                        ServiceOptions serviceOptions2 = this.result;
                        serviceOptions2.uninterpretedOption_ = Collections.unmodifiableList(serviceOptions2.uninterpretedOption_);
                    }
                    ServiceOptions serviceOptions3 = this.result;
                    this.result = null;
                    return serviceOptions3;
                }
                throw new IllegalStateException("build() has already been called on this Builder.");
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(Message message) {
                if (message instanceof ServiceOptions) {
                    return mergeFrom((ServiceOptions) message);
                }
                super.mergeFrom(message);
                return this;
            }

            public Builder mergeFrom(ServiceOptions serviceOptions) {
                if (serviceOptions == ServiceOptions.getDefaultInstance()) {
                    return this;
                }
                if (!serviceOptions.uninterpretedOption_.isEmpty()) {
                    if (this.result.uninterpretedOption_.isEmpty()) {
                        this.result.uninterpretedOption_ = new ArrayList();
                    }
                    this.result.uninterpretedOption_.addAll(serviceOptions.uninterpretedOption_);
                }
                mergeExtensionFields(serviceOptions);
                mergeUnknownFields(serviceOptions.getUnknownFields());
                return this;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                UnknownFieldSet.Builder builderNewBuilder = UnknownFieldSet.newBuilder(getUnknownFields());
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        setUnknownFields(builderNewBuilder.build());
                        return this;
                    }
                    if (tag != 7994) {
                        if (!parseUnknownField(codedInputStream, builderNewBuilder, extensionRegistryLite, tag)) {
                            setUnknownFields(builderNewBuilder.build());
                            return this;
                        }
                    } else {
                        UninterpretedOption.Builder builderNewBuilder2 = UninterpretedOption.newBuilder();
                        codedInputStream.readMessage(builderNewBuilder2, extensionRegistryLite);
                        addUninterpretedOption(builderNewBuilder2.buildPartial());
                    }
                }
            }

            public List<UninterpretedOption> getUninterpretedOptionList() {
                return Collections.unmodifiableList(this.result.uninterpretedOption_);
            }

            public int getUninterpretedOptionCount() {
                return this.result.getUninterpretedOptionCount();
            }

            public UninterpretedOption getUninterpretedOption(int i) {
                return this.result.getUninterpretedOption(i);
            }

            public Builder setUninterpretedOption(int i, UninterpretedOption uninterpretedOption) {
                uninterpretedOption.getClass();
                this.result.uninterpretedOption_.set(i, uninterpretedOption);
                return this;
            }

            public Builder setUninterpretedOption(int i, UninterpretedOption.Builder builder) {
                this.result.uninterpretedOption_.set(i, builder.build());
                return this;
            }

            public Builder addUninterpretedOption(UninterpretedOption uninterpretedOption) {
                uninterpretedOption.getClass();
                if (this.result.uninterpretedOption_.isEmpty()) {
                    this.result.uninterpretedOption_ = new ArrayList();
                }
                this.result.uninterpretedOption_.add(uninterpretedOption);
                return this;
            }

            public Builder addUninterpretedOption(UninterpretedOption.Builder builder) {
                if (this.result.uninterpretedOption_.isEmpty()) {
                    this.result.uninterpretedOption_ = new ArrayList();
                }
                this.result.uninterpretedOption_.add(builder.build());
                return this;
            }

            public Builder addAllUninterpretedOption(Iterable<? extends UninterpretedOption> iterable) {
                if (this.result.uninterpretedOption_.isEmpty()) {
                    this.result.uninterpretedOption_ = new ArrayList();
                }
                GeneratedMessage.ExtendableBuilder.addAll(iterable, this.result.uninterpretedOption_);
                return this;
            }

            public Builder clearUninterpretedOption() {
                this.result.uninterpretedOption_ = Collections.emptyList();
                return this;
            }
        }

        static {
            ServiceOptions serviceOptions = new ServiceOptions(true);
            defaultInstance = serviceOptions;
            DescriptorProtos.internalForceInit();
            serviceOptions.initFields();
        }
    }

    public static final class MethodOptions extends GeneratedMessage.ExtendableMessage<MethodOptions> {
        public static final int UNINTERPRETED_OPTION_FIELD_NUMBER = 999;
        private static final MethodOptions defaultInstance;
        private int memoizedSerializedSize;
        private List<UninterpretedOption> uninterpretedOption_;

        private void initFields() {
        }

        private MethodOptions() {
            this.uninterpretedOption_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private MethodOptions(boolean z) {
            this.uninterpretedOption_ = Collections.emptyList();
            this.memoizedSerializedSize = -1;
        }

        public static MethodOptions getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public MethodOptions getDefaultInstanceForType() {
            return defaultInstance;
        }

        public static final Descriptors.Descriptor getDescriptor() {
            return DescriptorProtos.internal_static_google_protobuf_MethodOptions_descriptor;
        }

        @Override // com.google.protobuf.GeneratedMessage
        protected GeneratedMessage.FieldAccessorTable internalGetFieldAccessorTable() {
            return DescriptorProtos.internal_static_google_protobuf_MethodOptions_fieldAccessorTable;
        }

        public List<UninterpretedOption> getUninterpretedOptionList() {
            return this.uninterpretedOption_;
        }

        public int getUninterpretedOptionCount() {
            return this.uninterpretedOption_.size();
        }

        public UninterpretedOption getUninterpretedOption(int i) {
            return this.uninterpretedOption_.get(i);
        }

        @Override // com.google.protobuf.GeneratedMessage.ExtendableMessage, com.google.protobuf.GeneratedMessage, com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            Iterator<UninterpretedOption> it = getUninterpretedOptionList().iterator();
            while (it.hasNext()) {
                if (!it.next().isInitialized()) {
                    return false;
                }
            }
            return extensionsAreInitialized();
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            GeneratedMessage.ExtendableMessage<MessageType>.ExtensionWriter extensionWriterNewExtensionWriter = newExtensionWriter();
            Iterator<UninterpretedOption> it = getUninterpretedOptionList().iterator();
            while (it.hasNext()) {
                codedOutputStream.writeMessage(999, it.next());
            }
            extensionWriterNewExtensionWriter.writeUntil(536870912, codedOutputStream);
            getUnknownFields().writeTo(codedOutputStream);
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            Iterator<UninterpretedOption> it = getUninterpretedOptionList().iterator();
            int iComputeMessageSize = 0;
            while (it.hasNext()) {
                iComputeMessageSize += CodedOutputStream.computeMessageSize(999, it.next());
            }
            int iExtensionsSerializedSize = iComputeMessageSize + extensionsSerializedSize() + getUnknownFields().getSerializedSize();
            this.memoizedSerializedSize = iExtensionsSerializedSize;
            return iExtensionsSerializedSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static MethodOptions parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static MethodOptions parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static MethodOptions parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static MethodOptions parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static MethodOptions parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static MethodOptions parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static MethodOptions parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static MethodOptions parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static MethodOptions parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static MethodOptions parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(MethodOptions methodOptions) {
            return newBuilder().mergeFrom(methodOptions);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessage.ExtendableBuilder<MethodOptions, Builder> {
            private MethodOptions result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new MethodOptions();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessage.ExtendableBuilder, com.google.protobuf.GeneratedMessage.Builder
            public MethodOptions internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new MethodOptions();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessage.ExtendableBuilder, com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.Message.Builder
            public Descriptors.Descriptor getDescriptorForType() {
                return MethodOptions.getDescriptor();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public MethodOptions getDefaultInstanceForType() {
                return MethodOptions.getDefaultInstance();
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public MethodOptions build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public MethodOptions buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public MethodOptions buildPartial() {
                MethodOptions methodOptions = this.result;
                if (methodOptions != null) {
                    if (methodOptions.uninterpretedOption_ != Collections.EMPTY_LIST) {
                        MethodOptions methodOptions2 = this.result;
                        methodOptions2.uninterpretedOption_ = Collections.unmodifiableList(methodOptions2.uninterpretedOption_);
                    }
                    MethodOptions methodOptions3 = this.result;
                    this.result = null;
                    return methodOptions3;
                }
                throw new IllegalStateException("build() has already been called on this Builder.");
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(Message message) {
                if (message instanceof MethodOptions) {
                    return mergeFrom((MethodOptions) message);
                }
                super.mergeFrom(message);
                return this;
            }

            public Builder mergeFrom(MethodOptions methodOptions) {
                if (methodOptions == MethodOptions.getDefaultInstance()) {
                    return this;
                }
                if (!methodOptions.uninterpretedOption_.isEmpty()) {
                    if (this.result.uninterpretedOption_.isEmpty()) {
                        this.result.uninterpretedOption_ = new ArrayList();
                    }
                    this.result.uninterpretedOption_.addAll(methodOptions.uninterpretedOption_);
                }
                mergeExtensionFields(methodOptions);
                mergeUnknownFields(methodOptions.getUnknownFields());
                return this;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                UnknownFieldSet.Builder builderNewBuilder = UnknownFieldSet.newBuilder(getUnknownFields());
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        setUnknownFields(builderNewBuilder.build());
                        return this;
                    }
                    if (tag != 7994) {
                        if (!parseUnknownField(codedInputStream, builderNewBuilder, extensionRegistryLite, tag)) {
                            setUnknownFields(builderNewBuilder.build());
                            return this;
                        }
                    } else {
                        UninterpretedOption.Builder builderNewBuilder2 = UninterpretedOption.newBuilder();
                        codedInputStream.readMessage(builderNewBuilder2, extensionRegistryLite);
                        addUninterpretedOption(builderNewBuilder2.buildPartial());
                    }
                }
            }

            public List<UninterpretedOption> getUninterpretedOptionList() {
                return Collections.unmodifiableList(this.result.uninterpretedOption_);
            }

            public int getUninterpretedOptionCount() {
                return this.result.getUninterpretedOptionCount();
            }

            public UninterpretedOption getUninterpretedOption(int i) {
                return this.result.getUninterpretedOption(i);
            }

            public Builder setUninterpretedOption(int i, UninterpretedOption uninterpretedOption) {
                uninterpretedOption.getClass();
                this.result.uninterpretedOption_.set(i, uninterpretedOption);
                return this;
            }

            public Builder setUninterpretedOption(int i, UninterpretedOption.Builder builder) {
                this.result.uninterpretedOption_.set(i, builder.build());
                return this;
            }

            public Builder addUninterpretedOption(UninterpretedOption uninterpretedOption) {
                uninterpretedOption.getClass();
                if (this.result.uninterpretedOption_.isEmpty()) {
                    this.result.uninterpretedOption_ = new ArrayList();
                }
                this.result.uninterpretedOption_.add(uninterpretedOption);
                return this;
            }

            public Builder addUninterpretedOption(UninterpretedOption.Builder builder) {
                if (this.result.uninterpretedOption_.isEmpty()) {
                    this.result.uninterpretedOption_ = new ArrayList();
                }
                this.result.uninterpretedOption_.add(builder.build());
                return this;
            }

            public Builder addAllUninterpretedOption(Iterable<? extends UninterpretedOption> iterable) {
                if (this.result.uninterpretedOption_.isEmpty()) {
                    this.result.uninterpretedOption_ = new ArrayList();
                }
                GeneratedMessage.ExtendableBuilder.addAll(iterable, this.result.uninterpretedOption_);
                return this;
            }

            public Builder clearUninterpretedOption() {
                this.result.uninterpretedOption_ = Collections.emptyList();
                return this;
            }
        }

        static {
            MethodOptions methodOptions = new MethodOptions(true);
            defaultInstance = methodOptions;
            DescriptorProtos.internalForceInit();
            methodOptions.initFields();
        }
    }

    public static final class UninterpretedOption extends GeneratedMessage {
        public static final int DOUBLE_VALUE_FIELD_NUMBER = 6;
        public static final int IDENTIFIER_VALUE_FIELD_NUMBER = 3;
        public static final int NAME_FIELD_NUMBER = 2;
        public static final int NEGATIVE_INT_VALUE_FIELD_NUMBER = 5;
        public static final int POSITIVE_INT_VALUE_FIELD_NUMBER = 4;
        public static final int STRING_VALUE_FIELD_NUMBER = 7;
        private static final UninterpretedOption defaultInstance;
        private double doubleValue_;
        private boolean hasDoubleValue;
        private boolean hasIdentifierValue;
        private boolean hasNegativeIntValue;
        private boolean hasPositiveIntValue;
        private boolean hasStringValue;
        private String identifierValue_;
        private int memoizedSerializedSize;
        private List<NamePart> name_;
        private long negativeIntValue_;
        private long positiveIntValue_;
        private ByteString stringValue_;

        private void initFields() {
        }

        private UninterpretedOption() {
            this.name_ = Collections.emptyList();
            this.identifierValue_ = "";
            this.positiveIntValue_ = 0L;
            this.negativeIntValue_ = 0L;
            this.doubleValue_ = 0.0d;
            this.stringValue_ = ByteString.EMPTY;
            this.memoizedSerializedSize = -1;
            initFields();
        }

        private UninterpretedOption(boolean z) {
            this.name_ = Collections.emptyList();
            this.identifierValue_ = "";
            this.positiveIntValue_ = 0L;
            this.negativeIntValue_ = 0L;
            this.doubleValue_ = 0.0d;
            this.stringValue_ = ByteString.EMPTY;
            this.memoizedSerializedSize = -1;
        }

        public static UninterpretedOption getDefaultInstance() {
            return defaultInstance;
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public UninterpretedOption getDefaultInstanceForType() {
            return defaultInstance;
        }

        public static final Descriptors.Descriptor getDescriptor() {
            return DescriptorProtos.internal_static_google_protobuf_UninterpretedOption_descriptor;
        }

        @Override // com.google.protobuf.GeneratedMessage
        protected GeneratedMessage.FieldAccessorTable internalGetFieldAccessorTable() {
            return DescriptorProtos.f82x2101041;
        }

        public static final class NamePart extends GeneratedMessage {
            public static final int IS_EXTENSION_FIELD_NUMBER = 2;
            public static final int NAME_PART_FIELD_NUMBER = 1;
            private static final NamePart defaultInstance;
            private boolean hasIsExtension;
            private boolean hasNamePart;
            private boolean isExtension_;
            private int memoizedSerializedSize;
            private String namePart_;

            private void initFields() {
            }

            private NamePart() {
                this.namePart_ = "";
                this.isExtension_ = false;
                this.memoizedSerializedSize = -1;
                initFields();
            }

            private NamePart(boolean z) {
                this.namePart_ = "";
                this.isExtension_ = false;
                this.memoizedSerializedSize = -1;
            }

            public static NamePart getDefaultInstance() {
                return defaultInstance;
            }

            @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
            public NamePart getDefaultInstanceForType() {
                return defaultInstance;
            }

            public static final Descriptors.Descriptor getDescriptor() {
                return DescriptorProtos.f80xb111d23c;
            }

            @Override // com.google.protobuf.GeneratedMessage
            protected GeneratedMessage.FieldAccessorTable internalGetFieldAccessorTable() {
                return DescriptorProtos.f81x1698fcba;
            }

            public boolean hasNamePart() {
                return this.hasNamePart;
            }

            public String getNamePart() {
                return this.namePart_;
            }

            public boolean hasIsExtension() {
                return this.hasIsExtension;
            }

            public boolean getIsExtension() {
                return this.isExtension_;
            }

            @Override // com.google.protobuf.GeneratedMessage, com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
            public final boolean isInitialized() {
                return this.hasNamePart && this.hasIsExtension;
            }

            @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
            public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
                getSerializedSize();
                if (hasNamePart()) {
                    codedOutputStream.writeString(1, getNamePart());
                }
                if (hasIsExtension()) {
                    codedOutputStream.writeBool(2, getIsExtension());
                }
                getUnknownFields().writeTo(codedOutputStream);
            }

            @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
            public int getSerializedSize() {
                int i = this.memoizedSerializedSize;
                if (i != -1) {
                    return i;
                }
                int iComputeStringSize = hasNamePart() ? CodedOutputStream.computeStringSize(1, getNamePart()) : 0;
                if (hasIsExtension()) {
                    iComputeStringSize += CodedOutputStream.computeBoolSize(2, getIsExtension());
                }
                int serializedSize = iComputeStringSize + getUnknownFields().getSerializedSize();
                this.memoizedSerializedSize = serializedSize;
                return serializedSize;
            }

            /* JADX WARN: Multi-variable type inference failed */
            public static NamePart parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
                return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
            }

            /* JADX WARN: Multi-variable type inference failed */
            public static NamePart parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
                return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
            }

            /* JADX WARN: Multi-variable type inference failed */
            public static NamePart parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
                return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
            }

            /* JADX WARN: Multi-variable type inference failed */
            public static NamePart parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
                return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
            }

            /* JADX WARN: Multi-variable type inference failed */
            public static NamePart parseFrom(InputStream inputStream) throws IOException {
                return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
            }

            /* JADX WARN: Multi-variable type inference failed */
            public static NamePart parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
            }

            public static NamePart parseDelimitedFrom(InputStream inputStream) throws IOException {
                Builder builderNewBuilder = newBuilder();
                if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                    return builderNewBuilder.buildParsed();
                }
                return null;
            }

            public static NamePart parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                Builder builderNewBuilder = newBuilder();
                if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                    return builderNewBuilder.buildParsed();
                }
                return null;
            }

            /* JADX WARN: Multi-variable type inference failed */
            public static NamePart parseFrom(CodedInputStream codedInputStream) throws IOException {
                return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
            }

            public static NamePart parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
            }

            public static Builder newBuilder() {
                return Builder.create();
            }

            @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
            public Builder newBuilderForType() {
                return newBuilder();
            }

            public static Builder newBuilder(NamePart namePart) {
                return newBuilder().mergeFrom(namePart);
            }

            @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
            public Builder toBuilder() {
                return newBuilder(this);
            }

            public static final class Builder extends GeneratedMessage.Builder<Builder> {
                private NamePart result;

                private Builder() {
                }

                /* JADX INFO: Access modifiers changed from: private */
                public static Builder create() {
                    Builder builder = new Builder();
                    builder.result = new NamePart();
                    return builder;
                }

                /* JADX INFO: Access modifiers changed from: protected */
                @Override // com.google.protobuf.GeneratedMessage.Builder
                public NamePart internalGetResult() {
                    return this.result;
                }

                @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
                public Builder clear() {
                    if (this.result == null) {
                        throw new IllegalStateException("Cannot call clear() after build().");
                    }
                    this.result = new NamePart();
                    return this;
                }

                @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder
                /* JADX INFO: renamed from: clone */
                public Builder mo125clone() {
                    return create().mergeFrom(this.result);
                }

                @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.Message.Builder
                public Descriptors.Descriptor getDescriptorForType() {
                    return NamePart.getDescriptor();
                }

                @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
                public NamePart getDefaultInstanceForType() {
                    return NamePart.getDefaultInstance();
                }

                @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.MessageLite.Builder
                public boolean isInitialized() {
                    return this.result.isInitialized();
                }

                @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
                public NamePart build() {
                    if (this.result != null && !isInitialized()) {
                        throw newUninitializedMessageException((Message) this.result);
                    }
                    return buildPartial();
                }

                /* JADX INFO: Access modifiers changed from: private */
                public NamePart buildParsed() throws InvalidProtocolBufferException {
                    if (!isInitialized()) {
                        throw newUninitializedMessageException((Message) this.result).asInvalidProtocolBufferException();
                    }
                    return buildPartial();
                }

                @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
                public NamePart buildPartial() {
                    NamePart namePart = this.result;
                    if (namePart == null) {
                        throw new IllegalStateException("build() has already been called on this Builder.");
                    }
                    this.result = null;
                    return namePart;
                }

                @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.Message.Builder
                public Builder mergeFrom(Message message) {
                    if (message instanceof NamePart) {
                        return mergeFrom((NamePart) message);
                    }
                    super.mergeFrom(message);
                    return this;
                }

                public Builder mergeFrom(NamePart namePart) {
                    if (namePart == NamePart.getDefaultInstance()) {
                        return this;
                    }
                    if (namePart.hasNamePart()) {
                        setNamePart(namePart.getNamePart());
                    }
                    if (namePart.hasIsExtension()) {
                        setIsExtension(namePart.getIsExtension());
                    }
                    mergeUnknownFields(namePart.getUnknownFields());
                    return this;
                }

                @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
                public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                    UnknownFieldSet.Builder builderNewBuilder = UnknownFieldSet.newBuilder(getUnknownFields());
                    while (true) {
                        int tag = codedInputStream.readTag();
                        if (tag == 0) {
                            setUnknownFields(builderNewBuilder.build());
                            return this;
                        }
                        if (tag == 10) {
                            setNamePart(codedInputStream.readString());
                        } else if (tag != 16) {
                            if (!parseUnknownField(codedInputStream, builderNewBuilder, extensionRegistryLite, tag)) {
                                setUnknownFields(builderNewBuilder.build());
                                return this;
                            }
                        } else {
                            setIsExtension(codedInputStream.readBool());
                        }
                    }
                }

                public boolean hasNamePart() {
                    return this.result.hasNamePart();
                }

                public String getNamePart() {
                    return this.result.getNamePart();
                }

                public Builder setNamePart(String str) {
                    str.getClass();
                    this.result.hasNamePart = true;
                    this.result.namePart_ = str;
                    return this;
                }

                public Builder clearNamePart() {
                    this.result.hasNamePart = false;
                    this.result.namePart_ = NamePart.getDefaultInstance().getNamePart();
                    return this;
                }

                public boolean hasIsExtension() {
                    return this.result.hasIsExtension();
                }

                public boolean getIsExtension() {
                    return this.result.getIsExtension();
                }

                public Builder setIsExtension(boolean z) {
                    this.result.hasIsExtension = true;
                    this.result.isExtension_ = z;
                    return this;
                }

                public Builder clearIsExtension() {
                    this.result.hasIsExtension = false;
                    this.result.isExtension_ = false;
                    return this;
                }
            }

            static {
                NamePart namePart = new NamePart(true);
                defaultInstance = namePart;
                DescriptorProtos.internalForceInit();
                namePart.initFields();
            }
        }

        public List<NamePart> getNameList() {
            return this.name_;
        }

        public int getNameCount() {
            return this.name_.size();
        }

        public NamePart getName(int i) {
            return this.name_.get(i);
        }

        public boolean hasIdentifierValue() {
            return this.hasIdentifierValue;
        }

        public String getIdentifierValue() {
            return this.identifierValue_;
        }

        public boolean hasPositiveIntValue() {
            return this.hasPositiveIntValue;
        }

        public long getPositiveIntValue() {
            return this.positiveIntValue_;
        }

        public boolean hasNegativeIntValue() {
            return this.hasNegativeIntValue;
        }

        public long getNegativeIntValue() {
            return this.negativeIntValue_;
        }

        public boolean hasDoubleValue() {
            return this.hasDoubleValue;
        }

        public double getDoubleValue() {
            return this.doubleValue_;
        }

        public boolean hasStringValue() {
            return this.hasStringValue;
        }

        public ByteString getStringValue() {
            return this.stringValue_;
        }

        @Override // com.google.protobuf.GeneratedMessage, com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public final boolean isInitialized() {
            Iterator<NamePart> it = getNameList().iterator();
            while (it.hasNext()) {
                if (!it.next().isInitialized()) {
                    return false;
                }
            }
            return true;
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public void writeTo(CodedOutputStream codedOutputStream) throws IOException {
            getSerializedSize();
            Iterator<NamePart> it = getNameList().iterator();
            while (it.hasNext()) {
                codedOutputStream.writeMessage(2, it.next());
            }
            if (hasIdentifierValue()) {
                codedOutputStream.writeString(3, getIdentifierValue());
            }
            if (hasPositiveIntValue()) {
                codedOutputStream.writeUInt64(4, getPositiveIntValue());
            }
            if (hasNegativeIntValue()) {
                codedOutputStream.writeInt64(5, getNegativeIntValue());
            }
            if (hasDoubleValue()) {
                codedOutputStream.writeDouble(6, getDoubleValue());
            }
            if (hasStringValue()) {
                codedOutputStream.writeBytes(7, getStringValue());
            }
            getUnknownFields().writeTo(codedOutputStream);
        }

        @Override // com.google.protobuf.AbstractMessage, com.google.protobuf.MessageLite
        public int getSerializedSize() {
            int i = this.memoizedSerializedSize;
            if (i != -1) {
                return i;
            }
            Iterator<NamePart> it = getNameList().iterator();
            int iComputeBytesSize = 0;
            while (it.hasNext()) {
                iComputeBytesSize += CodedOutputStream.computeMessageSize(2, it.next());
            }
            if (hasIdentifierValue()) {
                iComputeBytesSize += CodedOutputStream.computeStringSize(3, getIdentifierValue());
            }
            if (hasPositiveIntValue()) {
                iComputeBytesSize += CodedOutputStream.computeUInt64Size(4, getPositiveIntValue());
            }
            if (hasNegativeIntValue()) {
                iComputeBytesSize += CodedOutputStream.computeInt64Size(5, getNegativeIntValue());
            }
            if (hasDoubleValue()) {
                iComputeBytesSize += CodedOutputStream.computeDoubleSize(6, getDoubleValue());
            }
            if (hasStringValue()) {
                iComputeBytesSize += CodedOutputStream.computeBytesSize(7, getStringValue());
            }
            int serializedSize = iComputeBytesSize + getUnknownFields().getSerializedSize();
            this.memoizedSerializedSize = serializedSize;
            return serializedSize;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static UninterpretedOption parseFrom(ByteString byteString) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static UninterpretedOption parseFrom(ByteString byteString, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(byteString, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static UninterpretedOption parseFrom(byte[] bArr) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static UninterpretedOption parseFrom(byte[] bArr, ExtensionRegistryLite extensionRegistryLite) throws InvalidProtocolBufferException {
            return ((Builder) newBuilder().mergeFrom(bArr, extensionRegistryLite)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static UninterpretedOption parseFrom(InputStream inputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream)).buildParsed();
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static UninterpretedOption parseFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return ((Builder) newBuilder().mergeFrom(inputStream, extensionRegistryLite)).buildParsed();
        }

        public static UninterpretedOption parseDelimitedFrom(InputStream inputStream) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        public static UninterpretedOption parseDelimitedFrom(InputStream inputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            Builder builderNewBuilder = newBuilder();
            if (builderNewBuilder.mergeDelimitedFrom(inputStream, extensionRegistryLite)) {
                return builderNewBuilder.buildParsed();
            }
            return null;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static UninterpretedOption parseFrom(CodedInputStream codedInputStream) throws IOException {
            return ((Builder) newBuilder().mergeFrom(codedInputStream)).buildParsed();
        }

        public static UninterpretedOption parseFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
            return newBuilder().mergeFrom(codedInputStream, extensionRegistryLite).buildParsed();
        }

        public static Builder newBuilder() {
            return Builder.create();
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder newBuilderForType() {
            return newBuilder();
        }

        public static Builder newBuilder(UninterpretedOption uninterpretedOption) {
            return newBuilder().mergeFrom(uninterpretedOption);
        }

        @Override // com.google.protobuf.MessageLite, com.google.protobuf.Message
        public Builder toBuilder() {
            return newBuilder(this);
        }

        public static final class Builder extends GeneratedMessage.Builder<Builder> {
            private UninterpretedOption result;

            private Builder() {
            }

            /* JADX INFO: Access modifiers changed from: private */
            public static Builder create() {
                Builder builder = new Builder();
                builder.result = new UninterpretedOption();
                return builder;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.protobuf.GeneratedMessage.Builder
            public UninterpretedOption internalGetResult() {
                return this.result;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder clear() {
                if (this.result == null) {
                    throw new IllegalStateException("Cannot call clear() after build().");
                }
                this.result = new UninterpretedOption();
                return this;
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder
            /* JADX INFO: renamed from: clone */
            public Builder mo125clone() {
                return create().mergeFrom(this.result);
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.Message.Builder
            public Descriptors.Descriptor getDescriptorForType() {
                return UninterpretedOption.getDescriptor();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public UninterpretedOption getDefaultInstanceForType() {
                return UninterpretedOption.getDefaultInstance();
            }

            @Override // com.google.protobuf.GeneratedMessage.Builder, com.google.protobuf.MessageLite.Builder
            public boolean isInitialized() {
                return this.result.isInitialized();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public UninterpretedOption build() {
                if (this.result != null && !isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result);
                }
                return buildPartial();
            }

            /* JADX INFO: Access modifiers changed from: private */
            public UninterpretedOption buildParsed() throws InvalidProtocolBufferException {
                if (!isInitialized()) {
                    throw newUninitializedMessageException((Message) this.result).asInvalidProtocolBufferException();
                }
                return buildPartial();
            }

            @Override // com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public UninterpretedOption buildPartial() {
                UninterpretedOption uninterpretedOption = this.result;
                if (uninterpretedOption != null) {
                    if (uninterpretedOption.name_ != Collections.EMPTY_LIST) {
                        UninterpretedOption uninterpretedOption2 = this.result;
                        uninterpretedOption2.name_ = Collections.unmodifiableList(uninterpretedOption2.name_);
                    }
                    UninterpretedOption uninterpretedOption3 = this.result;
                    this.result = null;
                    return uninterpretedOption3;
                }
                throw new IllegalStateException("build() has already been called on this Builder.");
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(Message message) {
                if (message instanceof UninterpretedOption) {
                    return mergeFrom((UninterpretedOption) message);
                }
                super.mergeFrom(message);
                return this;
            }

            public Builder mergeFrom(UninterpretedOption uninterpretedOption) {
                if (uninterpretedOption == UninterpretedOption.getDefaultInstance()) {
                    return this;
                }
                if (!uninterpretedOption.name_.isEmpty()) {
                    if (this.result.name_.isEmpty()) {
                        this.result.name_ = new ArrayList();
                    }
                    this.result.name_.addAll(uninterpretedOption.name_);
                }
                if (uninterpretedOption.hasIdentifierValue()) {
                    setIdentifierValue(uninterpretedOption.getIdentifierValue());
                }
                if (uninterpretedOption.hasPositiveIntValue()) {
                    setPositiveIntValue(uninterpretedOption.getPositiveIntValue());
                }
                if (uninterpretedOption.hasNegativeIntValue()) {
                    setNegativeIntValue(uninterpretedOption.getNegativeIntValue());
                }
                if (uninterpretedOption.hasDoubleValue()) {
                    setDoubleValue(uninterpretedOption.getDoubleValue());
                }
                if (uninterpretedOption.hasStringValue()) {
                    setStringValue(uninterpretedOption.getStringValue());
                }
                mergeUnknownFields(uninterpretedOption.getUnknownFields());
                return this;
            }

            @Override // com.google.protobuf.AbstractMessage.Builder, com.google.protobuf.AbstractMessageLite.Builder, com.google.protobuf.MessageLite.Builder, com.google.protobuf.Message.Builder
            public Builder mergeFrom(CodedInputStream codedInputStream, ExtensionRegistryLite extensionRegistryLite) throws IOException {
                UnknownFieldSet.Builder builderNewBuilder = UnknownFieldSet.newBuilder(getUnknownFields());
                while (true) {
                    int tag = codedInputStream.readTag();
                    if (tag == 0) {
                        setUnknownFields(builderNewBuilder.build());
                        return this;
                    }
                    if (tag == 18) {
                        NamePart.Builder builderNewBuilder2 = NamePart.newBuilder();
                        codedInputStream.readMessage(builderNewBuilder2, extensionRegistryLite);
                        addName(builderNewBuilder2.buildPartial());
                    } else if (tag == 26) {
                        setIdentifierValue(codedInputStream.readString());
                    } else if (tag == 32) {
                        setPositiveIntValue(codedInputStream.readUInt64());
                    } else if (tag == 40) {
                        setNegativeIntValue(codedInputStream.readInt64());
                    } else if (tag == 49) {
                        setDoubleValue(codedInputStream.readDouble());
                    } else if (tag != 58) {
                        if (!parseUnknownField(codedInputStream, builderNewBuilder, extensionRegistryLite, tag)) {
                            setUnknownFields(builderNewBuilder.build());
                            return this;
                        }
                    } else {
                        setStringValue(codedInputStream.readBytes());
                    }
                }
            }

            public List<NamePart> getNameList() {
                return Collections.unmodifiableList(this.result.name_);
            }

            public int getNameCount() {
                return this.result.getNameCount();
            }

            public NamePart getName(int i) {
                return this.result.getName(i);
            }

            public Builder setName(int i, NamePart namePart) {
                namePart.getClass();
                this.result.name_.set(i, namePart);
                return this;
            }

            public Builder setName(int i, NamePart.Builder builder) {
                this.result.name_.set(i, builder.build());
                return this;
            }

            public Builder addName(NamePart namePart) {
                namePart.getClass();
                if (this.result.name_.isEmpty()) {
                    this.result.name_ = new ArrayList();
                }
                this.result.name_.add(namePart);
                return this;
            }

            public Builder addName(NamePart.Builder builder) {
                if (this.result.name_.isEmpty()) {
                    this.result.name_ = new ArrayList();
                }
                this.result.name_.add(builder.build());
                return this;
            }

            public Builder addAllName(Iterable<? extends NamePart> iterable) {
                if (this.result.name_.isEmpty()) {
                    this.result.name_ = new ArrayList();
                }
                GeneratedMessage.Builder.addAll(iterable, this.result.name_);
                return this;
            }

            public Builder clearName() {
                this.result.name_ = Collections.emptyList();
                return this;
            }

            public boolean hasIdentifierValue() {
                return this.result.hasIdentifierValue();
            }

            public String getIdentifierValue() {
                return this.result.getIdentifierValue();
            }

            public Builder setIdentifierValue(String str) {
                str.getClass();
                this.result.hasIdentifierValue = true;
                this.result.identifierValue_ = str;
                return this;
            }

            public Builder clearIdentifierValue() {
                this.result.hasIdentifierValue = false;
                this.result.identifierValue_ = UninterpretedOption.getDefaultInstance().getIdentifierValue();
                return this;
            }

            public boolean hasPositiveIntValue() {
                return this.result.hasPositiveIntValue();
            }

            public long getPositiveIntValue() {
                return this.result.getPositiveIntValue();
            }

            public Builder setPositiveIntValue(long j) {
                this.result.hasPositiveIntValue = true;
                this.result.positiveIntValue_ = j;
                return this;
            }

            public Builder clearPositiveIntValue() {
                this.result.hasPositiveIntValue = false;
                this.result.positiveIntValue_ = 0L;
                return this;
            }

            public boolean hasNegativeIntValue() {
                return this.result.hasNegativeIntValue();
            }

            public long getNegativeIntValue() {
                return this.result.getNegativeIntValue();
            }

            public Builder setNegativeIntValue(long j) {
                this.result.hasNegativeIntValue = true;
                this.result.negativeIntValue_ = j;
                return this;
            }

            public Builder clearNegativeIntValue() {
                this.result.hasNegativeIntValue = false;
                this.result.negativeIntValue_ = 0L;
                return this;
            }

            public boolean hasDoubleValue() {
                return this.result.hasDoubleValue();
            }

            public double getDoubleValue() {
                return this.result.getDoubleValue();
            }

            public Builder setDoubleValue(double d) {
                this.result.hasDoubleValue = true;
                this.result.doubleValue_ = d;
                return this;
            }

            public Builder clearDoubleValue() {
                this.result.hasDoubleValue = false;
                this.result.doubleValue_ = 0.0d;
                return this;
            }

            public boolean hasStringValue() {
                return this.result.hasStringValue();
            }

            public ByteString getStringValue() {
                return this.result.getStringValue();
            }

            public Builder setStringValue(ByteString byteString) {
                byteString.getClass();
                this.result.hasStringValue = true;
                this.result.stringValue_ = byteString;
                return this;
            }

            public Builder clearStringValue() {
                this.result.hasStringValue = false;
                this.result.stringValue_ = UninterpretedOption.getDefaultInstance().getStringValue();
                return this;
            }
        }

        static {
            UninterpretedOption uninterpretedOption = new UninterpretedOption(true);
            defaultInstance = uninterpretedOption;
            DescriptorProtos.internalForceInit();
            uninterpretedOption.initFields();
        }
    }

    public static Descriptors.FileDescriptor getDescriptor() {
        return descriptor;
    }

    static {
        Descriptors.FileDescriptor.internalBuildGeneratedFileFrom(new String[]{"\n google/protobuf/descriptor.proto\u0012\u000fgoogle.protobuf\"G\n\u0011FileDescriptorSet\u00122\n\u0004file\u0018\u0001 \u0003(\u000b2$.google.protobuf.FileDescriptorProto\"Ü\u0002\n\u0013FileDescriptorProto\u0012\f\n\u0004name\u0018\u0001 \u0001(\t\u0012\u000f\n\u0007package\u0018\u0002 \u0001(\t\u0012\u0012\n\ndependency\u0018\u0003 \u0003(\t\u00126\n\fmessage_type\u0018\u0004 \u0003(\u000b2 .google.protobuf.DescriptorProto\u00127\n\tenum_type\u0018\u0005 \u0003(\u000b2$.google.protobuf.EnumDescriptorProto\u00128\n\u0007service\u0018\u0006 \u0003(\u000b2'.google.protobuf.ServiceDescriptorProto\u00128\n\textension\u0018\u0007 \u0003(\u000b2%.google.p", "rotobuf.FieldDescriptorProto\u0012-\n\u0007options\u0018\b \u0001(\u000b2\u001c.google.protobuf.FileOptions\"©\u0003\n\u000fDescriptorProto\u0012\f\n\u0004name\u0018\u0001 \u0001(\t\u00124\n\u0005field\u0018\u0002 \u0003(\u000b2%.google.protobuf.FieldDescriptorProto\u00128\n\textension\u0018\u0006 \u0003(\u000b2%.google.protobuf.FieldDescriptorProto\u00125\n\u000bnested_type\u0018\u0003 \u0003(\u000b2 .google.protobuf.DescriptorProto\u00127\n\tenum_type\u0018\u0004 \u0003(\u000b2$.google.protobuf.EnumDescriptorProto\u0012H\n\u000fextension_range\u0018\u0005 \u0003(\u000b2/.google.protobuf.DescriptorProto.Extensi", "onRange\u00120\n\u0007options\u0018\u0007 \u0001(\u000b2\u001f.google.protobuf.MessageOptions\u001a,\n\u000eExtensionRange\u0012\r\n\u0005start\u0018\u0001 \u0001(\u0005\u0012\u000b\n\u0003end\u0018\u0002 \u0001(\u0005\"\u0094\u0005\n\u0014FieldDescriptorProto\u0012\f\n\u0004name\u0018\u0001 \u0001(\t\u0012\u000e\n\u0006number\u0018\u0003 \u0001(\u0005\u0012:\n\u0005label\u0018\u0004 \u0001(\u000e2+.google.protobuf.FieldDescriptorProto.Label\u00128\n\u0004type\u0018\u0005 \u0001(\u000e2*.google.protobuf.FieldDescriptorProto.Type\u0012\u0011\n\ttype_name\u0018\u0006 \u0001(\t\u0012\u0010\n\bextendee\u0018\u0002 \u0001(\t\u0012\u0015\n\rdefault_value\u0018\u0007 \u0001(\t\u0012.\n\u0007options\u0018\b \u0001(\u000b2\u001d.google.protobuf.FieldOptions\"¶\u0002\n\u0004Type\u0012\u000f\n\u000bTYP", "E_DOUBLE\u0010\u0001\u0012\u000e\n\nTYPE_FLOAT\u0010\u0002\u0012\u000e\n\nTYPE_INT64\u0010\u0003\u0012\u000f\n\u000bTYPE_UINT64\u0010\u0004\u0012\u000e\n\nTYPE_INT32\u0010\u0005\u0012\u0010\n\fTYPE_FIXED64\u0010\u0006\u0012\u0010\n\fTYPE_FIXED32\u0010\u0007\u0012\r\n\tTYPE_BOOL\u0010\b\u0012\u000f\n\u000bTYPE_STRING\u0010\t\u0012\u000e\n\nTYPE_GROUP\u0010\n\u0012\u0010\n\fTYPE_MESSAGE\u0010\u000b\u0012\u000e\n\nTYPE_BYTES\u0010\f\u0012\u000f\n\u000bTYPE_UINT32\u0010\r\u0012\r\n\tTYPE_ENUM\u0010\u000e\u0012\u0011\n\rTYPE_SFIXED32\u0010\u000f\u0012\u0011\n\rTYPE_SFIXED64\u0010\u0010\u0012\u000f\n\u000bTYPE_SINT32\u0010\u0011\u0012\u000f\n\u000bTYPE_SINT64\u0010\u0012\"C\n\u0005Label\u0012\u0012\n\u000eLABEL_OPTIONAL\u0010\u0001\u0012\u0012\n\u000eLABEL_REQUIRED\u0010\u0002\u0012\u0012\n\u000eLABEL_REPEATED\u0010\u0003\"\u008c\u0001\n\u0013EnumDescriptorProto\u0012\f\n\u0004name\u0018\u0001", " \u0001(\t\u00128\n\u0005value\u0018\u0002 \u0003(\u000b2).google.protobuf.EnumValueDescriptorProto\u0012-\n\u0007options\u0018\u0003 \u0001(\u000b2\u001c.google.protobuf.EnumOptions\"l\n\u0018EnumValueDescriptorProto\u0012\f\n\u0004name\u0018\u0001 \u0001(\t\u0012\u000e\n\u0006number\u0018\u0002 \u0001(\u0005\u00122\n\u0007options\u0018\u0003 \u0001(\u000b2!.google.protobuf.EnumValueOptions\"\u0090\u0001\n\u0016ServiceDescriptorProto\u0012\f\n\u0004name\u0018\u0001 \u0001(\t\u00126\n\u0006method\u0018\u0002 \u0003(\u000b2&.google.protobuf.MethodDescriptorProto\u00120\n\u0007options\u0018\u0003 \u0001(\u000b2\u001f.google.protobuf.ServiceOptions\"\u007f\n\u0015MethodDescriptorProto\u0012\f\n\u0004name\u0018", "\u0001 \u0001(\t\u0012\u0012\n\ninput_type\u0018\u0002 \u0001(\t\u0012\u0013\n\u000boutput_type\u0018\u0003 \u0001(\t\u0012/\n\u0007options\u0018\u0004 \u0001(\u000b2\u001e.google.protobuf.MethodOptions\"¤\u0003\n\u000bFileOptions\u0012\u0014\n\fjava_package\u0018\u0001 \u0001(\t\u0012\u001c\n\u0014java_outer_classname\u0018\b \u0001(\t\u0012\"\n\u0013java_multiple_files\u0018\n \u0001(\b:\u0005false\u0012F\n\foptimize_for\u0018\t \u0001(\u000e2).google.protobuf.FileOptions.OptimizeMode:\u0005SPEED\u0012!\n\u0013cc_generic_services\u0018\u0010 \u0001(\b:\u0004true\u0012#\n\u0015java_generic_services\u0018\u0011 \u0001(\b:\u0004true\u0012!\n\u0013py_generic_services\u0018\u0012 \u0001(\b:\u0004true\u0012C\n\u0014uninterpreted_opti", "on\u0018ç\u0007 \u0003(\u000b2$.google.protobuf.UninterpretedOption\":\n\fOptimizeMode\u0012\t\n\u0005SPEED\u0010\u0001\u0012\r\n\tCODE_SIZE\u0010\u0002\u0012\u0010\n\fLITE_RUNTIME\u0010\u0003*\t\bè\u0007\u0010\u0080\u0080\u0080\u0080\u0002\"¸\u0001\n\u000eMessageOptions\u0012&\n\u0017message_set_wire_format\u0018\u0001 \u0001(\b:\u0005false\u0012.\n\u001fno_standard_descriptor_accessor\u0018\u0002 \u0001(\b:\u0005false\u0012C\n\u0014uninterpreted_option\u0018ç\u0007 \u0003(\u000b2$.google.protobuf.UninterpretedOption*\t\bè\u0007\u0010\u0080\u0080\u0080\u0080\u0002\"\u0094\u0002\n\fFieldOptions\u0012:\n\u0005ctype\u0018\u0001 \u0001(\u000e2#.google.protobuf.FieldOptions.CType:\u0006STRING\u0012\u000e\n\u0006packed\u0018\u0002 \u0001(\b\u0012\u0019", "\n\ndeprecated\u0018\u0003 \u0001(\b:\u0005false\u0012\u001c\n\u0014experimental_map_key\u0018\t \u0001(\t\u0012C\n\u0014uninterpreted_option\u0018ç\u0007 \u0003(\u000b2$.google.protobuf.UninterpretedOption\"/\n\u0005CType\u0012\n\n\u0006STRING\u0010\u0000\u0012\b\n\u0004CORD\u0010\u0001\u0012\u0010\n\fSTRING_PIECE\u0010\u0002*\t\bè\u0007\u0010\u0080\u0080\u0080\u0080\u0002\"]\n\u000bEnumOptions\u0012C\n\u0014uninterpreted_option\u0018ç\u0007 \u0003(\u000b2$.google.protobuf.UninterpretedOption*\t\bè\u0007\u0010\u0080\u0080\u0080\u0080\u0002\"b\n\u0010EnumValueOptions\u0012C\n\u0014uninterpreted_option\u0018ç\u0007 \u0003(\u000b2$.google.protobuf.UninterpretedOption*\t\bè\u0007\u0010\u0080\u0080\u0080\u0080\u0002\"`\n\u000eServiceOptions\u0012C\n", "\u0014uninterpreted_option\u0018ç\u0007 \u0003(\u000b2$.google.protobuf.UninterpretedOption*\t\bè\u0007\u0010\u0080\u0080\u0080\u0080\u0002\"_\n\rMethodOptions\u0012C\n\u0014uninterpreted_option\u0018ç\u0007 \u0003(\u000b2$.google.protobuf.UninterpretedOption*\t\bè\u0007\u0010\u0080\u0080\u0080\u0080\u0002\"\u0085\u0002\n\u0013UninterpretedOption\u0012;\n\u0004name\u0018\u0002 \u0003(\u000b2-.google.protobuf.UninterpretedOption.NamePart\u0012\u0018\n\u0010identifier_value\u0018\u0003 \u0001(\t\u0012\u001a\n\u0012positive_int_value\u0018\u0004 \u0001(\u0004\u0012\u001a\n\u0012negative_int_value\u0018\u0005 \u0001(\u0003\u0012\u0014\n\fdouble_value\u0018\u0006 \u0001(\u0001\u0012\u0014\n\fstring_value\u0018\u0007 \u0001(\f\u001a3\n\bNamePart\u0012\u0011\n", "\tname_part\u0018\u0001 \u0002(\t\u0012\u0014\n\fis_extension\u0018\u0002 \u0002(\bB)\n\u0013com.google.protobufB\u0010DescriptorProtosH\u0001"}, new Descriptors.FileDescriptor[0], new Descriptors.FileDescriptor.InternalDescriptorAssigner() { // from class: com.google.protobuf.DescriptorProtos.1
            @Override // com.google.protobuf.Descriptors.FileDescriptor.InternalDescriptorAssigner
            public ExtensionRegistry assignDescriptors(Descriptors.FileDescriptor fileDescriptor) {
                Descriptors.FileDescriptor unused = DescriptorProtos.descriptor = fileDescriptor;
                Descriptors.Descriptor unused2 = DescriptorProtos.internal_static_google_protobuf_FileDescriptorSet_descriptor = DescriptorProtos.getDescriptor().getMessageTypes().get(0);
                GeneratedMessage.FieldAccessorTable unused3 = DescriptorProtos.f74x15a6a952 = new GeneratedMessage.FieldAccessorTable(DescriptorProtos.internal_static_google_protobuf_FileDescriptorSet_descriptor, new String[]{"File"}, FileDescriptorSet.class, FileDescriptorSet.Builder.class);
                Descriptors.Descriptor unused4 = DescriptorProtos.internal_static_google_protobuf_FileDescriptorProto_descriptor = DescriptorProtos.getDescriptor().getMessageTypes().get(1);
                GeneratedMessage.FieldAccessorTable unused5 = DescriptorProtos.f73x4b52780c = new GeneratedMessage.FieldAccessorTable(DescriptorProtos.internal_static_google_protobuf_FileDescriptorProto_descriptor, new String[]{"Name", "Package", "Dependency", "MessageType", "EnumType", "Service", "Extension", "Options"}, FileDescriptorProto.class, FileDescriptorProto.Builder.class);
                Descriptors.Descriptor unused6 = DescriptorProtos.internal_static_google_protobuf_DescriptorProto_descriptor = DescriptorProtos.getDescriptor().getMessageTypes().get(2);
                GeneratedMessage.FieldAccessorTable unused7 = DescriptorProtos.f67x907d0bf0 = new GeneratedMessage.FieldAccessorTable(DescriptorProtos.internal_static_google_protobuf_DescriptorProto_descriptor, new String[]{"Name", "Field", "Extension", "NestedType", "EnumType", "ExtensionRange", "Options"}, DescriptorProto.class, DescriptorProto.Builder.class);
                Descriptors.Descriptor unused8 = DescriptorProtos.f65x1458f8d = DescriptorProtos.internal_static_google_protobuf_DescriptorProto_descriptor.getNestedTypes().get(0);
                GeneratedMessage.FieldAccessorTable unused9 = DescriptorProtos.f66xf366d90b = new GeneratedMessage.FieldAccessorTable(DescriptorProtos.f65x1458f8d, new String[]{"Start", "End"}, DescriptorProto.ExtensionRange.class, DescriptorProto.ExtensionRange.Builder.class);
                Descriptors.Descriptor unused10 = DescriptorProtos.internal_static_google_protobuf_FieldDescriptorProto_descriptor = DescriptorProtos.getDescriptor().getMessageTypes().get(3);
                GeneratedMessage.FieldAccessorTable unused11 = DescriptorProtos.f72x4734b330 = new GeneratedMessage.FieldAccessorTable(DescriptorProtos.internal_static_google_protobuf_FieldDescriptorProto_descriptor, new String[]{"Name", "Number", "Label", "Type", "TypeName", "Extendee", "DefaultValue", "Options"}, FieldDescriptorProto.class, FieldDescriptorProto.Builder.class);
                Descriptors.Descriptor unused12 = DescriptorProtos.internal_static_google_protobuf_EnumDescriptorProto_descriptor = DescriptorProtos.getDescriptor().getMessageTypes().get(4);
                GeneratedMessage.FieldAccessorTable unused13 = DescriptorProtos.f68x9945f651 = new GeneratedMessage.FieldAccessorTable(DescriptorProtos.internal_static_google_protobuf_EnumDescriptorProto_descriptor, new String[]{"Name", "Value", "Options"}, EnumDescriptorProto.class, EnumDescriptorProto.Builder.class);
                Descriptors.Descriptor unused14 = DescriptorProtos.f69xf18031a8 = DescriptorProtos.getDescriptor().getMessageTypes().get(5);
                GeneratedMessage.FieldAccessorTable unused15 = DescriptorProtos.f70xfb173026 = new GeneratedMessage.FieldAccessorTable(DescriptorProtos.f69xf18031a8, new String[]{"Name", "Number", "Options"}, EnumValueDescriptorProto.class, EnumValueDescriptorProto.Builder.class);
                Descriptors.Descriptor unused16 = DescriptorProtos.f77x158c73ed = DescriptorProtos.getDescriptor().getMessageTypes().get(6);
                GeneratedMessage.FieldAccessorTable unused17 = DescriptorProtos.f78xee335d6b = new GeneratedMessage.FieldAccessorTable(DescriptorProtos.f77x158c73ed, new String[]{"Name", "Method", "Options"}, ServiceDescriptorProto.class, ServiceDescriptorProto.Builder.class);
                Descriptors.Descriptor unused18 = DescriptorProtos.internal_static_google_protobuf_MethodDescriptorProto_descriptor = DescriptorProtos.getDescriptor().getMessageTypes().get(7);
                GeneratedMessage.FieldAccessorTable unused19 = DescriptorProtos.f76xc5331ef1 = new GeneratedMessage.FieldAccessorTable(DescriptorProtos.internal_static_google_protobuf_MethodDescriptorProto_descriptor, new String[]{"Name", "InputType", "OutputType", "Options"}, MethodDescriptorProto.class, MethodDescriptorProto.Builder.class);
                Descriptors.Descriptor unused20 = DescriptorProtos.internal_static_google_protobuf_FileOptions_descriptor = DescriptorProtos.getDescriptor().getMessageTypes().get(8);
                GeneratedMessage.FieldAccessorTable unused21 = DescriptorProtos.internal_static_google_protobuf_FileOptions_fieldAccessorTable = new GeneratedMessage.FieldAccessorTable(DescriptorProtos.internal_static_google_protobuf_FileOptions_descriptor, new String[]{"JavaPackage", "JavaOuterClassname", "JavaMultipleFiles", "OptimizeFor", "CcGenericServices", "JavaGenericServices", "PyGenericServices", "UninterpretedOption"}, FileOptions.class, FileOptions.Builder.class);
                Descriptors.Descriptor unused22 = DescriptorProtos.internal_static_google_protobuf_MessageOptions_descriptor = DescriptorProtos.getDescriptor().getMessageTypes().get(9);
                GeneratedMessage.FieldAccessorTable unused23 = DescriptorProtos.f75x9c0b3d38 = new GeneratedMessage.FieldAccessorTable(DescriptorProtos.internal_static_google_protobuf_MessageOptions_descriptor, new String[]{"MessageSetWireFormat", "NoStandardDescriptorAccessor", "UninterpretedOption"}, MessageOptions.class, MessageOptions.Builder.class);
                Descriptors.Descriptor unused24 = DescriptorProtos.internal_static_google_protobuf_FieldOptions_descriptor = DescriptorProtos.getDescriptor().getMessageTypes().get(10);
                GeneratedMessage.FieldAccessorTable unused25 = DescriptorProtos.internal_static_google_protobuf_FieldOptions_fieldAccessorTable = new GeneratedMessage.FieldAccessorTable(DescriptorProtos.internal_static_google_protobuf_FieldOptions_descriptor, new String[]{"Ctype", "Packed", "Deprecated", "ExperimentalMapKey", "UninterpretedOption"}, FieldOptions.class, FieldOptions.Builder.class);
                Descriptors.Descriptor unused26 = DescriptorProtos.internal_static_google_protobuf_EnumOptions_descriptor = DescriptorProtos.getDescriptor().getMessageTypes().get(11);
                GeneratedMessage.FieldAccessorTable unused27 = DescriptorProtos.internal_static_google_protobuf_EnumOptions_fieldAccessorTable = new GeneratedMessage.FieldAccessorTable(DescriptorProtos.internal_static_google_protobuf_EnumOptions_descriptor, new String[]{"UninterpretedOption"}, EnumOptions.class, EnumOptions.Builder.class);
                Descriptors.Descriptor unused28 = DescriptorProtos.internal_static_google_protobuf_EnumValueOptions_descriptor = DescriptorProtos.getDescriptor().getMessageTypes().get(12);
                GeneratedMessage.FieldAccessorTable unused29 = DescriptorProtos.f71xdf65a421 = new GeneratedMessage.FieldAccessorTable(DescriptorProtos.internal_static_google_protobuf_EnumValueOptions_descriptor, new String[]{"UninterpretedOption"}, EnumValueOptions.class, EnumValueOptions.Builder.class);
                Descriptors.Descriptor unused30 = DescriptorProtos.internal_static_google_protobuf_ServiceOptions_descriptor = DescriptorProtos.getDescriptor().getMessageTypes().get(13);
                GeneratedMessage.FieldAccessorTable unused31 = DescriptorProtos.f79x371e666 = new GeneratedMessage.FieldAccessorTable(DescriptorProtos.internal_static_google_protobuf_ServiceOptions_descriptor, new String[]{"UninterpretedOption"}, ServiceOptions.class, ServiceOptions.Builder.class);
                Descriptors.Descriptor unused32 = DescriptorProtos.internal_static_google_protobuf_MethodOptions_descriptor = DescriptorProtos.getDescriptor().getMessageTypes().get(14);
                GeneratedMessage.FieldAccessorTable unused33 = DescriptorProtos.internal_static_google_protobuf_MethodOptions_fieldAccessorTable = new GeneratedMessage.FieldAccessorTable(DescriptorProtos.internal_static_google_protobuf_MethodOptions_descriptor, new String[]{"UninterpretedOption"}, MethodOptions.class, MethodOptions.Builder.class);
                Descriptors.Descriptor unused34 = DescriptorProtos.internal_static_google_protobuf_UninterpretedOption_descriptor = DescriptorProtos.getDescriptor().getMessageTypes().get(15);
                GeneratedMessage.FieldAccessorTable unused35 = DescriptorProtos.f82x2101041 = new GeneratedMessage.FieldAccessorTable(DescriptorProtos.internal_static_google_protobuf_UninterpretedOption_descriptor, new String[]{"Name", "IdentifierValue", "PositiveIntValue", "NegativeIntValue", "DoubleValue", "StringValue"}, UninterpretedOption.class, UninterpretedOption.Builder.class);
                Descriptors.Descriptor unused36 = DescriptorProtos.f80xb111d23c = DescriptorProtos.internal_static_google_protobuf_UninterpretedOption_descriptor.getNestedTypes().get(0);
                GeneratedMessage.FieldAccessorTable unused37 = DescriptorProtos.f81x1698fcba = new GeneratedMessage.FieldAccessorTable(DescriptorProtos.f80xb111d23c, new String[]{"NamePart", "IsExtension"}, UninterpretedOption.NamePart.class, UninterpretedOption.NamePart.Builder.class);
                return null;
            }
        });
    }
}
