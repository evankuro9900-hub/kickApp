.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;
.super Ljava/lang/Object;
.source "DefaultDataSource.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;


# static fields
.field private static final SCHEME_ASSET:Ljava/lang/String; = "asset"

.field private static final SCHEME_CONTENT:Ljava/lang/String; = "content"

.field private static final SCHEME_RAW:Ljava/lang/String; = "rawresource"

.field private static final SCHEME_RTMP:Ljava/lang/String; = "rtmp"

.field private static final SCHEME_UDP:Ljava/lang/String; = "udp"

.field private static final TAG:Ljava/lang/String; = "DefaultDataSource"


# instance fields
.field private assetDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

.field private final baseDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

.field private contentDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

.field private final context:Landroid/content/Context;

.field private dataSchemeDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

.field private dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

.field private fileDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

.field private rawResourceDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

.field private rtmpDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

.field private final transferListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;",
            ">;"
        }
    .end annotation
.end field

.field private udpDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;IIZ)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "userAgent"    # Ljava/lang/String;
    .param p3, "connectTimeoutMillis"    # I
    .param p4, "readTimeoutMillis"    # I
    .param p5, "allowCrossProtocolRedirects"    # Z

    .line 112
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultHttpDataSource;

    const/4 v5, 0x0

    move-object v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    .end local p2    # "userAgent":Ljava/lang/String;
    .end local p3    # "connectTimeoutMillis":I
    .end local p4    # "readTimeoutMillis":I
    .end local p5    # "allowCrossProtocolRedirects":Z
    .local v1, "userAgent":Ljava/lang/String;
    .local v2, "connectTimeoutMillis":I
    .local v3, "readTimeoutMillis":I
    .local v4, "allowCrossProtocolRedirects":Z
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultHttpDataSource;-><init>(Ljava/lang/String;IIZLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$RequestProperties;)V

    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    .line 120
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "userAgent"    # Ljava/lang/String;
    .param p3, "allowCrossProtocolRedirects"    # Z

    .line 86
    const/16 v3, 0x1f40

    const/16 v4, 0x1f40

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v5, p3

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "userAgent":Ljava/lang/String;
    .end local p3    # "allowCrossProtocolRedirects":Z
    .local v1, "context":Landroid/content/Context;
    .local v2, "userAgent":Ljava/lang/String;
    .local v5, "allowCrossProtocolRedirects":Z
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;-><init>(Landroid/content/Context;Ljava/lang/String;IIZ)V

    .line 92
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "baseDataSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 131
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->context:Landroid/content/Context;

    .line 132
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->baseDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 133
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->transferListeners:Ljava/util/List;

    .line 134
    return-void
.end method

.method private addListenersToDataSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V
    .locals 2
    .param p1, "dataSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 278
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->transferListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 279
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->transferListeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    invoke-interface {p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->addTransferListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    .line 278
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 281
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method private getAssetDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .locals 2

    .line 224
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->assetDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    if-nez v0, :cond_0

    .line 225
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/AssetDataSource;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->assetDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 226
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->assetDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->addListenersToDataSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    .line 228
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->assetDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    return-object v0
.end method

.method private getContentDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .locals 2

    .line 232
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->contentDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    if-nez v0, :cond_0

    .line 233
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ContentDataSource;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ContentDataSource;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->contentDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 234
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->contentDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->addListenersToDataSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    .line 236
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->contentDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    return-object v0
.end method

.method private getDataSchemeDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .locals 1

    .line 262
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSchemeDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    if-nez v0, :cond_0

    .line 263
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSchemeDataSource;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSchemeDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 264
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSchemeDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->addListenersToDataSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    .line 266
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSchemeDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    return-object v0
.end method

.method private getFileDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .locals 1

    .line 216
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->fileDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    if-nez v0, :cond_0

    .line 217
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/FileDataSource;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/FileDataSource;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->fileDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 218
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->fileDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->addListenersToDataSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    .line 220
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->fileDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    return-object v0
.end method

.method private getRawResourceDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .locals 2

    .line 270
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->rawResourceDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    if-nez v0, :cond_0

    .line 271
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/RawResourceDataSource;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->rawResourceDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 272
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->rawResourceDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->addListenersToDataSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    .line 274
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->rawResourceDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    return-object v0
.end method

.method private getRtmpDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .locals 3

    .line 240
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->rtmpDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    if-nez v0, :cond_0

    .line 243
    :try_start_0
    const-string v0, "com.google.android.exoplayer2.ext.rtmp.RtmpDataSource"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 244
    .local v0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->rtmpDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 246
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->rtmpDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->addListenersToDataSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .end local v0    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    goto :goto_0

    .line 250
    :catch_0
    move-exception v0

    .line 252
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Error instantiating RTMP extension"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 247
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v0

    .line 249
    .local v0, "e":Ljava/lang/ClassNotFoundException;
    const-string v1, "DefaultDataSource"

    const-string v2, "Attempting to play RTMP stream without depending on the RTMP extension"

    invoke-static {v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    .end local v0    # "e":Ljava/lang/ClassNotFoundException;
    :goto_0
    nop

    .line 254
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->rtmpDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    if-nez v0, :cond_0

    .line 255
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->baseDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->rtmpDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 258
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->rtmpDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    return-object v0
.end method

.method private getUdpDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .locals 1

    .line 208
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->udpDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    if-nez v0, :cond_0

    .line 209
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/UdpDataSource;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/UdpDataSource;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->udpDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 210
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->udpDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->addListenersToDataSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    .line 212
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->udpDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    return-object v0
.end method

.method private maybeAddListenerToDataSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V
    .locals 0
    .param p1, "dataSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .param p2, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    .line 285
    if-eqz p1, :cond_0

    .line 286
    invoke-interface {p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->addTransferListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    .line 288
    :cond_0
    return-void
.end method


# virtual methods
.method public addTransferListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V
    .locals 1
    .param p1, "transferListener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    .line 138
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->baseDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->addTransferListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    .line 139
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->transferListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 140
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->fileDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->maybeAddListenerToDataSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    .line 141
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->assetDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->maybeAddListenerToDataSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    .line 142
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->contentDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->maybeAddListenerToDataSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    .line 143
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->rtmpDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->maybeAddListenerToDataSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    .line 144
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->udpDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->maybeAddListenerToDataSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    .line 145
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSchemeDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->maybeAddListenerToDataSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    .line 146
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->rawResourceDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->maybeAddListenerToDataSource(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    .line 147
    return-void
.end method

.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 198
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    if-eqz v0, :cond_0

    .line 200
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-interface {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 202
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 203
    goto :goto_0

    .line 202
    :catchall_0
    move-exception v1

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 203
    throw v1

    .line 205
    :cond_0
    :goto_0
    return-void
.end method

.method public getResponseHeaders()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 193
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    if-nez v0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->getResponseHeaders()Ljava/util/Map;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public getUri()Landroid/net/Uri;
    .locals 1

    .line 188
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->getUri()Landroid/net/Uri;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public open(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)J
    .locals 3
    .param p1, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 151
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 153
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->uri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    .line 154
    .local v0, "scheme":Ljava/lang/String;
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->uri:Landroid/net/Uri;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->isLocalFileUri(Landroid/net/Uri;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 155
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;->uri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 156
    .local v1, "uriPath":Ljava/lang/String;
    if-eqz v1, :cond_1

    const-string v2, "/android_asset/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 157
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->getAssetDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    goto :goto_1

    .line 159
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->getFileDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 161
    .end local v1    # "uriPath":Ljava/lang/String;
    :goto_1
    goto :goto_2

    :cond_2
    const-string v1, "asset"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 162
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->getAssetDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    goto :goto_2

    .line 163
    :cond_3
    const-string v1, "content"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 164
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->getContentDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    goto :goto_2

    .line 165
    :cond_4
    const-string v1, "rtmp"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 166
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->getRtmpDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    goto :goto_2

    .line 167
    :cond_5
    const-string/jumbo v1, "udp"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 168
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->getUdpDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    goto :goto_2

    .line 169
    :cond_6
    const-string v1, "data"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 170
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->getDataSchemeDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    goto :goto_2

    .line 171
    :cond_7
    const-string v1, "rawresource"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 172
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->getRawResourceDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    goto :goto_2

    .line 174
    :cond_8
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->baseDataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    .line 177
    :goto_2
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-interface {v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->open(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)J

    move-result-wide v1

    return-wide v1
.end method

.method public read([BII)I
    .locals 1
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "readLength"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 182
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultDataSource;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;->read([BII)I

    move-result v0

    return v0
.end method
