.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader;
.super Ljava/lang/Object;
.source "FlacMetadataReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader$FlacStreamMetadataHolder;
    }
.end annotation


# static fields
.field private static final SEEK_POINT_SIZE:I = 0x12

.field private static final STREAM_MARKER:I = 0x664c6143

.field private static final SYNC_CODE:I = 0x3ffe


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 311
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkAndPeekStreamMarker(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z
    .locals 6
    .param p0, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 88
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    .line 89
    .local v0, "scratch":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v3, 0x0

    invoke-interface {p0, v2, v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 90
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v1

    const-wide/32 v4, 0x664c6143

    cmp-long v1, v1, v4

    if-nez v1, :cond_0

    const/4 v3, 0x1

    :cond_0
    return v3
.end method

.method public static getFrameStartMarker(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)I
    .locals 5
    .param p0, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 247
    invoke-interface {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 248
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    .line 249
    .local v0, "scratch":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v3, 0x0

    invoke-interface {p0, v2, v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 251
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v1

    .line 252
    .local v1, "frameStartMarker":I
    shr-int/lit8 v2, v1, 0x2

    .line 253
    .local v2, "syncCode":I
    const/16 v3, 0x3ffe

    if-ne v2, v3, :cond_0

    .line 258
    invoke-interface {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 259
    return v1

    .line 254
    :cond_0
    invoke-interface {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 255
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v4, "First frame does not start with sync code."

    invoke-direct {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method public static peekId3Metadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .locals 4
    .param p0, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p1, "parseData"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 71
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder;->NO_FRAMES_PREDICATE:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;

    .line 72
    .local v1, "id3FramePredicate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;
    :goto_0
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Id3Peeker;

    invoke-direct {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Id3Peeker;-><init>()V

    invoke-virtual {v2, p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Id3Peeker;->peekId3Data(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/id3/Id3Decoder$FramePredicate;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v2

    .line 73
    .local v2, "id3Metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->length()I

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v2

    :cond_2
    :goto_1
    return-object v0
.end method

.method public static readId3Metadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    .locals 5
    .param p0, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p1, "parseData"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 111
    invoke-interface {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 112
    invoke-interface {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPeekPosition()J

    move-result-wide v0

    .line 113
    .local v0, "startingPeekPosition":J
    invoke-static {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader;->peekId3Metadata(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    move-result-object v2

    .line 114
    .local v2, "id3Metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    invoke-interface {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPeekPosition()J

    move-result-wide v3

    sub-long/2addr v3, v0

    long-to-int v3, v3

    .line 115
    .local v3, "peekedId3Bytes":I
    invoke-interface {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 116
    return-object v2
.end method

.method public static readMetadataBlock(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader$FlacStreamMetadataHolder;)Z
    .locals 7
    .param p0, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p1, "metadataHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader$FlacStreamMetadataHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 164
    invoke-interface {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 165
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v1, 0x4

    new-array v2, v1, [B

    invoke-direct {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;-><init>([B)V

    .line 166
    .local v0, "scratch":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->data:[B

    const/4 v3, 0x0

    invoke-interface {p0, v2, v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->peekFully([BII)V

    .line 168
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v2

    .line 169
    .local v2, "isLastMetadataBlock":Z
    const/4 v3, 0x7

    invoke-virtual {v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v3

    .line 170
    .local v3, "type":I
    const/16 v4, 0x18

    invoke-virtual {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v4

    add-int/2addr v4, v1

    .line 171
    .local v4, "length":I
    if-nez v3, :cond_0

    .line 172
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader;->readStreamInfoBlock(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    move-result-object v1

    iput-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader$FlacStreamMetadataHolder;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    goto :goto_0

    .line 174
    :cond_0
    iget-object v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader$FlacStreamMetadataHolder;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    .line 175
    .local v5, "flacStreamMetadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;
    if-eqz v5, :cond_4

    .line 178
    const/4 v6, 0x3

    if-ne v3, v6, :cond_1

    .line 179
    invoke-static {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader;->readSeekTableMetadataBlock(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;

    move-result-object v1

    .line 180
    .local v1, "seekTable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;
    invoke-virtual {v5, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->copyWithSeekTable(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    move-result-object v6

    iput-object v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader$FlacStreamMetadataHolder;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    .line 181
    .end local v1    # "seekTable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;
    goto :goto_0

    :cond_1
    if-ne v3, v1, :cond_2

    .line 182
    invoke-static {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader;->readVorbisCommentMetadataBlock(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;I)Ljava/util/List;

    move-result-object v1

    .line 183
    .local v1, "vorbisComments":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    nop

    .line 184
    invoke-virtual {v5, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->copyWithVorbisComments(Ljava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    move-result-object v6

    iput-object v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader$FlacStreamMetadataHolder;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    .line 185
    .end local v1    # "vorbisComments":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    goto :goto_0

    :cond_2
    const/4 v1, 0x6

    if-ne v3, v1, :cond_3

    .line 186
    invoke-static {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader;->readPictureMetadataBlock(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;

    move-result-object v1

    .line 187
    .local v1, "pictureFrame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;
    nop

    .line 188
    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;->copyWithPictureFrames(Ljava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    move-result-object v6

    iput-object v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader$FlacStreamMetadataHolder;->flacStreamMetadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    .line 189
    .end local v1    # "pictureFrame":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;
    goto :goto_0

    .line 190
    :cond_3
    invoke-interface {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 194
    .end local v5    # "flacStreamMetadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;
    :goto_0
    return v2

    .line 176
    .restart local v5    # "flacStreamMetadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;
    :cond_4
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v1
.end method

.method private static readPictureMetadataBlock(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;
    .locals 14
    .param p0, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p1, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 290
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    .line 291
    .local v0, "scratch":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 292
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 294
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v4

    .line 295
    .local v4, "pictureType":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 296
    .local v1, "mimeTypeLength":I
    const-string v3, "US-ASCII"

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readString(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v5

    .line 297
    .local v5, "mimeType":Ljava/lang/String;
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v12

    .line 298
    .local v12, "descriptionLength":I
    invoke-virtual {v0, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readString(I)Ljava/lang/String;

    move-result-object v6

    .line 299
    .local v6, "description":Ljava/lang/String;
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v7

    .line 300
    .local v7, "width":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v8

    .line 301
    .local v8, "height":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v9

    .line 302
    .local v9, "depth":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v10

    .line 303
    .local v10, "colors":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v13

    .line 304
    .local v13, "pictureDataLength":I
    new-array v11, v13, [B

    .line 305
    .local v11, "pictureData":[B
    invoke-virtual {v0, v11, v2, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 307
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;

    invoke-direct/range {v3 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/flac/PictureFrame;-><init>(ILjava/lang/String;Ljava/lang/String;IIII[B)V

    return-object v3
.end method

.method private static readSeekTableMetadataBlock(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;
    .locals 3
    .param p0, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p1, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 272
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    .line 273
    .local v0, "scratch":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 274
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/FlacMetadataReader;->readSeekTableMetadataBlock(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;

    move-result-object v1

    return-object v1
.end method

.method public static readSeekTableMetadataBlock(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;
    .locals 11
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 208
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 209
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt24()I

    move-result v0

    .line 211
    .local v0, "length":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v1

    add-int/2addr v1, v0

    int-to-long v1, v1

    .line 212
    .local v1, "seekTableEndPosition":J
    div-int/lit8 v3, v0, 0x12

    .line 213
    .local v3, "seekPointCount":I
    new-array v4, v3, [J

    .line 214
    .local v4, "pointSampleNumbers":[J
    new-array v5, v3, [J

    .line 215
    .local v5, "pointOffsets":[J
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    if-ge v6, v3, :cond_1

    .line 218
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLong()J

    move-result-wide v7

    .line 219
    .local v7, "sampleNumber":J
    const-wide/16 v9, -0x1

    cmp-long v9, v7, v9

    if-nez v9, :cond_0

    .line 220
    invoke-static {v4, v6}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v4

    .line 221
    invoke-static {v5, v6}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v5

    .line 222
    goto :goto_1

    .line 224
    :cond_0
    aput-wide v7, v4, v6

    .line 225
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLong()J

    move-result-wide v9

    aput-wide v9, v5, v6

    .line 226
    const/4 v9, 0x2

    invoke-virtual {p0, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 215
    .end local v7    # "sampleNumber":J
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 229
    .end local v6    # "i":I
    :cond_1
    :goto_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v6

    int-to-long v6, v6

    sub-long v6, v1, v6

    long-to-int v6, v6

    invoke-virtual {p0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 230
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;

    invoke-direct {v6, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata$SeekTable;-><init>([J[J)V

    return-object v6
.end method

.method private static readStreamInfoBlock(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;
    .locals 3
    .param p0, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 264
    const/16 v0, 0x26

    new-array v1, v0, [B

    .line 265
    .local v1, "scratchData":[B
    const/4 v2, 0x0

    invoke-interface {p0, v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 266
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/FlacStreamMetadata;-><init>([BI)V

    return-object v0
.end method

.method public static readStreamMarker(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)V
    .locals 5
    .param p0, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 132
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    .line 133
    .local v0, "scratch":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v3, 0x0

    invoke-interface {p0, v2, v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 134
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v1

    const-wide/32 v3, 0x664c6143

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    .line 137
    return-void

    .line 135
    :cond_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;

    const-string v2, "Failed to read FLAC stream marker."

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static readVorbisCommentMetadataBlock(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;I)Ljava/util/List;
    .locals 3
    .param p0, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p1, "length"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;",
            "I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 279
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>(I)V

    .line 280
    .local v0, "scratch":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->readFully([BII)V

    .line 281
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 282
    nop

    .line 283
    invoke-static {v0, v2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil;->readVorbisCommentHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;ZZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CommentHeader;

    move-result-object v1

    .line 285
    .local v1, "commentHeader":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CommentHeader;
    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CommentHeader;->comments:[Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    return-object v2
.end method
