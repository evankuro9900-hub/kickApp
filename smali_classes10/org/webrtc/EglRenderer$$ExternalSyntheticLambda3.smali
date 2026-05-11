.class public final synthetic Lorg/webrtc/EglRenderer$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/webrtc/EglThread$RenderUpdate;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/webrtc/EglRenderer;"
    method = "lambda$swapBuffersOnRenderThread$6"
    proto = "(Lorg/webrtc/VideoFrame;JZ)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/webrtc/EglRenderer;

.field public final synthetic f$1:Lorg/webrtc/VideoFrame;

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Lorg/webrtc/EglRenderer;Lorg/webrtc/VideoFrame;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/webrtc/EglRenderer$$ExternalSyntheticLambda3;->f$0:Lorg/webrtc/EglRenderer;

    iput-object p2, p0, Lorg/webrtc/EglRenderer$$ExternalSyntheticLambda3;->f$1:Lorg/webrtc/VideoFrame;

    iput-wide p3, p0, Lorg/webrtc/EglRenderer$$ExternalSyntheticLambda3;->f$2:J

    return-void
.end method


# virtual methods
.method public final update(Z)V
    .locals 4

    .line 0
    iget-object v0, p0, Lorg/webrtc/EglRenderer$$ExternalSyntheticLambda3;->f$0:Lorg/webrtc/EglRenderer;

    iget-object v1, p0, Lorg/webrtc/EglRenderer$$ExternalSyntheticLambda3;->f$1:Lorg/webrtc/VideoFrame;

    iget-wide v2, p0, Lorg/webrtc/EglRenderer$$ExternalSyntheticLambda3;->f$2:J

    invoke-static {v0, v1, v2, v3, p1}, Lorg/webrtc/EglRenderer;->$r8$lambda$l6ig25XoI_uquAUJ8N8VEbcHbYA(Lorg/webrtc/EglRenderer;Lorg/webrtc/VideoFrame;JZ)V

    return-void
.end method
