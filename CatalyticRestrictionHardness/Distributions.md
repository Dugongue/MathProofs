# Hiding rank complexity in a pure highest-order interaction

For a binary array $T$ of format $n_1,\ldots,n_d$ with $d\ge2$, double each alphabet by a sign. For rational $0<\delta<1$ let
$$
 P((i_1,s_1),\ldots,(i_d,s_d))
 =\frac{1+\delta T(i_1,\ldots,i_d)\prod_j s_j}
              {\prod_j(2n_j)},\qquad s_j\in\{-1,1\}.
$$
This is a strictly positive probability table with at most three entry values. Every proper marginal is uniform by summing over a missing sign. All entries have relative deviation at most $\delta$ from uniform, which can be exponentially small in the input length. Permutation symmetry of the input is inherited.

**Transfer theorem.** For ordinary rank, border rank and asymptotic rank over the complex numbers, individually denoted by $r$,
$$
                 r(T)\le r(P)\le r(T)+1.
$$
This holds also for symmetric rank and symmetric border rank on symmetric inputs. The construction costs constant expansion for fixed order and preserves succinct entry evaluation for variable order.

Indeed up to scalar the table is the all-ones tensor plus the scaled image of $T$ by the maps $e_i\mapsto e_{i,+}-e_{i,-}$. Taking half-differences recovers the input up to scalar. This proves the claims by restriction and subadditivity, with identical maps in the symmetric case. For asymptotic rank write $a=\widetilde R(T)$. For every $\eta>0$ there is $C_\eta\ge1$ with $R(T^{\otimes j})\le C_\eta(a+\eta)^j$ for all $j\ge0$ by the root limit. Expanding the $k$th power of the sum and bounding each term gives $C_\eta(1+a+\eta)^k$. Take roots and then let $\eta$ decrease to zero.

## Explicit tables

Applying [the constant-gap theorem for binary three-tensors](https://hexagonmath.org/pdf/2612.02657v1) gives NP-hardness of distinguishing ordinary rank at most $r'$ from complex border rank greater than $\gamma' r'$ for any fixed rational $1<\gamma'<250/249$ on these tables. Use the source gap $\gamma$ strictly between $\gamma'$ and $250/249$, set $r'=r+1$ and use $\gamma r>\gamma'(r+1)$ for large $r$. The source thresholds grow with the graph size, so bounded exceptions are decidable by a fixed finite lookup on the original instances.

For every fixed odd $d\ge3$, assuming the [smooth hypersurface gap](../ComputationalUniversality/Tensor.md), the same argument gives NP-hardness of distinguishing symmetric border rank at most $r'$ from ordinary border rank greater than $\gamma'_d r'$ for some $\gamma'_d>1$ on **exchangeable** tables. This second deduction uses a project manuscript. Smoothness of the new form is not claimed.

These are also statements about the algebraic latent class model. In the hyperplane of tables summing to one, border rank at most $r$ means membership in the Zariski closure of mixtures of $r$ product laws. Indeed on the dense parameter open with nonzero factor sums and total sum, normalize each factor and absorb its sum into the mixing weights before normalizing the table. Real strictly positive probability parameters are Zariski dense in the normalized parameter space. For symmetric border rank use identically distributed factors within each component. See [Drton, Sturmfels and Sullivant, section 4.1](https://math.berkeley.edu/~bernd/owl.pdf). Membership in this closure allows limits over the complex numbers. The proof gives no lower bound on the difficulty of deciding existence of an actual nonnegative mixture.

## Succinct tables and asymptotic rank

There is also a multiplicative version. Given a nonzero binary tensor by an entry circuit, apply the construction to its grouped $k$th power. Entries of that power require only $k$ evaluations and a product. The resulting asymptotic rank is between $a^k$ and $a^k+1$, since taking grouped powers samples a subsequence of the root limit. Thus an estimate within a fixed two-sided factor $B$ for such tables yields an estimate of $a$ within $(2B)^{1/k}$ by taking a $k$th root. One can achieve relative error $\epsilon$ at circuit cost polynomial in the original size and $1/\epsilon$ for fixed $B$, with ordinary rounding slack. Here the estimator must work for the enlarged local alphabets.

For an explicit conditional example, take the graph-tensor gap in [Euclidean prices for tensors and graphs, Corollaries 8.29–30](https://hexagonmath.org/pdf/2612.00226v7), retaining its Theorem C hypotheses (H1), (H3), (H5), (H6), (H13). With fixed wire dimension $q\ge2$ its binary entry test checks equality on each wire. Replace each local alphabet by its signed double. Estimating the resulting probability table's asymptotic rank within $q^{c|E|/2}$ would estimate the original within $2q^{c|E|/2}\le q^{c|E|}$ for sufficiently large graphs, contradicting the cited hardness unless P equals NP. Here $c$ is the positive constant of the original bound, decreased if needed for a two-sided convention. This corollary is conditional and uses succinct input. The transfer theorem itself is unconditional.

## Unrestricted catalysts on positive probability tables

**Theorem.** Exact catalytic restriction is NP-hard even between strictly positive rational three-way tables of the same format with all pairs uniform. Each has at most three entry values and can be required to differ entrywise from uniform by at most $2^{-N}$ in relative terms, where $N$ is the largest alphabet size. All ordinary and border ranks agree between source and target at every power. The yes cases require no catalyst and the no cases exclude every finite catalyst at every positive power.

Start from the binary lists of [the capacity theorem](Catalyst.md), padding the third spaces to a common size. Apply the signed construction to each with the same $\delta=2^{-N}$. On each leg the all-ones vector is linearly independent of the subspace spanned by sign differences. Consequently, up to invertible changes on the supports and harmless zero padding, the two tables are respectively $T\oplus 1$ and $Q\oplus 1$. Nonzero coefficients on the two summands can be absorbed by scaling one leg independently on the two subspaces. Padding does not affect restriction in either direction since inclusion and projection are available.

A yes map extends by the identity. In a no instance the original $m$ vectors still form the same sublist, and the new target has one more independent label occurring only once. Thus its highest multiplicity is still $m-1$. The capacity theorem applies unchanged. Each rank at power $j$ is $(2m-1)^j$ by the same flattening argument. This proof needs neither of the two border-rank gap inputs nor any graph-tensor price hypothesis. The maps are arbitrary linear maps, with no stochasticity constraint.
