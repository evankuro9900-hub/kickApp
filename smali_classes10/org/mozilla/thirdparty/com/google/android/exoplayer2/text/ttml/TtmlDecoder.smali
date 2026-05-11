.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;
.source "TtmlDecoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$TtsExtent;
    }
.end annotation


# static fields
.field private static final ATTR_BEGIN:Ljava/lang/String; = "begin"

.field private static final ATTR_DURATION:Ljava/lang/String; = "dur"

.field private static final ATTR_END:Ljava/lang/String; = "end"

.field private static final ATTR_IMAGE:Ljava/lang/String; = "backgroundImage"

.field private static final ATTR_REGION:Ljava/lang/String; = "region"

.field private static final ATTR_STYLE:Ljava/lang/String; = "style"

.field private static final CELL_RESOLUTION:Ljava/util/regex/Pattern;

.field private static final CLOCK_TIME:Ljava/util/regex/Pattern;

.field private static final DEFAULT_CELL_RESOLUTION:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;

.field private static final DEFAULT_FRAME_AND_TICK_RATE:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;

.field private static final DEFAULT_FRAME_RATE:I = 0x1e

.field private static final FONT_SIZE:Ljava/util/regex/Pattern;

.field private static final OFFSET_TIME:Ljava/util/regex/Pattern;

.field private static final PERCENTAGE_COORDINATES:Ljava/util/regex/Pattern;

.field private static final PIXEL_COORDINATES:Ljava/util/regex/Pattern;

.field private static final TAG:Ljava/lang/String; = "TtmlDecoder"

.field private static final TTP:Ljava/lang/String; = "http://www.w3.org/ns/ttml#parameter"


# instance fields
.field private final xmlParserFactory:Lorg/xmlpull/v1/XmlPullParserFactory;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 74
    nop

    .line 75
    const-string v0, "^([0-9][0-9]+):([0-9][0-9]):([0-9][0-9])(?:(\\.[0-9]+)|:([0-9][0-9])(?:\\.([0-9]+))?)?$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->CLOCK_TIME:Ljava/util/regex/Pattern;

    .line 77
    nop

    .line 78
    const-string v0, "^([0-9]+(?:\\.[0-9]+)?)(h|m|s|ms|f|t)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->OFFSET_TIME:Ljava/util/regex/Pattern;

    .line 79
    const-string v0, "^(([0-9]*.)?[0-9]+)(px|em|%)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->FONT_SIZE:Ljava/util/regex/Pattern;

    .line 80
    nop

    .line 81
    const-string v0, "^(\\d+\\.?\\d*?)% (\\d+\\.?\\d*?)%$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->PERCENTAGE_COORDINATES:Ljava/util/regex/Pattern;

    .line 82
    nop

    .line 83
    const-string v0, "^(\\d+\\.?\\d*?)px (\\d+\\.?\\d*?)px$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->PIXEL_COORDINATES:Ljava/util/regex/Pattern;

    .line 84
    const-string v0, "^(\\d+) (\\d+)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->CELL_RESOLUTION:Ljava/util/regex/Pattern;

    .line 88
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;

    const/high16 v1, 0x41f00000    # 30.0f

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;-><init>(FII)V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->DEFAULT_FRAME_AND_TICK_RATE:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;

    .line 90
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;

    const/16 v1, 0x20

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;-><init>(II)V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->DEFAULT_CELL_RESOLUTION:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 96
    const-string v0, "TtmlDecoder"

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;-><init>(Ljava/lang/String;)V

    .line 98
    :try_start_0
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->xmlParserFactory:Lorg/xmlpull/v1/XmlPullParserFactory;

    .line 99
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->xmlParserFactory:Lorg/xmlpull/v1/XmlPullParserFactory;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/xmlpull/v1/XmlPullParserFactory;->setNamespaceAware(Z)V
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_0

    .line 102
    nop

    .line 103
    return-void

    .line 100
    :catch_0
    move-exception v0

    .line 101
    .local v0, "e":Lorg/xmlpull/v1/XmlPullParserException;
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Couldn\'t create XmlPullParserFactory instance"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private createIfNull(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;
    .locals 1
    .param p1, "style"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    .line 532
    if-nez p1, :cond_0

    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;-><init>()V

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    return-object v0
.end method

.method private static isSupportedTag(Ljava/lang/String;)Z
    .locals 1
    .param p0, "tag"    # Ljava/lang/String;

    .line 607
    const-string/jumbo v0, "tt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 608
    const-string v0, "head"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 609
    const-string v0, "body"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 610
    const-string v0, "div"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 611
    const-string v0, "p"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 612
    const-string/jumbo v0, "span"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 613
    const-string v0, "br"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 614
    const-string/jumbo v0, "style"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 615
    const-string/jumbo v0, "styling"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 616
    const-string v0, "layout"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 617
    const-string v0, "region"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 618
    const-string v0, "metadata"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 619
    const-string v0, "image"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 620
    const-string v0, "data"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 621
    const-string v0, "information"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 607
    :goto_1
    return v0
.end method

.method private parseCellResolution(Lorg/xmlpull/v1/XmlPullParser;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;
    .locals 9
    .param p1, "xmlParser"    # Lorg/xmlpull/v1/XmlPullParser;
    .param p2, "defaultValue"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
        }
    .end annotation

    .line 213
    const-string v0, "http://www.w3.org/ns/ttml#parameter"

    const-string v1, "cellResolution"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 214
    .local v0, "cellResolution":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 215
    return-object p2

    .line 218
    :cond_0
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->CELL_RESOLUTION:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 219
    .local v1, "cellResolutionMatcher":Ljava/util/regex/Matcher;
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    const-string v3, "Ignoring malformed cell resolution: "

    const-string v4, "TtmlDecoder"

    if-nez v2, :cond_1

    .line 220
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    return-object p2

    .line 224
    :cond_1
    const/4 v2, 0x1

    :try_start_0
    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 225
    .local v2, "columns":I
    const/4 v5, 0x2

    invoke-virtual {v1, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 226
    .local v5, "rows":I
    if-eqz v2, :cond_2

    if-eqz v5, :cond_2

    .line 229
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;

    invoke-direct {v6, v2, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;-><init>(II)V

    return-object v6

    .line 227
    :cond_2
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Invalid cell resolution "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;-><init>(Ljava/lang/String;)V

    .end local v0    # "cellResolution":Ljava/lang/String;
    .end local v1    # "cellResolutionMatcher":Ljava/util/regex/Matcher;
    .end local p1    # "xmlParser":Lorg/xmlpull/v1/XmlPullParser;
    .end local p2    # "defaultValue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;
    throw v6
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 230
    .end local v2    # "columns":I
    .end local v5    # "rows":I
    .restart local v0    # "cellResolution":Ljava/lang/String;
    .restart local v1    # "cellResolutionMatcher":Ljava/util/regex/Matcher;
    .restart local p1    # "xmlParser":Lorg/xmlpull/v1/XmlPullParser;
    .restart local p2    # "defaultValue":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;
    :catch_0
    move-exception v2

    .line 231
    .local v2, "e":Ljava/lang/NumberFormatException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 232
    return-object p2
.end method

.method private static parseFontSize(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)V
    .locals 8
    .param p0, "expression"    # Ljava/lang/String;
    .param p1, "out"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
        }
    .end annotation

    .line 626
    const-string v0, "\\s+"

    invoke-static {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 628
    .local v0, "expressions":[Ljava/lang/String;
    array-length v1, v0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    .line 629
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->FONT_SIZE:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .local v1, "matcher":Ljava/util/regex/Matcher;
    goto :goto_0

    .line 630
    .end local v1    # "matcher":Ljava/util/regex/Matcher;
    :cond_0
    array-length v1, v0

    if-ne v1, v2, :cond_3

    .line 631
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->FONT_SIZE:Ljava/util/regex/Pattern;

    aget-object v4, v0, v3

    invoke-virtual {v1, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 632
    .restart local v1    # "matcher":Ljava/util/regex/Matcher;
    const-string v4, "TtmlDecoder"

    const-string v5, "Multiple values in fontSize attribute. Picking the second value for vertical font size and ignoring the first."

    invoke-static {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 639
    :goto_0
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v4

    const-string v5, "\'."

    if-eqz v4, :cond_2

    .line 640
    const/4 v4, 0x3

    invoke-virtual {v1, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    .line 641
    .local v6, "unit":Ljava/lang/String;
    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v7

    sparse-switch v7, :sswitch_data_0

    :cond_1
    goto :goto_1

    :sswitch_0
    const-string v7, "px"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    const/4 v7, 0x0

    goto :goto_2

    :sswitch_1
    const-string v7, "em"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    move v7, v3

    goto :goto_2

    :sswitch_2
    const-string v7, "%"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    move v7, v2

    goto :goto_2

    :goto_1
    const/4 v7, -0x1

    :goto_2
    packed-switch v7, :pswitch_data_0

    .line 652
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid unit for fontSize: \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 649
    :pswitch_0
    invoke-virtual {p1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->setFontSizeUnit(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    .line 650
    goto :goto_3

    .line 646
    :pswitch_1
    invoke-virtual {p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->setFontSizeUnit(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    .line 647
    goto :goto_3

    .line 643
    :pswitch_2
    invoke-virtual {p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->setFontSizeUnit(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    .line 644
    nop

    .line 654
    :goto_3
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-virtual {p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->setFontSize(F)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    .line 655
    .end local v6    # "unit":Ljava/lang/String;
    nop

    .line 658
    return-void

    .line 656
    :cond_2
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid expression for fontSize: \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 635
    .end local v1    # "matcher":Ljava/util/regex/Matcher;
    :cond_3
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid number of entries for fontSize: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;-><init>(Ljava/lang/String;)V

    throw v1

    :sswitch_data_0
    .sparse-switch
        0x25 -> :sswitch_2
        0xca8 -> :sswitch_1
        0xe08 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private parseFrameAndTickRates(Lorg/xmlpull/v1/XmlPullParser;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    .locals 10
    .param p1, "xmlParser"    # Lorg/xmlpull/v1/XmlPullParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
        }
    .end annotation

    .line 179
    const/16 v0, 0x1e

    .line 180
    .local v0, "frameRate":I
    const-string v1, "frameRate"

    const-string v2, "http://www.w3.org/ns/ttml#parameter"

    invoke-interface {p1, v2, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 181
    .local v1, "frameRateString":Ljava/lang/String;
    if-eqz v1, :cond_0

    .line 182
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 185
    :cond_0
    const/high16 v3, 0x3f800000    # 1.0f

    .line 186
    .local v3, "frameRateMultiplier":F
    const-string v4, "frameRateMultiplier"

    invoke-interface {p1, v2, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 187
    .local v4, "frameRateMultiplierString":Ljava/lang/String;
    if-eqz v4, :cond_2

    .line 188
    const-string v5, " "

    invoke-static {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 189
    .local v5, "parts":[Ljava/lang/String;
    array-length v6, v5

    const/4 v7, 0x2

    if-ne v6, v7, :cond_1

    .line 192
    const/4 v6, 0x0

    aget-object v6, v5, v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    int-to-float v6, v6

    .line 193
    .local v6, "numerator":F
    const/4 v7, 0x1

    aget-object v7, v5, v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    int-to-float v7, v7

    .line 194
    .local v7, "denominator":F
    div-float v3, v6, v7

    goto :goto_0

    .line 190
    .end local v6    # "numerator":F
    .end local v7    # "denominator":F
    :cond_1
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;

    const-string v6, "frameRateMultiplier doesn\'t have 2 parts"

    invoke-direct {v2, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 197
    .end local v5    # "parts":[Ljava/lang/String;
    :cond_2
    :goto_0
    sget-object v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->DEFAULT_FRAME_AND_TICK_RATE:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;

    iget v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;->subFrameRate:I

    .line 198
    .local v5, "subFrameRate":I
    const-string/jumbo v6, "subFrameRate"

    invoke-interface {p1, v2, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 199
    .local v6, "subFrameRateString":Ljava/lang/String;
    if-eqz v6, :cond_3

    .line 200
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 203
    :cond_3
    sget-object v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->DEFAULT_FRAME_AND_TICK_RATE:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;

    iget v7, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;->tickRate:I

    .line 204
    .local v7, "tickRate":I
    const-string/jumbo v8, "tickRate"

    invoke-interface {p1, v2, v8}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 205
    .local v2, "tickRateString":Ljava/lang/String;
    if-eqz v2, :cond_4

    .line 206
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 208
    :cond_4
    new-instance v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;

    int-to-float v9, v0

    mul-float/2addr v9, v3

    invoke-direct {v8, v9, v5, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;-><init>(FII)V

    return-object v8
.end method

.method private parseHeader(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$TtsExtent;Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;
    .locals 7
    .param p1, "xmlParser"    # Lorg/xmlpull/v1/XmlPullParser;
    .param p3, "cellResolution"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;
    .param p4, "ttsExtent"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$TtsExtent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/xmlpull/v1/XmlPullParser;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$TtsExtent;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 266
    .local p2, "globalStyles":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;>;"
    .local p5, "globalRegions":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;>;"
    .local p6, "imageMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    nop

    :cond_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 267
    const-string/jumbo v0, "style"

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/XmlPullParserUtil;->isStartTag(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 268
    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/XmlPullParserUtil;->getAttributeValue(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 269
    .local v0, "parentStyleId":Ljava/lang/String;
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;-><init>()V

    invoke-direct {p0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->parseStyleAttributes(Lorg/xmlpull/v1/XmlPullParser;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object v1

    .line 270
    .local v1, "style":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;
    if-eqz v0, :cond_1

    .line 271
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->parseStyleIds(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    .line 272
    .local v5, "id":Ljava/lang/String;
    invoke-interface {p2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    invoke-virtual {v1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->chain(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    .line 271
    .end local v5    # "id":Ljava/lang/String;
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 275
    :cond_1
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->getId()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 276
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 278
    .end local v0    # "parentStyleId":Ljava/lang/String;
    .end local v1    # "style":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;
    :cond_2
    goto :goto_2

    :cond_3
    const-string v0, "region"

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/XmlPullParserUtil;->isStartTag(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 279
    invoke-direct {p0, p1, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->parseRegionAttributes(Lorg/xmlpull/v1/XmlPullParser;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$TtsExtent;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;

    move-result-object v0

    .line 280
    .local v0, "ttmlRegion":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;
    if-eqz v0, :cond_5

    .line 281
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;->id:Ljava/lang/String;

    invoke-interface {p5, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 283
    .end local v0    # "ttmlRegion":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;
    :cond_4
    const-string v0, "metadata"

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/XmlPullParserUtil;->isStartTag(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 284
    invoke-direct {p0, p1, p6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->parseMetadata(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;)V

    goto :goto_2

    .line 283
    :cond_5
    :goto_1
    nop

    .line 286
    :goto_2
    const-string v0, "head"

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/XmlPullParserUtil;->isEndTag(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 287
    return-object p2
.end method

.method private parseMetadata(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;)V
    .locals 2
    .param p1, "xmlParser"    # Lorg/xmlpull/v1/XmlPullParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/xmlpull/v1/XmlPullParser;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 293
    .local p2, "imageMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    nop

    :cond_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 294
    const-string v0, "image"

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/XmlPullParserUtil;->isStartTag(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 295
    const-string v0, "id"

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/XmlPullParserUtil;->getAttributeValue(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 296
    .local v0, "id":Ljava/lang/String;
    if-eqz v0, :cond_1

    .line 297
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v1

    .line 298
    .local v1, "encodedBitmapData":Ljava/lang/String;
    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 301
    .end local v0    # "id":Ljava/lang/String;
    .end local v1    # "encodedBitmapData":Ljava/lang/String;
    :cond_1
    const-string v0, "metadata"

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/XmlPullParserUtil;->isEndTag(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 302
    return-void
.end method

.method private parseNode(Lorg/xmlpull/v1/XmlPullParser;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;Ljava/util/Map;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;
    .locals 24
    .param p1, "parser"    # Lorg/xmlpull/v1/XmlPullParser;
    .param p2, "parent"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;
    .param p4, "frameAndTickRate"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/xmlpull/v1/XmlPullParser;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
        }
    .end annotation

    .line 538
    .local p3, "regionMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 539
    .local v4, "duration":J
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 540
    .local v6, "startTime":J
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    .line 541
    .local v8, "endTime":J
    const-string v10, ""

    .line 542
    .local v10, "regionId":Ljava/lang/String;
    const/4 v11, 0x0

    .line 543
    .local v11, "imageId":Ljava/lang/String;
    const/4 v12, 0x0

    .line 544
    .local v12, "styleIds":[Ljava/lang/String;
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v13

    .line 545
    .local v13, "attributeCount":I
    const/4 v14, 0x0

    invoke-direct {v0, v1, v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->parseStyleAttributes(Lorg/xmlpull/v1/XmlPullParser;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object v20

    .line 546
    .local v20, "style":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;
    const/4 v14, 0x0

    move-object/from16 v22, v10

    move-object/from16 v23, v11

    move-object/from16 v21, v12

    .end local v10    # "regionId":Ljava/lang/String;
    .end local v11    # "imageId":Ljava/lang/String;
    .end local v12    # "styleIds":[Ljava/lang/String;
    .local v14, "i":I
    .local v21, "styleIds":[Ljava/lang/String;
    .local v22, "regionId":Ljava/lang/String;
    .local v23, "imageId":Ljava/lang/String;
    :goto_0
    if-ge v14, v13, :cond_3

    .line 547
    invoke-interface {v1, v14}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v10

    .line 548
    .local v10, "attr":Ljava/lang/String;
    invoke-interface {v1, v14}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v11

    .line 549
    .local v11, "value":Ljava/lang/String;
    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v12

    const/4 v15, 0x1

    sparse-switch v12, :sswitch_data_0

    :cond_0
    goto :goto_1

    :sswitch_0
    const-string v12, "backgroundImage"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_0

    const/4 v12, 0x5

    goto :goto_2

    :sswitch_1
    const-string/jumbo v12, "style"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_0

    const/4 v12, 0x3

    goto :goto_2

    :sswitch_2
    const-string v12, "begin"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_0

    const/4 v12, 0x0

    goto :goto_2

    :sswitch_3
    const-string v12, "end"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_0

    move v12, v15

    goto :goto_2

    :sswitch_4
    const-string v12, "dur"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_0

    const/4 v12, 0x2

    goto :goto_2

    :sswitch_5
    const-string v12, "region"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_0

    const/4 v12, 0x4

    goto :goto_2

    :goto_1
    const/4 v12, -0x1

    :goto_2
    packed-switch v12, :pswitch_data_0

    move-object/from16 v12, p3

    goto :goto_3

    .line 576
    :pswitch_0
    const-string v12, "#"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_1

    .line 577
    invoke-virtual {v11, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    move-object/from16 v23, v12

    move-object/from16 v12, p3

    .end local v23    # "imageId":Ljava/lang/String;
    .local v12, "imageId":Ljava/lang/String;
    goto :goto_3

    .line 576
    .end local v12    # "imageId":Ljava/lang/String;
    .restart local v23    # "imageId":Ljava/lang/String;
    :cond_1
    move-object/from16 v12, p3

    goto :goto_3

    .line 567
    :pswitch_1
    move-object/from16 v12, p3

    invoke-interface {v12, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_2

    .line 570
    move-object v15, v11

    move-object/from16 v22, v15

    .end local v22    # "regionId":Ljava/lang/String;
    .local v15, "regionId":Ljava/lang/String;
    goto :goto_3

    .line 561
    .end local v15    # "regionId":Ljava/lang/String;
    .restart local v22    # "regionId":Ljava/lang/String;
    :pswitch_2
    move-object/from16 v12, p3

    invoke-direct {v0, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->parseStyleIds(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v15

    .line 562
    .local v15, "ids":[Ljava/lang/String;
    array-length v0, v15

    if-lez v0, :cond_2

    .line 563
    move-object v0, v15

    move-object/from16 v21, v0

    .end local v21    # "styleIds":[Ljava/lang/String;
    .local v0, "styleIds":[Ljava/lang/String;
    goto :goto_3

    .line 557
    .end local v0    # "styleIds":[Ljava/lang/String;
    .end local v15    # "ids":[Ljava/lang/String;
    .restart local v21    # "styleIds":[Ljava/lang/String;
    :pswitch_3
    move-object/from16 v12, p3

    invoke-static {v11, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->parseTimeExpression(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;)J

    move-result-wide v4

    .line 558
    goto :goto_3

    .line 554
    :pswitch_4
    move-object/from16 v12, p3

    invoke-static {v11, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->parseTimeExpression(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;)J

    move-result-wide v8

    .line 555
    goto :goto_3

    .line 551
    :pswitch_5
    move-object/from16 v12, p3

    invoke-static {v11, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->parseTimeExpression(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;)J

    move-result-wide v6

    .line 552
    nop

    .line 546
    .end local v10    # "attr":Ljava/lang/String;
    .end local v11    # "value":Ljava/lang/String;
    :cond_2
    :goto_3
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, p0

    goto/16 :goto_0

    :cond_3
    move-object/from16 v12, p3

    .line 585
    .end local v14    # "i":I
    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v2, :cond_6

    iget-wide v14, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;->startTimeUs:J

    cmp-long v0, v14, v10

    if-eqz v0, :cond_6

    .line 586
    cmp-long v0, v6, v10

    if-eqz v0, :cond_4

    .line 587
    iget-wide v14, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;->startTimeUs:J

    add-long/2addr v6, v14

    .line 589
    :cond_4
    cmp-long v0, v8, v10

    if-eqz v0, :cond_5

    .line 590
    iget-wide v14, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;->startTimeUs:J

    add-long/2addr v8, v14

    move-wide/from16 v16, v6

    goto :goto_4

    .line 589
    :cond_5
    move-wide/from16 v16, v6

    goto :goto_4

    .line 593
    :cond_6
    move-wide/from16 v16, v6

    .end local v6    # "startTime":J
    .local v16, "startTime":J
    :goto_4
    cmp-long v0, v8, v10

    if-nez v0, :cond_8

    .line 594
    cmp-long v0, v4, v10

    if-eqz v0, :cond_7

    .line 596
    add-long v8, v16, v4

    move-wide/from16 v18, v8

    goto :goto_5

    .line 597
    :cond_7
    if-eqz v2, :cond_8

    iget-wide v6, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;->endTimeUs:J

    cmp-long v0, v6, v10

    if-eqz v0, :cond_8

    .line 599
    iget-wide v8, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;->endTimeUs:J

    move-wide/from16 v18, v8

    goto :goto_5

    .line 602
    :cond_8
    move-wide/from16 v18, v8

    .end local v8    # "endTime":J
    .local v18, "endTime":J
    :goto_5
    nop

    .line 603
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v15

    .line 602
    invoke-static/range {v15 .. v23}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;->buildNode(Ljava/lang/String;JJLorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;

    move-result-object v0

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x37b7d90c -> :sswitch_5
        0x18601 -> :sswitch_4
        0x188db -> :sswitch_3
        0x59478a9 -> :sswitch_2
        0x68b1db1 -> :sswitch_1
        0x4d0b70cd -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private parseRegionAttributes(Lorg/xmlpull/v1/XmlPullParser;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$TtsExtent;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;
    .locals 17
    .param p1, "xmlParser"    # Lorg/xmlpull/v1/XmlPullParser;
    .param p2, "cellResolution"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;
    .param p3, "ttsExtent"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$TtsExtent;

    .line 314
    move-object/from16 v1, p1

    move-object/from16 v2, p3

    const-string v0, "id"

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/XmlPullParserUtil;->getAttributeValue(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 315
    .local v4, "regionId":Ljava/lang/String;
    const/4 v3, 0x0

    if-nez v4, :cond_0

    .line 316
    return-object v3

    .line 322
    :cond_0
    const-string v0, "origin"

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/XmlPullParserUtil;->getAttributeValue(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 323
    .local v13, "regionOrigin":Ljava/lang/String;
    const-string v5, "TtmlDecoder"

    if-eqz v13, :cond_a

    .line 324
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->PERCENTAGE_COORDINATES:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v13}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 325
    .local v6, "originPercentageMatcher":Ljava/util/regex/Matcher;
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->PIXEL_COORDINATES:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v13}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    .line 326
    .local v7, "originPixelMatcher":Ljava/util/regex/Matcher;
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    const-string v8, "Ignoring region with malformed origin: "

    const-string v9, "Ignoring region with missing tts:extent: "

    const/4 v10, 0x2

    const/high16 v11, 0x42c80000    # 100.0f

    const/4 v12, 0x1

    if-eqz v0, :cond_1

    .line 328
    :try_start_0
    invoke-virtual {v6, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    div-float/2addr v0, v11

    .line 329
    .local v0, "position":F
    invoke-virtual {v6, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v8
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    div-float/2addr v8, v11

    .line 333
    .local v8, "line":F
    move-object/from16 v16, v3

    move v3, v0

    goto :goto_0

    .line 330
    .end local v0    # "position":F
    .end local v8    # "line":F
    :catch_0
    move-exception v0

    .line 331
    .local v0, "e":Ljava/lang/NumberFormatException;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    return-object v3

    .line 334
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    :cond_1
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 335
    if-nez v2, :cond_2

    .line 336
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    return-object v3

    .line 340
    :cond_2
    :try_start_1
    invoke-virtual {v7, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 341
    .local v0, "width":I
    invoke-virtual {v7, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_4

    .line 343
    .local v14, "height":I
    int-to-float v15, v0

    move-object/from16 v16, v3

    :try_start_2
    iget v3, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$TtsExtent;->width:I

    int-to-float v3, v3

    div-float v3, v15, v3

    .line 344
    .local v3, "position":F
    int-to-float v15, v14

    iget v8, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$TtsExtent;->height:I
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_3

    int-to-float v8, v8

    div-float v8, v15, v8

    .line 348
    .end local v0    # "width":I
    .end local v14    # "height":I
    .restart local v8    # "line":F
    nop

    .line 353
    .end local v6    # "originPercentageMatcher":Ljava/util/regex/Matcher;
    .end local v7    # "originPixelMatcher":Ljava/util/regex/Matcher;
    :goto_0
    nop

    .line 365
    const-string v0, "extent"

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/XmlPullParserUtil;->getAttributeValue(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 366
    .local v14, "regionExtent":Ljava/lang/String;
    if-eqz v14, :cond_8

    .line 367
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->PERCENTAGE_COORDINATES:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v14}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 368
    .local v6, "extentPercentageMatcher":Ljava/util/regex/Matcher;
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->PIXEL_COORDINATES:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v14}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    .line 369
    .local v7, "extentPixelMatcher":Ljava/util/regex/Matcher;
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    const-string v15, "Ignoring region with malformed extent: "

    if-eqz v0, :cond_3

    .line 371
    :try_start_3
    invoke-virtual {v6, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    div-float/2addr v0, v11

    .line 372
    .local v0, "width":F
    invoke-virtual {v6, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_1

    div-float/2addr v5, v11

    .line 376
    .local v5, "height":F
    move v9, v0

    move v10, v5

    goto :goto_1

    .line 373
    .end local v0    # "width":F
    .end local v5    # "height":F
    :catch_1
    move-exception v0

    .line 374
    .local v0, "e":Ljava/lang/NumberFormatException;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v5, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 375
    return-object v16

    .line 377
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    :cond_3
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 378
    if-nez v2, :cond_4

    .line 379
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 380
    return-object v16

    .line 383
    :cond_4
    :try_start_4
    invoke-virtual {v7, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 384
    .local v0, "extentWidth":I
    invoke-virtual {v7, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    .line 386
    .local v9, "extentHeight":I
    int-to-float v10, v0

    iget v11, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$TtsExtent;->width:I

    int-to-float v11, v11

    div-float/2addr v10, v11

    .line 387
    .local v10, "width":F
    int-to-float v11, v9

    iget v5, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$TtsExtent;->height:I
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_2

    int-to-float v5, v5

    div-float v5, v11, v5

    .line 391
    .end local v0    # "extentWidth":I
    .end local v9    # "extentHeight":I
    .restart local v5    # "height":F
    move v9, v10

    move v10, v5

    .line 396
    .end local v5    # "height":F
    .end local v6    # "extentPercentageMatcher":Ljava/util/regex/Matcher;
    .end local v7    # "extentPixelMatcher":Ljava/util/regex/Matcher;
    .local v9, "width":F
    .local v10, "height":F
    :goto_1
    nop

    .line 406
    const/4 v0, 0x0

    .line 407
    .local v0, "lineAnchor":I
    const-string v5, "displayAlign"

    invoke-static {v1, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/XmlPullParserUtil;->getAttributeValue(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 409
    .local v15, "displayAlign":Ljava/lang/String;
    if-eqz v15, :cond_6

    .line 410
    invoke-static {v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->toLowerInvariant(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_0

    :cond_5
    goto :goto_2

    :sswitch_0
    const-string v6, "after"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_3

    :sswitch_1
    const-string v6, "center"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    const/4 v12, 0x0

    goto :goto_3

    :goto_2
    const/4 v12, -0x1

    :goto_3
    packed-switch v12, :pswitch_data_0

    goto :goto_4

    .line 416
    :pswitch_0
    const/4 v0, 0x2

    .line 417
    add-float/2addr v8, v10

    .line 418
    move v6, v8

    move v8, v0

    goto :goto_5

    .line 412
    :pswitch_1
    const/4 v0, 0x1

    .line 413
    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v10, v5

    add-float/2addr v8, v5

    .line 414
    move v6, v8

    move v8, v0

    goto :goto_5

    .line 425
    :cond_6
    :goto_4
    move v6, v8

    move v8, v0

    .end local v0    # "lineAnchor":I
    .local v6, "line":F
    .local v8, "lineAnchor":I
    :goto_5
    move-object/from16 v5, p2

    iget v0, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;->rows:I

    int-to-float v0, v0

    const/high16 v7, 0x3f800000    # 1.0f

    div-float v12, v7, v0

    .line 426
    .local v12, "regionTextHeight":F
    move v5, v3

    .end local v3    # "position":F
    .local v5, "position":F
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;

    const/4 v7, 0x0

    const/4 v11, 0x1

    invoke-direct/range {v3 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;-><init>(Ljava/lang/String;FFIIFFIF)V

    move-object v0, v3

    move v3, v5

    .end local v5    # "position":F
    .restart local v3    # "position":F
    return-object v0

    .line 388
    .end local v9    # "width":F
    .end local v10    # "height":F
    .end local v12    # "regionTextHeight":F
    .end local v15    # "displayAlign":Ljava/lang/String;
    .local v6, "extentPercentageMatcher":Ljava/util/regex/Matcher;
    .restart local v7    # "extentPixelMatcher":Ljava/util/regex/Matcher;
    .local v8, "line":F
    :catch_2
    move-exception v0

    .line 389
    .local v0, "e":Ljava/lang/NumberFormatException;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v5, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 390
    return-object v16

    .line 393
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Ignoring region with unsupported extent: "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 394
    return-object v16

    .line 397
    .end local v6    # "extentPercentageMatcher":Ljava/util/regex/Matcher;
    .end local v7    # "extentPixelMatcher":Ljava/util/regex/Matcher;
    :cond_8
    const-string v0, "Ignoring region without an extent"

    invoke-static {v5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 398
    return-object v16

    .line 345
    .end local v3    # "position":F
    .end local v8    # "line":F
    .end local v14    # "regionExtent":Ljava/lang/String;
    .local v6, "originPercentageMatcher":Ljava/util/regex/Matcher;
    .local v7, "originPixelMatcher":Ljava/util/regex/Matcher;
    :catch_3
    move-exception v0

    goto :goto_6

    :catch_4
    move-exception v0

    move-object/from16 v16, v3

    .line 346
    .restart local v0    # "e":Ljava/lang/NumberFormatException;
    :goto_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 347
    return-object v16

    .line 350
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    :cond_9
    move-object/from16 v16, v3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Ignoring region with unsupported origin: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 351
    return-object v16

    .line 354
    .end local v6    # "originPercentageMatcher":Ljava/util/regex/Matcher;
    .end local v7    # "originPixelMatcher":Ljava/util/regex/Matcher;
    :cond_a
    move-object/from16 v16, v3

    const-string v0, "Ignoring region without an origin"

    invoke-static {v5, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 355
    return-object v16

    :sswitch_data_0
    .sparse-switch
        -0x514d33ab -> :sswitch_1
        0x58705dc -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private parseStyleAttributes(Lorg/xmlpull/v1/XmlPullParser;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;
    .locals 11
    .param p1, "parser"    # Lorg/xmlpull/v1/XmlPullParser;
    .param p2, "style"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    .line 444
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v0

    .line 445
    .local v0, "attributeCount":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_4

    .line 446
    invoke-interface {p1, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    .line 447
    .local v2, "attributeValue":Ljava/lang/String;
    invoke-interface {p1, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, 0x4

    const/4 v6, 0x2

    const/4 v7, 0x3

    const/4 v8, -0x1

    const/4 v9, 0x0

    const/4 v10, 0x1

    sparse-switch v4, :sswitch_data_0

    :cond_0
    goto/16 :goto_1

    :sswitch_0
    const-string v4, "backgroundColor"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v10

    goto :goto_2

    :sswitch_1
    const-string v4, "fontSize"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v5

    goto :goto_2

    :sswitch_2
    const-string v4, "color"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v6

    goto :goto_2

    :sswitch_3
    const-string v4, "id"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v9

    goto :goto_2

    :sswitch_4
    const-string v4, "fontWeight"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x5

    goto :goto_2

    :sswitch_5
    const-string/jumbo v4, "textDecoration"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v3, 0x8

    goto :goto_2

    :sswitch_6
    const-string/jumbo v4, "textAlign"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x7

    goto :goto_2

    :sswitch_7
    const-string v4, "fontFamily"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v7

    goto :goto_2

    :sswitch_8
    const-string v4, "fontStyle"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x6

    goto :goto_2

    :goto_1
    move v3, v8

    :goto_2
    const-string v4, "TtmlDecoder"

    packed-switch v3, :pswitch_data_0

    goto/16 :goto_9

    .line 508
    :pswitch_0
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->toLowerInvariant(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_1

    :cond_1
    goto :goto_3

    :sswitch_9
    const-string v4, "linethrough"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v6, v9

    goto :goto_4

    :sswitch_a
    const-string v4, "nolinethrough"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v6, v10

    goto :goto_4

    :sswitch_b
    const-string/jumbo v4, "underline"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_4

    :sswitch_c
    const-string v4, "nounderline"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v6, v7

    goto :goto_4

    :goto_3
    move v6, v8

    :goto_4
    packed-switch v6, :pswitch_data_1

    goto :goto_5

    .line 519
    :pswitch_1
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->createIfNull(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object v3

    invoke-virtual {v3, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->setUnderline(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object p2

    goto :goto_5

    .line 516
    :pswitch_2
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->createIfNull(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object v3

    invoke-virtual {v3, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->setUnderline(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object p2

    .line 517
    goto :goto_5

    .line 513
    :pswitch_3
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->createIfNull(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object v3

    invoke-virtual {v3, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->setLinethrough(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object p2

    .line 514
    goto :goto_5

    .line 510
    :pswitch_4
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->createIfNull(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object v3

    invoke-virtual {v3, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->setLinethrough(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object p2

    .line 511
    nop

    .line 522
    :goto_5
    goto/16 :goto_9

    .line 489
    :pswitch_5
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->toLowerInvariant(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_2

    :cond_2
    goto :goto_6

    :sswitch_d
    const-string/jumbo v4, "start"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    move v5, v10

    goto :goto_7

    :sswitch_e
    const-string v4, "right"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    move v5, v6

    goto :goto_7

    :sswitch_f
    const-string v4, "left"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    move v5, v9

    goto :goto_7

    :sswitch_10
    const-string v4, "end"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    move v5, v7

    goto :goto_7

    :sswitch_11
    const-string v4, "center"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_7

    :goto_6
    move v5, v8

    :goto_7
    packed-switch v5, :pswitch_data_2

    goto :goto_8

    .line 503
    :pswitch_6
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->createIfNull(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object v3

    sget-object v4, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->setTextAlign(Landroid/text/Layout$Alignment;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object p2

    goto :goto_8

    .line 500
    :pswitch_7
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->createIfNull(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object v3

    sget-object v4, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->setTextAlign(Landroid/text/Layout$Alignment;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object p2

    .line 501
    goto :goto_8

    .line 497
    :pswitch_8
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->createIfNull(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object v3

    sget-object v4, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->setTextAlign(Landroid/text/Layout$Alignment;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object p2

    .line 498
    goto :goto_8

    .line 494
    :pswitch_9
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->createIfNull(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object v3

    sget-object v4, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->setTextAlign(Landroid/text/Layout$Alignment;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object p2

    .line 495
    goto :goto_8

    .line 491
    :pswitch_a
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->createIfNull(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object v3

    sget-object v4, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->setTextAlign(Landroid/text/Layout$Alignment;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object p2

    .line 492
    nop

    .line 506
    :goto_8
    goto/16 :goto_9

    .line 485
    :pswitch_b
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->createIfNull(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object v3

    .line 486
    const-string v4, "italic"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    .line 485
    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->setItalic(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object p2

    .line 487
    goto/16 :goto_9

    .line 481
    :pswitch_c
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->createIfNull(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object v3

    .line 482
    const-string v4, "bold"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    .line 481
    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->setBold(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object p2

    .line 483
    goto/16 :goto_9

    .line 474
    :pswitch_d
    :try_start_0
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->createIfNull(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object v3

    move-object p2, v3

    .line 475
    invoke-static {v2, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->parseFontSize(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)V
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException; {:try_start_0 .. :try_end_0} :catch_0

    .line 478
    goto/16 :goto_9

    .line 476
    :catch_0
    move-exception v3

    .line 477
    .local v3, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed parsing fontSize value: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 479
    .end local v3    # "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
    goto :goto_9

    .line 470
    :pswitch_e
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->createIfNull(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object v3

    invoke-virtual {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->setFontFamily(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object p2

    .line 471
    goto :goto_9

    .line 462
    :pswitch_f
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->createIfNull(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object p2

    .line 464
    :try_start_1
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ColorParser;->parseTtmlColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->setFontColor(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    .line 467
    goto :goto_9

    .line 465
    :catch_1
    move-exception v3

    .line 466
    .local v3, "e":Ljava/lang/IllegalArgumentException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed parsing color value: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 468
    .end local v3    # "e":Ljava/lang/IllegalArgumentException;
    goto :goto_9

    .line 454
    :pswitch_10
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->createIfNull(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object p2

    .line 456
    :try_start_2
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ColorParser;->parseTtmlColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->setBackgroundColor(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_2

    .line 459
    goto :goto_9

    .line 457
    :catch_2
    move-exception v3

    .line 458
    .restart local v3    # "e":Ljava/lang/IllegalArgumentException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed parsing background value: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 460
    .end local v3    # "e":Ljava/lang/IllegalArgumentException;
    goto :goto_9

    .line 449
    :pswitch_11
    const-string/jumbo v3, "style"

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 450
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->createIfNull(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object v3

    invoke-virtual {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;->setId(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;

    move-result-object p2

    .line 445
    .end local v2    # "attributeValue":Ljava/lang/String;
    :cond_3
    :goto_9
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 528
    .end local v1    # "i":I
    :cond_4
    return-object p2

    nop

    :sswitch_data_0
    .sparse-switch
        -0x5c71855e -> :sswitch_8
        -0x48ff636d -> :sswitch_7
        -0x3f826a28 -> :sswitch_6
        -0x3468fa43 -> :sswitch_5
        -0x2bc67c59 -> :sswitch_4
        0xd1b -> :sswitch_3
        0x5a72f63 -> :sswitch_2
        0x15caa0f0 -> :sswitch_1
        0x4cb7f6d5 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_5
        :pswitch_0
    .end packed-switch

    :sswitch_data_1
    .sparse-switch
        -0x57195dd5 -> :sswitch_c
        -0x3d363934 -> :sswitch_b
        0x36723ff0 -> :sswitch_a
        0x641ec051 -> :sswitch_9
    .end sparse-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :sswitch_data_2
    .sparse-switch
        -0x514d33ab -> :sswitch_11
        0x188db -> :sswitch_10
        0x32a007 -> :sswitch_f
        0x677c21c -> :sswitch_e
        0x68ac462 -> :sswitch_d
    .end sparse-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch
.end method

.method private parseStyleIds(Ljava/lang/String;)[Ljava/lang/String;
    .locals 1
    .param p1, "parentStyleIds"    # Ljava/lang/String;

    .line 439
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 440
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, "\\s+"

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private static parseTimeExpression(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;)J
    .locals 18
    .param p0, "time"    # Ljava/lang/String;
    .param p1, "frameAndTickRate"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
        }
    .end annotation

    .line 673
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->CLOCK_TIME:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 674
    .local v2, "matcher":Ljava/util/regex/Matcher;
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v3

    const/4 v6, 0x5

    const/4 v7, 0x4

    const/4 v8, 0x3

    const/4 v9, 0x2

    const/4 v10, 0x1

    if-eqz v3, :cond_3

    .line 675
    invoke-virtual {v2, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    .line 676
    .local v3, "hours":Ljava/lang/String;
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v10

    const-wide/16 v12, 0xe10

    mul-long/2addr v10, v12

    long-to-double v10, v10

    .line 677
    .local v10, "durationSeconds":D
    invoke-virtual {v2, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    .line 678
    .local v9, "minutes":Ljava/lang/String;
    invoke-static {v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v12

    const-wide/16 v14, 0x3c

    mul-long/2addr v12, v14

    long-to-double v12, v12

    add-double/2addr v10, v12

    .line 679
    invoke-virtual {v2, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    .line 680
    .local v8, "seconds":Ljava/lang/String;
    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v12

    long-to-double v12, v12

    add-double/2addr v10, v12

    .line 681
    invoke-virtual {v2, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    .line 682
    .local v7, "fraction":Ljava/lang/String;
    const-wide/16 v12, 0x0

    if-eqz v7, :cond_0

    invoke-static {v7}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v14

    goto :goto_0

    :cond_0
    move-wide v14, v12

    :goto_0
    add-double/2addr v10, v14

    .line 683
    invoke-virtual {v2, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    .line 684
    .local v6, "frames":Ljava/lang/String;
    if-eqz v6, :cond_1

    .line 685
    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v14

    long-to-float v14, v14

    iget v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;->effectiveFrameRate:F

    div-float/2addr v14, v15

    float-to-double v14, v14

    goto :goto_1

    :cond_1
    move-wide v14, v12

    :goto_1
    add-double/2addr v10, v14

    .line 686
    const/4 v14, 0x6

    invoke-virtual {v2, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v14

    .line 687
    .local v14, "subframes":Ljava/lang/String;
    if-eqz v14, :cond_2

    .line 689
    nop

    .line 688
    invoke-static {v14}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v12

    long-to-double v12, v12

    iget v15, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;->subFrameRate:I

    const-wide v16, 0x412e848000000000L    # 1000000.0

    int-to-double v4, v15

    div-double/2addr v12, v4

    iget v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;->effectiveFrameRate:F

    float-to-double v4, v4

    div-double/2addr v12, v4

    goto :goto_2

    .line 690
    :cond_2
    const-wide v16, 0x412e848000000000L    # 1000000.0

    :goto_2
    add-double/2addr v10, v12

    .line 691
    mul-double v4, v10, v16

    double-to-long v4, v4

    return-wide v4

    .line 693
    .end local v3    # "hours":Ljava/lang/String;
    .end local v6    # "frames":Ljava/lang/String;
    .end local v7    # "fraction":Ljava/lang/String;
    .end local v8    # "seconds":Ljava/lang/String;
    .end local v9    # "minutes":Ljava/lang/String;
    .end local v10    # "durationSeconds":D
    .end local v14    # "subframes":Ljava/lang/String;
    :cond_3
    const-wide v16, 0x412e848000000000L    # 1000000.0

    sget-object v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->OFFSET_TIME:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 694
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 695
    invoke-virtual {v2, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    .line 696
    .local v3, "timeValue":Ljava/lang/String;
    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    .line 697
    .local v4, "offsetSeconds":D
    invoke-virtual {v2, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    .line 698
    .local v11, "unit":Ljava/lang/String;
    invoke-virtual {v11}, Ljava/lang/String;->hashCode()I

    move-result v12

    sparse-switch v12, :sswitch_data_0

    :cond_4
    goto :goto_3

    :sswitch_0
    const-string v6, "ms"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    move v6, v8

    goto :goto_4

    :sswitch_1
    const-string/jumbo v7, "t"

    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_4

    :sswitch_2
    const-string v6, "s"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    move v6, v9

    goto :goto_4

    :sswitch_3
    const-string v6, "m"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    move v6, v10

    goto :goto_4

    :sswitch_4
    const-string v6, "h"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    const/4 v6, 0x0

    goto :goto_4

    :sswitch_5
    const-string v6, "f"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    move v6, v7

    goto :goto_4

    :goto_3
    const/4 v6, -0x1

    :goto_4
    packed-switch v6, :pswitch_data_0

    goto :goto_5

    .line 715
    :pswitch_0
    iget v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;->tickRate:I

    int-to-double v6, v6

    div-double/2addr v4, v6

    goto :goto_5

    .line 712
    :pswitch_1
    iget v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;->effectiveFrameRate:F

    float-to-double v6, v6

    div-double/2addr v4, v6

    .line 713
    goto :goto_5

    .line 709
    :pswitch_2
    const-wide v6, 0x408f400000000000L    # 1000.0

    div-double/2addr v4, v6

    .line 710
    goto :goto_5

    .line 707
    :pswitch_3
    goto :goto_5

    .line 703
    :pswitch_4
    const-wide/high16 v6, 0x404e000000000000L    # 60.0

    mul-double/2addr v4, v6

    .line 704
    goto :goto_5

    .line 700
    :pswitch_5
    const-wide v6, 0x40ac200000000000L    # 3600.0

    mul-double/2addr v4, v6

    .line 701
    nop

    .line 718
    :goto_5
    mul-double v6, v4, v16

    double-to-long v6, v6

    return-wide v6

    .line 720
    .end local v3    # "timeValue":Ljava/lang/String;
    .end local v4    # "offsetSeconds":D
    .end local v11    # "unit":Ljava/lang/String;
    :cond_5
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Malformed time expression: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;-><init>(Ljava/lang/String;)V

    throw v3

    :sswitch_data_0
    .sparse-switch
        0x66 -> :sswitch_5
        0x68 -> :sswitch_4
        0x6d -> :sswitch_3
        0x73 -> :sswitch_2
        0x74 -> :sswitch_1
        0xda6 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private parseTtsExtent(Lorg/xmlpull/v1/XmlPullParser;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$TtsExtent;
    .locals 7
    .param p1, "xmlParser"    # Lorg/xmlpull/v1/XmlPullParser;

    .line 237
    const-string v0, "extent"

    invoke-static {p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/XmlPullParserUtil;->getAttributeValue(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 238
    .local v0, "ttsExtent":Ljava/lang/String;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 239
    return-object v1

    .line 242
    :cond_0
    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->PIXEL_COORDINATES:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 243
    .local v2, "extentMatcher":Ljava/util/regex/Matcher;
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v3

    const-string v4, "TtmlDecoder"

    if-nez v3, :cond_1

    .line 244
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Ignoring non-pixel tts extent: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    return-object v1

    .line 248
    :cond_1
    const/4 v3, 0x1

    :try_start_0
    invoke-virtual {v2, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 249
    .local v3, "width":I
    const/4 v5, 0x2

    invoke-virtual {v2, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 250
    .local v5, "height":I
    new-instance v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$TtsExtent;

    invoke-direct {v6, v3, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$TtsExtent;-><init>(II)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v6

    .line 251
    .end local v3    # "width":I
    .end local v5    # "height":I
    :catch_0
    move-exception v3

    .line 252
    .local v3, "e":Ljava/lang/NumberFormatException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Ignoring malformed tts extent: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    return-object v1
.end method


# virtual methods
.method protected decode([BIZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;
    .locals 20
    .param p1, "bytes"    # [B
    .param p2, "length"    # I
    .param p3, "reset"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
        }
    .end annotation

    .line 109
    move-object/from16 v1, p0

    :try_start_0
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->xmlParserFactory:Lorg/xmlpull/v1/XmlPullParserFactory;

    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v2

    .line 110
    .local v2, "xmlParser":Lorg/xmlpull/v1/XmlPullParser;
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 111
    .local v3, "globalStyles":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;>;"
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 112
    .local v6, "regionMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;>;"
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 113
    .local v7, "imageMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v0, ""

    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;-><init>(Ljava/lang/String;)V

    invoke-interface {v6, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    new-instance v0, Ljava/io/ByteArrayInputStream;
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3

    const/4 v4, 0x0

    move-object/from16 v8, p1

    move/from16 v9, p2

    :try_start_1
    invoke-direct {v0, v8, v4, v9}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    move-object v10, v0

    .line 115
    .local v10, "inputStream":Ljava/io/ByteArrayInputStream;
    invoke-interface {v2, v10, v5}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 116
    const/4 v0, 0x0

    .line 117
    .local v0, "ttmlSubtitle":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlSubtitle;
    new-instance v4, Ljava/util/ArrayDeque;

    invoke-direct {v4}, Ljava/util/ArrayDeque;-><init>()V

    move-object v11, v4

    .line 118
    .local v11, "nodeStack":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;>;"
    const/4 v4, 0x0

    .line 119
    .local v4, "unsupportedNodeDepth":I
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v5

    .line 120
    .local v5, "eventType":I
    sget-object v12, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->DEFAULT_FRAME_AND_TICK_RATE:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;

    .line 121
    .local v12, "frameAndTickRate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    sget-object v13, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->DEFAULT_CELL_RESOLUTION:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;

    .line 122
    .local v13, "cellResolution":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;
    const/4 v14, 0x0

    move-object/from16 v19, v12

    move-object v12, v0

    move-object/from16 v0, v19

    move-object/from16 v19, v13

    move v13, v4

    move-object/from16 v4, v19

    move-object/from16 v19, v14

    move v14, v5

    move-object/from16 v5, v19

    .line 123
    .local v0, "frameAndTickRate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    .local v4, "cellResolution":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;
    .local v5, "ttsExtent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$TtsExtent;
    .local v12, "ttmlSubtitle":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlSubtitle;
    .local v13, "unsupportedNodeDepth":I
    .local v14, "eventType":I
    :goto_0
    const/4 v15, 0x1

    if-eq v14, v15, :cond_b

    .line 124
    invoke-virtual {v11}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;

    .line 125
    .local v15, "parent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;
    move-object/from16 v16, v0

    .end local v0    # "frameAndTickRate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    .local v16, "frameAndTickRate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    const/4 v0, 0x2

    if-nez v13, :cond_8

    .line 126
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v17
    :try_end_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    move-object/from16 v18, v17

    .line 127
    .local v18, "name":Ljava/lang/String;
    move-object/from16 v17, v3

    .end local v3    # "globalStyles":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;>;"
    .local v17, "globalStyles":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;>;"
    const-string/jumbo v3, "tt"

    if-ne v14, v0, :cond_4

    .line 128
    move-object/from16 v8, v18

    .end local v18    # "name":Ljava/lang/String;
    .local v8, "name":Ljava/lang/String;
    :try_start_2
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 129
    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->parseFrameAndTickRates(Lorg/xmlpull/v1/XmlPullParser;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;

    move-result-object v0

    .line 130
    .end local v16    # "frameAndTickRate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    .restart local v0    # "frameAndTickRate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    sget-object v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->DEFAULT_CELL_RESOLUTION:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;

    invoke-direct {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->parseCellResolution(Lorg/xmlpull/v1/XmlPullParser;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;

    move-result-object v3

    move-object v4, v3

    .line 131
    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->parseTtsExtent(Lorg/xmlpull/v1/XmlPullParser;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$TtsExtent;

    move-result-object v3

    move-object v5, v3

    move-object/from16 v16, v0

    .line 133
    .end local v0    # "frameAndTickRate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    .restart local v16    # "frameAndTickRate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    :cond_0
    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->isSupportedTag(Ljava/lang/String;)Z

    move-result v0
    :try_end_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    const-string v3, "TtmlDecoder"

    if-nez v0, :cond_1

    .line 134
    :try_start_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Ignoring unsupported tag: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, v16

    move-object/from16 v16, v4

    move-object v4, v7

    move-object v7, v6

    move-object/from16 v6, v17

    goto/16 :goto_3

    .line 136
    :cond_1
    const-string v0, "head"

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 137
    move-object/from16 v1, p0

    move-object/from16 v18, v8

    move-object/from16 v8, v16

    move-object/from16 v3, v17

    .end local v16    # "frameAndTickRate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    .end local v17    # "globalStyles":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;>;"
    .restart local v3    # "globalStyles":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;>;"
    .local v8, "frameAndTickRate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    .restart local v18    # "name":Ljava/lang/String;
    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->parseHeader(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$TtsExtent;Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;
    :try_end_3
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    move-object/from16 v19, v6

    move-object v6, v3

    move-object v3, v7

    move-object/from16 v7, v19

    .local v3, "imageMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v6, "globalStyles":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;>;"
    .local v7, "regionMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;>;"
    move-object/from16 v16, v4

    move-object v4, v3

    goto :goto_1

    .line 140
    .end local v3    # "imageMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v18    # "name":Ljava/lang/String;
    .local v6, "regionMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;>;"
    .local v7, "imageMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v8, "name":Ljava/lang/String;
    .restart local v16    # "frameAndTickRate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    .restart local v17    # "globalStyles":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;>;"
    :cond_2
    move-object/from16 v1, p0

    move-object/from16 v18, v8

    move-object/from16 v8, v16

    move-object/from16 v16, v4

    move-object v4, v7

    move-object v7, v6

    move-object/from16 v6, v17

    .end local v17    # "globalStyles":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;>;"
    .local v4, "imageMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v6, "globalStyles":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;>;"
    .local v7, "regionMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;>;"
    .local v8, "frameAndTickRate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    .local v16, "cellResolution":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;
    .restart local v18    # "name":Ljava/lang/String;
    :try_start_4
    invoke-direct {v1, v2, v15, v7, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder;->parseNode(Lorg/xmlpull/v1/XmlPullParser;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;Ljava/util/Map;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;

    move-result-object v0

    .line 141
    .local v0, "node":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;
    invoke-virtual {v11, v0}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 142
    if-eqz v15, :cond_3

    .line 143
    invoke-virtual {v15, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;->addChild(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;)V
    :try_end_4
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    .line 149
    .end local v0    # "node":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;
    :cond_3
    nop

    .line 159
    .end local v16    # "cellResolution":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;
    .end local v18    # "name":Ljava/lang/String;
    .restart local v3    # "imageMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v4, "cellResolution":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;
    :goto_1
    move-object v0, v8

    .end local v3    # "imageMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v4, "imageMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v16    # "cellResolution":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;
    goto :goto_3

    .line 145
    .restart local v18    # "name":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 146
    .local v0, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
    :try_start_5
    const-string v1, "Suppressing parser error"

    invoke-static {v3, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 148
    nop

    .end local v0    # "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
    add-int/lit8 v13, v13, 0x1

    .line 149
    move-object v0, v8

    goto :goto_3

    .line 151
    .end local v8    # "frameAndTickRate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    .local v4, "cellResolution":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;
    .local v6, "regionMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;>;"
    .local v7, "imageMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v16, "frameAndTickRate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    .restart local v17    # "globalStyles":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;>;"
    :cond_4
    move-object v1, v4

    move-object v4, v7

    move-object v7, v6

    move-object/from16 v6, v17

    .end local v17    # "globalStyles":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;>;"
    .local v1, "cellResolution":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;
    .local v4, "imageMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v6, "globalStyles":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;>;"
    .local v7, "regionMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;>;"
    const/4 v0, 0x4

    if-ne v14, v0, :cond_5

    .line 152
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;->buildTextNode(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;

    move-result-object v0

    invoke-virtual {v15, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;->addChild(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;)V

    goto :goto_2

    .line 153
    :cond_5
    const/4 v0, 0x3

    if-ne v14, v0, :cond_7

    .line 154
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 155
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlSubtitle;

    invoke-virtual {v11}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;

    invoke-direct {v0, v3, v6, v7, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlSubtitle;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;)V

    move-object v12, v0

    .line 157
    :cond_6
    invoke-virtual {v11}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-object/from16 v0, v16

    move-object/from16 v16, v1

    goto :goto_3

    .line 159
    .end local v18    # "name":Ljava/lang/String;
    :cond_7
    :goto_2
    move-object/from16 v0, v16

    move-object/from16 v16, v1

    .end local v1    # "cellResolution":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;
    .local v0, "frameAndTickRate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    .local v16, "cellResolution":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;
    :goto_3
    move-object/from16 v1, v16

    goto :goto_4

    .line 160
    .end local v0    # "frameAndTickRate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    .local v3, "globalStyles":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;>;"
    .local v4, "cellResolution":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;
    .local v6, "regionMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;>;"
    .local v7, "imageMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v16, "frameAndTickRate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    :cond_8
    move-object v1, v4

    move-object v4, v7

    move-object v7, v6

    move-object v6, v3

    .end local v3    # "globalStyles":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;>;"
    .restart local v1    # "cellResolution":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;
    .local v4, "imageMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v6, "globalStyles":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;>;"
    .local v7, "regionMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;>;"
    if-ne v14, v0, :cond_9

    .line 161
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, v16

    goto :goto_4

    .line 162
    :cond_9
    const/4 v0, 0x3

    if-ne v14, v0, :cond_a

    .line 163
    add-int/lit8 v13, v13, -0x1

    move-object/from16 v0, v16

    goto :goto_4

    .line 162
    :cond_a
    move-object/from16 v0, v16

    .line 166
    .end local v16    # "frameAndTickRate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    .restart local v0    # "frameAndTickRate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    :goto_4
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 167
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v3
    :try_end_5
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    move v14, v3

    .line 168
    .end local v15    # "parent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;
    move-object/from16 v8, p1

    move-object v3, v6

    move-object v6, v7

    move-object v7, v4

    move-object v4, v1

    move-object/from16 v1, p0

    goto/16 :goto_0

    .line 169
    .end local v1    # "cellResolution":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;
    .restart local v3    # "globalStyles":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;>;"
    .local v4, "cellResolution":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;
    .local v6, "regionMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;>;"
    .local v7, "imageMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_b
    return-object v12

    .line 172
    .end local v0    # "frameAndTickRate":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$FrameAndTickRate;
    .end local v2    # "xmlParser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v3    # "globalStyles":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlStyle;>;"
    .end local v4    # "cellResolution":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$CellResolution;
    .end local v5    # "ttsExtent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlDecoder$TtsExtent;
    .end local v6    # "regionMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlRegion;>;"
    .end local v7    # "imageMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v10    # "inputStream":Ljava/io/ByteArrayInputStream;
    .end local v11    # "nodeStack":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlNode;>;"
    .end local v12    # "ttmlSubtitle":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ttml/TtmlSubtitle;
    .end local v13    # "unsupportedNodeDepth":I
    .end local v14    # "eventType":I
    :catch_1
    move-exception v0

    goto :goto_5

    .line 170
    :catch_2
    move-exception v0

    goto :goto_6

    .line 172
    :catch_3
    move-exception v0

    move/from16 v9, p2

    .line 173
    .local v0, "e":Ljava/io/IOException;
    :goto_5
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Unexpected error when reading input."

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 170
    .end local v0    # "e":Ljava/io/IOException;
    :catch_4
    move-exception v0

    move/from16 v9, p2

    .line 171
    .local v0, "xppe":Lorg/xmlpull/v1/XmlPullParserException;
    :goto_6
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;

    const-string v2, "Unable to decode source"

    invoke-direct {v1, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method
