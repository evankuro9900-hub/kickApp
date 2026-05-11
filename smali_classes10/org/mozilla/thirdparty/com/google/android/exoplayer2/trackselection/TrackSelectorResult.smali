.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
.super Ljava/lang/Object;
.source "TrackSelectorResult.java"


# instance fields
.field public final info:Ljava/lang/Object;

.field public final length:I

.field public final rendererConfigurations:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

.field public final selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;


# direct methods
.method public constructor <init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;Ljava/lang/Object;)V
    .locals 1
    .param p1, "rendererConfigurations"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;
    .param p2, "selections"    # [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;
    .param p3, "info"    # Ljava/lang/Object;

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->rendererConfigurations:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

    .line 57
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    invoke-direct {v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    .line 58
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->info:Ljava/lang/Object;

    .line 59
    array-length v0, p1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->length:I

    .line 60
    return-void
.end method


# virtual methods
.method public isEquivalent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;)Z
    .locals 3
    .param p1, "other"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;

    .line 75
    const/4 v0, 0x0

    if-eqz p1, :cond_3

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->length:I

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->length:I

    if-eq v1, v2, :cond_0

    goto :goto_1

    .line 78
    :cond_0
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->length:I

    if-ge v1, v2, :cond_2

    .line 79
    invoke-virtual {p0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->isEquivalent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;I)Z

    move-result v2

    if-nez v2, :cond_1

    .line 80
    return v0

    .line 78
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 83
    .end local v1    # "i":I
    :cond_2
    const/4 v0, 0x1

    return v0

    .line 76
    :cond_3
    :goto_1
    return v0
.end method

.method public isEquivalent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;I)Z
    .locals 3
    .param p1, "other"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;
    .param p2, "index"    # I

    .line 98
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 99
    return v0

    .line 101
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->rendererConfigurations:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

    aget-object v1, v1, p2

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->rendererConfigurations:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

    aget-object v2, v2, p2

    invoke-static {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    .line 102
    invoke-virtual {v1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v1

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->selections:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;

    invoke-virtual {v2, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionArray;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelection;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    nop

    .line 101
    :goto_0
    return v0
.end method

.method public isRendererEnabled(I)Z
    .locals 1
    .param p1, "index"    # I

    .line 64
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectorResult;->rendererConfigurations:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RendererConfiguration;

    aget-object v0, v0, p1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
