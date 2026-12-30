# Two descent tests when the chambers move

Keep the notation and the smooth ordinary stabilizer assumption of [the chamber theorem](Chambers.md). The tori, their weights and the root lines are calculated **once over the original field**. Work on both promised sides. In this note some tests are performed after extending the field, so the descent hypotheses matter on negatives too. A comparison over an extension by itself does not decide rational comparison.

For the source put $P=H_x/D_x$ and $b_j=|P^{F^j}|$. All component groups here refer to geometric points of the reduced constrained group. Put a fixed polynomial bound on extension degrees used in either test.

## 1. Coprime descent

Take the first positive $m$ within the bound for which each selected torus has an $F^m$-stable chamber. Require that such an $m$ exists. Use the invariant functional test of [Section 2](Chambers.md) with the $m$th power of the weight action. Suppose
$$
 b_m\le B,\qquad \gcd(m,b_m)=1
$$
for a fixed polynomial $B$ in the input size. Then comparison on the promise has between one and $b_m$ accepting words on positives and none on negatives.

Indeed, apply the chamber proof over $k_m=\mathbb F_{q^m}$ with the original tori and the chambers just selected. All the proof needs is that the tori are rational and the chambers stable over this extension. Each weight projector originally specified over a degree-$j$ field is available over a common extension with $k_m$ of degree at most $jm$ over $k$ through the [fixed embedding conventions](../FiniteFieldTensorEPAudit/circuits.md). No new torus selection is performed. Use polynomial majorants of the original bounds for the larger marked systems.

If a comparison exists over $k_m$, its geometric component is fixed by $F^m$. Let $S$ be the set of such fixed components. It is a torsor under $P^{F^m}$, so has size $b_m$. For a prime $\ell\mid m$, the permutation $F^{m/\ell}$ on $S$ has order dividing $\ell$. The number of fixed points is congruent to $b_m$ modulo $\ell$ and hence positive. It equals $b_{m/\ell}$ by the torsor property, and this divides $b_m$ by subgroup inclusion. Repeat, removing prime factors with multiplicities. We obtain an $F$-fixed component, which has a rational point by Lang's theorem on $D_x$. Conversely a rational comparison survives extension. This proves the assertion without assuming that the component group is abelian.

## 2. A geometric centralizer with no extra components

Now suppose
$$
 Z_{H_x}(T_x)\subseteq D_x,\qquad b_1\le B .
$$
In particular $Z_{H_x}(T_x)=Z_{D_x}(T_x)$ is connected and solvable. We need no bound on $b_j$ for $j>1$. Choose a chamber on each side by a fixed regular rational functional, allowing either chamber to move under Frobenius.

Call an alignment a geometric constrained comparison carrying the selected tori and these chambers to one another. Let $\pi$ be its permutation of named weight spaces and $\sigma_x,\sigma_y$ the two Frobenius permutations. Require this additional promise on positive inputs. At least one rational comparison component has an alignment whose $\pi$ satisfies
$$
 \sigma_y^m\pi=\pi\sigma_x^m
$$
for some $m$ within the degree bound. For instance, a common splitting field of polynomial degree suffices. Only the displayed commutation is needed, so the degree can be smaller. The comparison then has at most $b_1$ accepting words, with at least one on positives and none on negatives.

### The action on permutations

By [Section 4 of the chamber proof](Chambers.md) every geometric comparison component has an alignment. This part of that argument is geometric. All alignments in a given component form a coset of $Z_{D_x}(T_x)$ and give the same $\pi$. Two alignments giving the same $\pi$ differ by an element of $Z_{H_x}(T_x)$, which by hypothesis lies in $D_x$. Thus the feasible chamber-preserving permutations correspond bijectively to the geometric components.

For each side let $w$ be the Weyl element carrying the Frobenius image of the chamber to the original one. Put $\tau=w\sigma$ on its weight spaces. The action of Frobenius on comparison components, in these coordinates, is
$$
 \pi\longmapsto \tau_y\pi\tau_x^{-1}.
$$
In fact the actual Frobenius image of the map has permutation $\sigma_y\pi\sigma_x^{-1}$ and matches the transported chambers. Compose on the left with a representative of $w_y$ and on the right with a representative of $w_x^{-1}$. These representatives can be taken in $D_y$ and $D_x$ respectively by the factorization in the chamber proof. Hence these corrections stay in the same new component and restore the chamber conditions.

For precision, compute $w$ on weights using the [root direction and chamber calculation](../UnambiguousTensorIsomorphismAndStabilizerCertificates/Permutation.md). The reflection in a given root acts by reversing the ordered list of distinct weights on each affine line parallel to that root, within each named space. It has slope minus one there and preserves the finite list. Multiplicities of weight spaces do not affect this calculation. These permutations determine the linear action because the weights span. Replace each root by the primitive lattice vector on its ray. The corresponding coroot is multiplied by the removed integer factor, preserving the reflection and integral pairings. Weyl equivariance preserves this rescaled root system. The simple positive roots are the indecomposables for addition of positive roots. As long as the current positive system differs from the chosen one, a chosen simple root is negative in it. Reflect in the first such root. This decreases the number of discrepancies by one since the reflection permutes the other chosen positives. This takes polynomially many operations and requires no matrices representing Weyl elements in the stabilizer.

### Verification

Guess $\pi$ and perform the weight, dimension and oriented ray checks of the chamber proof, replacing the original Frobenius check by $\tau_y\pi=\pi\tau_x$. Find the **least** $m$ in range satisfying the displayed equality for the uncorrected $m$th powers, or reject if it does not exist. Mark the weight projectors by descent over $k_m$ as in [Section 3](Chambers.md), and use the solvable verifier with its dimension calculation. The marked source group is connected after reduction, so there is at most one accepting word per $\pi$.

A feasible geometric permutation passing the degree test has a rational marked comparison over $k_m$. Indeed the entire set of lifts of that permutation is an $F^m$-stable coset of the connected centralizer, and Lang's theorem applies. Conversely every successful lift gives a geometric alignment. The corrected equation says its component is $F$-fixed, so there is a comparison over $k$ by Lang's theorem on $D_x$. This proves soundness even when the particular alignment has no representative over $k$. The promise supplies at least one successful permutation on positives and there are at most $b_1$ fixed components. This proves the bound.

Both tests include arbitrary weight multiplicities. Neither chooses a rational Borel subgroup by guessing one of many conjugates. The second test uses the connectedness condition to interpret a permutation as a single component. Without that condition the same permutation could describe several components permuted by Frobenius.
