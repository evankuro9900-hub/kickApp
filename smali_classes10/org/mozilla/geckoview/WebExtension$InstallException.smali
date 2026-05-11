.class public Lorg/mozilla/geckoview/WebExtension$InstallException;
.super Ljava/lang/Exception;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InstallException"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtension$InstallException$StateCodes;,
        Lorg/mozilla/geckoview/WebExtension$InstallException$ErrorCodes;,
        Lorg/mozilla/geckoview/WebExtension$InstallException$Codes;
    }
.end annotation


# instance fields
.field public final code:I

.field public final extensionId:Ljava/lang/String;

.field public final extensionName:Ljava/lang/String;

.field public final extensionVersion:Ljava/lang/String;


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 1730
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 1731
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    .line 1732
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionId:Ljava/lang/String;

    .line 1733
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionName:Ljava/lang/String;

    .line 1734
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionVersion:Ljava/lang/String;

    .line 1735
    return-void
.end method

.method constructor <init>(I)V
    .locals 0

    .line 1770
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 1771
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    .line 1772
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionId:Ljava/lang/String;

    .line 1773
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionName:Ljava/lang/String;

    .line 1774
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionVersion:Ljava/lang/String;

    .line 1775
    return-void
.end method

.method constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 1763
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 1764
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    .line 1765
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionId:Ljava/lang/String;

    .line 1766
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionName:Ljava/lang/String;

    .line 1767
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionVersion:Ljava/lang/String;

    .line 1768
    return-void
.end method

.method constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1756
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 1757
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    .line 1758
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionId:Ljava/lang/String;

    .line 1759
    iput-object p3, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionName:Ljava/lang/String;

    .line 1760
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionVersion:Ljava/lang/String;

    .line 1761
    return-void
.end method

.method constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1746
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 1747
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    .line 1748
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionId:Ljava/lang/String;

    .line 1749
    iput-object p3, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionName:Ljava/lang/String;

    .line 1750
    iput-object p4, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionVersion:Ljava/lang/String;

    .line 1751
    return-void
.end method

.method static fromQueryException(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 3

    .line 1674
    check-cast p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;

    .line 1676
    iget-object p0, p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;->data:Ljava/lang/Object;

    .line 1677
    instance-of v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;

    if-eqz v0, :cond_2

    move-object v0, p0

    check-cast v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "installError"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1678
    nop

    .line 1679
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p0

    .line 1680
    const-string/jumbo v1, "state"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 1681
    if-nez p0, :cond_0

    const/16 v2, 0xc

    if-ne v1, v2, :cond_0

    .line 1683
    const-string v2, "cancelledByUser"

    invoke-virtual {v0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1684
    const/16 p0, -0x64

    goto :goto_0

    .line 1685
    :cond_0
    if-nez p0, :cond_1

    const/4 v0, 0x7

    if-ne v1, v0, :cond_1

    .line 1686
    const/16 p0, -0x65

    .line 1688
    :cond_1
    :goto_0
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$InstallException;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtension$InstallException;-><init>(I)V

    return-object v0

    .line 1690
    :cond_2
    new-instance v0, Ljava/lang/Exception;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 1739
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "InstallException: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
