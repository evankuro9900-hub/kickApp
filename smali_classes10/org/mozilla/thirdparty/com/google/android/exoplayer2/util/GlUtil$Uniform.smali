.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;
.super Ljava/lang/Object;
.source "GlUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Uniform"
.end annotation


# instance fields
.field private final location:I

.field public final name:Ljava/lang/String;

.field private texId:I

.field private final type:I

.field private unit:I

.field private final value:[F


# direct methods
.method public constructor <init>(II)V
    .locals 14
    .param p1, "program"    # I
    .param p2, "index"    # I

    .line 131
    move v0, p1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 132
    const/4 v11, 0x1

    new-array v12, v11, [I

    .line 133
    .local v12, "len":[I
    const v1, 0x8b87

    const/4 v13, 0x0

    invoke-static {p1, v1, v12, v13}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 135
    new-array v7, v11, [I

    .line 136
    .local v7, "type":[I
    new-array v5, v11, [I

    .line 137
    .local v5, "size":[I
    aget v1, v12, v13

    new-array v9, v1, [B

    .line 138
    .local v9, "name":[B
    new-array v3, v11, [I

    .line 140
    .local v3, "ignore":[I
    aget v2, v12, v13

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    move/from16 v1, p2

    invoke-static/range {v0 .. v10}, Landroid/opengl/GLES20;->glGetActiveUniform(III[II[II[II[BI)V

    .line 141
    new-instance v1, Ljava/lang/String;

    invoke-static {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->access$000([B)I

    move-result v2

    invoke-direct {v1, v9, v13, v2}, Ljava/lang/String;-><init>([BII)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;->name:Ljava/lang/String;

    .line 142
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;->name:Ljava/lang/String;

    invoke-static {p1, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;->location:I

    .line 143
    aget v1, v7, v13

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;->type:I

    .line 145
    new-array v1, v11, [F

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;->value:[F

    .line 146
    return-void
.end method


# virtual methods
.method public bind()V
    .locals 4

    .line 171
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;->type:I

    const/16 v1, 0x1406

    if-ne v0, v1, :cond_0

    .line 172
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;->location:I

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;->value:[F

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v0, v3, v1, v2}, Landroid/opengl/GLES20;->glUniform1fv(II[FI)V

    .line 173
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->checkGlError()V

    .line 174
    return-void

    .line 177
    :cond_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;->texId:I

    if-eqz v0, :cond_3

    .line 180
    const v0, 0x84c0

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;->unit:I

    add-int/2addr v1, v0

    invoke-static {v1}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 181
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;->type:I

    const v1, 0x8d66

    const/16 v2, 0xde1

    if-ne v0, v1, :cond_1

    .line 182
    const v0, 0x8d65

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;->texId:I

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    goto :goto_0

    .line 183
    :cond_1
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;->type:I

    const v1, 0x8b5e    # 4.9996E-41f

    if-ne v0, v1, :cond_2

    .line 184
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;->texId:I

    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 188
    :goto_0
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;->location:I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;->unit:I

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 189
    const/16 v0, 0x2800

    const/16 v1, 0x2601

    invoke-static {v2, v0, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 190
    const/16 v0, 0x2801

    invoke-static {v2, v0, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 191
    const/16 v0, 0x2802

    const v1, 0x812f

    invoke-static {v2, v0, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 193
    const/16 v0, 0x2803

    invoke-static {v2, v0, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 195
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->checkGlError()V

    .line 196
    return-void

    .line 186
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "unexpected uniform type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;->type:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 178
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call setSamplerTexId before bind"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setFloat(F)V
    .locals 2
    .param p1, "value"    # F

    .line 161
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;->value:[F

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 162
    return-void
.end method

.method public setSamplerTexId(II)V
    .locals 0
    .param p1, "texId"    # I
    .param p2, "unit"    # I

    .line 155
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;->texId:I

    .line 156
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;->unit:I

    .line 157
    return-void
.end method
