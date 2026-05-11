.class public Lorg/mozilla/geckoview/Autofill$NodeData;
.super Ljava/lang/Object;
.source "Autofill.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autofill;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NodeData"
.end annotation


# instance fields
.field callback:Lorg/mozilla/gecko/util/EventCallback;

.field final id:I

.field node:Lorg/mozilla/geckoview/Autofill$Node;

.field value:Ljava/lang/String;


# direct methods
.method constructor <init>(ILorg/mozilla/geckoview/Autofill$Node;)V
    .locals 0

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 139
    iput p1, p0, Lorg/mozilla/geckoview/Autofill$NodeData;->id:I

    .line 140
    iput-object p2, p0, Lorg/mozilla/geckoview/Autofill$NodeData;->node:Lorg/mozilla/geckoview/Autofill$Node;

    .line 141
    return-void
.end method


# virtual methods
.method public getId()I
    .locals 1

    .line 160
    iget v0, p0, Lorg/mozilla/geckoview/Autofill$NodeData;->id:I

    return v0
.end method

.method public getValue()Ljava/lang/String;
    .locals 1

    .line 150
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$NodeData;->value:Ljava/lang/String;

    return-object v0
.end method
