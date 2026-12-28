# Independent signs and partial symmetry

Use the [model](README.md). The numerical results here use [the chain](Depth.md), including its proof for a cap on each individual orbit.

## Row groups

For determinant over a field of characteristic different from two, any supported $A_m$ in the row group forces $(1-o(1))2^m$ expressions and an orbit of size at least $(2-o(1))B_m$. Test on the identity and one row swap. This applies on permutation matrices alone. For unrestricted operations and just this group it is tight up to the cost of reading the matrix. Supply the remaining rows in fixed order to the final gate. Equivalently restrict to a variable $m$ by $m$ minor with identity padding.

Let $H\le A_n$ lift, of index $D$. For a row group containing odd permutations take its even part (exact computation of determinant on all permutation matrices already excludes odd row lifts). If $D<\binom nk$ for $k\le h$ and $D<B_n/2$, the preliminary test gives $m\ge n-k+1$. Thus $D=\exp(o(n))$ forces $2^{n-o(n)}$ gates, and $D<n^d$ for fixed positive integer $d$ forces $m\ge n-d$ eventually. At index $\binom nd$, fixing a $d$-set setwise and retaining even total parity shows why the degree estimate cannot generally improve at this scale. For every $D$, the last group estimate gives
$$
 m\ge c n(2D)^{-2/n}
$$
for an absolute $c>0$, interpreting $m=1$ if no supported group of degree five or more occurs. In particular **any** row subgroup of index $\exp(O(n))$ forces exponential size, even past the central coefficient.

## Adding the costs

Suppose the input action extends to a product of symmetric groups, with bounded supports in each coordinate, and each alternating factor lifts. Suppose the output changes under an odd permutation of each separate coordinate. Then as $\min_i m_i\to\infty$ the number of expressions is at least
$$
 (1-o(1))\sum_i 2^{m_i}.
$$
There is no bound on the number of factors. For each coordinate select the disjoint chain orbits, or if some individual orbit exceeds $2^{m_i}$ select just that one and charge $2^{m_i}$. Otherwise charge actual selected sizes. The error is uniform by the minimum degree. In any full product orbit at most one selected orbit per coordinate occurs, since individual orbit size is constant there by normality and the selected sizes differ within a coordinate.

Restrict to charged coordinates in this orbit, with stabilizer $H$ of one point in their product. Its index $N$ is at most the full orbit size. Put $G_i=A_{m_i}$, $K_i=H\cap G_i$, $P_i$ the projection of $H$. Each charge $c_i\le [G_i:K_i]$. For the set $R$ of proper projections, projecting away coordinate $i\in R$ gives
$$
 N\ge c_i\prod_{j\in R\setminus\{i\}}[G_j:P_j]\ge c_i(\min m_j)^{|R|-1},
$$
by simplicity and the order bound for the coset action. This covers the sum over $R$.

For full projections $F$, $K_i$ is trivial by simplicity and positive orbit movement. The kernel of projection to $R$ projects normally in each full coordinate. Its nontrivial projections form a product of diagonals by the [group argument](Groups.md), with no singleton factor. Thus $N\ge\prod_{i\in F}\sqrt{|G_i|}$. Since $2^{m_i}=o(\sqrt{|G_i|})$ uniformly and the product dominates the sum of these square roots for nonempty $F$, the extra charges total $o(N)$. Summing proves the assertion.

In particular independent even row and column symmetry forces $(2-o(1))2^n$ for determinant. For disjoint row blocks alone the additive estimate is tight up to lower order and input collection. Use one oriented construction per block, retaining each sorted multiset and sign. The tuple of results determines the product orbit of the input, so an unrestricted gate can evaluate the answer. Independent columns as well require a different upper construction, which is left open.

## Signs and quotients

The earlier alternating quotient and chief-factor arguments concern odd extensions in the closure of a permutation group on ordered pairs. A circuit can have a kernel of lifts acting trivially on symbols. Formal unfolding kills this kernel and preserves the quotient action. On the trimmed expression DAG the group of symbol permutations fixing the output expression acts by renaming, since every subexpression is then carried to a subexpression. Hence one may test independent odd extensions directly without assuming a splitting of the original group of lifts.

More precisely if the even product fixes the expression, its stabilizer inside the symmetric product is the inverse image of a binary linear subspace of sign vectors. Every coordinate unit outside that subspace contributes to the additive proof even for a semantically invariant answer. A sign character on the answer excludes exactly those sign vectors on which it is negative, provided the answer differs from its negative somewhere (additional syntactic exclusions are possible). For determinant on disjoint blocks this character is total sign. A diagonal permutation repeated on $q$ row copies contributes its sign to power $q$. Each symbol still has singleton support for this factor. Odd $q$ gives the degree-$m$ bound, even $q$ gives no semantic witness. In the even case with only diagonal symmetry an unrestricted gate on the multiset of aligned row tuples suffices. The same sign calculation works for Vandermonde on distinct letters, Pfaffian under simultaneous relabeling of an alternating matrix, and odd powers of determinant. For Pfaffian take ordered matrix entries as symbols on the stable skew-matrix domain and test on the standard symplectic form. The matching expansion changes by the permutation sign. For Vandermonde use a field with enough distinct elements or formal polynomials.

An abstract alternating chief factor alone supplies neither bounded input supports nor a specified action on the output. The independent-sign result for small binary structures cannot simply be applied to a group of chosen lifts that need not be the full automorphism group. The quantitative argument above needs the indicated actions on symbols.

## Approximation by partial orbit coverage

Allow an arbitrary circuit with distinct expressions $E$, without any lifts. For uniform $\sigma\in A_n$ put $p_e=\Pr[\sigma e\in E]$. Write $f$ for an even-invariant target on a stable domain. Assume at every input the renamed root returns $f$ with probability greater than half. This includes exact computation. Form the union of all renamed expression DAGs and put a strict-majority gate with fixed tie default over the renamed roots, retaining multiplicities. It is symmetric, computes $f$, and adds one depth level. On each orbit $O$ represented in $E$, $p_e=|O\cap E|/|O|$. Therefore for an odd-sensitive target
$$
 \sum_{e\in E}1/p_e\ge (1-o(1))2^n,\qquad
 \max_{e\in E}|O_e\cap E|/p_e\ge (2-o(1))B_n .
$$
The same maximum caps completed orbits, so the depth bounds apply with one level lost. The permanent proof also transfers its exponential orbit bound by this completion for simultaneous renaming. In particular a uniform floor $p$ costs a factor $p$ in the size lower bound. A harmonic mean floor suffices as well. On permutation matrices the success assumption follows from error below half separately on each parity class. Uniform error below a quarter suffices.

If each generator of a symmetric generating set with word diameter $\Delta$ loses at most $\epsilon |E|$ expressions, telescoping symmetric differences gives **average** coverage at least $1-\Delta\epsilon$. This alone cannot give the harmonic estimate. For example collect the rows, evaluate determinant at one ordered unrestricted gate, and feed that value and polynomially many distinct fixed constants into a projection gate. Only the last two expressions can escape, yet both have trivial stabilizer. Padding can drive the average arbitrarily close to one. Approximate equality of gate values is a different hypothesis and is not used here.
