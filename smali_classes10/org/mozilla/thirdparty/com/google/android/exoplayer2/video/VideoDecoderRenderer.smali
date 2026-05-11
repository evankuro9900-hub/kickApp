.class Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;
.super Ljava/lang/Object;
.source "VideoDecoderRenderer.java"

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBufferRenderer;


# static fields
.field private static final FRAGMENT_SHADER:Ljava/lang/String; = "precision mediump float;\nvarying vec2 interp_tc_y;\nvarying vec2 interp_tc_u;\nvarying vec2 interp_tc_v;\nuniform sampler2D y_tex;\nuniform sampler2D u_tex;\nuniform sampler2D v_tex;\nuniform mat3 mColorConversion;\nvoid main() {\n  vec3 yuv;\n  yuv.x = texture2D(y_tex, interp_tc_y).r - 0.0625;\n  yuv.y = texture2D(u_tex, interp_tc_u).r - 0.5;\n  yuv.z = texture2D(v_tex, interp_tc_v).r - 0.5;\n  gl_FragColor = vec4(mColorConversion * yuv, 1.0);\n}\n"

.field private static final TEXTURE_UNIFORMS:[Ljava/lang/String;

.field private static final TEXTURE_VERTICES:Ljava/nio/FloatBuffer;

.field private static final VERTEX_SHADER:Ljava/lang/String; = "varying vec2 interp_tc_y;\nvarying vec2 interp_tc_u;\nvarying vec2 interp_tc_v;\nattribute vec4 in_pos;\nattribute vec2 in_tc_y;\nattribute vec2 in_tc_u;\nattribute vec2 in_tc_v;\nvoid main() {\n  gl_Position = in_pos;\n  interp_tc_y = in_tc_y;\n  interp_tc_u = in_tc_u;\n  interp_tc_v = in_tc_v;\n}\n"

.field private static final kColorConversion2020:[F

.field private static final kColorConversion601:[F

.field private static final kColorConversion709:[F


# instance fields
.field private colorMatrixLocation:I

.field private final pendingOutputBufferReference:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private previousStrides:[I

.field private previousWidths:[I

.field private program:I

.field private renderedOutputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

.field private final surfaceView:Landroid/opengl/GLSurfaceView;

.field private texLocations:[I

.field private textureCoords:[Ljava/nio/FloatBuffer;

.field private final yuvTextures:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 35
    const/16 v0, 0x9

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    sput-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->kColorConversion601:[F

    .line 41
    new-array v1, v0, [F

    fill-array-data v1, :array_1

    sput-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->kColorConversion709:[F

    .line 47
    new-array v0, v0, [F

    fill-array-data v0, :array_2

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->kColorConversion2020:[F

    .line 67
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string/jumbo v2, "y_tex"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string/jumbo v2, "u_tex"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string/jumbo v2, "v_tex"

    aput-object v2, v0, v1

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->TEXTURE_UNIFORMS:[Ljava/lang/String;

    .line 85
    const/16 v0, 0x8

    new-array v0, v0, [F

    fill-array-data v0, :array_3

    .line 86
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->createBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->TEXTURE_VERTICES:Ljava/nio/FloatBuffer;

    .line 85
    return-void

    :array_0
    .array-data 4
        0x3f94fdf4    # 1.164f
        0x3f94fdf4    # 1.164f
        0x3f94fdf4    # 1.164f
        0x0
        -0x41374bc7    # -0.392f
        0x40011687    # 2.017f
        0x3fcc49ba    # 1.596f
        -0x40afdf3b    # -0.813f
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x3f94fdf4    # 1.164f
        0x3f94fdf4    # 1.164f
        0x3f94fdf4    # 1.164f
        0x0
        -0x41a5e354    # -0.213f
        0x40072b02    # 2.112f
        0x3fe58106    # 1.793f
        -0x40f78d50    # -0.533f
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x3f958106    # 1.168f
        0x3f958106    # 1.168f
        0x3f958106    # 1.168f
        0x0
        -0x41bf7cee    # -0.188f
        0x400978d5    # 2.148f
        0x3fd76c8b    # 1.683f
        -0x40d91687    # -0.652f
        0x0
    .end array-data

    :array_3
    .array-data 4
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/opengl/GLSurfaceView;)V
    .locals 5
    .param p1, "surfaceView"    # Landroid/opengl/GLSurfaceView;

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    const/4 v0, 0x3

    new-array v1, v0, [I

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->yuvTextures:[I

    .line 105
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->surfaceView:Landroid/opengl/GLSurfaceView;

    .line 106
    new-instance v1, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->pendingOutputBufferReference:Ljava/util/concurrent/atomic/AtomicReference;

    .line 107
    new-array v1, v0, [Ljava/nio/FloatBuffer;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->textureCoords:[Ljava/nio/FloatBuffer;

    .line 108
    new-array v1, v0, [I

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->texLocations:[I

    .line 109
    new-array v1, v0, [I

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->previousWidths:[I

    .line 110
    new-array v1, v0, [I

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->previousStrides:[I

    .line 111
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 112
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->previousWidths:[I

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->previousStrides:[I

    const/4 v4, -0x1

    aput v4, v3, v1

    aput v4, v2, v1

    .line 111
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 114
    .end local v1    # "i":I
    :cond_0
    return-void
.end method

.method private setupTextures()V
    .locals 5

    .line 227
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->yuvTextures:[I

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-static {v2, v0, v1}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 228
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, v2, :cond_0

    .line 229
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->program:I

    sget-object v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->TEXTURE_UNIFORMS:[Ljava/lang/String;

    aget-object v3, v3, v0

    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 230
    const v1, 0x84c0

    add-int/2addr v1, v0

    invoke-static {v1}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 231
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->yuvTextures:[I

    aget v1, v1, v0

    const/16 v3, 0xde1

    invoke-static {v3, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 232
    const/16 v1, 0x2801

    const v4, 0x46180400    # 9729.0f

    invoke-static {v3, v1, v4}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    .line 233
    const/16 v1, 0x2800

    invoke-static {v3, v1, v4}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    .line 234
    const/16 v1, 0x2802

    const v4, 0x47012f00    # 33071.0f

    invoke-static {v3, v1, v4}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    .line 236
    const/16 v1, 0x2803

    invoke-static {v3, v1, v4}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    .line 228
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 239
    .end local v0    # "i":I
    :cond_0
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->checkGlError()V

    .line 240
    return-void
.end method


# virtual methods
.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 19
    .param p1, "unused"    # Ljavax/microedition/khronos/opengles/GL10;

    .line 143
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->pendingOutputBufferReference:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    .line 144
    .local v1, "pendingOutputBuffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;
    if-nez v1, :cond_0

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->renderedOutputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    if-nez v2, :cond_0

    .line 146
    return-void

    .line 148
    :cond_0
    if-eqz v1, :cond_2

    .line 149
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->renderedOutputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    if-eqz v2, :cond_1

    .line 150
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->renderedOutputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->release()V

    .line 152
    :cond_1
    iput-object v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->renderedOutputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    .line 154
    :cond_2
    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->renderedOutputBuffer:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    .line 156
    .local v2, "outputBuffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;
    sget-object v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->kColorConversion709:[F

    .line 157
    .local v3, "colorConversion":[F
    iget v4, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->colorspace:I

    packed-switch v4, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 162
    :pswitch_1
    sget-object v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->kColorConversion2020:[F

    .line 163
    goto :goto_0

    .line 159
    :pswitch_2
    sget-object v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->kColorConversion601:[F

    .line 160
    nop

    .line 168
    :goto_0
    iget v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->colorMatrixLocation:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-static {v4, v5, v6, v3, v6}, Landroid/opengl/GLES20;->glUniformMatrix3fv(IIZ[FI)V

    .line 170
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    const/4 v7, 0x2

    const/4 v8, 0x3

    if-ge v4, v8, :cond_4

    .line 171
    if-nez v4, :cond_3

    iget v7, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->height:I

    goto :goto_2

    :cond_3
    iget v8, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->height:I

    add-int/2addr v8, v5

    div-int/lit8 v7, v8, 0x2

    :goto_2
    move v12, v7

    .line 172
    .local v12, "h":I
    const v7, 0x84c0

    add-int/2addr v7, v4

    invoke-static {v7}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 173
    iget-object v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->yuvTextures:[I

    aget v7, v7, v4

    const/16 v8, 0xde1

    invoke-static {v8, v7}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 174
    const/16 v7, 0xcf5

    invoke-static {v7, v5}, Landroid/opengl/GLES20;->glPixelStorei(II)V

    .line 175
    iget-object v7, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->yuvStrides:[I

    aget v11, v7, v4

    iget-object v7, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->yuvPlanes:[Ljava/nio/ByteBuffer;

    aget-object v16, v7, v4

    const/4 v9, 0x0

    const/16 v10, 0x1909

    const/4 v13, 0x0

    const/16 v14, 0x1909

    const/16 v15, 0x1401

    invoke-static/range {v8 .. v16}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 170
    .end local v12    # "h":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 187
    .end local v4    # "i":I
    :cond_4
    new-array v4, v8, [I

    .line 188
    .local v4, "widths":[I
    iget v9, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->width:I

    aput v9, v4, v6

    .line 192
    aget v9, v4, v6

    add-int/2addr v9, v5

    div-int/2addr v9, v7

    aput v9, v4, v7

    aput v9, v4, v5

    .line 193
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_3
    const/4 v10, 0x4

    const/4 v11, 0x5

    if-ge v9, v8, :cond_8

    .line 195
    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->previousWidths:[I

    aget v12, v12, v9

    aget v13, v4, v9

    if-ne v12, v13, :cond_5

    iget-object v12, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->previousStrides:[I

    aget v12, v12, v9

    iget-object v13, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->yuvStrides:[I

    aget v13, v13, v9

    if-eq v12, v13, :cond_7

    .line 196
    :cond_5
    iget-object v12, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->yuvStrides:[I

    aget v12, v12, v9

    if-eqz v12, :cond_6

    move v12, v5

    goto :goto_4

    :cond_6
    move v12, v6

    :goto_4
    invoke-static {v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 197
    aget v12, v4, v9

    int-to-float v12, v12

    iget-object v13, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->yuvStrides:[I

    aget v13, v13, v9

    int-to-float v13, v13

    div-float/2addr v12, v13

    .line 200
    .local v12, "widthRatio":F
    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->textureCoords:[Ljava/nio/FloatBuffer;

    const/16 v14, 0x8

    new-array v14, v14, [F

    const/4 v15, 0x0

    aput v15, v14, v6

    aput v15, v14, v5

    aput v15, v14, v7

    const/high16 v16, 0x3f800000    # 1.0f

    aput v16, v14, v8

    aput v12, v14, v10

    aput v15, v14, v11

    const/4 v10, 0x6

    aput v12, v14, v10

    const/4 v10, 0x7

    aput v16, v14, v10

    .line 201
    invoke-static {v14}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->createBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object v10

    aput-object v10, v13, v9

    .line 203
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->texLocations:[I

    aget v13, v10, v9

    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->textureCoords:[Ljava/nio/FloatBuffer;

    aget-object v18, v10, v9

    const/4 v14, 0x2

    const/16 v15, 0x1406

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v13 .. v18}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 205
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->previousWidths:[I

    aget v11, v4, v9

    aput v11, v10, v9

    .line 206
    iget-object v10, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->previousStrides:[I

    iget-object v11, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->yuvStrides:[I

    aget v11, v11, v9

    aput v11, v10, v9

    .line 193
    .end local v12    # "widthRatio":F
    :cond_7
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 210
    .end local v9    # "i":I
    :cond_8
    const/16 v5, 0x4000

    invoke-static {v5}, Landroid/opengl/GLES20;->glClear(I)V

    .line 211
    invoke-static {v11, v6, v10}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 212
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->checkGlError()V

    .line 213
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 1
    .param p1, "unused"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .line 138
    const/4 v0, 0x0

    invoke-static {v0, v0, p2, p3}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 139
    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 8
    .param p1, "unused"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "config"    # Ljavax/microedition/khronos/egl/EGLConfig;

    .line 118
    const-string/jumbo v0, "varying vec2 interp_tc_y;\nvarying vec2 interp_tc_u;\nvarying vec2 interp_tc_v;\nattribute vec4 in_pos;\nattribute vec2 in_tc_y;\nattribute vec2 in_tc_u;\nattribute vec2 in_tc_v;\nvoid main() {\n  gl_Position = in_pos;\n  interp_tc_y = in_tc_y;\n  interp_tc_u = in_tc_u;\n  interp_tc_v = in_tc_v;\n}\n"

    const-string v1, "precision mediump float;\nvarying vec2 interp_tc_y;\nvarying vec2 interp_tc_u;\nvarying vec2 interp_tc_v;\nuniform sampler2D y_tex;\nuniform sampler2D u_tex;\nuniform sampler2D v_tex;\nuniform mat3 mColorConversion;\nvoid main() {\n  vec3 yuv;\n  yuv.x = texture2D(y_tex, interp_tc_y).r - 0.0625;\n  yuv.y = texture2D(u_tex, interp_tc_u).r - 0.5;\n  yuv.z = texture2D(v_tex, interp_tc_v).r - 0.5;\n  gl_FragColor = vec4(mColorConversion * yuv, 1.0);\n}\n"

    invoke-static {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->compileProgram(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->program:I

    .line 119
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 120
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->program:I

    const-string v1, "in_pos"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v2

    .line 121
    .local v2, "posLocation":I
    invoke-static {v2}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 122
    const/4 v6, 0x0

    sget-object v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->TEXTURE_VERTICES:Ljava/nio/FloatBuffer;

    const/4 v3, 0x2

    const/16 v4, 0x1406

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 123
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->texLocations:[I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->program:I

    const-string v3, "in_tc_y"

    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v1

    const/4 v3, 0x0

    aput v1, v0, v3

    .line 124
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->texLocations:[I

    aget v0, v0, v3

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 125
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->texLocations:[I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->program:I

    const-string v3, "in_tc_u"

    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v1

    const/4 v3, 0x1

    aput v1, v0, v3

    .line 126
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->texLocations:[I

    aget v0, v0, v3

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 127
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->texLocations:[I

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->program:I

    const-string v3, "in_tc_v"

    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v1

    const/4 v3, 0x2

    aput v1, v0, v3

    .line 128
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->texLocations:[I

    aget v0, v0, v3

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 129
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->checkGlError()V

    .line 130
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->program:I

    const-string v1, "mColorConversion"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->colorMatrixLocation:I

    .line 131
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->checkGlError()V

    .line 132
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->setupTextures()V

    .line 133
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->checkGlError()V

    .line 134
    return-void
.end method

.method public setOutputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;)V
    .locals 2
    .param p1, "outputBuffer"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    .line 217
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->pendingOutputBufferReference:Ljava/util/concurrent/atomic/AtomicReference;

    .line 218
    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;

    .line 219
    .local v0, "oldPendingOutputBuffer":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;
    if-eqz v0, :cond_0

    .line 221
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderOutputBuffer;->release()V

    .line 223
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoDecoderRenderer;->surfaceView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v1}, Landroid/opengl/GLSurfaceView;->requestRender()V

    .line 224
    return-void
.end method
