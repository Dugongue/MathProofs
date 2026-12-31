# Triangular tensor normalization without a scaling anchor

Let $K=\mathbb F_q$ be explicit. We use the covariant action on ordered tensor modes. A complete invariant is a string equal exactly on equivalent inputs. A canonical form is additionally a representative in the orbit. We give deterministic complete invariants for the class below, with canonical forms and actual transporters under a further arithmetic condition.

## 1. Successive blocks

Suppose a tensor of fixed order $r\ge3$ has a flag

$$
0=F_{i,0}<F_{i,1}<\cdots<F_{i,b}=V_i
$$

in each mode. These may be part of the object, or computed equivariantly, meaning that each transporter carries the flags to the flags. Use arbitrary adapted bases, so the remaining action is block upper triangular. Let $U$ be the product of the upper unitriangular block groups with identity diagonal blocks, and $L$ the product of the block diagonal groups. Use the relevant determinant restrictions on $L$ in the special-linear case, choosing the adapted bases to have determinant one by scaling a last vector.

**Proposition.** Assume that in the descending procedure below every pivot tensor $D_k$ for $k>1$ is concise. The procedure is a deterministic polynomial-time cross-section for $U$ with trivial $U$-stabilizer. For comparison under the full parabolic action assume the pivot hypothesis throughout the parabolic orbit. Then the remaining comparison is a Levi action on the normalized tensors, with renormalization after applying a Levi element. The statement includes all characteristics and any block sizes for which the pivot hypothesis holds.

At stage $k$ consider only the tensor on the blocks numbered through $k$ in all modes, retaining the entire ambient tensor for the actual basis changes. The pivot $D_k$ is its block with every index at level $k$. For mode $i$ the block with index in levels below $k$ there and all other indices at $k$ has matrix flattening $C_i$. Write $D_{k,i}$ for the pivot flattening with the same column indices. A shear from block $k$ to the lower levels changes

$$
C_i\longmapsto C_i+X_iD_{k,i}.
$$

The other simultaneous shears do not affect this equation because every other output index is in block $k$. Take the lexicographically first independent set of columns of $D_{k,i}$ of size its row dimension. Make the corresponding columns of $C_i$ zero. Concision gives unique $X_i$. Apply these shears to **all** entries, then proceed to $k-1$. There are no shears at the last step. Throughout, concision is required only at elimination stages, so the level-one residual tensor may be arbitrary.

**Proof.** At the highest level the shears form a normal subgroup of $U$, with complement the lower-level unitriangular groups. Every orbit of those shears meets the chosen zero conditions once. Operations on lower levels preserve the pivot and multiply each cleared matrix on the left, preserving its zero columns. Thus two normalized outputs related by $U$ are related already by the lower-level group. Repeat on the lower restriction. This proves uniqueness and trivial stabilizer even though the operations can change many mixed blocks.

A diagonal block change sends each pivot at the highest step to an equivalent one. The particular pivot columns may change and a restoring shear can then change the lower restriction. For this reason an additional qualification is needed when descending with blocks of dimension greater than one. The pivot test for a fixed choice of coordinates is always $U$-invariant. For full parabolic invariance at multiple stages require the chosen complements to be Levi-equivariant at all stages above the last tested pivot, or impose the pivot hypothesis **for all block diagonal choices after normalization**. In the latter case the group action on the section is $l*T=\sigma(lT)$, where $\sigma$ is the entire normalization. It is a group action by normality of $U$ and uniqueness in each $U$-orbit. With only one elimination stage, pivot concision is invariant directly. For complete flags the zero conditions themselves are invariant under every diagonal change, so no additional qualification arises. $\square$

For instance, at a single stage with last dimensions $(d,d,1)$ and invertible matrix $D$, the first two eliminations kill the off-diagonal rectangles by ordinary matrix elimination. For the third mode any fixed nonzero pivot entry can serve to subtract multiples of $D$ from the remaining lower-right matrices. If the characteristic does not divide $d$, imposing $\operatorname{tr}(C D^{-1})=0$ instead on each such matrix gives a Levi-equivariant rule, since adding $tD$ changes the trace by $td$ and the zero condition is invariant under change of bases. When the characteristic divides $d$, the pivot-entry rule still works with renormalization.

## 2. Complete flags

Here each pivot is a scalar. Require that the successively exposed diagonal entries are nonzero through level two. This check is performed **after** each earlier elimination. The resulting $U$-normalization commutes with all diagonal maps, by the uniqueness of the zero conditions. Consequently the nonvanishing property is independent of the initial adapted bases.

Requiring instead that all initial diagonal entries be nonzero in every adapted basis would give an empty class in dimensions $n\ge2$ with nonzero last diagonal. Indeed add multiples of the last coordinate to the first in all modes by upper unitriangular maps. The new first diagonal entry is multiaffine in these multiples with nonzero top coefficient. Choose the other variables to make its slope in the first variable nonzero, possible since a nonzero multiaffine polynomial cannot vanish on every Boolean tuple by successive interpolation. Then choose the first variable to kill that entry.

A nonzero covariantly selected vector in each mode is likewise unavailable for ordinary GL comparison when $q>2$. Product-one scalar triples fix the tensor and can rescale any one mode. The following procedure needs no such choices.

**Theorem.** With complete flags and the successive pivot condition, the following operations are deterministic polynomial time, for both ordinary and determinant-one actions.

* Compute a complete invariant and decide equivalence.
* Compute the exact stabilizer order.
* Decide equivalence with any individually prescribed nonzero mode determinants in arbitrary initial coordinates.

For supplied flags these results concern the flagged objects, and for deterministically computed equivariant flags they apply to the original objects.

**Proof.** Normalize and compare supports. For fixed support order the nonzero entries as a vector of units $y$. The diagonal action multiplies them coordinatewise by a monomial map with integer exponent matrix $M$. Each row has a one in the position for its coordinate in each mode, zeros elsewhere. For determinant one eliminate one variable per mode using the product constraint. For prescribed determinants take any fixed diagonal tuple realizing the required values first and use determinant-one variables for the remaining freedom. Account for the determinants of any initial basis changes. The diagonal action preserves supports and commutes with normalization.

Compute a Smith form $P M R$ with integer unimodular multipliers by [Kannan and Bachem](https://doi.org/10.1137/0208040). The same matrices act on units by monomials, and unimodularity gives invertible changes of coordinates. In the transformed output $P(y)$ at a nonzero Smith entry $s$, set $m=q-1$ and $d=\gcd(s,m)$. Record the coordinate raised to $m/d$. Its kernel is exactly the $s$th powers by cyclicity. Record all remaining coordinates unchanged, together with the support and format. This proves completeness using only powering. If $M$ has $u$ columns and rank $v$ over the rationals then the order is

$$
m^{u-v}\prod_{j=1}^v \gcd(m,s_j).
$$

Indeed this counts the diagonal kernel. The unitriangular stabilizer is trivial and the diagonal maps preserve the normalized section, so no other stabilizers occur there. Conjugation carries the count back to the input. $\square$

## 3. Canonical copies and transporters

**Theorem.** In the preceding setting, for each nonzero Smith entry $s$ put $d=\gcd(s,m)$ and $h=m/d$. Suppose every prime dividing both $d$ and $h$ is at most a given polynomial in the input length. Then one can compute a canonical form and a map to it in total FUP on the promise. If $\gcd(d,h)=1$ at every coordinate the algorithm is deterministic polynomial time. The same deterministic conclusion holds for $q$ polynomially bounded in the input length, without any extra hypothesis.

**Proof.** For a coordinate $y$ let $z=y^h$ be the invariant. Choose a fixed solution $y_0$ of $y_0^h=z$ using only $z$ and the parameters. The remaining task is to solve $x^s=y_0/y$. We describe both operations.

By trial division up to the polynomial bound, split $m$ into the full prime powers of the common primes and the remaining coprime factor $m'$. Split field elements by powering with the corresponding Chinese remainder idempotents modulo $m$. On $m'$ write $m'=d'h'$ using the parts of $d,h$ on these primes. They are coprime. The component of $z$ has order dividing $d'$, so use the inverse exponent to $h$ modulo $d'$ for $y_0$. The ratio $y_0/y$ then has order dividing $h'$, on which $s$ is invertible. Take its inverse power. For a trivial part use one.

On a common prime power $\ell^e$ each required equation is solvable inside that component. This is clear for the first from the original $y$, and for the second because equality under the $h$th power means the ratio is an $s$th power. Invert the prime-to-$\ell$ factor of the exponent modulo $\ell^e$. For the remaining $\ell^j$ power take $j$ successive $\ell$th roots. The common-prime condition implies that the $\ell$ valuations of $h$ and $s$ are both positive and strictly less than $e$. Every choice at a root step admits continuation. In a cyclic group of order $\ell^e$, if the original exponent in generator coordinates is divisible by $\ell^j$ with $j\le e$, every $\ell$th root has exponent divisible by $\ell^{j-1}$. This argument only proves existence. No generator is used by the algorithm.

Choose the least root by guessing the sorted list of all $\ell$ distinct roots, checking their powers and positions in the component. Such a list exists by cyclicity, and its encoding is unique. The degree $\ell$ is polynomially bounded. Combining the canonical $y_0$ values with the unchanged coordinates and undoing the Smith transformations gives a canonical tensor and a transporter. With no common primes the powering procedure is deterministic. For small $q$ simply enumerate the field in each separate scalar equation. All costs are polynomial in the indicated bounds. $\square$

This also gives an exact formula for the number of transporters on every input pair, by combining the deterministic decision and order tests. Under the canonical-form hypothesis one gets an actual transporter or failure by composing the two maps to the common form.

## 4. Additional closure rules

For a class of concise indecomposables with an unambiguous membership test in both directions and an unambiguous canonizer, the ordinary direct-sum closure has the same properties by the [primitive centroid algorithm](../IsomorphismOrdersAndOrbitCharacters/Tensor.md). Test the summands, canonize each, sort and form the actual block tensor. Repeated copies with equal canonical forms give identical output in every tie order. One can admit arbitrary additional summands of side dimensions at most $d$ by using exhaustive minimization for **all** such summands at cost at most $q^{3d^2}$ times polynomial overhead per summand. Arbitrary unused coordinates can be removed by passing to the mode supports, with the same number of unused coordinates appended in fixed positions after canonization. These are ordinary GL assertions.

For an unordered tuple of matrices under simultaneous left and right basis changes and permutation of positions, suppose a base class admits membership in both directions, a canonical form with map, and generators of the stabilizer of the canonical form. Admit $a$ more entries. Try each deletion of $a$ positions, retaining only valid base tuples. Transport the deleted entries by the base map, as an unordered multiset. Minimize the resulting multiset over the orbit under the supplied stabilizer, then minimize the pair of base and multiset records over all valid deletions. Two maps to the canonical base differ by the stabilizer, so the multiset orbit is independent of the map. Isomorphisms carry the family of deletions bijectively, and concatenation of the winning records gives an actual equivalent tuple. Traversing the orbit by the generators costs polynomial time in its size by comparing sorted lists of entries. Thus for fixed $a$ it is enough that the **orbit of the extra entries** have polynomial size at each valid deletion. The whole stabilizer can be arbitrarily large. The same proof works for unambiguous subroutines by deterministic enumeration and sequential composition. Here the action on the slice labels is a permutation action. Arbitrary linear mixing of slices changes the problem.
