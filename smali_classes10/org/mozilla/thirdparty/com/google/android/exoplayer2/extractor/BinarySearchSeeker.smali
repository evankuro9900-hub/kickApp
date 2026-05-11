.class public abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;
.super Ljava/lang/Object;
.source "BinarySearchSeeker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekTimestampConverter;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$DefaultSeekTimestampConverter;
    }
.end annotation


# static fields
.field private static final MAX_SKIP_BYTES:J = 0x40000L


# instance fields
.field private final minimumSearchRange:I

.field protected final seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;

.field protected seekOperationParams:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;

.field protected final timestampSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;


# direct methods
.method protected constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekTimestampConverter;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;JJJJJJI)V
    .locals 17
    .param p1, "seekTimestampConverter"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekTimestampConverter;
    .param p2, "timestampSeeker"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;
    .param p3, "durationUs"    # J
    .param p5, "floorTimePosition"    # J
    .param p7, "ceilingTimePosition"    # J
    .param p9, "floorBytePosition"    # J
    .param p11, "ceilingBytePosition"    # J
    .param p13, "approxBytesPerFrame"    # J
    .param p15, "minimumSearchRange"    # I

    .line 127
    move-object/from16 v0, p0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 128
    move-object/from16 v1, p2

    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->timestampSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;

    .line 129
    move/from16 v2, p15

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->minimumSearchRange:I

    .line 130
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;

    move-object/from16 v4, p1

    move-wide/from16 v5, p3

    move-wide/from16 v7, p5

    move-wide/from16 v9, p7

    move-wide/from16 v11, p9

    move-wide/from16 v13, p11

    move-wide/from16 v15, p13

    invoke-direct/range {v3 .. v16}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekTimestampConverter;JJJJJJ)V

    iput-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;

    .line 139
    return-void
.end method


# virtual methods
.method protected createSeekParamsForTargetTimeUs(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;
    .locals 17
    .param p1, "timeUs"    # J

    .line 223
    move-object/from16 v0, p0

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;

    .line 225
    move-wide/from16 v3, p1

    invoke-virtual {v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;->timeUsToTargetTime(J)J

    move-result-wide v5

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;

    .line 226
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;->access$1000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;)J

    move-result-wide v7

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;

    .line 227
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;->access$1100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;)J

    move-result-wide v9

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;

    .line 228
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;->access$1200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;)J

    move-result-wide v11

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;

    .line 229
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;->access$1300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;)J

    move-result-wide v13

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;

    .line 230
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;->access$1400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;)J

    move-result-wide v15

    move-wide v2, v3

    move-wide v4, v5

    move-wide v6, v7

    move-wide v8, v9

    move-wide v10, v11

    move-wide v12, v13

    move-wide v14, v15

    invoke-direct/range {v1 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;-><init>(JJJJJJJ)V

    .line 223
    return-object v1
.end method

.method public final getSeekMap()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap;
    .locals 1

    .line 143
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekMap:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$BinarySearchSeekMap;

    return-object v0
.end method

.method public handlePendingSeek(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I
    .locals 13
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "seekPositionHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 176
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->timestampSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;

    .line 178
    .local v0, "timestampSeeker":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekOperationParams:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;

    .line 179
    .local v1, "seekOperationParams":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;)J

    move-result-wide v2

    .line 180
    .local v2, "floorPosition":J
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;)J

    move-result-wide v4

    .line 181
    .local v4, "ceilingPosition":J
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;)J

    move-result-wide v6

    .line 183
    .local v6, "searchPosition":J
    sub-long v8, v4, v2

    iget v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->minimumSearchRange:I

    int-to-long v10, v10

    cmp-long v8, v8, v10

    const/4 v9, 0x0

    if-gtz v8, :cond_0

    .line 185
    invoke-virtual {p0, v9, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->markSeekOperationFinished(ZJ)V

    .line 186
    invoke-virtual {p0, p1, v2, v3, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekToPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I

    move-result v8

    return v8

    .line 188
    :cond_0
    invoke-virtual {p0, p1, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->skipInputUntilPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;J)Z

    move-result v8

    if-nez v8, :cond_1

    .line 189
    invoke-virtual {p0, p1, v6, v7, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekToPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I

    move-result v8

    return v8

    .line 192
    :cond_1
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 193
    nop

    .line 194
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;->access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;)J

    move-result-wide v10

    invoke-interface {v0, p1, v10, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;->searchForTimestamp(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;

    move-result-object v8

    .line 196
    .local v8, "timestampSearchResult":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;
    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;->access$500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;)I

    move-result v10

    packed-switch v10, :pswitch_data_0

    .line 217
    new-instance v9, Ljava/lang/IllegalStateException;

    const-string v10, "Invalid case"

    invoke-direct {v9, v10}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v9

    .line 206
    :pswitch_0
    nop

    .line 207
    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;)J

    move-result-wide v9

    .line 206
    const/4 v11, 0x1

    invoke-virtual {p0, v11, v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->markSeekOperationFinished(ZJ)V

    .line 208
    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;)J

    move-result-wide v9

    invoke-virtual {p0, p1, v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->skipInputUntilPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;J)Z

    .line 209
    nop

    .line 210
    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;)J

    move-result-wide v9

    .line 209
    invoke-virtual {p0, p1, v9, v10, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekToPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I

    move-result v9

    return v9

    .line 198
    :pswitch_1
    nop

    .line 199
    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;->access$600(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;)J

    move-result-wide v9

    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;)J

    move-result-wide v11

    .line 198
    invoke-static {v1, v9, v10, v11, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;->access$800(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;JJ)V

    .line 200
    goto :goto_1

    .line 202
    :pswitch_2
    nop

    .line 203
    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;->access$600(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;)J

    move-result-wide v9

    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;->access$700(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;)J

    move-result-wide v11

    .line 202
    invoke-static {v1, v9, v10, v11, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;->access$900(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;JJ)V

    .line 204
    nop

    .line 219
    .end local v1    # "seekOperationParams":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;
    .end local v2    # "floorPosition":J
    .end local v4    # "ceilingPosition":J
    .end local v6    # "searchPosition":J
    .end local v8    # "timestampSearchResult":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;
    :goto_1
    goto/16 :goto_0

    .line 214
    .restart local v1    # "seekOperationParams":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;
    .restart local v2    # "floorPosition":J
    .restart local v4    # "ceilingPosition":J
    .restart local v6    # "searchPosition":J
    .restart local v8    # "timestampSearchResult":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSearchResult;
    :pswitch_3
    invoke-virtual {p0, v9, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->markSeekOperationFinished(ZJ)V

    .line 215
    invoke-virtual {p0, p1, v6, v7, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekToPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I

    move-result v9

    return v9

    :pswitch_data_0
    .packed-switch -0x3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final isSeeking()Z
    .locals 1

    .line 160
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekOperationParams:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected final markSeekOperationFinished(ZJ)V
    .locals 1
    .param p1, "foundTargetFrame"    # Z
    .param p2, "resultPosition"    # J

    .line 234
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekOperationParams:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;

    .line 235
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->timestampSeeker:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$TimestampSeeker;->onSeekFinished()V

    .line 236
    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->onSeekOperationFinished(ZJ)V

    .line 237
    return-void
.end method

.method protected onSeekOperationFinished(ZJ)V
    .locals 0
    .param p1, "foundTargetFrame"    # Z
    .param p2, "resultPosition"    # J

    .line 241
    return-void
.end method

.method protected final seekToPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;)I
    .locals 2
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "position"    # J
    .param p4, "seekPositionHolder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;

    .line 255
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v0

    cmp-long v0, p2, v0

    if-nez v0, :cond_0

    .line 256
    const/4 v0, 0x0

    return v0

    .line 258
    :cond_0
    iput-wide p2, p4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/PositionHolder;->position:J

    .line 259
    const/4 v0, 0x1

    return v0
.end method

.method public final setSeekTargetUs(J)V
    .locals 2
    .param p1, "timeUs"    # J

    .line 152
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekOperationParams:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekOperationParams:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;)J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-nez v0, :cond_0

    .line 153
    return-void

    .line 155
    :cond_0
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->createSeekParamsForTargetTimeUs(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker;->seekOperationParams:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/BinarySearchSeeker$SeekOperationParams;

    .line 156
    return-void
.end method

.method protected final skipInputUntilPosition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;J)Z
    .locals 4
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .param p2, "position"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 245
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->getPosition()J

    move-result-wide v0

    sub-long v0, p2, v0

    .line 246
    .local v0, "bytesToSkip":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_0

    const-wide/32 v2, 0x40000

    cmp-long v2, v0, v2

    if-gtz v2, :cond_0

    .line 247
    long-to-int v2, v0

    invoke-interface {p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->skipFully(I)V

    .line 248
    const/4 v2, 0x1

    return v2

    .line 250
    :cond_0
    const/4 v2, 0x0

    return v2
.end method
