.class public final Lcom/grocerydebts/LicenseCore;
.super Ljava/lang/Object;
.source "LicenseCore.java"


# static fields
.field private static final ALPHA:Ljava/lang/String; = "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static b32([B)Ljava/lang/String;
    .locals 8

    .line 15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 16
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    const-string v5, "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567"

    const/4 v6, 0x5

    if-ge v2, v1, :cond_1

    aget-byte v7, p0, v2

    shl-int/lit8 v4, v4, 0x8

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v4, v7

    add-int/lit8 v3, v3, 0x8

    :goto_1
    if-lt v3, v6, :cond_0

    add-int/lit8 v7, v3, -0x5

    shr-int v7, v4, v7

    and-int/lit8 v7, v7, 0x1f

    invoke-virtual {v5, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, -0x5

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 17
    :cond_1
    if-lez v3, :cond_2

    sub-int/2addr v6, v3

    shl-int p0, v4, v6

    and-int/lit8 p0, p0, 0x1f

    invoke-virtual {v5, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 18
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static derInt([B)[B
    .locals 5

    .line 45
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p0

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    if-ge v1, v2, :cond_0

    aget-byte v2, p0, v1

    if-nez v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 46
    :cond_0
    array-length v2, p0

    invoke-static {p0, v1, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    .line 47
    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_1

    array-length v1, p0

    add-int/2addr v1, v3

    new-array v1, v1, [B

    array-length v2, p0

    invoke-static {p0, v0, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object p0, v1

    .line 48
    :cond_1
    array-length v1, p0

    const/4 v2, 0x2

    add-int/2addr v1, v2

    new-array v1, v1, [B

    aput-byte v2, v1, v0

    array-length v4, p0

    int-to-byte v4, v4

    aput-byte v4, v1, v3

    array-length v3, p0

    invoke-static {p0, v0, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

.method public static deviceCode(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 38
    const-string v0, "-"

    :try_start_0
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "GDDEV1|"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "UTF-8"

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 39
    const/16 v1, 0xa

    invoke-static {p0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    .line 40
    invoke-static {p0}, Lcom/grocerydebts/LicenseCore;->b32([B)Ljava/lang/String;

    move-result-object p0

    .line 41
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v3, 0xc

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x10

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 42
    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 30
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 31
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 32
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    aget-char v3, p0, v2

    const/16 v4, 0x41

    if-lt v3, v4, :cond_1

    const/16 v4, 0x5a

    if-le v3, v4, :cond_2

    :cond_1
    const/16 v4, 0x32

    if-lt v3, v4, :cond_3

    const/16 v4, 0x37

    if-gt v3, v4, :cond_3

    :cond_2
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 33
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static rawToDer([B)[B
    .locals 6

    .line 51
    const/4 v0, 0x0

    const/16 v1, 0x20

    invoke-static {p0, v0, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    invoke-static {v2}, Lcom/grocerydebts/LicenseCore;->derInt([B)[B

    move-result-object v2

    const/16 v3, 0x40

    invoke-static {p0, v1, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    invoke-static {p0}, Lcom/grocerydebts/LicenseCore;->derInt([B)[B

    move-result-object p0

    .line 52
    array-length v1, v2

    const/4 v3, 0x2

    add-int/2addr v1, v3

    array-length v4, p0

    add-int/2addr v1, v4

    new-array v1, v1, [B

    const/16 v4, 0x30

    aput-byte v4, v1, v0

    array-length v4, v2

    array-length v5, p0

    add-int/2addr v4, v5

    int-to-byte v4, v4

    const/4 v5, 0x1

    aput-byte v4, v1, v5

    .line 53
    array-length v4, v2

    invoke-static {v2, v0, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v2, v2

    add-int/2addr v2, v3

    array-length v3, p0

    invoke-static {p0, v0, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

.method static unb32(Ljava/lang/String;)[B
    .locals 10

    .line 21
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    mul-int/lit8 v0, v0, 0x5

    const/16 v1, 0x8

    div-int/2addr v0, v1

    new-array v2, v0, [B

    .line 22
    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    move v6, v5

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v8, 0x0

    if-ge v3, v7, :cond_3

    .line 23
    const-string v7, "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567"

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-gez v7, :cond_0

    return-object v8

    .line 24
    :cond_0
    shl-int/lit8 v5, v5, 0x5

    or-int/2addr v5, v7

    add-int/lit8 v6, v6, 0x5

    .line 25
    if-lt v6, v1, :cond_2

    if-lt v4, v0, :cond_1

    return-object v8

    :cond_1
    add-int/lit8 v7, v4, 0x1

    add-int/lit8 v8, v6, -0x8

    shr-int v8, v5, v8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    aput-byte v8, v2, v4

    add-int/lit8 v6, v6, -0x8

    move v4, v7

    .line 22
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 27
    :cond_3
    if-ne v4, v0, :cond_4

    goto :goto_1

    :cond_4
    move-object v2, v8

    :goto_1
    return-object v2
.end method

.method public static verify(Ljava/lang/String;Ljava/lang/String;[B)Z
    .locals 5

    .line 58
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/grocerydebts/LicenseCore;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 59
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v2, 0x10

    if-eq v1, v2, :cond_0

    return v0

    .line 62
    :cond_0
    const-string v1, ""

    if-nez p1, :cond_1

    :goto_0
    goto :goto_1

    :cond_1
    :try_start_1
    const-string v2, "\\s"

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 64
    :goto_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x56

    const/4 v4, 0x1

    if-ne v2, v3, :cond_2

    const-string v2, "[A-Za-z0-9_-]{86}"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 65
    invoke-static {}, Ljava/util/Base64;->getUrlDecoder()Ljava/util/Base64$Decoder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object p1

    goto :goto_2

    .line 67
    :cond_2
    invoke-static {p1}, Lcom/grocerydebts/LicenseCore;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 68
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x68

    if-eq v1, v2, :cond_3

    return v0

    .line 69
    :cond_3
    invoke-static {p1}, Lcom/grocerydebts/LicenseCore;->unb32(Ljava/lang/String;)[B

    move-result-object p1

    if-eqz p1, :cond_6

    array-length v1, p1

    const/16 v2, 0x41

    if-ne v1, v2, :cond_6

    aget-byte v1, p1, v0

    if-eq v1, v4, :cond_4

    goto :goto_3

    .line 70
    :cond_4
    invoke-static {p1, v4, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    .line 72
    :goto_2
    array-length v1, p1

    const/16 v2, 0x40

    if-eq v1, v2, :cond_5

    return v0

    .line 73
    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "GDA1|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "|"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    array-length v1, p0

    add-int/2addr v1, v4

    invoke-static {p0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    array-length p0, p0

    aput-byte v4, v1, p0

    .line 74
    const-string p0, "EC"

    invoke-static {p0}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object p0

    new-instance v2, Ljava/security/spec/X509EncodedKeySpec;

    invoke-direct {v2, p2}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    invoke-virtual {p0, v2}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object p0

    .line 75
    const-string p2, "SHA256withECDSA"

    invoke-static {p2}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    invoke-virtual {p2, v1}, Ljava/security/Signature;->update([B)V

    .line 76
    invoke-static {p1}, Lcom/grocerydebts/LicenseCore;->rawToDer([B)[B

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/security/Signature;->verify([B)Z

    move-result p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return p0

    .line 69
    :cond_6
    :goto_3
    return v0

    .line 77
    :catch_0
    move-exception p0

    return v0
.end method
