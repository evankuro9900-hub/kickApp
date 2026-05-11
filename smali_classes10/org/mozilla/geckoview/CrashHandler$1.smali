.class Lorg/mozilla/geckoview/CrashHandler$1;
.super Lorg/mozilla/geckoview/CrashHandler;
.source "CrashHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/CrashHandler;->createDefaultCrashHandler(Landroid/content/Context;)Lorg/mozilla/geckoview/CrashHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/Class;)V
    .locals 0

    .line 587
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/CrashHandler;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public getCrashExtras(Ljava/lang/Thread;Ljava/lang/Throwable;)Landroid/os/Bundle;
    .locals 1

    .line 590
    invoke-super {p0, p1, p2}, Lorg/mozilla/geckoview/CrashHandler;->getCrashExtras(Ljava/lang/Thread;Ljava/lang/Throwable;)Landroid/os/Bundle;

    move-result-object p1

    .line 592
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->ProductName:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 593
    invoke-virtual {p2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object p2

    .line 592
    const-string v0, "Fennec"

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 594
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->ProductID:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object p2

    const-string/jumbo v0, "{aa3c5121-dab2-40e2-81ca-7ea25febc110}"

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 595
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Version:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "150.0.2"

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 596
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->BuildID:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "20260506140522"

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 597
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Vendor:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "Mozilla"

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 598
    sget-object p2, Lorg/mozilla/geckoview/CrashReport$Annotation;->ReleaseChannel:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 599
    invoke-virtual {p2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object p2

    .line 598
    const-string v0, "release"

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 600
    return-object p1
.end method

.method public reportException(Ljava/lang/Thread;Ljava/lang/Throwable;)Z
    .locals 0

    .line 607
    invoke-super {p0, p1, p2}, Lorg/mozilla/geckoview/CrashHandler;->reportException(Ljava/lang/Thread;Ljava/lang/Throwable;)Z

    move-result p1

    return p1
.end method
