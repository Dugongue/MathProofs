# Independent undecidable tensor tests with bounded errors in both directions

## Theorem

There is a fixed integral tensor pencil $T(e)$ of format $n\times n\times r$, with a single variable entry and all other entries in $\{0,1\}$, with the following properties. Use the same encoding as [Ganz, *Universal computation in tensor rank and subrank over subrings of the rationals*](https://hexagonmath.org/2612.03148v1) (G). In particular over the integers one can program the first and second predicates to be **any two computably enumerable sets independently**.

For any nonempty list of encoded inputs, with repetitions permitted, put $L=\boxtimes_{i=1}^k T(e_i)$ with like modes grouped. Over any localization $D$ of the integers, use G's success conventions for each slot. Then
$$
 R_D(L)=r^k+\mathbf 1\{\text{some first predicate fails}\},
 \qquad n^k-2\le Q_D(L)\le n^k,
$$
and $Q_D(L)=n^k$ exactly when every second predicate passes. Rank is minimum length as a sum of outer products, and subrank is maximum size of a unit diagonal obtainable by linear restriction. All products attain both flattening bounds over every nonzero local ring. The integral scalar rank test of [Li](https://hexagonmath.org/2701.00742v1) is unchanged for positive multipliers, with each failure again costing exactly one.

Thus both additive errors are bounded independently of all programs, inputs and product lengths. See [G, §18.4](https://hexagonmath.org/pdf/2612.03148v1#page=78), the exponential gaps on the [original pencil](../GraphRanksAndUniversality/TensorGaps.md), and the rank excess of one on the [intermediate pencil](../ExactSpectraAndTensorProducts/OneExtraTerm.md) (I). We modify I to control the two integral bases simultaneously. We do not assert that a failed subrank test always has the same deficit.

## 1. Two further pairs

Work on the matrix slices of I before the two final unimodular changes in G. Use $a,b$ for the pivot rows, $0$ for the pivot column, and $j$ for the system selector column. We use these features of the construction.

* There are paired coordinate units covering the old rows except $b$ and the old columns except $0$. They include the private pairs of G and the new pairs of I. In particular $a$ is paired to a private column and $j$ to a private row.
* Normalized first points have $x_a=y_0=1$, $y_j=0$ and normalized second points have $x_b=y_0=y_j=1$, $x_a=0$, writing the point as $xy^{\mathsf T}$. See [G, §§6–7](https://hexagonmath.org/pdf/2612.03148v1#page=29). For every sufficiently large prime $p$ there is a normalized second point over $\mathbb Z[1/p]$, padded by zeros in I's extra coordinates, by [G, §§5.5–5.7](https://hexagonmath.org/pdf/2612.03148v1#page=25). In each vector the nonpivot support is in core coordinates paired with private coordinates.
* An ordinary column $g$ different from $u,j$ is free in row $a$, and any slack row $d$ is free in column $j$. Choose one such $g$ and one such $d$.

Add fresh rows $w,h$ and columns $z,t$. Add the following directions to the old slice lattice, with a separate slice for each.

1. In column $z$ use each coordinate unit except the one in row $a$, including those at $w,h$.
2. In row $w$ on the old columns allow every vector with equal entries at $0$ and $j$. Use the sum of those two units as one slice and the other units separately. Also allow the unit at $(w,t)$.

All other new entries vanish. In particular $h$ sees only $z$, and $t$ only $w$. This preserves splitness of the slice list. Return to the actual pencil by the two changes of G, §6.3. The extra slices remain binary, since the row change adds the $b$ coordinate into $a$ and the only new slice using $b$ is a unit there.

## 2. Preservation of the two tests

For a grouped rational outer product with first pivot block nonzero in one slot, restrict that slot to the old positions. By I, §4, this restriction is a normalized first point times the pivot block. The entire right block at $j$ is zero, since the left block at $a$ is nonzero. The relation between $(w,0)$ and $(w,j)$ now kills the left block at $w$. The forbidden positions $(a,z),(a,t),(h,0)$ kill the remaining new blocks. Conversely the old first points extend by zero. Thus grouped rigidity, all normalized denominators and the common reduction at the designated prime are unchanged.

Consequently I, §4 applies verbatim for necessity of Li's scalar test. Its descent needs only splitness, surjectivity at the first pivot and the three properties just checked. For sufficiency expand into the old lattice and each of the individual additional simple directions in each slot. The old certificates with the same multiplier are available on every sublist by I, §4 and the isolated summands in G. Tensor with the selected directions to obtain the certificate at the flattening count. Clearing denominators transfers this to each localization.

For the excess bound use the one-column completion lemma of I, §1. Take the simple kernel basis there after all changes of I, §3. One column donor still has its original left vector, with coordinate $a$ zero. One row donor still has its original right vector, zero at both $0$ and $j$ by the ordinary pair formula of G, §6.3 (the ordinary column is the stored wire or $\iota$, distinct from the selector). Extend the column donor by adding one to its right factor at $z$, and the distinct row donor by adding one to its left factor at $w$. For the difference of the two padded first points used in I the two residuals on the new direct summands of §1 are nonzero, since both donor coefficients are nonzero. In each summand choose an integral basis making all the residual coordinates nonzero. Indeed add multiples of the other basis vectors to one whose coefficient is nonzero. All these basis elements are simple because each summand uses a single row or column. This establishes the lemma's hypothesis and gives rank at most $r^k+1$ integrally, also after any scaling.

For full subrank the new pairs $(h,z),(w,t)$ strip off just as in I, §5. For auxiliary side $M$, the left block at $h$ forces $M$ basis vectors paired with right vectors exhausting the $z$ block. The right block at $t$ similarly forces $M$ others exhausting the $w$ block. Deleting these choices leaves invertible bases after projection to the old positions by block triangularity, in orders $(h,\mathrm{old},w)$ and $(t,\mathrm{old},z)$ on the respective sides. This proves necessity upon stripping each slot. Conversely extend one-slot paired bases by the two units and tensor. The original local certificates extend in the same way, appending all new slices for rank. Reduction to a residue field supplies the opposite bounds.

## 3. Diagonal pairs with independent modifications on both sides

Use $n$ letters identifying the paired row and column coordinates. These are the old pairs, the pivot letter $(b,0)$, and the letters $W=(w,t)$ and $Z=(h,z)$. For each nonpivot letter start with the corresponding unit vectors $x,y$. For each pivot occurrence use a normalized second point as above and clear its two vectors separately by the least nonnegative powers of its chosen prime. Use a distinct sufficiently large prime for **each occurrence in each word**. The resulting vectors have pivot entries those powers. They still satisfy $x_a=0$ and $y_j=y_0$. Their outer product belongs to the integral slice lattice by splitness.

Allow the following additions, independently in each word, each slot and on each side, with arbitrary integral coefficients.

* On the left add a multiple of $e_w$, except at $W$ where nothing changes, and at the letter paired with column $j$ where we add a multiple of $e_d$ instead.
* On the right add a multiple of $e_z$, except at $Z$ where nothing changes, and at the letter paired with row $a$ where we add a multiple of $e_g$ instead.

Every paired outer product still belongs to the lattice. For the exceptional column $j$ the cross term uses $(d,z)$, and for the exceptional row $a$ it uses $(w,g)$. The other cross terms use $(w,z)$. The single additions are allowed by §1, including at the pivot by the two coordinate conditions.

Take all words of length $k$ except $W^k,Z^k$. Write $U,V$ for the two integral matrices of tensor product columns from these choices. Each has $n^k$ rows and $n^k-2$ columns. A paired outer product is a combination of the grouped slices. It suffices to make both column lists left invertible over $\mathbb Z$. Indeed applying the left inverses and choosing the corresponding combinations as third outputs produces the unit diagonal of size $n^k-2$.

## 4. Repairing a bad prime in at most two steps

On each side separately the coordinate order can be chosen so that each letter vector uses only its own coordinate and later ones. On the left put the pivot first, the letter with column $j$ before the letter with row $d$, and $W$ last. On the right put the pivot first, the letter with row $a$ before the one with column $g$, and $Z$ last. Use lexicographic order on words. Each matrix has a triangular square minor on the retained rows. Its determinant is a product of the chosen prime powers, independent of the additions. For each prime at most one diagonal entry per matrix is a nonunit.

Fix one side and a prime with a bad diagonal entry, at word $A$. Let $S$ be the last letter on this side. Replace every letter other than $S$ by the target of its allowed addition, keeping $S$ fixed. This takes $A$ to a strictly later word $B$ consisting of $S$ and possibly one other letter type. Indeed only the exceptional letter fails to move directly to $S$, and its replacement can move directly to $S$. Since $A$ contains a pivot, $B$ contains $S$ and cannot be the other omitted word. Thus we have a path $A\to S^k$ or $A\to B\to S^k$ with $B$ retained in the second case.

Take the square minor replacing row $A$ by row $S^k$. Allow variables only for the indicated moves in the path, a separate variable for every changed position in every moving column. Its determinant is multilinear in those variables, because a given variable occurs only in one factor of one column. The coefficient of their full product is the determinant with each moving column replaced by the unit vector at its destination. Indeed the unchanged letters in a moving word are all $S$ with unit coefficient. Expanding along these unit columns leaves precisely the principal triangular minor on the nonmoving words. Its determinant is a unit at the prime since it omits $A$. Thus some zero-one assignment has nonzero determinant modulo the prime, by multilinear interpolation on the Boolean cube.

Make these choices on both sides independently. Combine the assignments at the finitely many bad primes by the Chinese remainder theorem, separately for each parameter. At any other prime the original triangular minor remains a unit. Both matrices therefore have full column rank at every prime. By Smith normal form they admit integral left inverses, as required. The restriction extends to every localization.

*Status.* Informal proof. The two-step minor argument is elementary. The pencil uses the cited arithmetic constructions and the rank completion argument of I.
