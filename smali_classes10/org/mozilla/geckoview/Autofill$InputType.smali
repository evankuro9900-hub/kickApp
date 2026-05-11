.class public final Lorg/mozilla/geckoview/Autofill$InputType;
.super Ljava/lang/Object;
.source "Autofill.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autofill;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "InputType"
.end annotation


# static fields
.field public static final NONE:I = -0x1

.field public static final NUMBER:I = 0x1

.field public static final PHONE:I = 0x2

.field public static final TEXT:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static toString(I)Ljava/lang/String;
    .locals 5

    .line 108
    const/4 v0, 0x1

    add-int/2addr p0, v0

    .line 109
    const/4 v1, 0x4

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "NONE"

    aput-object v4, v2, v3

    const-string v3, "TEXT"

    aput-object v3, v2, v0

    const/4 v0, 0x2

    const-string v3, "NUMBER"

    aput-object v3, v2, v0

    const/4 v0, 0x3

    const-string v3, "PHONE"

    aput-object v3, v2, v0

    .line 111
    if-ltz p0, :cond_1

    if-lt p0, v1, :cond_0

    goto :goto_0

    .line 114
    :cond_0
    aget-object p0, v2, p0

    return-object p0

    .line 112
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method
