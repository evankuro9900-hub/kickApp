.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;
.source "SsaDecoder.java"


# static fields
.field private static final DEFAULT_MARGIN:F = 0.05f

.field private static final DIALOGUE_LINE_PREFIX:Ljava/lang/String; = "Dialogue:"

.field static final FORMAT_LINE_PREFIX:Ljava/lang/String; = "Format:"

.field private static final SSA_TIMECODE_PATTERN:Ljava/util/regex/Pattern;

.field static final STYLE_LINE_PREFIX:Ljava/lang/String; = "Style:"

.field private static final TAG:Ljava/lang/String; = "SsaDecoder"


# instance fields
.field private final dialogueFormatFromInitializationData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDialogueFormat;

.field private final haveInitializationData:Z

.field private screenHeight:F

.field private screenWidth:F

.field private styles:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    nop

    .line 44
    const-string v0, "(?:(\\d+):)?(\\d+):(\\d+)[:.](\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->SSA_TIMECODE_PATTERN:Ljava/util/regex/Pattern;

    .line 43
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 71
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;-><init>(Ljava/util/List;)V

    .line 72
    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[B>;)V"
        }
    .end annotation

    .line 84
    .local p1, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    const-string v0, "SsaDecoder"

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;-><init>(Ljava/lang/String;)V

    .line 85
    const v0, -0x800001

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->screenWidth:F

    .line 86
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->screenHeight:F

    .line 88
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 89
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->haveInitializationData:Z

    .line 90
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->fromUtf8Bytes([B)Ljava/lang/String;

    move-result-object v0

    .line 91
    .local v0, "formatLine":Ljava/lang/String;
    const-string v2, "Format:"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 92
    nop

    .line 93
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDialogueFormat;->fromFormatLine(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDialogueFormat;

    move-result-object v2

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDialogueFormat;

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->dialogueFormatFromInitializationData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDialogueFormat;

    .line 94
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-direct {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([B)V

    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->parseHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V

    .line 95
    .end local v0    # "formatLine":Ljava/lang/String;
    goto :goto_0

    .line 96
    :cond_0
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->haveInitializationData:Z

    .line 97
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->dialogueFormatFromInitializationData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDialogueFormat;

    .line 99
    :goto_0
    return-void
.end method

.method private static addCuePlacerholderByTime(JLjava/util/List;Ljava/util/List;)I
    .locals 4
    .param p0, "timeUs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;",
            ">;>;)I"
        }
    .end annotation

    .line 428
    .local p2, "sortedCueTimesUs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    .local p3, "cues":Ljava/util/List;, "Ljava/util/List<Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;>;>;"
    const/4 v0, 0x0

    .line 429
    .local v0, "insertionIndex":I
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_0
    if-ltz v1, :cond_2

    .line 430
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    cmp-long v2, v2, p0

    if-nez v2, :cond_0

    .line 431
    return v1

    .line 434
    :cond_0
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    cmp-long v2, v2, p0

    if-gez v2, :cond_1

    .line 435
    add-int/lit8 v0, v1, 0x1

    .line 436
    goto :goto_1

    .line 429
    :cond_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 439
    .end local v1    # "i":I
    :cond_2
    :goto_1
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 441
    nop

    .line 443
    new-instance v1, Ljava/util/ArrayList;

    if-nez v0, :cond_3

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    goto :goto_2

    :cond_3
    add-int/lit8 v2, v0, -0x1

    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 441
    :goto_2
    invoke-interface {p3, v0, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 444
    return v0
.end method

.method private static computeDefaultLineOrPosition(I)F
    .locals 1
    .param p0, "anchor"    # I

    .line 407
    packed-switch p0, :pswitch_data_0

    .line 416
    const v0, -0x800001

    return v0

    .line 413
    :pswitch_0
    const v0, 0x3f733333    # 0.95f

    return v0

    .line 411
    :pswitch_1
    const/high16 v0, 0x3f000000    # 0.5f

    return v0

    .line 409
    :pswitch_2
    const v0, 0x3d4ccccd    # 0.05f

    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static createCue(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Overrides;FF)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;
    .locals 10
    .param p0, "text"    # Ljava/lang/String;
    .param p1, "style"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;
    .param p2, "styleOverrides"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Overrides;
    .param p3, "screenWidth"    # F
    .param p4, "screenHeight"    # F

    .line 303
    iget v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Overrides;->alignment:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 304
    iget v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Overrides;->alignment:I

    .local v0, "alignment":I
    goto :goto_0

    .line 305
    .end local v0    # "alignment":I
    :cond_0
    if-eqz p1, :cond_1

    .line 306
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;->alignment:I

    .restart local v0    # "alignment":I
    goto :goto_0

    .line 308
    .end local v0    # "alignment":I
    :cond_1
    const/4 v0, -0x1

    .line 310
    .restart local v0    # "alignment":I
    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->toPositionAnchor(I)I

    move-result v8

    .line 311
    .local v8, "positionAnchor":I
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->toLineAnchor(I)I

    move-result v6

    .line 315
    .local v6, "lineAnchor":I
    iget-object v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Overrides;->position:Landroid/graphics/PointF;

    if-eqz v1, :cond_2

    const v1, -0x800001

    cmpl-float v2, p4, v1

    if-eqz v2, :cond_2

    cmpl-float v1, p3, v1

    if-eqz v1, :cond_2

    .line 318
    iget-object v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Overrides;->position:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    div-float/2addr v1, p3

    .line 319
    .local v1, "position":F
    iget-object v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Overrides;->position:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    div-float/2addr v2, p4

    move v7, v1

    move v4, v2

    .local v2, "line":F
    goto :goto_1

    .line 322
    .end local v1    # "position":F
    .end local v2    # "line":F
    :cond_2
    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->computeDefaultLineOrPosition(I)F

    move-result v1

    .line 323
    .restart local v1    # "position":F
    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->computeDefaultLineOrPosition(I)F

    move-result v2

    move v7, v1

    move v4, v2

    .line 326
    .end local v1    # "position":F
    .local v4, "line":F
    .local v7, "position":F
    :goto_1
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;

    .line 328
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->toTextAlignment(I)Landroid/text/Layout$Alignment;

    move-result-object v3

    const/4 v5, 0x0

    const v9, -0x800001

    move-object v2, p0

    .end local p0    # "text":Ljava/lang/String;
    .local v2, "text":Ljava/lang/String;
    invoke-direct/range {v1 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;-><init>(Ljava/lang/CharSequence;Landroid/text/Layout$Alignment;FIIFIF)V

    .line 326
    return-object v1
.end method

.method private parseDialogueLine(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDialogueFormat;Ljava/util/List;Ljava/util/List;)V
    .locals 18
    .param p1, "dialogueLine"    # Ljava/lang/String;
    .param p2, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDialogueFormat;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDialogueFormat;",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;",
            ">;>;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 236
    .local p3, "cues":Ljava/util/List;, "Ljava/util/List<Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;>;>;"
    .local p4, "cueTimesUs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    const-string v5, "Dialogue:"

    invoke-virtual {v1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 237
    nop

    .line 238
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, ","

    iget v7, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDialogueFormat;->length:I

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    .line 239
    .local v5, "lineValues":[Ljava/lang/String;
    array-length v6, v5

    iget v7, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDialogueFormat;->length:I

    const-string v8, "SsaDecoder"

    if-eq v6, v7, :cond_0

    .line 240
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Skipping dialogue line with fewer columns than format: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    return-void

    .line 244
    :cond_0
    iget v6, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDialogueFormat;->startTimeIndex:I

    aget-object v6, v5, v6

    invoke-static {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->parseTimecodeUs(Ljava/lang/String;)J

    move-result-wide v6

    .line 245
    .local v6, "startTimeUs":J
    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v11, v6, v9

    const-string v12, "Skipping invalid timing: "

    if-nez v11, :cond_1

    .line 246
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    return-void

    .line 250
    :cond_1
    iget v11, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDialogueFormat;->endTimeIndex:I

    aget-object v11, v5, v11

    invoke-static {v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->parseTimecodeUs(Ljava/lang/String;)J

    move-result-wide v13

    .line 251
    .local v13, "endTimeUs":J
    cmp-long v9, v13, v9

    if-nez v9, :cond_2

    .line 252
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    return-void

    .line 258
    :cond_2
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->styles:Ljava/util/Map;

    if-eqz v8, :cond_3

    iget v8, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDialogueFormat;->styleIndex:I

    const/4 v9, -0x1

    if-eq v8, v9, :cond_3

    .line 259
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->styles:Ljava/util/Map;

    iget v9, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDialogueFormat;->styleIndex:I

    aget-object v9, v5, v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;

    goto :goto_0

    .line 260
    :cond_3
    const/4 v8, 0x0

    :goto_0
    nop

    .line 261
    .local v8, "style":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;
    iget v9, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDialogueFormat;->textIndex:I

    aget-object v9, v5, v9

    .line 262
    .local v9, "rawText":Ljava/lang/String;
    invoke-static {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Overrides;->parseFromDialogue(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Overrides;

    move-result-object v10

    .line 263
    .local v10, "styleOverrides":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Overrides;
    nop

    .line 264
    invoke-static {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Overrides;->stripStyleOverrides(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 265
    const-string v12, "\\\\N"

    const-string v15, "\n"

    invoke-virtual {v11, v12, v15}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 266
    const-string v12, "\\\\n"

    invoke-virtual {v11, v12, v15}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 267
    .local v11, "text":Ljava/lang/String;
    iget v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->screenWidth:F

    iget v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->screenHeight:F

    invoke-static {v11, v8, v10, v12, v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->createCue(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Overrides;FF)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;

    move-result-object v12

    .line 269
    .local v12, "cue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;
    invoke-static {v6, v7, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->addCuePlacerholderByTime(JLjava/util/List;Ljava/util/List;)I

    move-result v15

    .line 270
    .local v15, "startTimeIndex":I
    invoke-static {v13, v14, v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->addCuePlacerholderByTime(JLjava/util/List;Ljava/util/List;)I

    move-result v0

    .line 272
    .local v0, "endTimeIndex":I
    move/from16 v16, v15

    move/from16 v1, v16

    .local v1, "i":I
    :goto_1
    if-ge v1, v0, :cond_4

    .line 273
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    move/from16 v17, v0

    .end local v0    # "endTimeIndex":I
    .local v17, "endTimeIndex":I
    move-object/from16 v0, v16

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 272
    add-int/lit8 v1, v1, 0x1

    move/from16 v0, v17

    goto :goto_1

    .line 275
    .end local v1    # "i":I
    .end local v17    # "endTimeIndex":I
    .restart local v0    # "endTimeIndex":I
    :cond_4
    return-void
.end method

.method private parseEventBody(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Ljava/util/List;Ljava/util/List;)V
    .locals 4
    .param p1, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;",
            ">;>;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 211
    .local p2, "cues":Ljava/util/List;, "Ljava/util/List<Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;>;>;"
    .local p3, "cueTimesUs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->haveInitializationData:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->dialogueFormatFromInitializationData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDialogueFormat;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 213
    .local v0, "format":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDialogueFormat;
    :cond_1
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLine()Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    .local v2, "currentLine":Ljava/lang/String;
    if-eqz v1, :cond_4

    .line 214
    const-string v1, "Format:"

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 215
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDialogueFormat;->fromFormatLine(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDialogueFormat;

    move-result-object v0

    goto :goto_0

    .line 216
    :cond_2
    const-string v1, "Dialogue:"

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 217
    if-nez v0, :cond_3

    .line 218
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Skipping dialogue line before complete format: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "SsaDecoder"

    invoke-static {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    goto :goto_0

    .line 221
    :cond_3
    invoke-direct {p0, v2, v0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->parseDialogueLine(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDialogueFormat;Ljava/util/List;Ljava/util/List;)V

    goto :goto_0

    .line 224
    :cond_4
    return-void
.end method

.method private parseHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V
    .locals 3
    .param p1, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 121
    nop

    :cond_0
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLine()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .local v1, "currentLine":Ljava/lang/String;
    if-eqz v0, :cond_4

    .line 122
    const-string v0, "[Script Info]"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 123
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->parseScriptInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V

    goto :goto_0

    .line 124
    :cond_1
    const-string v0, "[V4+ Styles]"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 125
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->parseStyles(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->styles:Ljava/util/Map;

    goto :goto_0

    .line 126
    :cond_2
    const-string v0, "[V4 Styles]"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 127
    const-string v0, "SsaDecoder"

    const-string v2, "[V4 Styles] are not supported"

    invoke-static {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 128
    :cond_3
    const-string v0, "[Events]"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 130
    return-void

    .line 133
    :cond_4
    return-void
.end method

.method private parseScriptInfo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V
    .locals 6
    .param p1, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 146
    nop

    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLine()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .local v1, "currentLine":Ljava/lang/String;
    if-eqz v0, :cond_3

    .line 147
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->peekUnsignedByte()I

    move-result v0

    const/16 v2, 0x5b

    if-eq v0, v2, :cond_3

    .line 148
    :cond_0
    const-string v0, ":"

    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 149
    .local v0, "infoNameAndValue":[Ljava/lang/String;
    array-length v2, v0

    const/4 v3, 0x2

    if-eq v2, v3, :cond_1

    .line 150
    goto :goto_0

    .line 152
    :cond_1
    const/4 v2, 0x0

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->toLowerInvariant(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, 0x1

    packed-switch v4, :pswitch_data_0

    :cond_2
    goto :goto_1

    :pswitch_0
    const-string v2, "playresy"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    move v2, v5

    goto :goto_2

    :pswitch_1
    const-string v4, "playresx"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_2

    :goto_1
    const/4 v2, -0x1

    :goto_2
    packed-switch v2, :pswitch_data_1

    goto :goto_3

    .line 162
    :pswitch_2
    :try_start_0
    aget-object v2, v0, v5

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->screenHeight:F
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 165
    goto :goto_3

    .line 163
    :catch_0
    move-exception v2

    goto :goto_3

    .line 155
    :pswitch_3
    :try_start_1
    aget-object v2, v0, v5

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->screenWidth:F
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 158
    goto :goto_3

    .line 156
    :catch_1
    move-exception v2

    .line 159
    nop

    .line 168
    .end local v0    # "infoNameAndValue":[Ljava/lang/String;
    :goto_3
    goto :goto_0

    .line 169
    :cond_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x70092d0c
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method

.method private static parseStyles(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Ljava/util/Map;
    .locals 5
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;",
            ">;"
        }
    .end annotation

    .line 181
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 182
    .local v0, "styles":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;>;"
    const/4 v1, 0x0

    .line 184
    .local v1, "formatInfo":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Format;
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLine()Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    .local v3, "currentLine":Ljava/lang/String;
    if-eqz v2, :cond_5

    .line 185
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->peekUnsignedByte()I

    move-result v2

    const/16 v4, 0x5b

    if-eq v2, v4, :cond_5

    .line 186
    :cond_1
    const-string v2, "Format:"

    invoke-virtual {v3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 187
    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Format;->fromFormatLine(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Format;

    move-result-object v1

    goto :goto_0

    .line 188
    :cond_2
    const-string v2, "Style:"

    invoke-virtual {v3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 189
    if-nez v1, :cond_3

    .line 190
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Skipping \'Style:\' line before \'Format:\' line: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "SsaDecoder"

    invoke-static {v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 191
    goto :goto_0

    .line 193
    :cond_3
    invoke-static {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;->fromStyleLine(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;

    move-result-object v2

    .line 194
    .local v2, "style":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;
    if-eqz v2, :cond_4

    .line 195
    iget-object v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;->name:Ljava/lang/String;

    invoke-interface {v0, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    .end local v2    # "style":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;
    :cond_4
    goto :goto_0

    .line 199
    :cond_5
    return-object v0
.end method

.method private static parseTimecodeUs(Ljava/lang/String;)J
    .locals 9
    .param p0, "timeString"    # Ljava/lang/String;

    .line 284
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->SSA_TIMECODE_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 285
    .local v0, "matcher":Ljava/util/regex/Matcher;
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-nez v1, :cond_0

    .line 286
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    return-wide v1

    .line 288
    :cond_0
    nop

    .line 289
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    const-wide/16 v3, 0x3c

    mul-long/2addr v1, v3

    mul-long/2addr v1, v3

    const-wide/32 v5, 0xf4240

    mul-long/2addr v1, v5

    .line 290
    .local v1, "timestampUs":J
    const/4 v7, 0x2

    invoke-virtual {v0, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    mul-long/2addr v7, v3

    mul-long/2addr v7, v5

    add-long/2addr v1, v7

    .line 291
    const/4 v3, 0x3

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    mul-long/2addr v3, v5

    add-long/2addr v1, v3

    .line 292
    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    const-wide/16 v5, 0x2710

    mul-long/2addr v3, v5

    add-long/2addr v1, v3

    .line 293
    return-wide v1
.end method

.method private static toLineAnchor(I)I
    .locals 3
    .param p0, "alignment"    # I

    .line 362
    const/high16 v0, -0x80000000

    packed-switch p0, :pswitch_data_0

    .line 378
    :pswitch_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown alignment: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SsaDecoder"

    invoke-static {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 379
    return v0

    .line 374
    :pswitch_1
    const/4 v0, 0x0

    return v0

    .line 370
    :pswitch_2
    const/4 v0, 0x1

    return v0

    .line 366
    :pswitch_3
    const/4 v0, 0x2

    return v0

    .line 376
    :pswitch_4
    return v0

    nop

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method private static toPositionAnchor(I)I
    .locals 3
    .param p0, "alignment"    # I

    .line 385
    const/high16 v0, -0x80000000

    packed-switch p0, :pswitch_data_0

    .line 401
    :pswitch_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown alignment: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SsaDecoder"

    invoke-static {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 402
    return v0

    .line 397
    :pswitch_1
    const/4 v0, 0x2

    return v0

    .line 393
    :pswitch_2
    const/4 v0, 0x1

    return v0

    .line 389
    :pswitch_3
    const/4 v0, 0x0

    return v0

    .line 399
    :pswitch_4
    return v0

    nop

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static toTextAlignment(I)Landroid/text/Layout$Alignment;
    .locals 3
    .param p0, "alignment"    # I

    .line 339
    const/4 v0, 0x0

    packed-switch p0, :pswitch_data_0

    .line 355
    :pswitch_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown alignment: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SsaDecoder"

    invoke-static {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 356
    return-object v0

    .line 351
    :pswitch_1
    sget-object v0, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    return-object v0

    .line 347
    :pswitch_2
    sget-object v0, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    return-object v0

    .line 343
    :pswitch_3
    sget-object v0, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    return-object v0

    .line 353
    :pswitch_4
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method protected decode([BIZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;
    .locals 4
    .param p1, "bytes"    # [B
    .param p2, "length"    # I
    .param p3, "reset"    # Z

    .line 103
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 104
    .local v0, "cues":Ljava/util/List;, "Ljava/util/List<Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;>;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 106
    .local v1, "cueTimesUs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v2, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([BI)V

    .line 107
    .local v2, "data":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->haveInitializationData:Z

    if-nez v3, :cond_0

    .line 108
    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->parseHeader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)V

    .line 110
    :cond_0
    invoke-direct {p0, v2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaDecoder;->parseEventBody(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Ljava/util/List;Ljava/util/List;)V

    .line 111
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaSubtitle;

    invoke-direct {v3, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaSubtitle;-><init>(Ljava/util/List;Ljava/util/List;)V

    return-object v3
.end method
