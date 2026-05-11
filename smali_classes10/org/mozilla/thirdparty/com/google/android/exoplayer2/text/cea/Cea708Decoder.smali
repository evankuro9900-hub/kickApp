.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/CeaDecoder;
.source "Cea708Decoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;
    }
.end annotation


# static fields
.field private static final CC_VALID_FLAG:I = 0x4

.field private static final CHARACTER_BIG_CARONS:I = 0x2a

.field private static final CHARACTER_BIG_OE:I = 0x2c

.field private static final CHARACTER_BOLD_BULLET:I = 0x35

.field private static final CHARACTER_CLOSE_DOUBLE_QUOTE:I = 0x34

.field private static final CHARACTER_CLOSE_SINGLE_QUOTE:I = 0x32

.field private static final CHARACTER_DIAERESIS_Y:I = 0x3f

.field private static final CHARACTER_ELLIPSIS:I = 0x25

.field private static final CHARACTER_FIVE_EIGHTHS:I = 0x78

.field private static final CHARACTER_HORIZONTAL_BORDER:I = 0x7d

.field private static final CHARACTER_LOWER_LEFT_BORDER:I = 0x7c

.field private static final CHARACTER_LOWER_RIGHT_BORDER:I = 0x7e

.field private static final CHARACTER_MN:I = 0x7f

.field private static final CHARACTER_NBTSP:I = 0x21

.field private static final CHARACTER_ONE_EIGHTH:I = 0x76

.field private static final CHARACTER_OPEN_DOUBLE_QUOTE:I = 0x33

.field private static final CHARACTER_OPEN_SINGLE_QUOTE:I = 0x31

.field private static final CHARACTER_SEVEN_EIGHTHS:I = 0x79

.field private static final CHARACTER_SM:I = 0x3d

.field private static final CHARACTER_SMALL_CARONS:I = 0x3a

.field private static final CHARACTER_SMALL_OE:I = 0x3c

.field private static final CHARACTER_SOLID_BLOCK:I = 0x30

.field private static final CHARACTER_THREE_EIGHTHS:I = 0x77

.field private static final CHARACTER_TM:I = 0x39

.field private static final CHARACTER_TSP:I = 0x20

.field private static final CHARACTER_UPPER_LEFT_BORDER:I = 0x7f

.field private static final CHARACTER_UPPER_RIGHT_BORDER:I = 0x7b

.field private static final CHARACTER_VERTICAL_BORDER:I = 0x7a

.field private static final COMMAND_BS:I = 0x8

.field private static final COMMAND_CLW:I = 0x88

.field private static final COMMAND_CR:I = 0xd

.field private static final COMMAND_CW0:I = 0x80

.field private static final COMMAND_CW1:I = 0x81

.field private static final COMMAND_CW2:I = 0x82

.field private static final COMMAND_CW3:I = 0x83

.field private static final COMMAND_CW4:I = 0x84

.field private static final COMMAND_CW5:I = 0x85

.field private static final COMMAND_CW6:I = 0x86

.field private static final COMMAND_CW7:I = 0x87

.field private static final COMMAND_DF0:I = 0x98

.field private static final COMMAND_DF1:I = 0x99

.field private static final COMMAND_DF2:I = 0x9a

.field private static final COMMAND_DF3:I = 0x9b

.field private static final COMMAND_DF4:I = 0x9c

.field private static final COMMAND_DF5:I = 0x9d

.field private static final COMMAND_DF6:I = 0x9e

.field private static final COMMAND_DF7:I = 0x9f

.field private static final COMMAND_DLC:I = 0x8e

.field private static final COMMAND_DLW:I = 0x8c

.field private static final COMMAND_DLY:I = 0x8d

.field private static final COMMAND_DSW:I = 0x89

.field private static final COMMAND_ETX:I = 0x3

.field private static final COMMAND_EXT1:I = 0x10

.field private static final COMMAND_EXT1_END:I = 0x17

.field private static final COMMAND_EXT1_START:I = 0x11

.field private static final COMMAND_FF:I = 0xc

.field private static final COMMAND_HCR:I = 0xe

.field private static final COMMAND_HDW:I = 0x8a

.field private static final COMMAND_NUL:I = 0x0

.field private static final COMMAND_P16_END:I = 0x1f

.field private static final COMMAND_P16_START:I = 0x18

.field private static final COMMAND_RST:I = 0x8f

.field private static final COMMAND_SPA:I = 0x90

.field private static final COMMAND_SPC:I = 0x91

.field private static final COMMAND_SPL:I = 0x92

.field private static final COMMAND_SWA:I = 0x97

.field private static final COMMAND_TGW:I = 0x8b

.field private static final DTVCC_PACKET_DATA:I = 0x2

.field private static final DTVCC_PACKET_START:I = 0x3

.field private static final GROUP_C0_END:I = 0x1f

.field private static final GROUP_C1_END:I = 0x9f

.field private static final GROUP_C2_END:I = 0x1f

.field private static final GROUP_C3_END:I = 0x9f

.field private static final GROUP_G0_END:I = 0x7f

.field private static final GROUP_G1_END:I = 0xff

.field private static final GROUP_G2_END:I = 0x7f

.field private static final GROUP_G3_END:I = 0xff

.field private static final NUM_WINDOWS:I = 0x8

.field private static final TAG:Ljava/lang/String; = "Cea708Decoder"


# instance fields
.field private final ccData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

.field private final cueBuilders:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

.field private cues:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;",
            ">;"
        }
    .end annotation
.end field

.field private currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

.field private currentDtvCcPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

.field private currentWindow:I

.field private lastCues:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;",
            ">;"
        }
    .end annotation
.end field

.field private final selectedServiceNumber:I

.field private final serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;


# direct methods
.method public constructor <init>(ILjava/util/List;)V
    .locals 4
    .param p1, "accessibilityChannel"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "[B>;)V"
        }
    .end annotation

    .line 157
    .local p2, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/CeaDecoder;-><init>()V

    .line 158
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->ccData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    .line 159
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    .line 160
    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, p1

    :goto_0
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->selectedServiceNumber:I

    .line 162
    const/16 v0, 0x8

    new-array v1, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->cueBuilders:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    .line 163
    const/4 v1, 0x0

    .line 167
    .local v1, "i":I
    :goto_1
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->cueBuilders:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    .line 163
    if-ge v1, v0, :cond_1

    .line 164
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    invoke-direct {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;-><init>()V

    aput-object v3, v2, v1

    .line 163
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 167
    .end local v1    # "i":I
    :cond_1
    const/4 v0, 0x0

    aget-object v0, v2, v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    .line 168
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->resetCueBuilders()V

    .line 169
    return-void
.end method

.method private finalizeCurrentPacket()V
    .locals 1

    .line 253
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentDtvCcPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

    if-nez v0, :cond_0

    .line 255
    return-void

    .line 258
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->processCurrentPacket()V

    .line 259
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentDtvCcPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

    .line 260
    return-void
.end method

.method private getDisplayCues()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Cue;",
            ">;"
        }
    .end annotation

    .line 744
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 745
    .local v0, "displayCues":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Cue;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/16 v2, 0x8

    if-ge v1, v2, :cond_1

    .line 746
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->cueBuilders:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->cueBuilders:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->isVisible()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 747
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->cueBuilders:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Cue;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 745
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 750
    .end local v1    # "i":I
    :cond_1
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 751
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method private handleC0Command(I)V
    .locals 3
    .param p1, "command"    # I

    .line 343
    sparse-switch p1, :sswitch_data_0

    .line 363
    const/16 v0, 0x11

    const-string v1, "Cea708Decoder"

    if-lt p1, v0, :cond_0

    const/16 v0, 0x17

    if-gt p1, v0, :cond_0

    .line 364
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Currently unsupported COMMAND_EXT1 Command: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 365
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    goto :goto_0

    .line 361
    :sswitch_0
    goto :goto_0

    .line 357
    :sswitch_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 358
    goto :goto_0

    .line 354
    :sswitch_2
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->resetCueBuilders()V

    .line 355
    goto :goto_0

    .line 351
    :sswitch_3
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->backspace()V

    .line 352
    goto :goto_0

    .line 348
    :sswitch_4
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->getDisplayCues()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->cues:Ljava/util/List;

    .line 349
    goto :goto_0

    .line 346
    :sswitch_5
    goto :goto_0

    .line 366
    :cond_0
    const/16 v0, 0x18

    if-lt p1, v0, :cond_1

    const/16 v0, 0x1f

    if-gt p1, v0, :cond_1

    .line 367
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Currently unsupported COMMAND_P16 Command: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 368
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    goto :goto_0

    .line 370
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid C0 command: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 373
    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_5
        0x3 -> :sswitch_4
        0x8 -> :sswitch_3
        0xc -> :sswitch_2
        0xd -> :sswitch_1
        0xe -> :sswitch_0
    .end sparse-switch
.end method

.method private handleC1Command(I)V
    .locals 5
    .param p1, "command"    # I

    .line 377
    const/16 v0, 0x10

    const/4 v1, 0x1

    const/16 v2, 0x8

    packed-switch p1, :pswitch_data_0

    .line 487
    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid C1 command: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Cea708Decoder"

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    .line 478
    :pswitch_1
    add-int/lit16 v0, p1, -0x98

    .line 479
    .local v0, "window":I
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->handleDefineWindow(I)V

    .line 481
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentWindow:I

    if-eq v1, v0, :cond_e

    .line 482
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentWindow:I

    .line 483
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->cueBuilders:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    aget-object v1, v1, v0

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    goto/16 :goto_5

    .line 463
    .end local v0    # "window":I
    :pswitch_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->isDefined()Z

    move-result v0

    if-nez v0, :cond_0

    .line 465
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    goto/16 :goto_5

    .line 467
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->handleSetWindowAttributes()V

    .line 469
    goto/16 :goto_5

    .line 455
    :pswitch_3
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->isDefined()Z

    move-result v1

    if-nez v1, :cond_1

    .line 457
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    goto/16 :goto_5

    .line 459
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->handleSetPenLocation()V

    .line 461
    goto/16 :goto_5

    .line 447
    :pswitch_4
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->isDefined()Z

    move-result v0

    if-nez v0, :cond_2

    .line 449
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v1, 0x18

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    goto/16 :goto_5

    .line 451
    :cond_2
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->handleSetPenColor()V

    .line 453
    goto/16 :goto_5

    .line 439
    :pswitch_5
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->isDefined()Z

    move-result v1

    if-nez v1, :cond_3

    .line 441
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    goto/16 :goto_5

    .line 443
    :cond_3
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->handleSetPenAttributes()V

    .line 445
    goto/16 :goto_5

    .line 436
    :pswitch_6
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->resetCueBuilders()V

    .line 437
    goto/16 :goto_5

    .line 434
    :pswitch_7
    goto/16 :goto_5

    .line 430
    :pswitch_8
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 431
    goto/16 :goto_5

    .line 422
    :pswitch_9
    const/4 v0, 0x1

    .local v0, "i":I
    :goto_0
    if-gt v0, v2, :cond_5

    .line 423
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 424
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->cueBuilders:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    rsub-int/lit8 v3, v0, 0x8

    aget-object v1, v1, v3

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->reset()V

    .line 422
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 427
    .end local v0    # "i":I
    :cond_5
    goto/16 :goto_5

    .line 414
    :pswitch_a
    const/4 v0, 0x1

    .restart local v0    # "i":I
    :goto_1
    if-gt v0, v2, :cond_7

    .line 415
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 416
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->cueBuilders:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    rsub-int/lit8 v4, v0, 0x8

    aget-object v3, v3, v4

    .line 417
    .local v3, "cueBuilder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;
    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->isVisible()Z

    move-result v4

    xor-int/2addr v4, v1

    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->setVisibility(Z)V

    .line 414
    .end local v3    # "cueBuilder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;
    :cond_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 420
    .end local v0    # "i":I
    :cond_7
    goto :goto_5

    .line 407
    :pswitch_b
    const/4 v0, 0x1

    .restart local v0    # "i":I
    :goto_2
    if-gt v0, v2, :cond_9

    .line 408
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 409
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->cueBuilders:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    rsub-int/lit8 v3, v0, 0x8

    aget-object v1, v1, v3

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->setVisibility(Z)V

    .line 407
    :cond_8
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 412
    .end local v0    # "i":I
    :cond_9
    goto :goto_5

    .line 400
    :pswitch_c
    const/4 v0, 0x1

    .restart local v0    # "i":I
    :goto_3
    if-gt v0, v2, :cond_b

    .line 401
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 402
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->cueBuilders:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    rsub-int/lit8 v4, v0, 0x8

    aget-object v3, v3, v4

    invoke-virtual {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->setVisibility(Z)V

    .line 400
    :cond_a
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 405
    .end local v0    # "i":I
    :cond_b
    goto :goto_5

    .line 393
    :pswitch_d
    const/4 v0, 0x1

    .restart local v0    # "i":I
    :goto_4
    if-gt v0, v2, :cond_d

    .line 394
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v1

    if-eqz v1, :cond_c

    .line 395
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->cueBuilders:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    rsub-int/lit8 v3, v0, 0x8

    aget-object v1, v1, v3

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->clear()V

    .line 393
    :cond_c
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 398
    .end local v0    # "i":I
    :cond_d
    goto :goto_5

    .line 386
    :pswitch_e
    add-int/lit8 v0, p1, -0x80

    .line 387
    .local v0, "window":I
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentWindow:I

    if-eq v1, v0, :cond_e

    .line 388
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentWindow:I

    .line 389
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->cueBuilders:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    aget-object v1, v1, v0

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    .line 489
    .end local v0    # "window":I
    :cond_e
    :goto_5
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x80
        :pswitch_e
        :pswitch_e
        :pswitch_e
        :pswitch_e
        :pswitch_e
        :pswitch_e
        :pswitch_e
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method private handleC2Command(I)V
    .locals 2
    .param p1, "command"    # I

    .line 493
    const/4 v0, 0x7

    if-gt p1, v0, :cond_0

    goto :goto_0

    .line 495
    :cond_0
    const/16 v0, 0xf

    if-gt p1, v0, :cond_1

    .line 496
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    goto :goto_0

    .line 497
    :cond_1
    const/16 v0, 0x17

    if-gt p1, v0, :cond_2

    .line 498
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    goto :goto_0

    .line 499
    :cond_2
    const/16 v0, 0x1f

    if-gt p1, v0, :cond_3

    .line 500
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v1, 0x18

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 502
    :cond_3
    :goto_0
    return-void
.end method

.method private handleC3Command(I)V
    .locals 3
    .param p1, "command"    # I

    .line 506
    const/16 v0, 0x87

    if-gt p1, v0, :cond_0

    .line 507
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    goto :goto_0

    .line 508
    :cond_0
    const/16 v0, 0x8f

    if-gt p1, v0, :cond_1

    .line 509
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    goto :goto_0

    .line 510
    :cond_1
    const/16 v0, 0x9f

    if-gt p1, v0, :cond_2

    .line 514
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 515
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v0

    .line 516
    .local v0, "length":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    mul-int/lit8 v2, v0, 0x8

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 518
    .end local v0    # "length":I
    :cond_2
    :goto_0
    return-void
.end method

.method private handleDefineWindow(I)V
    .locals 14
    .param p1, "window"    # I

    .line 714
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->cueBuilders:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    aget-object v1, v0, p1

    .line 718
    .local v1, "cueBuilder":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 719
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v0

    .line 720
    .local v0, "visible":Z
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v3

    .line 721
    .local v3, "rowLock":Z
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v4

    .line 722
    .local v4, "columnLock":Z
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v6, 0x3

    invoke-virtual {v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v5

    .line 724
    .local v5, "priority":I
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v7

    .line 725
    .local v7, "relativePositioning":Z
    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v9, 0x7

    invoke-virtual {v8, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v8

    .line 727
    .local v8, "verticalAnchor":I
    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v10, 0x8

    invoke-virtual {v9, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v9

    .line 729
    .local v9, "horizontalAnchor":I
    iget-object v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v11, 0x4

    invoke-virtual {v10, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v10

    .line 730
    .local v10, "anchorId":I
    iget-object v12, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v12, v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v11

    .line 732
    .local v11, "rowCount":I
    iget-object v12, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v12, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 733
    iget-object v12, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v13, 0x6

    invoke-virtual {v12, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v12

    .line 735
    .local v12, "columnCount":I
    iget-object v13, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v13, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 736
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v2, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v2

    .line 737
    .local v2, "windowStyle":I
    iget-object v13, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v13, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v13

    .line 739
    .local v13, "penStyle":I
    move v6, v7

    move v7, v8

    move v8, v9

    move v9, v11

    move v11, v10

    move v10, v12

    move v12, v2

    move v2, v0

    .end local v0    # "visible":Z
    .local v2, "visible":Z
    .local v6, "relativePositioning":Z
    .local v7, "verticalAnchor":I
    .local v8, "horizontalAnchor":I
    .local v9, "rowCount":I
    .local v10, "columnCount":I
    .local v11, "anchorId":I
    .local v12, "windowStyle":I
    invoke-virtual/range {v1 .. v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->defineWindow(ZZZIZIIIIIII)V

    .line 741
    return-void
.end method

.method private handleG0Character(I)V
    .locals 2
    .param p1, "characterCode"    # I

    .line 521
    nop

    .line 524
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    .line 521
    const/16 v1, 0x7f

    if-ne p1, v1, :cond_0

    .line 522
    const/16 v1, 0x266b

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    goto :goto_0

    .line 524
    :cond_0
    and-int/lit16 v1, p1, 0xff

    int-to-char v1, v1

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 526
    :goto_0
    return-void
.end method

.method private handleG1Character(I)V
    .locals 2
    .param p1, "characterCode"    # I

    .line 529
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    and-int/lit16 v1, p1, 0xff

    int-to-char v1, v1

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 530
    return-void
.end method

.method private handleG2Character(I)V
    .locals 2
    .param p1, "characterCode"    # I

    .line 533
    sparse-switch p1, :sswitch_data_0

    .line 613
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid G2 character: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Cea708Decoder"

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 610
    :sswitch_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x250c

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 611
    goto/16 :goto_0

    .line 607
    :sswitch_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x2518

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 608
    goto/16 :goto_0

    .line 604
    :sswitch_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x2500

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 605
    goto/16 :goto_0

    .line 601
    :sswitch_3
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x2514

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 602
    goto/16 :goto_0

    .line 598
    :sswitch_4
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x2510

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 599
    goto/16 :goto_0

    .line 595
    :sswitch_5
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x2502

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 596
    goto/16 :goto_0

    .line 592
    :sswitch_6
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x215e

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 593
    goto/16 :goto_0

    .line 589
    :sswitch_7
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x215d

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 590
    goto/16 :goto_0

    .line 586
    :sswitch_8
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x215c

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 587
    goto/16 :goto_0

    .line 583
    :sswitch_9
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x215b

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 584
    goto/16 :goto_0

    .line 580
    :sswitch_a
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x178

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 581
    goto/16 :goto_0

    .line 577
    :sswitch_b
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x2120

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 578
    goto/16 :goto_0

    .line 574
    :sswitch_c
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x153

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 575
    goto/16 :goto_0

    .line 571
    :sswitch_d
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x161

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 572
    goto :goto_0

    .line 568
    :sswitch_e
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x2122

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 569
    goto :goto_0

    .line 565
    :sswitch_f
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x2022

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 566
    goto :goto_0

    .line 562
    :sswitch_10
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x201d

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 563
    goto :goto_0

    .line 559
    :sswitch_11
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x201c

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 560
    goto :goto_0

    .line 556
    :sswitch_12
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x2019

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 557
    goto :goto_0

    .line 553
    :sswitch_13
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x2018

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 554
    goto :goto_0

    .line 550
    :sswitch_14
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x2588

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 551
    goto :goto_0

    .line 547
    :sswitch_15
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x152

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 548
    goto :goto_0

    .line 544
    :sswitch_16
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x160

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 545
    goto :goto_0

    .line 541
    :sswitch_17
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x2026

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 542
    goto :goto_0

    .line 538
    :sswitch_18
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0xa0

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 539
    goto :goto_0

    .line 535
    :sswitch_19
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 536
    nop

    .line 617
    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x20 -> :sswitch_19
        0x21 -> :sswitch_18
        0x25 -> :sswitch_17
        0x2a -> :sswitch_16
        0x2c -> :sswitch_15
        0x30 -> :sswitch_14
        0x31 -> :sswitch_13
        0x32 -> :sswitch_12
        0x33 -> :sswitch_11
        0x34 -> :sswitch_10
        0x35 -> :sswitch_f
        0x39 -> :sswitch_e
        0x3a -> :sswitch_d
        0x3c -> :sswitch_c
        0x3d -> :sswitch_b
        0x3f -> :sswitch_a
        0x76 -> :sswitch_9
        0x77 -> :sswitch_8
        0x78 -> :sswitch_7
        0x79 -> :sswitch_6
        0x7a -> :sswitch_5
        0x7b -> :sswitch_4
        0x7c -> :sswitch_3
        0x7d -> :sswitch_2
        0x7e -> :sswitch_1
        0x7f -> :sswitch_0
    .end sparse-switch
.end method

.method private handleG3Character(I)V
    .locals 2
    .param p1, "characterCode"    # I

    .line 620
    const/16 v0, 0xa0

    if-ne p1, v0, :cond_0

    .line 621
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x33c4

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    goto :goto_0

    .line 623
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid G3 character: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Cea708Decoder"

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 625
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    const/16 v1, 0x5f

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->append(C)V

    .line 627
    :goto_0
    return-void
.end method

.method private handleSetPenAttributes()V
    .locals 10

    .line 632
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v3

    .line 633
    .local v3, "textTag":I
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v4

    .line 634
    .local v4, "offset":I
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v5

    .line 636
    .local v5, "penSize":I
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v6

    .line 637
    .local v6, "italicsToggle":Z
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v7

    .line 638
    .local v7, "underlineToggle":Z
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v8

    .line 639
    .local v8, "edgeType":I
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v9

    .line 641
    .local v9, "fontStyle":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    invoke-virtual/range {v2 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->setPenAttributes(IIIZZII)V

    .line 643
    return-void
.end method

.method private handleSetPenColor()V
    .locals 15

    .line 648
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v0

    .line 649
    .local v0, "foregroundO":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v2

    .line 650
    .local v2, "foregroundR":I
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v3

    .line 651
    .local v3, "foregroundG":I
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v4, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v4

    .line 652
    .local v4, "foregroundB":I
    invoke-static {v2, v3, v4, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->getArgbColorFromCeaColor(IIII)I

    move-result v5

    .line 655
    .local v5, "foregroundColor":I
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v6, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v6

    .line 656
    .local v6, "backgroundO":I
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v7, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v7

    .line 657
    .local v7, "backgroundR":I
    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v8, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v8

    .line 658
    .local v8, "backgroundG":I
    iget-object v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v9, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v9

    .line 659
    .local v9, "backgroundB":I
    invoke-static {v7, v8, v9, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->getArgbColorFromCeaColor(IIII)I

    move-result v10

    .line 662
    .local v10, "backgroundColor":I
    iget-object v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v11, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 663
    iget-object v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v11, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v11

    .line 664
    .local v11, "edgeR":I
    iget-object v12, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v12, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v12

    .line 665
    .local v12, "edgeG":I
    iget-object v13, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v13, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v1

    .line 666
    .local v1, "edgeB":I
    invoke-static {v11, v12, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->getArgbColorFromCeaColor(III)I

    move-result v13

    .line 668
    .local v13, "edgeColor":I
    iget-object v14, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    invoke-virtual {v14, v5, v10, v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->setPenColor(III)V

    .line 669
    return-void
.end method

.method private handleSetPenLocation()V
    .locals 3

    .line 674
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 675
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v0

    .line 677
    .local v0, "row":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 678
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v2, 0x6

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v1

    .line 680
    .local v1, "column":I
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    invoke-virtual {v2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->setPenLocation(II)V

    .line 681
    return-void
.end method

.method private handleSetWindowAttributes()V
    .locals 17

    .line 686
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v1

    .line 687
    .local v1, "fillO":I
    iget-object v3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v3

    .line 688
    .local v3, "fillR":I
    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v4, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v4

    .line 689
    .local v4, "fillG":I
    iget-object v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v5, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v5

    .line 690
    .local v5, "fillB":I
    invoke-static {v3, v4, v5, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->getArgbColorFromCeaColor(IIII)I

    move-result v7

    .line 692
    .local v7, "fillColor":I
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v6, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v6

    .line 693
    .local v6, "borderType":I
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v8, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v14

    .line 694
    .local v14, "borderR":I
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v8, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v15

    .line 695
    .local v15, "borderG":I
    iget-object v8, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v8, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v8

    .line 696
    .local v8, "borderB":I
    move v9, v8

    .end local v8    # "borderB":I
    .local v9, "borderB":I
    invoke-static {v14, v15, v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->getArgbColorFromCeaColor(III)I

    move-result v8

    .line 698
    .local v8, "borderColor":I
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v10

    if-eqz v10, :cond_0

    .line 699
    or-int/lit8 v6, v6, 0x4

    move v10, v6

    goto :goto_0

    .line 698
    :cond_0
    move v10, v6

    .line 701
    .end local v6    # "borderType":I
    .local v10, "borderType":I
    :goto_0
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBit()Z

    move-result v6

    .line 702
    .local v6, "wordWrapToggle":Z
    iget-object v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v11, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v11

    .line 703
    .local v11, "printDirection":I
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v12, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v12

    .line 704
    .local v12, "scrollDirection":I
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v13, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v13

    .line 707
    .local v13, "justification":I
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    move/from16 v16, v1

    .end local v1    # "fillO":I
    .local v16, "fillO":I
    const/16 v1, 0x8

    invoke-virtual {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 709
    move v1, v9

    move v9, v6

    .end local v6    # "wordWrapToggle":Z
    .local v1, "borderB":I
    .local v9, "wordWrapToggle":Z
    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    invoke-virtual/range {v6 .. v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->setWindowAttributes(IIZIIII)V

    .line 711
    return-void
.end method

.method private processCurrentPacket()V
    .locals 11

    .line 263
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentDtvCcPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;->currentIndex:I

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentDtvCcPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;->packetSize:I

    const/4 v2, 0x2

    mul-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    const-string v3, "Cea708Decoder"

    if-eq v0, v1, :cond_0

    .line 264
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DtvCcPacket ended prematurely; size is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentDtvCcPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;->packetSize:I

    mul-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", but current index is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentDtvCcPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;->currentIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (sequence number "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentDtvCcPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;->sequenceNumber:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "); ignoring packet"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    return-void

    .line 270
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentDtvCcPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;->packetData:[B

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentDtvCcPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

    iget v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;->currentIndex:I

    invoke-virtual {v0, v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->reset([BI)V

    .line 272
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v0

    .line 273
    .local v0, "serviceNumber":I
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v4, 0x5

    invoke-virtual {v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v1

    .line 274
    .local v1, "blockSize":I
    const/4 v4, 0x7

    if-ne v0, v4, :cond_1

    .line 276
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v5, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->skipBits(I)V

    .line 277
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/4 v5, 0x6

    invoke-virtual {v2, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v0

    .line 278
    if-ge v0, v4, :cond_1

    .line 279
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid extended service number: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 284
    :cond_1
    if-nez v1, :cond_3

    .line 285
    if-eqz v0, :cond_2

    .line 286
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "serviceNumber is non-zero ("

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ") when blockSize is 0"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 288
    :cond_2
    return-void

    .line 291
    :cond_3
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->selectedServiceNumber:I

    if-eq v0, v2, :cond_4

    .line 292
    return-void

    .line 298
    :cond_4
    const/4 v2, 0x0

    .line 300
    .local v2, "cuesNeedUpdate":Z
    :goto_0
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->bitsLeft()I

    move-result v4

    if-lez v4, :cond_e

    .line 301
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v4

    .line 302
    .local v4, "command":I
    const/16 v6, 0x10

    const/16 v7, 0xff

    const/16 v8, 0x9f

    const/16 v9, 0x7f

    const/16 v10, 0x1f

    if-eq v4, v6, :cond_9

    .line 303
    if-gt v4, v10, :cond_5

    .line 304
    invoke-direct {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->handleC0Command(I)V

    goto :goto_1

    .line 306
    :cond_5
    if-gt v4, v9, :cond_6

    .line 307
    invoke-direct {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->handleG0Character(I)V

    .line 308
    const/4 v2, 0x1

    goto :goto_1

    .line 309
    :cond_6
    if-gt v4, v8, :cond_7

    .line 310
    invoke-direct {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->handleC1Command(I)V

    .line 311
    const/4 v2, 0x1

    goto :goto_1

    .line 312
    :cond_7
    if-gt v4, v7, :cond_8

    .line 313
    invoke-direct {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->handleG1Character(I)V

    .line 314
    const/4 v2, 0x1

    goto :goto_1

    .line 316
    :cond_8
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Invalid base command: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 320
    :cond_9
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->serviceBlockPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;

    invoke-virtual {v6, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableBitArray;->readBits(I)I

    move-result v4

    .line 321
    if-gt v4, v10, :cond_a

    .line 322
    invoke-direct {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->handleC2Command(I)V

    goto :goto_1

    .line 323
    :cond_a
    if-gt v4, v9, :cond_b

    .line 324
    invoke-direct {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->handleG2Character(I)V

    .line 325
    const/4 v2, 0x1

    goto :goto_1

    .line 326
    :cond_b
    if-gt v4, v8, :cond_c

    .line 327
    invoke-direct {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->handleC3Command(I)V

    goto :goto_1

    .line 328
    :cond_c
    if-gt v4, v7, :cond_d

    .line 329
    invoke-direct {p0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->handleG3Character(I)V

    .line 330
    const/4 v2, 0x1

    goto :goto_1

    .line 332
    :cond_d
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Invalid extended command: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 335
    .end local v4    # "command":I
    :goto_1
    goto/16 :goto_0

    .line 337
    :cond_e
    if-eqz v2, :cond_f

    .line 338
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->getDisplayCues()Ljava/util/List;

    move-result-object v3

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->cues:Ljava/util/List;

    .line 340
    :cond_f
    return-void
.end method

.method private resetCueBuilders()V
    .locals 2

    .line 755
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v1, 0x8

    if-ge v0, v1, :cond_0

    .line 756
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->cueBuilders:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;->reset()V

    .line 755
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 758
    .end local v0    # "i":I
    :cond_0
    return-void
.end method


# virtual methods
.method protected createSubtitle()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;
    .locals 2

    .line 194
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->cues:Ljava/util/List;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->lastCues:Ljava/util/List;

    .line 195
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/CeaSubtitle;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->cues:Ljava/util/List;

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/CeaSubtitle;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method protected decode(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;)V
    .locals 14
    .param p1, "inputBuffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;

    .line 202
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    .line 203
    .local v0, "inputBufferData":[B
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->ccData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    invoke-virtual {v1, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->reset([BI)V

    .line 204
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->ccData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_8

    .line 205
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->ccData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v1

    and-int/lit8 v1, v1, 0x7

    .line 207
    .local v1, "ccTypeAndValid":I
    and-int/lit8 v3, v1, 0x3

    .line 208
    .local v3, "ccType":I
    and-int/lit8 v4, v1, 0x4

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v7, 0x1

    if-ne v4, v6, :cond_0

    move v4, v7

    goto :goto_1

    :cond_0
    move v4, v5

    .line 209
    .local v4, "ccValid":Z
    :goto_1
    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->ccData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v6

    int-to-byte v6, v6

    .line 210
    .local v6, "ccData1":B
    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->ccData:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-virtual {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedByte()I

    move-result v8

    int-to-byte v8, v8

    .line 213
    .local v8, "ccData2":B
    const/4 v9, 0x2

    if-eq v3, v9, :cond_1

    if-eq v3, v2, :cond_1

    .line 214
    goto :goto_0

    .line 217
    :cond_1
    if-nez v4, :cond_2

    .line 219
    goto :goto_0

    .line 222
    :cond_2
    if-ne v3, v2, :cond_4

    .line 223
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->finalizeCurrentPacket()V

    .line 225
    and-int/lit16 v2, v6, 0xc0

    shr-int/lit8 v2, v2, 0x6

    .line 226
    .local v2, "sequenceNumber":I
    and-int/lit8 v5, v6, 0x3f

    .line 227
    .local v5, "packetSize":I
    if-nez v5, :cond_3

    .line 228
    const/16 v5, 0x40

    .line 231
    :cond_3
    new-instance v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

    invoke-direct {v10, v2, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;-><init>(II)V

    iput-object v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentDtvCcPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

    .line 232
    iget-object v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentDtvCcPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

    iget-object v10, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;->packetData:[B

    iget-object v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentDtvCcPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

    iget v12, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;->currentIndex:I

    add-int/lit8 v13, v12, 0x1

    iput v13, v11, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;->currentIndex:I

    aput-byte v8, v10, v12

    .line 233
    .end local v2    # "sequenceNumber":I
    .end local v5    # "packetSize":I
    goto :goto_2

    .line 235
    :cond_4
    if-ne v3, v9, :cond_5

    move v5, v7

    :cond_5
    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 237
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentDtvCcPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

    if-nez v2, :cond_6

    .line 238
    const-string v2, "Cea708Decoder"

    const-string v5, "Encountered DTVCC_PACKET_DATA before DTVCC_PACKET_START"

    invoke-static {v2, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 239
    goto :goto_0

    .line 242
    :cond_6
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentDtvCcPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;->packetData:[B

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentDtvCcPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

    iget v10, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;->currentIndex:I

    add-int/lit8 v11, v10, 0x1

    iput v11, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;->currentIndex:I

    aput-byte v6, v2, v10

    .line 243
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentDtvCcPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

    iget-object v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;->packetData:[B

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentDtvCcPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

    iget v10, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;->currentIndex:I

    add-int/lit8 v11, v10, 0x1

    iput v11, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;->currentIndex:I

    aput-byte v8, v2, v10

    .line 246
    :goto_2
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentDtvCcPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;->currentIndex:I

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentDtvCcPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

    iget v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;->packetSize:I

    mul-int/2addr v5, v9

    sub-int/2addr v5, v7

    if-ne v2, v5, :cond_7

    .line 247
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->finalizeCurrentPacket()V

    .line 249
    .end local v1    # "ccTypeAndValid":I
    .end local v3    # "ccType":I
    .end local v4    # "ccValid":Z
    .end local v6    # "ccData1":B
    .end local v8    # "ccData2":B
    :cond_7
    goto/16 :goto_0

    .line 250
    :cond_8
    return-void
.end method

.method public bridge synthetic dequeueInputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
        }
    .end annotation

    .line 47
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/CeaDecoder;->dequeueInputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic dequeueOutputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
        }
    .end annotation

    .line 47
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/CeaDecoder;->dequeueOutputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    move-result-object v0

    return-object v0
.end method

.method public flush()V
    .locals 3

    .line 178
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/CeaDecoder;->flush()V

    .line 179
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->cues:Ljava/util/List;

    .line 180
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->lastCues:Ljava/util/List;

    .line 181
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentWindow:I

    .line 182
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->cueBuilders:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentWindow:I

    aget-object v1, v1, v2

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentCueBuilder:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$CueBuilder;

    .line 183
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->resetCueBuilders()V

    .line 184
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->currentDtvCcPacket:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder$DtvCcPacket;

    .line 185
    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 173
    const-string v0, "Cea708Decoder"

    return-object v0
.end method

.method protected isNewSubtitleDataAvailable()Z
    .locals 2

    .line 189
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->cues:Ljava/util/List;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/Cea708Decoder;->lastCues:Ljava/util/List;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public bridge synthetic queueInputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
        }
    .end annotation

    .line 47
    invoke-super {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/CeaDecoder;->queueInputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;)V

    return-void
.end method

.method public bridge synthetic release()V
    .locals 0

    .line 47
    invoke-super {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/CeaDecoder;->release()V

    return-void
.end method

.method public bridge synthetic setPositionUs(J)V
    .locals 0

    .line 47
    invoke-super {p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/cea/CeaDecoder;->setPositionUs(J)V

    return-void
.end method
