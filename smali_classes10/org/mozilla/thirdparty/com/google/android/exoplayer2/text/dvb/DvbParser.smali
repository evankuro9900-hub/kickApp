.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;
.super Ljava/lang/Object;
.source "DvbParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageRegion;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;
    }
.end annotation


# static fields
.field private static final DATA_TYPE_24_TABLE_DATA:I = 0x20

.field private static final DATA_TYPE_28_TABLE_DATA:I = 0x21

.field private static final DATA_TYPE_2BP_CODE_STRING:I = 0x10

.field private static final DATA_TYPE_48_TABLE_DATA:I = 0x22

.field private static final DATA_TYPE_4BP_CODE_STRING:I = 0x11

.field private static final DATA_TYPE_8BP_CODE_STRING:I = 0x12

.field private static final DATA_TYPE_END_LINE:I = 0xf0

.field private static final OBJECT_CODING_PIXELS:I = 0x0

.field private static final OBJECT_CODING_STRING:I = 0x1

.field private static final PAGE_STATE_NORMAL:I = 0x0

.field private static final REGION_DEPTH_4_BIT:I = 0x2

.field private static final REGION_DEPTH_8_BIT:I = 0x3

.field private static final SEGMENT_TYPE_CLUT_DEFINITION:I = 0x12

.field private static final SEGMENT_TYPE_DISPLAY_DEFINITION:I = 0x14

.field private static final SEGMENT_TYPE_OBJECT_DATA:I = 0x13

.field private static final SEGMENT_TYPE_PAGE_COMPOSITION:I = 0x10

.field private static final SEGMENT_TYPE_REGION_COMPOSITION:I = 0x11

.field private static final TAG:Ljava/lang/String; = "DvbParser"

.field private static final defaultMap2To4:[B

.field private static final defaultMap2To8:[B

.field private static final defaultMap4To8:[B


# instance fields
.field private bitmap:Landroid/graphics/Bitmap;

.field private final canvas:Landroid/graphics/Canvas;

.field private final defaultClutDefinition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;

.field private final defaultDisplayDefinition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;

.field private final defaultPaint:Landroid/graphics/Paint;

.field private final fillRegionPaint:Landroid/graphics/Paint;

.field private final subtitleService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 73
    const/4 v0, 0x4

    new-array v1, v0, [B

    fill-array-data v1, :array_0

    sput-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->defaultMap2To4:[B

    .line 75
    new-array v0, v0, [B

    fill-array-data v0, :array_1

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->defaultMap2To8:[B

    .line 77
    const/16 v0, 0x10

    new-array v0, v0, [B

    fill-array-data v0, :array_2

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->defaultMap4To8:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x0t
        0x7t
        0x8t
        0xft
    .end array-data

    :array_1
    .array-data 1
        0x0t
        0x77t
        -0x78t
        -0x1t
    .end array-data

    :array_2
    .array-data 1
        0x0t
        0x11t
        0x22t
        0x33t
        0x44t
        0x55t
        0x66t
        0x77t
        -0x78t
        -0x67t
        -0x56t
        -0x45t
        -0x34t
        -0x23t
        -0x12t
        -0x1t
    .end array-data
.end method

.method public constructor <init>(II)V
    .locals 8
    .param p1, "subtitlePageId"    # I
    .param p2, "ancillaryPageId"    # I

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->defaultPaint:Landroid/graphics/Paint;

    .line 100
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->defaultPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 101
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->defaultPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 102
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->defaultPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 103
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->fillRegionPaint:Landroid/graphics/Paint;

    .line 104
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->fillRegionPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 105
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->fillRegionPaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->DST_OVER:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 106
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->fillRegionPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 107
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0}, Landroid/graphics/Canvas;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->canvas:Landroid/graphics/Canvas;

    .line 108
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;

    const/4 v6, 0x0

    const/16 v7, 0x23f

    const/16 v2, 0x2cf

    const/16 v3, 0x23f

    const/4 v4, 0x0

    const/16 v5, 0x2cf

    invoke-direct/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;-><init>(IIIIII)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->defaultDisplayDefinition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;

    .line 109
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;

    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->generateDefault2BitClutEntries()[I

    move-result-object v1

    .line 110
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->generateDefault4BitClutEntries()[I

    move-result-object v2

    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->generateDefault8BitClutEntries()[I

    move-result-object v3

    invoke-direct {v0, v4, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;-><init>(I[I[I[I)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->defaultClutDefinition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;

    .line 111
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;

    invoke-direct {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;-><init>(II)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->subtitleService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;

    .line 112
    return-void
.end method

.method private static buildClutMapTable(IILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;)[B
    .locals 3
    .param p0, "length"    # I
    .param p1, "bitsPerEntry"    # I
    .param p2, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    .line 831
    new-array v0, p0, [B

    .line 832
    .local v0, "clutMapTable":[B
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, p0, :cond_0

    .line 833
    invoke-virtual {p2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v2

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 832
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 835
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method private static generateDefault2BitClutEntries()[I
    .locals 3

    .line 506
    const/4 v0, 0x4

    new-array v0, v0, [I

    .line 507
    .local v0, "entries":[I
    const/4 v1, 0x0

    aput v1, v0, v1

    .line 508
    const/4 v1, 0x1

    const/4 v2, -0x1

    aput v2, v0, v1

    .line 509
    const/4 v1, 0x2

    const/high16 v2, -0x1000000

    aput v2, v0, v1

    .line 510
    const/4 v1, 0x3

    const v2, -0x808081

    aput v2, v0, v1

    .line 511
    return-object v0
.end method

.method private static generateDefault4BitClutEntries()[I
    .locals 8

    .line 515
    const/16 v0, 0x10

    new-array v0, v0, [I

    .line 516
    .local v0, "entries":[I
    const/4 v1, 0x0

    aput v1, v0, v1

    .line 517
    const/4 v2, 0x1

    .local v2, "i":I
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_7

    .line 518
    const/16 v3, 0x8

    const/16 v4, 0xff

    if-ge v2, v3, :cond_3

    .line 519
    nop

    .line 521
    and-int/lit8 v3, v2, 0x1

    if-eqz v3, :cond_0

    move v3, v4

    goto :goto_1

    :cond_0
    move v3, v1

    .line 522
    :goto_1
    and-int/lit8 v5, v2, 0x2

    if-eqz v5, :cond_1

    move v5, v4

    goto :goto_2

    :cond_1
    move v5, v1

    .line 523
    :goto_2
    and-int/lit8 v6, v2, 0x4

    if-eqz v6, :cond_2

    move v6, v4

    goto :goto_3

    :cond_2
    move v6, v1

    .line 519
    :goto_3
    invoke-static {v4, v3, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->getColor(IIII)I

    move-result v3

    aput v3, v0, v2

    goto :goto_7

    .line 525
    :cond_3
    nop

    .line 527
    and-int/lit8 v3, v2, 0x1

    const/16 v5, 0x7f

    if-eqz v3, :cond_4

    move v3, v5

    goto :goto_4

    :cond_4
    move v3, v1

    .line 528
    :goto_4
    and-int/lit8 v6, v2, 0x2

    if-eqz v6, :cond_5

    move v6, v5

    goto :goto_5

    :cond_5
    move v6, v1

    .line 529
    :goto_5
    and-int/lit8 v7, v2, 0x4

    if-eqz v7, :cond_6

    goto :goto_6

    :cond_6
    move v5, v1

    .line 525
    :goto_6
    invoke-static {v4, v3, v6, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->getColor(IIII)I

    move-result v3

    aput v3, v0, v2

    .line 517
    :goto_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 532
    .end local v2    # "i":I
    :cond_7
    return-object v0
.end method

.method private static generateDefault8BitClutEntries()[I
    .locals 10

    .line 536
    const/16 v0, 0x100

    new-array v0, v0, [I

    .line 537
    .local v0, "entries":[I
    const/4 v1, 0x0

    aput v1, v0, v1

    .line 538
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_1c

    .line 539
    const/16 v3, 0x8

    const/16 v4, 0xff

    if-ge v2, v3, :cond_3

    .line 540
    nop

    .line 542
    and-int/lit8 v3, v2, 0x1

    if-eqz v3, :cond_0

    move v3, v4

    goto :goto_1

    :cond_0
    move v3, v1

    .line 543
    :goto_1
    and-int/lit8 v5, v2, 0x2

    if-eqz v5, :cond_1

    move v5, v4

    goto :goto_2

    :cond_1
    move v5, v1

    .line 544
    :goto_2
    and-int/lit8 v6, v2, 0x4

    if-eqz v6, :cond_2

    goto :goto_3

    :cond_2
    move v4, v1

    .line 540
    :goto_3
    const/16 v6, 0x3f

    invoke-static {v6, v3, v5, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->getColor(IIII)I

    move-result v3

    aput v3, v0, v2

    goto/16 :goto_1c

    .line 546
    :cond_3
    and-int/lit16 v3, v2, 0x88

    const/16 v5, 0x7f

    const/16 v6, 0xaa

    const/16 v7, 0x2b

    const/16 v8, 0x55

    sparse-switch v3, :sswitch_data_0

    goto/16 :goto_1c

    .line 569
    :sswitch_0
    nop

    .line 571
    and-int/lit8 v3, v2, 0x1

    if-eqz v3, :cond_4

    move v3, v7

    goto :goto_4

    :cond_4
    move v3, v1

    :goto_4
    and-int/lit8 v5, v2, 0x10

    if-eqz v5, :cond_5

    move v5, v8

    goto :goto_5

    :cond_5
    move v5, v1

    :goto_5
    add-int/2addr v3, v5

    .line 572
    and-int/lit8 v5, v2, 0x2

    if-eqz v5, :cond_6

    move v5, v7

    goto :goto_6

    :cond_6
    move v5, v1

    :goto_6
    and-int/lit8 v6, v2, 0x20

    if-eqz v6, :cond_7

    move v6, v8

    goto :goto_7

    :cond_7
    move v6, v1

    :goto_7
    add-int/2addr v5, v6

    .line 573
    and-int/lit8 v6, v2, 0x4

    if-eqz v6, :cond_8

    goto :goto_8

    :cond_8
    move v7, v1

    :goto_8
    and-int/lit8 v6, v2, 0x40

    if-eqz v6, :cond_9

    goto :goto_9

    :cond_9
    move v8, v1

    :goto_9
    add-int/2addr v7, v8

    .line 569
    invoke-static {v4, v3, v5, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->getColor(IIII)I

    move-result v3

    aput v3, v0, v2

    goto/16 :goto_1c

    .line 562
    :sswitch_1
    nop

    .line 564
    and-int/lit8 v3, v2, 0x1

    if-eqz v3, :cond_a

    move v3, v7

    goto :goto_a

    :cond_a
    move v3, v1

    :goto_a
    add-int/2addr v3, v5

    and-int/lit8 v6, v2, 0x10

    if-eqz v6, :cond_b

    move v6, v8

    goto :goto_b

    :cond_b
    move v6, v1

    :goto_b
    add-int/2addr v3, v6

    .line 565
    and-int/lit8 v6, v2, 0x2

    if-eqz v6, :cond_c

    move v6, v7

    goto :goto_c

    :cond_c
    move v6, v1

    :goto_c
    add-int/2addr v6, v5

    and-int/lit8 v9, v2, 0x20

    if-eqz v9, :cond_d

    move v9, v8

    goto :goto_d

    :cond_d
    move v9, v1

    :goto_d
    add-int/2addr v6, v9

    .line 566
    and-int/lit8 v9, v2, 0x4

    if-eqz v9, :cond_e

    goto :goto_e

    :cond_e
    move v7, v1

    :goto_e
    add-int/2addr v7, v5

    and-int/lit8 v5, v2, 0x40

    if-eqz v5, :cond_f

    goto :goto_f

    :cond_f
    move v8, v1

    :goto_f
    add-int/2addr v7, v8

    .line 562
    invoke-static {v4, v3, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->getColor(IIII)I

    move-result v3

    aput v3, v0, v2

    .line 567
    goto/16 :goto_1c

    .line 555
    :sswitch_2
    nop

    .line 557
    and-int/lit8 v3, v2, 0x1

    if-eqz v3, :cond_10

    move v3, v8

    goto :goto_10

    :cond_10
    move v3, v1

    :goto_10
    and-int/lit8 v4, v2, 0x10

    if-eqz v4, :cond_11

    move v4, v6

    goto :goto_11

    :cond_11
    move v4, v1

    :goto_11
    add-int/2addr v3, v4

    .line 558
    and-int/lit8 v4, v2, 0x2

    if-eqz v4, :cond_12

    move v4, v8

    goto :goto_12

    :cond_12
    move v4, v1

    :goto_12
    and-int/lit8 v7, v2, 0x20

    if-eqz v7, :cond_13

    move v7, v6

    goto :goto_13

    :cond_13
    move v7, v1

    :goto_13
    add-int/2addr v4, v7

    .line 559
    and-int/lit8 v7, v2, 0x4

    if-eqz v7, :cond_14

    goto :goto_14

    :cond_14
    move v8, v1

    :goto_14
    and-int/lit8 v7, v2, 0x40

    if-eqz v7, :cond_15

    goto :goto_15

    :cond_15
    move v6, v1

    :goto_15
    add-int/2addr v8, v6

    .line 555
    invoke-static {v5, v3, v4, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->getColor(IIII)I

    move-result v3

    aput v3, v0, v2

    .line 560
    goto :goto_1c

    .line 548
    :sswitch_3
    nop

    .line 550
    and-int/lit8 v3, v2, 0x1

    if-eqz v3, :cond_16

    move v3, v8

    goto :goto_16

    :cond_16
    move v3, v1

    :goto_16
    and-int/lit8 v5, v2, 0x10

    if-eqz v5, :cond_17

    move v5, v6

    goto :goto_17

    :cond_17
    move v5, v1

    :goto_17
    add-int/2addr v3, v5

    .line 551
    and-int/lit8 v5, v2, 0x2

    if-eqz v5, :cond_18

    move v5, v8

    goto :goto_18

    :cond_18
    move v5, v1

    :goto_18
    and-int/lit8 v7, v2, 0x20

    if-eqz v7, :cond_19

    move v7, v6

    goto :goto_19

    :cond_19
    move v7, v1

    :goto_19
    add-int/2addr v5, v7

    .line 552
    and-int/lit8 v7, v2, 0x4

    if-eqz v7, :cond_1a

    goto :goto_1a

    :cond_1a
    move v8, v1

    :goto_1a
    and-int/lit8 v7, v2, 0x40

    if-eqz v7, :cond_1b

    goto :goto_1b

    :cond_1b
    move v6, v1

    :goto_1b
    add-int/2addr v8, v6

    .line 548
    invoke-static {v4, v3, v5, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->getColor(IIII)I

    move-result v3

    aput v3, v0, v2

    .line 553
    nop

    .line 538
    :goto_1c
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 578
    .end local v2    # "i":I
    :cond_1c
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_3
        0x8 -> :sswitch_2
        0x80 -> :sswitch_1
        0x88 -> :sswitch_0
    .end sparse-switch
.end method

.method private static getColor(IIII)I
    .locals 2
    .param p0, "a"    # I
    .param p1, "r"    # I
    .param p2, "g"    # I
    .param p3, "b"    # I

    .line 582
    shl-int/lit8 v0, p0, 0x18

    shl-int/lit8 v1, p1, 0x10

    or-int/2addr v0, v1

    shl-int/lit8 v1, p2, 0x8

    or-int/2addr v0, v1

    or-int/2addr v0, p3

    return v0
.end method

.method private static paint2BitPixelCodeString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;[I[BIILandroid/graphics/Paint;Landroid/graphics/Canvas;)I
    .locals 10
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;
    .param p1, "clutEntries"    # [I
    .param p2, "clutMapTable"    # [B
    .param p3, "column"    # I
    .param p4, "line"    # I
    .param p5, "paint"    # Landroid/graphics/Paint;
    .param p6, "canvas"    # Landroid/graphics/Canvas;

    .line 687
    move-object v5, p5

    const/4 v0, 0x0

    .line 689
    .local v0, "endOfPixelCodeString":Z
    :goto_0
    const/4 v1, 0x0

    .line 690
    .local v1, "runLength":I
    const/4 v2, 0x0

    .line 691
    .local v2, "clutIndex":I
    const/4 v3, 0x2

    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v6

    .line 692
    .local v6, "peek":I
    if-eqz v6, :cond_0

    .line 693
    const/4 v1, 0x1

    .line 694
    move v2, v6

    move v7, v0

    move v8, v1

    move v9, v2

    goto/16 :goto_1

    .line 695
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 696
    const/4 v4, 0x3

    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v7

    add-int/lit8 v1, v7, 0x3

    .line 697
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v2

    move v7, v0

    move v8, v1

    move v9, v2

    goto :goto_1

    .line 698
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 699
    const/4 v1, 0x1

    move v7, v0

    move v8, v1

    move v9, v2

    goto :goto_1

    .line 701
    :cond_2
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v4

    packed-switch v4, :pswitch_data_0

    move v7, v0

    move v8, v1

    move v9, v2

    goto :goto_1

    .line 713
    :pswitch_0
    const/16 v4, 0x8

    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v4

    add-int/lit8 v1, v4, 0x1d

    .line 714
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v2

    move v7, v0

    move v8, v1

    move v9, v2

    goto :goto_1

    .line 709
    :pswitch_1
    const/4 v4, 0x4

    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v4

    add-int/lit8 v1, v4, 0xc

    .line 710
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v2

    .line 711
    move v7, v0

    move v8, v1

    move v9, v2

    goto :goto_1

    .line 706
    :pswitch_2
    const/4 v1, 0x2

    .line 707
    move v7, v0

    move v8, v1

    move v9, v2

    goto :goto_1

    .line 703
    :pswitch_3
    const/4 v0, 0x1

    .line 704
    move v7, v0

    move v8, v1

    move v9, v2

    .line 719
    .end local v0    # "endOfPixelCodeString":Z
    .end local v1    # "runLength":I
    .end local v2    # "clutIndex":I
    .local v7, "endOfPixelCodeString":Z
    .local v8, "runLength":I
    .local v9, "clutIndex":I
    :goto_1
    if-eqz v8, :cond_4

    if-eqz v5, :cond_4

    .line 720
    if-eqz p2, :cond_3

    aget-byte v0, p2, v9

    goto :goto_2

    :cond_3
    move v0, v9

    :goto_2
    aget v0, p1, v0

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 721
    int-to-float v1, p3

    int-to-float v2, p4

    add-int v0, p3, v8

    int-to-float v3, v0

    add-int/lit8 v0, p4, 0x1

    int-to-float v4, v0

    move-object/from16 v0, p6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 724
    :cond_4
    add-int/2addr p3, v8

    .line 725
    .end local v6    # "peek":I
    .end local v8    # "runLength":I
    .end local v9    # "clutIndex":I
    if-eqz v7, :cond_5

    .line 727
    return p3

    .line 725
    :cond_5
    move-object v5, p5

    move v0, v7

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static paint4BitPixelCodeString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;[I[BIILandroid/graphics/Paint;Landroid/graphics/Canvas;)I
    .locals 10
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;
    .param p1, "clutEntries"    # [I
    .param p2, "clutMapTable"    # [B
    .param p3, "column"    # I
    .param p4, "line"    # I
    .param p5, "paint"    # Landroid/graphics/Paint;
    .param p6, "canvas"    # Landroid/graphics/Canvas;

    .line 739
    move-object v5, p5

    const/4 v0, 0x0

    .line 741
    .local v0, "endOfPixelCodeString":Z
    :goto_0
    const/4 v1, 0x0

    .line 742
    .local v1, "runLength":I
    const/4 v2, 0x0

    .line 743
    .local v2, "clutIndex":I
    const/4 v3, 0x4

    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v4

    .line 744
    .local v4, "peek":I
    if-eqz v4, :cond_0

    .line 745
    const/4 v1, 0x1

    .line 746
    move v2, v4

    move v6, v0

    move v7, v1

    move v8, v2

    move v9, v4

    goto/16 :goto_1

    .line 747
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v6

    if-nez v6, :cond_2

    .line 748
    const/4 v3, 0x3

    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v4

    .line 749
    if-eqz v4, :cond_1

    .line 750
    add-int/lit8 v1, v4, 0x2

    .line 751
    const/4 v2, 0x0

    move v6, v0

    move v7, v1

    move v8, v2

    move v9, v4

    goto/16 :goto_1

    .line 753
    :cond_1
    const/4 v0, 0x1

    move v6, v0

    move v7, v1

    move v8, v2

    move v9, v4

    goto/16 :goto_1

    .line 755
    :cond_2
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v6

    const/4 v7, 0x2

    if-nez v6, :cond_3

    .line 756
    invoke-virtual {p0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v6

    add-int/lit8 v1, v6, 0x4

    .line 757
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v2

    move v6, v0

    move v7, v1

    move v8, v2

    move v9, v4

    goto :goto_1

    .line 759
    :cond_3
    invoke-virtual {p0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v6

    packed-switch v6, :pswitch_data_0

    move v6, v0

    move v7, v1

    move v8, v2

    move v9, v4

    goto :goto_1

    .line 771
    :pswitch_0
    const/16 v6, 0x8

    invoke-virtual {p0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v6

    add-int/lit8 v1, v6, 0x19

    .line 772
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v2

    move v6, v0

    move v7, v1

    move v8, v2

    move v9, v4

    goto :goto_1

    .line 767
    :pswitch_1
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v6

    add-int/lit8 v1, v6, 0x9

    .line 768
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v2

    .line 769
    move v6, v0

    move v7, v1

    move v8, v2

    move v9, v4

    goto :goto_1

    .line 764
    :pswitch_2
    const/4 v1, 0x2

    .line 765
    move v6, v0

    move v7, v1

    move v8, v2

    move v9, v4

    goto :goto_1

    .line 761
    :pswitch_3
    const/4 v1, 0x1

    .line 762
    move v6, v0

    move v7, v1

    move v8, v2

    move v9, v4

    .line 777
    .end local v0    # "endOfPixelCodeString":Z
    .end local v1    # "runLength":I
    .end local v2    # "clutIndex":I
    .end local v4    # "peek":I
    .local v6, "endOfPixelCodeString":Z
    .local v7, "runLength":I
    .local v8, "clutIndex":I
    .local v9, "peek":I
    :goto_1
    if-eqz v7, :cond_5

    if-eqz v5, :cond_5

    .line 778
    if-eqz p2, :cond_4

    aget-byte v0, p2, v8

    goto :goto_2

    :cond_4
    move v0, v8

    :goto_2
    aget v0, p1, v0

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 779
    int-to-float v1, p3

    int-to-float v2, p4

    add-int v0, p3, v7

    int-to-float v3, v0

    add-int/lit8 v0, p4, 0x1

    int-to-float v4, v0

    move-object/from16 v0, p6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 782
    :cond_5
    add-int/2addr p3, v7

    .line 783
    .end local v7    # "runLength":I
    .end local v8    # "clutIndex":I
    .end local v9    # "peek":I
    if-eqz v6, :cond_6

    .line 785
    return p3

    .line 783
    :cond_6
    move-object v5, p5

    move v0, v6

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static paint8BitPixelCodeString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;[I[BIILandroid/graphics/Paint;Landroid/graphics/Canvas;)I
    .locals 10
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;
    .param p1, "clutEntries"    # [I
    .param p2, "clutMapTable"    # [B
    .param p3, "column"    # I
    .param p4, "line"    # I
    .param p5, "paint"    # Landroid/graphics/Paint;
    .param p6, "canvas"    # Landroid/graphics/Canvas;

    .line 797
    move-object v5, p5

    const/4 v0, 0x0

    .line 799
    .local v0, "endOfPixelCodeString":Z
    :goto_0
    const/4 v1, 0x0

    .line 800
    .local v1, "runLength":I
    const/4 v2, 0x0

    .line 801
    .local v2, "clutIndex":I
    const/16 v3, 0x8

    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v4

    .line 802
    .local v4, "peek":I
    if-eqz v4, :cond_0

    .line 803
    const/4 v1, 0x1

    .line 804
    move v2, v4

    move v6, v0

    move v7, v1

    move v8, v2

    move v9, v4

    goto :goto_1

    .line 806
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v6

    const/4 v7, 0x7

    if-nez v6, :cond_2

    .line 807
    invoke-virtual {p0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v4

    .line 808
    if-eqz v4, :cond_1

    .line 809
    move v1, v4

    .line 810
    const/4 v2, 0x0

    move v6, v0

    move v7, v1

    move v8, v2

    move v9, v4

    goto :goto_1

    .line 812
    :cond_1
    const/4 v0, 0x1

    move v6, v0

    move v7, v1

    move v8, v2

    move v9, v4

    goto :goto_1

    .line 815
    :cond_2
    invoke-virtual {p0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v1

    .line 816
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v2

    move v6, v0

    move v7, v1

    move v8, v2

    move v9, v4

    .line 820
    .end local v0    # "endOfPixelCodeString":Z
    .end local v1    # "runLength":I
    .end local v2    # "clutIndex":I
    .end local v4    # "peek":I
    .local v6, "endOfPixelCodeString":Z
    .local v7, "runLength":I
    .local v8, "clutIndex":I
    .local v9, "peek":I
    :goto_1
    if-eqz v7, :cond_4

    if-eqz v5, :cond_4

    .line 821
    if-eqz p2, :cond_3

    aget-byte v0, p2, v8

    goto :goto_2

    :cond_3
    move v0, v8

    :goto_2
    aget v0, p1, v0

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 822
    int-to-float v1, p3

    int-to-float v2, p4

    add-int v0, p3, v7

    int-to-float v3, v0

    add-int/lit8 v0, p4, 0x1

    int-to-float v4, v0

    move-object/from16 v0, p6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 824
    :cond_4
    add-int/2addr p3, v7

    .line 825
    .end local v7    # "runLength":I
    .end local v8    # "clutIndex":I
    .end local v9    # "peek":I
    if-eqz v6, :cond_5

    .line 827
    return p3

    .line 825
    :cond_5
    move-object v5, p5

    move v0, v6

    goto :goto_0
.end method

.method private static paintPixelDataSubBlock([B[IIIILandroid/graphics/Paint;Landroid/graphics/Canvas;)V
    .locals 11
    .param p0, "pixelData"    # [B
    .param p1, "clutEntries"    # [I
    .param p2, "regionDepth"    # I
    .param p3, "horizontalAddress"    # I
    .param p4, "verticalAddress"    # I
    .param p5, "paint"    # Landroid/graphics/Paint;
    .param p6, "canvas"    # Landroid/graphics/Canvas;

    .line 619
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-direct {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;-><init>([B)V

    move-object v1, v0

    .line 620
    .local v1, "data":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;
    move v0, p3

    .line 621
    .local v0, "column":I
    move v2, p4

    .line 622
    .local v2, "line":I
    const/4 v3, 0x0

    .line 623
    .local v3, "clutMapTable2To4":[B
    const/4 v4, 0x0

    .line 624
    .local v4, "clutMapTable2To8":[B
    const/4 v5, 0x0

    move-object v8, v4

    move-object v9, v5

    move v4, v0

    move v5, v2

    move-object v0, v3

    .line 626
    .end local v2    # "line":I
    .end local v3    # "clutMapTable2To4":[B
    .local v0, "clutMapTable2To4":[B
    .local v4, "column":I
    .local v5, "line":I
    .local v8, "clutMapTable2To8":[B
    .local v9, "clutMapTable4To8":[B
    :goto_0
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->bitsLeft()I

    move-result v2

    if-eqz v2, :cond_6

    .line 627
    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v10

    .line 628
    .local v10, "dataType":I
    const/4 v3, 0x3

    const/4 v6, 0x4

    sparse-switch v10, :sswitch_data_0

    goto/16 :goto_6

    .line 668
    :sswitch_0
    move v2, p3

    .line 669
    .end local v4    # "column":I
    .local v2, "column":I
    add-int/lit8 v5, v5, 0x2

    .line 670
    move v4, v2

    goto/16 :goto_6

    .line 665
    .end local v2    # "column":I
    .restart local v4    # "column":I
    :sswitch_1
    const/16 v3, 0x10

    invoke-static {v3, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->buildClutMapTable(IILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;)[B

    move-result-object v2

    .line 666
    .end local v9    # "clutMapTable4To8":[B
    .local v2, "clutMapTable4To8":[B
    move-object v9, v2

    goto/16 :goto_6

    .line 662
    .end local v2    # "clutMapTable4To8":[B
    .restart local v9    # "clutMapTable4To8":[B
    :sswitch_2
    invoke-static {v6, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->buildClutMapTable(IILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;)[B

    move-result-object v2

    .line 663
    .end local v8    # "clutMapTable2To8":[B
    .local v2, "clutMapTable2To8":[B
    move-object v8, v2

    goto/16 :goto_6

    .line 659
    .end local v2    # "clutMapTable2To8":[B
    .restart local v8    # "clutMapTable2To8":[B
    :sswitch_3
    invoke-static {v6, v6, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->buildClutMapTable(IILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;)[B

    move-result-object v0

    .line 660
    goto/16 :goto_6

    .line 654
    :sswitch_4
    nop

    .line 655
    const/4 v3, 0x0

    move-object v2, p1

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    invoke-static/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->paint8BitPixelCodeString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;[I[BIILandroid/graphics/Paint;Landroid/graphics/Canvas;)I

    move-result v3

    .line 657
    .end local v4    # "column":I
    .local v3, "column":I
    move v4, v3

    goto :goto_6

    .line 644
    .end local v3    # "column":I
    .restart local v4    # "column":I
    :sswitch_5
    if-ne p2, v3, :cond_1

    .line 645
    if-nez v9, :cond_0

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->defaultMap4To8:[B

    goto :goto_1

    :cond_0
    move-object v2, v9

    :goto_1
    move-object v3, v2

    .local v2, "clutMapTable4ToX":[B
    goto :goto_2

    .line 647
    .end local v2    # "clutMapTable4ToX":[B
    :cond_1
    const/4 v2, 0x0

    move-object v3, v2

    .line 649
    .local v3, "clutMapTable4ToX":[B
    :goto_2
    move-object v2, p1

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    invoke-static/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->paint4BitPixelCodeString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;[I[BIILandroid/graphics/Paint;Landroid/graphics/Canvas;)I

    move-result v4

    .line 651
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->byteAlign()V

    .line 652
    goto :goto_6

    .line 631
    .end local v3    # "clutMapTable4ToX":[B
    :sswitch_6
    if-ne p2, v3, :cond_3

    .line 632
    if-nez v8, :cond_2

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->defaultMap2To8:[B

    goto :goto_3

    :cond_2
    move-object v2, v8

    :goto_3
    move-object v3, v2

    .local v2, "clutMapTable2ToX":[B
    goto :goto_5

    .line 633
    .end local v2    # "clutMapTable2ToX":[B
    :cond_3
    const/4 v2, 0x2

    if-ne p2, v2, :cond_5

    .line 634
    if-nez v0, :cond_4

    sget-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->defaultMap2To4:[B

    goto :goto_4

    :cond_4
    move-object v2, v0

    :goto_4
    move-object v3, v2

    .restart local v2    # "clutMapTable2ToX":[B
    goto :goto_5

    .line 636
    .end local v2    # "clutMapTable2ToX":[B
    :cond_5
    const/4 v2, 0x0

    move-object v3, v2

    .line 638
    .local v3, "clutMapTable2ToX":[B
    :goto_5
    move-object v2, p1

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    invoke-static/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->paint2BitPixelCodeString(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;[I[BIILandroid/graphics/Paint;Landroid/graphics/Canvas;)I

    move-result v4

    .line 640
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->byteAlign()V

    .line 641
    nop

    .line 675
    .end local v3    # "clutMapTable2ToX":[B
    .end local v10    # "dataType":I
    :goto_6
    goto :goto_0

    .line 676
    :cond_6
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x10 -> :sswitch_6
        0x11 -> :sswitch_5
        0x12 -> :sswitch_4
        0x20 -> :sswitch_3
        0x21 -> :sswitch_2
        0x22 -> :sswitch_1
        0xf0 -> :sswitch_0
    .end sparse-switch
.end method

.method private static paintPixelDataSubBlocks(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;IIILandroid/graphics/Paint;Landroid/graphics/Canvas;)V
    .locals 8
    .param p0, "objectData"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;
    .param p1, "clutDefinition"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    .param p2, "regionDepth"    # I
    .param p3, "horizontalAddress"    # I
    .param p4, "verticalAddress"    # I
    .param p5, "paint"    # Landroid/graphics/Paint;
    .param p6, "canvas"    # Landroid/graphics/Canvas;

    .line 597
    const/4 v0, 0x3

    if-ne p2, v0, :cond_0

    .line 598
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;->clutEntries8Bit:[I

    move-object v2, v0

    .local v0, "clutEntries":[I
    goto :goto_0

    .line 599
    .end local v0    # "clutEntries":[I
    :cond_0
    const/4 v0, 0x2

    if-ne p2, v0, :cond_1

    .line 600
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;->clutEntries4Bit:[I

    move-object v2, v0

    .restart local v0    # "clutEntries":[I
    goto :goto_0

    .line 602
    .end local v0    # "clutEntries":[I
    :cond_1
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;->clutEntries2Bit:[I

    move-object v2, v0

    .line 604
    .local v2, "clutEntries":[I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;->topFieldData:[B

    move v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    move-object v7, p6

    .end local p2    # "regionDepth":I
    .end local p3    # "horizontalAddress":I
    .end local p4    # "verticalAddress":I
    .end local p5    # "paint":Landroid/graphics/Paint;
    .end local p6    # "canvas":Landroid/graphics/Canvas;
    .local v3, "regionDepth":I
    .local v4, "horizontalAddress":I
    .local v5, "verticalAddress":I
    .local v6, "paint":Landroid/graphics/Paint;
    .local v7, "canvas":Landroid/graphics/Canvas;
    invoke-static/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->paintPixelDataSubBlock([B[IIIILandroid/graphics/Paint;Landroid/graphics/Canvas;)V

    .line 606
    move p2, v5

    .end local v5    # "verticalAddress":I
    .local p2, "verticalAddress":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;->bottomFieldData:[B

    add-int/lit8 v5, p2, 0x1

    invoke-static/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->paintPixelDataSubBlock([B[IIIILandroid/graphics/Paint;Landroid/graphics/Canvas;)V

    .line 608
    return-void
.end method

.method private static parseClutDefinition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    .locals 22
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;
    .param p1, "length"    # I

    .line 411
    move-object/from16 v0, p0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v2

    .line 412
    .local v2, "clutId":I
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 413
    add-int/lit8 v3, p1, -0x2

    .line 415
    .local v3, "remainingLength":I
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->generateDefault2BitClutEntries()[I

    move-result-object v4

    .line 416
    .local v4, "clutEntries2Bit":[I
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->generateDefault4BitClutEntries()[I

    move-result-object v5

    .line 417
    .local v5, "clutEntries4Bit":[I
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->generateDefault8BitClutEntries()[I

    move-result-object v6

    .line 419
    .local v6, "clutEntries8Bit":[I
    :goto_0
    if-lez v3, :cond_4

    .line 420
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v7

    .line 421
    .local v7, "entryId":I
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v8

    .line 422
    .local v8, "entryFlags":I
    add-int/lit8 v3, v3, -0x2

    .line 425
    and-int/lit16 v9, v8, 0x80

    if-eqz v9, :cond_0

    .line 426
    move-object v9, v4

    .local v9, "clutEntries":[I
    goto :goto_1

    .line 427
    .end local v9    # "clutEntries":[I
    :cond_0
    and-int/lit8 v9, v8, 0x40

    if-eqz v9, :cond_1

    .line 428
    move-object v9, v5

    .restart local v9    # "clutEntries":[I
    goto :goto_1

    .line 430
    .end local v9    # "clutEntries":[I
    :cond_1
    move-object v9, v6

    .line 437
    .restart local v9    # "clutEntries":[I
    :goto_1
    and-int/lit8 v10, v8, 0x1

    if-eqz v10, :cond_2

    .line 438
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v10

    .line 439
    .local v10, "y":I
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v11

    .line 440
    .local v11, "cr":I
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v12

    .line 441
    .local v12, "cb":I
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v13

    .line 442
    .local v13, "t":I
    add-int/lit8 v3, v3, -0x4

    goto :goto_2

    .line 444
    .end local v10    # "y":I
    .end local v11    # "cr":I
    .end local v12    # "cb":I
    .end local v13    # "t":I
    :cond_2
    const/4 v10, 0x6

    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v11

    const/4 v12, 0x2

    shl-int/2addr v11, v12

    .line 445
    .local v11, "y":I
    const/4 v13, 0x4

    invoke-virtual {v0, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v14

    shl-int/2addr v14, v13

    .line 446
    .local v14, "cr":I
    invoke-virtual {v0, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v15

    shl-int/lit8 v13, v15, 0x4

    .line 447
    .local v13, "cb":I
    invoke-virtual {v0, v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v12

    shl-int/lit8 v10, v12, 0x6

    .line 448
    .local v10, "t":I
    add-int/lit8 v3, v3, -0x2

    move v12, v13

    move v13, v10

    move v10, v11

    move v11, v14

    .line 451
    .end local v14    # "cr":I
    .local v10, "y":I
    .local v11, "cr":I
    .restart local v12    # "cb":I
    .local v13, "t":I
    :goto_2
    if-nez v10, :cond_3

    .line 452
    const/4 v11, 0x0

    .line 453
    const/4 v12, 0x0

    .line 454
    const/16 v13, 0xff

    .line 457
    :cond_3
    and-int/lit16 v14, v13, 0xff

    const/16 v15, 0xff

    rsub-int v14, v14, 0xff

    int-to-byte v14, v14

    .line 458
    .local v14, "a":I
    move/from16 v16, v2

    .end local v2    # "clutId":I
    .local v16, "clutId":I
    int-to-double v1, v10

    add-int/lit8 v15, v11, -0x80

    move-wide/from16 v18, v1

    int-to-double v0, v15

    const-wide v20, 0x3ff66e978d4fdf3bL    # 1.402

    mul-double v0, v0, v20

    add-double v1, v18, v0

    double-to-int v0, v1

    .line 459
    .local v0, "r":I
    int-to-double v1, v10

    add-int/lit8 v15, v12, -0x80

    move-wide/from16 v18, v1

    int-to-double v1, v15

    const-wide v20, 0x3fd60663c74fb54aL    # 0.34414

    mul-double v1, v1, v20

    sub-double v1, v18, v1

    add-int/lit8 v15, v11, -0x80

    move-wide/from16 v18, v1

    int-to-double v1, v15

    const-wide v20, 0x3fe6da3c21187e7cL    # 0.71414

    mul-double v1, v1, v20

    sub-double v1, v18, v1

    double-to-int v1, v1

    .line 460
    .local v1, "g":I
    move v15, v3

    .end local v3    # "remainingLength":I
    .local v15, "remainingLength":I
    int-to-double v2, v10

    move-wide/from16 v18, v2

    add-int/lit8 v2, v12, -0x80

    int-to-double v2, v2

    const-wide v20, 0x3ffc5a1cac083127L    # 1.772

    mul-double v2, v2, v20

    add-double v2, v18, v2

    double-to-int v2, v2

    .line 461
    .local v2, "b":I
    const/4 v3, 0x0

    move/from16 v18, v7

    move/from16 v17, v8

    const/16 v7, 0xff

    .end local v7    # "entryId":I
    .end local v8    # "entryFlags":I
    .local v17, "entryFlags":I
    .local v18, "entryId":I
    invoke-static {v0, v3, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(III)I

    move-result v8

    .line 462
    move/from16 v19, v0

    .end local v0    # "r":I
    .local v19, "r":I
    invoke-static {v1, v3, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(III)I

    move-result v0

    invoke-static {v2, v3, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->constrainValue(III)I

    move-result v3

    .line 461
    invoke-static {v14, v8, v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->getColor(IIII)I

    move-result v0

    aput v0, v9, v18

    .line 463
    .end local v1    # "g":I
    .end local v2    # "b":I
    .end local v9    # "clutEntries":[I
    .end local v10    # "y":I
    .end local v11    # "cr":I
    .end local v12    # "cb":I
    .end local v13    # "t":I
    .end local v14    # "a":I
    .end local v17    # "entryFlags":I
    .end local v18    # "entryId":I
    .end local v19    # "r":I
    const/16 v1, 0x8

    move-object/from16 v0, p0

    move v3, v15

    move/from16 v2, v16

    goto/16 :goto_0

    .line 465
    .end local v15    # "remainingLength":I
    .end local v16    # "clutId":I
    .local v2, "clutId":I
    .restart local v3    # "remainingLength":I
    :cond_4
    move/from16 v16, v2

    .end local v2    # "clutId":I
    .restart local v16    # "clutId":I
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;

    move/from16 v1, v16

    .end local v16    # "clutId":I
    .local v1, "clutId":I
    invoke-direct {v0, v1, v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;-><init>(I[I[I[I)V

    return-object v0
.end method

.method private static parseDisplayDefinition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;
    .locals 9
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    .line 311
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 312
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v0

    .line 313
    .local v0, "displayWindowFlag":Z
    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 314
    const/16 v1, 0x10

    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v3

    .line 315
    .local v3, "width":I
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v4

    .line 321
    .local v4, "height":I
    if-eqz v0, :cond_0

    .line 322
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v2

    .line 323
    .local v2, "horizontalPositionMinimum":I
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v5

    .line 324
    .local v5, "horizontalPositionMaximum":I
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v6

    .line 325
    .local v6, "verticalPositionMinimum":I
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v1

    move v8, v1

    move v7, v6

    move v6, v5

    move v5, v2

    .local v1, "verticalPositionMaximum":I
    goto :goto_0

    .line 327
    .end local v1    # "verticalPositionMaximum":I
    .end local v2    # "horizontalPositionMinimum":I
    .end local v5    # "horizontalPositionMaximum":I
    .end local v6    # "verticalPositionMinimum":I
    :cond_0
    const/4 v2, 0x0

    .line 328
    .restart local v2    # "horizontalPositionMinimum":I
    move v5, v3

    .line 329
    .restart local v5    # "horizontalPositionMaximum":I
    const/4 v6, 0x0

    .line 330
    .restart local v6    # "verticalPositionMinimum":I
    move v1, v4

    move v8, v1

    move v7, v6

    move v6, v5

    move v5, v2

    .line 333
    .end local v2    # "horizontalPositionMinimum":I
    .local v5, "horizontalPositionMinimum":I
    .local v6, "horizontalPositionMaximum":I
    .local v7, "verticalPositionMinimum":I
    .local v8, "verticalPositionMaximum":I
    :goto_0
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;

    invoke-direct/range {v2 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;-><init>(IIIIII)V

    return-object v2
.end method

.method private static parseObjectData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;
    .locals 8
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    .line 474
    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v1

    .line 475
    .local v1, "objectId":I
    const/4 v2, 0x4

    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 476
    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v2

    .line 477
    .local v2, "objectCodingMethod":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v3

    .line 478
    .local v3, "nonModifyingColorFlag":Z
    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 480
    const/4 v5, 0x0

    .line 481
    .local v5, "topFieldData":[B
    const/4 v6, 0x0

    .line 483
    .local v6, "bottomFieldData":[B
    if-ne v2, v4, :cond_0

    .line 484
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v0

    .line 486
    .local v0, "numberOfCodes":I
    mul-int/lit8 v4, v0, 0x10

    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .end local v0    # "numberOfCodes":I
    goto :goto_0

    .line 487
    :cond_0
    if-nez v2, :cond_3

    .line 488
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v4

    .line 489
    .local v4, "topFieldDataLength":I
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v0

    .line 490
    .local v0, "bottomFieldDataLength":I
    const/4 v7, 0x0

    if-lez v4, :cond_1

    .line 491
    new-array v5, v4, [B

    .line 492
    invoke-virtual {p0, v5, v7, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBytes([BII)V

    .line 494
    :cond_1
    if-lez v0, :cond_2

    .line 495
    new-array v6, v0, [B

    .line 496
    invoke-virtual {p0, v6, v7, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBytes([BII)V

    goto :goto_1

    .line 498
    :cond_2
    move-object v6, v5

    goto :goto_1

    .line 487
    .end local v0    # "bottomFieldDataLength":I
    .end local v4    # "topFieldDataLength":I
    :cond_3
    :goto_0
    nop

    .line 502
    :goto_1
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;

    invoke-direct {v0, v1, v3, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;-><init>(IZ[B[B)V

    return-object v0
.end method

.method private static parsePageComposition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;
    .locals 10
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;
    .param p1, "length"    # I

    .line 341
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v1

    .line 342
    .local v1, "timeoutSecs":I
    const/4 v2, 0x4

    invoke-virtual {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v2

    .line 343
    .local v2, "version":I
    const/4 v3, 0x2

    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v4

    .line 344
    .local v4, "state":I
    invoke-virtual {p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 345
    add-int/lit8 v3, p1, -0x2

    .line 347
    .local v3, "remainingLength":I
    new-instance v5, Landroid/util/SparseArray;

    invoke-direct {v5}, Landroid/util/SparseArray;-><init>()V

    .line 348
    .local v5, "regions":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageRegion;>;"
    :goto_0
    if-lez v3, :cond_0

    .line 349
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v6

    .line 350
    .local v6, "regionId":I
    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 351
    const/16 v7, 0x10

    invoke-virtual {p0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v8

    .line 352
    .local v8, "regionHorizontalAddress":I
    invoke-virtual {p0, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v7

    .line 353
    .local v7, "regionVerticalAddress":I
    add-int/lit8 v3, v3, -0x6

    .line 354
    new-instance v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageRegion;

    invoke-direct {v9, v8, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageRegion;-><init>(II)V

    invoke-virtual {v5, v6, v9}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 355
    .end local v6    # "regionId":I
    .end local v7    # "regionVerticalAddress":I
    .end local v8    # "regionHorizontalAddress":I
    goto :goto_0

    .line 357
    :cond_0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;

    invoke-direct {v0, v1, v2, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;-><init>(IIILandroid/util/SparseArray;)V

    return-object v0
.end method

.method private static parseRegionComposition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;
    .locals 25
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;
    .param p1, "length"    # I

    .line 364
    move-object/from16 v0, p0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v3

    .line 365
    .local v3, "id":I
    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 366
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v4

    .line 367
    .local v4, "fillFlag":Z
    const/4 v5, 0x3

    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 368
    const/16 v6, 0x10

    invoke-virtual {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v7

    .line 369
    .local v7, "width":I
    invoke-virtual {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v8

    .line 370
    .local v8, "height":I
    move v9, v7

    .end local v7    # "width":I
    .local v9, "width":I
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v7

    .line 371
    .local v7, "levelOfCompatibility":I
    invoke-virtual {v0, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v5

    .line 372
    .local v5, "depth":I
    const/4 v10, 0x2

    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 373
    move v11, v8

    move v8, v5

    move v5, v9

    .end local v9    # "width":I
    .local v5, "width":I
    .local v8, "depth":I
    .local v11, "height":I
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v9

    .line 374
    .local v9, "clutId":I
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v12

    .line 375
    .local v12, "pixelCode8Bit":I
    move v13, v11

    .end local v11    # "height":I
    .local v13, "height":I
    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v11

    .line 376
    .local v11, "pixelCode4Bit":I
    move v14, v12

    .end local v12    # "pixelCode8Bit":I
    .local v14, "pixelCode8Bit":I
    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v12

    .line 377
    .local v12, "pixelCode2Bit":I
    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 378
    add-int/lit8 v15, p1, -0xa

    .line 380
    .local v15, "remainingLength":I
    new-instance v16, Landroid/util/SparseArray;

    invoke-direct/range {v16 .. v16}, Landroid/util/SparseArray;-><init>()V

    move-object/from16 v17, v16

    .line 381
    .local v17, "regionObjects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;>;"
    :goto_0
    if-lez v15, :cond_2

    .line 382
    invoke-virtual {v0, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v1

    .line 383
    .local v1, "objectId":I
    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v6

    .line 384
    .local v6, "objectType":I
    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v20

    .line 385
    .local v20, "objectProvider":I
    const/16 v10, 0xc

    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v21

    .line 386
    .local v21, "objectHorizontalPosition":I
    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 387
    invoke-virtual {v0, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v22

    .line 388
    .local v22, "objectVerticalPosition":I
    add-int/lit8 v15, v15, -0x6

    .line 390
    const/4 v10, 0x0

    .line 391
    .local v10, "foregroundPixelCode":I
    const/16 v18, 0x0

    .line 392
    .local v18, "backgroundPixelCode":I
    const/4 v2, 0x1

    if-eq v6, v2, :cond_1

    const/4 v2, 0x2

    if-ne v6, v2, :cond_0

    goto :goto_1

    :cond_0
    const/16 v2, 0x8

    move/from16 v23, v10

    move/from16 v24, v18

    goto :goto_2

    :cond_1
    const/4 v2, 0x2

    .line 393
    :goto_1
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v10

    .line 394
    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v18

    .line 395
    add-int/lit8 v15, v15, -0x2

    move/from16 v23, v10

    move/from16 v24, v18

    .line 398
    .end local v10    # "foregroundPixelCode":I
    .end local v18    # "backgroundPixelCode":I
    .local v23, "foregroundPixelCode":I
    .local v24, "backgroundPixelCode":I
    :goto_2
    new-instance v18, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;

    move/from16 v19, v6

    .end local v6    # "objectType":I
    .local v19, "objectType":I
    invoke-direct/range {v18 .. v24}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;-><init>(IIIIII)V

    move-object/from16 v6, v17

    move-object/from16 v10, v18

    .end local v17    # "regionObjects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;>;"
    .local v6, "regionObjects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;>;"
    invoke-virtual {v6, v1, v10}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 401
    .end local v1    # "objectId":I
    .end local v19    # "objectType":I
    .end local v20    # "objectProvider":I
    .end local v21    # "objectHorizontalPosition":I
    .end local v22    # "objectVerticalPosition":I
    .end local v23    # "foregroundPixelCode":I
    .end local v24    # "backgroundPixelCode":I
    move v1, v2

    const/4 v2, 0x4

    const/16 v6, 0x10

    const/4 v10, 0x2

    goto :goto_0

    .line 403
    .end local v6    # "regionObjects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;>;"
    .restart local v17    # "regionObjects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;>;"
    :cond_2
    move-object/from16 v6, v17

    .end local v17    # "regionObjects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;>;"
    .restart local v6    # "regionObjects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;>;"
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;

    move v10, v13

    move-object v13, v6

    move v6, v10

    move v10, v14

    .end local v14    # "pixelCode8Bit":I
    .local v6, "height":I
    .local v10, "pixelCode8Bit":I
    .local v13, "regionObjects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;>;"
    invoke-direct/range {v2 .. v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;-><init>(IZIIIIIIIILandroid/util/SparseArray;)V

    .end local v10    # "pixelCode8Bit":I
    .restart local v14    # "pixelCode8Bit":I
    return-object v2
.end method

.method private static parseSubtitlingSegment(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;)V
    .locals 8
    .param p0, "data"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;
    .param p1, "service"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;

    .line 234
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v0

    .line 235
    .local v0, "segmentType":I
    const/16 v1, 0x10

    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v2

    .line 236
    .local v2, "pageId":I
    invoke-virtual {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v1

    .line 237
    .local v1, "dataFieldLength":I
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->getBytePosition()I

    move-result v3

    add-int/2addr v3, v1

    .line 239
    .local v3, "dataFieldLimit":I
    mul-int/lit8 v4, v1, 0x8

    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->bitsLeft()I

    move-result v5

    if-le v4, v5, :cond_0

    .line 240
    const-string v4, "DvbParser"

    const-string v5, "Data field length exceeds limit"

    invoke-static {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->bitsLeft()I

    move-result v4

    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 243
    return-void

    .line 246
    :cond_0
    packed-switch v0, :pswitch_data_0

    goto/16 :goto_3

    .line 248
    :pswitch_0
    iget v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->subtitlePageId:I

    if-ne v2, v4, :cond_8

    .line 249
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->parseDisplayDefinition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;

    move-result-object v4

    iput-object v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->displayDefinition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;

    goto/16 :goto_3

    .line 290
    :pswitch_1
    iget v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->subtitlePageId:I

    if-ne v2, v4, :cond_1

    .line 291
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->parseObjectData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;

    move-result-object v4

    .line 292
    .local v4, "objectData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;
    iget-object v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->objects:Landroid/util/SparseArray;

    iget v6, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;->id:I

    invoke-virtual {v5, v6, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .end local v4    # "objectData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;
    goto :goto_0

    .line 293
    :cond_1
    iget v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->ancillaryPageId:I

    if-ne v2, v4, :cond_2

    .line 294
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->parseObjectData(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;

    move-result-object v4

    .line 295
    .restart local v4    # "objectData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;
    iget-object v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->ancillaryObjects:Landroid/util/SparseArray;

    iget v6, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;->id:I

    invoke-virtual {v5, v6, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 296
    .end local v4    # "objectData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;
    goto/16 :goto_3

    .line 293
    :cond_2
    :goto_0
    goto/16 :goto_3

    .line 281
    :pswitch_2
    iget v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->subtitlePageId:I

    if-ne v2, v4, :cond_3

    .line 282
    invoke-static {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->parseClutDefinition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;

    move-result-object v4

    .line 283
    .local v4, "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    iget-object v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->cluts:Landroid/util/SparseArray;

    iget v6, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;->id:I

    invoke-virtual {v5, v6, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .end local v4    # "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    goto :goto_1

    .line 284
    :cond_3
    iget v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->ancillaryPageId:I

    if-ne v2, v4, :cond_4

    .line 285
    invoke-static {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->parseClutDefinition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;

    move-result-object v4

    .line 286
    .restart local v4    # "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    iget-object v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->ancillaryCluts:Landroid/util/SparseArray;

    iget v6, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;->id:I

    invoke-virtual {v5, v6, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 287
    .end local v4    # "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    goto :goto_3

    .line 284
    :cond_4
    :goto_1
    goto :goto_3

    .line 267
    :pswitch_3
    iget-object v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->pageComposition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;

    .line 268
    .local v4, "pageComposition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;
    iget v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->subtitlePageId:I

    if-ne v2, v5, :cond_8

    if-eqz v4, :cond_8

    .line 269
    invoke-static {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->parseRegionComposition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;

    move-result-object v5

    .line 270
    .local v5, "regionComposition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;
    iget v6, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;->state:I

    if-nez v6, :cond_5

    .line 272
    iget-object v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->regions:Landroid/util/SparseArray;

    iget v7, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;->id:I

    invoke-virtual {v6, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;

    .line 273
    .local v6, "existingRegionComposition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;
    if-eqz v6, :cond_5

    .line 274
    invoke-virtual {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;->mergeFrom(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;)V

    .line 277
    .end local v6    # "existingRegionComposition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;
    :cond_5
    iget-object v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->regions:Landroid/util/SparseArray;

    iget v7, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;->id:I

    invoke-virtual {v6, v7, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 278
    .end local v5    # "regionComposition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;
    goto :goto_3

    .line 253
    .end local v4    # "pageComposition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;
    :pswitch_4
    iget v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->subtitlePageId:I

    if-ne v2, v4, :cond_8

    .line 254
    iget-object v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->pageComposition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;

    .line 255
    .local v4, "current":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;
    invoke-static {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->parsePageComposition(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;

    move-result-object v5

    .line 256
    .local v5, "pageComposition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;
    iget v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;->state:I

    if-eqz v6, :cond_6

    .line 257
    iput-object v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->pageComposition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;

    .line 258
    iget-object v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->regions:Landroid/util/SparseArray;

    invoke-virtual {v6}, Landroid/util/SparseArray;->clear()V

    .line 259
    iget-object v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->cluts:Landroid/util/SparseArray;

    invoke-virtual {v6}, Landroid/util/SparseArray;->clear()V

    .line 260
    iget-object v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->objects:Landroid/util/SparseArray;

    invoke-virtual {v6}, Landroid/util/SparseArray;->clear()V

    goto :goto_2

    .line 261
    :cond_6
    if-eqz v4, :cond_7

    iget v6, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;->version:I

    iget v7, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;->version:I

    if-eq v6, v7, :cond_7

    .line 262
    iput-object v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->pageComposition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;

    .line 264
    .end local v4    # "current":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;
    .end local v5    # "pageComposition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;
    :cond_7
    :goto_2
    nop

    .line 304
    :cond_8
    :goto_3
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->getBytePosition()I

    move-result v4

    sub-int v4, v3, v4

    invoke-virtual {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBytes(I)V

    .line 305
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public decode([BI)Ljava/util/List;
    .locals 34
    .param p1, "data"    # [B
    .param p2, "limit"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI)",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;",
            ">;"
        }
    .end annotation

    .line 130
    move-object/from16 v0, p0

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    move-object/from16 v2, p1

    move/from16 v3, p2

    invoke-direct {v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;-><init>([BI)V

    .line 131
    .local v1, "dataBitArray":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;
    :goto_0
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->bitsLeft()I

    move-result v4

    const/16 v5, 0x30

    if-lt v4, v5, :cond_0

    .line 132
    const/16 v4, 0x8

    invoke-virtual {v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v4

    const/16 v5, 0xf

    if-ne v4, v5, :cond_0

    .line 133
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->subtitleService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;

    invoke-static {v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->parseSubtitlingSegment(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;)V

    goto :goto_0

    .line 136
    :cond_0
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->subtitleService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->pageComposition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;

    .line 137
    .local v4, "pageComposition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;
    if-nez v4, :cond_1

    .line 138
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v5

    return-object v5

    .line 142
    :cond_1
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->subtitleService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->displayDefinition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;

    if-eqz v5, :cond_2

    .line 143
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->subtitleService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;

    iget-object v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->displayDefinition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;

    goto :goto_1

    :cond_2
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->defaultDisplayDefinition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;

    .line 144
    .local v5, "displayDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;
    :goto_1
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_3

    iget v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;->width:I

    add-int/lit8 v6, v6, 0x1

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    if-ne v6, v7, :cond_3

    iget v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;->height:I

    add-int/lit8 v6, v6, 0x1

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->bitmap:Landroid/graphics/Bitmap;

    .line 145
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    if-eq v6, v7, :cond_4

    .line 146
    :cond_3
    iget v6, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;->width:I

    add-int/lit8 v6, v6, 0x1

    iget v7, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;->height:I

    add-int/lit8 v7, v7, 0x1

    sget-object v8, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v7, v8}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    iput-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->bitmap:Landroid/graphics/Bitmap;

    .line 148
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->canvas:Landroid/graphics/Canvas;

    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v6, v7}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 152
    :cond_4
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 153
    .local v6, "cues":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;>;"
    iget-object v7, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageComposition;->regions:Landroid/util/SparseArray;

    .line 154
    .local v7, "pageRegions":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageRegion;>;"
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_2
    invoke-virtual {v7}, Landroid/util/SparseArray;->size()I

    move-result v9

    if-ge v8, v9, :cond_e

    .line 156
    iget-object v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->canvas:Landroid/graphics/Canvas;

    invoke-virtual {v9}, Landroid/graphics/Canvas;->save()I

    .line 157
    invoke-virtual {v7, v8}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageRegion;

    .line 158
    .local v9, "pageRegion":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageRegion;
    invoke-virtual {v7, v8}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v10

    .line 159
    .local v10, "regionId":I
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->subtitleService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;

    iget-object v11, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->regions:Landroid/util/SparseArray;

    invoke-virtual {v11, v10}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;

    .line 162
    .local v11, "regionComposition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;
    iget v12, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageRegion;->horizontalAddress:I

    iget v13, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;->horizontalPositionMinimum:I

    add-int/2addr v12, v13

    .line 164
    .local v12, "baseHorizontalAddress":I
    iget v13, v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageRegion;->verticalAddress:I

    iget v14, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;->verticalPositionMinimum:I

    add-int/2addr v13, v14

    .line 166
    .local v13, "baseVerticalAddress":I
    iget v14, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;->width:I

    add-int/2addr v14, v12

    iget v15, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;->horizontalPositionMaximum:I

    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    move-result v14

    .line 168
    .local v14, "clipRight":I
    iget v15, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;->height:I

    add-int/2addr v15, v13

    move-object/from16 v16, v1

    .end local v1    # "dataBitArray":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;
    .local v16, "dataBitArray":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;
    iget v1, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;->verticalPositionMaximum:I

    invoke-static {v15, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 170
    .local v1, "clipBottom":I
    iget-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->canvas:Landroid/graphics/Canvas;

    invoke-virtual {v15, v12, v13, v14, v1}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 171
    iget-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->subtitleService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;

    iget-object v15, v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->cluts:Landroid/util/SparseArray;

    move/from16 v17, v1

    .end local v1    # "clipBottom":I
    .local v17, "clipBottom":I
    iget v1, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;->clutId:I

    invoke-virtual {v15, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;

    .line 172
    .local v1, "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    if-nez v1, :cond_6

    .line 173
    iget-object v15, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->subtitleService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;

    iget-object v15, v15, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->ancillaryCluts:Landroid/util/SparseArray;

    move-object/from16 v18, v1

    .end local v1    # "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    .local v18, "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    iget v1, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;->clutId:I

    invoke-virtual {v15, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;

    .line 174
    .end local v18    # "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    .restart local v1    # "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    if-nez v1, :cond_5

    .line 175
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->defaultClutDefinition:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;

    move-object/from16 v19, v1

    goto :goto_3

    .line 174
    :cond_5
    move-object/from16 v19, v1

    goto :goto_3

    .line 172
    :cond_6
    move-object/from16 v18, v1

    .end local v1    # "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    .restart local v18    # "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    move-object/from16 v19, v18

    .line 179
    .end local v18    # "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    .local v19, "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    :goto_3
    iget-object v1, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;->regionObjects:Landroid/util/SparseArray;

    .line 180
    .local v1, "regionObjects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;>;"
    const/4 v15, 0x0

    .local v15, "j":I
    :goto_4
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v15, v2, :cond_a

    .line 181
    invoke-virtual {v1, v15}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 182
    .local v2, "objectId":I
    invoke-virtual {v1, v15}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v25, v1

    .end local v1    # "regionObjects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;>;"
    .local v25, "regionObjects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;>;"
    move-object/from16 v1, v18

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;

    .line 183
    .local v1, "regionObject":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->subtitleService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->objects:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;

    .line 184
    .local v3, "objectData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;
    if-nez v3, :cond_7

    .line 185
    move-object/from16 v18, v3

    .end local v3    # "objectData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;
    .local v18, "objectData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->subtitleService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;

    iget-object v3, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->ancillaryObjects:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;

    .end local v18    # "objectData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;
    .restart local v3    # "objectData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;
    goto :goto_5

    .line 184
    :cond_7
    move-object/from16 v18, v3

    .line 187
    :goto_5
    if-eqz v3, :cond_9

    .line 188
    move/from16 v26, v2

    .end local v2    # "objectId":I
    .local v26, "objectId":I
    iget-boolean v2, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;->nonModifyingColorFlag:Z

    if-eqz v2, :cond_8

    const/4 v2, 0x0

    goto :goto_6

    :cond_8
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->defaultPaint:Landroid/graphics/Paint;

    :goto_6
    move-object/from16 v23, v2

    .line 189
    .local v23, "paint":Landroid/graphics/Paint;
    iget v2, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;->depth:I

    move/from16 v20, v2

    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;->horizontalPosition:I

    add-int v21, v12, v2

    iget v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;->verticalPosition:I

    add-int v22, v13, v2

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->canvas:Landroid/graphics/Canvas;

    move-object/from16 v24, v2

    move-object/from16 v18, v3

    .end local v3    # "objectData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;
    .restart local v18    # "objectData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;
    invoke-static/range {v18 .. v24}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->paintPixelDataSubBlocks(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;IIILandroid/graphics/Paint;Landroid/graphics/Canvas;)V

    move-object/from16 v2, v19

    .end local v19    # "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    .local v2, "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    goto :goto_7

    .line 187
    .end local v18    # "objectData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;
    .end local v23    # "paint":Landroid/graphics/Paint;
    .end local v26    # "objectId":I
    .local v2, "objectId":I
    .restart local v3    # "objectData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;
    .restart local v19    # "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    :cond_9
    move/from16 v26, v2

    move-object/from16 v18, v3

    move-object/from16 v2, v19

    .line 180
    .end local v1    # "regionObject":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;
    .end local v3    # "objectData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ObjectData;
    .end local v19    # "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    .local v2, "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    :goto_7
    add-int/lit8 v15, v15, 0x1

    move/from16 v3, p2

    move-object/from16 v19, v2

    move-object/from16 v1, v25

    move-object/from16 v2, p1

    goto :goto_4

    .end local v2    # "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    .end local v25    # "regionObjects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;>;"
    .local v1, "regionObjects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;>;"
    .restart local v19    # "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    :cond_a
    move-object/from16 v25, v1

    move-object/from16 v2, v19

    .line 195
    .end local v1    # "regionObjects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;>;"
    .end local v15    # "j":I
    .end local v19    # "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    .restart local v2    # "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    .restart local v25    # "regionObjects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;>;"
    iget-boolean v1, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;->fillFlag:Z

    if-eqz v1, :cond_d

    .line 197
    iget v1, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;->depth:I

    const/4 v3, 0x3

    if-ne v1, v3, :cond_b

    .line 198
    iget-object v1, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;->clutEntries8Bit:[I

    iget v3, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;->pixelCode8Bit:I

    aget v1, v1, v3

    .local v1, "color":I
    goto :goto_8

    .line 199
    .end local v1    # "color":I
    :cond_b
    iget v1, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;->depth:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_c

    .line 200
    iget-object v1, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;->clutEntries4Bit:[I

    iget v3, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;->pixelCode4Bit:I

    aget v1, v1, v3

    .restart local v1    # "color":I
    goto :goto_8

    .line 202
    .end local v1    # "color":I
    :cond_c
    iget-object v1, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;->clutEntries2Bit:[I

    iget v3, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;->pixelCode2Bit:I

    aget v1, v1, v3

    .line 204
    .restart local v1    # "color":I
    :goto_8
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->fillRegionPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 205
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->canvas:Landroid/graphics/Canvas;

    int-to-float v15, v12

    move/from16 v24, v1

    .end local v1    # "color":I
    .local v24, "color":I
    int-to-float v1, v13

    move/from16 v20, v1

    iget v1, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;->width:I

    add-int/2addr v1, v12

    int-to-float v1, v1

    move/from16 v21, v1

    iget v1, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;->height:I

    add-int/2addr v1, v13

    int-to-float v1, v1

    move/from16 v22, v1

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->fillRegionPaint:Landroid/graphics/Paint;

    move-object/from16 v23, v1

    move-object/from16 v18, v3

    move/from16 v19, v15

    invoke-virtual/range {v18 .. v23}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 211
    .end local v24    # "color":I
    :cond_d
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->bitmap:Landroid/graphics/Bitmap;

    iget v3, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;->width:I

    iget v15, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;->height:I

    invoke-static {v1, v12, v13, v3, v15}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v27

    .line 213
    .local v27, "cueBitmap":Landroid/graphics/Bitmap;
    new-instance v26, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;

    int-to-float v1, v12

    iget v3, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;->width:I

    int-to-float v3, v3

    div-float v28, v1, v3

    int-to-float v1, v13

    iget v3, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;->height:I

    int-to-float v3, v3

    div-float v30, v1, v3

    iget v1, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;->width:I

    int-to-float v1, v1

    iget v3, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;->width:I

    int-to-float v3, v3

    div-float v32, v1, v3

    iget v1, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;->height:I

    int-to-float v1, v1

    iget v3, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$DisplayDefinition;->height:I

    int-to-float v3, v3

    div-float v33, v1, v3

    const/16 v29, 0x0

    const/16 v31, 0x0

    invoke-direct/range {v26 .. v33}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;-><init>(Landroid/graphics/Bitmap;FIFIFF)V

    move-object/from16 v1, v26

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 218
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->canvas:Landroid/graphics/Canvas;

    const/4 v3, 0x0

    sget-object v15, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v3, v15}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 220
    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->canvas:Landroid/graphics/Canvas;

    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 154
    .end local v2    # "clutDefinition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$ClutDefinition;
    .end local v9    # "pageRegion":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$PageRegion;
    .end local v10    # "regionId":I
    .end local v11    # "regionComposition":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionComposition;
    .end local v12    # "baseHorizontalAddress":I
    .end local v13    # "baseVerticalAddress":I
    .end local v14    # "clipRight":I
    .end local v17    # "clipBottom":I
    .end local v25    # "regionObjects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$RegionObject;>;"
    .end local v27    # "cueBitmap":Landroid/graphics/Bitmap;
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v1, v16

    goto/16 :goto_2

    .end local v16    # "dataBitArray":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;
    .local v1, "dataBitArray":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;
    :cond_e
    move-object/from16 v16, v1

    .line 223
    .end local v1    # "dataBitArray":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;
    .end local v8    # "i":I
    .restart local v16    # "dataBitArray":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;
    invoke-static {v6}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method public reset()V
    .locals 1

    .line 118
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser;->subtitleService:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/dvb/DvbParser$SubtitleService;->reset()V

    .line 119
    return-void
.end method
