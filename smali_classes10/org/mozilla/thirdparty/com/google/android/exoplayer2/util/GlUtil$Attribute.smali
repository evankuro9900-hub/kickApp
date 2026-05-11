.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Attribute;
.super Ljava/lang/Object;
.source "GlUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Attribute"
.end annotation


# instance fields
.field private buffer:Ljava/nio/Buffer;

.field private final index:I

.field private final location:I

.field public final name:Ljava/lang/String;

.field private size:I


# direct methods
.method public constructor <init>(II)V
    .locals 13
    .param p1, "program"    # I
    .param p2, "index"    # I

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    const/4 v1, 0x1

    new-array v11, v1, [I

    .line 64
    .local v11, "len":[I
    const v2, 0x8b8a

    const/4 v12, 0x0

    invoke-static {p1, v2, v11, v12}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 66
    new-array v7, v1, [I

    .line 67
    .local v7, "type":[I
    new-array v5, v1, [I

    .line 68
    .local v5, "size":[I
    aget v2, v11, v12

    new-array v9, v2, [B

    .line 69
    .local v9, "nameBytes":[B
    new-array v3, v1, [I

    .line 71
    .local v3, "ignore":[I
    aget v2, v11, v12

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    move v0, p1

    move v1, p2

    invoke-static/range {v0 .. v10}, Landroid/opengl/GLES20;->glGetActiveAttrib(III[II[II[II[BI)V

    .line 72
    new-instance v1, Ljava/lang/String;

    invoke-static {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->access$000([B)I

    move-result v2

    invoke-direct {v1, v9, v12, v2}, Ljava/lang/String;-><init>([BII)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Attribute;->name:Ljava/lang/String;

    .line 73
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Attribute;->name:Ljava/lang/String;

    invoke-static {p1, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v1

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Attribute;->location:I

    .line 74
    move v1, p2

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Attribute;->index:I

    .line 75
    return-void
.end method


# virtual methods
.method public bind()V
    .locals 7

    .line 95
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Attribute;->buffer:Ljava/nio/Buffer;

    const-string v1, "call setBuffer before bind"

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ljava/nio/Buffer;

    .line 96
    .local v6, "buffer":Ljava/nio/Buffer;
    const v0, 0x8892

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 97
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Attribute;->location:I

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Attribute;->size:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v3, 0x1406

    invoke-static/range {v1 .. v6}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 104
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Attribute;->index:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 105
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->checkGlError()V

    .line 106
    return-void
.end method

.method public setBuffer([FI)V
    .locals 1
    .param p1, "buffer"    # [F
    .param p2, "size"    # I

    .line 85
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->createBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Attribute;->buffer:Ljava/nio/Buffer;

    .line 86
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Attribute;->size:I

    .line 87
    return-void
.end method
