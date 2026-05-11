.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Format;
.super Ljava/lang/Object;
.source "SsaStyle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Format"
.end annotation


# instance fields
.field public final alignmentIndex:I

.field public final length:I

.field public final nameIndex:I


# direct methods
.method private constructor <init>(III)V
    .locals 0
    .param p1, "nameIndex"    # I
    .param p2, "alignmentIndex"    # I
    .param p3, "length"    # I

    .line 159
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 160
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Format;->nameIndex:I

    .line 161
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Format;->alignmentIndex:I

    .line 162
    iput p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Format;->length:I

    .line 163
    return-void
.end method

.method public static fromFormatLine(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Format;
    .locals 7
    .param p0, "styleFormatLine"    # Ljava/lang/String;

    .line 172
    const/4 v0, -0x1

    .line 173
    .local v0, "nameIndex":I
    const/4 v1, -0x1

    .line 174
    .local v1, "alignmentIndex":I
    nop

    .line 175
    const-string v2, "Format:"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, ","

    invoke-static {v2, v3}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 176
    .local v2, "keys":[Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v4, v2

    const/4 v5, -0x1

    if-ge v3, v4, :cond_1

    .line 177
    aget-object v4, v2, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->toLowerInvariant(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_0

    :cond_0
    goto :goto_1

    :sswitch_0
    const-string v6, "alignment"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v5, 0x1

    goto :goto_1

    :sswitch_1
    const-string v6, "name"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v5, 0x0

    :goto_1
    packed-switch v5, :pswitch_data_0

    goto :goto_2

    .line 182
    :pswitch_0
    move v1, v3

    goto :goto_2

    .line 179
    :pswitch_1
    move v0, v3

    .line 180
    nop

    .line 176
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 186
    .end local v3    # "i":I
    :cond_1
    if-eq v0, v5, :cond_2

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Format;

    array-length v4, v2

    invoke-direct {v3, v0, v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/ssa/SsaStyle$Format;-><init>(III)V

    goto :goto_3

    :cond_2
    const/4 v3, 0x0

    :goto_3
    return-object v3

    nop

    :sswitch_data_0
    .sparse-switch
        0x337a8b -> :sswitch_1
        0x695fa1e3 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
