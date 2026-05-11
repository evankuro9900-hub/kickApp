.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;
.super Ljava/lang/Object;
.source "SeiReader.java"


# instance fields
.field private final closedCaptionFormats:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;"
        }
    .end annotation
.end field

.field private final outputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;)V"
        }
    .end annotation

    .line 38
    .local p1, "closedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;->closedCaptionFormats:Ljava/util/List;

    .line 40
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;->outputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 41
    return-void
.end method


# virtual methods
.method public consume(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V
    .locals 1
    .param p1, "pesTimeUs"    # J
    .param p3, "seiBuffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 70
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;->outputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    invoke-static {p1, p2, p3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/CeaUtil;->consume(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;)V

    .line 71
    return-void
.end method

.method public createTracks(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;)V
    .locals 16
    .param p1, "extractorOutput"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;
    .param p2, "idGenerator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;

    .line 44
    move-object/from16 v0, p0

    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;->outputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    array-length v2, v2

    if-ge v1, v2, :cond_3

    .line 45
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;->generateNewId()V

    .line 46
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;->getTrackId()I

    move-result v2

    const/4 v3, 0x3

    move-object/from16 v4, p1

    invoke-interface {v4, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->track(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    move-result-object v2

    .line 47
    .local v2, "output":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;->closedCaptionFormats:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 48
    .local v3, "channelFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    iget-object v6, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    .line 49
    .local v6, "channelMimeType":Ljava/lang/String;
    const-string v5, "application/cea-608"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 50
    const-string v5, "application/cea-708"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_1

    :cond_0
    const/4 v5, 0x0

    goto :goto_2

    :cond_1
    :goto_1
    const/4 v5, 0x1

    :goto_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Invalid closed caption mime type provided: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 49
    invoke-static {v5, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 52
    iget-object v5, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    if-eqz v5, :cond_2

    iget-object v5, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->id:Ljava/lang/String;

    goto :goto_3

    :cond_2
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;->getFormatId()Ljava/lang/String;

    move-result-object v5

    .line 53
    .local v5, "formatId":Ljava/lang/String;
    :goto_3
    iget v9, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->selectionFlags:I

    iget-object v10, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    iget v11, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->accessibilityChannel:I

    iget-object v15, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->initializationData:Ljava/util/List;

    .line 54
    const/4 v7, 0x0

    const/4 v8, -0x1

    const/4 v12, 0x0

    const-wide v13, 0x7fffffffffffffffL

    invoke-static/range {v5 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createTextSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;JLjava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v7

    .line 53
    invoke-interface {v2, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->format(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 65
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;->outputs:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    aput-object v2, v7, v1

    .line 44
    .end local v2    # "output":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;
    .end local v3    # "channelFormat":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .end local v5    # "formatId":Ljava/lang/String;
    .end local v6    # "channelMimeType":Ljava/lang/String;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    move-object/from16 v4, p1

    .line 67
    .end local v1    # "i":I
    return-void
.end method
