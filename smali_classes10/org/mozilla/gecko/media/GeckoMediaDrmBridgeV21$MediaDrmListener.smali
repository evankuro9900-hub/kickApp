.class Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$MediaDrmListener;
.super Ljava/lang/Object;
.source "GeckoMediaDrmBridgeV21.java"

# interfaces
.implements Landroid/media/MediaDrm$OnEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MediaDrmListener"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;


# direct methods
.method private constructor <init>(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;)V
    .locals 0

    .line 421
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$MediaDrmListener;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$MediaDrmListener;-><init>(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;)V

    return-void
.end method


# virtual methods
.method public onEvent(Landroid/media/MediaDrm;[BII[B)V
    .locals 1

    .line 430
    if-nez p2, :cond_0

    .line 432
    return-void

    .line 434
    :cond_0
    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 435
    iget-object p4, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$MediaDrmListener;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    invoke-virtual {p4, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->sessionExists(Ljava/nio/ByteBuffer;)Z

    move-result p4

    if-nez p4, :cond_1

    .line 437
    return-void

    .line 441
    :cond_1
    packed-switch p3, :pswitch_data_0

    .line 483
    return-void

    .line 480
    :pswitch_0
    goto :goto_0

    .line 473
    :pswitch_1
    goto :goto_0

    .line 467
    :pswitch_2
    goto :goto_0

    .line 450
    :pswitch_3
    iget-object p3, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$MediaDrmListener;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    invoke-static {p3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->-$$Nest$fgetmSessionMIMETypes(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;)Ljava/util/HashMap;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 451
    nop

    .line 453
    :try_start_0
    iget-object p4, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$MediaDrmListener;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    invoke-static {p4, p1, p5, p3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->-$$Nest$mgetKeyRequest(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;Ljava/nio/ByteBuffer;[BLjava/lang/String;)Landroid/media/MediaDrm$KeyRequest;

    move-result-object p1
    :try_end_0
    .catch Landroid/media/NotProvisionedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 459
    nop

    .line 460
    iget-object p3, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$MediaDrmListener;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    invoke-static {p3, p2, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->-$$Nest$mrequestLicense(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;[BLandroid/media/MediaDrm$KeyRequest;)V

    .line 461
    goto :goto_0

    .line 454
    :catch_0
    move-exception p2

    .line 455
    iget-object p4, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$MediaDrmListener;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    iget-object p4, p4, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->LOGTAG:Ljava/lang/String;

    const-string v0, "MediaDrm.EVENT_KEY_REQUIRED, Device not provisioned."

    invoke-static {p4, v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 456
    iget-object p2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$MediaDrmListener;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    const p4, 0x7fffffff

    invoke-static {p2, p4}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->-$$Nest$mstartProvisioning(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;I)V

    .line 457
    iget-object p2, p0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$MediaDrmListener;->this$0:Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;

    new-instance p4, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;

    const/4 v0, 0x0

    invoke-direct {p4, p1, p5, p3, v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;-><init>(Ljava/nio/ByteBuffer;[BLjava/lang/String;Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21-IA;)V

    invoke-static {p2, p4}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;->-$$Nest$fputmPendingKeyRequest(Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21;Lorg/mozilla/gecko/media/GeckoMediaDrmBridgeV21$PendingKeyRequest;)V

    .line 458
    return-void

    .line 444
    :pswitch_4
    nop

    .line 485
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
