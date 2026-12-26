# Uniform descent of division points outside group translates

Informal proof. The theorem below uses classical inputs and is independent of the recent logarithmic independence assertions. It addresses the denominator problem that arises when replacing a finitely generated subgroup in logarithmic incidence by its entire division hull.

## Uniform theorem

Let $K$ be a number field and let
$$
0\longrightarrow V\longrightarrow G\xrightarrow{\pi} A\longrightarrow0
$$
be a commutative vector extension of an abelian variety over $K$, including the case $V=0$. Let $\mathcal X\subset S\times G$ be closed, with $S$ of finite type over $K$. Fix $D\ge1$.

There is a **single integer** $M>0$ working for every extension $F/K$ of degree at most $D$, every $s\in S(F)$, and every $x\in X_s(\overline K)$ for which some positive multiple lies in $G(F)$. At least one of the following holds.

* A translate of a positive-dimensional connected algebraic subgroup through $x$ lies in $X_s$ over $\overline K$.
* $[M]x\in G(F)$.

In particular all points in the second case have degree at most $D M^{2\dim A}$ over $K$. The multiple is independent of the subgroup under study, of the fibre, and of the original denominator. We assert existence without effective size bounds.

### 1. Uniformly long progressions

For a closed family $\mathcal Y\subset S\times G$ call a point special in its fibre if it lies on such a translate. There are integers $l\ge2,B\ge1$ such that whenever
$$
y,\ y+u,\ \ldots,\ y+(l-1)u\in Y_s
$$
and $y$ is not special, $u$ has finite order at most $B$.

Indeed the closed conditions $y+[j]u\in Y_s$, imposed successively for $j\ge0$ on $S\times G\times G$, stabilize by Noetherianity. Thus the displayed initial segment forces the whole forward progression. Its closure is a translate of an algebraic subgroup: the closure of the nonnegative multiples is stable under translation by $u$ with equality by the descending chain condition on successive translates, so contains the negative multiples as well.

For fixed $(s,y)$ the resulting closed set of steps contains all nonnegative multiples of each of its elements. At a nonspecial point all steps must be torsion. This fibre is zero dimensional: over $\mathbb C$ a positive-dimensional variety has uncountably many points whereas the torsion of $G$ is countable. Specialness here is unchanged by algebraically closed base extension. To see this directly, if a positive-dimensional translate exists after extension, spread its subgroup, identity, group laws and containment over a finitely generated algebra over the original algebraically closed field. Shrink the base to preserve dimension and the subgroup and containment identities, then take a closed point and the identity component. The zero-dimensional fibres have uniformly bounded cardinality by finite type (restrict the projection to its quasi-finite locus and use a finite stratification by finite maps). Since every multiple of the step is in the same fibre this bounds its order.

### 2. Progressions of power residues

For fixed $c,l\ge1$ there is $B_0$ such that for every integer $n\ge1$ there is an integer $d$ with $\gcd(d,n)\le B_0$ and
$$
1+jd\in ((\mathbb Z/n)^\times)^c\qquad(0\le j<l).
$$
For every sufficiently large prime $p$, color $1,\ldots,p-1$ by coset of the group of $c$-th powers modulo $p$. At most $c$ colors occur. By van der Waerden's theorem there is an ordinary monochromatic progression of length $l$ with nonzero step modulo $p$ (take $l\ge2$). Divide by its first term modulo $p$. For $p\nmid c$ these power residues lift for any lift of the normalized step by Hensel's lemma. At each of the finitely many remaining primes take a step $p^{e_p}$ with $e_p>2v_p(c)$ so every term has a $c$-th root near one. Combine the steps modulo the prime powers in $n$. The product of the exceptional $p^{e_p}$ is a valid $B_0$.

### 3. The Galois cocycle

We use the homothety theorem of Serre in the form recalled by [Baldi, Richard and Ullmo, Manin–Mumford in arithmetic pencils, Theorem 2.1.1](https://ullmo.ihes.fr/publications/maninmumford.pdf#page=7). The image on all torsion of $A$ contains the $c$-th powers of the homotheties for some $c$. It suffices to use the simultaneous statement at each finite level and compactness. This holds uniformly over the fields $F$ in the theorem after multiplying $c$ by $D!$, by the permutation action on cosets of a subgroup of index at most $D$. Projection identifies $G[n]$ with $A[n]$ equivariantly because multiplication by $n$ on $V$ is bijective. All torsion statements therefore apply to $G$ too.

Write $\sigma x-x=z_\sigma$ for $\sigma\in\operatorname{Gal}(\overline K/F)$. This is a torsion-valued cocycle killed by the original denominator. On the kernel of the torsion action it is a homomorphism, and every element of its image is a step of a whole progression in $X_s$ starting at $x$, by taking powers of $\sigma$. At a nonspecial $x$, Step 1 kills all these differences by a common multiple $b$, for instance the factorial of its order bound. The cocycle for $y=[b]x$ thus factors through the torsion image. Denote the factored cocycle by $f$.


Choose a central scalar $\lambda$ in this image with $\lambda-1=e u$ in $\widehat{\mathbb Z}$ for a positive integer $e$ and a profinite unit $u$. Indeed for $p>c+1$ choose a unit whose $c$-th power is not one modulo $p$. For the other finitely many primes use $(1+p)^c$, whose difference from one has finite valuation. These choices are uniform in $F$.

The commuting-element identity for the cocycle gives
$$
(\lambda-1) f(\sigma)=(\sigma-1) f(\lambda).
$$
Thus with $T=u^{-1}f(\lambda)$ one has
$$
[eb]x=R+T,\qquad R\in G(F),\qquad T\in G_{\rm tors}.
$$
This is the central-element argument often called Sah's lemma. It uses no Kummer openness for a chosen point.

### 4. Descent

Multiplication by any positive integer on $G$ is a finite étale isogeny of degree the corresponding integer to the power $2\dim A$. For example factor by its finite torsion kernel and use surjectivity and the invertible differential. To avoid any ambiguity about which lift belongs to the original fibre, we construct a progression of actual conjugates by a finite coloring. Let $l,B$ be the original constants for $\mathcal X$, and let $k$ be the cardinality of $G[eb]$. Take $L$ so that every $k$-coloring of $0,\ldots,L-1$ has a monochromatic progression of length $l$ by van der Waerden. For $n$ the order of $T$, take $d$ from Step 2 with length $L$. By the homothety theorem each
$$
R+[1+jd]T\quad (0\le j<L)
$$
is a Galois conjugate over $F$ of $[eb]x$. Choose as lift $x_j$ the corresponding conjugate of $x$, and choose $w$ with $[eb]w=[d]T$. Color $j$ by $x_j-x-[j]w\in G[eb]$. On a monochromatic progression with positive step $h<L$ the actual lifts form a progression of length $l$ with step $[h]w$. Its starting point is nonspecial since it is a conjugate of $x$ in the same fibre. Step 1 shows that $[h]w$ has order at most $B$. Hence $[hd]T$ does too, and
$$
n\le B\gcd(n,hd)\le B L B_0.
$$
Taking $M=eb(B L B_0)!$ proves descent. The field degree bound follows from the degree of multiplication. The coloring is essential to preserve incidence through the original point in a reducible or self-intersecting image.

## An unconditional curve consequence

Let $C$ be an irreducible closed curve in $G_{\overline{\mathbb Q}}$ that is not a group translate. Let $\Gamma\subset G(\overline{\mathbb Q})$ be finitely generated with projection injective on $\Gamma$ modulo torsion. Then
$$
C(\overline{\mathbb Q})\cap\Gamma^{\rm div}\quad\text{is finite},\qquad
\Gamma^{\rm div}=\{x:[n]x\in\Gamma\text{ for some }n>0\}.
$$

Choose a number field defining the data and the generators. No point on the curve is special. Descent puts the $M$-multiples of all the points in $G(K)$. Projection on $A$ is injective on $\Gamma^{\rm div}$ because the vector kernel has no torsion and contains no nonzero element of $\Gamma$. The group of $M$-multiples of the intersection generates a subgroup of $G(K)\cap\Gamma^{\rm div}$, which injects into the finitely generated group $A(K)$ by Mordell–Weil. Take lifts under $[M]$ of finitely many generators and include $G[M]$ to obtain a single finitely generated subgroup containing the intersection and defined over a number field $E$.

The projected curve cannot be constant if the intersection has more than one point. Its normalization thus has projective completion of genus at least one, since a rational curve maps constantly to an abelian variety. Every finitely generated subgroup is integral outside a finite set of places on a group model, by spreading out the group and its generators. If the normalization is noncomplete, Siegel's theorem gives finiteness. More explicitly use a closed model of the curve inside the group and spread out its finite normalization morphism. Smooth integral points lift integrally by properness of that finite morphism, and the singular points are finite. If the normalization is complete of genus at least two, use Faltings's theorem. In genus one a morphism from the complete elliptic curve to $G$ is a translate of a homomorphism by rigidity, excluded by hypothesis.

In particular the conclusion applies to the division hull of a single point with nontorsion projection. For a point with torsion projection one must take care with vertical multiples. When the generator is torsion itself the entire division hull consists of torsion and projection is injective as well. The theorem makes no unrestricted assertion for groups with nonzero vertical directions.
