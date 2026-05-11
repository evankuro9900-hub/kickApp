.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;
.super Ljava/lang/Object;
.source "SsaStyle.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Format;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Overrides;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$SsaAlignment;
    }
.end annotation


# static fields
.field public static final SSA_ALIGNMENT_BOTTOM_CENTER:I = 0x2

.field public static final SSA_ALIGNMENT_BOTTOM_LEFT:I = 0x1

.field public static final SSA_ALIGNMENT_BOTTOM_RIGHT:I = 0x3

.field public static final SSA_ALIGNMENT_MIDDLE_CENTER:I = 0x5

.field public static final SSA_ALIGNMENT_MIDDLE_LEFT:I = 0x4

.field public static final SSA_ALIGNMENT_MIDDLE_RIGHT:I = 0x6

.field public static final SSA_ALIGNMENT_TOP_CENTER:I = 0x8

.field public static final SSA_ALIGNMENT_TOP_LEFT:I = 0x7

.field public static final SSA_ALIGNMENT_TOP_RIGHT:I = 0x9

.field public static final SSA_ALIGNMENT_UNKNOWN:I = -0x1

.field private static final TAG:Ljava/lang/String; = "SsaStyle"


# instance fields
.field public final alignment:I

.field public final name:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "alignment"    # I

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;->name:Ljava/lang/String;

    .line 91
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;->alignment:I

    .line 92
    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)I
    .locals 1
    .param p0, "x0"    # Ljava/lang/String;

    .line 36
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;->parseAlignment(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static fromStyleLine(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;
    .locals 6
    .param p0, "styleLine"    # Ljava/lang/String;
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Format;

    .line 96
    const-string v0, "Style:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 97
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ","

    invoke-static {v0, v1}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 98
    .local v0, "styleValues":[Ljava/lang/String;
    array-length v1, v0

    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Format;->length:I

    const/4 v3, 0x0

    const-string v4, "SsaStyle"

    if-eq v1, v2, :cond_0

    .line 99
    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Format;->length:I

    .line 103
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    array-length v2, v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2, p0}, [Ljava/lang/Object;

    move-result-object v1

    .line 101
    const-string v2, "Skipping malformed \'Style:\' line (expected %s values, found %s): \'%s\'"

    invoke-static {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->formatInvariant(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 99
    invoke-static {v4, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    return-object v3

    .line 107
    :cond_0
    :try_start_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;

    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Format;->nameIndex:I

    aget-object v2, v0, v2

    .line 108
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    iget v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Format;->alignmentIndex:I

    aget-object v5, v0, v5

    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;->parseAlignment(Ljava/lang/String;)I

    move-result v5

    invoke-direct {v1, v2, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;-><init>(Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 107
    return-object v1

    .line 109
    :catch_0
    move-exception v1

    .line 110
    .local v1, "e":Ljava/lang/RuntimeException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Skipping malformed \'Style:\' line: \'"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "\'"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 111
    return-object v3
.end method

.method private static isValidAlignment(I)Z
    .locals 1
    .param p0, "alignment"    # I

    .line 130
    packed-switch p0, :pswitch_data_0

    .line 143
    const/4 v0, 0x0

    return v0

    .line 140
    :pswitch_0
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private static parseAlignment(Ljava/lang/String;)I
    .locals 2
    .param p0, "alignmentStr"    # Ljava/lang/String;

    .line 118
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 119
    .local v0, "alignment":I
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;->isValidAlignment(I)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    .line 120
    return v0

    .line 124
    .end local v0    # "alignment":I
    :cond_0
    goto :goto_0

    .line 122
    :catch_0
    move-exception v0

    .line 125
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Ignoring unknown alignment: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SsaStyle"

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    const/4 v0, -0x1

    return v0
.end method
