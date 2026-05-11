.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Cue;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;
.source "Cea708Cue.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;",
        "Ljava/lang/Comparable<",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Cue;",
        ">;"
    }
.end annotation


# instance fields
.field public final priority:I


# direct methods
.method public constructor <init>(Ljava/lang/CharSequence;Landroid/text/Layout$Alignment;FIIFIFZII)V
    .locals 0
    .param p1, "text"    # Ljava/lang/CharSequence;
    .param p2, "textAlignment"    # Landroid/text/Layout$Alignment;
    .param p3, "line"    # F
    .param p4, "lineType"    # I
    .param p5, "lineAnchor"    # I
    .param p6, "position"    # F
    .param p7, "positionAnchor"    # I
    .param p8, "size"    # F
    .param p9, "windowColorSet"    # Z
    .param p10, "windowColor"    # I
    .param p11, "priority"    # I

    .line 48
    invoke-direct/range {p0 .. p10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;-><init>(Ljava/lang/CharSequence;Landroid/text/Layout$Alignment;FIIFIFZI)V

    .line 50
    iput p11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Cue;->priority:I

    .line 51
    return-void
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 25
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Cue;

    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Cue;->compareTo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Cue;)I

    move-result p1

    return p1
.end method

.method public compareTo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Cue;)I
    .locals 2
    .param p1, "other"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Cue;

    .line 55
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Cue;->priority:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Cue;->priority:I

    if-ge v0, v1, :cond_0

    .line 56
    const/4 v0, -0x1

    return v0

    .line 57
    :cond_0
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Cue;->priority:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Cue;->priority:I

    if-le v0, v1, :cond_1

    .line 58
    const/4 v0, 0x1

    return v0

    .line 60
    :cond_1
    const/4 v0, 0x0

    return v0
.end method
