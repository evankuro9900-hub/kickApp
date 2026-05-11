.class public abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/Buffer;
.super Ljava/lang/Object;
.source "Buffer.java"


# instance fields
.field private flags:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final addFlag(I)V
    .locals 1
    .param p1, "flag"    # I

    .line 78
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/Buffer;->flags:I

    or-int/2addr v0, p1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/Buffer;->flags:I

    .line 79
    return-void
.end method

.method public clear()V
    .locals 1

    .line 32
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/Buffer;->flags:I

    .line 33
    return-void
.end method

.method public final clearFlag(I)V
    .locals 2
    .param p1, "flag"    # I

    .line 87
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/Buffer;->flags:I

    not-int v1, p1

    and-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/Buffer;->flags:I

    .line 88
    return-void
.end method

.method protected final getFlag(I)Z
    .locals 1
    .param p1, "flag"    # I

    .line 97
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/Buffer;->flags:I

    and-int/2addr v0, p1

    if-ne v0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final hasSupplementalData()Z
    .locals 1

    .line 58
    const/high16 v0, 0x10000000

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/Buffer;->getFlag(I)Z

    move-result v0

    return v0
.end method

.method public final isDecodeOnly()Z
    .locals 1

    .line 39
    const/high16 v0, -0x80000000

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/Buffer;->getFlag(I)Z

    move-result v0

    return v0
.end method

.method public final isEndOfStream()Z
    .locals 1

    .line 46
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/Buffer;->getFlag(I)Z

    move-result v0

    return v0
.end method

.method public final isKeyFrame()Z
    .locals 1

    .line 53
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/Buffer;->getFlag(I)Z

    move-result v0

    return v0
.end method

.method public final setFlags(I)V
    .locals 0
    .param p1, "flags"    # I

    .line 68
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/Buffer;->flags:I

    .line 69
    return-void
.end method
