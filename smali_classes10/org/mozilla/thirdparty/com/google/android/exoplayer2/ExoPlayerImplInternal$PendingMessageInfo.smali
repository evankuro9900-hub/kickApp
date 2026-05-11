.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;
.super Ljava/lang/Object;
.source "ExoPlayerImplInternal.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PendingMessageInfo"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;",
        ">;"
    }
.end annotation


# instance fields
.field public final message:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

.field public resolvedPeriodIndex:I

.field public resolvedPeriodTimeUs:J

.field public resolvedPeriodUid:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;)V
    .locals 0
    .param p1, "message"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    .line 1971
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1972
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->message:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/PlayerMessage;

    .line 1973
    return-void
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 1963
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;

    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->compareTo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;)I

    move-result p1

    return p1
.end method

.method public compareTo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;)I
    .locals 5
    .param p1, "other"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;

    .line 1983
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodUid:Ljava/lang/Object;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iget-object v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodUid:Ljava/lang/Object;

    if-nez v3, :cond_1

    move v3, v1

    goto :goto_1

    :cond_1
    move v3, v2

    .line 1987
    :goto_1
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodUid:Ljava/lang/Object;

    .line 1983
    if-eq v0, v3, :cond_3

    .line 1985
    if-eqz v4, :cond_2

    const/4 v1, -0x1

    :cond_2
    return v1

    .line 1987
    :cond_3
    if-nez v4, :cond_4

    .line 1989
    return v2

    .line 1992
    :cond_4
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodIndex:I

    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodIndex:I

    sub-int/2addr v0, v1

    .line 1993
    .local v0, "comparePeriodIndex":I
    if-eqz v0, :cond_5

    .line 1994
    return v0

    .line 1996
    :cond_5
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodTimeUs:J

    iget-wide v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodTimeUs:J

    invoke-static {v1, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->compareLong(JJ)I

    move-result v1

    return v1
.end method

.method public setResolvedPosition(IJLjava/lang/Object;)V
    .locals 0
    .param p1, "periodIndex"    # I
    .param p2, "periodTimeUs"    # J
    .param p4, "periodUid"    # Ljava/lang/Object;

    .line 1976
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodIndex:I

    .line 1977
    iput-wide p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodTimeUs:J

    .line 1978
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodUid:Ljava/lang/Object;

    .line 1979
    return-void
.end method
