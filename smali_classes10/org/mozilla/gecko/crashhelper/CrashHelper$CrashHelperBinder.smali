.class Lorg/mozilla/gecko/crashhelper/CrashHelper$CrashHelperBinder;
.super Lorg/mozilla/gecko/crashhelper/ICrashHelper$Stub;
.source "CrashHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/crashhelper/CrashHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CrashHelperBinder"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Lorg/mozilla/gecko/crashhelper/ICrashHelper$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/crashhelper/CrashHelper-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/crashhelper/CrashHelper$CrashHelperBinder;-><init>()V

    return-void
.end method


# virtual methods
.method public start(Landroid/os/ParcelFileDescriptor;Ljava/lang/String;Landroid/os/ParcelFileDescriptor;)Z
    .locals 1

    .line 58
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    move-result p1

    invoke-virtual {p3}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    move-result p3

    .line 57
    invoke-static {v0, p1, p2, p3}, Lorg/mozilla/gecko/crashhelper/CrashHelper;->crash_generator(IILjava/lang/String;I)V

    .line 60
    const/4 p1, 0x0

    return p1
.end method
