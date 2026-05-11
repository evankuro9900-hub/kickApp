.class public Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
.super Ljava/lang/Object;
.source "ContentBlocking.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field final mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 1337
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1338
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 1339
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Lorg/mozilla/geckoview/ContentBlocking-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V
    .locals 1

    .line 1341
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1342
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    .line 1343
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;Lorg/mozilla/geckoview/ContentBlocking-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;-><init>(Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    return-void
.end method


# virtual methods
.method public advisoryName(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1453
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mAdvisoryName:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1454
    return-object p0
.end method

.method public advisoryUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1442
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mAdvisoryUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1443
    return-object p0
.end method

.method public build()Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;
    .locals 2

    .line 1497
    new-instance v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v1, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;-><init>(Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;)V

    return-object v0
.end method

.method public dataSharingEnabled(Z)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1476
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mDataSharingEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1477
    return-object p0
.end method

.method public dataSharingUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1464
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mDataSharingUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1465
    return-object p0
.end method

.method public enabled(Z)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1487
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mEnabled:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1488
    return-object p0
.end method

.method public getHashUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1394
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mGetHashUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1395
    return-object p0
.end method

.method public varargs lists([Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1364
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mLists:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {p1}, Lorg/mozilla/geckoview/ContentBlocking;->-$$Nest$smlistsToPref([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1365
    return-object p0
.end method

.method public reportMalwareMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1431
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mReportMalwareMistakeUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1432
    return-object p0
.end method

.method public reportPhishingMistakeUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1418
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mReportPhishingMistakeUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1419
    return-object p0
.end method

.method public reportUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1405
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mReportUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1406
    return-object p0
.end method

.method public updateUrl(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1379
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mUpdateUrl:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1380
    return-object p0
.end method

.method public version(Ljava/lang/String;)Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;
    .locals 1

    .line 1352
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider$Builder;->mProvider:Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;

    iget-object v0, v0, Lorg/mozilla/geckoview/ContentBlocking$SafeBrowsingProvider;->mVersion:Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 1353
    return-object p0
.end method
