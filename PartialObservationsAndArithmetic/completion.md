# Binary matrix completion with seven observations per vertex

Every affine scheme $X$ of finite type over $\mathbb Z$ is effectively isomorphic to the scheme of completions of a partial matrix cut out by the four-rowed minors, with only zero and one prescribed and at most seven prescriptions per row or column. A prescribed identity block forces rank three over fields. The scheme of factorizations through three coordinates is $X\times\mathrm{GL}_3$. The numbers of rows, columns and observations are linear in arithmetic circuit presentation size including wires and constant bits.

David Ganz, [The decidability frontier of Diophantine problems](https://hexagonmath.org/pdf/2612.00860v1), Corollary 12.9, gives ring-uniform decision equivalence for inner dimension three. His [Changing the Domain of a Mathematical Problem](https://hexagonmath.org/pdf/2612.03193v1) studies sparse binary tensors and a scheme retract for ordered decompositions. Here we prove an exact isomorphism for completed matrices with simultaneous sparsity on both sides.

## Coordinates with bounded use

Work over any commutative ring with identity. Prescribe the first three rows against the first three columns to be $I_3$. Read each row on these columns as a triple and each column on these rows as a triple. Each remaining entry equals the dot product by the minor bordering $I_3$. Conversely such products give the required vanishing by factorization. In any three-coordinate factorization the two initial square factors are mutual inverses by determinants, so choosing the first freely gives precisely the extra general linear factor.

After the initial columns add three new rows against those columns with block $I_3$, then three new columns against the new rows with block $I_3$, and repeat. Each block is forced uniquely. Each basis vector participates in at most six prescriptions so far. To pin a coordinate of a working vector to zero or one use a fresh suitable basis vector on the other side. Allocate a fresh pair of blocks per pin. This proves the bound seven on basis vectors.

## Arithmetic with unique auxiliary values

Present the equations by sums and products with constants zero and one and equality tests. Express a negative by a sum equal to zero. Produce integer constants by doubling and adding bits. Retain even unused free inputs.

For each scalar use a row $B(t)=(t,0,1)$ per occurrence, pinning the last two coordinates. Link successive copies by a fresh column $(1,0,-t)$ with its first two coordinates pinned and zero dot products with both copies. These constraints force equality and uniquely determine the column. The same link between different scalars imposes equality. Pin constants on dedicated occurrences. Use a single row for an unused variable.

Below all fixed zeros and positive ones in vectors are coordinate pins. All indicated pairings are prescribed zero. Letters in variable positions indicate the values forced by the instructions, with fresh working vectors each time.

* Pair $(1,1,-x)$ with $B(x)$ and then with the row $(0,x,1)$. Pair the latter row with $(0,1,-x)$.
* For either gate form a row $(z,x,1)$ by pairing it with that last column and with $(1,0,-z)$ paired in turn with $B(z)$.
* For addition form $(1,-1,-y)$ by pairing with the pinned row $(1,1,0)$ and with $B(y)$. Pair with the gate row to obtain $z-x-y=0$.
* For multiplication pair $(1,0,-y)$ with $B(y)$ and then with the row $(y,1,1)$. Pair that row with $(1,-y,0)$. Pair this last column with the gate row to obtain $z-xy=0$.

Each new auxiliary coordinate before the final test is determined by a linear equation with unit coefficient. A scalar row uses two pins, at most two chain links and one occurrence constraint. Other working vectors use at most four observations including pins. All cells are distinct by fresh allocation. The normalized vectors reconstruct every entry polynomially and reading the input coordinates inverts the construction over every ring. This proves the scheme assertion, including nilpotents.

## Fixed bandwidth and local solvability

There is an absolute constant $b$ such that existence of an integral completion remains computably enumerable complete with the above restrictions and bandwidth at most $b$ for the bipartite observation graph. Every instance of the reduction has a completion over every local ring and every finite commutative ring. Bandwidth means that in a supplied linear order the endpoints of each observation are at distance at most $b$.

By the Davis–Putnam–Robinson–Matiyasevich theorem fix an integer polynomial $P(n,w)$ representing a complete computably enumerable set on nonnegative parameters (replace natural witnesses by sums of four squares). Use the disjoint union of $P(n,w)=0$ and the two affine schemes $2u=1$ and $3v=1$. Introduce three orthogonal idempotents summing to one, support each witness variable on its own idempotent by $a=e_i a$, and multiply each component equation by its idempotent. Over the integers exactly one component is selected and only the first can occur. In a local ring at least one of 2 and 3 is a unit. Finite rings are products of local rings.

Compute $n$ from its bits by successive doublings and additions starting at zero. Each bit stage uses boundedly many vectors and pins and communicates only the accumulator to the next. Put its occurrences in chronological order, with fresh constants each stage. Place all remaining equations in one final block of fixed size. Allocate frame blocks in this same order, interleaving each stage with its frame blocks and giving each stage at least one frame pair. Links between stages go only to adjacent stages, assigning a linking column to the later stage. Thus twice the maximum stage size including its frame suffices. Enumeration gives the upper bound. Equivalently these are partial integral restrictions of the fixed three-dimensional identity pairing, with cut price $\log_2 3$.

There can be no computable bound in instance length on the least maximum absolute entry of a successful integral completion in this family. Exhausting that box would decide the complete set. The same applies to factor coordinates. Over a fixed finite ring, retaining assignments of triples to just the last $b$ vertices gives a linear-time decision algorithm in the supplied order. For counting, normalize the initial six vertices by unary constraints and sum multiplicities when forgetting vertices. This uses linearly many arithmetic operations and counts completed matrices exactly.

## Checked fragment

Only the following two gate identities have a Lean proof here.

~~~lean
import Mathlib.Algebra.Ring.Basic

theorem completionGate {R : Type} [CommRing R] (x y z : R) : (z + x * (-y) = 0 ↔ z = x * y) ∧ (z + x * (-1) + (-y) = 0 ↔ z = x + y) := by
    simp [← sub_eq_add_neg, sub_eq_zero, sub_eq_iff_eq_add, add_comm]

#print axioms completionGate
~~~
