.class public interface abstract Lorg/mozilla/geckoview/WebExtension$Download$Info;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension$Download;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Info"
.end annotation


# virtual methods
.method public bytesReceived()J
    .locals 2

    .line 2803
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public canResume()Z
    .locals 1

    .line 2812
    const/4 v0, 0x0

    return v0
.end method

.method public endTime()Ljava/lang/Long;
    .locals 1

    .line 2822
    const/4 v0, 0x0

    return-object v0
.end method

.method public error()Ljava/lang/Integer;
    .locals 1

    .line 2833
    const/4 v0, 0x0

    return-object v0
.end method

.method public estimatedEndTime()Ljava/lang/Long;
    .locals 1

    .line 2843
    const/4 v0, 0x0

    return-object v0
.end method

.method public fileExists()Z
    .locals 1

    .line 2851
    const/4 v0, 0x0

    return v0
.end method

.method public fileSize()J
    .locals 2

    .line 2869
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public filename()Ljava/lang/String;
    .locals 1

    .line 2860
    const-string v0, ""

    return-object v0
.end method

.method public mime()Ljava/lang/String;
    .locals 1

    .line 2878
    const-string v0, ""

    return-object v0
.end method

.method public paused()Z
    .locals 1

    .line 2887
    const/4 v0, 0x0

    return v0
.end method

.method public referrer()Ljava/lang/String;
    .locals 1

    .line 2896
    const-string v0, ""

    return-object v0
.end method

.method public startTime()J
    .locals 2

    .line 2904
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public state()I
    .locals 1

    .line 2913
    const/4 v0, 0x0

    return v0
.end method

.method public totalBytes()J
    .locals 2

    .line 2923
    const-wide/16 v0, -0x1

    return-wide v0
.end method
