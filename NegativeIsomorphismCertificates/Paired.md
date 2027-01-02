# Pinning a comparison by overlapping orbits

We give a sufficient condition for unique certificates of both comparison answers, including an exact count of the maps. All group certificates needed by the condition concern **individual** objects. No certificate is required for a group exchanging the objects. The method allows exponential orbit sizes.

Use finite graphs with optional vertex colors, or dense trilinear forms in three ordered spaces of positive dimension over a common explicit finite field $k=\mathbb F_q$. The field uses a binary prime and a polynomial basis. Choose ordinary invertible maps or require determinant one in each slot, throughout both the comparisons and the self-comparisons. A comparison from $X$ to $Y$ satisfies
$$
 Y(g_1x,g_2y,g_3z)=X(x,y,z).
$$
We consider well-formed inputs of matching format. Format mismatches can be handled separately by returning zero. All polynomial bounds refer to the explicit bit length.

## 1. The overlap test

Order the vertices on each side, or take a sequence of basis vectors in the three spaces on each side with matching slot sequence. Fix these choices by a polynomial-time rule. Denote the paired points by $(v_i,w_i)$, $1\le i\le t$. Let $G_i,H_i$ be the respective self-groups fixing the first $i-1$ points, and $C_i$ the comparisons satisfying the first $i-1$ matches. Write
$$
 a_i=|G_i v_i|,\qquad b_i=|H_i w_i|.
$$
Assume available lower bounds $A_i\le a_i$, $B_i\le b_i$, and upper bounds
$$
 U_i\ge |C_i v_i|,\qquad
 W_i\ge |C_i v_i\ \cup\ H_i w_i|.
$$
These bounds must be sound even if the current prescribed matches are impossible.

**Theorem.** Process the following tests in order.

1. If $U_i<A_i$, return zero.
2. If $W_i<A_i+B_i$, prescribe $v_i\mapsto w_i$ and continue.
3. Otherwise the test is inconclusive.

After all matches, check the single prescribed map directly, including the determinant requirements if present. Its legality is equivalent to the existence of an original comparison. On success the original number of maps is $\prod_i a_i$.

Indeed, if $c\in C_i$, then $C_i=cG_i=H_i c$. Its images of $v_i$ form a single $H_i$-orbit of size $a_i$. This proves the first rule. For the second, that orbit and $H_i w_i$ would have union of size $a_i+b_i$ if disjoint. Thus $w_i$ is attained. Conversely every extension is a current comparison. Iteration proves the assertion, since the final pointwise stabilizer is trivial and every nonempty original comparison set is a coset of $G_1$.

One can interchange the sides at any step or use both tests, with a fixed priority. In particular either cross upper bound can prove impossibility. Known unequal self-orders at a prefix also prove impossibility there. Propagate only the decisions backwards. The number of maps after extra matches can be much smaller than the original count.

**Complexity statement.** Fix polynomial-time procedures producing the bounds, possibly using self-data with unambiguous certificates. For each requested datum the verifier must have at most one accepting word on every input, with a correct answer whenever it accepts. The domain requires successful verification of the requested data and no inconclusive step. It is a total language in $\mathsf{UP}$, as are its intersections with comparison and with noncomparison. Indeed replay the specified procedure with one record for each request, padding uniquely. The first divergence between two accepting computations would give two words at one request. A failed request has no valid transcript. If exact initial source order is requested as well, the same transcript yields the exact count on this domain, including zero. For bare decisions one can use any certified lower bounds, even from visible subgroups. No test here assumes a general negative comparison verifier.

For graphs one may use a verified self-group table on each side and compute all prefix orbits by permutation stabilizers. For an explicit choice of certificates see [complete tables, §6](../UniqueComparison/Coverage.md). An elementary cross cover consists of vertices with matching refined colors after giving matched pins fresh corresponding colors and refining both graphs together by neighbor counts. Take its size and the size of its union with the target orbit. More generally one can exclude each candidate image separately by the bounded-degree contradiction test there, applied to the cross equations. The same method tests arbitrary ordered tuples of fixed length by listing candidate tuples. To use tuples, pin every entry of a matched tuple, require that the combined list determines the map, and use its orbit size at each step. The proof above is unchanged.

## 2. A rank constraint over large fields

For tensors regard the slot at step $i$ as a pencil. Write $Y(z)$ for the matrix of the remaining bilinear form, with $a$ rows and $b$ columns. Every cross image $z$ satisfies
$$
 \operatorname{rank} Y(z)=\operatorname{rank} X(v_i).
$$
The analogous target self condition uses $\operatorname{rank}Y(w_i)$. This follows by invertible row and column transformations, also for the special-linear action.

For each of the two systems form an affine cover $E$ of the image in the target slot. For example, impose inverse identities on the maps and their inverses, the equations on form entries, and the preceding pins. In a fixed degree bound at least three, close the equation span under multiplication by variables whenever the factor being multiplied has degree below the bound. Compute the lower-degree part by intersection at each round. All polynomial consequences so obtained vanish on solutions. Take the affine solutions of the linear consequences and project to the next image. Empty projections are allowed. This is polynomial by the monomial dimension bound, as in [local estimates, §2](../HiddenFlagsAndOrderDigits/Local.md). Dropping determinant equations is sound for covers. We may also intersect with any further proved affine restrictions.

For a nonempty $E$ write
$$
 Y(E)=A+L,\qquad d=ab-\dim L,\qquad f=\dim E-\dim L.
$$
If $N_r$ is the number of matrices of rank $r$ in $A+L$, the rank-restricted cover has cardinality $q^f N_r$, by the constant fiber size. To count a union use inclusion-exclusion. Different required ranks give empty intersection. At equal ranks intersect the affine spaces before applying the same formula. Exclusion of the span of already pinned vectors in this slot is optional and works by one further affine intersection. Use these bounds whenever all the required counts are available. One may always revert to affine covers or sum two upper bounds if the intersection count is unavailable.

Here is a polynomial procedure when $d\le 2$, **regardless of field size**. It also works whenever $(q^d-1)/(q-1)$ is polynomially bounded. This part uses the classical rank-metric duality calculation, compare [Ravagnani, Rank-metric codes and their duality theory](https://arxiv.org/abs/1410.1333) and [Duality of codes supported on regular lattices](https://arxiv.org/abs/1510.02383).

Put $D=L^\perp$ for entrywise dot product, and fix a nontrivial additive character $\psi$ of $k$. For $0\le j\le\min(a,b)$,
$$
 \sum_{r=0}^{j} N_r {a-r\brack j-r}_q
 =
 q^{bj-d}\sum_{B\in D}
 \psi(-\langle B,A\rangle){a-\operatorname{rank} B\brack j}_q .
$$
The Gaussian coefficient counts subspaces of the lower dimension in the upper one and is zero for impossible dimensions. The left counts matrices together with a $j$-space containing their columns. On the right expand the affine indicator by character orthogonality on $D$. For a given $j$-space the sum over matrices with columns in it is $q^{bj}$ if all columns of $B$ are orthogonal to that space and zero otherwise. This proves the identity. The coefficient of $N_j$ is one.

The zero matrix contributes separately. The nonzero multiples of each projective representative give total character weight $q-1$ for zero pairing with $A$, and $-1$ otherwise. Thus no numerical character evaluation is necessary. For $d=2$ use the pencil $B_0+tB_1$ of a basis of $D$ and the extra point $B_1$. Its rank distribution over $k$ can be obtained without listing the field. For each $s$ up to the generic rank, the exceptional parameters giving rank below $s$ are exactly the roots of the gcd of all size-$s$ minors. Equivalently use the product of the first $s$ Smith factors. Here is a bounded linear algebra implementation avoiding any need to enumerate minors.

Find one nonzero minor of generic rank by elimination over $k(t)$. Reduced pivot expressions are ratios of minors of degree at most $\min(a,b)$ by the Schur complement formula. Generic rank zero is immediate. Otherwise take the gcd of the chosen determinant with $t^q-t$ by modular powering. All rank drops in $k$ are among the roots of this squarefree split polynomial. Outside those roots use the generic rank. On the roots perform elimination modulo the polynomial, splitting a current modulus by gcd with any candidate pivot that is neither identically zero nor a unit. On the two pieces this pivot is respectively zero and invertible. The terminal pieces give constant ranks, with multiplicities equal to their degrees. There are at most as many leaves as the initial modulus degree, and all operations have polynomial bit cost. Correct the projective weights at the unique perpendicular point if the pairing functional on $D$ is nonzero. If it vanishes identically, all weights are $q-1$. This completes the calculation.

The rank constraint can save an exponential factor. For the full pencil $Y(z)=z$ on $a$ by $b$ matrices the ordinary orbit of a rank-one matrix consists of all rank-one matrices. Each invertible row and column action extends to a label change. The size is $(q^a-1)(q^b-1)/(q-1)$ by counting factorizations. For $q>2$ the affine hull is the whole matrix space, since the orbit contains two distinct nonzero multiples of every matrix unit.

## 3. Obtaining the self-data

The following alternatives specify the dependencies.

* With polynomially bounded successive orbit covers one may use the self-table method of [local estimates, §3](../HiddenFlagsAndOrderDigits/Local.md) on each object separately. At each step require the verified subgroup orbit size to exceed half the upper bound. This forces equality of groups by the index argument there. No numerical order-record theorem is needed.
* For possibly exponential orbits one may use [local estimates, §1](../HiddenFlagsAndOrderDigits/Local.md) **under its numerical record hypothesis** for each pinned self-system. In detail, require that every record reports a divisor of the true order, with exactly one record reporting the full order. Guess all orders $m_i$ by those records, set $m_{t+1}=1$, and check $2m_i>U_i^{\rm self}m_{i+1}$ for self-orbit upper bounds, for example from §2. Backward induction forces exact orders, since a proper divisor is at most half the true order. The exact tuple passes precisely when each bound is less than twice the actual orbit size. Take consecutive ratios. The additional input in this version is the numerical portion of [the full-order argument](../TensorUniqueMaxima/FullOrder.md) applied to the indicated systems with vector pins and, when required, determinant conditions. A unique highest score alone does not justify divisibility.

We give another option for exponential orbits, with **no numerical record premise**. It extends the suffix selection used for small tables. Describe it on one object with groups $G_i$. Fix polynomial-time rules with the following properties, all applied to the object and the fixed basis sequence.

1. Compute a cover $E_i\supseteq G_i v_i$ of known size, presented as a union of polynomially many nonempty pieces. For each piece give a specified anchor and justify that every point of the piece can be reached from its anchor by $G_i$. The justification is a deterministic sufficient test, allowed to fail. A concrete test is given below.
2. For every legal self-map $g$ compute a point of $gE_i$ depending only on the set $gE_i$ and the fixed input data, in polynomial time. This rule need not respect the action of $g$.

Guess a self-map $r$ in $G_i$ sending $v_i$ to the anchor, for every anchor at every level. Verify these statements directly. They force $G_i v_i=E_i$ simultaneously, since the whole of each piece is attained. For each guessed $r$ require, at every later position $j>i$, that $r v_j$ be the selected point of $rE_j$. These conditions force exactly one lift per attainable anchor when the covers are exact. Indeed, after the first $j-1$ images are prescribed, the possible lifts form the coset $rG_j$. Their next possible images form exactly $rE_j$, independently of the chosen representative. Selection leaves at least one lift, and the final list determines a unique map. Thus a passing transcript is unique, and exists whenever the deterministic tests succeed and the covers are exact. The verifier never lists the points of an exponential piece.

For clarity, here are elementary deterministic tests for implementing these two rules.

* A piece may be a singleton, the difference $P\setminus Q$ of two linear spaces $Q<P$, or the rank-$r$ matrices, $r>0$, within a rectangle $P\otimes R$ in an injective pencil, pulled back through the pencil. For the difference, exhibit explicit legal self-maps fixing the previous pins which induce the elementary generators on $Q$ and on a complement in $P$, together with elementary shears from the complement into $Q$. For the rectangle, exhibit such maps inducing independent elementary row and column operations on the indicated factors. Check the linear actions on bases. Use a fixed polynomial-time construction of these maps, with failure allowed, so no choice of generating list enters the word.
* For instance work at fixed $q$ and use all elementary additions, exchanges and nonzero scalings in the chosen bases, extending the linear transformations by identity on chosen complements when applicable. On the difference these operations first move the nonzero complement part and then adjust the $Q$ part arbitrarily. On the rectangle transitivity follows from row and column reduction. For a rectangular piece the entire rectangle must lie in the pencil image. The size follows by factoring a rank-$r$ matrix as a full column matrix times a full row matrix and dividing by $|\mathrm{GL}_r(k)|$. To count a union use disjoint pieces or a separate size formula.
* For the selection rule use a **single** piece of one of these types as the whole cover, or a union whose pieces can be recovered canonically from its translate. For a difference recover the larger space as the span and the smaller as the omitted subspace. Use the first reduced basis vector of the larger space lying outside the smaller. In a rectangle the translated column and row spaces are intrinsic, since all vectors in each occur among the column or row spans of members. They are computed by transporting the factors using the other two maps of the trilinear self-comparison. Sum the first $r$ paired outer products of their reduced bases and invert the injective pencil. For a singleton take its point. These procedures depend only on the translated set. No arbitrary decomposition of a translated union is needed in the single-piece version.

For example take the ordinary full matrix pencil of §2 at fixed $q$ and $a,b\ge2$. Pin the label units in the first column in order, then the remaining units in the first row, then all other units. The first cover is the full rank-one set. After the first pin, write the label action as $Z\mapsto L Z R^{\mathsf T}$. The first basis vectors are scaled by reciprocal factors. Each further first-column image can therefore range over its column space of matrices minus the span of the preceding units in that column. The analogous description holds for the first row. Indeed the previous units are fixed, and arbitrary elementary changes fixing the preceding vectors in the varying factor lift using inverse transpose maps on the two bilinear slots. After the column and row are fixed both factors are reciprocal scalars, so every remaining label image is forced. In the other slots pin the standard bases in order. The first remaining image ranges over the nonzero multiples of its vector, and then everything is fixed. This gives precisely the tests above, with deterministically specified elementary or scalar lifts. On an identical pair taking these same covers for the cross and self systems passes every overlap test.

The self-data tests and the overlap inequalities are sufficient conditions. We have no proof of their unrestricted coverage for any of the three comparisons.
