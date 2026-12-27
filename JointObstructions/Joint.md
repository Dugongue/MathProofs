# Prescribing every joint failure at arbitrarily late precision

A list of tests on a common witness has a simplicial complex of successful sublists. There are two issues. How much information is lost by replacing a joint class by all its individual projections? Which complexes can occur even when the individual tests are very regular?

## The exact loss under restriction

Let $X$ be an abelian group of allowed corrections, with maps $d_i:X\to Y_i$. For a finite set $S$ put $d_S=(d_i)_{i\in S}$ and take cohomology in degrees zero and one,

$$
K_S=\ker d_S,\qquad C_S=\operatorname{coker}d_S .
$$

Given data $y_i$, the joint test is vanishing of $[y_S]\in C_S$. For any cover by two possibly overlapping sets $U,V$ there is an exact sequence

$$
0\longrightarrow K_{U\cap V}/(K_U+K_V)
\longrightarrow C_{U\cup V}
\longrightarrow C_U\oplus C_V
\longrightarrow C_{U\cap V}\longrightarrow0.
$$

The last map is difference of restrictions and is onto by extending data by zero. When two classes agree on the overlap, adjust one representative by a common correction on its side to make them agree literally, then glue. For a class vanishing on both sides choose witnesses $x_U,x_V$. Their difference lies in $K_{U\cap V}$ and is well defined modulo $K_U+K_V$. It vanishes there exactly when the witnesses can be made equal. Every such difference $z$ occurs by gluing $d_U z$ to zero. These constructions prove exactness and give the first arrow explicitly.

This computation covers, for instance, translations shared by several equation graphs. For the correction of an approximate equivariant map $f:M\to M'$ modulo $p^j$, use $X=\operatorname{Hom}(M,p^j M')$ over $\mathbb Z_p$. Take as tests the conjugation differences and the restrictions to marked $N_i$ followed by projection modulo $N_i'$, with right sides obtained by applying those operations to $f$. A common witness $x$ makes $f-x$ equivariant and sends every mark into its target. Equality of marks requires the additional rank and torsion checks in [Flags](Flags.md). Shared equivariance equations may be included in both sides of every cover.

## Optimal rank for arbitrary additive failure patterns

Fix a finite complex $\mathcal K$ on $V$ containing every singleton, with nonempty collection $\mathcal H$ of minimal nonfaces. Set $h=\max_{H\in\mathcal H}|H|$. With $X=\mathbb Z^r$ and arbitrary finite abelian targets the smallest rank realizing $\mathcal K$ by the tests above is **exactly $h-1$**.

For necessity, take a minimally failing set of size $s$. Some primary component already fails, since different primes can be combined coordinatewise by the Chinese remainder theorem. Write its prime as $p$ and take $p^a$ killing the targets there. Choose $x_i$ solving all tests of the set except $i$. It must fail $i$. Subtract $x_s$ from $x_1,\ldots,x_{s-1}$ and evaluate the differences on the first $s-1$ tests. The resulting vectors have disjoint singleton supports and nonzero entries. The image of $(\mathbb Z/p^a)^r$ therefore contains a subgroup with $p$-torsion dimension $s-1$. By the elementary divisors of a finite abelian group this dimension cannot exceed $r$.

For sufficiency assign different primes to the minimal nonfaces. For $H$ of size $s$, prescribe the first $s-1$ coordinates of the witness to be zero modulo its prime and prescribe their sum to be one, one equation per vertex in $H$. Any proper sublist is soluble. Bundle the equations at each vertex into one target. The Chinese remainder theorem combines the solutions. The simplex itself requires rank zero.

**Sharp tradeoff with the number of primes.** Suppose the minimal nonfaces $H_1,\ldots,H_a$ are disjoint and allow at most $b\ge1$ target primes. The exact rank is the least possible largest bin sum when distributing the integers $|H_j|-1$ among $b$ bins. More generally the same expression is a lower bound for any disjoint subcollection inducing no further minimal nonfaces on its union, and an upper bound when all minimal nonfaces are packed, even with overlaps.

For the upper bound use a prime per bin, disjoint coordinate intervals within a bin and the same coordinate space across bins. For the lower bound assign each forbidden set in the indicated subcollection to a prime witnessing its failure. Fix one bin. Omit one vertex per assigned set, obtaining a face on their union after the omissions. Fix one witness for that face. For each retained vertex swap it with the omitted vertex in its own set. This new face has a witness which at the chosen prime must fail the removed test, since otherwise that entire set would pass there. Subtract the fixed witness and restrict to the original retained tests at that prime. The resulting vectors have disjoint singleton supports, so the primary rank argument bounds the whole bin sum by $r$.

For example disjoint triangles in the Euler application below cost two coordinates with unrestricted primes, but $2a$ coordinates for $a$ triangles at a single prime. This concerns all additive presentations with finite targets, not only ones built from the displayed equations.

## Integral subgroups with the same rational type

Fix **one** prime $p$, a positive depth $k$ and arbitrary positive integers $w_H$. There are two lists of primitive submodules $N_i,N_i'$ of the same free $\mathbb Z_p$-module, with the following properties.

* Their images coincide modulo $p^k$ and one rational automorphism aligns the entire lists.
* For every $S\subseteq V$, an integral automorphism aligns exactly the requested marks in the sense of satisfying all requests in $S$ if and only if $S\in\mathcal K$.
* For $L_S=\sum_{i\in S}N_i$ put $a(S)=\operatorname{length}((M/L_S)_{\rm tors})$ and similarly $a'(S)$. Then

$$
a'(S)-a(S)=\sum_{H\subseteq S,\ H\in\mathcal H} w_H.
$$

In particular Boolean inversion recovers every hidden weight. There is no cancellation between the joint defects.

**Construction.** Use an independent block of dimension $s$ for each ordered minimal nonface $H=(i_1,\ldots,i_s)$. In that block give the first $s-1$ labels the lines generated by the first $s-1$ basis vectors. Give the final label the line generated by

$$
v_b=e_1+\cdots+e_{s-1}+p^b e_s ,
$$

where $b=k$ in the first list and $b=k+w_H$ in the second. Other labels give zero. Sum the contributions for each label across blocks. All individual marks are direct summands. Scaling the last basis vector in each block by $p^{w_H}$ gives the rational identification.

Every proper subset of these $s$ columns extends to an integral basis. If the final column is present, use a missing first coordinate as unit pivot. Thus any face admits a blockwise integral alignment. With all columns present the quotient of the block is cyclic of length $b$. Summing these lengths gives the formula and excludes every nonface even for automorphisms mixing blocks. In fact for any depth $l>k$ the corresponding difference of logarithmic orders of the quotients modulo $p^l$ is

$$
\sum_{H\subseteq S,\ H\in\mathcal H}\min(w_H,l-k),
$$

since free ranks agree. Every failure becomes visible at the very next level.

**Actual point subgroups.** Take any abelian variety over a number field with a rational point of infinite order. By finite generation choose a point generating a free direct summand of the point group. In the power with one factor per basis vector, realize the integral columns above by integer multiples and sums of these coordinate points. Take the indicated subgroups before completion. The remaining free and torsion summands are common to the two lists and add identical terms to every quotient length after completion. Basis changes on the displayed summand extend by the identity. Thus the result holds for actual subgroups of points under automorphisms of the completed point module. The ambient variety is the same on the two sides and can be fixed as $k$ varies. All labeled Kummer images agree through level $k$ because corresponding generators differ by $p^k$ times actual points. Even the ambient Selmer groups with all coefficient maps through that level are identical. This is a limitation on truncated marked observations, with no finiteness assumption on the Tate–Shafarevich group. It is not a statement about automorphisms of varieties.

## Transfer to finite orbits, widths and Euler data

Over any finite field take the same blocks, replacing $p^b$ by zero in the first list and one in the second. Give each label the ordered list of its contributed vectors. A single linear automorphism aligns every vector for the requested labels precisely on faces. Proper sublists extend to bases blockwise and the dimension of the joint span jumps by one per completed minimal nonface. This is an instance of the tuple comparison in [Transport](Transport.md), over a prime field using the identity functor and treating each label as a bundle of entries.

For the very same $\mathcal K$, [Branching](Branching.md), Theorem 1 realizes the successful sets by simultaneous minimum leaf widths on any binary tree. Only three rational channels are needed when the number ring can vary. Thus the additive rank bound cannot be inferred from the largest individual cut rank.

There is a direct application to the support test of [Cycles](Cycles.md). For a simple graph take $\mathcal K$ to be its induced forests. Its minimal nonfaces are precisely the chordless cycles. Call $W$ a candidate when the Euler coefficient indexed by $V\setminus W$ passes the cycle-cover necessity test there. The inclusion-minimal candidates are exactly the chordless cycles. Indeed any candidate contains a cycle, hence a shortest, chordless one, which is itself a candidate. Thus a set contains no candidate precisely when its induced graph is a forest. The constructions above give the exact same test by integral comparison, finite orbit comparison, additive solvability and free widths. For a cyclic graph the optimal additive rank equals the longest chordless cycle length minus one.

This last equivalence concerns the downward closed guarantee obtained from the support theorem. It does not assert that a candidate coefficient is nonzero, or that numerical Euler lengths determine a marked integral configuration. The arithmetic motivation comes from OpenAI, *Synthetic arithmetic cohomology I. Construction and Riemann–Roch* and *II. Comparison to Galois cohomology*, December 25, 2026. Only the Euler application uses the synthetic frame results.
