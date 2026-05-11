.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;
.super Ljava/lang/Object;
.source "ParsingLoadable.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/Loader$Loadable;"
    }
.end annotation


# instance fields
.field private final dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

.field public final dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

.field private final parser:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser<",
            "+TT;>;"
        }
    .end annotation
.end field

.field private volatile result:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field public final type:I


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Landroid/net/Uri;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser;)V
    .locals 2
    .param p1, "dataSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "type"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;",
            "Landroid/net/Uri;",
            "I",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser<",
            "+TT;>;)V"
        }
    .end annotation

    .line 112
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable<TT;>;"
    .local p4, "parser":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser<+TT;>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    const/4 v1, 0x1

    invoke-direct {v0, p2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;-><init>(Landroid/net/Uri;I)V

    invoke-direct {p0, p1, v0, p3, p4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser;)V

    .line 113
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser;)V
    .locals 1
    .param p1, "dataSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .param p2, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .param p3, "type"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;",
            "I",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser<",
            "+TT;>;)V"
        }
    .end annotation

    .line 122
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable<TT;>;"
    .local p4, "parser":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser<+TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    .line 124
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    .line 125
    iput p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;->type:I

    .line 126
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;->parser:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser;

    .line 127
    return-void
.end method

.method public static load(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser;Landroid/net/Uri;I)Ljava/lang/Object;
    .locals 2
    .param p0, "dataSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "type"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser<",
            "+TT;>;",
            "Landroid/net/Uri;",
            "I)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    .local p1, "parser":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser<+TT;>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;

    invoke-direct {v0, p0, p2, p3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Landroid/net/Uri;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser;)V

    .line 68
    .local v0, "loadable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable<TT;>;"
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;->load()V

    .line 69
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;->getResult()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public static load(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;I)Ljava/lang/Object;
    .locals 2
    .param p0, "dataSource"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .param p2, "dataSpec"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;
    .param p3, "type"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser<",
            "+TT;>;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;",
            "I)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    .local p1, "parser":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser<+TT;>;"
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;

    invoke-direct {v0, p0, p2, p3, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser;)V

    .line 86
    .local v0, "loadable":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable<TT;>;"
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;->load()V

    .line 87
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;->getResult()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public bytesLoaded()J
    .locals 2

    .line 140
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getBytesRead()J

    move-result-wide v0

    return-wide v0
.end method

.method public final cancelLoad()V
    .locals 0

    .line 162
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable<TT;>;"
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

    .line 156
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getLastResponseHeaders()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public final getResult()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 131
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;->result:Ljava/lang/Object;

    return-object v0
.end method

.method public getUri()Landroid/net/Uri;
    .locals 1

    .line 148
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getLastOpenedUri()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public final load()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 167
    .local p0, "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;, "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable<TT;>;"
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->resetBytesRead()V

    .line 168
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSourceInputStream;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;->dataSpec:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;

    invoke-direct {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSourceInputStream;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;)V

    .line 170
    .local v0, "inputStream":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSourceInputStream;
    :try_start_0
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSourceInputStream;->open()V

    .line 171
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;->dataSource:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/StatsDataSource;->getUri()Landroid/net/Uri;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    .line 172
    .local v1, "dataSourceUri":Landroid/net/Uri;
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;->parser:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser;

    invoke-interface {v2, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable$Parser;->parse(Landroid/net/Uri;Ljava/io/InputStream;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/ParsingLoadable;->result:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 174
    .end local v1    # "dataSourceUri":Landroid/net/Uri;
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 175
    nop

    .line 176
    return-void

    .line 174
    :catchall_0
    move-exception v1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 175
    throw v1
.end method
