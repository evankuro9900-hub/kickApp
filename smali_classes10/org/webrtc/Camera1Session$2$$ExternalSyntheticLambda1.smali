.class public final synthetic Lorg/webrtc/Camera1Session$2$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/webrtc/Camera1Session$2;"
    method = "lambda$onPreviewFrame$0"
    proto = "([B)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/webrtc/Camera1Session$2;

.field public final synthetic f$1:[B


# direct methods
.method public synthetic constructor <init>(Lorg/webrtc/Camera1Session$2;[B)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/webrtc/Camera1Session$2$$ExternalSyntheticLambda1;->f$0:Lorg/webrtc/Camera1Session$2;

    iput-object p2, p0, Lorg/webrtc/Camera1Session$2$$ExternalSyntheticLambda1;->f$1:[B

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/webrtc/Camera1Session$2$$ExternalSyntheticLambda1;->f$0:Lorg/webrtc/Camera1Session$2;

    iget-object v1, p0, Lorg/webrtc/Camera1Session$2$$ExternalSyntheticLambda1;->f$1:[B

    invoke-static {v0, v1}, Lorg/webrtc/Camera1Session$2;->$r8$lambda$IaBojnBx0I01sdZaYVBja6mqHdg(Lorg/webrtc/Camera1Session$2;[B)V

    return-void
.end method
