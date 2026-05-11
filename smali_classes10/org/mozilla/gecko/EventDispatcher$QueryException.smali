.class public Lorg/mozilla/gecko/EventDispatcher$QueryException;
.super Ljava/lang/Exception;
.source "EventDispatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/EventDispatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "QueryException"
.end annotation


# instance fields
.field public final data:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 231
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 232
    iput-object p1, p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;->data:Ljava/lang/Object;

    .line 233
    return-void
.end method
