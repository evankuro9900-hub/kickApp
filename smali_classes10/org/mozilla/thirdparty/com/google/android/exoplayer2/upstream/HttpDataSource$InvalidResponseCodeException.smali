.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$InvalidResponseCodeException;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$HttpDataSourceException;
.source "HttpDataSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "InvalidResponseCodeException"
.end annotation


# instance fields
.field public final headerFields:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public final responseCode:I

.field public final responseMessage:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/util/Map;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)V
    .locals 2
    .param p1, "responseCode"    # I
    .param p2, "responseMessage"    # Ljava/lang/String;
    .param p4, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;",
            ")V"
        }
    .end annotation

    .line 321
    .local p3, "headerFields":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Response code: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p0, v0, p4, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$HttpDataSourceException;-><init>(Ljava/lang/String;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;I)V

    .line 322
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$InvalidResponseCodeException;->responseCode:I

    .line 323
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$InvalidResponseCodeException;->responseMessage:Ljava/lang/String;

    .line 324
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$InvalidResponseCodeException;->headerFields:Ljava/util/Map;

    .line 325
    return-void
.end method

.method public constructor <init>(ILjava/util/Map;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)V
    .locals 1
    .param p1, "responseCode"    # I
    .param p3, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 313
    .local p2, "headerFields":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/HttpDataSource$InvalidResponseCodeException;-><init>(ILjava/lang/String;Ljava/util/Map;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)V

    .line 314
    return-void
.end method
