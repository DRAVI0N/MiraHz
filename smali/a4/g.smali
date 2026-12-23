.class public La4/g;
.super La4/b;
.source ""

# interfaces
.implements La4/f;
.implements Le4/d;


# instance fields
.field public final j:I

.field public final k:I


# direct methods
.method public constructor <init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 8

    and-int/lit8 v0, p6, 0x1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    move v7, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    move v7, v0

    :goto_0
    move-object v2, p0

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v2 .. v7}, La4/b;-><init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Z)V

    iput p1, p0, La4/g;->j:I

    shr-int/lit8 p1, p6, 0x1

    iput p1, p0, La4/g;->k:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, La4/g;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    check-cast p1, La4/g;

    invoke-virtual {p0}, La4/b;->a()Le4/c;

    move-result-object v1

    invoke-virtual {p1}, La4/b;->a()Le4/c;

    move-result-object v3

    invoke-static {v1, v3}, Lx/d;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1
    iget-object v1, p0, La4/b;->g:Ljava/lang/String;

    iget-object v3, p1, La4/b;->g:Ljava/lang/String;

    .line 2
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 3
    iget-object v1, p0, La4/b;->h:Ljava/lang/String;

    iget-object v3, p1, La4/b;->h:Ljava/lang/String;

    .line 4
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget v1, p0, La4/g;->k:I

    iget v3, p1, La4/g;->k:I

    if-ne v1, v3, :cond_1

    iget v1, p0, La4/g;->j:I

    iget v3, p1, La4/g;->j:I

    if-ne v1, v3, :cond_1

    .line 5
    iget-object p0, p0, La4/b;->e:Ljava/lang/Object;

    iget-object p1, p1, La4/b;->e:Ljava/lang/Object;

    .line 6
    invoke-static {p0, p1}, Lx/d;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v2

    :goto_0
    return v0

    :cond_2
    instance-of v0, p1, Le4/d;

    if-eqz v0, :cond_4

    .line 7
    iget-object v0, p0, La4/b;->d:Le4/a;

    if-nez v0, :cond_3

    .line 8
    sget-object v0, La4/k;->a:La4/l;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    iput-object p0, p0, La4/b;->d:Le4/a;

    goto :goto_1

    :cond_3
    move-object p0, v0

    .line 10
    :goto_1
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_4
    return v2
.end method

.method public hashCode()I
    .locals 2

    invoke-virtual {p0}, La4/b;->a()Le4/c;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, La4/b;->a()Le4/c;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 1
    :goto_0
    iget-object v1, p0, La4/b;->g:Ljava/lang/String;

    .line 2
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    .line 3
    iget-object p0, p0, La4/b;->h:Ljava/lang/String;

    .line 4
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    add-int/2addr p0, v1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    iget-object v0, p0, La4/b;->d:Le4/a;

    if-nez v0, :cond_0

    .line 2
    sget-object v0, La4/k;->a:La4/l;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3
    iput-object p0, p0, La4/b;->d:Le4/a;

    move-object v0, p0

    :cond_0
    if-eq v0, p0, :cond_1

    .line 4
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 5
    :cond_1
    iget-object v0, p0, La4/b;->g:Ljava/lang/String;

    const-string v1, "<init>"

    .line 6
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "constructor (Kotlin reflection is not available)"

    goto :goto_0

    :cond_2
    const-string v0, "function "

    invoke-static {v0}, La/b;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 7
    iget-object p0, p0, La4/b;->g:Ljava/lang/String;

    const-string v1, " (Kotlin reflection is not available)"

    .line 8
    invoke-static {v0, p0, v1}, Ls/b;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method
