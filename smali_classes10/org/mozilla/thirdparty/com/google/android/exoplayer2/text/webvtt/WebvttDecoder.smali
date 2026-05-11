.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;
.source "WebvttDecoder.java"


# static fields
.field private static final COMMENT_START:Ljava/lang/String; = "NOTE"

.field private static final EVENT_COMMENT:I = 0x1

.field private static final EVENT_CUE:I = 0x3

.field private static final EVENT_END_OF_FILE:I = 0x0

.field private static final EVENT_NONE:I = -0x1

.field private static final EVENT_STYLE_BLOCK:I = 0x2

.field private static final STYLE_START:Ljava/lang/String; = "STYLE"


# instance fields
.field private final cssParser:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/CssParser;

.field private final cueParser:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCueParser;

.field private final definedStyles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCssStyle;",
            ">;"
        }
    .end annotation
.end field

.field private final parsableWebvttData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final webvttCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 50
    const-string v0, "WebvttDecoder"

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;-><init>(Ljava/lang/String;)V

    .line 51
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCueParser;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCueParser;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->cueParser:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCueParser;

    .line 52
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->parsableWebvttData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 53
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->webvttCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;

    .line 54
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/CssParser;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/CssParser;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->cssParser:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/CssParser;

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->definedStyles:Ljava/util/List;

    .line 56
    return-void
.end method

.method private static getNextEvent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)I
    .locals 4
    .param p0, "parsableWebvttData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 102
    const/4 v0, -0x1

    .line 103
    .local v0, "foundEvent":I
    const/4 v1, 0x0

    .line 104
    .local v1, "currentInputPosition":I
    :goto_0
    const/4 v2, -0x1

    if-ne v0, v2, :cond_3

    .line 105
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v1

    .line 106
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLine()Ljava/lang/String;

    move-result-object v2

    .line 107
    .local v2, "line":Ljava/lang/String;
    if-nez v2, :cond_0

    .line 108
    const/4 v0, 0x0

    goto :goto_1

    .line 109
    :cond_0
    const-string v3, "STYLE"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 110
    const/4 v0, 0x2

    goto :goto_1

    .line 111
    :cond_1
    const-string v3, "NOTE"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 112
    const/4 v0, 0x1

    goto :goto_1

    .line 114
    :cond_2
    const/4 v0, 0x3

    .line 116
    .end local v2    # "line":Ljava/lang/String;
    :goto_1
    goto :goto_0

    .line 117
    :cond_3
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 118
    return v0
.end method

.method private static skipComment(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V
    .locals 1
    .param p0, "parsableWebvttData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 122
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLine()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 123
    :cond_0
    return-void
.end method


# virtual methods
.method protected decode([BIZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;
    .locals 6
    .param p1, "bytes"    # [B
    .param p2, "length"    # I
    .param p3, "reset"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->parsableWebvttData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset([BI)V

    .line 63
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->webvttCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->reset()V

    .line 64
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->definedStyles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 68
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->parsableWebvttData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttParserUtil;->validateWebvttHeaderLine(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException; {:try_start_0 .. :try_end_0} :catch_0

    .line 71
    nop

    .line 72
    :goto_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->parsableWebvttData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLine()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 75
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 76
    .local v0, "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue;>;"
    :cond_1
    :goto_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->parsableWebvttData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->getNextEvent(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)I

    move-result v1

    move v2, v1

    .local v2, "event":I
    if-eqz v1, :cond_5

    .line 77
    const/4 v1, 0x1

    if-ne v2, v1, :cond_2

    .line 78
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->parsableWebvttData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->skipComment(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V

    goto :goto_1

    .line 79
    :cond_2
    const/4 v1, 0x2

    if-ne v2, v1, :cond_4

    .line 80
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 83
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->parsableWebvttData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLine()Ljava/lang/String;

    .line 84
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->definedStyles:Ljava/util/List;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->cssParser:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/CssParser;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->parsableWebvttData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/CssParser;->parseBlock(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    .line 81
    :cond_3
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;

    const-string v3, "A style block was found after the first cue."

    invoke-direct {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 85
    :cond_4
    const/4 v1, 0x3

    if-ne v2, v1, :cond_1

    .line 86
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->cueParser:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCueParser;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->parsableWebvttData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->webvttCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->definedStyles:Ljava/util/List;

    invoke-virtual {v1, v3, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCueParser;->parseCue(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 87
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->webvttCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 88
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttDecoder;->webvttCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->reset()V

    goto :goto_1

    .line 92
    :cond_5
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttSubtitle;

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttSubtitle;-><init>(Ljava/util/List;)V

    return-object v1

    .line 69
    .end local v0    # "subtitles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue;>;"
    .end local v2    # "event":I
    :catch_0
    move-exception v0

    .line 70
    .local v0, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/ParserException;
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method
