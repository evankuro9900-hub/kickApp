.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;
.super Ljava/lang/Object;
.source "ChunkExtractorWrapper.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BindingTrackOutput"
.end annotation


# instance fields
.field private final dummyTrackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DummyTrackOutput;

.field private endTimeUs:J

.field private final id:I

.field private final manifestFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field public sampleFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

.field private trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

.field private final type:I


# direct methods
.method public constructor <init>(IILorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 1
    .param p1, "id"    # I
    .param p2, "type"    # I
    .param p3, "manifestFormat"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 173
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->id:I

    .line 174
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->type:I

    .line 175
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->manifestFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 176
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DummyTrackOutput;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DummyTrackOutput;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->dummyTrackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DummyTrackOutput;

    .line 177
    return-void
.end method


# virtual methods
.method public bind(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$TrackOutputProvider;J)V
    .locals 2
    .param p1, "trackOutputProvider"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$TrackOutputProvider;
    .param p2, "endTimeUs"    # J

    .line 180
    if-nez p1, :cond_0

    .line 181
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->dummyTrackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DummyTrackOutput;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 182
    return-void

    .line 184
    :cond_0
    iput-wide p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->endTimeUs:J

    .line 185
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->id:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->type:I

    invoke-interface {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$TrackOutputProvider;->track(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 186
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->sampleFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    if-eqz v0, :cond_1

    .line 187
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->sampleFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->format(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 189
    :cond_1
    return-void
.end method

.method public format(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V
    .locals 2
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 193
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->manifestFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->manifestFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->copyWithManifestFormatInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v0

    goto :goto_0

    .line 194
    :cond_0
    move-object v0, p1

    :goto_0
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->sampleFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 195
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->sampleFormat:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->format(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 196
    return-void
.end method

.method public sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;IZ)I
    .locals 1
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "length"    # I
    .param p3, "allowEndOfInput"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 201
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;IZ)I

    move-result v0

    return v0
.end method

.method public sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V
    .locals 1
    .param p1, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "length"    # I

    .line 206
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 207
    return-void
.end method

.method public sampleMetadata(JIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;)V
    .locals 8
    .param p1, "timeUs"    # J
    .param p3, "flags"    # I
    .param p4, "size"    # I
    .param p5, "offset"    # I
    .param p6, "cryptoData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;

    .line 212
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->endTimeUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->endTimeUs:J

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    .line 213
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->dummyTrackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DummyTrackOutput;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 215
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/chunk/ChunkExtractorWrapper$BindingTrackOutput;->trackOutput:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    move-wide v2, p1

    move v4, p3

    move v5, p4

    move v6, p5

    move-object v7, p6

    .end local p1    # "timeUs":J
    .end local p3    # "flags":I
    .end local p4    # "size":I
    .end local p5    # "offset":I
    .end local p6    # "cryptoData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;
    .local v2, "timeUs":J
    .local v4, "flags":I
    .local v5, "size":I
    .local v6, "offset":I
    .local v7, "cryptoData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;
    invoke-interface/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleMetadata(JIIILorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput$CryptoData;)V

    .line 216
    return-void
.end method
