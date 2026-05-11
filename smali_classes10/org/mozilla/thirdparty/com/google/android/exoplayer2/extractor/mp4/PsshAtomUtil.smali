.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil;
.super Ljava/lang/Object;
.source "PsshAtomUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil$PsshAtom;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "PsshAtomUtil"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static buildPsshAtom(Ljava/util/UUID;[B)[B
    .locals 1
    .param p0, "systemId"    # Ljava/util/UUID;
    .param p1, "data"    # [B

    .line 41
    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil;->buildPsshAtom(Ljava/util/UUID;[Ljava/util/UUID;[B)[B

    move-result-object v0

    return-object v0
.end method

.method public static buildPsshAtom(Ljava/util/UUID;[Ljava/util/UUID;[B)[B
    .locals 8
    .param p0, "systemId"    # Ljava/util/UUID;
    .param p1, "keyIds"    # [Ljava/util/UUID;
    .param p2, "data"    # [B

    .line 56
    const/4 v0, 0x0

    if-eqz p2, :cond_0

    array-length v1, p2

    goto :goto_0

    :cond_0
    move v1, v0

    .line 57
    .local v1, "dataLength":I
    :goto_0
    add-int/lit8 v2, v1, 0x20

    .line 58
    .local v2, "psshBoxLength":I
    if-eqz p1, :cond_1

    .line 59
    array-length v3, p1

    mul-int/lit8 v3, v3, 0x10

    add-int/lit8 v3, v3, 0x4

    add-int/2addr v2, v3

    .line 61
    :cond_1
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 62
    .local v3, "psshBox":Ljava/nio/ByteBuffer;
    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 63
    const v4, 0x70737368    # 3.013775E29f

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 64
    if-eqz p1, :cond_2

    const/high16 v4, 0x1000000

    goto :goto_1

    :cond_2
    move v4, v0

    :goto_1
    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 65
    invoke-virtual {p0}, Ljava/util/UUID;->getMostSignificantBits()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 66
    invoke-virtual {p0}, Ljava/util/UUID;->getLeastSignificantBits()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 67
    if-eqz p1, :cond_3

    .line 68
    array-length v4, p1

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 69
    array-length v4, p1

    :goto_2
    if-ge v0, v4, :cond_3

    aget-object v5, p1, v0

    .line 70
    .local v5, "keyId":Ljava/util/UUID;
    invoke-virtual {v5}, Ljava/util/UUID;->getMostSignificantBits()J

    move-result-wide v6

    invoke-virtual {v3, v6, v7}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 71
    invoke-virtual {v5}, Ljava/util/UUID;->getLeastSignificantBits()J

    move-result-wide v6

    invoke-virtual {v3, v6, v7}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 69
    .end local v5    # "keyId":Ljava/util/UUID;
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 74
    :cond_3
    if-eqz p2, :cond_4

    array-length v0, p2

    if-eqz v0, :cond_4

    .line 75
    array-length v0, p2

    invoke-virtual {v3, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 76
    invoke-virtual {v3, p2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 78
    :cond_4
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    return-object v0
.end method

.method public static isPsshAtom([B)Z
    .locals 1
    .param p0, "data"    # [B

    .line 88
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil;->parsePsshAtom([B)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil$PsshAtom;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static parsePsshAtom([B)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil$PsshAtom;
    .locals 12
    .param p0, "atom"    # [B

    .line 157
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;

    invoke-direct {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;-><init>([B)V

    .line 158
    .local v0, "atomData":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->limit()I

    move-result v1

    const/16 v2, 0x20

    const/4 v3, 0x0

    if-ge v1, v2, :cond_0

    .line 160
    return-object v3

    .line 162
    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->setPosition(I)V

    .line 163
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 164
    .local v2, "atomSize":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v4

    add-int/lit8 v4, v4, 0x4

    if-eq v2, v4, :cond_1

    .line 166
    return-object v3

    .line 168
    :cond_1
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v4

    .line 169
    .local v4, "atomType":I
    const v5, 0x70737368    # 3.013775E29f

    if-eq v4, v5, :cond_2

    .line 171
    return-object v3

    .line 173
    :cond_2
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readInt()I

    move-result v5

    invoke-static {v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/Atom;->parseFullAtomVersion(I)I

    move-result v5

    .line 174
    .local v5, "atomVersion":I
    const/4 v6, 0x1

    if-le v5, v6, :cond_3

    .line 175
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unsupported pssh version: "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v6, "PsshAtomUtil"

    invoke-static {v6, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    return-object v3

    .line 178
    :cond_3
    new-instance v7, Ljava/util/UUID;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLong()J

    move-result-wide v8

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readLong()J

    move-result-wide v10

    invoke-direct {v7, v8, v9, v10, v11}, Ljava/util/UUID;-><init>(JJ)V

    .line 179
    .local v7, "uuid":Ljava/util/UUID;
    if-ne v5, v6, :cond_4

    .line 180
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v6

    .line 181
    .local v6, "keyIdCount":I
    mul-int/lit8 v8, v6, 0x10

    invoke-virtual {v0, v8}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->skipBytes(I)V

    .line 183
    .end local v6    # "keyIdCount":I
    :cond_4
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v6

    .line 184
    .local v6, "dataSize":I
    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->bytesLeft()I

    move-result v8

    if-eq v6, v8, :cond_5

    .line 186
    return-object v3

    .line 188
    :cond_5
    new-array v3, v6, [B

    .line 189
    .local v3, "data":[B
    invoke-virtual {v0, v3, v1, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/ParsableByteArray;->readBytes([BII)V

    .line 190
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil$PsshAtom;

    invoke-direct {v1, v7, v5, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil$PsshAtom;-><init>(Ljava/util/UUID;I[B)V

    return-object v1
.end method

.method public static parseSchemeSpecificData([BLjava/util/UUID;)[B
    .locals 4
    .param p0, "atom"    # [B
    .param p1, "uuid"    # Ljava/util/UUID;

    .line 137
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil;->parsePsshAtom([B)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil$PsshAtom;

    move-result-object v0

    .line 138
    .local v0, "parsedAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil$PsshAtom;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 139
    return-object v1

    .line 141
    :cond_0
    if-eqz p1, :cond_1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil$PsshAtom;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil$PsshAtom;)Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 142
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UUID mismatch. Expected: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", got: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil$PsshAtom;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil$PsshAtom;)Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PsshAtomUtil"

    invoke-static {v3, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    return-object v1

    .line 145
    :cond_1
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil$PsshAtom;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil$PsshAtom;)[B

    move-result-object v1

    return-object v1
.end method

.method public static parseUuid([B)Ljava/util/UUID;
    .locals 2
    .param p0, "atom"    # [B

    .line 101
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil;->parsePsshAtom([B)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil$PsshAtom;

    move-result-object v0

    .line 102
    .local v0, "parsedAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil$PsshAtom;
    if-nez v0, :cond_0

    .line 103
    const/4 v1, 0x0

    return-object v1

    .line 105
    :cond_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil$PsshAtom;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil$PsshAtom;)Ljava/util/UUID;

    move-result-object v1

    return-object v1
.end method

.method public static parseVersion([B)I
    .locals 2
    .param p0, "atom"    # [B

    .line 118
    invoke-static {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil;->parsePsshAtom([B)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil$PsshAtom;

    move-result-object v0

    .line 119
    .local v0, "parsedAtom":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil$PsshAtom;
    if-nez v0, :cond_0

    .line 120
    const/4 v1, -0x1

    return v1

    .line 122
    :cond_0
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil$PsshAtom;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/mp4/PsshAtomUtil$PsshAtom;)I

    move-result v1

    return v1
.end method
