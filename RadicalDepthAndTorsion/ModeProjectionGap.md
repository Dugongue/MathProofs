# A gap in the fraction of extendible mode maps

*Research note with an informal proof*

Let $T,T'$ be tensors in three labeled modes over a fixed finite field $k$ of order $q$. Choose a mode $X$ of dimension $n$ and let $M$ be the sum of all three dimensions. Consider the set of invertible maps on $X$ which can be completed by some invertible maps on the other two modes. No determinant restrictions are used in defining this set.

**Dichotomy.** For sufficiently large $n$ with
$$
 M<\frac{1}{q-1}\binom n{\lceil n/3\rceil},
$$
this set is either the entire general linear group in the supplied coordinates or occupies at most a $q^{1-n}$ fraction of **each** determinant fiber. The conclusion applies in particular to a largest mode of any sufficiently large tensor. There is a deterministic polynomial-time test for the full case. On that case one can compute exact counts for all three simultaneous determinant restrictions and produce representatives without any tensor oracle.

## 1. The gap

The set is empty or a coset of the projection $H$ of the source stabilizer. If $H$ contains $\mathrm{SL}_n(k)$, [the arbitrary-kernel theorem](ArbitraryKernelMarker.md) applied directly to this tensor gives $H=\mathrm{GL}_n(k)$ for $q>2$. For $q=2$ this implication is automatic. Otherwise $H\cap\mathrm{SL}_n(k)$ has index at least $q^{n-1}$ in the special linear group by the coset-action argument in [the adaptive filter note](AdaptiveDeterminantFilters.md). Each nonempty fiber of the coset has size $|H\cap\mathrm{SL}_n(k)|$. This proves the claim. It applies even if the stabilizer projection has a kernel of unknown order and structure.

## 2. Recognizing the full case

For any specified $F$ on $X$, comparing $T$ to $T'$ with that first map fixed takes polynomial time. Write source slices as $z^{\mathsf T}M_i y$ and take target slices $N_i$ at the images of the same basis under $F$. Solve the simultaneous equivalence problem
$$
 P M_i=N_i Q,\qquad Q=G,\quad P=H_Z^{-\mathsf T}
$$
for invertible $P,Q$, where the remaining mode maps are $G,H_Z$.

For completeness form the algebra of pairs of endomorphisms of the direct sum tuple satisfying the same intertwining equations on $M_i\oplus N_i$ with itself. The two summand projections are conjugate by a unit precisely when a comparison exists, using the comparison and its inverse to exchange the summands. Compute the radical and explicit semisimple quotient by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). Compare projector ranks in each matrix factor, match image and kernel bases, then lift the conjugating unit. If the resulting projector $e$ agrees with the desired $f$ modulo the radical, $fe+(1-f)(1-e)$ is one modulo the radical and satisfies $we=fw$ for this correcting unit $w$. Restrict the corrected exchange to obtain a witness.

Test one identity comparison to the target and test each elementary generator and diagonal generator of the full general linear group on the source against itself. This detects exactly the full case, with no dimension assumption. Save the witnesses. If the target test fails and all generator tests pass there is no comparison at all. When the generator tests fail the algorithm makes no inference of nonisomorphism from that failure.

## 3. Recovering joint counts

For a full projection, the kernel fixing $X$ is the unit group of the source tuple endomorphism algebra. With radical $R$ and quotient $\prod_j M_{b_j}(K_j)$ its order is
$$
 q^{\dim R}\prod_j|\mathrm{GL}_{b_j}(K_j)|.
$$
The kernel determinant triples can be computed from the two module filtrations by powers of $R$. On each successive quotient a matrix factor contributes its determinant norm to $k$ raised to the number of simple copies, obtained by the dimension over $K_j$ of the first matrix-unit row. Add the multiplicities across layers. Use the negative of the output multiplicity for the inverse transpose. All norm values occur, independently per factor, and the radical kernel contributes one.

For explicit witnesses one can obtain generators of the base-field norm image without factoring large extension group orders. For each prime $\ell\mid q-1$ start with a base-field element of full $\ell$-primary order and repeatedly take an $\ell$-th root in the extension while possible. The primary order increases by $\ell$ at each step. The final element has full primary order there, so its norm has full primary order in $k^\times$. Root extraction at fixed $q$ is polynomial: isolate the linear factors by gcd with $t^{|K_j|}-t$ via powering, then separate distinct roots by traces of $ct$ to the prime field for basis elements $c$, using trace nondegeneracy. Insert the desired elements on a diagonal and lift units.

Combine the kernel determinant generators with the determinants of the saved lifts of general linear generators. They generate the entire determinant image because removing a word in the lifts leaves a kernel element. Close in $(k^\times)^3$ recording witness products, and translate by the saved comparison. The total count is the kernel order times $|\mathrm{GL}_n(k)|$. Divide by the determinant image size for each nonempty fiber.

## 4. A necessary consequence for a hard family

Over fixed $q$ one can handle a mode of dimension $O(\sqrt{\log M})$ by enumerating its full general linear group and applying the fixed-map solver, grouping the counts by determinants. Consequently, after removing these easy cases and the full projections, every remaining mode satisfying the binomial size condition has exponentially sparse extendible maps even within a fixed determinant class. This is an upper bound on the density of positive answers to fixed-map tests. It is not a lower bound for structured search or for decisions made without searching for a map.
