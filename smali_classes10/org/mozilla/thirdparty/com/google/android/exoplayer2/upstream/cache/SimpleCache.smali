.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;
.super Ljava/lang/Object;
.source "SimpleCache.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;


# static fields
.field private static final SUBDIRECTORY_COUNT:I = 0xa

.field private static final TAG:Ljava/lang/String; = "SimpleCache"

.field private static final UID_FILE_SUFFIX:Ljava/lang/String; = ".uid"

.field private static final lockedCacheDirs:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final cacheDir:Ljava/io/File;

.field private final contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

.field private final evictor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;

.field private final fileIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;

.field private initializationException:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;

.field private final listeners:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;",
            ">;>;"
        }
    .end annotation
.end field

.field private final random:Ljava/util/Random;

.field private released:Z

.field private totalSpace:J

.field private final touchCacheSpans:Z

.field private uid:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 63
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->lockedCacheDirs:Ljava/util/HashSet;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;)V
    .locals 2
    .param p1, "cacheDir"    # Ljava/io/File;
    .param p2, "evictor"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 139
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;-><init>(Ljava/io/File;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;[BZ)V

    .line 140
    return-void
.end method

.method public constructor <init>(Ljava/io/File;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseProvider;)V
    .locals 7
    .param p1, "cacheDir"    # Ljava/io/File;
    .param p2, "evictor"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;
    .param p3, "databaseProvider"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseProvider;

    .line 194
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .end local p1    # "cacheDir":Ljava/io/File;
    .end local p2    # "evictor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;
    .end local p3    # "databaseProvider":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseProvider;
    .local v1, "cacheDir":Ljava/io/File;
    .local v2, "evictor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;
    .local v3, "databaseProvider":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseProvider;
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;-><init>(Ljava/io/File;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseProvider;[BZZ)V

    .line 201
    return-void
.end method

.method public constructor <init>(Ljava/io/File;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseProvider;[BZZ)V
    .locals 6
    .param p1, "cacheDir"    # Ljava/io/File;
    .param p2, "evictor"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;
    .param p3, "databaseProvider"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseProvider;
    .param p4, "legacyIndexSecretKey"    # [B
    .param p5, "legacyIndexEncrypt"    # Z
    .param p6, "preferLegacyIndex"    # Z

    .line 229
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    move-object v2, p1

    move-object v1, p3

    move-object v3, p4

    move v4, p5

    move v5, p6

    .end local p1    # "cacheDir":Ljava/io/File;
    .end local p3    # "databaseProvider":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseProvider;
    .end local p4    # "legacyIndexSecretKey":[B
    .end local p5    # "legacyIndexEncrypt":Z
    .end local p6    # "preferLegacyIndex":Z
    .local v1, "databaseProvider":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseProvider;
    .local v2, "cacheDir":Ljava/io/File;
    .local v3, "legacyIndexSecretKey":[B
    .local v4, "legacyIndexEncrypt":Z
    .local v5, "preferLegacyIndex":Z
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseProvider;Ljava/io/File;[BZZ)V

    .line 238
    if-eqz v1, :cond_0

    if-nez v5, :cond_0

    .line 239
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;

    invoke-direct {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseProvider;)V

    goto :goto_0

    .line 240
    :cond_0
    const/4 p1, 0x0

    .line 229
    :goto_0
    invoke-direct {p0, v2, p2, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;-><init>(Ljava/io/File;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;)V

    .line 241
    return-void
.end method

.method constructor <init>(Ljava/io/File;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;)V
    .locals 3
    .param p1, "cacheDir"    # Ljava/io/File;
    .param p2, "evictor"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;
    .param p3, "contentIndex"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;
    .param p4, "fileIndex"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;

    .line 247
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 248
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->lockFolder(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 252
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->cacheDir:Ljava/io/File;

    .line 253
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->evictor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;

    .line 254
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    .line 255
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->fileIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;

    .line 256
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->listeners:Ljava/util/HashMap;

    .line 257
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->random:Ljava/util/Random;

    .line 258
    invoke-interface {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;->requiresCacheSpanTouches()Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->touchCacheSpans:Z

    .line 259
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->uid:J

    .line 262
    new-instance v0, Landroid/os/ConditionVariable;

    invoke-direct {v0}, Landroid/os/ConditionVariable;-><init>()V

    .line 263
    .local v0, "conditionVariable":Landroid/os/ConditionVariable;
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache$1;

    const-string v2, "SimpleCache.initialize()"

    invoke-direct {v1, p0, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache$1;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;Ljava/lang/String;Landroid/os/ConditionVariable;)V

    .line 272
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache$1;->start()V

    .line 273
    invoke-virtual {v0}, Landroid/os/ConditionVariable;->block()V

    .line 274
    return-void

    .line 249
    .end local v0    # "conditionVariable":Landroid/os/ConditionVariable;
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Another SimpleCache instance uses the folder: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor <init>(Ljava/io/File;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;[B)V
    .locals 1
    .param p1, "cacheDir"    # Ljava/io/File;
    .param p2, "evictor"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;
    .param p3, "secretKey"    # [B
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 156
    if-eqz p3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;-><init>(Ljava/io/File;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;[BZ)V

    .line 157
    return-void
.end method

.method public constructor <init>(Ljava/io/File;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;[BZ)V
    .locals 7
    .param p1, "cacheDir"    # Ljava/io/File;
    .param p2, "evictor"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;
    .param p3, "secretKey"    # [B
    .param p4, "encrypt"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 175
    const/4 v3, 0x0

    const/4 v6, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move v5, p4

    .end local p1    # "cacheDir":Ljava/io/File;
    .end local p2    # "evictor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;
    .end local p3    # "secretKey":[B
    .end local p4    # "encrypt":Z
    .local v1, "cacheDir":Ljava/io/File;
    .local v2, "evictor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;
    .local v4, "secretKey":[B
    .local v5, "encrypt":Z
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;-><init>(Ljava/io/File;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseProvider;[BZZ)V

    .line 182
    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;

    .line 50
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->initialize()V

    return-void
.end method

.method static synthetic access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;

    .line 50
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->evictor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;

    return-object v0
.end method

.method private addSpan(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;)V
    .locals 4
    .param p1, "span"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;

    .line 691
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->getOrAdd(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->addSpan(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;)V

    .line 692
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->totalSpace:J

    iget-wide v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->length:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->totalSpace:J

    .line 693
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->notifySpanAdded(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;)V

    .line 694
    return-void
.end method

.method private static createUid(Ljava/io/File;)J
    .locals 7
    .param p0, "directory"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 789
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v0}, Ljava/security/SecureRandom;->nextLong()J

    move-result-wide v0

    .line 790
    .local v0, "uid":J
    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const-wide/16 v2, 0x0

    goto :goto_0

    :cond_0
    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    .line 792
    .end local v0    # "uid":J
    .local v2, "uid":J
    :goto_0
    const/16 v0, 0x10

    invoke-static {v2, v3, v0}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v0

    .line 793
    .local v0, "hexUid":Ljava/lang/String;
    new-instance v1, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".uid"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 794
    .local v1, "hexUidFile":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 798
    return-wide v2

    .line 796
    :cond_1
    new-instance v4, Ljava/io/IOException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed to create UID file: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4
.end method

.method public static delete(Ljava/io/File;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseProvider;)V
    .locals 7
    .param p0, "cacheDir"    # Ljava/io/File;
    .param p1, "databaseProvider"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseProvider;

    .line 97
    const-string v0, "Failed to delete file metadata: "

    const-string v1, "SimpleCache"

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    .line 98
    return-void

    .line 101
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 102
    .local v2, "files":[Ljava/io/File;
    if-nez v2, :cond_1

    .line 103
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 104
    return-void

    .line 107
    :cond_1
    if-eqz p1, :cond_2

    .line 110
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->loadUid([Ljava/io/File;)J

    move-result-wide v3

    .line 111
    .local v3, "uid":J
    const-wide/16 v5, -0x1

    cmp-long v5, v3, v5

    if-eqz v5, :cond_2

    .line 113
    :try_start_0
    invoke-static {p1, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;->delete(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseProvider;J)V
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseIOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 116
    goto :goto_0

    .line 114
    :catch_0
    move-exception v5

    .line 115
    .local v5, "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseIOException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    .end local v5    # "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseIOException;
    :goto_0
    :try_start_1
    invoke-static {p1, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->delete(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseProvider;J)V
    :try_end_1
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseIOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 121
    goto :goto_1

    .line 119
    :catch_1
    move-exception v5

    .line 120
    .restart local v5    # "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseIOException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    .end local v3    # "uid":J
    .end local v5    # "e":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/database/DatabaseIOException;
    :cond_2
    :goto_1
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->recursiveDelete(Ljava/io/File;)V

    .line 126
    return-void
.end method

.method private getSpan(Ljava/lang/String;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;
    .locals 6
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "position"    # J

    .line 669
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->get(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;

    move-result-object v0

    .line 670
    .local v0, "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    if-nez v0, :cond_0

    .line 671
    invoke-static {p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->createOpenHole(Ljava/lang/String;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;

    move-result-object v1

    return-object v1

    .line 674
    :cond_0
    :goto_0
    invoke-virtual {v0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->getSpan(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;

    move-result-object v1

    .line 675
    .local v1, "span":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;
    iget-boolean v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->isCached:Z

    if-eqz v2, :cond_1

    iget-object v2, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    iget-wide v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->length:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1

    .line 678
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->removeStaleSpans()V

    .line 679
    goto :goto_0

    .line 681
    :cond_1
    return-object v1
.end method

.method private initialize()V
    .locals 6

    .line 518
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->cacheDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const-string v1, "SimpleCache"

    if-nez v0, :cond_0

    .line 519
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->cacheDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_0

    .line 520
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to create cache directory: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->cacheDir:Ljava/io/File;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 521
    .local v0, "message":Ljava/lang/String;
    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 522
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->initializationException:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;

    .line 523
    return-void

    .line 527
    .end local v0    # "message":Ljava/lang/String;
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->cacheDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 528
    .local v0, "files":[Ljava/io/File;
    if-nez v0, :cond_1

    .line 529
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to list cache directory files: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->cacheDir:Ljava/io/File;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 530
    .local v2, "message":Ljava/lang/String;
    invoke-static {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 531
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;

    invoke-direct {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->initializationException:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;

    .line 532
    return-void

    .line 535
    .end local v2    # "message":Ljava/lang/String;
    :cond_1
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->loadUid([Ljava/io/File;)J

    move-result-wide v2

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->uid:J

    .line 536
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->uid:J

    const-wide/16 v4, -0x1

    cmp-long v2, v2, v4

    if-nez v2, :cond_2

    .line 538
    :try_start_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->cacheDir:Ljava/io/File;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->createUid(Ljava/io/File;)J

    move-result-wide v2

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->uid:J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 544
    goto :goto_0

    .line 539
    :catch_0
    move-exception v2

    .line 540
    .local v2, "e":Ljava/io/IOException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to create cache UID: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->cacheDir:Ljava/io/File;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 541
    .local v3, "message":Ljava/lang/String;
    invoke-static {v1, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 542
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;

    invoke-direct {v1, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->initializationException:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;

    .line 543
    return-void

    .line 548
    .end local v2    # "e":Ljava/io/IOException;
    .end local v3    # "message":Ljava/lang/String;
    :cond_2
    :goto_0
    :try_start_1
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    iget-wide v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->uid:J

    invoke-virtual {v2, v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->initialize(J)V

    .line 549
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->fileIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    .line 550
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->fileIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;

    iget-wide v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->uid:J

    invoke-virtual {v2, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;->initialize(J)V

    .line 551
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->fileIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;->getAll()Ljava/util/Map;

    move-result-object v2

    .line 552
    .local v2, "fileMetadata":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadata;>;"
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->cacheDir:Ljava/io/File;

    invoke-direct {p0, v4, v3, v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->loadDirectory(Ljava/io/File;Z[Ljava/io/File;Ljava/util/Map;)V

    .line 553
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->fileIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;->removeAll(Ljava/util/Set;)V

    .line 554
    .end local v2    # "fileMetadata":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadata;>;"
    goto :goto_1

    .line 555
    :cond_3
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->cacheDir:Ljava/io/File;

    const/4 v4, 0x0

    invoke-direct {p0, v2, v3, v0, v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->loadDirectory(Ljava/io/File;Z[Ljava/io/File;Ljava/util/Map;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2

    .line 562
    :goto_1
    nop

    .line 564
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->removeEmpty()V

    .line 566
    :try_start_2
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->store()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 569
    goto :goto_2

    .line 567
    :catch_1
    move-exception v2

    .line 568
    .local v2, "e":Ljava/io/IOException;
    const-string v3, "Storing index file failed"

    invoke-static {v1, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 570
    .end local v2    # "e":Ljava/io/IOException;
    :goto_2
    return-void

    .line 557
    :catch_2
    move-exception v2

    .line 558
    .restart local v2    # "e":Ljava/io/IOException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to initialize cache indices: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->cacheDir:Ljava/io/File;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 559
    .restart local v3    # "message":Ljava/lang/String;
    invoke-static {v1, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 560
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;

    invoke-direct {v1, v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->initializationException:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;

    .line 561
    return-void
.end method

.method public static declared-synchronized isCacheFolderLocked(Ljava/io/File;)Z
    .locals 3
    .param p0, "cacheFolder"    # Ljava/io/File;

    const-class v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;

    monitor-enter v0

    .line 83
    :try_start_0
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->lockedCacheDirs:Ljava/util/HashSet;

    invoke-virtual {p0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    .line 83
    .end local p0    # "cacheFolder":Ljava/io/File;
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private loadDirectory(Ljava/io/File;Z[Ljava/io/File;Ljava/util/Map;)V
    .locals 11
    .param p1, "directory"    # Ljava/io/File;
    .param p2, "isRoot"    # Z
    .param p3, "files"    # [Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Z[",
            "Ljava/io/File;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadata;",
            ">;)V"
        }
    .end annotation

    .line 587
    .local p4, "fileMetadata":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadata;>;"
    if-eqz p3, :cond_8

    array-length v0, p3

    if-nez v0, :cond_0

    goto :goto_3

    .line 596
    :cond_0
    array-length v0, p3

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_7

    aget-object v3, p3, v2

    .line 597
    .local v3, "file":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    .line 598
    .local v9, "fileName":Ljava/lang/String;
    if-eqz p2, :cond_1

    const/16 v4, 0x2e

    invoke-virtual {v9, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_1

    .line 599
    invoke-virtual {v3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    invoke-direct {p0, v3, v1, v4, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->loadDirectory(Ljava/io/File;Z[Ljava/io/File;Ljava/util/Map;)V

    goto :goto_2

    .line 601
    :cond_1
    if-eqz p2, :cond_2

    .line 602
    invoke-static {v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->isIndexFile(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_6

    const-string v4, ".uid"

    invoke-virtual {v9, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 604
    goto :goto_2

    .line 606
    :cond_2
    const-wide/16 v4, -0x1

    .line 607
    .local v4, "length":J
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 608
    .local v6, "lastTouchTimestamp":J
    if-eqz p4, :cond_3

    invoke-interface {p4, v9}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadata;

    goto :goto_1

    :cond_3
    const/4 v8, 0x0

    :goto_1
    move-object v10, v8

    .line 609
    .local v10, "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadata;
    if-eqz v10, :cond_4

    .line 610
    iget-wide v4, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadata;->length:J

    .line 611
    iget-wide v6, v10, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadata;->lastTouchTimestamp:J

    .line 613
    :cond_4
    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    .line 614
    invoke-static/range {v3 .. v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->createCacheEntry(Ljava/io/File;JJLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;

    move-result-object v8

    .line 615
    .local v8, "span":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;
    if-eqz v8, :cond_5

    .line 616
    invoke-direct {p0, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->addSpan(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;)V

    goto :goto_2

    .line 618
    :cond_5
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 596
    .end local v3    # "file":Ljava/io/File;
    .end local v4    # "length":J
    .end local v6    # "lastTouchTimestamp":J
    .end local v8    # "span":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;
    .end local v9    # "fileName":Ljava/lang/String;
    .end local v10    # "metadata":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadata;
    :cond_6
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 622
    :cond_7
    return-void

    .line 589
    :cond_8
    :goto_3
    if-nez p2, :cond_9

    .line 592
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 594
    :cond_9
    return-void
.end method

.method private static loadUid([Ljava/io/File;)J
    .locals 7
    .param p0, "files"    # [Ljava/io/File;

    .line 771
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    .line 772
    .local v2, "file":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    .line 773
    .local v3, "fileName":Ljava/lang/String;
    const-string v4, ".uid"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 775
    :try_start_0
    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->parseUid(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    .line 776
    :catch_0
    move-exception v4

    .line 778
    .local v4, "e":Ljava/lang/NumberFormatException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Malformed UID file: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "SimpleCache"

    invoke-static {v6, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 779
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 771
    .end local v2    # "file":Ljava/io/File;
    .end local v3    # "fileName":Ljava/lang/String;
    .end local v4    # "e":Ljava/lang/NumberFormatException;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 783
    :cond_1
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method private static declared-synchronized lockFolder(Ljava/io/File;)Z
    .locals 3
    .param p0, "cacheDir"    # Ljava/io/File;

    const-class v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;

    monitor-enter v0

    .line 806
    :try_start_0
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->lockedCacheDirs:Ljava/util/HashSet;

    invoke-virtual {p0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    .line 806
    .end local p0    # "cacheDir":Ljava/io/File;
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private notifySpanAdded(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;)V
    .locals 3
    .param p1, "span"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;

    .line 745
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->listeners:Ljava/util/HashMap;

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 746
    .local v0, "keyListeners":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;>;"
    if-eqz v0, :cond_0

    .line 747
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_0
    if-ltz v1, :cond_0

    .line 748
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;

    invoke-interface {v2, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;->onSpanAdded(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V

    .line 747
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 751
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->evictor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;

    invoke-interface {v1, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;->onSpanAdded(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V

    .line 752
    return-void
.end method

.method private notifySpanRemoved(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V
    .locals 3
    .param p1, "span"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    .line 735
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->listeners:Ljava/util/HashMap;

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 736
    .local v0, "keyListeners":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;>;"
    if-eqz v0, :cond_0

    .line 737
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_0
    if-ltz v1, :cond_0

    .line 738
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;

    invoke-interface {v2, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;->onSpanRemoved(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V

    .line 737
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 741
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->evictor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;

    invoke-interface {v1, p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;->onSpanRemoved(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V

    .line 742
    return-void
.end method

.method private notifySpanTouched(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V
    .locals 3
    .param p1, "oldSpan"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;
    .param p2, "newSpan"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    .line 755
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->listeners:Ljava/util/HashMap;

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 756
    .local v0, "keyListeners":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;>;"
    if-eqz v0, :cond_0

    .line 757
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_0
    if-ltz v1, :cond_0

    .line 758
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;

    invoke-interface {v2, p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;->onSpanTouched(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V

    .line 757
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 761
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->evictor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;

    invoke-interface {v1, p0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;->onSpanTouched(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V

    .line 762
    return-void
.end method

.method private static parseUid(Ljava/lang/String;)J
    .locals 2
    .param p0, "fileName"    # Ljava/lang/String;

    .line 802
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x10

    invoke-static {v0, v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v0

    return-wide v0
.end method

.method private removeSpanInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V
    .locals 5
    .param p1, "span"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    .line 697
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->get(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;

    move-result-object v0

    .line 698
    .local v0, "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    if-eqz v0, :cond_2

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->removeSpan(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 701
    :cond_0
    iget-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->totalSpace:J

    iget-wide v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->length:J

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->totalSpace:J

    .line 702
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->fileIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;

    if-eqz v1, :cond_1

    .line 703
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    .line 705
    .local v1, "fileName":Ljava/lang/String;
    :try_start_0
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->fileIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;

    invoke-virtual {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;->remove(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 710
    goto :goto_0

    .line 706
    :catch_0
    move-exception v2

    .line 709
    .local v2, "e":Ljava/io/IOException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to remove file index entry for: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SimpleCache"

    invoke-static {v4, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 712
    .end local v1    # "fileName":Ljava/lang/String;
    .end local v2    # "e":Ljava/io/IOException;
    :cond_1
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->maybeRemove(Ljava/lang/String;)V

    .line 713
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->notifySpanRemoved(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V

    .line 714
    return-void

    .line 699
    :cond_2
    :goto_1
    return-void
.end method

.method private removeStaleSpans()V
    .locals 9

    .line 721
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 722
    .local v0, "spansToBeRemoved":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;>;"
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->getAll()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;

    .line 723
    .local v2, "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->getSpans()Ljava/util/TreeSet;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    .line 724
    .local v4, "span":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    iget-object v5, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->file:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v5

    iget-wide v7, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->length:J

    cmp-long v5, v5, v7

    if-eqz v5, :cond_0

    .line 725
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 727
    .end local v4    # "span":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    :cond_0
    goto :goto_1

    .line 728
    .end local v2    # "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    :cond_1
    goto :goto_0

    .line 729
    :cond_2
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 730
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    invoke-direct {p0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->removeSpanInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V

    .line 729
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 732
    .end local v1    # "i":I
    :cond_3
    return-void
.end method

.method private touchSpan(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;
    .locals 9
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "span"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;

    .line 633
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->touchCacheSpans:Z

    if-nez v0, :cond_0

    .line 634
    return-object p2

    .line 636
    :cond_0
    iget-object v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->file:Ljava/io/File;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    .line 637
    .local v2, "fileName":Ljava/lang/String;
    iget-wide v3, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->length:J

    .line 638
    .local v3, "length":J
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 639
    .local v5, "lastTouchTimestamp":J
    const/4 v7, 0x0

    .line 640
    .local v7, "updateFile":Z
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->fileIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;

    if-eqz v0, :cond_1

    .line 642
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->fileIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;->set(Ljava/lang/String;JJ)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 643
    :catch_0
    move-exception v0

    .line 644
    .local v0, "e":Ljava/io/IOException;
    const-string v1, "SimpleCache"

    const-string v8, "Failed to update index with new touch timestamp."

    invoke-static {v1, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 645
    .end local v0    # "e":Ljava/io/IOException;
    :goto_0
    goto :goto_1

    .line 649
    :cond_1
    const/4 v7, 0x1

    .line 651
    :goto_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    .line 652
    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->get(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;

    move-result-object v0

    invoke-virtual {v0, p2, v5, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->setLastTouchTimestamp(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;JZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;

    move-result-object v0

    .line 653
    .local v0, "newSpan":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;
    invoke-direct {p0, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->notifySpanTouched(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V

    .line 654
    return-object v0
.end method

.method private static declared-synchronized unlockFolder(Ljava/io/File;)V
    .locals 3
    .param p0, "cacheDir"    # Ljava/io/File;

    const-class v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;

    monitor-enter v0

    .line 810
    :try_start_0
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->lockedCacheDirs:Ljava/util/HashSet;

    invoke-virtual {p0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 811
    monitor-exit v0

    return-void

    .line 809
    .end local p0    # "cacheDir":Ljava/io/File;
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method


# virtual methods
.method public declared-synchronized addListener(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;)Ljava/util/NavigableSet;
    .locals 2
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;",
            ")",
            "Ljava/util/NavigableSet<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 311
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->released:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 312
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->listeners:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 313
    .local v0, "listenersForKey":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;>;"
    if-nez v0, :cond_1

    .line 314
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object v0, v1

    .line 315
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->listeners:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 317
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;
    :cond_1
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 318
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->getCachedSpans(Ljava/lang/String;)Ljava/util/NavigableSet;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v1

    .line 310
    .end local v0    # "listenersForKey":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;>;"
    .end local p1    # "key":Ljava/lang/String;
    .end local p2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized applyContentMetadataMutations(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;)V
    .locals 2
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "mutations"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;
        }
    .end annotation

    monitor-enter p0

    .line 499
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->released:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 500
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->checkInitialization()V

    .line 502
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->applyContentMetadataMutations(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 504
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->store()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 507
    nop

    .line 508
    monitor-exit p0

    return-void

    .line 505
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;
    :catch_0
    move-exception v0

    .line 506
    .local v0, "e":Ljava/io/IOException;
    :try_start_2
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;

    invoke-direct {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 498
    .end local v0    # "e":Ljava/io/IOException;
    .end local p1    # "key":Ljava/lang/String;
    .end local p2    # "mutations":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadataMutations;
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public declared-synchronized checkInitialization()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;
        }
    .end annotation

    monitor-enter p0

    .line 282
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->initializationException:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 285
    monitor-exit p0

    return-void

    .line 283
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->initializationException:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;

    throw v0

    .line 281
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized commitFile(Ljava/io/File;J)V
    .locals 17
    .param p1, "file"    # Ljava/io/File;
    .param p2, "length"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-wide/from16 v2, p2

    monitor-enter p0

    .line 428
    :try_start_0
    iget-boolean v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->released:Z

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v0, :cond_0

    move v0, v4

    goto :goto_0

    :cond_0
    move v0, v5

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 429
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_1

    .line 430
    monitor-exit p0

    return-void

    .line 432
    :cond_1
    const-wide/16 v6, 0x0

    cmp-long v0, v2, v6

    if-nez v0, :cond_2

    .line 433
    :try_start_1
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 434
    monitor-exit p0

    return-void

    .line 437
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;
    :cond_2
    :try_start_2
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    .line 438
    move-object/from16 v6, p1

    invoke-static {v6, v2, v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->createCacheEntry(Ljava/io/File;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;

    move-object v7, v0

    .line 439
    .local v7, "span":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    iget-object v8, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->key:Ljava/lang/String;

    invoke-virtual {v0, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->get(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;

    move-object v8, v0

    .line 440
    .local v8, "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    invoke-virtual {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->isLocked()Z

    move-result v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 443
    invoke-virtual {v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->getMetadata()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/DefaultContentMetadata;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadata;->getContentLength(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadata;)J

    move-result-wide v9

    .line 444
    .local v9, "contentLength":J
    const-wide/16 v11, -0x1

    cmp-long v0, v9, v11

    if-eqz v0, :cond_4

    .line 445
    iget-wide v11, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->position:J

    iget-wide v13, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->length:J

    add-long/2addr v11, v13

    cmp-long v0, v11, v9

    if-gtz v0, :cond_3

    goto :goto_1

    :cond_3
    move v4, v5

    :goto_1
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 448
    :cond_4
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->fileIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;

    if-eqz v0, :cond_5

    .line 449
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v12, v0

    .line 451
    .local v12, "fileName":Ljava/lang/String;
    :try_start_3
    iget-object v11, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->fileIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;

    iget-wide v13, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->length:J

    iget-wide v4, v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->lastTouchTimestamp:J

    move-wide v15, v4

    invoke-virtual/range {v11 .. v16}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheFileMetadataIndex;->set(Ljava/lang/String;JJ)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 454
    goto :goto_2

    .line 452
    :catch_0
    move-exception v0

    .line 453
    .local v0, "e":Ljava/io/IOException;
    :try_start_4
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;

    invoke-direct {v4, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;-><init>(Ljava/lang/Throwable;)V

    throw v4

    .line 456
    .end local v0    # "e":Ljava/io/IOException;
    .end local v12    # "fileName":Ljava/lang/String;
    :cond_5
    :goto_2
    invoke-direct {v1, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->addSpan(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 458
    :try_start_5
    iget-object v0, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->store()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 461
    nop

    .line 462
    :try_start_6
    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 463
    monitor-exit p0

    return-void

    .line 459
    :catch_1
    move-exception v0

    .line 460
    .restart local v0    # "e":Ljava/io/IOException;
    :try_start_7
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;

    invoke-direct {v4, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;-><init>(Ljava/lang/Throwable;)V

    throw v4

    .line 427
    .end local v0    # "e":Ljava/io/IOException;
    .end local v7    # "span":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;
    .end local v8    # "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    .end local v9    # "contentLength":J
    .end local p1    # "file":Ljava/io/File;
    .end local p2    # "length":J
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    throw v0
.end method

.method public declared-synchronized getCacheSpace()J
    .locals 2

    monitor-enter p0

    .line 353
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->released:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 354
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->totalSpace:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    .line 352
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized getCachedLength(Ljava/lang/String;JJ)J
    .locals 3
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "position"    # J
    .param p4, "length"    # J

    monitor-enter p0

    .line 491
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->released:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 492
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->get(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;

    move-result-object v0

    .line 493
    .local v0, "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    if-eqz v0, :cond_1

    invoke-virtual {v0, p2, p3, p4, p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->getCachedBytesLength(JJ)J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;
    :cond_1
    neg-long v1, p4

    :goto_1
    monitor-exit p0

    return-wide v1

    .line 490
    .end local v0    # "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    .end local p1    # "key":Ljava/lang/String;
    .end local p2    # "position":J
    .end local p4    # "length":J
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized getCachedSpans(Ljava/lang/String;)Ljava/util/NavigableSet;
    .locals 3
    .param p1, "key"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/NavigableSet<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 338
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->released:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 339
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->get(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;

    move-result-object v0

    .line 340
    .local v0, "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 342
    :cond_1
    new-instance v1, Ljava/util/TreeSet;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->getSpans()Ljava/util/TreeSet;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/TreeSet;-><init>(Ljava/util/Collection;)V

    goto :goto_2

    .line 341
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;
    :cond_2
    :goto_1
    new-instance v1, Ljava/util/TreeSet;

    invoke-direct {v1}, Ljava/util/TreeSet;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 340
    :goto_2
    monitor-exit p0

    return-object v1

    .line 337
    .end local v0    # "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    .end local p1    # "key":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized getContentMetadata(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadata;
    .locals 1
    .param p1, "key"    # Ljava/lang/String;

    monitor-enter p0

    .line 512
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->released:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 513
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->getContentMetadata(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/ContentMetadata;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 511
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;
    .end local p1    # "key":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized getKeys()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 347
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->released:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 348
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->getKeys()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 346
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized getUid()J
    .locals 2

    monitor-enter p0

    .line 289
    :try_start_0
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->uid:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    .line 289
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized isCached(Ljava/lang/String;JJ)Z
    .locals 5
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "position"    # J
    .param p4, "length"    # J

    monitor-enter p0

    .line 484
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->released:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 485
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->get(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;

    move-result-object v0

    .line 486
    .local v0, "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    if-eqz v0, :cond_1

    invoke-virtual {v0, p2, p3, p4, p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->getCachedBytesLength(JJ)J

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v3, v3, p4

    if-ltz v3, :cond_1

    goto :goto_1

    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;
    :cond_1
    move v1, v2

    :goto_1
    monitor-exit p0

    return v1

    .line 483
    .end local v0    # "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    .end local p1    # "key":Ljava/lang/String;
    .end local p2    # "position":J
    .end local p4    # "length":J
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized release()V
    .locals 4

    monitor-enter p0

    .line 294
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->released:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_0

    .line 295
    monitor-exit p0

    return-void

    .line 297
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->listeners:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 298
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->removeStaleSpans()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 300
    const/4 v0, 0x1

    :try_start_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->store()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 304
    :try_start_3
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->cacheDir:Ljava/io/File;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->unlockFolder(Ljava/io/File;)V

    .line 305
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->released:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 306
    goto :goto_0

    .line 304
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;
    :catchall_0
    move-exception v1

    goto :goto_1

    .line 301
    :catch_0
    move-exception v1

    .line 302
    .local v1, "e":Ljava/io/IOException;
    :try_start_4
    const-string v2, "SimpleCache"

    const-string v3, "Storing index file failed"

    invoke-static {v2, v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 304
    .end local v1    # "e":Ljava/io/IOException;
    :try_start_5
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->cacheDir:Ljava/io/File;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->unlockFolder(Ljava/io/File;)V

    .line 305
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->released:Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 306
    nop

    .line 307
    :goto_0
    monitor-exit p0

    return-void

    .line 304
    :goto_1
    :try_start_6
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->cacheDir:Ljava/io/File;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->unlockFolder(Ljava/io/File;)V

    .line 305
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->released:Z

    .line 306
    throw v1

    .line 293
    :catchall_1
    move-exception v0

    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw v0
.end method

.method public declared-synchronized releaseHoleSpan(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V
    .locals 3
    .param p1, "holeSpan"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    monitor-enter p0

    .line 467
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->released:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 468
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;->key:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->get(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;

    move-result-object v0

    .line 469
    .local v0, "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 470
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->isLocked()Z

    move-result v2

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 471
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->setLocked(Z)V

    .line 472
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    iget-object v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->maybeRemove(Ljava/lang/String;)V

    .line 473
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 474
    monitor-exit p0

    return-void

    .line 466
    .end local v0    # "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;
    .end local p1    # "holeSpan":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized removeListener(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;)V
    .locals 2
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;

    monitor-enter p0

    .line 323
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->released:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 324
    monitor-exit p0

    return-void

    .line 326
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->listeners:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 327
    .local v0, "listenersForKey":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;>;"
    if-eqz v0, :cond_1

    .line 328
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 329
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 330
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->listeners:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 333
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;
    :cond_1
    monitor-exit p0

    return-void

    .line 322
    .end local v0    # "listenersForKey":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;>;"
    .end local p1    # "key":Ljava/lang/String;
    .end local p2    # "listener":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$Listener;
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public declared-synchronized removeSpan(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V
    .locals 1
    .param p1, "span"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    monitor-enter p0

    .line 478
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->released:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 479
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->removeSpanInternal(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 480
    monitor-exit p0

    return-void

    .line 477
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;
    .end local p1    # "span":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized startFile(Ljava/lang/String;JJ)Ljava/io/File;
    .locals 10
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "position"    # J
    .param p4, "length"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;
        }
    .end annotation

    monitor-enter p0

    .line 405
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->released:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 406
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->checkInitialization()V

    .line 408
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->get(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;

    move-result-object v0

    .line 409
    .local v0, "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 410
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->isLocked()Z

    move-result v1

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 411
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->cacheDir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    .line 413
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->cacheDir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 414
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->removeStaleSpans()V

    .line 416
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;
    :cond_1
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->evictor:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-wide v6, p4

    .end local p1    # "key":Ljava/lang/String;
    .end local p2    # "position":J
    .end local p4    # "length":J
    .local v3, "key":Ljava/lang/String;
    .local v4, "position":J
    .local v6, "length":J
    .restart local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;
    invoke-interface/range {v1 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheEvictor;->onStartFile(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache;Ljava/lang/String;JJ)V

    move-wide p1, v6

    .line 418
    .end local v6    # "length":J
    .local p1, "length":J
    new-instance p3, Ljava/io/File;

    iget-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->cacheDir:Ljava/io/File;

    iget-object p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->random:Ljava/util/Random;

    const/16 v1, 0xa

    invoke-virtual {p5, v1}, Ljava/util/Random;->nextInt(I)I

    move-result p5

    invoke-static {p5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p5

    invoke-direct {p3, p4, p5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 419
    .local p3, "fileDir":Ljava/io/File;
    invoke-virtual {p3}, Ljava/io/File;->exists()Z

    move-result p4

    if-nez p4, :cond_2

    .line 420
    invoke-virtual {p3}, Ljava/io/File;->mkdir()Z

    .line 422
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 423
    .local v8, "lastTouchTimestamp":J
    move-wide v6, v4

    .end local v4    # "position":J
    .local v6, "position":J
    iget v5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->id:I

    move-object v4, p3

    .end local p3    # "fileDir":Ljava/io/File;
    .local v4, "fileDir":Ljava/io/File;
    invoke-static/range {v4 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->getCacheFile(Ljava/io/File;IJJ)Ljava/io/File;

    move-result-object p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object p4, v4

    move-wide v4, v6

    .end local v6    # "position":J
    .local v4, "position":J
    .local p4, "fileDir":Ljava/io/File;
    monitor-exit p0

    return-object p3

    .line 404
    .end local v0    # "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    .end local v3    # "key":Ljava/lang/String;
    .end local v4    # "position":J
    .end local v8    # "lastTouchTimestamp":J
    .end local p1    # "length":J
    .end local p4    # "fileDir":Ljava/io/File;
    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized startReadWrite(Ljava/lang/String;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "position"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;
        }
    .end annotation

    monitor-enter p0

    .line 360
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->released:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 361
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->checkInitialization()V

    .line 364
    :goto_1
    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->startReadWriteNonBlocking(Ljava/lang/String;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 365
    .local v0, "span":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    if-eqz v0, :cond_1

    .line 366
    monitor-exit p0

    return-object v0

    .line 373
    :cond_1
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V

    .line 375
    .end local v0    # "span":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    goto :goto_1

    .line 359
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;
    .end local p1    # "key":Ljava/lang/String;
    .end local p2    # "position":J
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized startReadWriteNonBlocking(Ljava/lang/String;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CacheSpan;
    .locals 4
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "position"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/Cache$CacheException;
        }
    .end annotation

    monitor-enter p0

    .line 382
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->released:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 383
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->checkInitialization()V

    .line 385
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->getSpan(Ljava/lang/String;J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;

    move-result-object v0

    .line 387
    .local v0, "span":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;
    iget-boolean v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;->isCached:Z

    if-eqz v2, :cond_1

    .line 389
    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->touchSpan(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v1

    .line 392
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;
    :cond_1
    :try_start_1
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCache;->contentIndex:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;

    invoke-virtual {v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContentIndex;->getOrAdd(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;

    move-result-object v2

    .line 393
    .local v2, "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->isLocked()Z

    move-result v3

    if-nez v3, :cond_2

    .line 395
    invoke-virtual {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;->setLocked(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 396
    monitor-exit p0

    return-object v0

    .line 400
    :cond_2
    monitor-exit p0

    const/4 v1, 0x0

    return-object v1

    .line 381
    .end local v0    # "span":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/SimpleCacheSpan;
    .end local v2    # "cachedContent":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/cache/CachedContent;
    .end local p1    # "key":Ljava/lang/String;
    .end local p2    # "position":J
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method
