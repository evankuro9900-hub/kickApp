.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DefaultDownloaderFactory;
.super Ljava/lang/Object;
.source "DefaultDownloaderFactory.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderFactory;


# static fields
.field private static final DASH_DOWNLOADER_CONSTRUCTOR:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;",
            ">;"
        }
    .end annotation
.end field

.field private static final HLS_DOWNLOADER_CONSTRUCTOR:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;",
            ">;"
        }
    .end annotation
.end field

.field private static final SS_DOWNLOADER_CONSTRUCTOR:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final downloaderConstructorHelper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 35
    const/4 v0, 0x0

    .line 38
    .local v0, "dashDownloaderConstructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;>;"
    :try_start_0
    const-string v1, "com.google.android.exoplayer2.source.dash.offline.DashDownloader"

    .line 40
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 39
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DefaultDownloaderFactory;->getDownloaderConstructor(Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    .line 44
    goto :goto_0

    .line 42
    :catch_0
    move-exception v1

    .line 45
    :goto_0
    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DefaultDownloaderFactory;->DASH_DOWNLOADER_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    .line 46
    const/4 v1, 0x0

    .line 49
    .local v1, "hlsDownloaderConstructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;>;"
    :try_start_1
    const-string v2, "com.google.android.exoplayer2.source.hls.offline.HlsDownloader"

    .line 51
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 50
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DefaultDownloaderFactory;->getDownloaderConstructor(Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v1, v2

    .line 55
    goto :goto_1

    .line 53
    :catch_1
    move-exception v2

    .line 56
    :goto_1
    sput-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DefaultDownloaderFactory;->HLS_DOWNLOADER_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    .line 57
    const/4 v2, 0x0

    .line 60
    .local v2, "ssDownloaderConstructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;>;"
    :try_start_2
    const-string v3, "com.google.android.exoplayer2.source.smoothstreaming.offline.SsDownloader"

    .line 62
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 61
    invoke-static {v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DefaultDownloaderFactory;->getDownloaderConstructor(Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3
    :try_end_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_2

    move-object v2, v3

    .line 67
    goto :goto_2

    .line 65
    :catch_2
    move-exception v3

    .line 68
    :goto_2
    sput-object v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DefaultDownloaderFactory;->SS_DOWNLOADER_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    .line 69
    .end local v0    # "dashDownloaderConstructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;>;"
    .end local v1    # "hlsDownloaderConstructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;>;"
    .end local v2    # "ssDownloaderConstructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;>;"
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;)V
    .locals 0
    .param p1, "downloaderConstructorHelper"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DefaultDownloaderFactory;->downloaderConstructorHelper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;

    .line 76
    return-void
.end method

.method private createDownloader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;Ljava/lang/reflect/Constructor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;
    .locals 4
    .param p1, "request"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;",
            "Ljava/lang/reflect/Constructor<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;",
            ">;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;"
        }
    .end annotation

    .line 97
    .local p2, "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<+Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;>;"
    if-eqz p2, :cond_0

    .line 101
    :try_start_0
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->uri:Landroid/net/Uri;

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->streamKeys:Ljava/util/List;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DefaultDownloaderFactory;->downloaderConstructorHelper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 102
    :catch_0
    move-exception v0

    .line 103
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to instantiate downloader for: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->type:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 98
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Module missing for: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->type:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static getDownloaderConstructor(Ljava/lang/Class;)Ljava/lang/reflect/Constructor;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Constructor<",
            "+",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;",
            ">;"
        }
    .end annotation

    .line 110
    .local p0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_0
    const-class v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;

    .line 111
    invoke-virtual {p0, v0}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Landroid/net/Uri;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-class v2, Ljava/util/List;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const-class v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;

    const/4 v3, 0x2

    aput-object v2, v1, v3

    .line 112
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    .line 110
    return-object v0

    .line 113
    :catch_0
    move-exception v0

    .line 115
    .local v0, "e":Ljava/lang/NoSuchMethodException;
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Downloader constructor missing"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method public createDownloader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;
    .locals 4
    .param p1, "request"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    .line 80
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->type:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v1, "progressive"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_1
    const-string v1, "dash"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_2
    const-string v1, "hls"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_3
    const-string/jumbo v1, "ss"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 91
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->type:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 89
    :pswitch_0
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DefaultDownloaderFactory;->SS_DOWNLOADER_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DefaultDownloaderFactory;->createDownloader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;Ljava/lang/reflect/Constructor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;

    move-result-object v0

    return-object v0

    .line 87
    :pswitch_1
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DefaultDownloaderFactory;->HLS_DOWNLOADER_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DefaultDownloaderFactory;->createDownloader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;Ljava/lang/reflect/Constructor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;

    move-result-object v0

    return-object v0

    .line 85
    :pswitch_2
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DefaultDownloaderFactory;->DASH_DOWNLOADER_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DefaultDownloaderFactory;->createDownloader(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;Ljava/lang/reflect/Constructor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;

    move-result-object v0

    return-object v0

    .line 82
    :pswitch_3
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->uri:Landroid/net/Uri;

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;->customCacheKey:Ljava/lang/String;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DefaultDownloaderFactory;->downloaderConstructorHelper:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;

    invoke-direct {v0, v1, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/ProgressiveDownloader;-><init>(Landroid/net/Uri;Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloaderConstructorHelper;)V

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0xe60 -> :sswitch_3
        0x193ef -> :sswitch_2
        0x2eef92 -> :sswitch_1
        0x43720b8b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
