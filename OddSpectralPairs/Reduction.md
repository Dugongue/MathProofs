# Removing a factor of two from odd spectral pairs

Write $C_d=\mathbf Z/d\mathbf Z$ with its usual duality. Throughout products we use the product pairing. For two sets $X,Y$ of the same positive cardinality $m$ in a finite abelian group, a **spectral pair** means that the matrix of characters on $X\times Y$, scaled by $1/\sqrt m$, is unitary. We identify the groups here with their duals by the indicated pairings.

**Theorem.** Let $p<q$ be odd primes, let $a,b\ge0$, and put $H=C_{p^a}\times C_{q^b}$. Let $X,Y$ form a spectral pair in $C_2\times H$ of odd size $m$. Assume at least one of
$$
 a\le1,\quad b\le1,\quad pq\nmid m,\quad m<pq^2.
 \tag{1}
$$
Then projection off $C_2$ is injective on both sets and their images form a spectral pair in $H$.

In particular $m\mid p^a q^b$, and there is a common tiling complement for all $X$ with the given $Y$. For example (1) handles every pair of size $kpq$ with $1\le k<q$, independently of both exponents. In this range only $k$ consisting entirely of powers of $p$ can occur.

The factor two matters in this problem. The argument of [Tan and Zhang, Theorem 2.3 and Remark 2.5](https://arxiv.org/pdf/2610.02218#page=6) for removing a prime absent from the cardinality uses an odd-prime hypothesis. For removal of an odd prime power see [*Fuglede's conjecture in the cyclic group of order $P^2Q^2R$*, Section 4.1](https://hexagonmath.org/pdf/2612.00680v2#page=7). We use the signed rectangles appearing in Section 3 of that work, and in the case of a single odd prime digit we invoke [*Fuglede's conjecture in three-prime cyclic groups with one odd prime of exponent one*, Lemma 5.1](https://hexagonmath.org/pdf/2612.09341v1#page=6). These results are preprints. This note is a partial result on the spectral-to-tiling direction of [ProofAtlas 471](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json).

## 1. Reductions

In any odd-size spectral pair in $C_2\times H$, no two points on either side have the same $H$ coordinate. Otherwise orthogonality would require the sum of an odd number of signs to be zero. Regard the first coordinate of a point as its colour. If one side uses just one colour, erasing both colour coordinates merely changes row or column phases.

Use induction on $a+b$. If one side, say $X$, has a fixed lowest digit in a primary coordinate $C_{\ell^d}$, translate and write this coordinate as $\ell x$. Project that coordinate of $Y$ modulo $\ell^{d-1}$. After this change the character matrix is unchanged up to column phases, so the projection is injective and we have a smaller spectral pair. Erasure of the colours downstairs gives the required result upstairs. Interchanging the sides is permitted by transposition.

An $\ell$-line is a coset of the order $\ell$ subgroup in the $\ell$ coordinate, all other coordinates fixed, including the colour. If $X$ is a union of $\ell$-lines for $\ell=p$ or $q$, then partition $Y$ by that lowest digit $j$. Orthogonality on any one complete line gives equal sizes $m/\ell$ of the parts, by Fourier inversion on $C_\ell$. In each part write the frequency as $j+\ell y$, replacing that coordinate by $y$ modulo $\ell^{d-1}$. In $X$ collapse the lines by projecting modulo $\ell^{d-1}$. Within a fixed part, column orthogonality is precisely that of the smaller pair because the summand in an inner product is constant along each line. Each smaller pair inherits at least one of (1), including when $\ell$ was the only prime dividing $m$ among $p,q$. By induction its columns remain orthogonal after colour erasure. Columns in different parts are then automatically orthogonal by the complete lines. This proves the reduction.

When $a=b=0$ there is nothing to show. With just one nontrivial odd coordinate, assume both colours and at least two lowest digits are used on each side. Then there are two points on $X$ of opposite colours with distinct lowest digits. Indeed if all opposite-colour pairs agreed there, that digit would be fixed. Their inner product says that the signed indicator of $Y$ vanishes at a primitive $\ell^d$-th root, with coefficients $+1,-1,0$ for colour zero, colour one, and absence. Divisibility by
$$
 \Phi_{\ell^d}(Z)=\sum_{u=0}^{\ell-1}Z^{u\ell^{d-1}}
$$
makes these coefficients constant along each top-digit line. Thus $Y$ is a union of $\ell$-lines, and the preceding reduction applies.

## 2. Monochromatic lines with two odd coordinates

We may assume $a,b\ge1$ and that on each side both colours occur and neither lowest odd digit is fixed. Call a pair of points *separated* if both lowest odd digits differ. On each side there is a separated pair. In fact any nonempty set without a separated pair has one lowest digit fixed, since any two different points in its image in $C_p\times C_q$ share a coordinate, and all others must share that same coordinate.

Every separated pair in $X$ forces a primitive mixed Fourier zero in $Y$ projected to $H$, for its ordinary indicator if the pair has the same colour and for its signed indicator otherwise. In either case the corresponding array $f(i,j)$ on the top $p$ and $q$ digits, with the shorter prefixes fixed, satisfies
$$
 f(i,j)=u_i+v_j
 \tag{2}
$$
for integral $u_i,v_j$. To see this, separate the powers of the two primitive roots according to their exponents modulo $p^{a-1}$ and $q^{b-1}$. The resulting products of powers form a basis over the field generated by the primitive $p$ and $q$ roots, by cyclotomic degrees. At each prefix pair, eliminate the last power in each of the two prime alphabets by the sum-zero relation. The remaining products are a rational basis. Thus every contrast
$$
 f(i,j)-f(i,q-1)-f(p-1,j)+f(p-1,q-1)
$$
vanishes, proving (2).

For the ordinary indicator (2) is binary, so at least one of the vectors in (2) is constant. The support is a disjoint union of parallel full lines within this array. For the signed indicator, if both vectors vary then each has range one since the sum has range at most two. There are two opposite nonempty rectangles of values $+1$ and $-1$, with zeros on the other two rectangles. Each axis splits into two nonempty sets of digits. On each axis at least one of these sets has size at least two. Thus this configuration in $Y$ gives two same-colour points differing just in the top $p$ digit and also such a pair for the top $q$ digit. Their orthogonality forces each lowest-digit marginal of $X$ to be uniform, by prime-order Fourier inversion.

But in that situation $X$ must have a same-colour separated pair. Otherwise each colour class would have a fixed lowest digit on some axis, so their union would have size at most $2m/p<m$. A same-colour separated pair gives (2) for the ordinary indicator as well, impossible on the two opposite rectangles. This excludes the configuration. In particular any opposite-colour separated pair in $X$ gives a decomposition of $Y$ into monochromatic full lines.

It remains possible that we know only the ordinary decomposition. If a line of length $\ell$ has both colours then, since $\ell$ is odd, it has both a same-colour pair and an opposite-colour pair. They force both the ordinary and signed lowest $\ell$-digit marginals of $X$ to be uniform. Thus each colour in $X$ occupies every lowest $\ell$-digit. There must be an opposite-colour separated pair in $X$. Indeed if all opposite-colour pairs differing in this digit agreed in the other lowest digit, any two points of one colour could be compared with a point of the other colour whose $\ell$-digit differs from both. This would fix the other lowest digit globally. We have therefore obtained the monochromatic decomposition in every case, possibly changing the directions of some lines. The argument applies to both sides.

## 3. Sizes

Suppose neither side is a union of lines of a single direction. Both sides then have uniform lowest-digit marginals on both axes by taking pairs in monochromatic lines on the other side. In particular $pq\mid m$.

If $b\ge2$, all lines in the decomposition of $X$ stay within one lowest $q$-digit class. In such a class write $U,V$ for the numbers of lines of lengths $p,q$ respectively. Uniformity gives
$$
 pU+qV=m/q .
$$
The right side is a multiple of $p$, so $p\mid V$. Choosing a class with $V>0$ yields $m/q\ge pq$. Thus $m\ge pq^2$.

Under (1) only the case with a single-digit odd coordinate can remain. Let that prime be $\ell$. Since $\ell\mid m$, the terminal-prime Lemma 5.1 cited above applies with residual group $C_2$ times the other prime power. It gives equal-size parts of size $m/\ell$ by the $\ell$-coordinate on each side, and **every** pair of parts from opposite sides forms a spectral pair on the residual group. Erase colours in all these smaller pairs by Section 1. For distinct columns in different parts, their inner product summed over one row part may depend on the part, so a check is needed.

Write $M_{ij}$ for the square horizontal character matrices after erasure, without the $\ell$ phases and with row and column digits $i,j$. Each is a scaled unitary. For a fixed column part $j$, two of its rows coming from different row parts need not be orthogonal. To assemble the matrices it suffices to know that $M_{ij}^*M_{ik}$ is independent of $i$ for all $j,k$.

Let the remaining odd coordinate be $C_{r^d}$. For each projected row or column part record the depths $s=1,\ldots,d$ at which at least one occupied residue mod $r^{s-1}$ has more than one occupied child mod $r^s$. If a part of size $h=m/\ell$ has $e$ such depths then $h\le r^e$. Each such depth forces a zero at order $r^{d+1-s}$ of the mask of every part on the opposite side after colour erasure. The distinct cyclotomic polynomials have product taking value $r^e$ at one, so $r^e\mid h$. Equality follows. Thus every branching depth splits every occupied parent into all $r$ children, and otherwise each occupied parent has just one child. The lists of depths are identical for all row parts, since a fixed column part has at most $e$ distinct prime-power zeros. In particular at any depth each occupied residue has the same odd multiplicity, independent of the row part.

Take columns in parts $j\ne k$. If the projected frequencies in $C_{r^d}$ coincide, the required horizontal inner product equals $h$ for every $i$. Otherwise let the order of their difference there be $r^s$. Before erasing colours, horizontal inner products are independent of $i$ by the primitive $\ell$-th root relation over the $r$-cyclotomic field. If the columns have the same colour, nothing changes. For opposite colours these horizontal inner products are the signed mask values of the row parts. If $s$ is a common branching depth, the ordinary values all vanish. Otherwise compare any two row parts. In each parent modulo $r^{s-1}$, the differences of their signed child counts must be constant over all children by the primitive $r^s$ relation. At most two children are occupied by their union, and $r\ge3$, so the constant is zero. Every occupied child has odd total count and hence nonzero signed count. Thus the two row parts have identical child support and identical ordinary counts at this depth. Their ordinary mask values agree. This proves the asserted independence.

Restoring the $\ell$ phases now gives zero inner product for columns in different parts by summing a nontrivial $\ell$-character over $i$. Within a part orthogonality already holds separately at each $i$. This completes the proof of the theorem.

## 4. A common complement and the real line

The two-primary spectral-to-tiling result of [Song and Wang, Theorem 1](https://arxiv.org/pdf/2611.38476#page=3) makes the projected $Y$ a tile. In particular $m\mid |H|$. By [the two-primary common-complement argument, Proposition 6.1](https://hexagonmath.org/pdf/2612.09341v1#page=7), all spectra of this projected tile have a common tiling complement $D$ in $H$. This includes every projected $X$ in the assertion. Since projection on $X$ is injective, $C_2\times D$ tiles with every original $X$ by unique addition. In the one-primary case the same assertion follows directly from the common branching depths established in Section 3, using a complement with precisely the other depths free.

For an application let $\Omega\subset\mathbf R$ have measure one and spectrum
$$
 \{\lambda_1,\ldots,\lambda_m\}+m\mathbf Z
$$
with distinct representatives modulo $m$. Suppose all differences $(\lambda_j-\lambda_1)/m$ belong to $\tfrac1N\mathbf Z$ with $N=2p^a q^b$, and $m$ is odd satisfying (1). Then $\Omega$ tiles by translations. Indeed on $0\le x<1/m$ put
$$
 A_x=\{a\in\mathbf Z:x+a/m\in\Omega\}.
$$
Orthogonality at nonzero multiples of $m$ and Fourier uniqueness give $|A_x|=m$ almost everywhere. At the other frequency differences the same argument gives
$$
 \sum_{a\in A_x}\exp(2\pi i a(\lambda_j-\lambda_k)/m)=0
 \qquad(j\ne k)
$$
almost everywhere. The required periodizations are integrable by the finite measure assumption. Thus projection modulo $N$ is injective on almost every fibre by invertibility of the character matrix, with a common spectrum of residues in the dual cyclic group. The Chinese remainder isomorphism uses the corresponding dual isomorphism on these residues. A common complement in $C_N$ lifts to a common complement in $\mathbf Z$ by taking all integer representatives, giving a translation set in $\mathbf R$ after division by $m$. The argument permits unbounded $\Omega$. For the background reduction of bounded spectral problems to cyclic ones see [Dutkay and Lai](https://arxiv.org/abs/1301.0814) and [Fu and Song](https://arxiv.org/abs/2607.19858).

