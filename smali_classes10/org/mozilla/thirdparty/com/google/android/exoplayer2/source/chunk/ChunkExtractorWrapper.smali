.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;
.super Ljava/lang/Object;
.source "ChunkExtractorWrapper.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$TrackOutputProvider;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;
    }
.end annotation


# instance fields
.field private final bindingTrackOutputs:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;",
            ">;"
        }
    .end annotation
.end field

.field private endTimeUs:J

.field public final extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

.field private extractorInitialized:Z

.field private final primaryTrackManifestFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private final primaryTrackType:I

.field private sampleFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

.field private trackOutputProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$TrackOutputProvider;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 1
    .param p1, "extractor"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    .param p2, "primaryTrackType"    # I
    .param p3, "primaryTrackManifestFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    .line 81
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->primaryTrackType:I

    .line 82
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->primaryTrackManifestFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 83
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->bindingTrackOutputs:Landroid/util/SparseArray;

    .line 84
    return-void
.end method


# virtual methods
.method public endTracks()V
    .locals 3

    .line 147
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->bindingTrackOutputs:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 148
    .local v0, "sampleFormats":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->bindingTrackOutputs:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 149
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->bindingTrackOutputs:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->sampleFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    aput-object v2, v0, v1

    .line 148
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 151
    .end local v1    # "i":I
    :cond_0
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->sampleFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 152
    return-void
.end method

.method public getSampleFormats()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 1

    .line 97
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->sampleFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    return-object v0
.end method

.method public getSeekMap()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;
    .locals 1

    .line 90
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    return-object v0
.end method

.method public init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$TrackOutputProvider;JJ)V
    .locals 6
    .param p1, "trackOutputProvider"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$TrackOutputProvider;
    .param p2, "startTimeUs"    # J
    .param p4, "endTimeUs"    # J

    .line 112
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->trackOutputProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$TrackOutputProvider;

    .line 113
    iput-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->endTimeUs:J

    .line 114
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->extractorInitialized:Z

    .line 121
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    .line 114
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    const-wide/16 v4, 0x0

    if-nez v0, :cond_1

    .line 115
    invoke-interface {v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;->init(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;)V

    .line 116
    cmp-long v0, p2, v2

    if-eqz v0, :cond_0

    .line 117
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->extractor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    invoke-interface {v0, v4, v5, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;->seek(JJ)V

    .line 119
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->extractorInitialized:Z

    goto :goto_2

    .line 121
    :cond_1
    cmp-long v0, p2, v2

    if-nez v0, :cond_2

    move-wide v2, v4

    goto :goto_0

    :cond_2
    move-wide v2, p2

    :goto_0
    invoke-interface {v1, v4, v5, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;->seek(JJ)V

    .line 122
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->bindingTrackOutputs:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 123
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->bindingTrackOutputs:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;

    invoke-virtual {v1, p1, p4, p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->bind(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$TrackOutputProvider;J)V

    .line 122
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 126
    .end local v0    # "i":I
    :cond_3
    :goto_2
    return-void
.end method

.method public seekMap(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;)V
    .locals 0
    .param p1, "seekMap"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    .line 156
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;

    .line 157
    return-void
.end method

.method public track(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    .locals 4
    .param p1, "id"    # I
    .param p2, "type"    # I

    .line 132
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->bindingTrackOutputs:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;

    .line 133
    .local v0, "bindingTrackOutput":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;
    if-nez v0, :cond_2

    .line 135
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->sampleFormats:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 137
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;

    .line 138
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->primaryTrackType:I

    if-ne p2, v2, :cond_1

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->primaryTrackManifestFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    invoke-direct {v1, p1, p2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;-><init>(IILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    move-object v0, v1

    .line 139
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->trackOutputProvider:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$TrackOutputProvider;

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->endTimeUs:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->bind(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$TrackOutputProvider;J)V

    .line 140
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;->bindingTrackOutputs:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 142
    :cond_2
    return-object v0
.end method
