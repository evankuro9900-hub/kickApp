.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;
.super Ljava/lang/Object;
.source "H264Reader.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/ElementaryStreamReader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;
    }
.end annotation


# static fields
.field private static final NAL_UNIT_TYPE_PPS:I = 0x8

.field private static final NAL_UNIT_TYPE_SEI:I = 0x6

.field private static final NAL_UNIT_TYPE_SPS:I = 0x7


# instance fields
.field private final allowNonIdrKeyframes:Z

.field private final detectAccessUnits:Z

.field private formatId:Ljava/lang/String;

.field private hasOutputFormat:Z

.field private output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

.field private pesTimeUs:J

.field private final pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

.field private final prefixFlags:[Z

.field private randomAccessIndicator:Z

.field private sampleReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;

.field private final sei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

.field private final seiReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;

.field private final seiWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

.field private totalBytesWritten:J


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;ZZ)V
    .locals 3
    .param p1, "seiReader"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;
    .param p2, "allowNonIdrKeyframes"    # Z
    .param p3, "detectAccessUnits"    # Z

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->seiReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;

    .line 79
    iput-boolean p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->allowNonIdrKeyframes:Z

    .line 80
    iput-boolean p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->detectAccessUnits:Z

    .line 81
    const/4 v0, 0x3

    new-array v0, v0, [Z

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->prefixFlags:[Z

    .line 82
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    const/4 v1, 0x7

    const/16 v2, 0x80

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;-><init>(II)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    .line 83
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    const/16 v1, 0x8

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;-><init>(II)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    .line 84
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    const/4 v1, 0x6

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;-><init>(II)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    .line 85
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->seiWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 86
    return-void
.end method

.method private endNalUnit(JIIJ)V
    .locals 17
    .param p1, "position"    # J
    .param p3, "offset"    # I
    .param p4, "discardPadding"    # I
    .param p5, "pesTimeUs"    # J

    .line 181
    move-object/from16 v0, p0

    move/from16 v1, p4

    iget-boolean v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->hasOutputFormat:Z

    if-eqz v2, :cond_0

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sampleReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->needsSpsPps()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 182
    :cond_0
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->endNalUnit(I)Z

    .line 183
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->endNalUnit(I)Z

    .line 184
    iget-boolean v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->hasOutputFormat:Z

    .line 214
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    .line 184
    const/4 v4, 0x3

    if-nez v2, :cond_1

    .line 185
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->isCompleted()Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->isCompleted()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 186
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move-object v13, v2

    .line 187
    .local v13, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalData:[B

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalLength:I

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v2

    invoke-interface {v13, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 188
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalData:[B

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalLength:I

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v2

    invoke-interface {v13, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 189
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalData:[B

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalLength:I

    invoke-static {v2, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->parseSpsNalUnit([BII)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;

    move-result-object v2

    .line 190
    .local v2, "spsData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalData:[B

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalLength:I

    invoke-static {v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->parsePpsNalUnit([BII)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$PpsData;

    move-result-object v3

    .line 191
    .local v3, "ppsData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$PpsData;
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->formatId:Ljava/lang/String;

    iget v6, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;->profileIdc:I

    iget v7, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;->constraintsFlagsAndReservedZero2Bits:I

    iget v8, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;->levelIdc:I

    .line 195
    invoke-static {v6, v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/CodecSpecificDataUtil;->buildAvcCodecString(III)Ljava/lang/String;

    move-result-object v7

    iget v10, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;->width:I

    iget v11, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;->height:I

    iget v15, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;->pixelWidthAspectRatio:F

    .line 192
    const-string/jumbo v6, "video/avc"

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/high16 v12, -0x40800000    # -1.0f

    const/4 v14, -0x1

    const/16 v16, 0x0

    invoke-static/range {v5 .. v16}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createVideoSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIFLjava/util/List;IFLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v5

    .line 191
    invoke-interface {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->format(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 208
    const/4 v4, 0x1

    iput-boolean v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->hasOutputFormat:Z

    .line 209
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sampleReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;

    invoke-virtual {v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->putSps(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;)V

    .line 210
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sampleReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;

    invoke-virtual {v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->putPps(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$PpsData;)V

    .line 211
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->reset()V

    .line 212
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->reset()V

    .line 213
    .end local v2    # "spsData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;
    .end local v3    # "ppsData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$PpsData;
    .end local v13    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    goto :goto_1

    .line 214
    :cond_1
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->isCompleted()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 215
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalData:[B

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalLength:I

    invoke-static {v2, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->parseSpsNalUnit([BII)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;

    move-result-object v2

    .line 216
    .restart local v2    # "spsData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sampleReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;

    invoke-virtual {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->putSps(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;)V

    .line 217
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->reset()V

    .end local v2    # "spsData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$SpsData;
    goto :goto_0

    .line 218
    :cond_2
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->isCompleted()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 219
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalData:[B

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalLength:I

    invoke-static {v2, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->parsePpsNalUnit([BII)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$PpsData;

    move-result-object v2

    .line 220
    .local v2, "ppsData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$PpsData;
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sampleReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;

    invoke-virtual {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->putPps(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$PpsData;)V

    .line 221
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->reset()V

    goto :goto_1

    .line 218
    .end local v2    # "ppsData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil$PpsData;
    :cond_3
    :goto_0
    nop

    .line 224
    :cond_4
    :goto_1
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->endNalUnit(I)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 225
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalData:[B

    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalLength:I

    invoke-static {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->unescapeStream([BI)I

    move-result v2

    .line 226
    .local v2, "unescapedLength":I
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->seiWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalData:[B

    invoke-virtual {v3, v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset([BI)V

    .line 227
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->seiWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 228
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->seiReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->seiWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    move-wide/from16 v5, p5

    invoke-virtual {v3, v5, v6, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;->consume(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V

    goto :goto_2

    .line 224
    .end local v2    # "unescapedLength":I
    :cond_5
    move-wide/from16 v5, p5

    .line 230
    :goto_2
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sampleReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;

    iget-boolean v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->hasOutputFormat:Z

    iget-boolean v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->randomAccessIndicator:Z

    .line 231
    move-wide/from16 v8, p1

    move/from16 v10, p3

    invoke-virtual/range {v7 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->endNalUnit(JIZZ)Z

    move-result v2

    .line 232
    .local v2, "sampleIsKeyFrame":Z
    if-eqz v2, :cond_6

    .line 236
    const/4 v3, 0x0

    iput-boolean v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->randomAccessIndicator:Z

    .line 238
    :cond_6
    return-void
.end method

.method private nalUnitData([BII)V
    .locals 1
    .param p1, "dataArray"    # [B
    .param p2, "offset"    # I
    .param p3, "limit"    # I

    .line 172
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->hasOutputFormat:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sampleReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->needsSpsPps()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 173
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->appendToNalUnit([BII)V

    .line 174
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->appendToNalUnit([BII)V

    .line 176
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->appendToNalUnit([BII)V

    .line 177
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sampleReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->appendToNalUnit([BII)V

    .line 178
    return-void
.end method

.method private startNalUnit(JIJ)V
    .locals 7
    .param p1, "position"    # J
    .param p3, "nalUnitType"    # I
    .param p4, "pesTimeUs"    # J

    .line 163
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->hasOutputFormat:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sampleReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->needsSpsPps()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 164
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->startNalUnit(I)V

    .line 165
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->startNalUnit(I)V

    .line 167
    :cond_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->startNalUnit(I)V

    .line 168
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sampleReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;

    move-wide v2, p1

    move v4, p3

    move-wide v5, p4

    .end local p1    # "position":J
    .end local p3    # "nalUnitType":I
    .end local p4    # "pesTimeUs":J
    .local v2, "position":J
    .local v4, "nalUnitType":I
    .local v5, "pesTimeUs":J
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->startNalUnit(JIJ)V

    .line 169
    return-void
.end method


# virtual methods
.method public consume(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V
    .locals 13
    .param p1, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 116
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v1

    .line 117
    .local v1, "offset":I
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v7

    .line 118
    .local v7, "limit":I
    iget-object v8, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    .line 121
    .local v8, "dataArray":[B
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->totalBytesWritten:J

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v4

    int-to-long v4, v4

    add-long/2addr v2, v4

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->totalBytesWritten:J

    .line 122
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v3

    invoke-interface {v2, p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    move v9, v1

    .line 126
    .end local v1    # "offset":I
    .local v9, "offset":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->prefixFlags:[Z

    invoke-static {v8, v9, v7, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->findNalUnit([BII[Z)I

    move-result v10

    .line 128
    .local v10, "nalUnitOffset":I
    if-ne v10, v7, :cond_0

    .line 130
    invoke-direct {p0, v8, v9, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->nalUnitData([BII)V

    .line 131
    return-void

    .line 135
    :cond_0
    invoke-static {v8, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->getNalUnitType([BI)I

    move-result v11

    .line 139
    .local v11, "nalUnitType":I
    sub-int v12, v10, v9

    .line 140
    .local v12, "lengthToNalUnit":I
    if-lez v12, :cond_1

    .line 141
    invoke-direct {p0, v8, v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->nalUnitData([BII)V

    .line 143
    :cond_1
    sub-int v3, v7, v10

    .line 144
    .local v3, "bytesWrittenPastPosition":I
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->totalBytesWritten:J

    int-to-long v4, v3

    sub-long/2addr v1, v4

    .line 148
    .local v1, "absolutePosition":J
    nop

    .line 149
    if-gez v12, :cond_2

    neg-int v4, v12

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->pesTimeUs:J

    .line 148
    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->endNalUnit(JIIJ)V

    .line 151
    move v6, v3

    .end local v3    # "bytesWrittenPastPosition":I
    .local v6, "bytesWrittenPastPosition":I
    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->pesTimeUs:J

    move v3, v11

    .end local v11    # "nalUnitType":I
    .local v3, "nalUnitType":I
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->startNalUnit(JIJ)V

    .line 153
    add-int/lit8 v9, v10, 0x3

    .line 154
    .end local v1    # "absolutePosition":J
    .end local v3    # "nalUnitType":I
    .end local v6    # "bytesWrittenPastPosition":I
    .end local v10    # "nalUnitOffset":I
    .end local v12    # "lengthToNalUnit":I
    goto :goto_0
.end method

.method public createTracks(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;)V
    .locals 4
    .param p1, "extractorOutput"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;
    .param p2, "idGenerator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;

    .line 101
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;->generateNewId()V

    .line 102
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;->getFormatId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->formatId:Ljava/lang/String;

    .line 103
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;->getTrackId()I

    move-result v0

    const/4 v1, 0x2

    invoke-interface {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->track(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 104
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->allowNonIdrKeyframes:Z

    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->detectAccessUnits:Z

    invoke-direct {v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;ZZ)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sampleReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;

    .line 105
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->seiReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;->createTracks(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;)V

    .line 106
    return-void
.end method

.method public packetFinished()V
    .locals 0

    .line 160
    return-void
.end method

.method public packetStarted(JI)V
    .locals 2
    .param p1, "pesTimeUs"    # J
    .param p3, "flags"    # I

    .line 110
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->pesTimeUs:J

    .line 111
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->randomAccessIndicator:Z

    and-int/lit8 v1, p3, 0x2

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    or-int/2addr v0, v1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->randomAccessIndicator:Z

    .line 112
    return-void
.end method

.method public seek()V
    .locals 2

    .line 90
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->prefixFlags:[Z

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->clearPrefixFlags([Z)V

    .line 91
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->reset()V

    .line 92
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->reset()V

    .line 93
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->reset()V

    .line 94
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->sampleReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader$SampleReader;->reset()V

    .line 95
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->totalBytesWritten:J

    .line 96
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H264Reader;->randomAccessIndicator:Z

    .line 97
    return-void
.end method
