.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;
.source "SimpleOutputBuffer.java"


# instance fields
.field public data:Ljava/nio/ByteBuffer;

.field private final owner:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<",
            "*",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<",
            "*",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;",
            "*>;)V"
        }
    .end annotation

    .line 31
    .local p1, "owner":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<*Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;*>;"
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;-><init>()V

    .line 32
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;->owner:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    .line 33
    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 54
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;->clear()V

    .line 55
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;->data:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_0

    .line 56
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 58
    :cond_0
    return-void
.end method

.method public init(JI)Ljava/nio/ByteBuffer;
    .locals 2
    .param p1, "timeUs"    # J
    .param p3, "size"    # I

    .line 43
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;->timeUs:J

    .line 44
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;->data:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    if-ge v0, p3, :cond_1

    .line 45
    :cond_0
    invoke-static {p3}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;->data:Ljava/nio/ByteBuffer;

    .line 47
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;->data:Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 48
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p3}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 49
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;->data:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public release()V
    .locals 1

    .line 62
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleOutputBuffer;->owner:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;

    invoke-virtual {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->releaseOutputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;)V

    .line 63
    return-void
.end method
