.class public abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;
.super Ljava/lang/Object;
.source "SimpleDecoder.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/Decoder;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<I:",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;",
        "O:",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;",
        "E:",
        "Ljava/lang/Exception;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/Decoder<",
        "TI;TO;TE;>;"
    }
.end annotation


# instance fields
.field private availableInputBufferCount:I

.field private final availableInputBuffers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TI;"
        }
    .end annotation
.end field

.field private availableOutputBufferCount:I

.field private final availableOutputBuffers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TO;"
        }
    .end annotation
.end field

.field private final decodeThread:Ljava/lang/Thread;

.field private dequeuedInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TI;"
        }
    .end annotation
.end field

.field private exception:Ljava/lang/Exception;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TE;"
        }
    .end annotation
.end field

.field private flushed:Z

.field private final lock:Ljava/lang/Object;

.field private final queuedInputBuffers:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "TI;>;"
        }
    .end annotation
.end field

.field private final queuedOutputBuffers:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "TO;>;"
        }
    .end annotation
.end field

.field private released:Z

.field private skippedOutputBufferCount:I


# direct methods
.method protected constructor <init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TI;[TO;)V"
        }
    .end annotation

    .line 51
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<TI;TO;TE;>;"
    .local p1, "inputBuffers":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;, "[TI;"
    .local p2, "outputBuffers":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;, "[TO;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->lock:Ljava/lang/Object;

    .line 53
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->queuedInputBuffers:Ljava/util/ArrayDeque;

    .line 54
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->queuedOutputBuffers:Ljava/util/ArrayDeque;

    .line 55
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableInputBuffers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    .line 56
    array-length v0, p1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableInputBufferCount:I

    .line 57
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableInputBufferCount:I

    if-ge v0, v1, :cond_0

    .line 58
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableInputBuffers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->createInputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    move-result-object v2

    aput-object v2, v1, v0

    .line 57
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 60
    .end local v0    # "i":I
    :cond_0
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableOutputBuffers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;

    .line 61
    array-length v0, p2

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableOutputBufferCount:I

    .line 62
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_1
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableOutputBufferCount:I

    if-ge v0, v1, :cond_1

    .line 63
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableOutputBuffers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->createOutputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;

    move-result-object v2

    aput-object v2, v1, v0

    .line 62
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 65
    .end local v0    # "i":I
    :cond_1
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder$1;

    invoke-direct {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder$1;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->decodeThread:Ljava/lang/Thread;

    .line 71
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->decodeThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 72
    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    .line 26
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->run()V

    return-void
.end method

.method private canDecodeBuffer()Z
    .locals 1

    .line 269
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<TI;TO;TE;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->queuedInputBuffers:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableOutputBufferCount:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private decode()Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 210
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<TI;TO;TE;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 211
    :goto_0
    :try_start_0
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->released:Z

    if-nez v1, :cond_0

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->canDecodeBuffer()Z

    move-result v1

    if-nez v1, :cond_0

    .line 212
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->lock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V

    goto :goto_0

    .line 214
    :cond_0
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->released:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 215
    monitor-exit v0

    return v2

    .line 217
    :cond_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->queuedInputBuffers:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    .line 218
    .local v1, "inputBuffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;, "TI;"
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableOutputBuffers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableOutputBufferCount:I

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    iput v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableOutputBufferCount:I

    aget-object v3, v3, v4

    .line 219
    .local v3, "outputBuffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;, "TO;"
    iget-boolean v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->flushed:Z

    .line 220
    .local v4, "resetDecoder":Z
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->flushed:Z

    .line 221
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 223
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 224
    const/4 v0, 0x4

    invoke-virtual {v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;->addFlag(I)V

    goto :goto_3

    .line 226
    :cond_2
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->isDecodeOnly()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 227
    const/high16 v0, -0x80000000

    invoke-virtual {v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;->addFlag(I)V

    .line 231
    :cond_3
    :try_start_1
    invoke-virtual {p0, v1, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->decode(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;Z)Ljava/lang/Exception;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_0

    .line 241
    .local v0, "exception":Ljava/lang/Exception;, "TE;"
    :goto_1
    goto :goto_2

    .line 236
    .end local v0    # "exception":Ljava/lang/Exception;, "TE;"
    :catch_0
    move-exception v0

    .line 240
    .local v0, "e":Ljava/lang/OutOfMemoryError;
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->createUnexpectedDecodeException(Ljava/lang/Throwable;)Ljava/lang/Exception;

    move-result-object v6

    move-object v0, v6

    .local v6, "exception":Ljava/lang/Exception;, "TE;"
    goto :goto_2

    .line 232
    .end local v0    # "e":Ljava/lang/OutOfMemoryError;
    .end local v6    # "exception":Ljava/lang/Exception;, "TE;"
    :catch_1
    move-exception v0

    .line 235
    .local v0, "e":Ljava/lang/RuntimeException;
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->createUnexpectedDecodeException(Ljava/lang/Throwable;)Ljava/lang/Exception;

    move-result-object v0

    .local v0, "exception":Ljava/lang/Exception;, "TE;"
    goto :goto_1

    .line 242
    :goto_2
    if-eqz v0, :cond_4

    .line 243
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->lock:Ljava/lang/Object;

    monitor-enter v6

    .line 244
    :try_start_2
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->exception:Ljava/lang/Exception;

    .line 245
    monitor-exit v6

    .line 246
    return v2

    .line 245
    :catchall_0
    move-exception v2

    monitor-exit v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v2

    .line 250
    .end local v0    # "exception":Ljava/lang/Exception;, "TE;"
    :cond_4
    :goto_3
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->lock:Ljava/lang/Object;

    monitor-enter v6

    .line 251
    :try_start_3
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->flushed:Z

    if-eqz v0, :cond_5

    .line 252
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;->release()V

    goto :goto_4

    .line 253
    :cond_5
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;->isDecodeOnly()Z

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 257
    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->skippedOutputBufferCount:I

    .line 253
    if-eqz v0, :cond_6

    .line 254
    add-int/2addr v7, v5

    :try_start_4
    iput v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->skippedOutputBufferCount:I

    .line 255
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;->release()V

    goto :goto_4

    .line 257
    :cond_6
    iput v7, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;->skippedOutputBufferCount:I

    .line 258
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->skippedOutputBufferCount:I

    .line 259
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->queuedOutputBuffers:Ljava/util/ArrayDeque;

    invoke-virtual {v0, v3}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 262
    :goto_4
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->releaseInputBufferInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V

    .line 263
    monitor-exit v6

    .line 265
    return v5

    .line 263
    :catchall_1
    move-exception v0

    monitor-exit v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0

    .line 221
    .end local v1    # "inputBuffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;, "TI;"
    .end local v3    # "outputBuffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;, "TO;"
    .end local v4    # "resetDecoder":Z
    :catchall_2
    move-exception v1

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw v1
.end method

.method private maybeNotifyDecodeLoop()V
    .locals 1

    .line 188
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<TI;TO;TE;>;"
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->canDecodeBuffer()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 189
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->lock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    .line 191
    :cond_0
    return-void
.end method

.method private maybeThrowException()V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V^TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 176
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<TI;TO;TE;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->exception:Ljava/lang/Exception;

    if-nez v0, :cond_0

    .line 179
    return-void

    .line 177
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->exception:Ljava/lang/Exception;

    throw v0
.end method

.method private releaseInputBufferInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TI;)V"
        }
    .end annotation

    .line 273
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<TI;TO;TE;>;"
    .local p1, "inputBuffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;, "TI;"
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->clear()V

    .line 274
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableInputBuffers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableInputBufferCount:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableInputBufferCount:I

    aput-object p1, v0, v1

    .line 275
    return-void
.end method

.method private releaseOutputBufferInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TO;)V"
        }
    .end annotation

    .line 278
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<TI;TO;TE;>;"
    .local p1, "outputBuffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;, "TO;"
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;->clear()V

    .line 279
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableOutputBuffers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableOutputBufferCount:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableOutputBufferCount:I

    aput-object p1, v0, v1

    .line 280
    return-void
.end method

.method private run()V
    .locals 2

    .line 195
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<TI;TO;TE;>;"
    :goto_0
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->decode()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 201
    :cond_0
    nop

    .line 202
    return-void

    .line 198
    :catch_0
    move-exception v0

    .line 200
    .local v0, "e":Ljava/lang/InterruptedException;
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method protected abstract createInputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TI;"
        }
    .end annotation
.end method

.method protected abstract createOutputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TO;"
        }
    .end annotation
.end method

.method protected abstract createUnexpectedDecodeException(Ljava/lang/Throwable;)Ljava/lang/Exception;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            ")TE;"
        }
    .end annotation
.end method

.method protected abstract decode(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;Z)Ljava/lang/Exception;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TI;TO;Z)TE;"
        }
    .end annotation
.end method

.method public bridge synthetic dequeueInputBuffer()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 25
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<TI;TO;TE;>;"
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->dequeueInputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    move-result-object v0

    return-object v0
.end method

.method public final dequeueInputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TI;^TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 92
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<TI;TO;TE;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 93
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->maybeThrowException()V

    .line 94
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->dequeuedInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    const/4 v2, 0x1

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 95
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableInputBufferCount:I

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    .line 96
    :cond_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableInputBuffers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableInputBufferCount:I

    sub-int/2addr v3, v2

    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableInputBufferCount:I

    aget-object v1, v1, v3

    :goto_1
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->dequeuedInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    .line 97
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->dequeuedInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    monitor-exit v0

    return-object v1

    .line 98
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public bridge synthetic dequeueOutputBuffer()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 25
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<TI;TO;TE;>;"
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->dequeueOutputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;

    move-result-object v0

    return-object v0
.end method

.method public final dequeueOutputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TO;^TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 115
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<TI;TO;TE;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 116
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->maybeThrowException()V

    .line 117
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->queuedOutputBuffers:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 118
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    .line 120
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->queuedOutputBuffers:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;

    monitor-exit v0

    return-object v1

    .line 121
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final flush()V
    .locals 3

    .line 139
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<TI;TO;TE;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 140
    const/4 v1, 0x1

    :try_start_0
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->flushed:Z

    .line 141
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->skippedOutputBufferCount:I

    .line 142
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->dequeuedInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 143
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->dequeuedInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->releaseInputBufferInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V

    .line 144
    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->dequeuedInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    .line 146
    :cond_0
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->queuedInputBuffers:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 147
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->queuedInputBuffers:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->releaseInputBufferInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V

    goto :goto_0

    .line 149
    :cond_1
    :goto_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->queuedOutputBuffers:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 150
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->queuedOutputBuffers:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;->release()V

    goto :goto_1

    .line 152
    :cond_2
    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->exception:Ljava/lang/Exception;

    .line 153
    monitor-exit v0

    .line 154
    return-void

    .line 153
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public bridge synthetic queueInputBuffer(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 25
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<TI;TO;TE;>;"
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->queueInputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V

    return-void
.end method

.method public final queueInputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TI;)V^TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 103
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<TI;TO;TE;>;"
    .local p1, "inputBuffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;, "TI;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 104
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->maybeThrowException()V

    .line 105
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->dequeuedInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    if-ne p1, v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 106
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->queuedInputBuffers:Ljava/util/ArrayDeque;

    invoke-virtual {v1, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 107
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->maybeNotifyDecodeLoop()V

    .line 108
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->dequeuedInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    .line 109
    monitor-exit v0

    .line 110
    return-void

    .line 109
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public release()V
    .locals 2

    .line 159
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<TI;TO;TE;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 160
    const/4 v1, 0x1

    :try_start_0
    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->released:Z

    .line 161
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->lock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 162
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 164
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->decodeThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 167
    goto :goto_0

    .line 165
    :catch_0
    move-exception v0

    .line 166
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 168
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_0
    return-void

    .line 162
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method protected releaseOutputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TO;)V"
        }
    .end annotation

    .line 131
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<TI;TO;TE;>;"
    .local p1, "outputBuffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;, "TO;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 132
    :try_start_0
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->releaseOutputBufferInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;)V

    .line 133
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->maybeNotifyDecodeLoop()V

    .line 134
    monitor-exit v0

    .line 135
    return-void

    .line 134
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method protected final setInitialInputBufferSize(I)V
    .locals 4
    .param p1, "size"    # I

    .line 83
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<TI;TO;TE;>;"
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableInputBufferCount:I

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableInputBuffers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    array-length v1, v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 84
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->availableInputBuffers:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;

    array-length v1, v0

    :goto_1
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 85
    .local v3, "inputBuffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;, "TI;"
    invoke-virtual {v3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;->ensureSpaceForWrite(I)V

    .line 84
    .end local v3    # "inputBuffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;, "TI;"
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 87
    :cond_1
    return-void
.end method
