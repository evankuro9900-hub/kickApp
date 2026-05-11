.class public final Lcom/google/android/gms/internal/fido/zzhu;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# static fields
.field public static final zza:[B


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 1
    const-string v0, "US-ASCII"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    .line 2
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    .line 3
    const-string v0, "ISO-8859-1"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    const/4 v0, 0x0

    new-array v1, v0, [B

    sput-object v1, Lcom/google/android/gms/internal/fido/zzhu;->zza:[B

    sget-object v1, Lcom/google/android/gms/internal/fido/zzhu;->zza:[B

    .line 4
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 5
    sget v1, Lcom/google/android/gms/internal/fido/zzht;->zza:I

    sget-object v3, Lcom/google/android/gms/internal/fido/zzhu;->zza:[B

    .line 6
    array-length v1, v3

    .line 7
    new-instance v2, Lcom/google/android/gms/internal/fido/zzhr;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/google/android/gms/internal/fido/zzhr;-><init>([BIIZLcom/google/android/gms/internal/fido/zzhs;)V

    .line 9
    nop

    .line 8
    :try_start_0
    invoke-virtual {v2, v0}, Lcom/google/android/gms/internal/fido/zzhr;->zza(I)I
    :try_end_0
    .catch Lcom/google/android/gms/internal/fido/zzhv; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 7
    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 9
    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
