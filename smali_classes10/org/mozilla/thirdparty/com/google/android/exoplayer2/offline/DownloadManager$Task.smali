.class Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;
.super Ljava/lang/Thread;
.source "DownloadManager.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader$ProgressListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Task"
.end annotation


# instance fields
.field private contentLength:J

.field private final downloadProgress:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;

.field private final downloader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;

.field private finalError:Ljava/lang/Throwable;

.field private volatile internalHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

.field private volatile isCanceled:Z

.field private final isRemove:Z

.field private final minRetryCount:I

.field private final request:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;


# direct methods
.method private constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;ZILorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;)V
    .locals 2
    .param p1, "request"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    .param p2, "downloader"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;
    .param p3, "downloadProgress"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;
    .param p4, "isRemove"    # Z
    .param p5, "minRetryCount"    # I
    .param p6, "internalHandler"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

    .line 1252
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 1253
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->request:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    .line 1254
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->downloader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;

    .line 1255
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->downloadProgress:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;

    .line 1256
    iput-boolean p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->isRemove:Z

    .line 1257
    iput p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->minRetryCount:I

    .line 1258
    iput-object p6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->internalHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

    .line 1259
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->contentLength:J

    .line 1260
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;ZILorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$1;)V
    .locals 0
    .param p1, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    .param p2, "x1"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;
    .param p3, "x2"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;
    .param p4, "x3"    # Z
    .param p5, "x4"    # I
    .param p6, "x5"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;
    .param p7, "x6"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$1;

    .line 1232
    invoke-direct/range {p0 .. p6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;ZILorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;)V

    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)Z
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;

    .line 1232
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->isRemove:Z

    return v0
.end method

.method static synthetic access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;

    .line 1232
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->request:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadRequest;

    return-object v0
.end method

.method static synthetic access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)J
    .locals 2
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;

    .line 1232
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->contentLength:J

    return-wide v0
.end method

.method static synthetic access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)Z
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;

    .line 1232
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->isCanceled:Z

    return v0
.end method

.method static synthetic access$500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;)Ljava/lang/Throwable;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;

    .line 1232
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->finalError:Ljava/lang/Throwable;

    return-object v0
.end method

.method private static getRetryDelayMillis(I)I
    .locals 2
    .param p0, "errorCount"    # I

    .line 1330
    add-int/lit8 v0, p0, -0x1

    mul-int/lit16 v0, v0, 0x3e8

    const/16 v1, 0x1388

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method


# virtual methods
.method public cancel(Z)V
    .locals 1
    .param p1, "released"    # Z

    .line 1264
    if-eqz p1, :cond_0

    .line 1269
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->internalHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

    .line 1271
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->isCanceled:Z

    if-nez v0, :cond_1

    .line 1272
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->isCanceled:Z

    .line 1273
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->downloader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;->cancel()V

    .line 1274
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->interrupt()V

    .line 1276
    :cond_1
    return-void
.end method

.method public onProgress(JJF)V
    .locals 2
    .param p1, "contentLength"    # J
    .param p3, "bytesDownloaded"    # J
    .param p5, "percentDownloaded"    # F

    .line 1318
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->downloadProgress:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;

    iput-wide p3, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;->bytesDownloaded:J

    .line 1319
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->downloadProgress:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;

    iput p5, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;->percentDownloaded:F

    .line 1320
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->contentLength:J

    cmp-long v0, p1, v0

    if-eqz v0, :cond_0

    .line 1321
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->contentLength:J

    .line 1322
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->internalHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

    .line 1323
    .local v0, "internalHandler":Landroid/os/Handler;
    if-eqz v0, :cond_0

    .line 1324
    const/16 v1, 0xa

    invoke-virtual {v0, v1, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 1327
    .end local v0    # "internalHandler":Landroid/os/Handler;
    :cond_0
    return-void
.end method

.method public run()V
    .locals 8

    .line 1283
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->isRemove:Z

    if-eqz v0, :cond_0

    .line 1284
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->downloader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;->remove()V

    goto :goto_2

    .line 1286
    :cond_0
    const/4 v0, 0x0

    .line 1287
    .local v0, "errorCount":I
    const-wide/16 v1, -0x1

    .line 1288
    .local v1, "errorPosition":J
    :goto_0
    iget-boolean v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->isCanceled:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_4

    .line 1290
    :try_start_1
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->downloader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;

    invoke-interface {v3, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader;->download(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Downloader$ProgressListener;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1291
    goto :goto_2

    .line 1292
    :catch_0
    move-exception v3

    .line 1293
    .local v3, "e":Ljava/io/IOException;
    :try_start_2
    iget-boolean v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->isCanceled:Z

    if-nez v4, :cond_3

    .line 1294
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->downloadProgress:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;

    iget-wide v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadProgress;->bytesDownloaded:J

    .line 1295
    .local v4, "bytesDownloaded":J
    cmp-long v6, v4, v1

    if-eqz v6, :cond_1

    .line 1296
    move-wide v1, v4

    .line 1297
    const/4 v0, 0x0

    .line 1299
    :cond_1
    add-int/lit8 v0, v0, 0x1

    iget v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->minRetryCount:I

    if-gt v0, v6, :cond_2

    .line 1302
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->getRetryDelayMillis(I)I

    move-result v6

    int-to-long v6, v6

    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_1

    .line 1300
    :cond_2
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1304
    .end local v3    # "e":Ljava/io/IOException;
    .end local v4    # "bytesDownloaded":J
    :cond_3
    :goto_1
    goto :goto_0

    .line 1309
    .end local v0    # "errorCount":I
    .end local v1    # "errorPosition":J
    :cond_4
    :goto_2
    goto :goto_3

    .line 1307
    :catchall_0
    move-exception v0

    .line 1308
    .local v0, "e":Ljava/lang/Throwable;
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->finalError:Ljava/lang/Throwable;

    .line 1310
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_3
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$Task;->internalHandler:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadManager$InternalHandler;

    .line 1311
    .local v0, "internalHandler":Landroid/os/Handler;
    if-eqz v0, :cond_5

    .line 1312
    const/16 v1, 0x9

    invoke-virtual {v0, v1, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 1314
    :cond_5
    return-void
.end method
