# How many finite étale schemes have the same localizations?

Two finite étale schemes over $\mathbb Q$ are companions if they are isomorphic over every completion, including the reals. Count global isomorphism classes and include the original scheme. The splitting field is the smallest field over which all geometric points are rational.

**Theorem.** Let $A(n)$ be the maximum companion count for a degree $n$ finite étale scheme over $\mathbb Q$. Then

$$
\log A(n)=\tfrac14 n\log n+O(n).
$$

For the lower bound one may use disjoint unions of spectra of totally real biquadratic fields with at most three extra rational points. Within each union, every two fields intersect in $\mathbb Q$. Every class in the construction can be realized as the full scheme of lines on a smooth surface of degree $n+1$ in $\mathbb P^3_{\mathbb Q}$ for $n\ge 3$. Thus the same asymptotic holds for the maximum number of pairwise nonisomorphic, everywhere locally isomorphic line schemes of degree $n$ on such surfaces.

The local isomorphisms in the last assertion concern the schemes of lines alone.

## The common character

Use the equivalence between finite étale schemes and finite continuous Galois sets. For two companions pass to a common finite Galois splitting field. At each unramified prime the two actions have the same fixed point count for Frobenius. By the Chebotarev density theorem their permutation characters agree. The kernel consists exactly of elements with character value $n$. Consequently the two minimal splitting fields inside a fixed algebraic closure agree.

Conversely, if every decomposition group in a common splitting field is cyclic, equality of characters suffices. For a cyclic group the fixed point counts of the powers of a generator recover the number of cycles of each length by divisor inversion. This gives an isomorphism of the restricted sets at each place.

## Counting subgroups from a representation

Let $G$ be any finite group and $V$ a complex representation of dimension $n$. Write $B_m$ for the number of subgroups $H$ of index $m$ for which $\mathbb C[G/H]$ embeds in $V$. Count actual subgroups, including conjugates. We claim

$$
B_m\le 2m^{\lceil\log_2(2n)\rceil}.
$$

Indeed $H$ is the pointwise stabilizer of $V^H$, since this fixed space contains the image of the basis vector of the coset $H$.

Choose a unitary structure on $V$. Draw $t$ independent uniform elements of $H$, and intersect their fixed spaces. In $W=(V^H)^\perp$ the expected dimension of the intersection is at most $n2^{-t}$. To see the one-step estimate, let $U\subset W$ be the intersection so far. For a uniform $h\in H$, the mean operator on $W$ is zero. Summing over an orthonormal basis of $U$ gives

$$
\mathbb E_h\Vert (1-h)|_U\Vert_{\rm HS}^2=2\dim U.
$$

Every singular value is at most two, so the mean rank is at least $\dim U/2$. Its kernel in $U$ is exactly the next intersection. Iterating gives the claim.

For $t=\lceil\log_2(2n)\rceil$, with probability at least one half the intersection in $V$ equals $V^H$. Now draw the tuple uniformly in $G^t$. With probability at least $m^{-t}/2$ it lies in $H^t$ and recovers $H$ as the pointwise stabilizer of the intersection. Recovery events for distinct subgroups are disjoint, proving the bound.

We also need a second estimate for small indices. Let $\Omega(m)$ count prime factors with multiplicity. Then

$$
B_m\le C_m n^{\Omega(m)}
$$

for constants depending only on $m$. Induct on $m$, the case $m=1$ being immediate. Choose a nontrivial irreducible constituent $E$ of $\mathbb C[G/H]$. There are at most $n$ choices up to isomorphism in $V$. Its image group has order at most $m!$, since the action factors through the coset permutation group. Moreover $E^H\ne0$ by Frobenius reciprocity. Hence $K=H\ker(G\to\operatorname{GL}(E))$ is proper in $G$, since otherwise $E$ would have a nonzero $G$-fixed vector. For fixed $E$ there are at most $2^{m!}$ possibilities for $K$, by passage to the image group. For each such $K$, the orbit of $H$ under $K$ in $G/H$ embeds $\mathbb C[K/H]$ into $V|_K$. Now $[K:H]$ is a proper divisor of $m$, so induction gives the result.

Consequently for $2\le m\le n$ we have $B_m\le C m^2 n^{a_m}$ with an absolute $C\ge1$ and

$$
1\le a_m\le 1+m/4.
$$

For $2\le m\le7$ use $a_m=\Omega(m)$ and absorb finitely many constants. For $m\ge8$ use $a_m=\log_2 m$, with equality in the upper inequality at eight and smaller derivative thereafter.

## From orbits to actions

Fix a permutation character of degree $n$ and take $V$ to be its complex representation. Every orbit contributes an embedded subrepresentation, so there are at most $B_m$ types of orbits of size $m$.

Suppose the orbit multiplicities by size are $k_m$, with $\sum m k_m=n$. The singleton orbits are determined. For $m\ge 2$ with $k_m>0$ the number of multisets of the required size is bounded above by

$$
\binom{B_m+k_m-1}{k_m}
\le (2e C m^2 n^{a_m}/k_m)^{k_m},
$$

since $k_m\le n\le n^{a_m}$. The logarithm of the product of these bounds is at most

$$
\sum_{m\ge2} k_m(a_m-1)\log n+
\sum_{m\ge2,\ k_m>0} k_m\log(n/k_m)+O(n).
$$

Here $\sum k_m\log m\le n$. The first sum is at most $\tfrac14 n\log n$ by the estimate on $a_m$. For the second use $\log x\le x$ with $x=n2^{-m}/k_m$ to get

$$
k_m\log(n/k_m)\le k_m m\log 2+n2^{-m}.
$$

This costs $O(n)$ in total. Even counting all compositions in place of partitions gives at most $2^n$ choices for the profile. This proves the uniform upper bound and also ensures that a maximum exists.

## Many different packings with identical support

Put $k=\lfloor n/4\rfloor$ and take a binary vector space $V$ with $4n\le N=|V|<8n$. Form unordered collections of $k$ two-dimensional subspaces with pairwise zero intersection. At each step the forbidden nonzero points number at most $3k\le 3N/16$. Of the $(N-1)(N-2)$ ordered independent pairs $(x,y)$, at most $3(3k)(N-2)$ have one of $x,y,x+y$ forbidden. Each plane accounts for six pairs. Thus for all sufficiently large $n$ there are at least $cN^2$ choices at every step for an absolute $c>0$. The number of collections is at least

$$
(cN^2)^k/k!.
$$

There are at most $2^N$ choices for the union of their nonzero points. A single union therefore supports at least $\exp(\tfrac14 n\log n-O(n))$ collections.

Realize $V$ as the character group of a totally real multiquadratic extension $L/\mathbb Q$ all of whose decomposition groups are cyclic. For $r=\dim V$, choose distinct primes $p_1,\ldots,p_r$, each congruent to $1$ modulo $8$ and all earlier primes, using Dirichlet's theorem. Adjoin their square roots. Independence of their square classes gives degree $2^r$. By quadratic reciprocity and Hensel's lemma each other prime in the list is a square at $p_i$. At $2$ all are squares, as they are at the real place. Elsewhere the extension is unramified, proving the assertion.

For an abelian group, the regular action of a quotient has each complex linear character of that quotient once. For each chosen plane use the orbit of the quotient by its annihilator in $\operatorname{Gal}(L/\mathbb Q)$ and add $n-4k$ fixed points to the resulting union of orbits. The trivial character occurs $k+n-4k$ times. All nontrivial constituents occur once on the chosen support and zero times elsewhere. Hence all these schemes are companions. Distinct collections give different orbit decompositions by double annihilation in finite abelian duality, since each orbit determines its stabilizer even as absolute Galois sets. Pairwise zero intersection of the planes says precisely that the corresponding biquadratic subfields intersect trivially over $\mathbb Q$. This completes the count.

## Surfaces

In fact every degree $n\ge3$ finite étale $\mathbb Q$-scheme $T$ occurs in the stated degree. Embed $T$ in $\mathbb P^1$ by the primitive element theorem for finite étale algebras over an infinite field (choose an element separating all geometric points). On a split smooth quadric $Q=\mathbb P^1\times\mathbb P^1$ in $\mathbb P^3$ set $Z=T\times\mathbb P^1$. Work with all degree $d=n+1$ forms vanishing on $Z$.

Their restrictions to $Q$ are the equation of $Z$ times the complete system of bidegree $(1,d)$, by surjectivity of restriction from projective space using $H^1(\mathbb P^3,\mathcal O(d-2))=0$. This residual system is base point free and a general member is smooth and irreducible by Bertini since it is very ample. In particular it contains no ruling line. Thus the only geometric lines on $Q$ lying on the general surface are those in $Z$.

Off $Q$ the system has no base points since it contains every multiple of the quadric equation of the indicated degree. Bertini gives smoothness away from $Z$. Along each geometric line of $Z$, which is disjoint from all the others, the first derivatives normal to the line span both conormal directions at every point. Indeed multiples of the quadric equation supply one direction, and a restriction with residual factor nonzero there supplies the other. Singularity at a specified point therefore imposes two independent linear conditions, so varying the point in $Z$ still leaves a proper incidence locus.

For a geometric line outside $Q$ (meaning one not contained in it), the multiples of the quadric equation alone restrict to a space of dimension $d-1$. For $d\ge6$ this exceeds the dimension four of the Grassmannian of lines. In the remaining degrees, and equally in general, the full restriction has dimension $d+1-s$, where $s$ is the length of intersection of the line with $Z$. Indeed modulo the multiples already used one restricts to the length two intersection with $Q$. The residual system separates every length two subscheme by very ampleness, and multiplication by the equation of $Z$ on this intersection has image of dimension $2-s$. For $s=0,1,2$ the families of lines have dimensions at most $4,3,2$, respectively. The last bound follows because a line meeting $Z$ in length two must meet two distinct skew components, and is determined by those two points. Thus in every case the codimension exceeds the parameter dimension for $d\ge4$. The closure of the incidence image is proper.

All the required open conditions hold simultaneously over $\mathbb Q$ by density of rational points in a projective space. On the resulting smooth surface each geometric line has normal bundle $\mathcal O_{\mathbb P^1}(2-d)$ by adjunction. Its Hilbert tangent space vanishes. The family $Z$ consequently identifies $T$ with the entire scheme of lines, including its scheme structure. $\square$
