.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;
.super Ljava/lang/Object;
.source "WebvttCue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder$TextAlignment;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "WebvttCueBuilder"

.field public static final TEXT_ALIGNMENT_CENTER:I = 0x2

.field public static final TEXT_ALIGNMENT_END:I = 0x3

.field public static final TEXT_ALIGNMENT_LEFT:I = 0x4

.field public static final TEXT_ALIGNMENT_RIGHT:I = 0x5

.field public static final TEXT_ALIGNMENT_START:I = 0x1


# instance fields
.field private endTime:J

.field private line:F

.field private lineAnchor:I

.field private lineType:I

.field private position:F

.field private positionAnchor:I

.field private startTime:J

.field private text:Ljava/lang/CharSequence;

.field private textAlignment:I

.field private width:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 136
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->reset()V

    .line 137
    return-void
.end method

.method private static computeLine(FI)F
    .locals 3
    .param p0, "line"    # F
    .param p1, "lineType"    # I

    .line 236
    const v0, -0x800001

    cmpl-float v1, p0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v1, :cond_1

    if-nez p1, :cond_1

    const/4 v1, 0x0

    cmpg-float v1, p0, v1

    if-ltz v1, :cond_0

    cmpl-float v1, p0, v2

    if-lez v1, :cond_1

    .line 239
    :cond_0
    return v2

    .line 240
    :cond_1
    cmpl-float v1, p0, v0

    if-eqz v1, :cond_2

    .line 242
    return p0

    .line 243
    :cond_2
    if-nez p1, :cond_3

    .line 244
    return v2

    .line 248
    :cond_3
    return v0
.end method

.method private static convertTextAlignment(I)Landroid/text/Layout$Alignment;
    .locals 2
    .param p0, "textAlignment"    # I

    .line 285
    packed-switch p0, :pswitch_data_0

    .line 295
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown textAlignment: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebvttCueBuilder"

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 296
    const/4 v0, 0x0

    return-object v0

    .line 293
    :pswitch_0
    sget-object v0, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    return-object v0

    .line 290
    :pswitch_1
    sget-object v0, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    return-object v0

    .line 288
    :pswitch_2
    sget-object v0, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_0
    .end packed-switch
.end method

.method private static deriveMaxSize(IF)F
    .locals 3
    .param p0, "positionAnchor"    # I
    .param p1, "position"    # F

    .line 302
    const/high16 v0, 0x3f800000    # 1.0f

    packed-switch p0, :pswitch_data_0

    .line 315
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 306
    :pswitch_0
    return p1

    .line 308
    :pswitch_1
    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float v1, p1, v1

    const/high16 v2, 0x40000000    # 2.0f

    if-gtz v1, :cond_0

    .line 309
    mul-float/2addr v2, p1

    return v2

    .line 311
    :cond_0
    sub-float/2addr v0, p1

    mul-float/2addr v0, v2

    return v0

    .line 304
    :pswitch_2
    sub-float/2addr v0, p1

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static derivePosition(I)F
    .locals 1
    .param p0, "textAlignment"    # I

    .line 254
    packed-switch p0, :pswitch_data_0

    .line 263
    const/high16 v0, 0x3f000000    # 0.5f

    return v0

    .line 258
    :pswitch_0
    const/high16 v0, 0x3f800000    # 1.0f

    return v0

    .line 256
    :pswitch_1
    const/4 v0, 0x0

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static derivePositionAnchor(I)I
    .locals 1
    .param p0, "textAlignment"    # I

    .line 270
    packed-switch p0, :pswitch_data_0

    .line 279
    :pswitch_0
    const/4 v0, 0x1

    return v0

    .line 276
    :pswitch_1
    const/4 v0, 0x2

    return v0

    .line 273
    :pswitch_2
    const/4 v0, 0x0

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method public build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue;
    .locals 15

    .line 159
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->line:F

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->lineType:I

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->computeLine(FI)F

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->line:F

    .line 161
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->position:F

    const v1, -0x800001

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    .line 162
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->textAlignment:I

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->derivePosition(I)F

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->position:F

    .line 165
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->positionAnchor:I

    const/high16 v1, -0x80000000

    if-ne v0, v1, :cond_1

    .line 166
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->textAlignment:I

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->derivePositionAnchor(I)I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->positionAnchor:I

    .line 169
    :cond_1
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->width:F

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->positionAnchor:I

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->position:F

    invoke-static {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->deriveMaxSize(IF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->width:F

    .line 171
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue;

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->startTime:J

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->endTime:J

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->text:Ljava/lang/CharSequence;

    .line 174
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ljava/lang/CharSequence;

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->textAlignment:I

    .line 175
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->convertTextAlignment(I)Landroid/text/Layout$Alignment;

    move-result-object v7

    iget v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->line:F

    iget v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->lineType:I

    iget v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->lineAnchor:I

    iget v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->position:F

    iget v12, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->positionAnchor:I

    iget v13, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->width:F

    const/4 v14, 0x0

    invoke-direct/range {v1 .. v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue;-><init>(JJLjava/lang/CharSequence;Landroid/text/Layout$Alignment;FIIFIFLorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$1;)V

    .line 171
    return-object v1
.end method

.method public reset()V
    .locals 2

    .line 140
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->startTime:J

    .line 141
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->endTime:J

    .line 142
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->text:Ljava/lang/CharSequence;

    .line 144
    const/4 v0, 0x2

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->textAlignment:I

    .line 145
    const v0, -0x800001

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->line:F

    .line 147
    const/4 v1, 0x1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->lineType:I

    .line 149
    const/4 v1, 0x0

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->lineAnchor:I

    .line 150
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->position:F

    .line 151
    const/high16 v0, -0x80000000

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->positionAnchor:I

    .line 153
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->width:F

    .line 154
    return-void
.end method

.method public setEndTime(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;
    .locals 0
    .param p1, "time"    # J

    .line 190
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->endTime:J

    .line 191
    return-object p0
.end method

.method public setLine(F)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;
    .locals 0
    .param p1, "line"    # F

    .line 205
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->line:F

    .line 206
    return-object p0
.end method

.method public setLineAnchor(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;
    .locals 0
    .param p1, "lineAnchor"    # I

    .line 215
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->lineAnchor:I

    .line 216
    return-object p0
.end method

.method public setLineType(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;
    .locals 0
    .param p1, "lineType"    # I

    .line 210
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->lineType:I

    .line 211
    return-object p0
.end method

.method public setPosition(F)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;
    .locals 0
    .param p1, "position"    # F

    .line 220
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->position:F

    .line 221
    return-object p0
.end method

.method public setPositionAnchor(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;
    .locals 0
    .param p1, "positionAnchor"    # I

    .line 225
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->positionAnchor:I

    .line 226
    return-object p0
.end method

.method public setStartTime(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;
    .locals 0
    .param p1, "time"    # J

    .line 185
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->startTime:J

    .line 186
    return-object p0
.end method

.method public setText(Ljava/lang/CharSequence;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;
    .locals 0
    .param p1, "text"    # Ljava/lang/CharSequence;

    .line 195
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->text:Ljava/lang/CharSequence;

    .line 196
    return-object p0
.end method

.method public setTextAlignment(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;
    .locals 0
    .param p1, "textAlignment"    # I

    .line 200
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->textAlignment:I

    .line 201
    return-object p0
.end method

.method public setWidth(F)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;
    .locals 0
    .param p1, "width"    # F

    .line 230
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCue$Builder;->width:F

    .line 231
    return-object p0
.end method
