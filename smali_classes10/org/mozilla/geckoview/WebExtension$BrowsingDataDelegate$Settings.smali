.class public Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Settings"
.end annotation


# instance fields
.field public final selectedTypes:J

.field public final sinceUnixTimestamp:I

.field public final toggleableTypes:J


# direct methods
.method public constructor <init>(IJJ)V
    .locals 0

    .line 284
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 285
    iput-wide p2, p0, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;->toggleableTypes:J

    .line 286
    iput-wide p4, p0, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;->selectedTypes:J

    .line 287
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;->sinceUnixTimestamp:I

    .line 288
    return-void
.end method

.method private fromBrowsingDataType(J)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 8

    .line 291
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 292
    const-wide/16 v1, 0x1

    and-long/2addr v1, p1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    const/4 v2, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v5

    :goto_0
    const-string v6, "cache"

    invoke-virtual {v0, v6, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 293
    const-wide/16 v6, 0x2

    and-long/2addr v6, p1

    cmp-long v1, v6, v3

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    move v1, v5

    :goto_1
    const-string v6, "cookies"

    invoke-virtual {v0, v6, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 294
    const-wide/16 v6, 0x4

    and-long/2addr v6, p1

    cmp-long v1, v6, v3

    if-eqz v1, :cond_2

    move v1, v2

    goto :goto_2

    :cond_2
    move v1, v5

    :goto_2
    const-string v6, "downloads"

    invoke-virtual {v0, v6, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 295
    const-wide/16 v6, 0x8

    and-long/2addr v6, p1

    cmp-long v1, v6, v3

    if-eqz v1, :cond_3

    move v1, v2

    goto :goto_3

    :cond_3
    move v1, v5

    :goto_3
    const-string v6, "formData"

    invoke-virtual {v0, v6, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 296
    const-wide/16 v6, 0x10

    and-long/2addr v6, p1

    cmp-long v1, v6, v3

    if-eqz v1, :cond_4

    move v1, v2

    goto :goto_4

    :cond_4
    move v1, v5

    :goto_4
    const-string v6, "history"

    invoke-virtual {v0, v6, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 297
    const-wide/16 v6, 0x20

    and-long/2addr v6, p1

    cmp-long v1, v6, v3

    if-eqz v1, :cond_5

    move v1, v2

    goto :goto_5

    :cond_5
    move v1, v5

    :goto_5
    const-string v6, "localStorage"

    invoke-virtual {v0, v6, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 298
    const-wide/16 v6, 0x40

    and-long/2addr p1, v6

    cmp-long p1, p1, v3

    if-eqz p1, :cond_6

    goto :goto_6

    :cond_6
    move v2, v5

    :goto_6
    const-string p1, "passwords"

    invoke-virtual {v0, p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 299
    return-object v0
.end method


# virtual methods
.method toGeckoBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 4

    .line 303
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 304
    iget v1, p0, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;->sinceUnixTimestamp:I

    int-to-long v1, v1

    const-string/jumbo v3, "since"

    invoke-virtual {v0, v3, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putLong(Ljava/lang/String;J)V

    .line 306
    new-instance v1, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 307
    const-string v2, "options"

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 308
    iget-wide v2, p0, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;->selectedTypes:J

    invoke-direct {p0, v2, v3}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;->fromBrowsingDataType(J)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    const-string v2, "dataToRemove"

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 309
    iget-wide v2, p0, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;->toggleableTypes:J

    invoke-direct {p0, v2, v3}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;->fromBrowsingDataType(J)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    const-string v2, "dataRemovalPermitted"

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 310
    return-object v1
.end method
