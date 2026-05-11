.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;
.super Ljava/lang/Object;
.source "DefaultHlsExtractorFactory.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory;


# static fields
.field public static final AAC_FILE_EXTENSION:Ljava/lang/String; = ".aac"

.field public static final AC3_FILE_EXTENSION:Ljava/lang/String; = ".ac3"

.field public static final AC4_FILE_EXTENSION:Ljava/lang/String; = ".ac4"

.field public static final CMF_FILE_EXTENSION_PREFIX:Ljava/lang/String; = ".cmf"

.field public static final EC3_FILE_EXTENSION:Ljava/lang/String; = ".ec3"

.field public static final M4_FILE_EXTENSION_PREFIX:Ljava/lang/String; = ".m4"

.field public static final MP3_FILE_EXTENSION:Ljava/lang/String; = ".mp3"

.field public static final MP4_FILE_EXTENSION:Ljava/lang/String; = ".mp4"

.field public static final MP4_FILE_EXTENSION_PREFIX:Ljava/lang/String; = ".mp4"

.field public static final VTT_FILE_EXTENSION:Ljava/lang/String; = ".vtt"

.field public static final WEBVTT_FILE_EXTENSION:Ljava/lang/String; = ".webvtt"


# instance fields
.field private final exposeCea608WhenMissingDeclarations:Z

.field private final payloadReaderFactoryFlags:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 66
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;-><init>(IZ)V

    .line 67
    return-void
.end method

.method public constructor <init>(IZ)V
    .locals 0
    .param p1, "payloadReaderFactoryFlags"    # I
    .param p2, "exposeCea608WhenMissingDeclarations"    # Z

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->payloadReaderFactoryFlags:I

    .line 82
    iput-boolean p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->exposeCea608WhenMissingDeclarations:Z

    .line 83
    return-void
.end method

.method private static buildResult(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;
    .locals 3
    .param p0, "extractor"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    .line 312
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;

    instance-of v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;

    if-nez v1, :cond_1

    instance-of v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac3Extractor;

    if-nez v1, :cond_1

    instance-of v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac4Extractor;

    if-nez v1, :cond_1

    instance-of v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    .line 318
    :goto_1
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->isReusable(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;)Z

    move-result v2

    invoke-direct {v0, p0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;ZZ)V

    .line 312
    return-object v0
.end method

.method private static buildResultForSameExtractorType(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;
    .locals 2
    .param p0, "previousExtractor"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p2, "timestampAdjuster"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;

    .line 296
    instance-of v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/WebvttExtractor;

    if-eqz v0, :cond_0

    .line 297
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/WebvttExtractor;

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    invoke-direct {v0, v1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/WebvttExtractor;-><init>(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;)V

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->buildResult(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;

    move-result-object v0

    return-object v0

    .line 298
    :cond_0
    instance-of v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;

    if-eqz v0, :cond_1

    .line 299
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;-><init>()V

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->buildResult(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;

    move-result-object v0

    return-object v0

    .line 300
    :cond_1
    instance-of v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac3Extractor;

    if-eqz v0, :cond_2

    .line 301
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac3Extractor;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac3Extractor;-><init>()V

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->buildResult(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;

    move-result-object v0

    return-object v0

    .line 302
    :cond_2
    instance-of v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac4Extractor;

    if-eqz v0, :cond_3

    .line 303
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac4Extractor;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac4Extractor;-><init>()V

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->buildResult(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;

    move-result-object v0

    return-object v0

    .line 304
    :cond_3
    instance-of v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;

    if-eqz v0, :cond_4

    .line 305
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;-><init>()V

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->buildResult(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;

    move-result-object v0

    return-object v0

    .line 307
    :cond_4
    const/4 v0, 0x0

    return-object v0
.end method

.method private createExtractorByFileExtension(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    .locals 5
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p4, "timestampAdjuster"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;"
        }
    .end annotation

    .line 187
    .local p3, "muxedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;"
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    .line 188
    .local v0, "lastPathSegment":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 189
    const-string v0, ""

    .line 191
    :cond_0
    const-string/jumbo v1, "text/vtt"

    iget-object v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->sampleMimeType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 192
    const-string v1, ".webvtt"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 193
    const-string v1, ".vtt"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_2

    .line 195
    :cond_1
    const-string v1, ".aac"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 196
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;-><init>()V

    return-object v1

    .line 197
    :cond_2
    const-string v1, ".ac3"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    .line 198
    const-string v1, ".ec3"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_1

    .line 200
    :cond_3
    const-string v1, ".ac4"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 201
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac4Extractor;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac4Extractor;-><init>()V

    return-object v1

    .line 202
    :cond_4
    const-string v1, ".mp3"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 203
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    invoke-direct {v1, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;-><init>(IJ)V

    return-object v1

    .line 204
    :cond_5
    const-string v1, ".mp4"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_7

    .line 205
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    const-string v3, ".m4"

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v2

    if-nez v2, :cond_7

    .line 206
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x5

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_7

    .line 207
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x5

    const-string v2, ".cmf"

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_0

    .line 211
    :cond_6
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->payloadReaderFactoryFlags:I

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->exposeCea608WhenMissingDeclarations:Z

    invoke-static {v1, v2, p2, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->createTsExtractor(IZLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    move-result-object v1

    return-object v1

    .line 208
    :cond_7
    :goto_0
    invoke-static {p4, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->createFragmentedMp4Extractor(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;

    move-result-object v1

    return-object v1

    .line 199
    :cond_8
    :goto_1
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac3Extractor;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac3Extractor;-><init>()V

    return-object v1

    .line 194
    :cond_9
    :goto_2
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/WebvttExtractor;

    iget-object v2, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    invoke-direct {v1, v2, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/WebvttExtractor;-><init>(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;)V

    return-object v1
.end method

.method private static createFragmentedMp4Extractor(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;
    .locals 4
    .param p0, "timestampAdjuster"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;
    .param p1, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;"
        }
    .end annotation

    .line 271
    .local p2, "muxedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;

    .line 272
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->isFmp4Variant(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 275
    :goto_0
    if-eqz p2, :cond_1

    move-object v2, p2

    goto :goto_1

    :cond_1
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    :goto_1
    const/4 v3, 0x0

    invoke-direct {v0, v1, p0, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;-><init>(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Track;Ljava/util/List;)V

    .line 271
    return-object v0
.end method

.method private static createTsExtractor(IZLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;
    .locals 5
    .param p0, "userProvidedPayloadReaderFactoryFlags"    # I
    .param p1, "exposeCea608WhenMissingDeclarations"    # Z
    .param p2, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p4, "timestampAdjuster"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;"
        }
    .end annotation

    .line 227
    .local p3, "muxedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;"
    or-int/lit8 v0, p0, 0x10

    .line 230
    .local v0, "payloadReaderFactoryFlags":I
    if-eqz p3, :cond_0

    .line 232
    or-int/lit8 v0, v0, 0x20

    goto :goto_0

    .line 233
    :cond_0
    if-eqz p1, :cond_1

    .line 236
    nop

    .line 238
    const/4 v1, 0x0

    const-string v2, "application/cea-608"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->createTextSampleFormat(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    move-result-object v1

    .line 237
    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    goto :goto_0

    .line 244
    :cond_1
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p3

    .line 246
    :goto_0
    iget-object v1, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->codecs:Ljava/lang/String;

    .line 247
    .local v1, "codecs":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 251
    const-string v2, "audio/mp4a-latm"

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->getAudioMediaMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 252
    or-int/lit8 v0, v0, 0x2

    .line 254
    :cond_2
    const-string/jumbo v2, "video/avc"

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/MimeTypes;->getVideoMediaMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 255
    or-int/lit8 v0, v0, 0x4

    .line 259
    :cond_3
    new-instance v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    new-instance v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;

    invoke-direct {v3, v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/DefaultTsPayloadReaderFactory;-><init>(ILjava/util/List;)V

    const/4 v4, 0x2

    invoke-direct {v2, v4, p4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;-><init>(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsPayloadReader$Factory;)V

    return-object v2
.end method

.method private static isFmp4Variant(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z
    .locals 5
    .param p0, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;

    .line 280
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->metadata:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;

    .line 281
    .local v0, "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 282
    return v1

    .line 284
    :cond_0
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 285
    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata;->get(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;

    move-result-object v3

    .line 286
    .local v3, "entry":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;
    instance-of v4, v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsTrackMetadataEntry;

    if-eqz v4, :cond_1

    .line 287
    move-object v1, v3

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsTrackMetadataEntry;

    iget-object v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsTrackMetadataEntry;->variantInfos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    return v1

    .line 284
    .end local v3    # "entry":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/Metadata$Entry;
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 290
    .end local v2    # "i":I
    :cond_2
    return v1
.end method

.method private static isReusable(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;)Z
    .locals 1
    .param p0, "previousExtractor"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    .line 335
    instance-of v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    if-nez v0, :cond_1

    instance-of v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private static sniffQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z
    .locals 2
    .param p0, "extractor"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    .param p1, "input"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 323
    const/4 v0, 0x0

    .line 325
    .local v0, "result":Z
    :try_start_0
    invoke-interface {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;->sniff(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v1
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v0, v1

    .line 329
    :goto_0
    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 330
    goto :goto_1

    .line 329
    :catchall_0
    move-exception v1

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 330
    throw v1

    .line 326
    :catch_0
    move-exception v1

    goto :goto_0

    .line 331
    :goto_1
    return v0
.end method


# virtual methods
.method public createExtractor(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Ljava/util/Map;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;
    .locals 5
    .param p1, "previousExtractor"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "format"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;
    .param p5, "timestampAdjuster"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;
    .param p7, "extractorInput"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;",
            "Landroid/net/Uri;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;",
            ">;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;",
            ")",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    .local p4, "muxedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;>;"
    .local p6, "responseHeaders":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    if-eqz p1, :cond_2

    .line 98
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->isReusable(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 99
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->buildResult(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;

    move-result-object v0

    return-object v0

    .line 101
    :cond_0
    nop

    .line 102
    invoke-static {p1, p3, p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->buildResultForSameExtractorType(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;

    move-result-object v0

    .line 103
    .local v0, "result":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;
    if-eqz v0, :cond_1

    goto :goto_0

    .line 104
    :cond_1
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected previousExtractor type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 105
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 111
    .end local v0    # "result":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;
    :cond_2
    :goto_0
    nop

    .line 112
    invoke-direct {p0, p2, p3, p4, p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->createExtractorByFileExtension(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    move-result-object v0

    .line 113
    .local v0, "extractorByFileExtension":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    invoke-interface {p7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;->resetPeekPosition()V

    .line 114
    invoke-static {v0, p7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->sniffQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 115
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->buildResult(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;

    move-result-object v1

    return-object v1

    .line 121
    :cond_3
    instance-of v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/WebvttExtractor;

    if-nez v1, :cond_4

    .line 122
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/WebvttExtractor;

    iget-object v2, p3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;->language:Ljava/lang/String;

    invoke-direct {v1, v2, p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/WebvttExtractor;-><init>(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;)V

    .line 123
    .local v1, "webvttExtractor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/WebvttExtractor;
    invoke-static {v1, p7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->sniffQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 124
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->buildResult(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;

    move-result-object v2

    return-object v2

    .line 128
    .end local v1    # "webvttExtractor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/WebvttExtractor;
    :cond_4
    instance-of v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;

    if-nez v1, :cond_5

    .line 129
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;-><init>()V

    .line 130
    .local v1, "adtsExtractor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;
    invoke-static {v1, p7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->sniffQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 131
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->buildResult(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;

    move-result-object v2

    return-object v2

    .line 135
    .end local v1    # "adtsExtractor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;
    :cond_5
    instance-of v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac3Extractor;

    if-nez v1, :cond_6

    .line 136
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac3Extractor;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac3Extractor;-><init>()V

    .line 137
    .local v1, "ac3Extractor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac3Extractor;
    invoke-static {v1, p7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->sniffQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 138
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->buildResult(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;

    move-result-object v2

    return-object v2

    .line 142
    .end local v1    # "ac3Extractor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac3Extractor;
    :cond_6
    instance-of v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac4Extractor;

    if-nez v1, :cond_7

    .line 143
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac4Extractor;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac4Extractor;-><init>()V

    .line 144
    .local v1, "ac4Extractor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac4Extractor;
    invoke-static {v1, p7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->sniffQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 145
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->buildResult(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;

    move-result-object v2

    return-object v2

    .line 149
    .end local v1    # "ac4Extractor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac4Extractor;
    :cond_7
    instance-of v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;

    if-nez v1, :cond_8

    .line 150
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    invoke-direct {v1, v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;-><init>(IJ)V

    .line 152
    .local v1, "mp3Extractor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;
    invoke-static {v1, p7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->sniffQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 153
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->buildResult(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;

    move-result-object v2

    return-object v2

    .line 157
    .end local v1    # "mp3Extractor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;
    :cond_8
    instance-of v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;

    if-nez v1, :cond_9

    .line 158
    nop

    .line 159
    invoke-static {p5, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->createFragmentedMp4Extractor(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/util/List;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;

    move-result-object v1

    .line 160
    .local v1, "fragmentedMp4Extractor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;
    invoke-static {v1, p7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->sniffQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 161
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->buildResult(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;

    move-result-object v2

    return-object v2

    .line 165
    .end local v1    # "fragmentedMp4Extractor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;
    :cond_9
    instance-of v1, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    if-nez v1, :cond_a

    .line 166
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->payloadReaderFactoryFlags:I

    iget-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->exposeCea608WhenMissingDeclarations:Z

    .line 167
    invoke-static {v1, v2, p3, p4, p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->createTsExtractor(IZLorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;Ljava/util/List;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/TimestampAdjuster;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    move-result-object v1

    .line 173
    .local v1, "tsExtractor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;
    invoke-static {v1, p7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->sniffQuietly(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorInput;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 174
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->buildResult(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;

    move-result-object v2

    return-object v2

    .line 179
    .end local v1    # "tsExtractor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;
    :cond_a
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/DefaultHlsExtractorFactory;->buildResult(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsExtractorFactory$Result;

    move-result-object v1

    return-object v1
.end method
