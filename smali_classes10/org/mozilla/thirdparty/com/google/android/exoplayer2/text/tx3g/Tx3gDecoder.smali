.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;
.source "Tx3gDecoder.java"


# static fields
.field private static final BOM_UTF16_BE:C = '\ufeff'

.field private static final BOM_UTF16_LE:C = '\ufffe'

.field private static final DEFAULT_COLOR:I = -0x1

.field private static final DEFAULT_FONT_FACE:I = 0x0

.field private static final DEFAULT_FONT_FAMILY:Ljava/lang/String; = "sans-serif"

.field private static final DEFAULT_VERTICAL_PLACEMENT:F = 0.85f

.field private static final FONT_FACE_BOLD:I = 0x1

.field private static final FONT_FACE_ITALIC:I = 0x2

.field private static final FONT_FACE_UNDERLINE:I = 0x4

.field private static final SIZE_ATOM_HEADER:I = 0x8

.field private static final SIZE_BOM_UTF16:I = 0x2

.field private static final SIZE_SHORT:I = 0x2

.field private static final SIZE_STYLE_RECORD:I = 0xc

.field private static final SPAN_PRIORITY_HIGH:I = 0x0

.field private static final SPAN_PRIORITY_LOW:I = 0xff0000

.field private static final TX3G_SERIF:Ljava/lang/String; = "Serif"

.field private static final TYPE_STYL:I = 0x7374796c

.field private static final TYPE_TBOX:I = 0x74626f78


# instance fields
.field private calculatedVideoTrackHeight:I

.field private customVerticalPlacement:Z

.field private defaultColorRgba:I

.field private defaultFontFace:I

.field private defaultFontFamily:Ljava/lang/String;

.field private defaultVerticalPlacement:F

.field private final parsableByteArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[B>;)V"
        }
    .end annotation

    .line 82
    .local p1, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    const-string v0, "Tx3gDecoder"

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;-><init>(Ljava/lang/String;)V

    .line 83
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->parsableByteArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 85
    const v0, 0x3f59999a    # 0.85f

    const-string v1, "sans-serif"

    const/4 v2, 0x0

    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_4

    .line 86
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    array-length v3, v3

    const/16 v5, 0x30

    if-eq v3, v5, :cond_0

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    array-length v3, v3

    const/16 v5, 0x35

    if-ne v3, v5, :cond_4

    .line 87
    :cond_0
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 88
    .local v3, "initializationBytes":[B
    const/16 v5, 0x18

    aget-byte v6, v3, v5

    iput v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->defaultFontFace:I

    .line 89
    const/16 v6, 0x1a

    aget-byte v6, v3, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v5, v6, 0x18

    const/16 v6, 0x1b

    aget-byte v6, v3, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x10

    or-int/2addr v5, v6

    const/16 v6, 0x1c

    aget-byte v6, v3, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v5, v6

    const/16 v6, 0x1d

    aget-byte v6, v3, v6

    and-int/lit16 v6, v6, 0xff

    or-int/2addr v5, v6

    iput v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->defaultColorRgba:I

    .line 93
    array-length v5, v3

    const/16 v6, 0x2b

    sub-int/2addr v5, v6

    .line 94
    invoke-static {v3, v6, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->fromUtf8Bytes([BII)Ljava/lang/String;

    move-result-object v5

    .line 95
    .local v5, "fontFamily":Ljava/lang/String;
    const-string v6, "Serif"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const-string v1, "serif"

    :cond_1
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->defaultFontFamily:Ljava/lang/String;

    .line 97
    const/16 v1, 0x19

    aget-byte v1, v3, v1

    mul-int/lit8 v1, v1, 0x14

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->calculatedVideoTrackHeight:I

    .line 98
    aget-byte v1, v3, v2

    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_2

    move v2, v4

    :cond_2
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->customVerticalPlacement:Z

    .line 99
    iget-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->customVerticalPlacement:Z

    if-eqz v1, :cond_3

    .line 100
    const/16 v0, 0xa

    aget-byte v0, v3, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    const/16 v1, 0xb

    aget-byte v1, v3, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    .line 102
    .local v0, "requestedVerticalPlacement":I
    int-to-float v1, v0

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->calculatedVideoTrackHeight:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->defaultVerticalPlacement:F

    .line 103
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->defaultVerticalPlacement:F

    const/4 v2, 0x0

    const v4, 0x3f733333    # 0.95f

    invoke-static {v1, v2, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(FFF)F

    move-result v1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->defaultVerticalPlacement:F

    .line 104
    .end local v0    # "requestedVerticalPlacement":I
    goto :goto_0

    .line 105
    :cond_3
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->defaultVerticalPlacement:F

    .line 107
    .end local v3    # "initializationBytes":[B
    .end local v5    # "fontFamily":Ljava/lang/String;
    :goto_0
    goto :goto_1

    .line 108
    :cond_4
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->defaultFontFace:I

    .line 109
    const/4 v3, -0x1

    iput v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->defaultColorRgba:I

    .line 110
    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->defaultFontFamily:Ljava/lang/String;

    .line 111
    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->customVerticalPlacement:Z

    .line 112
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->defaultVerticalPlacement:F

    .line 114
    :goto_1
    return-void
.end method

.method private applyStyleRecord(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Landroid/text/SpannableStringBuilder;)V
    .locals 9
    .param p1, "parsableByteArray"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .param p2, "cueText"    # Landroid/text/SpannableStringBuilder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
        }
    .end annotation

    .line 182
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v0

    const/16 v1, 0xc

    const/4 v2, 0x1

    if-lt v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->assertTrue(Z)V

    .line 183
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v6

    .line 184
    .local v6, "start":I
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v7

    .line 185
    .local v7, "end":I
    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 186
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v4

    .line 187
    .local v4, "fontFace":I
    invoke-virtual {p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 188
    invoke-virtual {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 189
    .local v0, "colorRgba":I
    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->defaultFontFace:I

    const/4 v8, 0x0

    move-object v3, p2

    .end local p2    # "cueText":Landroid/text/SpannableStringBuilder;
    .local v3, "cueText":Landroid/text/SpannableStringBuilder;
    invoke-static/range {v3 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->attachFontFace(Landroid/text/SpannableStringBuilder;IIIII)V

    .line 190
    move p2, v4

    .end local v4    # "fontFace":I
    .local p2, "fontFace":I
    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->defaultColorRgba:I

    move v4, v0

    .end local v0    # "colorRgba":I
    .local v4, "colorRgba":I
    invoke-static/range {v3 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->attachColor(Landroid/text/SpannableStringBuilder;IIIII)V

    .line 191
    return-void
.end method

.method private static assertTrue(Z)V
    .locals 2
    .param p0, "checkValue"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
        }
    .end annotation

    .line 237
    if-eqz p0, :cond_0

    .line 240
    return-void

    .line 238
    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;

    const-string v1, "Unexpected subtitle format."

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static attachColor(Landroid/text/SpannableStringBuilder;IIIII)V
    .locals 3
    .param p0, "cueText"    # Landroid/text/SpannableStringBuilder;
    .param p1, "colorRgba"    # I
    .param p2, "defaultColorRgba"    # I
    .param p3, "start"    # I
    .param p4, "end"    # I
    .param p5, "spanPriority"    # I

    .line 220
    if-eq p1, p2, :cond_0

    .line 221
    and-int/lit16 v0, p1, 0xff

    shl-int/lit8 v0, v0, 0x18

    ushr-int/lit8 v1, p1, 0x8

    or-int/2addr v0, v1

    .line 222
    .local v0, "colorArgb":I
    new-instance v1, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v1, v0}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    or-int/lit8 v2, p5, 0x21

    invoke-virtual {p0, v1, p3, p4, v2}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 225
    .end local v0    # "colorArgb":I
    :cond_0
    return-void
.end method

.method private static attachFontFace(Landroid/text/SpannableStringBuilder;IIIII)V
    .locals 7
    .param p0, "cueText"    # Landroid/text/SpannableStringBuilder;
    .param p1, "fontFace"    # I
    .param p2, "defaultFontFace"    # I
    .param p3, "start"    # I
    .param p4, "end"    # I
    .param p5, "spanPriority"    # I

    .line 195
    if-eq p1, p2, :cond_7

    .line 196
    or-int/lit8 v0, p5, 0x21

    .line 197
    .local v0, "flags":I
    and-int/lit8 v1, p1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    .line 198
    .local v1, "isBold":Z
    :goto_0
    and-int/lit8 v4, p1, 0x2

    if-eqz v4, :cond_1

    move v4, v3

    goto :goto_1

    :cond_1
    move v4, v2

    .line 199
    .local v4, "isItalic":Z
    :goto_1
    if-eqz v1, :cond_3

    .line 200
    if-eqz v4, :cond_2

    .line 201
    new-instance v5, Landroid/text/style/StyleSpan;

    const/4 v6, 0x3

    invoke-direct {v5, v6}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {p0, v5, p3, p4, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_2

    .line 203
    :cond_2
    new-instance v5, Landroid/text/style/StyleSpan;

    invoke-direct {v5, v3}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {p0, v5, p3, p4, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_2

    .line 205
    :cond_3
    if-eqz v4, :cond_4

    .line 206
    new-instance v5, Landroid/text/style/StyleSpan;

    const/4 v6, 0x2

    invoke-direct {v5, v6}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {p0, v5, p3, p4, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 208
    :cond_4
    :goto_2
    and-int/lit8 v5, p1, 0x4

    if-eqz v5, :cond_5

    goto :goto_3

    :cond_5
    move v3, v2

    .line 209
    .local v3, "isUnderlined":Z
    :goto_3
    if-eqz v3, :cond_6

    .line 210
    new-instance v5, Landroid/text/style/UnderlineSpan;

    invoke-direct {v5}, Landroid/text/style/UnderlineSpan;-><init>()V

    invoke-virtual {p0, v5, p3, p4, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 212
    :cond_6
    if-nez v3, :cond_7

    if-nez v1, :cond_7

    if-nez v4, :cond_7

    .line 213
    new-instance v5, Landroid/text/style/StyleSpan;

    invoke-direct {v5, v2}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {p0, v5, p3, p4, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 216
    .end local v0    # "flags":I
    .end local v1    # "isBold":Z
    .end local v3    # "isUnderlined":Z
    .end local v4    # "isItalic":Z
    :cond_7
    return-void
.end method

.method private static attachFontFamily(Landroid/text/SpannableStringBuilder;Ljava/lang/String;Ljava/lang/String;III)V
    .locals 2
    .param p0, "cueText"    # Landroid/text/SpannableStringBuilder;
    .param p1, "fontFamily"    # Ljava/lang/String;
    .param p2, "defaultFontFamily"    # Ljava/lang/String;
    .param p3, "start"    # I
    .param p4, "end"    # I
    .param p5, "spanPriority"    # I

    .line 230
    if-eq p1, p2, :cond_0

    .line 231
    new-instance v0, Landroid/text/style/TypefaceSpan;

    invoke-direct {v0, p1}, Landroid/text/style/TypefaceSpan;-><init>(Ljava/lang/String;)V

    or-int/lit8 v1, p5, 0x21

    invoke-virtual {p0, v0, p3, p4, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 234
    :cond_0
    return-void
.end method

.method private static readSubtitleText(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Ljava/lang/String;
    .locals 3
    .param p0, "parsableByteArray"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
        }
    .end annotation

    .line 166
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->assertTrue(Z)V

    .line 167
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v0

    .line 168
    .local v0, "textLength":I
    if-nez v0, :cond_1

    .line 169
    const-string v1, ""

    return-object v1

    .line 171
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v2

    if-lt v2, v1, :cond_3

    .line 172
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->peekChar()C

    move-result v1

    .line 173
    .local v1, "firstChar":C
    const v2, 0xfeff

    if-eq v1, v2, :cond_2

    const v2, 0xfffe

    if-ne v1, v2, :cond_3

    .line 174
    :cond_2
    const-string v2, "UTF-16"

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readString(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 177
    .end local v1    # "firstChar":C
    :cond_3
    const-string v1, "UTF-8"

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readString(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method protected decode([BIZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;
    .locals 12
    .param p1, "bytes"    # [B
    .param p2, "length"    # I
    .param p3, "reset"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
        }
    .end annotation

    .line 119
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->parsableByteArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset([BI)V

    .line 120
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->parsableByteArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->readSubtitleText(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;)Ljava/lang/String;

    move-result-object v0

    .line 121
    .local v0, "cueTextString":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 122
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gSubtitle;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gSubtitle;

    return-object v1

    .line 125
    :cond_0
    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1, v0}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    move-object v2, v1

    .line 126
    .local v2, "cueText":Landroid/text/SpannableStringBuilder;
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->defaultFontFace:I

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    const/high16 v7, 0xff0000

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->attachFontFace(Landroid/text/SpannableStringBuilder;IIIII)V

    .line 128
    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->defaultColorRgba:I

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    const/4 v4, -0x1

    invoke-static/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->attachColor(Landroid/text/SpannableStringBuilder;IIIII)V

    .line 130
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->defaultFontFamily:Ljava/lang/String;

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    const-string v4, "sans-serif"

    invoke-static/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->attachFontFamily(Landroid/text/SpannableStringBuilder;Ljava/lang/String;Ljava/lang/String;III)V

    .line 132
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->defaultVerticalPlacement:F

    move v5, v1

    .line 134
    .local v5, "verticalPlacement":F
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->parsableByteArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v1

    const/16 v3, 0x8

    if-lt v1, v3, :cond_6

    .line 135
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->parsableByteArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->getPosition()I

    move-result v1

    .line 136
    .local v1, "position":I
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->parsableByteArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v3

    .line 137
    .local v3, "atomSize":I
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->parsableByteArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v4

    .line 138
    .local v4, "atomType":I
    const v6, 0x7374796c

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-ne v4, v6, :cond_3

    .line 139
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->parsableByteArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v6

    if-lt v6, v8, :cond_1

    move v7, v9

    :cond_1
    invoke-static {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->assertTrue(Z)V

    .line 140
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->parsableByteArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v6

    .line 141
    .local v6, "styleRecordCount":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_1
    if-ge v7, v6, :cond_2

    .line 142
    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->parsableByteArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {p0, v8, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->applyStyleRecord(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;Landroid/text/SpannableStringBuilder;)V

    .line 141
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .end local v6    # "styleRecordCount":I
    .end local v7    # "i":I
    :cond_2
    goto :goto_2

    .line 144
    :cond_3
    const v6, 0x74626f78

    if-ne v4, v6, :cond_5

    iget-boolean v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->customVerticalPlacement:Z

    if-eqz v6, :cond_5

    .line 145
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->parsableByteArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v6

    if-lt v6, v8, :cond_4

    move v7, v9

    :cond_4
    invoke-static {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->assertTrue(Z)V

    .line 146
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->parsableByteArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedShort()I

    move-result v6

    .line 147
    .local v6, "requestedVerticalPlacement":I
    int-to-float v7, v6

    iget v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->calculatedVideoTrackHeight:I

    int-to-float v8, v8

    div-float/2addr v7, v8

    .line 148
    .end local v5    # "verticalPlacement":F
    .local v7, "verticalPlacement":F
    const/4 v5, 0x0

    const v8, 0x3f733333    # 0.95f

    invoke-static {v7, v5, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(FFF)F

    move-result v5

    .end local v7    # "verticalPlacement":F
    .restart local v5    # "verticalPlacement":F
    goto :goto_3

    .line 144
    .end local v6    # "requestedVerticalPlacement":I
    :cond_5
    :goto_2
    nop

    .line 150
    :goto_3
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gDecoder;->parsableByteArray:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    add-int v7, v1, v3

    invoke-virtual {v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 151
    .end local v1    # "position":I
    .end local v3    # "atomSize":I
    .end local v4    # "atomType":I
    goto :goto_0

    .line 152
    :cond_6
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gSubtitle;

    move-object v3, v2

    .end local v2    # "cueText":Landroid/text/SpannableStringBuilder;
    .local v3, "cueText":Landroid/text/SpannableStringBuilder;
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;

    const/high16 v9, -0x80000000

    const v10, -0x800001

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const v8, -0x800001

    invoke-direct/range {v2 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;-><init>(Ljava/lang/CharSequence;Landroid/text/Layout$Alignment;FIIFIF)V

    move-object v11, v3

    move-object v3, v2

    move-object v2, v11

    .end local v3    # "cueText":Landroid/text/SpannableStringBuilder;
    .restart local v2    # "cueText":Landroid/text/SpannableStringBuilder;
    invoke-direct {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/tx3g/Tx3gSubtitle;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;)V

    return-object v1
.end method
