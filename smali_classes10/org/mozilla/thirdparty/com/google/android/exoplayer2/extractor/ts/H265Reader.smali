.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;
.super Ljava/lang/Object;
.source "H265Reader.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/ElementaryStreamReader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader$SampleReader;
    }
.end annotation


# static fields
.field private static final BLA_W_LP:I = 0x10

.field private static final CRA_NUT:I = 0x15

.field private static final PPS_NUT:I = 0x22

.field private static final PREFIX_SEI_NUT:I = 0x27

.field private static final RASL_R:I = 0x9

.field private static final SPS_NUT:I = 0x21

.field private static final SUFFIX_SEI_NUT:I = 0x28

.field private static final TAG:Ljava/lang/String; = "H265Reader"

.field private static final VPS_NUT:I = 0x20


# instance fields
.field private formatId:Ljava/lang/String;

.field private hasOutputFormat:Z

.field private output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

.field private pesTimeUs:J

.field private final pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

.field private final prefixFlags:[Z

.field private final prefixSei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

.field private sampleReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader$SampleReader;

.field private final seiReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;

.field private final seiWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

.field private final suffixSei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

.field private totalBytesWritten:J

.field private final vps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;)V
    .locals 3
    .param p1, "seiReader"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->seiReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;

    .line 76
    const/4 v0, 0x3

    new-array v0, v0, [Z

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->prefixFlags:[Z

    .line 77
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    const/16 v1, 0x20

    const/16 v2, 0x80

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;-><init>(II)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->vps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    .line 78
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    const/16 v1, 0x21

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;-><init>(II)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    .line 79
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    const/16 v1, 0x22

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;-><init>(II)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    .line 80
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    const/16 v1, 0x27

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;-><init>(II)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->prefixSei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    .line 81
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    const/16 v1, 0x28

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;-><init>(II)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->suffixSei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    .line 82
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->seiWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 83
    return-void
.end method

.method private endNalUnit(JIIJ)V
    .locals 5
    .param p1, "position"    # J
    .param p3, "offset"    # I
    .param p4, "discardPadding"    # I
    .param p5, "pesTimeUs"    # J

    .line 188
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->hasOutputFormat:Z

    if-eqz v0, :cond_0

    .line 189
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->sampleReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader$SampleReader;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader$SampleReader;->endNalUnit(JI)V

    goto :goto_0

    .line 191
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->vps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->endNalUnit(I)Z

    .line 192
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->endNalUnit(I)Z

    .line 193
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->endNalUnit(I)Z

    .line 194
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->vps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 195
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->formatId:Ljava/lang/String;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->vps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-static {v1, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->parseMediaFormat(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->format(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)V

    .line 196
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->hasOutputFormat:Z

    .line 199
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->prefixSei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->endNalUnit(I)Z

    move-result v0

    const/4 v1, 0x5

    if-eqz v0, :cond_2

    .line 200
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->prefixSei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalData:[B

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->prefixSei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalLength:I

    invoke-static {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->unescapeStream([BI)I

    move-result v0

    .line 201
    .local v0, "unescapedLength":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->seiWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->prefixSei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalData:[B

    invoke-virtual {v2, v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset([BI)V

    .line 204
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->seiWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 205
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->seiReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->seiWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v2, p5, p6, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;->consume(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V

    .line 207
    .end local v0    # "unescapedLength":I
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->suffixSei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->endNalUnit(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 208
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->suffixSei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalData:[B

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->suffixSei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalLength:I

    invoke-static {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->unescapeStream([BI)I

    move-result v0

    .line 209
    .restart local v0    # "unescapedLength":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->seiWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->suffixSei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalData:[B

    invoke-virtual {v2, v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset([BI)V

    .line 212
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->seiWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 213
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->seiReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->seiWrapper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1, p5, p6, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;->consume(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V

    .line 215
    .end local v0    # "unescapedLength":I
    :cond_3
    return-void
.end method

.method private nalUnitData([BII)V
    .locals 1
    .param p1, "dataArray"    # [B
    .param p2, "offset"    # I
    .param p3, "limit"    # I

    .line 176
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->hasOutputFormat:Z

    if-eqz v0, :cond_0

    .line 177
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->sampleReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader$SampleReader;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader$SampleReader;->readNalUnitData([BII)V

    goto :goto_0

    .line 179
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->vps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->appendToNalUnit([BII)V

    .line 180
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->appendToNalUnit([BII)V

    .line 181
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->appendToNalUnit([BII)V

    .line 183
    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->prefixSei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->appendToNalUnit([BII)V

    .line 184
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->suffixSei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->appendToNalUnit([BII)V

    .line 185
    return-void
.end method

.method private static parseMediaFormat(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .locals 30
    .param p0, "formatId"    # Ljava/lang/String;
    .param p1, "vps"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;
    .param p2, "sps"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;
    .param p3, "pps"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    .line 220
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalLength:I

    iget v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalLength:I

    add-int/2addr v3, v4

    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalLength:I

    add-int/2addr v3, v4

    new-array v3, v3, [B

    .line 221
    .local v3, "csd":[B
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalData:[B

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalLength:I

    const/4 v6, 0x0

    invoke-static {v4, v6, v3, v6, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 222
    iget-object v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalData:[B

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalLength:I

    iget v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalLength:I

    invoke-static {v4, v6, v3, v5, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 223
    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalData:[B

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalLength:I

    iget v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalLength:I

    add-int/2addr v5, v7

    iget v7, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalLength:I

    invoke-static {v4, v6, v3, v5, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 226
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    iget-object v5, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalData:[B

    iget v7, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->nalLength:I

    invoke-direct {v4, v5, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;-><init>([BII)V

    .line 227
    .local v4, "bitArray":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;
    const/16 v5, 0x2c

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->skipBits(I)V

    .line 228
    const/4 v5, 0x3

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBits(I)I

    move-result v7

    .line 229
    .local v7, "maxSubLayersMinus1":I
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->skipBit()V

    .line 232
    const/16 v8, 0x58

    invoke-virtual {v4, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->skipBits(I)V

    .line 233
    const/16 v8, 0x8

    invoke-virtual {v4, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->skipBits(I)V

    .line 234
    const/4 v9, 0x0

    .line 235
    .local v9, "toSkip":I
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_0
    if-ge v10, v7, :cond_2

    .line 236
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBit()Z

    move-result v11

    if-eqz v11, :cond_0

    .line 237
    add-int/lit8 v9, v9, 0x59

    .line 239
    :cond_0
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBit()Z

    move-result v11

    if-eqz v11, :cond_1

    .line 240
    add-int/lit8 v9, v9, 0x8

    .line 235
    :cond_1
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 243
    .end local v10    # "i":I
    :cond_2
    invoke-virtual {v4, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->skipBits(I)V

    .line 244
    const/4 v10, 0x2

    if-lez v7, :cond_3

    .line 245
    rsub-int/lit8 v11, v7, 0x8

    mul-int/2addr v11, v10

    invoke-virtual {v4, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->skipBits(I)V

    .line 248
    :cond_3
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 249
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v11

    .line 250
    .local v11, "chromaFormatIdc":I
    if-ne v11, v5, :cond_4

    .line 251
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->skipBit()V

    .line 253
    :cond_4
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v5

    .line 254
    .local v5, "picWidthInLumaSamples":I
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v12

    .line 255
    .local v12, "picHeightInLumaSamples":I
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBit()Z

    move-result v13

    if-eqz v13, :cond_8

    .line 256
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v13

    .line 257
    .local v13, "confWinLeftOffset":I
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v14

    .line 258
    .local v14, "confWinRightOffset":I
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v15

    .line 259
    .local v15, "confWinTopOffset":I
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v16

    .line 261
    .local v16, "confWinBottomOffset":I
    const/4 v6, 0x1

    if-eq v11, v6, :cond_6

    if-ne v11, v10, :cond_5

    goto :goto_1

    :cond_5
    move/from16 v17, v6

    goto :goto_2

    :cond_6
    :goto_1
    move/from16 v17, v10

    .line 262
    .local v17, "subWidthC":I
    :goto_2
    if-ne v11, v6, :cond_7

    move v6, v10

    .line 263
    .local v6, "subHeightC":I
    :cond_7
    add-int v18, v13, v14

    mul-int v18, v18, v17

    sub-int v5, v5, v18

    .line 264
    add-int v18, v15, v16

    mul-int v18, v18, v6

    sub-int v12, v12, v18

    move/from16 v23, v5

    move/from16 v24, v12

    goto :goto_3

    .line 255
    .end local v6    # "subHeightC":I
    .end local v13    # "confWinLeftOffset":I
    .end local v14    # "confWinRightOffset":I
    .end local v15    # "confWinTopOffset":I
    .end local v16    # "confWinBottomOffset":I
    .end local v17    # "subWidthC":I
    :cond_8
    move/from16 v23, v5

    move/from16 v24, v12

    .line 266
    .end local v5    # "picWidthInLumaSamples":I
    .end local v12    # "picHeightInLumaSamples":I
    .local v23, "picWidthInLumaSamples":I
    .local v24, "picHeightInLumaSamples":I
    :goto_3
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 267
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 268
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v5

    .line 270
    .local v5, "log2MaxPicOrderCntLsbMinus4":I
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBit()Z

    move-result v6

    if-eqz v6, :cond_9

    const/4 v6, 0x0

    goto :goto_4

    :cond_9
    move v6, v7

    .local v6, "i":I
    :goto_4
    if-gt v6, v7, :cond_a

    .line 271
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 272
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 273
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 270
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 275
    .end local v6    # "i":I
    :cond_a
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 276
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 277
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 278
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 279
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 280
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 282
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBit()Z

    move-result v6

    .line 283
    .local v6, "scalingListEnabled":Z
    if-eqz v6, :cond_b

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBit()Z

    move-result v12

    if-eqz v12, :cond_b

    .line 284
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->skipScalingList(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;)V

    .line 286
    :cond_b
    invoke-virtual {v4, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->skipBits(I)V

    .line 287
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBit()Z

    move-result v12

    if-eqz v12, :cond_c

    .line 289
    invoke-virtual {v4, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->skipBits(I)V

    .line 290
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 291
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 292
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->skipBit()V

    .line 295
    :cond_c
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->skipShortTermRefPicSets(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;)V

    .line 296
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBit()Z

    move-result v12

    if-eqz v12, :cond_d

    .line 298
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_5
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v13

    if-ge v12, v13, :cond_d

    .line 299
    add-int/lit8 v13, v5, 0x4

    .line 301
    .local v13, "ltRefPicPocLsbSpsLength":I
    add-int/lit8 v14, v13, 0x1

    invoke-virtual {v4, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->skipBits(I)V

    .line 298
    .end local v13    # "ltRefPicPocLsbSpsLength":I
    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    .line 304
    .end local v12    # "i":I
    :cond_d
    invoke-virtual {v4, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->skipBits(I)V

    .line 305
    const/high16 v10, 0x3f800000    # 1.0f

    .line 306
    .local v10, "pixelWidthHeightRatio":F
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBit()Z

    move-result v12

    if-eqz v12, :cond_11

    .line 307
    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBit()Z

    move-result v12

    if-eqz v12, :cond_11

    .line 308
    invoke-virtual {v4, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBits(I)I

    move-result v8

    .line 309
    .local v8, "aspectRatioIdc":I
    const/16 v12, 0xff

    if-ne v8, v12, :cond_f

    .line 310
    const/16 v12, 0x10

    invoke-virtual {v4, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBits(I)I

    move-result v13

    .line 311
    .local v13, "sarWidth":I
    invoke-virtual {v4, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBits(I)I

    move-result v12

    .line 312
    .local v12, "sarHeight":I
    if-eqz v13, :cond_e

    if-eqz v12, :cond_e

    .line 313
    int-to-float v14, v13

    int-to-float v15, v12

    div-float/2addr v14, v15

    move v10, v14

    .line 315
    .end local v12    # "sarHeight":I
    .end local v13    # "sarWidth":I
    :cond_e
    move/from16 v28, v10

    goto :goto_6

    :cond_f
    sget-object v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->ASPECT_RATIO_IDC_VALUES:[F

    array-length v12, v12

    if-ge v8, v12, :cond_10

    .line 316
    sget-object v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->ASPECT_RATIO_IDC_VALUES:[F

    aget v10, v12, v8

    move/from16 v28, v10

    goto :goto_6

    .line 318
    :cond_10
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Unexpected aspect_ratio_idc value: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v13, "H265Reader"

    invoke-static {v13, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 323
    .end local v8    # "aspectRatioIdc":I
    :cond_11
    move/from16 v28, v10

    .end local v10    # "pixelWidthHeightRatio":F
    .local v28, "pixelWidthHeightRatio":F
    :goto_6
    nop

    .line 325
    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v26

    .line 323
    const-string/jumbo v19, "video/hevc"

    const/16 v20, 0x0

    const/16 v21, -0x1

    const/16 v22, -0x1

    const/high16 v25, -0x40800000    # -1.0f

    const/16 v27, -0x1

    const/16 v29, 0x0

    move-object/from16 v18, p0

    invoke-static/range {v18 .. v29}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createVideoSampleFormat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIFLjava/util/List;IFLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmInitData;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v8

    return-object v8
.end method

.method private static skipScalingList(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;)V
    .locals 6
    .param p0, "bitArray"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    .line 332
    const/4 v0, 0x0

    .local v0, "sizeId":I
    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_5

    .line 333
    const/4 v2, 0x0

    .local v2, "matrixId":I
    :goto_1
    const/4 v3, 0x6

    if-ge v2, v3, :cond_4

    .line 334
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBit()Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_0

    .line 336
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    goto :goto_3

    .line 338
    :cond_0
    shl-int/lit8 v3, v0, 0x1

    add-int/2addr v3, v1

    shl-int v3, v4, v3

    const/16 v5, 0x40

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 339
    .local v3, "coefNum":I
    if-le v0, v4, :cond_1

    .line 341
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readSignedExpGolombCodedInt()I

    .line 343
    :cond_1
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_2
    if-ge v5, v3, :cond_2

    .line 344
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readSignedExpGolombCodedInt()I

    .line 343
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 333
    .end local v3    # "coefNum":I
    .end local v5    # "i":I
    :cond_2
    :goto_3
    const/4 v3, 0x3

    if-ne v0, v3, :cond_3

    move v4, v3

    :cond_3
    add-int/2addr v2, v4

    goto :goto_1

    .line 332
    .end local v2    # "matrixId":I
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 349
    .end local v0    # "sizeId":I
    :cond_5
    return-void
.end method

.method private static skipShortTermRefPicSets(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;)V
    .locals 7
    .param p0, "bitArray"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;

    .line 356
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v0

    .line 357
    .local v0, "numShortTermRefPicSets":I
    const/4 v1, 0x0

    .line 363
    .local v1, "interRefPicSetPredictionFlag":Z
    const/4 v2, 0x0

    .line 364
    .local v2, "previousNumDeltaPocs":I
    const/4 v3, 0x0

    .local v3, "stRpsIdx":I
    :goto_0
    if-ge v3, v0, :cond_6

    .line 365
    if-eqz v3, :cond_0

    .line 366
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBit()Z

    move-result v1

    .line 368
    :cond_0
    if-eqz v1, :cond_3

    .line 369
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->skipBit()V

    .line 370
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 371
    const/4 v4, 0x0

    .local v4, "j":I
    :goto_1
    if-gt v4, v2, :cond_2

    .line 372
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readBit()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 373
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->skipBit()V

    .line 371
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .end local v4    # "j":I
    :cond_2
    goto :goto_4

    .line 377
    :cond_3
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v4

    .line 378
    .local v4, "numNegativePics":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    move-result v5

    .line 379
    .local v5, "numPositivePics":I
    add-int v2, v4, v5

    .line 380
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_2
    if-ge v6, v4, :cond_4

    .line 381
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 382
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->skipBit()V

    .line 380
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 384
    .end local v6    # "i":I
    :cond_4
    const/4 v6, 0x0

    .restart local v6    # "i":I
    :goto_3
    if-ge v6, v5, :cond_5

    .line 385
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->readUnsignedExpGolombCodedInt()I

    .line 386
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableNalUnitBitArray;->skipBit()V

    .line 384
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 364
    .end local v4    # "numNegativePics":I
    .end local v5    # "numPositivePics":I
    .end local v6    # "i":I
    :cond_5
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 390
    .end local v3    # "stRpsIdx":I
    :cond_6
    return-void
.end method

.method private startNalUnit(JIIJ)V
    .locals 8
    .param p1, "position"    # J
    .param p3, "offset"    # I
    .param p4, "nalUnitType"    # I
    .param p5, "pesTimeUs"    # J

    .line 164
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->hasOutputFormat:Z

    if-eqz v0, :cond_0

    .line 165
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->sampleReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader$SampleReader;

    move-wide v2, p1

    move v4, p3

    move v5, p4

    move-wide v6, p5

    .end local p1    # "position":J
    .end local p3    # "offset":I
    .end local p4    # "nalUnitType":I
    .end local p5    # "pesTimeUs":J
    .local v2, "position":J
    .local v4, "offset":I
    .local v5, "nalUnitType":I
    .local v6, "pesTimeUs":J
    invoke-virtual/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader$SampleReader;->startNalUnit(JIIJ)V

    goto :goto_0

    .line 167
    .end local v2    # "position":J
    .end local v4    # "offset":I
    .end local v5    # "nalUnitType":I
    .end local v6    # "pesTimeUs":J
    .restart local p1    # "position":J
    .restart local p3    # "offset":I
    .restart local p4    # "nalUnitType":I
    .restart local p5    # "pesTimeUs":J
    :cond_0
    move-wide v2, p1

    move v4, p3

    move v5, p4

    move-wide v6, p5

    .end local p1    # "position":J
    .end local p3    # "offset":I
    .end local p4    # "nalUnitType":I
    .end local p5    # "pesTimeUs":J
    .restart local v2    # "position":J
    .restart local v4    # "offset":I
    .restart local v5    # "nalUnitType":I
    .restart local v6    # "pesTimeUs":J
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->vps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {p1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->startNalUnit(I)V

    .line 168
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {p1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->startNalUnit(I)V

    .line 169
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {p1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->startNalUnit(I)V

    .line 171
    :goto_0
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->prefixSei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {p1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->startNalUnit(I)V

    .line 172
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->suffixSei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {p1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->startNalUnit(I)V

    .line 173
    return-void
.end method


# virtual methods
.method public consume(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V
    .locals 13
    .param p1, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 114
    nop

    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v1

    if-lez v1, :cond_4

    .line 115
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v1

    .line 116
    .local v1, "offset":I
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v7

    .line 117
    .local v7, "limit":I
    iget-object v8, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    .line 120
    .local v8, "dataArray":[B
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->totalBytesWritten:J

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v4

    int-to-long v4, v4

    add-long/2addr v2, v4

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->totalBytesWritten:J

    .line 121
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v3

    invoke-interface {v2, p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;->sampleData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    move v9, v1

    .line 124
    .end local v1    # "offset":I
    .local v9, "offset":I
    :goto_1
    if-ge v9, v7, :cond_3

    .line 125
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->prefixFlags:[Z

    invoke-static {v8, v9, v7, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->findNalUnit([BII[Z)I

    move-result v10

    .line 127
    .local v10, "nalUnitOffset":I
    if-ne v10, v7, :cond_0

    .line 129
    invoke-direct {p0, v8, v9, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->nalUnitData([BII)V

    .line 130
    return-void

    .line 134
    :cond_0
    invoke-static {v8, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->getH265NalUnitType([BI)I

    move-result v11

    .line 138
    .local v11, "nalUnitType":I
    sub-int v12, v10, v9

    .line 139
    .local v12, "lengthToNalUnit":I
    if-lez v12, :cond_1

    .line 140
    invoke-direct {p0, v8, v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->nalUnitData([BII)V

    .line 143
    :cond_1
    sub-int v3, v7, v10

    .line 144
    .local v3, "bytesWrittenPastPosition":I
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->totalBytesWritten:J

    int-to-long v4, v3

    sub-long/2addr v1, v4

    .line 148
    .local v1, "absolutePosition":J
    nop

    .line 149
    if-gez v12, :cond_2

    neg-int v4, v12

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    :goto_2
    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->pesTimeUs:J

    .line 148
    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->endNalUnit(JIIJ)V

    .line 151
    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->pesTimeUs:J

    move v4, v11

    .end local v11    # "nalUnitType":I
    .local v4, "nalUnitType":I
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->startNalUnit(JIIJ)V

    .line 153
    add-int/lit8 v9, v10, 0x3

    .line 154
    .end local v1    # "absolutePosition":J
    .end local v3    # "bytesWrittenPastPosition":I
    .end local v4    # "nalUnitType":I
    .end local v10    # "nalUnitOffset":I
    .end local v12    # "lengthToNalUnit":I
    goto :goto_1

    .line 155
    .end local v7    # "limit":I
    .end local v8    # "dataArray":[B
    .end local v9    # "offset":I
    :cond_3
    goto :goto_0

    .line 156
    :cond_4
    return-void
.end method

.method public createTracks(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;)V
    .locals 2
    .param p1, "extractorOutput"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;
    .param p2, "idGenerator"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;

    .line 99
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;->generateNewId()V

    .line 100
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;->getFormatId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->formatId:Ljava/lang/String;

    .line 101
    invoke-virtual {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;->getTrackId()I

    move-result v0

    const/4 v1, 0x2

    invoke-interface {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;->track(II)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    .line 102
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader$SampleReader;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->output:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader$SampleReader;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/TrackOutput;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->sampleReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader$SampleReader;

    .line 103
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->seiReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/SeiReader;->createTracks(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$TrackIdGenerator;)V

    .line 104
    return-void
.end method

.method public packetFinished()V
    .locals 0

    .line 161
    return-void
.end method

.method public packetStarted(JI)V
    .locals 0
    .param p1, "pesTimeUs"    # J
    .param p3, "flags"    # I

    .line 109
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->pesTimeUs:J

    .line 110
    return-void
.end method

.method public seek()V
    .locals 2

    .line 87
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->prefixFlags:[Z

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/NalUnitUtil;->clearPrefixFlags([Z)V

    .line 88
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->vps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->reset()V

    .line 89
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->sps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->reset()V

    .line 90
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->pps:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->reset()V

    .line 91
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->prefixSei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->reset()V

    .line 92
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->suffixSei:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/NalUnitTargetBuffer;->reset()V

    .line 93
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->sampleReader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader$SampleReader;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader$SampleReader;->reset()V

    .line 94
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/H265Reader;->totalBytesWritten:J

    .line 95
    return-void
.end method
