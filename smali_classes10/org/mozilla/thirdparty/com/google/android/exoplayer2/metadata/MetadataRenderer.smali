.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;
.source "MetadataRenderer.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# static fields
.field private static final MAX_PENDING_METADATA_COUNT:I = 0x5

.field private static final MSG_INVOKE_RENDERER:I


# instance fields
.field private final buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;

.field private decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoder;

.field private final decoderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoderFactory;

.field private inputStreamEnded:Z

.field private final output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;

.field private final outputHandler:Landroid/os/Handler;

.field private final pendingMetadata:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

.field private pendingMetadataCount:I

.field private pendingMetadataIndex:I

.field private final pendingMetadataTimestamps:[J

.field private subsampleOffsetUs:J


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;Landroid/os/Looper;)V
    .locals 1
    .param p1, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;
    .param p2, "outputLooper"    # Landroid/os/Looper;

    .line 70
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoderFactory;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoderFactory;

    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;Landroid/os/Looper;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoderFactory;)V

    .line 71
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;Landroid/os/Looper;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoderFactory;)V
    .locals 2
    .param p1, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;
    .param p2, "outputLooper"    # Landroid/os/Looper;
    .param p3, "decoderFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoderFactory;

    .line 84
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;-><init>(I)V

    .line 85
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;

    .line 86
    nop

    .line 87
    if-nez p2, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p2, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->createHandler(Landroid/os/Looper;Landroid/os/Handler$Callback;)Landroid/os/Handler;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->outputHandler:Landroid/os/Handler;

    .line 88
    invoke-static {p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoderFactory;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->decoderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoderFactory;

    .line 89
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;

    .line 90
    const/4 v0, 0x5

    new-array v1, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadata:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 91
    new-array v0, v0, [J

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadataTimestamps:[J

    .line 92
    return-void
.end method

.method private decodeWrappedMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/util/List;)V
    .locals 6
    .param p1, "metadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;",
            ">;)V"
        }
    .end annotation

    .line 166
    .local p2, "decodedEntries":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->length()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 167
    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    move-result-object v1

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;->getWrappedMetadataFormat()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v1

    .line 168
    .local v1, "wrappedMetadataFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    if-eqz v1, :cond_1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->decoderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoderFactory;

    invoke-interface {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoderFactory;->supportsFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 169
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->decoderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoderFactory;

    .line 170
    invoke-interface {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoderFactory;->createDecoder(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoder;

    move-result-object v2

    .line 172
    .local v2, "wrappedMetadataDecoder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoder;
    nop

    .line 173
    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    move-result-object v3

    invoke-interface {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;->getWrappedMetadataBytes()[B

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 174
    .local v3, "wrappedMetadataBytes":[B
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->clear()V

    .line 175
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;

    array-length v5, v3

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->ensureSpaceForWrite(I)V

    .line 176
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/nio/ByteBuffer;

    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 177
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->flip()V

    .line 178
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;

    invoke-interface {v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoder;->decode(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v4

    .line 179
    .local v4, "innerMetadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    if-eqz v4, :cond_0

    .line 181
    invoke-direct {p0, v4, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->decodeWrappedMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/util/List;)V

    .line 183
    .end local v2    # "wrappedMetadataDecoder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoder;
    .end local v3    # "wrappedMetadataBytes":[B
    .end local v4    # "innerMetadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    :cond_0
    goto :goto_1

    .line 185
    :cond_1
    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 166
    .end local v1    # "wrappedMetadataFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 188
    .end local v0    # "i":I
    :cond_2
    return-void
.end method

.method private flushPendingMetadata()V
    .locals 2

    .line 215
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadata:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 216
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadataIndex:I

    .line 217
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadataCount:I

    .line 218
    return-void
.end method

.method private invokeRenderer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)V
    .locals 2
    .param p1, "metadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 207
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->outputHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 208
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->outputHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_0

    .line 210
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->invokeRendererInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)V

    .line 212
    :goto_0
    return-void
.end method

.method private invokeRendererInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)V
    .locals 1
    .param p1, "metadata"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 233
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;->onMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)V

    .line 234
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 1
    .param p1, "msg"    # Landroid/os/Message;

    .line 222
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 228
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 224
    :pswitch_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->invokeRendererInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)V

    .line 225
    const/4 v0, 0x1

    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public isEnded()Z
    .locals 1

    .line 198
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->inputStreamEnded:Z

    return v0
.end method

.method public isReady()Z
    .locals 1

    .line 203
    const/4 v0, 0x1

    return v0
.end method

.method protected onDisabled()V
    .locals 1

    .line 192
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->flushPendingMetadata()V

    .line 193
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoder;

    .line 194
    return-void
.end method

.method protected onPositionReset(JZ)V
    .locals 1
    .param p1, "positionUs"    # J
    .param p3, "joining"    # Z

    .line 112
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->flushPendingMetadata()V

    .line 113
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->inputStreamEnded:Z

    .line 114
    return-void
.end method

.method protected onStreamChanged([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;J)V
    .locals 2
    .param p1, "formats"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p2, "offsetUs"    # J

    .line 107
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->decoderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoderFactory;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoderFactory;->createDecoder(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoder;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoder;

    .line 108
    return-void
.end method

.method public render(JJ)V
    .locals 11
    .param p1, "positionUs"    # J
    .param p3, "elapsedRealtimeUs"    # J

    .line 118
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->inputStreamEnded:Z

    const/4 v1, 0x5

    const/4 v2, 0x1

    if-nez v0, :cond_4

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadataCount:I

    if-ge v0, v1, :cond_4

    .line 119
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->clear()V

    .line 120
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->getFormatHolder()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    move-result-object v0

    .line 121
    .local v0, "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;

    const/4 v4, 0x0

    invoke-virtual {p0, v0, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->readSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I

    move-result v3

    .line 122
    .local v3, "result":I
    const/4 v4, -0x4

    if-ne v3, v4, :cond_3

    .line 123
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->isEndOfStream()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 124
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->inputStreamEnded:Z

    goto :goto_0

    .line 125
    :cond_0
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->isDecodeOnly()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    .line 130
    :cond_1
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;

    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->subsampleOffsetUs:J

    iput-wide v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->subsampleOffsetUs:J

    .line 131
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->flip()V

    .line 132
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoder;

    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoder;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;

    invoke-interface {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoder;->decode(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v4

    .line 133
    .local v4, "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    if-eqz v4, :cond_2

    .line 134
    new-instance v5, Ljava/util/ArrayList;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->length()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 135
    .local v5, "entries":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;>;"
    invoke-direct {p0, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->decodeWrappedMetadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;Ljava/util/List;)V

    .line 136
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    .line 137
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    invoke-direct {v6, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;-><init>(Ljava/util/List;)V

    .line 138
    .local v6, "expandedMetadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadataIndex:I

    iget v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadataCount:I

    add-int/2addr v7, v8

    rem-int/2addr v7, v1

    .line 140
    .local v7, "index":I
    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadata:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    aput-object v6, v8, v7

    .line 141
    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadataTimestamps:[J

    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;

    iget-wide v9, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataInputBuffer;->timeUs:J

    aput-wide v9, v8, v7

    .line 142
    iget v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadataCount:I

    add-int/2addr v8, v2

    iput v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadataCount:I

    .line 145
    .end local v4    # "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .end local v5    # "entries":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;>;"
    .end local v6    # "expandedMetadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .end local v7    # "index":I
    :cond_2
    goto :goto_0

    .line 146
    :cond_3
    const/4 v4, -0x5

    if-ne v3, v4, :cond_4

    .line 147
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-wide v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->subsampleOffsetUs:J

    .line 151
    .end local v0    # "formatHolder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;
    .end local v3    # "result":I
    :cond_4
    :goto_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadataCount:I

    if-lez v0, :cond_5

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadataTimestamps:[J

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadataIndex:I

    aget-wide v3, v0, v3

    cmp-long v0, v3, p1

    if-gtz v0, :cond_5

    .line 152
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadata:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadataIndex:I

    aget-object v0, v0, v3

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 153
    .local v0, "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->invokeRenderer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;)V

    .line 154
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadata:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadataIndex:I

    const/4 v5, 0x0

    aput-object v5, v3, v4

    .line 155
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadataIndex:I

    add-int/2addr v3, v2

    rem-int/2addr v3, v1

    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadataIndex:I

    .line 156
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadataCount:I

    sub-int/2addr v1, v2

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->pendingMetadataCount:I

    .line 158
    .end local v0    # "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    :cond_5
    return-void
.end method

.method public supportsFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .locals 2
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 97
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->decoderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoderFactory;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataDecoderFactory;->supportsFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 99
    const/4 v0, 0x0

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;->supportsFormatDrm(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    .line 98
    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(I)I

    move-result v0

    return v0

    .line 101
    :cond_1
    const/4 v0, 0x0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(I)I

    move-result v0

    return v0
.end method
