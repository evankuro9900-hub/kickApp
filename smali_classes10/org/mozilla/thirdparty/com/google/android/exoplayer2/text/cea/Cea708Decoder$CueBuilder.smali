.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;
.super Ljava/lang/Object;
.source "Cea708Decoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CueBuilder"
.end annotation


# static fields
.field private static final BORDER_AND_EDGE_TYPE_NONE:I = 0x0

.field private static final BORDER_AND_EDGE_TYPE_UNIFORM:I = 0x3

.field public static final COLOR_SOLID_BLACK:I

.field public static final COLOR_SOLID_WHITE:I

.field public static final COLOR_TRANSPARENT:I

.field private static final DEFAULT_PRIORITY:I = 0x4

.field private static final DIRECTION_BOTTOM_TO_TOP:I = 0x3

.field private static final DIRECTION_LEFT_TO_RIGHT:I = 0x0

.field private static final DIRECTION_RIGHT_TO_LEFT:I = 0x1

.field private static final DIRECTION_TOP_TO_BOTTOM:I = 0x2

.field private static final HORIZONTAL_SIZE:I = 0xd1

.field private static final JUSTIFICATION_CENTER:I = 0x2

.field private static final JUSTIFICATION_FULL:I = 0x3

.field private static final JUSTIFICATION_LEFT:I = 0x0

.field private static final JUSTIFICATION_RIGHT:I = 0x1

.field private static final MAXIMUM_ROW_COUNT:I = 0xf

.field private static final PEN_FONT_STYLE_DEFAULT:I = 0x0

.field private static final PEN_FONT_STYLE_MONOSPACED_WITHOUT_SERIFS:I = 0x3

.field private static final PEN_FONT_STYLE_MONOSPACED_WITH_SERIFS:I = 0x1

.field private static final PEN_FONT_STYLE_PROPORTIONALLY_SPACED_WITHOUT_SERIFS:I = 0x4

.field private static final PEN_FONT_STYLE_PROPORTIONALLY_SPACED_WITH_SERIFS:I = 0x2

.field private static final PEN_OFFSET_NORMAL:I = 0x1

.field private static final PEN_SIZE_STANDARD:I = 0x1

.field private static final PEN_STYLE_BACKGROUND:[I

.field private static final PEN_STYLE_EDGE_TYPE:[I

.field private static final PEN_STYLE_FONT_STYLE:[I

.field private static final RELATIVE_CUE_SIZE:I = 0x63

.field private static final VERTICAL_SIZE:I = 0x4a

.field private static final WINDOW_STYLE_FILL:[I

.field private static final WINDOW_STYLE_JUSTIFICATION:[I

.field private static final WINDOW_STYLE_PRINT_DIRECTION:[I

.field private static final WINDOW_STYLE_SCROLL_DIRECTION:[I

.field private static final WINDOW_STYLE_WORD_WRAP:[Z


# instance fields
.field private anchorId:I

.field private backgroundColor:I

.field private backgroundColorStartPosition:I

.field private final captionStringBuilder:Landroid/text/SpannableStringBuilder;

.field private defined:Z

.field private foregroundColor:I

.field private foregroundColorStartPosition:I

.field private horizontalAnchor:I

.field private italicsStartPosition:I

.field private justification:I

.field private penStyleId:I

.field private priority:I

.field private relativePositioning:Z

.field private final rolledUpCaptions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/text/SpannableString;",
            ">;"
        }
    .end annotation
.end field

.field private row:I

.field private rowCount:I

.field private rowLock:Z

.field private underlineStartPosition:I

.field private verticalAnchor:I

.field private visible:Z

.field private windowFillColor:I

.field private windowStyleId:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 803
    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {v0, v0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->getArgbColorFromCeaColor(IIII)I

    move-result v0

    sput v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_SOLID_WHITE:I

    .line 804
    invoke-static {v1, v1, v1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->getArgbColorFromCeaColor(IIII)I

    move-result v0

    sput v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_SOLID_BLACK:I

    .line 805
    const/4 v0, 0x3

    invoke-static {v1, v1, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->getArgbColorFromCeaColor(IIII)I

    move-result v0

    sput v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_TRANSPARENT:I

    .line 821
    const/4 v0, 0x7

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->WINDOW_STYLE_JUSTIFICATION:[I

    .line 826
    new-array v1, v0, [I

    fill-array-data v1, :array_1

    sput-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->WINDOW_STYLE_PRINT_DIRECTION:[I

    .line 831
    new-array v1, v0, [I

    fill-array-data v1, :array_2

    sput-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->WINDOW_STYLE_SCROLL_DIRECTION:[I

    .line 836
    new-array v1, v0, [Z

    fill-array-data v1, :array_3

    sput-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->WINDOW_STYLE_WORD_WRAP:[Z

    .line 839
    sget v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_SOLID_BLACK:I

    sget v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_TRANSPARENT:I

    sget v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_SOLID_BLACK:I

    sget v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_SOLID_BLACK:I

    sget v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_TRANSPARENT:I

    sget v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_SOLID_BLACK:I

    sget v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_SOLID_BLACK:I

    filled-new-array/range {v2 .. v8}, [I

    move-result-object v1

    sput-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->WINDOW_STYLE_FILL:[I

    .line 845
    new-array v1, v0, [I

    fill-array-data v1, :array_4

    sput-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->PEN_STYLE_FONT_STYLE:[I

    .line 852
    new-array v0, v0, [I

    fill-array-data v0, :array_5

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->PEN_STYLE_EDGE_TYPE:[I

    .line 857
    sget v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_SOLID_BLACK:I

    sget v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_SOLID_BLACK:I

    sget v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_SOLID_BLACK:I

    sget v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_SOLID_BLACK:I

    sget v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_SOLID_BLACK:I

    sget v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_TRANSPARENT:I

    sget v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_TRANSPARENT:I

    filled-new-array/range {v1 .. v7}, [I

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->PEN_STYLE_BACKGROUND:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x2
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x2
    .end array-data

    :array_2
    .array-data 4
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x1
    .end array-data

    :array_3
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x1t
        0x1t
        0x1t
        0x0t
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x3
        0x4
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3
        0x3
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 888
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 889
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->rolledUpCaptions:Ljava/util/List;

    .line 890
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->captionStringBuilder:Landroid/text/SpannableStringBuilder;

    .line 891
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->reset()V

    .line 892
    return-void
.end method

.method public static getArgbColorFromCeaColor(III)I
    .locals 1
    .param p0, "red"    # I
    .param p1, "green"    # I
    .param p2, "blue"    # I

    .line 1218
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->getArgbColorFromCeaColor(IIII)I

    move-result v0

    return v0
.end method

.method public static getArgbColorFromCeaColor(IIII)I
    .locals 6
    .param p0, "red"    # I
    .param p1, "green"    # I
    .param p2, "blue"    # I
    .param p3, "opacity"    # I

    .line 1222
    const/4 v0, 0x0

    const/4 v1, 0x4

    invoke-static {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkIndex(III)I

    .line 1223
    invoke-static {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkIndex(III)I

    .line 1224
    invoke-static {p2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkIndex(III)I

    .line 1225
    invoke-static {p3, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkIndex(III)I

    .line 1228
    packed-switch p3, :pswitch_data_0

    .line 1241
    const/16 v1, 0xff

    .local v1, "alpha":I
    goto :goto_0

    .line 1238
    .end local v1    # "alpha":I
    :pswitch_0
    const/4 v1, 0x0

    .line 1239
    .restart local v1    # "alpha":I
    goto :goto_0

    .line 1235
    .end local v1    # "alpha":I
    :pswitch_1
    const/16 v1, 0x7f

    .line 1236
    .restart local v1    # "alpha":I
    goto :goto_0

    .line 1232
    .end local v1    # "alpha":I
    :pswitch_2
    const/16 v1, 0xff

    .line 1233
    .restart local v1    # "alpha":I
    nop

    .line 1247
    :goto_0
    nop

    .line 1248
    const/16 v2, 0xff

    const/4 v3, 0x1

    if-le p0, v3, :cond_0

    move v4, v2

    goto :goto_1

    :cond_0
    move v4, v0

    .line 1249
    :goto_1
    if-le p1, v3, :cond_1

    move v5, v2

    goto :goto_2

    :cond_1
    move v5, v0

    .line 1250
    :goto_2
    if-le p2, v3, :cond_2

    move v0, v2

    .line 1247
    :cond_2
    invoke-static {v1, v4, v5, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public append(C)V
    .locals 3
    .param p1, "text"    # C

    .line 1081
    const/16 v0, 0xa

    if-ne p1, v0, :cond_6

    .line 1082
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->rolledUpCaptions:Ljava/util/List;

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->buildSpannableString()Landroid/text/SpannableString;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1083
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->captionStringBuilder:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->clear()V

    .line 1085
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->italicsStartPosition:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    .line 1086
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->italicsStartPosition:I

    .line 1088
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->underlineStartPosition:I

    if-eq v0, v1, :cond_1

    .line 1089
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->underlineStartPosition:I

    .line 1091
    :cond_1
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->foregroundColorStartPosition:I

    if-eq v0, v1, :cond_2

    .line 1092
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->foregroundColorStartPosition:I

    .line 1094
    :cond_2
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->backgroundColorStartPosition:I

    if-eq v0, v1, :cond_3

    .line 1095
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->backgroundColorStartPosition:I

    .line 1098
    :cond_3
    :goto_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->rowLock:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->rolledUpCaptions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->rowCount:I

    if-ge v0, v1, :cond_5

    :cond_4
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->rolledUpCaptions:Ljava/util/List;

    .line 1099
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xf

    if-lt v0, v1, :cond_7

    .line 1100
    :cond_5
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->rolledUpCaptions:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_0

    .line 1103
    :cond_6
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->captionStringBuilder:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0, p1}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    .line 1105
    :cond_7
    return-void
.end method

.method public backspace()V
    .locals 3

    .line 1074
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->captionStringBuilder:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    .line 1075
    .local v0, "length":I
    if-lez v0, :cond_0

    .line 1076
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->captionStringBuilder:Landroid/text/SpannableStringBuilder;

    add-int/lit8 v2, v0, -0x1

    invoke-virtual {v1, v2, v0}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    .line 1078
    :cond_0
    return-void
.end method

.method public build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Cue;
    .locals 13

    .line 1138
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1140
    const/4 v0, 0x0

    return-object v0

    .line 1143
    :cond_0
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    move-object v2, v0

    .line 1146
    .local v2, "cueString":Landroid/text/SpannableStringBuilder;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->rolledUpCaptions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 1147
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->rolledUpCaptions:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v2, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1148
    const/16 v1, 0xa

    invoke-virtual {v2, v1}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    .line 1146
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1151
    .end local v0    # "i":I
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->buildSpannableString()Landroid/text/SpannableString;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1156
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->justification:I

    packed-switch v0, :pswitch_data_0

    .line 1169
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected justification value: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->justification:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1166
    :pswitch_0
    sget-object v0, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    .line 1167
    .local v0, "alignment":Landroid/text/Layout$Alignment;
    move-object v3, v0

    goto :goto_1

    .line 1163
    .end local v0    # "alignment":Landroid/text/Layout$Alignment;
    :pswitch_1
    sget-object v0, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    .line 1164
    .restart local v0    # "alignment":Landroid/text/Layout$Alignment;
    move-object v3, v0

    goto :goto_1

    .line 1160
    .end local v0    # "alignment":Landroid/text/Layout$Alignment;
    :pswitch_2
    sget-object v0, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    .line 1161
    .restart local v0    # "alignment":Landroid/text/Layout$Alignment;
    move-object v3, v0

    .line 1174
    .end local v0    # "alignment":Landroid/text/Layout$Alignment;
    .local v3, "alignment":Landroid/text/Layout$Alignment;
    :goto_1
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->relativePositioning:Z

    .line 1178
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->horizontalAnchor:I

    .line 1174
    if-eqz v0, :cond_2

    .line 1175
    int-to-float v0, v1

    const/high16 v1, 0x42c60000    # 99.0f

    div-float/2addr v0, v1

    .line 1176
    .local v0, "position":F
    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->verticalAnchor:I

    int-to-float v4, v4

    div-float/2addr v4, v1

    .local v4, "line":F
    goto :goto_2

    .line 1178
    .end local v0    # "position":F
    .end local v4    # "line":F
    :cond_2
    int-to-float v0, v1

    const/high16 v1, 0x43510000    # 209.0f

    div-float/2addr v0, v1

    .line 1179
    .restart local v0    # "position":F
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->verticalAnchor:I

    int-to-float v1, v1

    const/high16 v4, 0x42940000    # 74.0f

    div-float v4, v1, v4

    .line 1182
    .restart local v4    # "line":F
    :goto_2
    const v1, 0x3f666666    # 0.9f

    mul-float v5, v0, v1

    const v6, 0x3d4ccccd    # 0.05f

    add-float v7, v5, v6

    .line 1183
    .end local v0    # "position":F
    .local v7, "position":F
    mul-float/2addr v1, v4

    add-float v4, v1, v6

    .line 1193
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->anchorId:I

    rem-int/lit8 v0, v0, 0x3

    const/4 v1, 0x1

    if-nez v0, :cond_3

    .line 1194
    const/4 v0, 0x0

    move v6, v0

    .local v0, "verticalAnchorType":I
    goto :goto_3

    .line 1195
    .end local v0    # "verticalAnchorType":I
    :cond_3
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->anchorId:I

    rem-int/lit8 v0, v0, 0x3

    if-ne v0, v1, :cond_4

    .line 1196
    const/4 v0, 0x1

    move v6, v0

    .restart local v0    # "verticalAnchorType":I
    goto :goto_3

    .line 1198
    .end local v0    # "verticalAnchorType":I
    :cond_4
    const/4 v0, 0x2

    move v6, v0

    .line 1202
    .local v6, "verticalAnchorType":I
    :goto_3
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->anchorId:I

    div-int/lit8 v0, v0, 0x3

    if-nez v0, :cond_5

    .line 1203
    const/4 v0, 0x0

    move v8, v0

    .local v0, "horizontalAnchorType":I
    goto :goto_4

    .line 1204
    .end local v0    # "horizontalAnchorType":I
    :cond_5
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->anchorId:I

    div-int/lit8 v0, v0, 0x3

    if-ne v0, v1, :cond_6

    .line 1205
    const/4 v0, 0x1

    move v8, v0

    .restart local v0    # "horizontalAnchorType":I
    goto :goto_4

    .line 1207
    .end local v0    # "horizontalAnchorType":I
    :cond_6
    const/4 v0, 0x2

    move v8, v0

    .line 1210
    .local v8, "horizontalAnchorType":I
    :goto_4
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->windowFillColor:I

    sget v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_SOLID_BLACK:I

    if-eq v0, v5, :cond_7

    goto :goto_5

    :cond_7
    const/4 v1, 0x0

    :goto_5
    move v10, v1

    .line 1212
    .local v10, "windowColorSet":Z
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Cue;

    iget v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->windowFillColor:I

    iget v12, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->priority:I

    const/4 v5, 0x0

    const v9, -0x800001

    invoke-direct/range {v1 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Cue;-><init>(Ljava/lang/CharSequence;Landroid/text/Layout$Alignment;FIIFIFZII)V

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public buildSpannableString()Landroid/text/SpannableString;
    .locals 6

    .line 1108
    new-instance v0, Landroid/text/SpannableStringBuilder;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->captionStringBuilder:Landroid/text/SpannableStringBuilder;

    invoke-direct {v0, v1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 1110
    .local v0, "spannableStringBuilder":Landroid/text/SpannableStringBuilder;
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    .line 1112
    .local v1, "length":I
    if-lez v1, :cond_3

    .line 1113
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->italicsStartPosition:I

    const/16 v3, 0x21

    const/4 v4, -0x1

    if-eq v2, v4, :cond_0

    .line 1114
    new-instance v2, Landroid/text/style/StyleSpan;

    const/4 v5, 0x2

    invoke-direct {v2, v5}, Landroid/text/style/StyleSpan;-><init>(I)V

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->italicsStartPosition:I

    invoke-virtual {v0, v2, v5, v1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1118
    :cond_0
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->underlineStartPosition:I

    if-eq v2, v4, :cond_1

    .line 1119
    new-instance v2, Landroid/text/style/UnderlineSpan;

    invoke-direct {v2}, Landroid/text/style/UnderlineSpan;-><init>()V

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->underlineStartPosition:I

    invoke-virtual {v0, v2, v5, v1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1123
    :cond_1
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->foregroundColorStartPosition:I

    if-eq v2, v4, :cond_2

    .line 1124
    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->foregroundColor:I

    invoke-direct {v2, v5}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->foregroundColorStartPosition:I

    invoke-virtual {v0, v2, v5, v1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1128
    :cond_2
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->backgroundColorStartPosition:I

    if-eq v2, v4, :cond_3

    .line 1129
    new-instance v2, Landroid/text/style/BackgroundColorSpan;

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->backgroundColor:I

    invoke-direct {v2, v4}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->backgroundColorStartPosition:I

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1134
    :cond_3
    new-instance v2, Landroid/text/SpannableString;

    invoke-direct {v2, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    return-object v2
.end method

.method public clear()V
    .locals 1

    .line 920
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->rolledUpCaptions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 921
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->captionStringBuilder:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->clear()V

    .line 922
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->italicsStartPosition:I

    .line 923
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->underlineStartPosition:I

    .line 924
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->foregroundColorStartPosition:I

    .line 925
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->backgroundColorStartPosition:I

    .line 926
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->row:I

    .line 927
    return-void
.end method

.method public defineWindow(ZZZIZIIIIIII)V
    .locals 17
    .param p1, "visible"    # Z
    .param p2, "rowLock"    # Z
    .param p3, "columnLock"    # Z
    .param p4, "priority"    # I
    .param p5, "relativePositioning"    # Z
    .param p6, "verticalAnchor"    # I
    .param p7, "horizontalAnchor"    # I
    .param p8, "rowCount"    # I
    .param p9, "columnCount"    # I
    .param p10, "anchorId"    # I
    .param p11, "windowStyleId"    # I
    .param p12, "penStyleId"    # I

    .line 944
    move-object/from16 v0, p0

    move/from16 v8, p2

    move/from16 v9, p11

    move/from16 v10, p12

    const/4 v1, 0x1

    iput-boolean v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->defined:Z

    .line 945
    move/from16 v11, p1

    iput-boolean v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->visible:Z

    .line 946
    iput-boolean v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->rowLock:Z

    .line 947
    move/from16 v12, p4

    iput v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->priority:I

    .line 948
    move/from16 v13, p5

    iput-boolean v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->relativePositioning:Z

    .line 949
    move/from16 v14, p6

    iput v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->verticalAnchor:I

    .line 950
    move/from16 v15, p7

    iput v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->horizontalAnchor:I

    .line 951
    move/from16 v1, p10

    iput v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->anchorId:I

    .line 954
    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->rowCount:I

    add-int/lit8 v3, p8, 0x1

    if-eq v2, v3, :cond_2

    .line 955
    add-int/lit8 v2, p8, 0x1

    iput v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->rowCount:I

    .line 958
    :goto_0
    if-eqz v8, :cond_0

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->rolledUpCaptions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    iget v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->rowCount:I

    if-ge v2, v3, :cond_1

    :cond_0
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->rolledUpCaptions:Ljava/util/List;

    .line 959
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0xf

    if-lt v2, v3, :cond_2

    .line 960
    :cond_1
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->rolledUpCaptions:Ljava/util/List;

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_0

    .line 966
    :cond_2
    if-eqz v9, :cond_3

    iget v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->windowStyleId:I

    if-eq v2, v9, :cond_3

    .line 967
    iput v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->windowStyleId:I

    .line 969
    add-int/lit8 v16, v9, -0x1

    .line 971
    .local v16, "windowStyleIdIndex":I
    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->WINDOW_STYLE_FILL:[I

    aget v2, v2, v16

    move v1, v2

    sget v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_TRANSPARENT:I

    sget-object v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->WINDOW_STYLE_WORD_WRAP:[Z

    aget-boolean v3, v3, v16

    sget-object v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->WINDOW_STYLE_PRINT_DIRECTION:[I

    aget v5, v4, v16

    sget-object v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->WINDOW_STYLE_SCROLL_DIRECTION:[I

    aget v6, v4, v16

    sget-object v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->WINDOW_STYLE_JUSTIFICATION:[I

    aget v7, v4, v16

    const/4 v4, 0x0

    invoke-virtual/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->setWindowAttributes(IIZIIII)V

    .line 978
    .end local v16    # "windowStyleIdIndex":I
    :cond_3
    if-eqz v10, :cond_4

    iget v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->penStyleId:I

    if-eq v1, v10, :cond_4

    .line 979
    iput v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->penStyleId:I

    .line 981
    add-int/lit8 v16, v10, -0x1

    .line 984
    .local v16, "penStyleIdIndex":I
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->PEN_STYLE_EDGE_TYPE:[I

    aget v6, v1, v16

    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->PEN_STYLE_FONT_STYLE:[I

    aget v7, v1, v16

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->setPenAttributes(IIIZZII)V

    .line 986
    sget v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_SOLID_WHITE:I

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->PEN_STYLE_BACKGROUND:[I

    aget v2, v2, v16

    sget v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_SOLID_BLACK:I

    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->setPenColor(III)V

    .line 988
    .end local v16    # "penStyleIdIndex":I
    :cond_4
    return-void
.end method

.method public isDefined()Z
    .locals 1

    .line 930
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->defined:Z

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 895
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->isDefined()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->rolledUpCaptions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->captionStringBuilder:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public isVisible()Z
    .locals 1

    .line 938
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->visible:Z

    return v0
.end method

.method public reset()V
    .locals 2

    .line 899
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->clear()V

    .line 901
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->defined:Z

    .line 902
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->visible:Z

    .line 903
    const/4 v1, 0x4

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->priority:I

    .line 904
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->relativePositioning:Z

    .line 905
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->verticalAnchor:I

    .line 906
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->horizontalAnchor:I

    .line 907
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->anchorId:I

    .line 908
    const/16 v1, 0xf

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->rowCount:I

    .line 909
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->rowLock:Z

    .line 910
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->justification:I

    .line 911
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->windowStyleId:I

    .line 912
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->penStyleId:I

    .line 913
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_SOLID_BLACK:I

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->windowFillColor:I

    .line 915
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_SOLID_WHITE:I

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->foregroundColor:I

    .line 916
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_SOLID_BLACK:I

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->backgroundColor:I

    .line 917
    return-void
.end method

.method public setPenAttributes(IIIZZII)V
    .locals 6
    .param p1, "textTag"    # I
    .param p2, "offset"    # I
    .param p3, "penSize"    # I
    .param p4, "italicsToggle"    # Z
    .param p5, "underlineToggle"    # Z
    .param p6, "edgeType"    # I
    .param p7, "fontStyle"    # I

    .line 1008
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->italicsStartPosition:I

    const/16 v1, 0x21

    const/4 v2, -0x1

    if-eq v0, v2, :cond_0

    .line 1009
    if-nez p4, :cond_1

    .line 1010
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->captionStringBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v3, Landroid/text/style/StyleSpan;

    const/4 v4, 0x2

    invoke-direct {v3, v4}, Landroid/text/style/StyleSpan;-><init>(I)V

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->italicsStartPosition:I

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->captionStringBuilder:Landroid/text/SpannableStringBuilder;

    .line 1011
    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    .line 1010
    invoke-virtual {v0, v3, v4, v5, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1012
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->italicsStartPosition:I

    goto :goto_0

    .line 1014
    :cond_0
    if-eqz p4, :cond_1

    .line 1015
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->captionStringBuilder:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->italicsStartPosition:I

    .line 1018
    :cond_1
    :goto_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->underlineStartPosition:I

    if-eq v0, v2, :cond_2

    .line 1019
    if-nez p5, :cond_3

    .line 1020
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->captionStringBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v3, Landroid/text/style/UnderlineSpan;

    invoke-direct {v3}, Landroid/text/style/UnderlineSpan;-><init>()V

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->underlineStartPosition:I

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->captionStringBuilder:Landroid/text/SpannableStringBuilder;

    .line 1021
    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    .line 1020
    invoke-virtual {v0, v3, v4, v5, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1022
    iput v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->underlineStartPosition:I

    goto :goto_1

    .line 1024
    :cond_2
    if-eqz p5, :cond_3

    .line 1025
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->captionStringBuilder:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->underlineStartPosition:I

    .line 1030
    :cond_3
    :goto_1
    return-void
.end method

.method public setPenColor(III)V
    .locals 6
    .param p1, "foregroundColor"    # I
    .param p2, "backgroundColor"    # I
    .param p3, "edgeColor"    # I

    .line 1033
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->foregroundColorStartPosition:I

    const/16 v1, 0x21

    const/4 v2, -0x1

    if-eq v0, v2, :cond_0

    .line 1034
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->foregroundColor:I

    if-eq v0, p1, :cond_0

    .line 1035
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->captionStringBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v3, Landroid/text/style/ForegroundColorSpan;

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->foregroundColor:I

    invoke-direct {v3, v4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->foregroundColorStartPosition:I

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->captionStringBuilder:Landroid/text/SpannableStringBuilder;

    .line 1036
    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    .line 1035
    invoke-virtual {v0, v3, v4, v5, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1040
    :cond_0
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_SOLID_WHITE:I

    if-eq p1, v0, :cond_1

    .line 1041
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->captionStringBuilder:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->foregroundColorStartPosition:I

    .line 1042
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->foregroundColor:I

    .line 1045
    :cond_1
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->backgroundColorStartPosition:I

    if-eq v0, v2, :cond_2

    .line 1046
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->backgroundColor:I

    if-eq v0, p2, :cond_2

    .line 1047
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->captionStringBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v2, Landroid/text/style/BackgroundColorSpan;

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->backgroundColor:I

    invoke-direct {v2, v3}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->backgroundColorStartPosition:I

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->captionStringBuilder:Landroid/text/SpannableStringBuilder;

    .line 1048
    invoke-virtual {v4}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    .line 1047
    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1052
    :cond_2
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->COLOR_SOLID_BLACK:I

    if-eq p2, v0, :cond_3

    .line 1053
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->captionStringBuilder:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->backgroundColorStartPosition:I

    .line 1054
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->backgroundColor:I

    .line 1058
    :cond_3
    return-void
.end method

.method public setPenLocation(II)V
    .locals 1
    .param p1, "row"    # I
    .param p2, "column"    # I

    .line 1067
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->row:I

    if-eq v0, p1, :cond_0

    .line 1068
    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 1070
    :cond_0
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->row:I

    .line 1071
    return-void
.end method

.method public setVisibility(Z)V
    .locals 0
    .param p1, "visible"    # Z

    .line 934
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->visible:Z

    .line 935
    return-void
.end method

.method public setWindowAttributes(IIZIIII)V
    .locals 0
    .param p1, "fillColor"    # I
    .param p2, "borderColor"    # I
    .param p3, "wordWrapToggle"    # Z
    .param p4, "borderType"    # I
    .param p5, "printDirection"    # I
    .param p6, "scrollDirection"    # I
    .param p7, "justification"    # I

    .line 993
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->windowFillColor:I

    .line 998
    iput p7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->justification:I

    .line 1000
    return-void
.end method
