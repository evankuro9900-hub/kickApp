.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;
.super Ljava/lang/Object;
.source "SonicAudioProcessor.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;


# static fields
.field private static final CLOSE_THRESHOLD:F = 0.01f

.field public static final MAXIMUM_PITCH:F = 8.0f

.field public static final MAXIMUM_SPEED:F = 8.0f

.field public static final MINIMUM_PITCH:F = 0.1f

.field public static final MINIMUM_SPEED:F = 0.1f

.field private static final MIN_BYTES_FOR_SPEEDUP_CALCULATION:I = 0x400

.field public static final SAMPLE_RATE_NO_CHANGE:I = -0x1


# instance fields
.field private buffer:Ljava/nio/ByteBuffer;

.field private inputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

.field private inputBytes:J

.field private inputEnded:Z

.field private outputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

.field private outputBuffer:Ljava/nio/ByteBuffer;

.field private outputBytes:J

.field private pendingInputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

.field private pendingOutputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

.field private pendingOutputSampleRate:I

.field private pendingSonicRecreation:Z

.field private pitch:F

.field private shortBuffer:Ljava/nio/ShortBuffer;

.field private sonic:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Sonic;

.field private speed:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->speed:F

    .line 87
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pitch:F

    .line 88
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->NOT_SET:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingInputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    .line 89
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->NOT_SET:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingOutputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    .line 90
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->NOT_SET:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->inputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    .line 91
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->NOT_SET:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->outputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    .line 92
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->EMPTY_BUFFER:Ljava/nio/ByteBuffer;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->buffer:Ljava/nio/ByteBuffer;

    .line 93
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->shortBuffer:Ljava/nio/ShortBuffer;

    .line 94
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->EMPTY_BUFFER:Ljava/nio/ByteBuffer;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->outputBuffer:Ljava/nio/ByteBuffer;

    .line 95
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingOutputSampleRate:I

    .line 96
    return-void
.end method


# virtual methods
.method public configure(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;
    .locals 4
    .param p1, "inputAudioFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$UnhandledAudioFormatException;
        }
    .end annotation

    .line 167
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->encoding:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 171
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingOutputSampleRate:I

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    .line 172
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->sampleRate:I

    goto :goto_0

    .line 173
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingOutputSampleRate:I

    :goto_0
    nop

    .line 174
    .local v0, "outputSampleRateHz":I
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingInputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    .line 175
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    iget v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->channelCount:I

    invoke-direct {v2, v0, v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;-><init>(III)V

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingOutputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    .line 177
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingSonicRecreation:Z

    .line 178
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingOutputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    return-object v1

    .line 168
    .end local v0    # "outputSampleRateHz":I
    :cond_1
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$UnhandledAudioFormatException;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$UnhandledAudioFormatException;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;)V

    throw v0
.end method

.method public flush()V
    .locals 7

    .line 237
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->isActive()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 238
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingInputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->inputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    .line 239
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingOutputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->outputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    .line 240
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingSonicRecreation:Z

    if-eqz v0, :cond_0

    .line 241
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Sonic;

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->inputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->sampleRate:I

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->inputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->channelCount:I

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->speed:F

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pitch:F

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->outputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    iget v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->sampleRate:I

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Sonic;-><init>(IIFFI)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->sonic:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Sonic;

    goto :goto_0

    .line 248
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->sonic:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Sonic;

    if-eqz v0, :cond_1

    .line 249
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->sonic:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Sonic;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Sonic;->flush()V

    .line 252
    :cond_1
    :goto_0
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->EMPTY_BUFFER:Ljava/nio/ByteBuffer;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->outputBuffer:Ljava/nio/ByteBuffer;

    .line 253
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->inputBytes:J

    .line 254
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->outputBytes:J

    .line 255
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->inputEnded:Z

    .line 256
    return-void
.end method

.method public getOutput()Ljava/nio/ByteBuffer;
    .locals 2

    .line 225
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->outputBuffer:Ljava/nio/ByteBuffer;

    .line 226
    .local v0, "outputBuffer":Ljava/nio/ByteBuffer;
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->EMPTY_BUFFER:Ljava/nio/ByteBuffer;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->outputBuffer:Ljava/nio/ByteBuffer;

    .line 227
    return-object v0
.end method

.method public isActive()Z
    .locals 3

    .line 183
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingOutputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->sampleRate:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->speed:F

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    .line 184
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v2

    if-gez v0, :cond_0

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pitch:F

    sub-float/2addr v0, v1

    .line 185
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v2

    if-gez v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingOutputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->sampleRate:I

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingInputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->sampleRate:I

    if-eq v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 183
    :goto_0
    return v0
.end method

.method public isEnded()Z
    .locals 1

    .line 232
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->inputEnded:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->sonic:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Sonic;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->sonic:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Sonic;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Sonic;->getOutputSize()I

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public queueEndOfStream()V
    .locals 1

    .line 217
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->sonic:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Sonic;

    if-eqz v0, :cond_0

    .line 218
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->sonic:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Sonic;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Sonic;->queueEndOfStream()V

    .line 220
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->inputEnded:Z

    .line 221
    return-void
.end method

.method public queueInput(Ljava/nio/ByteBuffer;)V
    .locals 7
    .param p1, "inputBuffer"    # Ljava/nio/ByteBuffer;

    .line 191
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->sonic:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Sonic;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Sonic;

    .line 192
    .local v0, "sonic":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Sonic;
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 193
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v1

    .line 194
    .local v1, "shortBuffer":Ljava/nio/ShortBuffer;
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    .line 195
    .local v2, "inputSize":I
    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->inputBytes:J

    int-to-long v5, v2

    add-long/2addr v3, v5

    iput-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->inputBytes:J

    .line 196
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Sonic;->queueInput(Ljava/nio/ShortBuffer;)V

    .line 197
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    add-int/2addr v3, v2

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 199
    .end local v1    # "shortBuffer":Ljava/nio/ShortBuffer;
    .end local v2    # "inputSize":I
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Sonic;->getOutputSize()I

    move-result v1

    .line 200
    .local v1, "outputSize":I
    if-lez v1, :cond_2

    .line 201
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    if-ge v2, v1, :cond_1

    .line 202
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->buffer:Ljava/nio/ByteBuffer;

    .line 203
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->shortBuffer:Ljava/nio/ShortBuffer;

    goto :goto_0

    .line 205
    :cond_1
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 206
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->shortBuffer:Ljava/nio/ShortBuffer;

    invoke-virtual {v2}, Ljava/nio/ShortBuffer;->clear()Ljava/nio/Buffer;

    .line 208
    :goto_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->shortBuffer:Ljava/nio/ShortBuffer;

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Sonic;->getOutput(Ljava/nio/ShortBuffer;)V

    .line 209
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->outputBytes:J

    int-to-long v4, v1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->outputBytes:J

    .line 210
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 211
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->buffer:Ljava/nio/ByteBuffer;

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->outputBuffer:Ljava/nio/ByteBuffer;

    .line 213
    :cond_2
    return-void
.end method

.method public reset()V
    .locals 3

    .line 260
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->speed:F

    .line 261
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pitch:F

    .line 262
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->NOT_SET:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingInputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    .line 263
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->NOT_SET:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingOutputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    .line 264
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->NOT_SET:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->inputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    .line 265
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->NOT_SET:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->outputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    .line 266
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->EMPTY_BUFFER:Ljava/nio/ByteBuffer;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->buffer:Ljava/nio/ByteBuffer;

    .line 267
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->shortBuffer:Ljava/nio/ShortBuffer;

    .line 268
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->EMPTY_BUFFER:Ljava/nio/ByteBuffer;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->outputBuffer:Ljava/nio/ByteBuffer;

    .line 269
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingOutputSampleRate:I

    .line 270
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingSonicRecreation:Z

    .line 271
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->sonic:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/Sonic;

    .line 272
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->inputBytes:J

    .line 273
    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->outputBytes:J

    .line 274
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->inputEnded:Z

    .line 275
    return-void
.end method

.method public scaleDurationForSpeedup(J)J
    .locals 8
    .param p1, "duration"    # J

    .line 153
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->outputBytes:J

    const-wide/16 v2, 0x400

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1

    .line 154
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->outputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->sampleRate:I

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->inputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->sampleRate:I

    .line 156
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->inputBytes:J

    .line 154
    if-ne v0, v1, :cond_0

    .line 155
    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->outputBytes:J

    move-wide v2, p1

    .end local p1    # "duration":J
    .local v2, "duration":J
    invoke-static/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide p1

    move-wide v0, v2

    .end local v2    # "duration":J
    .local v0, "duration":J
    goto :goto_0

    .line 156
    .end local v0    # "duration":J
    .restart local p1    # "duration":J
    :cond_0
    move-wide v0, p1

    .end local p1    # "duration":J
    .restart local v0    # "duration":J
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->outputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    iget p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->sampleRate:I

    int-to-long p1, p1

    mul-long v2, v4, p1

    iget-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->outputBytes:J

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->inputAudioFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;

    iget v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor$AudioFormat;->sampleRate:I

    int-to-long v4, v4

    mul-long/2addr v4, p1

    invoke-static/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide p1

    .line 154
    :goto_0
    return-wide p1

    .line 161
    .end local v0    # "duration":J
    .restart local p1    # "duration":J
    :cond_1
    move-wide v0, p1

    .end local p1    # "duration":J
    .restart local v0    # "duration":J
    iget p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->speed:F

    float-to-double p1, p1

    long-to-double v2, v0

    mul-double/2addr p1, v2

    double-to-long p1, p1

    return-wide p1
.end method

.method public setOutputSampleRateHz(I)V
    .locals 0
    .param p1, "sampleRateHz"    # I

    .line 141
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingOutputSampleRate:I

    .line 142
    return-void
.end method

.method public setPitch(F)F
    .locals 2
    .param p1, "pitch"    # F

    .line 124
    const v0, 0x3dcccccd    # 0.1f

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(FFF)F

    move-result p1

    .line 125
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pitch:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_0

    .line 126
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pitch:F

    .line 127
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingSonicRecreation:Z

    .line 129
    :cond_0
    return p1
.end method

.method public setSpeed(F)F
    .locals 2
    .param p1, "speed"    # F

    .line 107
    const v0, 0x3dcccccd    # 0.1f

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(FFF)F

    move-result p1

    .line 108
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->speed:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_0

    .line 109
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->speed:F

    .line 110
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/SonicAudioProcessor;->pendingSonicRecreation:Z

    .line 112
    :cond_0
    return p1
.end method
