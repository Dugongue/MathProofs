# Parity of a marginal and common complements on the line

We study one-dimensional Fuglede for periodic rational witnesses, allowing unbounded measurable sets. The key is to retain all conjugates of the same orthogonality equations when changing coefficient fields.

Let $p$ be an odd prime,
$$
 N=p^n s t,\quad m=p^v s,\quad 0\le v\le n,\quad n\ge1,
$$
with $s$ odd and $p,s,t$ pairwise coprime positive integers. Use Chinese remainder coordinates of $\mathbb Z_N$, with dual coordinates for the product character pairing. A spectral pair $(A,B)$ means a square matrix of characters of $B$ evaluated at $A$ with mutually orthogonal rows.

**Finite result.** For $B$ of size $m$, let $w$ count the residues modulo $p^n$ occurring an odd number of times in its first coordinate. If
$$
 w<p^{v+1}, \tag{1}
$$
then all sets $A$ forming spectral pairs with $B$ have a common tiling complement in $\mathbb Z_N$. This includes every $s<p$, regardless of the exponent of two in $t$. Conversely all sets of size $m$ with a fixed tiling complement have a common spectrum, even without (1).

Compare [Uyar's theorem](https://www.aliuyar.dev/math/fuglede-cyclic-groups-pnm-lean4/) with hypothesis $2^{v_2(t)}<p$, which also preserves spectral pairing on projection. Here we seek only the tiling conclusion. Our argument works directly for $t$ a power of two. Otherwise first invoke the odd prime power removal proposition in [§4.1 of the cyclic group preprint](https://hexagonmath.org/pdf/2612.00680v2), extending the [Tan–Zhang prime reduction](https://arxiv.org/abs/2610.02218). Each odd prime power in $t$ is coprime to $m$ and the remaining modulus, so this projects both sets injectively and preserves spectrality. The first marginal is unchanged. A complement after projection lifts by full inverse image since the projected summand from $A$ has a unique lift.

## Forward direction

Now $t=2^a$. Reduce the cyclotomic integers for $N$ into an algebraic closure of $\mathbb F_2$ at a prime above two. Roots of two-power order go to one, and the odd part retains its order since $X^{p^n s}-1$ remains separable. The row orthogonality identities reduce to the identity matrix, as $m$ is odd. Use inverse roots in the second factor of each inner product. In particular no two rows can agree after projection to the first two coordinates.

Let $b_j$ be the parity count of first coordinates of $B$ at $j$, and $b(X)=\sum_{j=0}^{p^n-1} b_j X^j$ over $\mathbb F_2$. Let $J$ consist of those $r=1,\ldots,n$ for which $\Phi_{p^r}$ divides $b$ over this field. If two different points of $A$ have the same $s$ coordinate and their first coordinates differ by an element of order $p^r$, then $r\in J$. Indeed apply every cyclotomic automorphism to the zero inner product **before reducing**. The two-power component disappears and the first component runs through all primitive roots of order $p^r$, proving divisibility even when the cyclotomic polynomial splits.

For each $r\in J$, reducing $b$ modulo $X^{p^r}-1$ gives a multiple of
$$
 \Phi_{p^r}(X)=\sum_{h=0}^{p-1} X^{h p^{r-1}}
$$
with multiplier of degree less than $p^{r-1}$ or zero. Thus in the residue tree read from the least significant digit, all $p$ children of each parent at that step have equal parity. Each odd parent has all children odd. At every other step an odd parent has at least one odd child. The root is odd, so $w\ge p^{|J|}$.

By (1), $|J|\le v$. Within any fixed $s$ coordinate, two first coordinates can first differ only at digit positions $D=\{n-r:r\in J\}$ numbered from zero. Branching gives at most $p^{|J|}$ possibilities. Since there are $s$ fibers and $m=p^v s$ rows, equality holds throughout.

Let $C$ be the numbers modulo $p^n$ with digits zero in positions $D$, arbitrary elsewhere. Then $C\times\{0\}\times\mathbb Z_t$ is the required complement. Nonzero differences from $C$ first differ outside $D$, so two representations cannot collide, and the sizes multiply to $N$.

## Reverse direction

If $A\oplus T$ tiles and a prime $q$ does not divide $|A|$, then $qA\oplus T$ tiles. Indeed in the group ring modulo $q$, convolve the tiling identity with $1_A^{*(q-1)}$. The right side is the all-ones vector by Fermat, and Frobenius on the left gives the dilated multiset convolved with $T$. Every count is at least one and their sum is $N$, proving the claim including injectivity. Iterate for composite dilations.

Apply dilation $t$ to $A$ and $s$ to $T$, as $|T|=p^{n-v}t$. Now $tA$ has last coordinate zero and $sT$ has middle coordinate zero. Fixing the middle and last coordinates independently gives a tiling of $\mathbb Z_{p^n}$ by each middle fiber of $tA$ and each last fiber of $sT$, taking only their first coordinates. All these sizes are $p^v$ and $p^{n-v}$ respectively by counting.

Fix one such complement fiber. Each $\Phi_{p^r}$ for $1\le r\le n$ must divide one of the two integer mask polynomials by Fourier orthogonality of the tiling. Each factor costs a factor $p$ at one. Thus exactly $v$ levels belong to the first summand, the same set $I$ for every fiber because the complement is fixed. Frequencies with arbitrary digits at positions $n-r$ for $r\in I$ and zero elsewhere form a common spectrum of size $p^v$, by the first differing digit. Multiply this frequency set by $t$ modulo $p^n$ to undo the spatial dilation and use all middle frequencies and zero last frequency. Distinct first frequencies give orthogonality separately on each fiber. Equal first frequencies and differing middle frequencies give cancellation by equal fiber sizes. This spectrum depends only on the complement and parameters.


## Passing to measurable sets

Let $\Omega\subset\mathbb R$ have measure $m/N$, and take representatives $B,T$ in the ordinary cyclic integer coordinates (dual and spatial respectively). The preceding assertions give

* If $B+N\mathbb Z$ is a spectrum of size $m$ per period and (1) holds, then $\Omega$ tiles by some $T/N+\mathbb Z$.
* If $\Omega$ tiles by $T/N+\mathbb Z$, then $\Omega$ has a spectrum $B+N\mathbb Z$.

Indeed write $A_x=\{j\in\mathbb Z:x+j/N\in\Omega\}$ for $0\le x<1/N$. These fibers are finite almost everywhere by integration. The tiling assertion means exactly that $A_x$ reduces injectively to a cyclic tile with complement $T$ almost everywhere, by testing all integer translates of $x$ in steps of $1/N$.

For spectrality use the fiber vectors indexed by $j\in A_x$ with entries $\exp(2\pi i b(x+j/N))$. Their pointwise Gram entries are integrable. Multiplying by all base characters $\exp(2\pi i N l x)$ and using orthogonality shows by Fourier uniqueness that the Gram matrix is $mI$ almost everywhere. The average fiber size is $m$, so the $m$ vectors are bases almost everywhere. Repeated residues would give equal rows, impossible. Conversely cyclic spectral pairs on the reduced fibers with no repetitions give these orthogonal bases. A function perpendicular to all the exponentials has zero inner product on almost every fiber with every basis vector by Fourier uniqueness again, proving completeness. The common choices above now apply, without a bound on the positions of the fibers.

For example $m=15$, $N=5^n\cdot3\cdot2^a$ with $n\ge1$ and arbitrary $a$ needs no check of (1), since $15<25$. The general measurable conjecture would require handling other size patterns and witnesses beyond the periodic rational ones used here. No periodicity or rationality theorem is assumed for arbitrary unbounded sets.
