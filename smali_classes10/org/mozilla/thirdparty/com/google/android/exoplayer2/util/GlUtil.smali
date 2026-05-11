.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;
.super Ljava/lang/Object;
.source "GlUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Attribute;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;
    }
.end annotation


# static fields
.field private static final EXTENSION_PROTECTED_CONTENT:Ljava/lang/String; = "EGL_EXT_protected_content"

.field private static final EXTENSION_SURFACELESS_CONTEXT:Ljava/lang/String; = "EGL_KHR_surfaceless_context"

.field private static final TAG:Ljava/lang/String; = "GlUtil"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 205
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000([B)I
    .locals 1
    .param p0, "x0"    # [B

    .line 39
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->strlen([B)I

    move-result v0

    return v0
.end method

.method private static addShader(ILjava/lang/String;I)V
    .locals 4
    .param p0, "type"    # I
    .param p1, "source"    # Ljava/lang/String;
    .param p2, "program"    # I

    .line 373
    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result v0

    .line 374
    .local v0, "shader":I
    invoke-static {v0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 375
    invoke-static {v0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 377
    const/4 v1, 0x0

    filled-new-array {v1}, [I

    move-result-object v2

    .line 378
    .local v2, "result":[I
    const v3, 0x8b81

    invoke-static {v0, v3, v2, v1}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 379
    aget v1, v2, v1

    const/4 v3, 0x1

    if-eq v1, v3, :cond_0

    .line 380
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Landroid/opengl/GLES20;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", source: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->throwGlError(Ljava/lang/String;)V

    .line 383
    :cond_0
    invoke-static {p2, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 384
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 385
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->checkGlError()V

    .line 386
    return-void
.end method

.method public static checkGlError()V
    .locals 4

    .line 254
    const/4 v0, 0x0

    .line 256
    .local v0, "lastError":I
    :goto_0
    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    move-result v1

    move v2, v1

    .local v2, "error":I
    if-eqz v1, :cond_0

    .line 257
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "glError "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v2}, Landroid/opengl/GLU;->gluErrorString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "GlUtil"

    invoke-static {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    move v0, v2

    goto :goto_0

    .line 263
    :cond_0
    return-void
.end method

.method public static compileProgram(Ljava/lang/String;Ljava/lang/String;)I
    .locals 4
    .param p0, "vertexCode"    # Ljava/lang/String;
    .param p1, "fragmentCode"    # Ljava/lang/String;

    .line 286
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v0

    .line 287
    .local v0, "program":I
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->checkGlError()V

    .line 290
    const v1, 0x8b31

    invoke-static {v1, p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->addShader(ILjava/lang/String;I)V

    .line 291
    const v1, 0x8b30

    invoke-static {v1, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->addShader(ILjava/lang/String;I)V

    .line 294
    invoke-static {v0}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 295
    const/4 v1, 0x0

    filled-new-array {v1}, [I

    move-result-object v2

    .line 296
    .local v2, "linkStatus":[I
    const v3, 0x8b82

    invoke-static {v0, v3, v2, v1}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 297
    aget v1, v2, v1

    const/4 v3, 0x1

    if-eq v1, v3, :cond_0

    .line 298
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unable to link shader program: \n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->throwGlError(Ljava/lang/String;)V

    .line 300
    :cond_0
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->checkGlError()V

    .line 302
    return v0
.end method

.method public static compileProgram([Ljava/lang/String;[Ljava/lang/String;)I
    .locals 2
    .param p0, "vertexCode"    # [Ljava/lang/String;
    .param p1, "fragmentCode"    # [Ljava/lang/String;

    .line 275
    const-string v0, "\n"

    invoke-static {v0, p0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->compileProgram(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static createBuffer(I)Ljava/nio/FloatBuffer;
    .locals 2
    .param p0, "capacity"    # I

    .line 348
    mul-int/lit8 v0, p0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 349
    .local v0, "byteBuffer":Ljava/nio/ByteBuffer;
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v1

    return-object v1
.end method

.method public static createBuffer([F)Ljava/nio/FloatBuffer;
    .locals 1
    .param p0, "data"    # [F

    .line 339
    array-length v0, p0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->createBuffer(I)Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/FloatBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/FloatBuffer;

    return-object v0
.end method

.method public static createExternalTexture()I
    .locals 5

    .line 357
    const/4 v0, 0x1

    new-array v1, v0, [I

    .line 358
    .local v1, "texId":[I
    invoke-static {v1}, Ljava/nio/IntBuffer;->wrap([I)Ljava/nio/IntBuffer;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glGenTextures(ILjava/nio/IntBuffer;)V

    .line 359
    const/4 v0, 0x0

    aget v2, v1, v0

    const v3, 0x8d65

    invoke-static {v3, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 360
    const/16 v2, 0x2801

    const/16 v4, 0x2601

    invoke-static {v3, v2, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 362
    const/16 v2, 0x2800

    invoke-static {v3, v2, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 364
    const/16 v2, 0x2802

    const v4, 0x812f

    invoke-static {v3, v2, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 366
    const/16 v2, 0x2803

    invoke-static {v3, v2, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 368
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil;->checkGlError()V

    .line 369
    aget v0, v1, v0

    return v0
.end method

.method public static getAttributes(I)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Attribute;
    .locals 5
    .param p0, "program"    # I

    .line 307
    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 308
    .local v0, "attributeCount":[I
    const v1, 0x8b89

    const/4 v2, 0x0

    invoke-static {p0, v1, v0, v2}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 309
    aget v1, v0, v2

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    .line 313
    aget v1, v0, v2

    new-array v1, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Attribute;

    .line 314
    .local v1, "attributes":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Attribute;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    aget v4, v0, v2

    if-ge v3, v4, :cond_0

    .line 315
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Attribute;

    invoke-direct {v4, p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Attribute;-><init>(II)V

    aput-object v4, v1, v3

    .line 314
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 317
    .end local v3    # "i":I
    :cond_0
    return-object v1

    .line 310
    .end local v1    # "attributes":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Attribute;
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "expected two attributes"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static getUniforms(I)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;
    .locals 5
    .param p0, "program"    # I

    .line 322
    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 323
    .local v0, "uniformCount":[I
    const v1, 0x8b86

    const/4 v2, 0x0

    invoke-static {p0, v1, v0, v2}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 325
    aget v1, v0, v2

    new-array v1, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;

    .line 326
    .local v1, "uniforms":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    aget v4, v0, v2

    if-ge v3, v4, :cond_0

    .line 327
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;

    invoke-direct {v4, p0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/GlUtil$Uniform;-><init>(II)V

    aput-object v4, v1, v3

    .line 326
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 330
    .end local v3    # "i":I
    :cond_0
    return-object v1
.end method

.method public static isProtectedContentExtensionSupported(Landroid/content/Context;)Z
    .locals 4
    .param p0, "context"    # Landroid/content/Context;

    .line 213
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x18

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    .line 214
    return v2

    .line 216
    :cond_0
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_2

    const-string v0, "samsung"

    sget-object v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "XT1650"

    sget-object v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 221
    :cond_1
    return v2

    .line 223
    :cond_2
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    if-ge v0, v1, :cond_3

    .line 225
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 226
    const-string v1, "android.hardware.vr.high_performance"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 228
    return v2

    .line 231
    :cond_3
    invoke-static {v2}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v0

    .line 232
    .local v0, "display":Landroid/opengl/EGLDisplay;
    const/16 v1, 0x3055

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglQueryString(Landroid/opengl/EGLDisplay;I)Ljava/lang/String;

    move-result-object v1

    .line 233
    .local v1, "eglExtensions":Ljava/lang/String;
    if-eqz v1, :cond_4

    const-string v3, "EGL_EXT_protected_content"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v2, 0x1

    :cond_4
    return v2
.end method

.method public static isSurfacelessContextExtensionSupported()Z
    .locals 4

    .line 241
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x11

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    .line 242
    return v2

    .line 244
    :cond_0
    invoke-static {v2}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v0

    .line 245
    .local v0, "display":Landroid/opengl/EGLDisplay;
    const/16 v1, 0x3055

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglQueryString(Landroid/opengl/EGLDisplay;I)Ljava/lang/String;

    move-result-object v1

    .line 246
    .local v1, "eglExtensions":Ljava/lang/String;
    if-eqz v1, :cond_1

    const-string v3, "EGL_KHR_surfaceless_context"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v2, 0x1

    :cond_1
    return v2
.end method

.method private static strlen([B)I
    .locals 2
    .param p0, "strVal"    # [B

    .line 397
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    .line 398
    aget-byte v1, p0, v0

    if-nez v1, :cond_0

    .line 399
    return v0

    .line 397
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 402
    .end local v0    # "i":I
    :cond_1
    array-length v0, p0

    return v0
.end method

.method private static throwGlError(Ljava/lang/String;)V
    .locals 1
    .param p0, "errorMsg"    # Ljava/lang/String;

    .line 389
    const-string v0, "GlUtil"

    invoke-static {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 393
    return-void
.end method
