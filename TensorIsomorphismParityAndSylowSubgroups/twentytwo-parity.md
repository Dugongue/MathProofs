# Why both ternary tensor problems are in parity P

Let $G=\prod_i\mathrm{GL}_{n_i}(3)$ act by change of bases. Let $X$ be the allowed comparisons between two tensors. Use either all comparisons or only those of determinant one on each vertex. More generally prescribe simultaneous products of signs. Either $X$ is empty or $X=gH$ for the group $H$ of source automorphisms satisfying the homogeneous prescriptions.

Choose **any odd-index subgroup** $P$ of the ambient group and write $\Omega=G/P$. Accept one witness for each pair $aP,bP$ satisfying
$$
X\cap bPa^{-1}\ne\varnothing.
$$
The comparisons certifying this test do not count separately. If $X$ is empty the count is zero. Otherwise group the first coordinates by the $H$-orbits $O$ on $\Omega$. At every first coordinate in $O$ the possible second coordinates form $gO$. Hence the count is
$$
\boxed{\displaystyle
\sum_O |O|^2\ \equiv\ \sum_O |O|
\ =\ |\Omega|\ \equiv\ 1 \pmod 2 .}
$$
This explains why **even stabilizers do not cause cancellation**. The argument applies to the subgroup selected by determinant constraints with no modification of the ambient cosets. It remains to choose a subgroup for which the witness test is polynomial-time. Here is that step over $\mathbb F_3$.

## An odd number of cosets with an efficient local test

Write $n=2t+s$ with $s=0,1$. On each plane take a Sylow two-subgroup of $\mathrm{GL}_2(3)$ of order sixteen, realized on $\mathbb F_9$ by the eight nonzero multiplications and their compositions with ternary Frobenius. Permute the planes by a Sylow two-subgroup of the symmetric group on $t$ letters. Use both signs on the residual line, if present. On $2^i$ letters the binary tree swaps generate a group of order $2^{2^i-1}$. Using disjoint trees according to the binary expansion of $t$ gives the required permutation subgroup by the valuation of $t!$.

Take the product of these subgroups over all vertices. This $P$ has odd index by
$$
v_2(|\mathrm{GL}_{2t+s}(3)|)
=\sum_{j=1}^{2t+s}v_2(3^j-1)=4t+s+v_2(t!).
$$
Indeed each odd exponent contributes one and exponent $2j$ contributes $3+v_2(j)$, by repeated squaring.

A coset is encoded by a single matrix tuple. Locally minimize each consecutive pair of columns under the sixteen choices, and the last column under the possible signs. For the full planes minimize the resulting list under the tree swaps by recursively ordering the two child lists. Use the fixed disjoint tree order. Keep only invertible matrices already equal to this normal form. This gives exactly one code per coset.

Pull the source and target tensors back by $a,b$ respectively. The local test now concerns changes of basis in $P$. Each prescribed determinant product is a homomorphism with at most two values. Successively attain the required value, corrected for $a,b$ and previous choices, and restrict to the kernel. These are permutation group operations on the nonzero vectors supported in single blocks, a faithful domain of size at most $8t+2s$ per vertex. Include the analogous dual vectors for evaluation. For each tensor give tuples of single-block test vectors the color of their scalar evaluation. Matching these colors is equivalent to matching the tensors because the test sets contain bases. Pull back colors by any already chosen representative of the determinant coset.

This leaves color comparison under a permutation two-group. The [Luks recursion](https://ix.cs.uoregon.edu/~luks/iso.pdf) gives polynomial time. In brief, process orbits successively with the surviving solution coset. On a transitive nonsingleton domain split at a maximal proper invariant equivalence. The primitive two-group on its classes has just two points by the central involution. Branch over the two cosets fixing or interchanging the halves and solve on each half. Recombine by generators of the successful cosets and differences of representatives. Full group-list details and the varying-field case appear in the [uniform proof](twentytwo-uniform.md).

Thus the only nondeterminism is the canonical pair of cosets. The parity proof is unconditional. Even the simplest rigid positive case may have just one successful second coordinate at each first coordinate. The argument computes no individual successful pair using ordinary TI.

## Beyond a Sylow subgroup

For any fixed prime $\ell$, take any ambient $P$ of index prime to $\ell$ with a polynomial witness test and unique polynomial-length coset codes. Use one source coordinate and $\ell-1$ **independently** successful target coordinates, allowing repetitions and testing each pair separately. The count on a positive input is
$$
\sum_O |O|^\ell\equiv |\Omega|\not\equiv0\pmod\ell .
$$
No information on the $\ell$-part of $P$ beyond the index is necessary. A known index residue even gives direct normalization by a fixed number of tagged copies for that residue.

More generally let an object $x$ have a family of marks $\Omega_x$ with unique codes. Suppose its cardinality is prime to $\ell$, comparisons act bijectively between these families respecting composition, and feasibility with a prescribed source and target mark is decidable in polynomial time. The same independent-target argument applies verbatim. For parity, the global sign-space conclusion also holds for any such odd-size family using **ordinary** comparisons. At a source mark with orbit of odd size its stabilizer has the full binary sign image by odd index. The multiset of local sign spaces is constant along each source orbit, since the source point stabilizers are conjugate and their sign images therefore coincide. On even orbits every multiplicity cancels. On odd orbits every local sign space is full. This recovers the global space by parity whenever the local sign spaces are computable.

## What this says about complexity

The witness predicate may depend on the modulus. For fixed finite fields and for finite fields in the explicit input model, both ordinary and special-linear tensor comparison are in every fixed modular counting class. The [uniform proof](twentytwo-uniform.md) shows closure of the bound under polynomial-time adaptive decision reductions. Thus it also applies to the associated TI class of [Grochow and Qiao](https://arxiv.org/abs/1907.00309) in these settings. This conclusion alone gives no containment between the two tensor problems. The question posed in [Chen et al., Question 1.9](https://arxiv.org/pdf/2306.03135) asks for that further relationship.
