.class Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;
.super Landroid/os/AsyncTask;
.source "GeckoMediaDrmBridgeV21.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PostRequestTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "PostRequestTask"


# instance fields
.field private mDrmRequest:[B

.field private mPromiseId:I

.field private mResponseBody:[B

.field private mURL:Ljava/lang/String;

.field final synthetic this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;


# direct methods
.method constructor <init>(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;ILjava/lang/String;[B)V
    .locals 0

    .line 530
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 531
    iput p2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->mPromiseId:I

    .line 532
    iput-object p3, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->mURL:Ljava/lang/String;

    .line 533
    iput-object p4, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->mDrmRequest:[B

    .line 534
    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 522
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 8

    .line 538
    const-string p1, "Exception during closing in ..."

    const-string v0, "PostRequestTask"

    .line 539
    nop

    .line 541
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/net/URI;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->mURL:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "&signedRequest="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v4, Ljava/lang/String;

    iget-object v5, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->mDrmRequest:[B

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>([B)V

    const-string v5, "UTF-8"

    .line 542
    invoke-static {v4, v5}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 543
    invoke-static {v2}, Lorg/mozilla/gecko/util/ProxySelector;->openConnectionWithProxy(Ljava/net/URI;)Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 544
    :try_start_1
    const-string v3, "POST"

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 548
    const-string v3, "Accept"

    const-string v4, "*/*"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 549
    const-string v3, "User-Agent"

    iget-object v4, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    invoke-static {v4}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->-$$Nest$mgetCDMUserAgent(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 550
    const-string v3, "Content-Type"

    const-string v4, "application/json"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 553
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->connect()V

    .line 555
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    .line 556
    const/16 v4, 0xc8

    if-ne v3, v4, :cond_2

    .line 557
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    sget-object v6, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/net/URISyntaxException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 559
    :try_start_2
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    .line 561
    :goto_0
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 562
    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 564
    :cond_0
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    .line 565
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    iput-object v4, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->mResponseBody:[B

    .line 567
    iget-object v4, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->mResponseBody:[B

    if-eqz v4, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "response length="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->mResponseBody:[B

    array-length v5, v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/net/URISyntaxException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 568
    :cond_1
    goto :goto_1

    .line 573
    :catch_0
    move-exception v4

    goto :goto_2

    .line 571
    :catch_1
    move-exception v4

    goto :goto_3

    .line 569
    :cond_2
    :try_start_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Provisioning, server returned HTTP error code :"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/net/URISyntaxException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object v3, v1

    .line 576
    :goto_1
    if-eqz v2, :cond_3

    .line 577
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 580
    :cond_3
    if-eqz v3, :cond_6

    .line 581
    :try_start_4
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_6

    goto :goto_4

    .line 576
    :catchall_0
    move-exception v3

    move-object v7, v3

    move-object v3, v1

    move-object v1, v7

    goto :goto_6

    .line 573
    :catch_2
    move-exception v4

    move-object v3, v1

    goto :goto_2

    .line 571
    :catch_3
    move-exception v4

    move-object v3, v1

    goto :goto_3

    .line 576
    :catchall_1
    move-exception v2

    move-object v3, v1

    move-object v1, v2

    move-object v2, v3

    goto :goto_6

    .line 573
    :catch_4
    move-exception v4

    move-object v2, v1

    move-object v3, v2

    .line 574
    :goto_2
    :try_start_5
    const-string v5, "Got exception during creating uri ..."

    invoke-static {v0, v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 576
    if-eqz v2, :cond_4

    .line 577
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 580
    :cond_4
    if-eqz v3, :cond_6

    .line 581
    :try_start_6
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_6

    goto :goto_4

    .line 571
    :catch_5
    move-exception v4

    move-object v2, v1

    move-object v3, v2

    .line 572
    :goto_3
    :try_start_7
    const-string v5, "Got exception during posting provisioning request ..."

    invoke-static {v0, v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 576
    if-eqz v2, :cond_5

    .line 577
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 580
    :cond_5
    if-eqz v3, :cond_6

    .line 581
    :try_start_8
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_6

    goto :goto_4

    .line 583
    :catch_6
    move-exception v2

    .line 584
    invoke-static {v0, p1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 586
    goto :goto_5

    .line 585
    :cond_6
    :goto_4
    nop

    .line 587
    :goto_5
    return-object v1

    .line 576
    :catchall_2
    move-exception v1

    :goto_6
    if-eqz v2, :cond_7

    .line 577
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 580
    :cond_7
    if-eqz v3, :cond_8

    .line 581
    :try_start_9
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_7

    goto :goto_7

    .line 583
    :catch_7
    move-exception v2

    .line 584
    invoke-static {v0, p1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_8

    .line 585
    :cond_8
    :goto_7
    nop

    .line 586
    :goto_8
    throw v1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 522
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 2

    .line 592
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    iget v0, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->mPromiseId:I

    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PostRequestTask;->mResponseBody:[B

    invoke-static {p1, v0, v1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->-$$Nest$monProvisionResponse(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;I[B)V

    .line 593
    return-void
.end method
