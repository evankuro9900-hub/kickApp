.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
.super Ljava/lang/Exception;
.source "ExoPlaybackException.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException$Type;
    }
.end annotation


# static fields
.field public static final TYPE_OUT_OF_MEMORY:I = 0x4

.field public static final TYPE_REMOTE:I = 0x3

.field public static final TYPE_RENDERER:I = 0x1

.field public static final TYPE_SOURCE:I = 0x0

.field public static final TYPE_UNEXPECTED:I = 0x2


# instance fields
.field private final cause:Ljava/lang/Throwable;

.field public final rendererFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field public final rendererFormatSupport:I

.field public final rendererIndex:I

.field public final timestampMs:J

.field public final type:I


# direct methods
.method private constructor <init>(ILjava/lang/String;)V
    .locals 2
    .param p1, "type"    # I
    .param p2, "message"    # Ljava/lang/String;

    .line 185
    invoke-direct {p0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 186
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->type:I

    .line 187
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->rendererIndex:I

    .line 188
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->rendererFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 189
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->rendererFormatSupport:I

    .line 190
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->cause:Ljava/lang/Throwable;

    .line 191
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->timestampMs:J

    .line 192
    return-void
.end method

.method private constructor <init>(ILjava/lang/Throwable;)V
    .locals 6
    .param p1, "type"    # I
    .param p2, "cause"    # Ljava/lang/Throwable;

    .line 161
    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v3, -0x1

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    .end local p1    # "type":I
    .end local p2    # "cause":Ljava/lang/Throwable;
    .local v1, "type":I
    .local v2, "cause":Ljava/lang/Throwable;
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;-><init>(ILjava/lang/Throwable;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;I)V

    .line 167
    return-void
.end method

.method private constructor <init>(ILjava/lang/Throwable;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;I)V
    .locals 2
    .param p1, "type"    # I
    .param p2, "cause"    # Ljava/lang/Throwable;
    .param p3, "rendererIndex"    # I
    .param p4, "rendererFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p5, "rendererFormatSupport"    # I

    .line 175
    invoke-direct {p0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 176
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->type:I

    .line 177
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->cause:Ljava/lang/Throwable;

    .line 178
    iput p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->rendererIndex:I

    .line 179
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->rendererFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 180
    iput p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->rendererFormatSupport:I

    .line 181
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->timestampMs:J

    .line 182
    return-void
.end method

.method public static createForOutOfMemoryError(Ljava/lang/OutOfMemoryError;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
    .locals 2
    .param p0, "cause"    # Ljava/lang/OutOfMemoryError;

    .line 157
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    const/4 v1, 0x4

    invoke-direct {v0, v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;-><init>(ILjava/lang/Throwable;)V

    return-object v0
.end method

.method public static createForRemote(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
    .locals 2
    .param p0, "message"    # Ljava/lang/String;

    .line 147
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;-><init>(ILjava/lang/String;)V

    return-object v0
.end method

.method public static createForRenderer(Ljava/lang/Exception;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
    .locals 6
    .param p0, "cause"    # Ljava/lang/Exception;
    .param p1, "rendererIndex"    # I
    .param p2, "rendererFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p3, "rendererFormatSupport"    # I

    .line 122
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    .line 127
    if-nez p2, :cond_0

    const/4 v1, 0x4

    move v5, v1

    goto :goto_0

    :cond_0
    move v5, p3

    :goto_0
    const/4 v1, 0x1

    move-object v2, p0

    move v3, p1

    move-object v4, p2

    .end local p0    # "cause":Ljava/lang/Exception;
    .end local p1    # "rendererIndex":I
    .end local p2    # "rendererFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .local v2, "cause":Ljava/lang/Exception;
    .local v3, "rendererIndex":I
    .local v4, "rendererFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;-><init>(ILjava/lang/Throwable;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;I)V

    .line 122
    return-object v0
.end method

.method public static createForSource(Ljava/io/IOException;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
    .locals 2
    .param p0, "cause"    # Ljava/io/IOException;

    .line 103
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;-><init>(ILjava/lang/Throwable;)V

    return-object v0
.end method

.method public static createForUnexpected(Ljava/lang/RuntimeException;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;
    .locals 2
    .param p0, "cause"    # Ljava/lang/RuntimeException;

    .line 137
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;-><init>(ILjava/lang/Throwable;)V

    return-object v0
.end method


# virtual methods
.method public getOutOfMemoryError()Ljava/lang/OutOfMemoryError;
    .locals 2

    .line 230
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->type:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 231
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->cause:Ljava/lang/Throwable;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/OutOfMemoryError;

    return-object v0
.end method

.method public getRendererException()Ljava/lang/Exception;
    .locals 2

    .line 210
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 211
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->cause:Ljava/lang/Throwable;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Exception;

    return-object v0
.end method

.method public getSourceException()Ljava/io/IOException;
    .locals 1

    .line 200
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->type:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 201
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->cause:Ljava/lang/Throwable;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/IOException;

    return-object v0
.end method

.method public getUnexpectedException()Ljava/lang/RuntimeException;
    .locals 2

    .line 220
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->type:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 221
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlaybackException;->cause:Ljava/lang/Throwable;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/RuntimeException;

    return-object v0
.end method
