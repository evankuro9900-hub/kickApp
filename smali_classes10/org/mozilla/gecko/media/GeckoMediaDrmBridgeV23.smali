.class public Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV23;
.super Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;
.source "GeckoMediaDrmBridgeV23.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV23$KeyStatusChangeListener;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 15
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;-><init>(Ljava/lang/String;)V

    .line 17
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV23;->mDrm:Landroid/media/MediaDrm;

    new-instance v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV23$KeyStatusChangeListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV23$KeyStatusChangeListener;-><init>(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV23;Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV23-IA;)V

    invoke-virtual {p1, v0, v1}, Landroid/media/MediaDrm;->setOnKeyStatusChangeListener(Landroid/media/MediaDrm$OnKeyStatusChangeListener;Landroid/os/Handler;)V

    .line 18
    return-void
.end method


# virtual methods
.method protected HandleKeyStatusChangeByDummyKey(Ljava/lang/String;)V
    .locals 0

    .line 45
    return-void
.end method
