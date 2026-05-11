.class Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;
.super Ljava/lang/Object;
.source "GeckoHlsPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/GeckoHlsPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RendererController"
.end annotation


# instance fields
.field private final mEnableA:Z

.field private final mEnableV:Z

.field final synthetic this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;


# direct methods
.method constructor <init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;ZZ)V
    .locals 0

    .line 101
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    iput-boolean p2, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;->mEnableV:Z

    .line 103
    iput-boolean p3, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;->mEnableA:Z

    .line 104
    return-void
.end method


# virtual methods
.method isAudioRendererEnabled()Z
    .locals 1

    .line 111
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;->mEnableA:Z

    return v0
.end method

.method isVideoRendererEnabled()Z
    .locals 1

    .line 107
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$RendererController;->mEnableV:Z

    return v0
.end method
