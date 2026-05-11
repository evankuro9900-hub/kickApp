.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;
.source "TextRenderer.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# static fields
.field private static final MSG_UPDATE_OUTPUT:I = 0x0

.field private static final REPLACEMENT_STATE_NONE:I = 0x0

.field private static final REPLACEMENT_STATE_SIGNAL_END_OF_STREAM:I = 0x1

.field private static final REPLACEMENT_STATE_WAIT_END_OF_STREAM:I = 0x2

.field private static final TAG:Ljava/lang/String; = "TextRenderer"


# instance fields
.field private decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;

.field private final decoderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderFactory;

.field private decoderReplacementState:I

.field private final formatHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

.field private inputStreamEnded:Z

.field private nextInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;

.field private nextSubtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

.field private nextSubtitleEventIndex:I

.field private final output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;

.field private final outputHandler:Landroid/os/Handler;

.field private outputStreamEnded:Z

.field private streamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private subtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;Landroid/os/Looper;)V
    .locals 1
    .param p1, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;
    .param p2, "outputLooper"    # Landroid/os/Looper;

    .line 101
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderFactory;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderFactory;

    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;Landroid/os/Looper;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderFactory;)V

    .line 102
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;Landroid/os/Looper;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderFactory;)V
    .locals 1
    .param p1, "output"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;
    .param p2, "outputLooper"    # Landroid/os/Looper;
    .param p3, "decoderFactory"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderFactory;

    .line 115
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/BaseRenderer;-><init>(I)V

    .line 116
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;

    .line 117
    nop

    .line 118
    if-nez p2, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p2, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->createHandler(Landroid/os/Looper;Landroid/os/Handler$Callback;)Landroid/os/Handler;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->outputHandler:Landroid/os/Handler;

    .line 119
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderFactory;

    .line 120
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->formatHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    .line 121
    return-void
.end method

.method private clearOutput()V
    .locals 1

    .line 311
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->updateOutput(Ljava/util/List;)V

    .line 312
    return-void
.end method

.method private getNextEventTime()J
    .locals 2

    .line 298
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextSubtitleEventIndex:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextSubtitleEventIndex:I

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->subtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->getEventTimeCount()I

    move-result v1

    if-lt v0, v1, :cond_0

    goto :goto_0

    .line 299
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->subtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextSubtitleEventIndex:I

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->getEventTime(I)J

    move-result-wide v0

    goto :goto_1

    :cond_1
    :goto_0
    const-wide v0, 0x7fffffffffffffffL

    .line 297
    :goto_1
    return-wide v0
.end method

.method private handleDecoderError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;)V
    .locals 2
    .param p1, "e"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;

    .line 337
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Subtitle decoding failed. streamFormat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->streamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TextRenderer"

    invoke-static {v1, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 338
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->resetOutputAndDecoder()V

    .line 339
    return-void
.end method

.method private invokeUpdateOutputInternal(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;",
            ">;)V"
        }
    .end annotation

    .line 327
    .local p1, "cues":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;->onCues(Ljava/util/List;)V

    .line 328
    return-void
.end method

.method private releaseBuffers()V
    .locals 2

    .line 272
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;

    .line 273
    const/4 v1, -0x1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextSubtitleEventIndex:I

    .line 274
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->subtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    if-eqz v1, :cond_0

    .line 275
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->subtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->release()V

    .line 276
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->subtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    .line 278
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextSubtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    if-eqz v1, :cond_1

    .line 279
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextSubtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->release()V

    .line 280
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextSubtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    .line 282
    :cond_1
    return-void
.end method

.method private releaseDecoder()V
    .locals 1

    .line 285
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->releaseBuffers()V

    .line 286
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;->release()V

    .line 287
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;

    .line 288
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoderReplacementState:I

    .line 289
    return-void
.end method

.method private replaceDecoder()V
    .locals 2

    .line 292
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->releaseDecoder()V

    .line 293
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderFactory;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->streamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderFactory;->createDecoder(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;

    .line 294
    return-void
.end method

.method private resetOutputAndDecoder()V
    .locals 1

    .line 342
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->clearOutput()V

    .line 343
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoderReplacementState:I

    if-eqz v0, :cond_0

    .line 344
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->replaceDecoder()V

    goto :goto_0

    .line 346
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->releaseBuffers()V

    .line 347
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;->flush()V

    .line 349
    :goto_0
    return-void
.end method

.method private updateOutput(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;",
            ">;)V"
        }
    .end annotation

    .line 303
    .local p1, "cues":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->outputHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 304
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->outputHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_0

    .line 306
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->invokeUpdateOutputInternal(Ljava/util/List;)V

    .line 308
    :goto_0
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 1
    .param p1, "msg"    # Landroid/os/Message;

    .line 317
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 322
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 319
    :pswitch_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->invokeUpdateOutputInternal(Ljava/util/List;)V

    .line 320
    const/4 v0, 0x1

    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public isEnded()Z
    .locals 1

    .line 261
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->outputStreamEnded:Z

    return v0
.end method

.method public isReady()Z
    .locals 1

    .line 268
    const/4 v0, 0x1

    return v0
.end method

.method protected onDisabled()V
    .locals 1

    .line 254
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->streamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 255
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->clearOutput()V

    .line 256
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->releaseDecoder()V

    .line 257
    return-void
.end method

.method protected onPositionReset(JZ)V
    .locals 1
    .param p1, "positionUs"    # J
    .param p3, "joining"    # Z

    .line 148
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->inputStreamEnded:Z

    .line 149
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->outputStreamEnded:Z

    .line 150
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->resetOutputAndDecoder()V

    .line 151
    return-void
.end method

.method protected onStreamChanged([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;J)V
    .locals 2
    .param p1, "formats"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p2, "offsetUs"    # J

    .line 138
    const/4 v0, 0x0

    aget-object v0, p1, v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->streamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 139
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;

    if-eqz v0, :cond_0

    .line 140
    const/4 v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoderReplacementState:I

    goto :goto_0

    .line 142
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderFactory;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->streamFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderFactory;->createDecoder(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;

    .line 144
    :goto_0
    return-void
.end method

.method public render(JJ)V
    .locals 9
    .param p1, "positionUs"    # J
    .param p3, "elapsedRealtimeUs"    # J

    .line 155
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->outputStreamEnded:Z

    if-eqz v0, :cond_0

    .line 156
    return-void

    .line 159
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextSubtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    if-nez v0, :cond_1

    .line 160
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;->setPositionUs(J)V

    .line 162
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;->dequeueOutputBuffer()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextSubtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException; {:try_start_0 .. :try_end_0} :catch_0

    .line 166
    goto :goto_0

    .line 163
    :catch_0
    move-exception v0

    .line 164
    .local v0, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->handleDecoderError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;)V

    .line 165
    return-void

    .line 169
    .end local v0    # "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->getState()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    .line 170
    return-void

    .line 173
    :cond_2
    const/4 v0, 0x0

    .line 174
    .local v0, "textRendererNeedsUpdate":Z
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->subtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    .line 177
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->getNextEventTime()J

    move-result-wide v4

    .line 178
    .local v4, "subtitleNextEventTimeUs":J
    :goto_1
    cmp-long v2, v4, p1

    if-gtz v2, :cond_3

    .line 179
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextSubtitleEventIndex:I

    add-int/2addr v2, v3

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextSubtitleEventIndex:I

    .line 180
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->getNextEventTime()J

    move-result-wide v4

    .line 181
    const/4 v0, 0x1

    goto :goto_1

    .line 185
    .end local v4    # "subtitleNextEventTimeUs":J
    :cond_3
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextSubtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    const/4 v4, 0x0

    if-eqz v2, :cond_7

    .line 186
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextSubtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->isEndOfStream()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 187
    if-nez v0, :cond_7

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->getNextEventTime()J

    move-result-wide v5

    const-wide v7, 0x7fffffffffffffffL

    cmp-long v2, v5, v7

    if-nez v2, :cond_7

    .line 188
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoderReplacementState:I

    if-ne v2, v1, :cond_4

    .line 189
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->replaceDecoder()V

    goto :goto_2

    .line 191
    :cond_4
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->releaseBuffers()V

    .line 192
    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->outputStreamEnded:Z

    goto :goto_2

    .line 195
    :cond_5
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextSubtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    iget-wide v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->timeUs:J

    cmp-long v2, v5, p1

    if-gtz v2, :cond_7

    .line 197
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->subtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    if-eqz v2, :cond_6

    .line 198
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->subtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->release()V

    .line 200
    :cond_6
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextSubtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->subtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    .line 201
    iput-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextSubtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    .line 202
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->subtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    invoke-virtual {v2, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->getNextEventTimeIndex(J)I

    move-result v2

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextSubtitleEventIndex:I

    .line 203
    const/4 v0, 0x1

    .line 207
    :cond_7
    :goto_2
    if-eqz v0, :cond_8

    .line 209
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->subtitle:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    invoke-virtual {v2, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->getCues(J)Ljava/util/List;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->updateOutput(Ljava/util/List;)V

    .line 212
    :cond_8
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoderReplacementState:I

    if-ne v2, v1, :cond_9

    .line 213
    return-void

    .line 217
    :cond_9
    :goto_3
    :try_start_1
    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->inputStreamEnded:Z

    if-nez v2, :cond_f

    .line 218
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;

    if-nez v2, :cond_a

    .line 219
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;

    invoke-interface {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;->dequeueInputBuffer()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;

    .line 220
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;

    if-nez v2, :cond_a

    .line 221
    return-void

    .line 224
    :cond_a
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoderReplacementState:I

    if-ne v2, v3, :cond_b

    .line 225
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;->setFlags(I)V

    .line 226
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;

    invoke-interface {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;->queueInputBuffer(Ljava/lang/Object;)V

    .line 227
    iput-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;

    .line 228
    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoderReplacementState:I

    .line 229
    return-void

    .line 232
    :cond_b
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->formatHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;

    const/4 v6, 0x0

    invoke-virtual {p0, v2, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->readSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Z)I

    move-result v2

    .line 233
    .local v2, "result":I
    const/4 v5, -0x4

    if-ne v2, v5, :cond_d

    .line 234
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;->isEndOfStream()Z

    move-result v5

    if-eqz v5, :cond_c

    .line 235
    iput-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->inputStreamEnded:Z

    goto :goto_4

    .line 237
    :cond_c
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->formatHolder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;

    iget-object v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/FormatHolder;->format:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    iget-wide v6, v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->subsampleOffsetUs:J

    iput-wide v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;->subsampleOffsetUs:J

    .line 238
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;

    invoke-virtual {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;->flip()V

    .line 240
    :goto_4
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;

    invoke-interface {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;->queueInputBuffer(Ljava/lang/Object;)V

    .line 241
    iput-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->nextInputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;
    :try_end_1
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_5

    .line 242
    :cond_d
    const/4 v5, -0x3

    if-ne v2, v5, :cond_e

    .line 243
    return-void

    .line 245
    .end local v2    # "result":I
    :cond_e
    :goto_5
    goto :goto_3

    .line 249
    :cond_f
    nop

    .line 250
    return-void

    .line 246
    :catch_1
    move-exception v1

    .line 247
    .local v1, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->handleDecoderError(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;)V

    .line 248
    return-void
.end method

.method public supportsFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)I
    .locals 2
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 126
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->decoderFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderFactory;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderFactory;->supportsFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 128
    const/4 v0, 0x0

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->drmInitData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;->supportsFormatDrm(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    .line 127
    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(I)I

    move-result v0

    return v0

    .line 129
    :cond_1
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->isText(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 130
    const/4 v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(I)I

    move-result v0

    return v0

    .line 132
    :cond_2
    const/4 v0, 0x0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererCapabilities;->create(I)I

    move-result v0

    return v0
.end method
