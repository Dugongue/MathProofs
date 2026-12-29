# Exact degrees for integral isomorphism of sparse matrix completions

For a number field $K$, write $\mathcal O_K$ for its ring of integers. The difference between isomorphism over $K$ and isomorphism over $\mathcal O_K$ can grow exponentially in the side lengths of binary rank-two completion patterns. We give an exact rule for isomorphism, also for products, and construct a single totally real field at each degree that realizes all possible identifications simultaneously.

## Statement

Fix $n\ge2$. Put
$$
 \Gamma_n=(\mathbb Z/n)^\times/\{1,-1\}.
$$
There are partial rectangular matrices with entries zero, one and independent blanks indexed by the invertible residues $a$ modulo $n$. Use $X_a$ for the completion scheme cut out by all minors of order three. Each pattern has a prescribed identity of order two, at most four prescriptions per row and column, and $O(\log n)$ rows and columns with absolute implied constants. The patterns have the same dimensions and the same separate isomorphism types of zero and one graphs. The following hold.

1. The $X_a$ are all isomorphic over every field, over every $\mathbb Z_p$, and as functors on finite commutative rings. Each has an integral point.
2. For a characteristic-zero domain $R$, put
$$
 U_R=\{[a]\in\Gamma_n : \ a\equiv u\pmod{nR}\text{ for some }u\in R^\times\}.
$$
If $n$ is invertible in $R$ this means $U_R=\Gamma_n$. Two products of the $X_a$ are isomorphic over $R$ exactly when their index multisets agree in $\Gamma_n/U_R$ **up to independent inversion**. This holds after adjoining any common affine space and split torus factors.
3. Suppose $\Gamma_n$ is cyclic, as for prime powers. For each $d\ge1$, replace $U_R$ in the preceding rule by $\Gamma_n[d]$, the subgroup killed by $d$. The resulting test is necessary and sufficient for isomorphism over the integers of **some** number field of degree $d$. There exists one totally real field of degree $d$ realizing the rule for every comparison at once. It can be required to be linearly disjoint from any prescribed finite extension of $\mathbb Q$.

For general $n$ the possible degrees for a single pair $X_a,X_b$ are precisely the union of the multiples of the orders of $[a/b]$ and $[ab]$ in $\Gamma_n$. Total reality and linear disjointness are possible for each degree in this union.

The rule in part 3 concerns existence at a given degree. Part 2 gives the finer criterion in any specified field's ring of integers.

## 1. Algebras of rank five

For an integer representative $a$ prime to $n$ consider the lattice
$$
 I_a=\{(x,y)\in\mathbb Z^2 : x\equiv ay\bmod n\}.
$$
Use the graded algebra $B_a=\mathbb Z\oplus I_a\oplus I_{a^2}$ in degrees zero, one and two. Multiply two degree-one entries coordinatewise, and let all products in higher degrees vanish. In the bases
$$
 v=(a,1),\quad w=(n,0),\qquad z=(a^2,1),\quad t=(n,0)
$$
of the two positive layers the products are
$$
 v^2=z,\qquad vw=at,\qquad w^2=nt .
$$
This is associative. The second layer is the square of the augmentation ideal because $\gcd(a,n)=1$. The table is a presentation once all other products of two positive generators are specified as zero. Indeed every word reduces to the displayed basis and those basis elements are independent in the constructed algebra.

Apply [Sparse rank-two completions](SparseJets.md), Theorem 1. It gives schemes
$$
 X_a\simeq\operatorname{Spec}(B_a)\times\mathbb A^h\times\mathbb G_m^s .
$$
To check the size and synchronization assertions, use $1\le a<n$ and the same length binary expansions padded by initial zeros. Produce each multiple of $t$ by starting at zero and repeating a doubling followed by addition of either $t$ or zero. The remaining multiplication table has bounded length. In the cycle construction each gate uses constantly many labels and occurrences. The only variation is the routing of a fixed slot to $t$ or zero in each binary addition. The two corresponding trees can each be provisioned for all those slots. The reference labels and the original generators need at most logarithmically many leaves in total, and the intermediate values have bounded use each. A tree with a given list of leaf types takes linear size, by subdividing pendant edges for the desired parity. The unused leaves receive the private witnesses of the cited proof. This gives common parameters and the stated bounds.

Over $\mathbb Z_p$ with $p\mid n$, multiplication of the first coordinate of $I_1$ by $a$, and of the first coordinate in degree two by $a^2$, identifies $B_1$ with $B_a$. At all other primes the congruence disappears. These isomorphisms apply to fields of positive characteristic by reduction, and the congruence also disappears over every field of characteristic zero. Choosing the local identifications once and using the canonical primary decomposition of finite rings gives natural isomorphisms of the finite ring functors. The augmentations give the integral points.

## 2. Necessity and sufficiency over a domain

We first explain why passage to products and smooth parameters introduces no additional identifications. Let $R$ be as in the statement and let $F$ be its fraction field. Over $R$ each positive layer is its indicated congruence module in $R^2$, by the explicit bases and the absence of $n$-torsion. In a product the nilradical is the ideal generated by the positive layers. It is nilpotent with reduced quotient the smooth factor. Its associated graded algebra over that quotient is the original graded tensor product extended to the smooth factor, since all factors are generated in degree one. Any isomorphism induces one of the reductions and of these graded algebras. Evaluate at an $R$-point of the reduced source and its image. Thus we get an isomorphism of graded tensor products over $R$.

Over $F$, a vector of degree one has cube zero precisely when it is supported on at most one factor. A nonzero vector in a single factor has nonzero square by coordinatewise multiplication over $F$, and two nonzero components $x_i,x_j$ would give the nonzero term $3x_i^2\otimes x_j$ in its own multidegree. The individual degree-one summands are therefore the maximal linear subspaces of this cube-zero locus, since $F$ is infinite. For the empty product the degree-one space vanishes. Intersecting the recovered subspaces with the original $R$-module recovers the integral summands, since they are direct summands. Their squares recover the corresponding degree-two layers. Hence the factors must match as graded algebras over $R$.

Within a single factor over $F$ the product of two degree-one vectors is zero exactly when their coordinate supports are disjoint. A degree-one vector has a nonzero annihilator in degree one exactly on the union of the two coordinate axes. Thus the matching linear map is diagonal or antidiagonal over $F$. Both coordinate projections of $I_a\otimes R$ are $R$, since $a,n$ are coprime. Consequently both nonzero entries of the matching matrix must be units in $R$.

A diagonal map with entries $u,v$ carries $I_a$ over $R$ onto $I_b$ over $R$ exactly when $ua\equiv bv\bmod nR$, by applying it to $(a,1)$ and using its inverse. A coordinate swap first replaces $a$ by its inverse modulo $n$. These conditions are exactly the two alternatives of part 2. Conversely any such map extends to the square layer by applying the same permutation and squaring its multipliers. This constructs the graded isomorphism and proves the criterion. The subgroup $U_R$ is well defined by multiplication of units and inversion modulo $nR$.

## 3. Exactly which congruences lift to global units?

**Lemma.** An invertible residue $a$ modulo $n$ lifts to a unit modulo $n\mathcal O_K$ in some number field $K$ of degree $d$ if and only if $a^d\equiv\pm1\bmod n$. Here lifting means that a unit of $\mathcal O_K$ lies in $a+n\mathcal O_K$. The field may be totally real and linearly disjoint from a given number field $F_0$.

Necessity follows by taking the norm of a unit. On an integral basis, multiplication by the unit is congruent to $a$ times the identity modulo $n$. Its determinant is $\pm1$.

For sufficiency choose $\epsilon\in\{1,-1\}$ with $a^d\equiv\epsilon\bmod n$. For $d=1$ there is nothing more to prove. Assume $d\ge2$. Seek a monic degree $d$ polynomial $f$ over $\mathbb Z$ satisfying
$$
 (-n)^d f(-a/n)=\epsilon.
$$
The leading term contributes $a^d$ and the greatest common divisor of the coefficients of the remaining unknowns is $n$, since among them are $-na^{d-1}$ and $(-n)^d$. An integral solution therefore exists. Adding any multiple of $(nY+a)$ of degree at most $d-1$ preserves the evaluation.

Choose a prime $\ell\equiv1\bmod 2d$ unramified in $F_0$ and prime to $n$, by Dirichlet's theorem. Both signs are $d$th powers in its residue field, so choose $b\in\mathbb Z$ with $(a+nb)^d\equiv\epsilon\bmod\ell$. We may impose
$$
 f(Y)\equiv (Y-b)^d\bmod\ell.
$$
Indeed the difference has degree at most $d-1$ and is divisible modulo $\ell$ by $nY+a$ by the common evaluation. Lift the quotient and modify $f$ accordingly. Next add a suitable integer multiple of $\ell(nY+a)$ to arrange that $f(b)$ is divisible by $\ell$ exactly once. This works because $nb+a$ is nonzero modulo $\ell$.

Choose a monic integral polynomial $Q$ of degree $d-2$ with distinct real roots all different from $-a/n$, using $1$ at degree zero. Add
$$
 t\ell^2(nY+a)Q(Y)
$$
for a sufficiently large positive integer $t$. This keeps every condition. There are now at least $d-1$ distinct real roots, one near each simple real root of $(nY+a)Q(Y)$, by the change of sign on small disjoint intervals and domination at their endpoints. The translated polynomial $f(Y+b)$ is Eisenstein at every prime of $F_0$ above $\ell$, since $\ell$ is unramified. Thus $f$ is irreducible over $F_0$ and over $\mathbb Q$, and separability and conjugate pairing force the last root to be real as well.

If $\theta$ is a root, $K=\mathbb Q(\theta)$ has the required degree, total reality and linear disjointness. The integral element $a+n\theta$ has norm $(-n)^df(-a/n)=\epsilon$, proving the lemma.

For a single comparison apply the lemma to $a/b$ or $ab$. For simultaneous comparisons the norm bound gives $U_{\mathcal O_K}\subseteq\Gamma_n[d]$. If $\Gamma_n$ is cyclic, lift a representative of a generator of $\Gamma_n[d]$ using the lemma. Then the reverse inclusion holds for that one field. This proves part 3.

## 4. The size of the gap

For $n=2^j$ with $j\ge3$, the class of $5$ has order $2^{j-2}$. Indeed $5$ is one modulo four so no power is minus one modulo $2^j$. Also $\nu_2(5^{2^k}-1)=k+2$ by successive squaring, since the other factor is two modulo four at each step. Odd powers preserve this valuation. This accounts for the whole quotient group by its size.

Consequently $X_1,X_5$ agree over every field and every finite ring, yet the least degree giving an isomorphism over a ring of integers is $2^{j-2}$, with both matrix sides $O(j)$. For these moduli the same construction supplies exponentially many integral isomorphism classes with the same local functor. The exact product test prevents even passage to equal positive powers from reducing the required degree for this pair. Every positive integer $d$ occurs as a least degree as well. For $d\ge3$ take $n=2^d-1$ and the class of $2$, since $2^k+1<n$ for $1\le k<d$. For two take $n=5$ and the class of $2$, and equality already gives one.

## Context

The recovery of factors uses the cube-zero locus of [the field-extension construction](FieldExtensions.md). Here the generic algebras are already split and the distinction is integral. A related use of norms to transfer congruences occurs in the anonymous project *gln*, [NormCongruence](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AnabelianGeometry/Foundations/ClassFieldTheory/HeckeCharacterPullback/NormCongruence.lean). The determinant and polynomial arguments above supply both directions of the unit criterion directly. This is an informal proof.
