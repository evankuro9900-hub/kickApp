.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/VbriSeeker;
.super Ljava/lang/Object;
.source "VbriSeeker.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Seeker;


# static fields
.field private static final TAG:Ljava/lang/String; = "VbriSeeker"


# instance fields
.field private final dataEndPosition:J

.field private final durationUs:J

.field private final positions:[J

.field private final timesUs:[J


# direct methods
.method private constructor <init>([J[JJJ)V
    .locals 0
    .param p1, "timesUs"    # [J
    .param p2, "positions"    # [J
    .param p3, "durationUs"    # J
    .param p5, "dataEndPosition"    # J

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/VbriSeeker;->timesUs:[J

    .line 100
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/VbriSeeker;->positions:[J

    .line 101
    iput-wide p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/VbriSeeker;->durationUs:J

    .line 102
    iput-wide p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/VbriSeeker;->dataEndPosition:J

    .line 103
    return-void
.end method

.method public static create(JJLorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/VbriSeeker;
    .locals 20
    .param p0, "inputLength"    # J
    .param p2, "position"    # J
    .param p4, "mpegAudioHeader"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;
    .param p5, "frame"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 46
    move-wide/from16 v0, p0

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 47
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v4

    .line 48
    .local v4, "numFrames":I
    const/4 v5, 0x0

    if-gtz v4, :cond_0

    .line 49
    return-object v5

    .line 51
    :cond_0
    iget v6, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->sampleRate:I

    .line 52
    .local v6, "sampleRate":I
    int-to-long v7, v4

    .line 53
    const/16 v9, 0x7d00

    if-lt v6, v9, :cond_1

    const/16 v9, 0x480

    goto :goto_0

    :cond_1
    const/16 v9, 0x240

    :goto_0
    int-to-long v9, v9

    const-wide/32 v11, 0xf4240

    mul-long/2addr v9, v11

    int-to-long v11, v6

    .line 52
    invoke-static/range {v7 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v16

    .line 54
    .local v16, "durationUs":J
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v7

    .line 55
    .local v7, "entryCount":I
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v8

    .line 56
    .local v8, "scale":I
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v9

    .line 57
    .local v9, "entrySize":I
    const/4 v10, 0x2

    invoke-virtual {v3, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 59
    iget v10, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/MpegAudioHeader;->frameSize:I

    int-to-long v10, v10

    add-long v10, p2, v10

    .line 61
    .local v10, "minPosition":J
    new-array v14, v7, [J

    .line 62
    .local v14, "timesUs":[J
    new-array v15, v7, [J

    .line 63
    .local v15, "positions":[J
    const/4 v12, 0x0

    move-object/from16 v18, v5

    move v5, v12

    move-wide/from16 v12, p2

    .end local p2    # "position":J
    .local v5, "index":I
    .local v12, "position":J
    :goto_1
    if-ge v5, v7, :cond_2

    .line 64
    int-to-long v2, v5

    mul-long v2, v2, v16

    move-wide/from16 p2, v2

    int-to-long v2, v7

    div-long v2, p2, v2

    aput-wide v2, v14, v5

    .line 67
    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    aput-wide v2, v15, v5

    .line 69
    packed-switch v9, :pswitch_data_0

    .line 83
    return-object v18

    .line 80
    :pswitch_0
    invoke-virtual/range {p5 .. p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v2

    .line 81
    .local v2, "segmentSize":I
    goto :goto_2

    .line 77
    .end local v2    # "segmentSize":I
    :pswitch_1
    invoke-virtual/range {p5 .. p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedInt24()I

    move-result v2

    .line 78
    .restart local v2    # "segmentSize":I
    goto :goto_2

    .line 74
    .end local v2    # "segmentSize":I
    :pswitch_2
    invoke-virtual/range {p5 .. p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v2

    .line 75
    .restart local v2    # "segmentSize":I
    goto :goto_2

    .line 71
    .end local v2    # "segmentSize":I
    :pswitch_3
    invoke-virtual/range {p5 .. p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v2

    .line 72
    .restart local v2    # "segmentSize":I
    nop

    .line 85
    :goto_2
    mul-int v3, v2, v8

    move/from16 p2, v2

    .end local v2    # "segmentSize":I
    .local p2, "segmentSize":I
    int-to-long v2, v3

    add-long/2addr v12, v2

    .line 63
    .end local p2    # "segmentSize":I
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    goto :goto_1

    .line 87
    .end local v5    # "index":I
    :cond_2
    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_3

    cmp-long v2, v0, v12

    if-eqz v2, :cond_3

    .line 88
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "VBRI data size mismatch: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "VbriSeeker"

    invoke-static {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    :cond_3
    move-wide/from16 v18, v12

    .end local v12    # "position":J
    .local v18, "position":J
    new-instance v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/VbriSeeker;

    invoke-direct/range {v13 .. v19}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/VbriSeeker;-><init>([J[JJJ)V

    return-object v13

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public getDataEndPosition()J
    .locals 2

    .line 134
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/VbriSeeker;->dataEndPosition:J

    return-wide v0
.end method

.method public getDurationUs()J
    .locals 2

    .line 129
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/VbriSeeker;->durationUs:J

    return-wide v0
.end method

.method public getSeekPoints(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$SeekPoints;
    .locals 8
    .param p1, "timeUs"    # J

    .line 112
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/VbriSeeker;->timesUs:[J

    const/4 v1, 0x1

    invoke-static {v0, p1, p2, v1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->binarySearchFloor([JJZZ)I

    move-result v0

    .line 113
    .local v0, "tableIndex":I
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/VbriSeeker;->timesUs:[J

    aget-wide v4, v3, v0

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/VbriSeeker;->positions:[J

    aget-wide v6, v3, v0

    invoke-direct {v2, v4, v5, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;-><init>(JJ)V

    .line 114
    .local v2, "seekPoint":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;
    iget-wide v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;->timeUs:J

    cmp-long v3, v3, p1

    if-gez v3, :cond_1

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/VbriSeeker;->timesUs:[J

    array-length v3, v3

    sub-int/2addr v3, v1

    if-ne v0, v3, :cond_0

    goto :goto_0

    .line 117
    :cond_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/VbriSeeker;->timesUs:[J

    add-int/lit8 v4, v0, 0x1

    aget-wide v4, v3, v4

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/VbriSeeker;->positions:[J

    add-int/lit8 v6, v0, 0x1

    aget-wide v6, v3, v6

    invoke-direct {v1, v4, v5, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;-><init>(JJ)V

    .line 118
    .local v1, "nextSeekPoint":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$SeekPoints;

    invoke-direct {v3, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$SeekPoints;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;)V

    return-object v3

    .line 115
    .end local v1    # "nextSeekPoint":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;
    :cond_1
    :goto_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$SeekPoints;

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekMap$SeekPoints;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/SeekPoint;)V

    return-object v1
.end method

.method public getTimeUs(J)J
    .locals 3
    .param p1, "position"    # J

    .line 124
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/VbriSeeker;->timesUs:[J

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/VbriSeeker;->positions:[J

    const/4 v2, 0x1

    invoke-static {v1, p1, p2, v2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->binarySearchFloor([JJZZ)I

    move-result v1

    aget-wide v1, v0, v1

    return-wide v1
.end method

.method public isSeekable()Z
    .locals 1

    .line 107
    const/4 v0, 0x1

    return v0
.end method
