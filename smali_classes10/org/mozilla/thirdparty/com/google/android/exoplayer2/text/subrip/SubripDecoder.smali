.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripDecoder;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;
.source "SubripDecoder.java"


# static fields
.field private static final ALIGN_BOTTOM_LEFT:Ljava/lang/String; = "{\\an1}"

.field private static final ALIGN_BOTTOM_MID:Ljava/lang/String; = "{\\an2}"

.field private static final ALIGN_BOTTOM_RIGHT:Ljava/lang/String; = "{\\an3}"

.field private static final ALIGN_MID_LEFT:Ljava/lang/String; = "{\\an4}"

.field private static final ALIGN_MID_MID:Ljava/lang/String; = "{\\an5}"

.field private static final ALIGN_MID_RIGHT:Ljava/lang/String; = "{\\an6}"

.field private static final ALIGN_TOP_LEFT:Ljava/lang/String; = "{\\an7}"

.field private static final ALIGN_TOP_MID:Ljava/lang/String; = "{\\an8}"

.field private static final ALIGN_TOP_RIGHT:Ljava/lang/String; = "{\\an9}"

.field private static final END_FRACTION:F = 0.92f

.field private static final MID_FRACTION:F = 0.5f

.field private static final START_FRACTION:F = 0.08f

.field private static final SUBRIP_ALIGNMENT_TAG:Ljava/lang/String; = "\\{\\\\an[1-9]\\}"

.field private static final SUBRIP_TAG_PATTERN:Ljava/util/regex/Pattern;

.field private static final SUBRIP_TIMECODE:Ljava/lang/String; = "(?:(\\d+):)?(\\d+):(\\d+)(?:,(\\d+))?"

.field private static final SUBRIP_TIMING_LINE:Ljava/util/regex/Pattern;

.field private static final TAG:Ljava/lang/String; = "SubripDecoder"


# instance fields
.field private final tags:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final textBuilder:Ljava/lang/StringBuilder;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 46
    nop

    .line 47
    const-string v0, "\\s*((?:(\\d+):)?(\\d+):(\\d+)(?:,(\\d+))?)\\s*-->\\s*((?:(\\d+):)?(\\d+):(\\d+)(?:,(\\d+))?)\\s*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripDecoder;->SUBRIP_TIMING_LINE:Ljava/util/regex/Pattern;

    .line 50
    const-string v0, "\\{\\\\.*?\\}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripDecoder;->SUBRIP_TAG_PATTERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 68
    const-string v0, "SubripDecoder"

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;-><init>(Ljava/lang/String;)V

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripDecoder;->textBuilder:Ljava/lang/StringBuilder;

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripDecoder;->tags:Ljava/util/ArrayList;

    .line 71
    return-void
.end method

.method private buildCue(Landroid/text/Spanned;Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;
    .locals 18
    .param p1, "text"    # Landroid/text/Spanned;
    .param p2, "alignmentTag"    # Ljava/lang/String;

    .line 176
    move-object/from16 v0, p2

    if-nez v0, :cond_0

    .line 177
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;

    move-object/from16 v3, p1

    invoke-direct {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;-><init>(Ljava/lang/CharSequence;)V

    return-object v1

    .line 182
    :cond_0
    move-object/from16 v3, p1

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v8, 0x1

    const/4 v9, 0x3

    const/4 v10, 0x6

    const/4 v11, 0x0

    const-string/jumbo v12, "{\\an9}"

    const-string/jumbo v13, "{\\an8}"

    const-string/jumbo v14, "{\\an7}"

    const-string/jumbo v15, "{\\an6}"

    const-string/jumbo v2, "{\\an5}"

    const-string/jumbo v4, "{\\an4}"

    const-string/jumbo v5, "{\\an3}"

    const-string/jumbo v6, "{\\an2}"

    const-string/jumbo v7, "{\\an1}"

    const/16 v16, -0x1

    sparse-switch v1, :sswitch_data_0

    :cond_1
    goto :goto_0

    :sswitch_0
    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x5

    goto :goto_1

    :sswitch_1
    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x8

    goto :goto_1

    :sswitch_2
    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x2

    goto :goto_1

    :sswitch_3
    invoke-virtual {v0, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x4

    goto :goto_1

    :sswitch_4
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x7

    goto :goto_1

    :sswitch_5
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v8

    goto :goto_1

    :sswitch_6
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v9

    goto :goto_1

    :sswitch_7
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v10

    goto :goto_1

    :sswitch_8
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v11

    goto :goto_1

    :goto_0
    move/from16 v1, v16

    :goto_1
    packed-switch v1, :pswitch_data_0

    .line 197
    const/4 v1, 0x1

    .local v1, "positionAnchor":I
    goto :goto_2

    .line 191
    .end local v1    # "positionAnchor":I
    :pswitch_0
    const/4 v1, 0x2

    .line 192
    .restart local v1    # "positionAnchor":I
    goto :goto_2

    .line 186
    .end local v1    # "positionAnchor":I
    :pswitch_1
    const/4 v1, 0x0

    .line 187
    .restart local v1    # "positionAnchor":I
    nop

    .line 203
    :goto_2
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v17

    sparse-switch v17, :sswitch_data_1

    :cond_2
    goto :goto_3

    :sswitch_9
    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x5

    goto :goto_4

    :sswitch_a
    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x4

    goto :goto_4

    :sswitch_b
    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    move v2, v9

    goto :goto_4

    :sswitch_c
    invoke-virtual {v0, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0x8

    goto :goto_4

    :sswitch_d
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x7

    goto :goto_4

    :sswitch_e
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    move v2, v10

    goto :goto_4

    :sswitch_f
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x2

    goto :goto_4

    :sswitch_10
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    move v2, v8

    goto :goto_4

    :sswitch_11
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    move v2, v11

    goto :goto_4

    :goto_3
    move/from16 v2, v16

    :goto_4
    packed-switch v2, :pswitch_data_1

    .line 218
    const/4 v2, 0x1

    move v7, v2

    .local v2, "lineAnchor":I
    goto :goto_5

    .line 212
    .end local v2    # "lineAnchor":I
    :pswitch_2
    const/4 v2, 0x0

    .line 213
    .restart local v2    # "lineAnchor":I
    move v7, v2

    goto :goto_5

    .line 207
    .end local v2    # "lineAnchor":I
    :pswitch_3
    const/4 v2, 0x2

    .line 208
    .restart local v2    # "lineAnchor":I
    move v7, v2

    .line 222
    .end local v2    # "lineAnchor":I
    .local v7, "lineAnchor":I
    :goto_5
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;

    .line 225
    invoke-static {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripDecoder;->getFractionalPositionForAnchorType(I)F

    move-result v5

    .line 228
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripDecoder;->getFractionalPositionForAnchorType(I)F

    move-result v8

    const v10, -0x800001

    const/4 v4, 0x0

    const/4 v6, 0x0

    move v9, v1

    .end local v1    # "positionAnchor":I
    .local v9, "positionAnchor":I
    invoke-direct/range {v2 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;-><init>(Ljava/lang/CharSequence;Landroid/text/Layout$Alignment;FIIFIF)V

    .line 222
    return-object v2

    nop

    :sswitch_data_0
    .sparse-switch
        -0x28ddbde6 -> :sswitch_8
        -0x28ddbdc7 -> :sswitch_7
        -0x28ddbda8 -> :sswitch_6
        -0x28ddbd89 -> :sswitch_5
        -0x28ddbd6a -> :sswitch_4
        -0x28ddbd4b -> :sswitch_3
        -0x28ddbd2c -> :sswitch_2
        -0x28ddbd0d -> :sswitch_1
        -0x28ddbcee -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :sswitch_data_1
    .sparse-switch
        -0x28ddbde6 -> :sswitch_11
        -0x28ddbdc7 -> :sswitch_10
        -0x28ddbda8 -> :sswitch_f
        -0x28ddbd89 -> :sswitch_e
        -0x28ddbd6a -> :sswitch_d
        -0x28ddbd4b -> :sswitch_c
        -0x28ddbd2c -> :sswitch_b
        -0x28ddbd0d -> :sswitch_a
        -0x28ddbcee -> :sswitch_9
    .end sparse-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method static getFractionalPositionForAnchorType(I)F
    .locals 1
    .param p0, "anchorType"    # I

    .line 246
    packed-switch p0, :pswitch_data_0

    .line 256
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 252
    :pswitch_0
    const v0, 0x3f6b851f    # 0.92f

    return v0

    .line 250
    :pswitch_1
    const/high16 v0, 0x3f000000    # 0.5f

    return v0

    .line 248
    :pswitch_2
    const v0, 0x3da3d70a    # 0.08f

    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static parseTimecode(Ljava/util/regex/Matcher;I)J
    .locals 9
    .param p0, "matcher"    # Ljava/util/regex/Matcher;
    .param p1, "groupOffset"    # I

    .line 234
    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    .line 235
    .local v0, "hours":Ljava/lang/String;
    const-wide/16 v1, 0x3c

    const-wide/16 v3, 0x3e8

    if-eqz v0, :cond_0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    mul-long/2addr v5, v1

    mul-long/2addr v5, v1

    mul-long/2addr v5, v3

    goto :goto_0

    :cond_0
    const-wide/16 v5, 0x0

    .line 236
    .local v5, "timestampMs":J
    :goto_0
    add-int/lit8 v7, p1, 0x2

    invoke-virtual {p0, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    mul-long/2addr v7, v1

    mul-long/2addr v7, v3

    add-long/2addr v5, v7

    .line 237
    add-int/lit8 v1, p1, 0x3

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    mul-long/2addr v1, v3

    add-long/2addr v5, v1

    .line 238
    add-int/lit8 v1, p1, 0x4

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    .line 239
    .local v1, "millis":Ljava/lang/String;
    if-eqz v1, :cond_1

    .line 240
    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    add-long/2addr v5, v7

    .line 242
    :cond_1
    mul-long/2addr v3, v5

    return-wide v3
.end method

.method private processLine(Ljava/lang/String;Ljava/util/ArrayList;)Ljava/lang/String;
    .locals 8
    .param p1, "line"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 151
    .local p2, "tags":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 153
    const/4 v0, 0x0

    .line 154
    .local v0, "removedCharacterCount":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 155
    .local v1, "processedLine":Ljava/lang/StringBuilder;
    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripDecoder;->SUBRIP_TAG_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 156
    .local v2, "matcher":Ljava/util/regex/Matcher;
    :goto_0
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 157
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v3

    .line 158
    .local v3, "tag":Ljava/lang/String;
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 159
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->start()I

    move-result v4

    sub-int/2addr v4, v0

    .line 160
    .local v4, "start":I
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    .line 161
    .local v5, "tagLength":I
    add-int v6, v4, v5

    const-string v7, ""

    invoke-virtual {v1, v4, v6, v7}, Ljava/lang/StringBuilder;->replace(IILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 162
    add-int/2addr v0, v5

    .line 163
    .end local v3    # "tag":Ljava/lang/String;
    .end local v4    # "start":I
    .end local v5    # "tagLength":I
    goto :goto_0

    .line 165
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method


# virtual methods
.method protected decode([BIZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;
    .locals 11
    .param p1, "bytes"    # [B
    .param p2, "length"    # I
    .param p3, "reset"    # Z

    .line 75
    const-string v0, "SubripDecoder"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 76
    .local v1, "cues":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;>;"
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;

    invoke-direct {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;-><init>()V

    .line 77
    .local v2, "cueTimesUs":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v3, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([BI)V

    .line 80
    .local v3, "subripData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    :goto_0
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLine()Ljava/lang/String;

    move-result-object v4

    move-object v5, v4

    .local v5, "currentLine":Ljava/lang/String;
    if-eqz v4, :cond_7

    .line 81
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_0

    .line 83
    goto :goto_0

    .line 88
    :cond_0
    :try_start_0
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 92
    nop

    .line 95
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLine()Ljava/lang/String;

    move-result-object v5

    .line 96
    if-nez v5, :cond_1

    .line 97
    const-string v4, "Unexpected end"

    invoke-static {v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    goto/16 :goto_4

    .line 101
    :cond_1
    sget-object v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripDecoder;->SUBRIP_TIMING_LINE:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 102
    .local v4, "matcher":Ljava/util/regex/Matcher;
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    if-eqz v6, :cond_6

    .line 103
    const/4 v6, 0x1

    invoke-static {v4, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripDecoder;->parseTimecode(Ljava/util/regex/Matcher;I)J

    move-result-wide v6

    invoke-virtual {v2, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;->add(J)V

    .line 104
    const/4 v6, 0x6

    invoke-static {v4, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripDecoder;->parseTimecode(Ljava/util/regex/Matcher;I)J

    move-result-wide v6

    invoke-virtual {v2, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;->add(J)V

    .line 111
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripDecoder;->textBuilder:Ljava/lang/StringBuilder;

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 112
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripDecoder;->tags:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    .line 113
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLine()Ljava/lang/String;

    move-result-object v5

    .line 114
    :goto_1
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    .line 122
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripDecoder;->textBuilder:Ljava/lang/StringBuilder;

    .line 114
    if-nez v6, :cond_3

    .line 115
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_2

    .line 116
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripDecoder;->textBuilder:Ljava/lang/StringBuilder;

    const-string v7, "<br>"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    :cond_2
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripDecoder;->textBuilder:Ljava/lang/StringBuilder;

    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripDecoder;->tags:Ljava/util/ArrayList;

    invoke-direct {p0, v5, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripDecoder;->processLine(Ljava/lang/String;Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLine()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    .line 122
    :cond_3
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v6

    .line 124
    .local v6, "text":Landroid/text/Spanned;
    const/4 v7, 0x0

    .line 125
    .local v7, "alignmentTag":Ljava/lang/String;
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_2
    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripDecoder;->tags:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v8, v9, :cond_5

    .line 126
    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripDecoder;->tags:Ljava/util/ArrayList;

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 127
    .local v9, "tag":Ljava/lang/String;
    const-string v10, "\\{\\\\an[1-9]\\}"

    invoke-virtual {v9, v10}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_4

    .line 128
    move-object v7, v9

    .line 130
    goto :goto_3

    .line 125
    .end local v9    # "tag":Ljava/lang/String;
    :cond_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 133
    .end local v8    # "i":I
    :cond_5
    :goto_3
    invoke-direct {p0, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripDecoder;->buildCue(Landroid/text/Spanned;Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 134
    sget-object v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 135
    .end local v4    # "matcher":Ljava/util/regex/Matcher;
    .end local v6    # "text":Landroid/text/Spanned;
    .end local v7    # "alignmentTag":Ljava/lang/String;
    goto/16 :goto_0

    .line 106
    .restart local v4    # "matcher":Ljava/util/regex/Matcher;
    :cond_6
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Skipping invalid timing: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    goto/16 :goto_0

    .line 89
    .end local v4    # "matcher":Ljava/util/regex/Matcher;
    :catch_0
    move-exception v4

    .line 90
    .local v4, "e":Ljava/lang/NumberFormatException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Skipping invalid index: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    goto/16 :goto_0

    .line 137
    .end local v4    # "e":Ljava/lang/NumberFormatException;
    :cond_7
    :goto_4
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;

    .line 138
    .local v0, "cuesArray":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 139
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/LongArray;->toArray()[J

    move-result-object v4

    .line 140
    .local v4, "cueTimesUsArray":[J
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripSubtitle;

    invoke-direct {v6, v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/subrip/SubripSubtitle;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;[J)V

    return-object v6
.end method
