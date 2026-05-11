.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
.super Ljava/lang/Object;
.source "DataSpec.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec$HttpMethod;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec$Flags;
    }
.end annotation


# static fields
.field public static final FLAG_ALLOW_CACHE_FRAGMENTATION:I = 0x4

.field public static final FLAG_ALLOW_GZIP:I = 0x1

.field public static final FLAG_DONT_CACHE_IF_LENGTH_UNKNOWN:I = 0x2

.field public static final HTTP_METHOD_GET:I = 0x1

.field public static final HTTP_METHOD_HEAD:I = 0x3

.field public static final HTTP_METHOD_POST:I = 0x2


# instance fields
.field public final absoluteStreamPosition:J

.field public final flags:I

.field public final httpBody:[B

.field public final httpMethod:I

.field public final httpRequestHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final key:Ljava/lang/String;

.field public final length:J

.field public final position:J

.field public final uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Landroid/net/Uri;)V
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;

    .line 129
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;I)V

    .line 130
    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;I)V
    .locals 8
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "flags"    # I

    .line 139
    const-wide/16 v4, -0x1

    const/4 v6, 0x0

    const-wide/16 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move v7, p2

    .end local p1    # "uri":Landroid/net/Uri;
    .end local p2    # "flags":I
    .local v1, "uri":Landroid/net/Uri;
    .local v7, "flags":I
    invoke-direct/range {v0 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;JJLjava/lang/String;I)V

    .line 140
    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;I[BJJJLjava/lang/String;I)V
    .locals 13
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "httpMethod"    # I
    .param p3, "httpBody"    # [B
    .param p4, "absoluteStreamPosition"    # J
    .param p6, "position"    # J
    .param p8, "length"    # J
    .param p10, "key"    # Ljava/lang/String;
    .param p11, "flags"    # I

    .line 272
    nop

    .line 281
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v12

    .line 272
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object/from16 v3, p3

    move-wide/from16 v4, p4

    move-wide/from16 v6, p6

    move-wide/from16 v8, p8

    move-object/from16 v10, p10

    move/from16 v11, p11

    invoke-direct/range {v0 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;I[BJJJLjava/lang/String;ILjava/util/Map;)V

    .line 282
    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;I[BJJJLjava/lang/String;ILjava/util/Map;)V
    .locals 11
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "httpMethod"    # I
    .param p3, "httpBody"    # [B
    .param p4, "absoluteStreamPosition"    # J
    .param p6, "position"    # J
    .param p8, "length"    # J
    .param p10, "key"    # Ljava/lang/String;
    .param p11, "flags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "I[BJJJ",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 306
    .local p12, "httpRequestHeaders":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    move-wide v0, p4

    move-wide/from16 v2, p6

    move-wide/from16 v4, p8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 307
    const-wide/16 v6, 0x0

    cmp-long v8, v0, v6

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-ltz v8, :cond_0

    move v8, v9

    goto :goto_0

    :cond_0
    move v8, v10

    :goto_0
    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 308
    cmp-long v8, v2, v6

    if-ltz v8, :cond_1

    move v8, v9

    goto :goto_1

    :cond_1
    move v8, v10

    :goto_1
    invoke-static {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 309
    cmp-long v6, v4, v6

    if-gtz v6, :cond_3

    const-wide/16 v6, -0x1

    cmp-long v6, v4, v6

    if-nez v6, :cond_2

    goto :goto_2

    :cond_2
    move v9, v10

    :cond_3
    :goto_2
    invoke-static {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(Z)V

    .line 310
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->uri:Landroid/net/Uri;

    .line 311
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->httpMethod:I

    .line 312
    if-eqz p3, :cond_4

    array-length v6, p3

    if-eqz v6, :cond_4

    move-object v6, p3

    goto :goto_3

    :cond_4
    const/4 v6, 0x0

    :goto_3
    iput-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->httpBody:[B

    .line 313
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->absoluteStreamPosition:J

    .line 314
    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->position:J

    .line 315
    iput-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    .line 316
    move-object/from16 v6, p10

    iput-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->key:Ljava/lang/String;

    .line 317
    move/from16 v7, p11

    iput v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->flags:I

    .line 318
    new-instance v8, Ljava/util/HashMap;

    move-object/from16 v9, p12

    invoke-direct {v8, v9}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    invoke-static {v8}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v8

    iput-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->httpRequestHeaders:Ljava/util/Map;

    .line 319
    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;JJJLjava/lang/String;I)V
    .locals 11
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "absoluteStreamPosition"    # J
    .param p4, "position"    # J
    .param p6, "length"    # J
    .param p8, "key"    # Ljava/lang/String;
    .param p9, "flags"    # I

    .line 215
    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move-wide v3, p2

    move-wide v5, p4

    move-wide/from16 v7, p6

    move-object/from16 v9, p8

    move/from16 v10, p9

    invoke-direct/range {v0 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;[BJJJLjava/lang/String;I)V

    .line 216
    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;JJLjava/lang/String;)V
    .locals 10
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "absoluteStreamPosition"    # J
    .param p4, "length"    # J
    .param p6, "key"    # Ljava/lang/String;

    .line 151
    const/4 v9, 0x0

    move-wide v4, p2

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-wide v6, p4

    move-object/from16 v8, p6

    invoke-direct/range {v0 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;JJJLjava/lang/String;I)V

    .line 152
    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;JJLjava/lang/String;I)V
    .locals 10
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "absoluteStreamPosition"    # J
    .param p4, "length"    # J
    .param p6, "key"    # Ljava/lang/String;
    .param p7, "flags"    # I

    .line 165
    move-wide v4, p2

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-wide v6, p4

    move-object/from16 v8, p6

    move/from16 v9, p7

    invoke-direct/range {v0 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;JJJLjava/lang/String;I)V

    .line 166
    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;JJLjava/lang/String;ILjava/util/Map;)V
    .locals 14
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "absoluteStreamPosition"    # J
    .param p4, "length"    # J
    .param p6, "key"    # Ljava/lang/String;
    .param p7, "flags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "JJ",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 186
    .local p8, "httpRequestHeaders":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    nop

    .line 188
    const/4 v0, 0x0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->inferHttpMethod([B)I

    move-result v3

    .line 186
    const/4 v4, 0x0

    move-wide/from16 v7, p2

    move-object v1, p0

    move-object v2, p1

    move-wide/from16 v5, p2

    move-wide/from16 v9, p4

    move-object/from16 v11, p6

    move/from16 v12, p7

    move-object/from16 v13, p8

    invoke-direct/range {v1 .. v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;I[BJJJLjava/lang/String;ILjava/util/Map;)V

    .line 196
    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;[BJJJLjava/lang/String;I)V
    .locals 12
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "postBody"    # [B
    .param p3, "absoluteStreamPosition"    # J
    .param p5, "position"    # J
    .param p7, "length"    # J
    .param p9, "key"    # Ljava/lang/String;
    .param p10, "flags"    # I

    .line 240
    nop

    .line 242
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->inferHttpMethod([B)I

    move-result v2

    .line 240
    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-wide v4, p3

    move-wide/from16 v6, p5

    move-wide/from16 v8, p7

    move-object/from16 v10, p9

    move/from16 v11, p10

    invoke-direct/range {v0 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;I[BJJJLjava/lang/String;I)V

    .line 249
    return-void
.end method

.method public static getStringForHttpMethod(I)Ljava/lang/String;
    .locals 1
    .param p0, "httpMethod"    # I

    .line 364
    packed-switch p0, :pswitch_data_0

    .line 372
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, p0}, Ljava/lang/AssertionError;-><init>(I)V

    throw v0

    .line 370
    :pswitch_0
    const-string v0, "HEAD"

    return-object v0

    .line 368
    :pswitch_1
    const-string v0, "POST"

    return-object v0

    .line 366
    :pswitch_2
    const-string v0, "GET"

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static inferHttpMethod([B)I
    .locals 1
    .param p0, "postBody"    # [B

    .line 476
    if-eqz p0, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0
.end method


# virtual methods
.method public final getHttpMethodString()Ljava/lang/String;
    .locals 1

    .line 356
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->httpMethod:I

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->getStringForHttpMethod(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isFlagSet(I)Z
    .locals 1
    .param p1, "flag"    # I

    .line 327
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->flags:I

    and-int/2addr v0, p1

    if-ne v0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public subrange(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .locals 4
    .param p1, "offset"    # J

    .line 384
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    sub-long v2, v0, p1

    :goto_0
    invoke-virtual {p0, p1, p2, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->subrange(JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    move-result-object v0

    return-object v0
.end method

.method public subrange(JJ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .locals 14
    .param p1, "offset"    # J
    .param p3, "length"    # J

    .line 395
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    cmp-long v0, v0, p3

    if-nez v0, :cond_0

    .line 396
    return-object p0

    .line 398
    :cond_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->uri:Landroid/net/Uri;

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->httpMethod:I

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->httpBody:[B

    iget-wide v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->absoluteStreamPosition:J

    add-long/2addr v5, p1

    iget-wide v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->position:J

    add-long/2addr v7, p1

    iget-object v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->key:Ljava/lang/String;

    iget v12, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->flags:I

    iget-object v13, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->httpRequestHeaders:Ljava/util/Map;

    move-wide/from16 v9, p3

    invoke-direct/range {v1 .. v13}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;I[BJJJLjava/lang/String;ILjava/util/Map;)V

    return-object v1
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 332
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DataSpec["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 333
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->getHttpMethodString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->uri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->httpBody:[B

    .line 337
    invoke-static {v2}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->absoluteStreamPosition:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->position:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->key:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->flags:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 332
    return-object v0
.end method

.method public withAdditionalHeaders(Ljava/util/Map;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;"
        }
    .end annotation

    .line 459
    .local p1, "requestHeaders":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    move-object/from16 v0, p0

    new-instance v1, Ljava/util/HashMap;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->httpRequestHeaders:Ljava/util/Map;

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    move-object v15, v1

    .line 460
    .local v15, "totalHeaders":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    move-object/from16 v1, p1

    invoke-interface {v15, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 462
    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-object v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->uri:Landroid/net/Uri;

    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->httpMethod:I

    iget-object v6, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->httpBody:[B

    iget-wide v7, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->absoluteStreamPosition:J

    iget-wide v9, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->position:J

    iget-wide v11, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    iget-object v13, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->key:Ljava/lang/String;

    iget v14, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->flags:I

    invoke-direct/range {v3 .. v15}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;I[BJJJLjava/lang/String;ILjava/util/Map;)V

    return-object v3
.end method

.method public withRequestHeaders(Ljava/util/Map;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;"
        }
    .end annotation

    .line 437
    .local p1, "requestHeaders":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->uri:Landroid/net/Uri;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->httpMethod:I

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->httpBody:[B

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->absoluteStreamPosition:J

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->position:J

    iget-wide v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    iget-object v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->key:Ljava/lang/String;

    iget v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->flags:I

    move-object v12, p1

    .end local p1    # "requestHeaders":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v12, "requestHeaders":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-direct/range {v0 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;I[BJJJLjava/lang/String;ILjava/util/Map;)V

    return-object v0
.end method

.method public withUri(Landroid/net/Uri;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .locals 13
    .param p1, "uri"    # Landroid/net/Uri;

    .line 418
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->httpMethod:I

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->httpBody:[B

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->absoluteStreamPosition:J

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->position:J

    iget-wide v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->length:J

    iget-object v10, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->key:Ljava/lang/String;

    iget v11, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->flags:I

    iget-object v12, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->httpRequestHeaders:Ljava/util/Map;

    move-object v1, p1

    .end local p1    # "uri":Landroid/net/Uri;
    .local v1, "uri":Landroid/net/Uri;
    invoke-direct/range {v0 .. v12}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;I[BJJJLjava/lang/String;ILjava/util/Map;)V

    return-object v0
.end method
