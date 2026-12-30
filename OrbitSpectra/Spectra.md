# Catalyst ranks and the exact cost in factors

We assume Cross31, *Exact catalyst ranks for tensor products of arbitrary length*, Theorem 1. All statements concern products from its matching construction with a common polynomial system, specialized separately at each factor. Over a fixed principal ideal domain the spectrum consists of possible minimum nonzero matrix ranks in the fraction-field span of first-site slices of a returned catalyst. The input theorem identifies membership of $d$ with existence of a perfect matching in an $n$ by $n$ table. Cell $ij$ is available if the specialized equations admit a solution in matrices of size $d$. Length $n$ counts factors on each side.

## 1. Classification

**The spectra are exactly the ultimately periodic subsets of the positive integers closed under positive multiples. Each has one binary realization valid over every principal ideal domain.**

Write $D$ for the positive integers. Every cell label (set of available sizes) is additive by block sum. A nonempty additive set contains all sufficiently large multiples of its gcd and nothing outside those multiples. Indeed adjoin zero and reduce modulo its least positive element. Attained residues form a subgroup and from the least representative of each one can add arbitrary multiples of the modulus. This also proves finite generation. Take the union over permutations of intersections of labels to obtain necessity.

Conversely fix a threshold $N$ and period $P$. For each tail residue $r$ occurring, every multiple of $h=\gcd(r,P)$ at least $N$ belongs, since multiples of one representative attain every residue in that subgroup arbitrarily late. Take these additive tails and add $dD$ for each member $d<N$. For $k$ pieces use them as first row of a table of order $k$ with all other cells unrestricted. Use one empty cell for the empty spectrum.

Every finite table of additive labels is legitimate. For generators $a_1,\ldots,a_s$ impose matrix-unit relations for the product of matrix algebras of these orders, including zero cross-products and sum of diagonal units equal to the identity. Over the fraction field the diagonal idempotents split the space and opposite matrix units identify the summands within each block. Thus the size is a nonnegative combination of the orders. Direct sums of standard modules work integrally, allowing zero copies. Use $1=0$ for an empty cell. Gate the equations of cell $ij$ by multiplying their differences by $p_i q_j$ for one-hot row and column parameters. The input theorem gives binary factors.

## 2. Normal form preserving length

**Every realizing table can be replaced at the same order by one whose nonempty labels are**
$$
 B\cup\{d\ge N:g\mid d\},\qquad g\mid P,
$$
where $B$ consists of positive multiples of $g$ below $N$ and is closed under sums below $N$.

Keep empty cells. In other cells retain small members and take $g=\gcd(P,h)$ for the original cell gcd $h$. This enlarges labels and preserves additivity. For a permutation avoiding empty cells let $H$ be the lcm of its original gcds. Its intersection contained all sufficiently large multiples of $H$. Its new tail consists of multiples of $\gcd(P,H)$ by distributivity. Each such residue occurred arbitrarily late in the old intersection and therefore already belongs to the spectrum throughout the tail. Below threshold nothing changed. Conversely a table in this form need only agree on $1,\ldots,N+P-1$, since later tests repeat.

## 3. Two sharp length laws

**For pairwise coprime integers $a_1,\ldots,a_k>1$ the least length for $\bigcup_i a_i D$ is $\lceil 2\sqrt{k}\rceil-1$.**

Use the normal form with $N=1$ and period the product. Each nonempty label is a divisibility test. At size one there is no perfect matching. Hall's theorem gives a rectangle of $b$ rows and $n+1-b$ columns unavailable there. Every matching must cross it. No cell there accepts two different $a_i$, since its divisor would divide their gcd. Thus $k\le\lfloor(n+1)^2/4\rfloor$. Conversely choose a balanced such rectangle, place the $k$ tests separately inside, leave the remaining cells there empty and allow everything outside. Any one available inside cell extends to a matching by pairing remaining rectangle rows with outside columns and conversely.

**The largest minimum number of additive pieces at length $n$ is $n!$.** The permutation expansion gives the upper bound. Put distinct primes $p_{ij}$ on the cells as divisibility tests. All permutation products $D_\pi=\prod_i p_{i,\pi(i)}$ belong. An additive subset containing two distinct products contains every sufficiently large multiple of their gcd. Multiply that gcd by a sufficiently large prime outside the table. The result contains fewer than $n$ table primes and belongs to no permutation test. This contradiction proves sharpness and forces length at least $n$ for this example.

## 4. Complete intersection covers

Assume the multiplicity theorem stated by Claudemir Cavalcante in [Embedding Dimension and Multiplicity of Complete Intersection Numerical Semigroups](https://zenodo.org/records/21726931), v1. For embedding dimension $e\ge2$ it gives exactly the multiplicities $m\ge2^{e-1}$ for complete intersections. A numerical semigroup is a cofinite additive submonoid of the nonnegative integers. Multiplicity is the least positive member, embedding dimension counts minimal generators, and complete intersection means that $e-1$ relations generate the factorization congruence.

**Fix $e\ge2$. A nonempty spectrum $S$ is a finite union of scaled positive parts of such complete intersections of embedding dimension $e$ precisely when every $d\in S$ has a divisor $g$ satisfying**
$$
 d/g\ge2^{e-1},\qquad gj\in S\text{ for all sufficiently large }j.
$$
Necessity follows from a covering piece containing $d$. For each tail divisor $h$ in Section 1 take a complete intersection of multiplicity $m$ so large that $hm\ge N$. Scaling by $h$ covers all but finitely many members of that tail without leaving $S$.

For each remaining $d$ choose the indicated $g$, set $m=d/g$ and take a complete intersection generated minimally by $m,a_2,\ldots,a_e$. Replace it by
$$
 U=\langle m,L a_2,\ldots,L a_e\rangle
$$
for arbitrarily large $L$ coprime to $m$. The gcd stays one. An expression of $La_i$ by the others must use a multiple of $L$ copies of $m$, and division by $L$ contradicts original minimality. The least generator remains $m$. Multiply the first coordinate on both sides of each original relation by $L$. Two factorizations in $U$ have congruent first coordinates modulo $L$. Remove the common residue, divide first coordinates by $L$, connect by the old relations and lift the chain back, restoring the residue. This proves the complete intersection assertion. Positive members of $gU$ are multiples of $d$ or sufficiently large multiples of $g$, as required. Without the divisor condition one can always use cyclic pieces for the finite remainder.