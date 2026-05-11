.class final Lorg/mozilla/geckoview/Autocomplete$StorageProxy;
.super Ljava/lang/Object;
.source "Autocomplete.java"

# interfaces
.implements Lorg/mozilla/gecko/util/BundleEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "StorageProxy"
.end annotation


# static fields
.field private static final FETCH_ADDRESS_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Fetch:Address"

.field private static final FETCH_CREDIT_CARD_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Fetch:CreditCard"

.field private static final FETCH_LOGIN_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Fetch:Login"

.field private static final SAVE_ADDRESS_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Save:Address"

.field private static final SAVE_CREDIT_CARD_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Save:CreditCard"

.field private static final SAVE_LOGIN_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Save:Login"

.field private static final USED_LOGIN_EVENT:Ljava/lang/String; = "GeckoView:Autocomplete:Used:Login"


# instance fields
.field private mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1649
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$handleMessage$0([Lorg/mozilla/geckoview/Autocomplete$LoginEntry;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1736
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1737
    new-array p0, v0, [Lorg/mozilla/gecko/util/GeckoBundle;

    return-object p0

    .line 1741
    :cond_0
    array-length v1, p0

    new-array v1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1742
    nop

    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 1743
    aget-object v2, p0, v0

    invoke-virtual {v2}, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    aput-object v2, v1, v0

    .line 1742
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1746
    :cond_1
    return-object v1
.end method

.method static synthetic lambda$handleMessage$1([Lorg/mozilla/geckoview/Autocomplete$CreditCard;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1759
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1760
    new-array p0, v0, [Lorg/mozilla/gecko/util/GeckoBundle;

    return-object p0

    .line 1764
    :cond_0
    array-length v1, p0

    new-array v1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1765
    nop

    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 1766
    aget-object v2, p0, v0

    invoke-virtual {v2}, Lorg/mozilla/geckoview/Autocomplete$CreditCard;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    aput-object v2, v1, v0

    .line 1765
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1769
    :cond_1
    return-object v1
.end method

.method static synthetic lambda$handleMessage$2([Lorg/mozilla/geckoview/Autocomplete$Address;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1782
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1783
    new-array p0, v0, [Lorg/mozilla/gecko/util/GeckoBundle;

    return-object p0

    .line 1787
    :cond_0
    array-length v1, p0

    new-array v1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1788
    nop

    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 1789
    aget-object v2, p0, v0

    invoke-virtual {v2}, Lorg/mozilla/geckoview/Autocomplete$Address;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    aput-object v2, v1, v0

    .line 1788
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1792
    :cond_1
    return-object v1
.end method

.method private registerListener()V
    .locals 4

    .line 1653
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:StorageDelegate:Attached"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1654
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const/4 v1, 0x7

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "GeckoView:Autocomplete:Fetch:Login"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "GeckoView:Autocomplete:Fetch:CreditCard"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "GeckoView:Autocomplete:Fetch:Address"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "GeckoView:Autocomplete:Save:Login"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "GeckoView:Autocomplete:Save:CreditCard"

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const-string v3, "GeckoView:Autocomplete:Save:Address"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "GeckoView:Autocomplete:Used:Login"

    aput-object v3, v1, v2

    .line 1655
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 1664
    return-void
.end method

.method private unregisterListener()V
    .locals 4

    .line 1668
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const/4 v1, 0x7

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "GeckoView:Autocomplete:Fetch:Login"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "GeckoView:Autocomplete:Fetch:CreditCard"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "GeckoView:Autocomplete:Fetch:Address"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "GeckoView:Autocomplete:Save:Login"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "GeckoView:Autocomplete:Save:CreditCard"

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const-string v3, "GeckoView:Autocomplete:Save:Address"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "GeckoView:Autocomplete:Used:Login"

    aput-object v3, v1, v2

    .line 1669
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 1678
    return-void
.end method


# virtual methods
.method public declared-synchronized getDelegate()Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;
    .locals 1

    monitor-enter p0

    .line 1706
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 1706
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 2

    monitor-enter p0

    .line 1716
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    if-nez v0, :cond_1

    .line 1717
    if-eqz p3, :cond_0

    .line 1718
    const-string p1, "No StorageDelegate attached"

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1720
    :cond_0
    monitor-exit p0

    return-void

    .line 1723
    :cond_1
    :try_start_1
    const-string v0, "GeckoView:Autocomplete:Fetch:Login"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 1724
    const-string p1, "domain"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1726
    iget-object p2, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    if-eqz p1, :cond_2

    :try_start_2
    invoke-interface {p2, p1}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onLoginFetch(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    goto :goto_0

    :cond_2
    invoke-interface {p2}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onLoginFetch()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1728
    :goto_0
    if-nez p1, :cond_3

    .line 1729
    new-array p1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1730
    monitor-exit p0

    return-void

    .line 1733
    :cond_3
    :try_start_3
    new-instance p2, Lorg/mozilla/geckoview/Autocomplete$StorageProxy$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy$$ExternalSyntheticLambda0;-><init>()V

    .line 1734
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1733
    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1748
    goto/16 :goto_2

    :cond_4
    const-string v0, "GeckoView:Autocomplete:Fetch:CreditCard"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1749
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p1}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onCreditCardFetch()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1751
    if-nez p1, :cond_5

    .line 1752
    new-array p1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1753
    monitor-exit p0

    return-void

    .line 1756
    :cond_5
    :try_start_4
    new-instance p2, Lorg/mozilla/geckoview/Autocomplete$StorageProxy$$ExternalSyntheticLambda1;

    invoke-direct {p2}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy$$ExternalSyntheticLambda1;-><init>()V

    .line 1757
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1756
    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1771
    goto/16 :goto_2

    :cond_6
    const-string v0, "GeckoView:Autocomplete:Fetch:Address"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1772
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p1}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onAddressFetch()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1774
    if-nez p1, :cond_7

    .line 1775
    new-array p1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1776
    monitor-exit p0

    return-void

    .line 1779
    :cond_7
    :try_start_5
    new-instance p2, Lorg/mozilla/geckoview/Autocomplete$StorageProxy$$ExternalSyntheticLambda2;

    invoke-direct {p2}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy$$ExternalSyntheticLambda2;-><init>()V

    .line 1780
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1779
    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1794
    goto :goto_2

    :cond_8
    const-string p3, "GeckoView:Autocomplete:Save:Login"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_9

    .line 1795
    const-string p1, "login"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1796
    new-instance p2, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;

    invoke-direct {p2, p1}, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1798
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onLoginSave(Lorg/mozilla/geckoview/Autocomplete$LoginEntry;)V

    .line 1799
    goto :goto_2

    :cond_9
    const-string p3, "GeckoView:Autocomplete:Save:CreditCard"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_a

    .line 1800
    const-string p1, "creditCard"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1801
    new-instance p2, Lorg/mozilla/geckoview/Autocomplete$CreditCard;

    invoke-direct {p2, p1}, Lorg/mozilla/geckoview/Autocomplete$CreditCard;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1803
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onCreditCardSave(Lorg/mozilla/geckoview/Autocomplete$CreditCard;)V

    .line 1804
    goto :goto_2

    :cond_a
    const-string p3, "GeckoView:Autocomplete:Save:Address"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_b

    .line 1805
    const-string p1, "address"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1806
    new-instance p2, Lorg/mozilla/geckoview/Autocomplete$Address;

    invoke-direct {p2, p1}, Lorg/mozilla/geckoview/Autocomplete$Address;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1808
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onAddressSave(Lorg/mozilla/geckoview/Autocomplete$Address;)V

    goto :goto_1

    .line 1809
    :cond_b
    const-string p3, "GeckoView:Autocomplete:Used:Login"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    .line 1810
    const-string p1, "login"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1811
    new-instance p3, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;

    invoke-direct {p3, p1}, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1812
    const-string/jumbo p1, "usedFields"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 1814
    iget-object p2, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    invoke-interface {p2, p3, p1}, Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;->onLoginUsed(Lorg/mozilla/geckoview/Autocomplete$LoginEntry;I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_2

    .line 1809
    :cond_c
    :goto_1
    nop

    .line 1816
    :goto_2
    monitor-exit p0

    return-void

    .line 1715
    :catchall_0
    move-exception p1

    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw p1
.end method

.method public declared-synchronized setDelegate(Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;)V
    .locals 1

    monitor-enter p0

    .line 1686
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, p1, :cond_0

    .line 1687
    monitor-exit p0

    return-void

    .line 1689
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    if-eqz v0, :cond_1

    .line 1690
    invoke-direct {p0}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->unregisterListener()V

    .line 1693
    :cond_1
    iput-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    .line 1695
    iget-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->mDelegate:Lorg/mozilla/geckoview/Autocomplete$StorageDelegate;

    if-eqz p1, :cond_2

    .line 1696
    invoke-direct {p0}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->registerListener()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1698
    :cond_2
    monitor-exit p0

    return-void

    .line 1685
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method
