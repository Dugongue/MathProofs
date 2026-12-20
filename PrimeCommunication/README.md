# Prescribing the communication cost of optimal tensor decompositions over subrings of the rationals

**Theorem.** Fix a positive integer $d$. There is a binary three-tensor template with $r$ slices. A fixed number of entries, all zeros of the first slice, may be replaced by public integers and by $d$ private integers each for Alice and Bob. Ordinary tensor rank is exactly $r$ over every subring of the rationals containing 1, for all public parameters produced below and every private input.

Let $S$ be any finite set of primes and, for $U\subseteq S$, let $\mathcal M_U(e)$ be uniformly computably enumerable collections of pairs of integral $d\times d$ matrices, increasing under inclusion of $U$. Here $e$ is a public natural number. Include $(I,I)$ in every collection. For $U$ containing a prime outside $S$, include $(0,0)$. Write
$$
 D_U=\mathbb Z[1/p\mid p\in U],\qquad
 h_U(e)=\min_{(A,B)\in\mathcal M_U(e)}(\operatorname{rank} A+\operatorname{rank} B).
$$

The public entries are computable from the program, $S$ and $e$, independently of $U$. Dimensions depend only on $d$. Over $D_U$ the following hold.

* At width $r$ the exact communication cost on $[N]^d\times[N]^d$ is $h_U(e)\log_2 N+O(1)$. The same leading coefficient holds for any fixed positive success requirement on uniform inputs, even for randomized protocols. If $h_U(e)=0$, one separated affine pair of lists works at zero bits for all integers.
* For every $k\ge1$, take the grouped tensor product of $k$ instances, allowing different programs and public indices with a common $S$ and common auxiliary prime. The leading coefficients add at width $r^k$ for fixed $k$. At width $r^k+1$ zero bits suffice **over the integers** simultaneously for all private inputs. Each factor has degree at most one in the private inputs of each slot.
* Every decreasing table on a finite Boolean lattice of prime sets, with values in $\{0,\ldots,2d\}$ and uniformly computably enumerable sublevel predicates in $e$, occurs. Use the coordinate projections of ranks $\min(j,d)$ and $\max(j-d,0)$ whenever the predicate for level $j$ accepts.

Here $[N]=\{0,\ldots,N-1\}$. Alice and Bob output ordered lists of column vectors on their respective sides. Their paired outer products must span the slices over the indicated ring. The third factors are existential. Local computation is unrestricted and constants may be fixed for each public instance and ring. The additive constants need not be effective. Matrix ranks in $h_U$ are rational ranks.

## A finite test and a local-to-global gap

At $d=1$ take $(I,I)$ and add $(0,0)$ precisely for members of prescribed nested computably enumerable sets. If the latter pair is absent and $U\subseteq S$, even exact zero-bit feasibility on the **fixed** grid $N=\lfloor\sqrt r\rfloor+1$ fails by the bound below. Thus one can prescribe the positive sets on this one grid. For $S=\{2,3\}$ use the empty set at the bottom, independent programs at $\{2\}$ and $\{3\}$, and their union at the top.

The integral test can be complete for computably enumerable sets while every localization $\mathbb Z_{(p)}$ has separated minimum-width bases. Indeed each such ring inverts primes outside $S$. The same bases work by extension over $\mathbb Z_p$ and every quotient modulo $p^a$. The Chinese remainder theorem combines the lists. Fixing one such basis for each prime gives compatible solutions at all moduli while optimal integral protocols can require asymptotically full exchange. An integral factorization still exists at every individual input.

## Proof of the communication law

The [arithmetic construction](Arithmetic.md) and [matrix construction](Construction.md) give a split family of slices. At an admissible pair $A,B$ within the designated lattice, we may replace the first slice by a simple matrix depending only on public constants, $Ax,By$ and the respective private inputs $x,y$ on the two factors. Its pivot is one, so this gives a basis. The constants may include witnesses for the chosen pair. Taking the identity pair over the integers proves the rank assertion together with the split flattening.

At minimum width in a product, in slots with $U\subseteq S$, both normalized factors at a nonzero pivot must reveal a common admissible pair $A,B$ and both outputs $Ax,By$ provided the pivot is a unit. The recovery lemma gives exactly one such pivot and it is a unit when $U\subseteq S$. For slots outside their designated lattice we use the zero pair for counting. The [power argument](Powers.md) supplies the optimal zero-bit basis there and the integral one-extra-term assertion for the whole product.

For the upper bound, fix a minimizing pair in each relevant slot. Alice sends the entries of $Ax$ on a row basis for $A$, Bob those of $By$ on a row basis for $B$. Each scalar ranges over $O(N)$ possibilities. Both full products are now known and the partners can choose the same tied data. Use product bases. If both ranks vanish the two factors are affine in their respective private inputs with constant shared data.

Fix the random coins and take a transcript rectangle $X\times Y$. Put $n=kd$, $R=r^k$ and $H=\sum_\nu h_U(e_\nu)$ with the collection in each slot understood. For a nontrivial lower bound suppose $U\subseteq S$. At a given pivot index and for fixed total ranks $a,b$ of the two block matrices, each $x$ allows at most $N^{n-b}$ successful $y$'s. Indeed Alice's vector specifies the matrix on Bob's side and its product, fixing $b$ coordinates once the others are given. Similarly each $y$ allows at most $N^{n-a}$ choices. Taking the geometric mean gives at most
$$
 \sqrt{|X|\,|Y|}\,N^{n-H/2}
$$
successes for this index and rank pair. There are at most $(n+1)^2$ pairs. Summing over at most $2^c$ leaves by Cauchy–Schwarz and averaging gives
$$
 \Pr[\mathrm{success}]\le R(n+1)^2\,2^{c/2}N^{-H/2}.
$$
For an exact protocol the pairs in a leaf having pivot nonzero at a given index form a rectangle themselves, since nonvanishing is a separate condition on each factor. In that rectangle the recovered shared data must be constant, as each party reads them independently. Hence the rectangle has size at most $N^{2n-H}$. Summing gives the sharper exact bound $R2^c\ge N^H$. For full exchange even the randomized bound omits the factor $(n+1)^2$ since there is only one rank pair.

## Relation to prior work

The arithmetic tests and sparse construction build on D. Ganz, [*Universal computation in tensor rank and subrank over subrings of the rationals*, Sections 5–8](https://hexagonmath.org/pdf/2612.03148v1), and [*Undecidable integral tensor rank with one variable entry*, Sections 4–8](https://hexagonmath.org/pdf/2612.02756v1). We give the details needed here, including a quaternion denominator construction. The quantity prescribed here is the amount of communication for separated factors at constant pointwise rank. These are informal mathematical proofs.
