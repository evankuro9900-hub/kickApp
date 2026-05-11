.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;
.super Ljava/lang/Object;
.source "DefaultExtractorsFactory.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;


# static fields
.field private static final FLAC_EXTENSION_EXTRACTOR_CONSTRUCTOR:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private adtsFlags:I

.field private amrFlags:I

.field private constantBitrateSeekingEnabled:Z

.field private fragmentedMp4Flags:I

.field private matroskaFlags:I

.field private mp3Flags:I

.field private mp4Flags:I

.field private tsFlags:I

.field private tsMode:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 68
    const/4 v0, 0x0

    .line 72
    .local v0, "flacExtensionExtractorConstructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;>;"
    :try_start_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v2, "com.google.android.exoplayer2.ext.flac.FlacLibrary"

    .line 74
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "isAvailable"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    .line 75
    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    .line 76
    const/4 v5, 0x0

    invoke-virtual {v2, v5, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 73
    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 77
    .local v1, "isFlacNativeLibraryAvailable":Z
    if-eqz v1, :cond_0

    .line 78
    const-string v2, "com.google.android.exoplayer2.ext.flac.FlacExtractor"

    .line 79
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    .line 80
    invoke-virtual {v2, v3}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Class;

    .line 81
    invoke-virtual {v2, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v2

    .end local v0    # "flacExtensionExtractorConstructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;>;"
    .local v2, "flacExtensionExtractorConstructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;>;"
    goto :goto_0

    .line 86
    .end local v1    # "isFlacNativeLibraryAvailable":Z
    .end local v2    # "flacExtensionExtractorConstructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;>;"
    .restart local v0    # "flacExtensionExtractorConstructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;>;"
    :catch_0
    move-exception v1

    .line 88
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "Error instantiating FLAC extension"

    invoke-direct {v2, v3, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 84
    .end local v1    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v1

    .line 89
    :cond_0
    :goto_0
    nop

    .line 90
    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->FLAC_EXTENSION_EXTRACTOR_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    .line 91
    .end local v0    # "flacExtensionExtractorConstructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;>;"
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 104
    const/4 v0, 0x1

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->tsMode:I

    .line 105
    return-void
.end method


# virtual methods
.method public declared-synchronized createExtractors()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    .locals 6

    monitor-enter p0

    .line 227
    const/16 v0, 0xe

    :try_start_0
    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    .line 228
    .local v0, "extractors":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->matroskaFlags:I

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mkv/MatroskaExtractor;-><init>(I)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 229
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->fragmentedMp4Flags:I

    invoke-direct {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/FragmentedMp4Extractor;-><init>(I)V

    const/4 v3, 0x1

    aput-object v1, v0, v3

    .line 230
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->mp4Flags:I

    invoke-direct {v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Mp4Extractor;-><init>(I)V

    const/4 v4, 0x2

    aput-object v1, v0, v4

    .line 231
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->mp3Flags:I

    .line 234
    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->constantBitrateSeekingEnabled:Z

    if-eqz v5, :cond_0

    .line 235
    move v5, v3

    goto :goto_0

    .line 236
    :cond_0
    move v5, v2

    :goto_0
    or-int/2addr v4, v5

    invoke-direct {v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp3/Mp3Extractor;-><init>(I)V

    const/4 v4, 0x3

    aput-object v1, v0, v4

    .line 237
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->adtsFlags:I

    .line 240
    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->constantBitrateSeekingEnabled:Z

    if-eqz v5, :cond_1

    .line 241
    move v5, v3

    goto :goto_1

    .line 242
    :cond_1
    move v5, v2

    :goto_1
    or-int/2addr v4, v5

    invoke-direct {v1, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/AdtsExtractor;-><init>(I)V

    const/4 v4, 0x4

    aput-object v1, v0, v4

    .line 243
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac3Extractor;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac3Extractor;-><init>()V

    const/4 v4, 0x5

    aput-object v1, v0, v4

    .line 244
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->tsMode:I

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->tsFlags:I

    invoke-direct {v1, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/TsExtractor;-><init>(II)V

    const/4 v4, 0x6

    aput-object v1, v0, v4

    .line 245
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/FlvExtractor;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flv/FlvExtractor;-><init>()V

    const/4 v4, 0x7

    aput-object v1, v0, v4

    .line 246
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggExtractor;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/OggExtractor;-><init>()V

    const/16 v4, 0x8

    aput-object v1, v0, v4

    .line 247
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/PsExtractor;-><init>()V

    const/16 v4, 0x9

    aput-object v1, v0, v4

    .line 248
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/wav/WavExtractor;-><init>()V

    const/16 v4, 0xa

    aput-object v1, v0, v4

    .line 249
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/amr/AmrExtractor;

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->amrFlags:I

    .line 252
    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->constantBitrateSeekingEnabled:Z

    if-eqz v5, :cond_2

    .line 253
    goto :goto_2

    .line 254
    :cond_2
    move v3, v2

    :goto_2
    or-int/2addr v3, v4

    invoke-direct {v1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/amr/AmrExtractor;-><init>(I)V

    const/16 v3, 0xb

    aput-object v1, v0, v3

    .line 255
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac4Extractor;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ts/Ac4Extractor;-><init>()V

    const/16 v3, 0xc

    aput-object v1, v0, v3

    .line 256
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->FLAC_EXTENSION_EXTRACTOR_CONSTRUCTOR:Ljava/lang/reflect/Constructor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v3, 0xd

    if-eqz v1, :cond_3

    .line 258
    :try_start_1
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->FLAC_EXTENSION_EXTRACTOR_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;

    aput-object v1, v0, v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 262
    goto :goto_3

    .line 259
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;
    :catch_0
    move-exception v1

    .line 261
    .local v1, "e":Ljava/lang/Exception;
    :try_start_2
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Unexpected error creating FLAC extractor"

    invoke-direct {v2, v3, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 264
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_3
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;

    invoke-direct {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/flac/FlacExtractor;-><init>()V

    aput-object v1, v0, v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 266
    :goto_3
    monitor-exit p0

    return-object v0

    .line 226
    .end local v0    # "extractors":[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/Extractor;
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public declared-synchronized setAdtsExtractorFlags(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;
    .locals 0
    .param p1, "flags"    # I

    monitor-enter p0

    .line 133
    :try_start_0
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->adtsFlags:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 134
    monitor-exit p0

    return-object p0

    .line 132
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;
    .end local p1    # "flags":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized setAmrExtractorFlags(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;
    .locals 0
    .param p1, "flags"    # I

    monitor-enter p0

    .line 145
    :try_start_0
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->amrFlags:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 146
    monitor-exit p0

    return-object p0

    .line 144
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;
    .end local p1    # "flags":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized setConstantBitrateSeekingEnabled(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;
    .locals 0
    .param p1, "constantBitrateSeekingEnabled"    # Z

    monitor-enter p0

    .line 120
    :try_start_0
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->constantBitrateSeekingEnabled:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 121
    monitor-exit p0

    return-object p0

    .line 119
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;
    .end local p1    # "constantBitrateSeekingEnabled":Z
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized setFragmentedMp4ExtractorFlags(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;
    .locals 0
    .param p1, "flags"    # I

    monitor-enter p0

    .line 183
    :try_start_0
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->fragmentedMp4Flags:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 184
    monitor-exit p0

    return-object p0

    .line 182
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;
    .end local p1    # "flags":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized setMatroskaExtractorFlags(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;
    .locals 0
    .param p1, "flags"    # I

    monitor-enter p0

    .line 158
    :try_start_0
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->matroskaFlags:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 159
    monitor-exit p0

    return-object p0

    .line 157
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;
    .end local p1    # "flags":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized setMp3ExtractorFlags(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;
    .locals 0
    .param p1, "flags"    # I

    monitor-enter p0

    .line 195
    :try_start_0
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->mp3Flags:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 196
    monitor-exit p0

    return-object p0

    .line 194
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;
    .end local p1    # "flags":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized setMp4ExtractorFlags(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;
    .locals 0
    .param p1, "flags"    # I

    monitor-enter p0

    .line 170
    :try_start_0
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->mp4Flags:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 171
    monitor-exit p0

    return-object p0

    .line 169
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;
    .end local p1    # "flags":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized setTsExtractorFlags(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;
    .locals 0
    .param p1, "flags"    # I

    monitor-enter p0

    .line 221
    :try_start_0
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->tsFlags:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 222
    monitor-exit p0

    return-object p0

    .line 220
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;
    .end local p1    # "flags":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized setTsExtractorMode(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;
    .locals 0
    .param p1, "mode"    # I

    monitor-enter p0

    .line 207
    :try_start_0
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;->tsMode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 208
    monitor-exit p0

    return-object p0

    .line 206
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;
    .end local p1    # "mode":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
