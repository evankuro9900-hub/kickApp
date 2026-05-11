.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;
.source "PgsDecoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;
    }
.end annotation


# static fields
.field private static final INFLATE_HEADER:B = 0x78t

.field private static final SECTION_TYPE_BITMAP_PICTURE:I = 0x15

.field private static final SECTION_TYPE_END:I = 0x80

.field private static final SECTION_TYPE_IDENTIFIER:I = 0x16

.field private static final SECTION_TYPE_PALETTE:I = 0x14


# instance fields
.field private final buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final cueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;

.field private final inflatedBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private inflater:Ljava/util/zip/Inflater;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 48
    const-string v0, "PgsDecoder"

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;-><init>(Ljava/lang/String;)V

    .line 49
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 50
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder;->inflatedBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 51
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder;->cueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;

    .line 52
    return-void
.end method

.method private maybeInflateData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V
    .locals 2
    .param p1, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 70
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->peekUnsignedByte()I

    move-result v0

    const/16 v1, 0x78

    if-ne v0, v1, :cond_1

    .line 71
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder;->inflater:Ljava/util/zip/Inflater;

    if-nez v0, :cond_0

    .line 72
    new-instance v0, Ljava/util/zip/Inflater;

    invoke-direct {v0}, Ljava/util/zip/Inflater;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder;->inflater:Ljava/util/zip/Inflater;

    .line 74
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder;->inflatedBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder;->inflater:Ljava/util/zip/Inflater;

    invoke-static {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->inflate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Ljava/util/zip/Inflater;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 75
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder;->inflatedBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->data:[B

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder;->inflatedBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset([BI)V

    .line 78
    :cond_1
    return-void
.end method

.method private static readNextSection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;
    .locals 5
    .param p0, "buffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p1, "cueBuilder"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;

    .line 82
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v0

    .line 83
    .local v0, "limit":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    .line 84
    .local v1, "sectionType":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v2

    .line 86
    .local v2, "sectionLength":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v3

    add-int/2addr v3, v2

    .line 87
    .local v3, "nextSectionPosition":I
    if-le v3, v0, :cond_0

    .line 88
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 89
    const/4 v4, 0x0

    return-object v4

    .line 92
    :cond_0
    const/4 v4, 0x0

    .line 93
    .local v4, "cue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;
    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    .line 104
    :sswitch_0
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;

    move-result-object v4

    .line 105
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->reset()V

    .line 106
    goto :goto_0

    .line 101
    :sswitch_1
    invoke-static {p1, p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 102
    goto :goto_0

    .line 98
    :sswitch_2
    invoke-static {p1, p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 99
    goto :goto_0

    .line 95
    :sswitch_3
    invoke-static {p1, p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;I)V

    .line 96
    nop

    .line 111
    :goto_0
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 112
    return-object v4

    nop

    :sswitch_data_0
    .sparse-switch
        0x14 -> :sswitch_3
        0x15 -> :sswitch_2
        0x16 -> :sswitch_1
        0x80 -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method protected decode([BIZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;
    .locals 3
    .param p1, "data"    # [B
    .param p2, "size"    # I
    .param p3, "reset"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset([BI)V

    .line 57
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder;->maybeInflateData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V

    .line 58
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder;->cueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;->reset()V

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 60
    .local v0, "cues":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;>;"
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_1

    .line 61
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder;->buffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder;->cueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;

    invoke-static {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder;->readNextSection(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsDecoder$CueBuilder;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;

    move-result-object v1

    .line 62
    .local v1, "cue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;
    if-eqz v1, :cond_0

    .line 63
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 65
    .end local v1    # "cue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;
    :cond_0
    goto :goto_0

    .line 66
    :cond_1
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsSubtitle;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/pgs/PgsSubtitle;-><init>(Ljava/util/List;)V

    return-object v1
.end method
