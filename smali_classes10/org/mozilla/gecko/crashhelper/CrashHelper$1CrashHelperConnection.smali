.class Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;
.super Ljava/lang/Object;
.source "CrashHelper.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/crashhelper/CrashHelper;->createConnection(Landroid/os/ParcelFileDescriptor;Ljava/lang/String;Landroid/os/ParcelFileDescriptor;)Landroid/content/ServiceConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CrashHelperConnection"
.end annotation


# instance fields
.field mBreakpadFd:Landroid/os/ParcelFileDescriptor;

.field mMinidumpPath:Ljava/lang/String;

.field mServerFd:Landroid/os/ParcelFileDescriptor;


# direct methods
.method public constructor <init>(Landroid/os/ParcelFileDescriptor;Ljava/lang/String;Landroid/os/ParcelFileDescriptor;)V
    .locals 0

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    iput-object p1, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;->mBreakpadFd:Landroid/os/ParcelFileDescriptor;

    .line 79
    iput-object p2, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;->mMinidumpPath:Ljava/lang/String;

    .line 80
    iput-object p3, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;->mServerFd:Landroid/os/ParcelFileDescriptor;

    .line 81
    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 2

    .line 85
    invoke-static {p2}, Lorg/mozilla/gecko/crashhelper/ICrashHelper$Stub;->asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/crashhelper/ICrashHelper;

    move-result-object p1

    .line 87
    :try_start_0
    iget-object p2, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;->mBreakpadFd:Landroid/os/ParcelFileDescriptor;

    iget-object v0, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;->mMinidumpPath:Ljava/lang/String;

    iget-object v1, p0, Lorg/mozilla/gecko/crashhelper/CrashHelper$1CrashHelperConnection;->mServerFd:Landroid/os/ParcelFileDescriptor;

    invoke-interface {p1, p2, v0, v1}, Lorg/mozilla/gecko/crashhelper/ICrashHelper;->start(Landroid/os/ParcelFileDescriptor;Ljava/lang/String;Landroid/os/ParcelFileDescriptor;)Z
    :try_end_0
    .catch Landroid/os/DeadObjectException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 93
    :catch_0
    move-exception p1

    .line 94
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 88
    :catch_1
    move-exception p1

    .line 92
    const-string p1, "GeckoCrashHelper"

    const-string p2, "The crash helper process died before we could start the service"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    :goto_0
    nop

    .line 96
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    .line 101
    return-void
.end method
