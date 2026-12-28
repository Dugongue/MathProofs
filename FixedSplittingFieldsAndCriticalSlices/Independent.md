# Independent local obstructions in one genus

Let $E/K$ be a finite Galois extension of global fields with group $G$. Call a subgroup local if contained in some conjugate of a decomposition group.

## 1. An entire genus of independent coordinates

Choose a collection $\mathcal C$ of conjugacy classes of nonlocal prime-power subgroups and one representative $P$ per class. Write $p_P$ for its prime. For $J\le G$ let
$$
U_P(J)=\{gP\in G/P\mid gPg^{-1}\le J\}.
$$

**Theorem.** One concise absolutely indecomposable tensor in consecutive dimensions with finite commutative étale special stabilizer has the following based genus over every finite extension $B/K$, for both ordinary and special-linear equivalence. Put $J=\operatorname{Gal}(E/(E\cap B))$. Then
$$
\mathcal G(B)\simeq \bigoplus_{P\in\mathcal C}
\mathbf F_{p_P}[J\backslash U_P(J)] .
$$
The basis on the right denotes orbit sums. The entire genus over $K$ has one coordinate of order $p_P$ per selected subgroup class. Restriction to $B$ repeats each coordinate on all surviving $J$-orbits and forgets it if there are none. New classes over $B$ may have independent values on those orbits.

**Proof.** Use the kernel $M_P$ of
$$
\bigoplus_{L\text{ maximal proper in }P}\mathbf F_{p_P}[G/L]
\longrightarrow \mathbf F_{p_P}[G/P]
$$
as in *Exact local genera with a prescribed splitting extension*. The arrow sends basis vectors to their images under projection. For each $J$-orbit in $G/P$ its orbit sum lifts invariantly if the stabilizer of a point fixes some element of the fiber above it. This holds when $g^{-1}Jg\cap P$ lies in a maximal proper subgroup of $P$. Otherwise every source orbit over it has multiplicity divisible by $p_P$, by the fiber orbit lengths. Thus the cokernel on invariants has precisely the stated basis. Restriction of an orbit sum to a smaller subgroup simply splits it into smaller orbits, discarding those whose sums lift. At every completion the image subgroup is local, so this cokernel vanishes. The connecting map lands in the genus and exhausts it since the middle permutation module has zero locally trivial first cohomology by Shapiro and Chebotarev. Take the direct sum over $P$ and apply *Small tensors for abelian Galois modules*.

### All alternating systems at once

Suppose $G=\mathbf F_p^b$ with cyclic decomposition groups and take all $k$-planes for $2\le k\le b$. Write $u(r)={r\brack k}_p$ for their number in dimension $r$, zero for $r<k$. The base genus is the full vector space of dimension $u(b)$ over $\mathbf F_p$. For $\dim J=r$ the genus dimension after extension is $p^{b-r}u(r)$. The restriction image has dimension $u(r)$ and each nonempty fiber has size $p^{u(b)-u(r)}$. Indeed $P\subseteq J$ leaves $[G:J]$ orbits on $G/P$, and otherwise none survive.

For any prescribed set of forbidden $k$-planes use two classes, zero and the indicator vector of the set. Their equivalence over $B$ means that $J$ contains no forbidden plane. For **any space of alternating $k$-linear forms**, mark all planes on which some form is nonzero. The successful subgroups are exactly the common totally isotropic subspaces. The least equivalence degree is $p^{b-h}$ for maximum such dimension $h$, and all minimal fields are $E^J$ for inclusion-maximal such $J$. Every successful extension already contains its successful intersection with $E$.

For a $k$-uniform hypergraph on $b$ coordinates take the coordinate wedges of its edges. An independent coordinate span works. Conversely a basis of coordinate restrictions to a feasible $J$ cannot contain a hyperedge, since the wedge on that edge would be nonzero. Hence $h$ equals the independence number even when all linear subspaces are allowed.

For a concrete supply at two choose successive primes congruent to one modulo eight times the product of earlier primes and adjoin their square roots over the rationals. Dirichlet's theorem and quadratic reciprocity give independent square classes and cyclic decomposition groups.

### Size and exact transporters

In the elementary abelian example set $v=(p^k-1)/(p-1)$. The kernel module for each plane has dimension $p^{b-k}(pv-1)$ by counting source and target basis vectors. The abelian realization thus uses side
$$
O\big(1+p^2 p^b(1+b\log p)\,(u(b)p^{b-k}(pv-1))^2\log(2p)\big).
$$
For fixed $p$ this is polynomial in the base genus dimension and the splitting degree. At a successful comparison the number of special transporters is the size of the invariant kernel. For a single plane the invariant dimension is
$$
\sum_{L\text{ maximal in }P}|J\backslash G/L|
-|J\backslash G/P|+|J\backslash U_P(J)| ,
$$
by the cokernel calculation. Multiply the corresponding prime powers for the full system. The commutative stabilizer makes this count independent of the chosen successful pair.

## 2. A sharp simultaneous mark bound without the prime-power restriction

Now let $\mathcal C$ consist of arbitrary nonlocal subgroup classes. Write $M$ for the integral table of marks, whose column for $G/L$ lists the fixed-point counts at each subgroup class. It is triangular by order with diagonal $[N_G(L):L]$. For each selected $H$ let $d_H$ be the least positive denominator clearing $M^{-1}e_H$ and put $v_H=d_H M^{-1}e_H$. Its positive and negative parts give actual $G$-sets $U_H,W_H$ of equal size $c_H$ since their identity marks agree.

For $S\subseteq\mathcal C$ form the disjoint union $X_S$ of $U_H$ for $H\in S$ and $W_H$ elsewhere. These $2^{|\mathcal C|}$ sets belong to one local genus. Over a subgroup $J$ their comparison law is
$$
X_S|_J\simeq X_T|_J
\quad\Longleftrightarrow\quad
(S\triangle T)\cap\mathcal C(J)=\varnothing,
$$
where $\mathcal C(J)$ retains the classes having a representative in $J$. Indeed the mark differences are precisely the signed $d_H$ on the symmetric difference. Restriction agrees if and only if all marks inside $J$ agree, by the mark table of $J$. This gives exactly $2^{|\mathcal C(J)|}$ restricted classes from the list, with equal fibers. Taking the minimal excluded subgroups realizes any conjugacy-invariant downward-closed collection containing all decomposition groups as the successful subgroups of a single pair against the common reference. These comparisons transfer to the tensor, multiplication and hypersurface families of *Prescribing equivalence over every intermediate field*, in their respective characteristics.

**Optimality in the independent mark model.** Require each chosen mark to take two distinct values independently and all others to be fixed, allowing the values to vary between constructions. Then the least common underlying set size is $\sum_H c_H$. Indeed changing one mark from low to high changes the multiplicity vector by $k_Hv_H$ with $k_H$ a positive integer, by minimality of $d_H$. In any transitive orbit row choose the corner consisting exactly of coordinates with negative changes in that row. Nonnegativity requires the all-low entry to be at least the sum of the negative magnitudes in the row. Weight by orbit sizes and sum over rows. The resulting lower bound $\sum k_H c_H$ is attained with all $k_H=1$ by the displayed construction. This concerns independent marks and gives no size lower bound on unrelated tensor realizations.

For $G=\mathbf F_p^b$ and all $k$-planes this minimum is
$$
u(b)\,p^{b-k+1}\prod_{i=1}^{k-1}(1+p^i).
$$
Indeed inducing the single full-mark relation from $H$ multiplies its size by $[G:H]$ and its sole nonzero mark by the same factor. The primitive full-mark value inside $H$ is $p$ and the size there is $p\prod_{i=1}^{k-1}(1+p^i)$ by subspace Möbius inversion in *Prescribing equivalence over every intermediate field*. In the ambient group the multiplicity at a hyperplane of $H$ is minus the nonzero mark divided by $p[G:H]$, proving minimality.

The first construction describes all classes but uses commutative coefficients. The second accommodates arbitrary nonlocal subgroups and controls a selected list. The separation of orbit comparison from the number of lifts follows *Signed transport, minimal cut groups and restricted observations*.
