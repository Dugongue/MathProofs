# Listing by restriction of a linear space

This sufficient test works directly on equations. It does not require $M$, an estimate of a counting function or prior knowledge of an isomorphism.

## Restriction and probes

Let $S$ be a computed linear space of moment vectors over a finite field $k$, indexed by monomials in $m$ variables up to degree $D\ge1$. Include the constant. The space must contain every evaluation $v(x)$ at a genuine solution. There is no converse requirement. Write $R$ for restriction through degree $D-1$ and let

$$
 (P_i y)_A=y_{x_i A},\qquad
 K=S\cap\ker R,\qquad P_\ell=\sum_i\ell_i P_i
$$

for a linear form $\ell$. Use ordinary monomials, or reduced ones modulo $x_i^{|k|}=x_i$ with the products reduced accordingly. The latter reduction preserves the degree filtration. Always $P_\ell v(x)=\ell(x)Rv(x)$. The maps $R,P_1,\ldots,P_m$ have zero joint kernel on the whole coordinate space.

A probe specifies one or several linear forms and a list of possible joint values covering all solutions. Suppose a sequence of probes has at most $B$ combinations of joint answers in the product of its lists, and the joint kernel of the corresponding $P_\ell$ on $K$ is zero. The last condition is testable by ordinary rank.

**Theorem 1.** Given the probes, all solutions can be listed in $B$ times a polynomial in the explicit linear data, verification cost, and field size. If the field is specified in binary, the dependence after the probe stage can instead be polynomial in its bit length using total unambiguous computation. No factoring oracle is needed.

**Proof.** Starting at $U=S$, for a probe and proposed values $b_\ell$ replace $U$ by

$$
          U\cap\bigcap_\ell\ker(P_\ell-b_\ell R).
$$

Branch over the listed answers and discard zero spaces. Every true evaluation survives its own path. On the kernel of $R$ all the values drop out of these equations. Therefore $R$ is injective on every surviving space after the probes. Duplicated probe entries can be removed.

Next split successively on each variable $i$ using every field value $b$ for which $U_b=U\cap\ker(P_i-bR)$ is nonzero. The children form a direct sum inside $U$. Indeed choose a left inverse $J$ of $R|_U$ extended linearly to the whole lower coordinate space, with values in $U$. Then $U_b$ lies in the $b$-eigenspace of $JP_i|_U$. Eigenspaces at distinct eigenvalues are linearly independent as a family. Thus the sum of dimensions can never increase in this phase and the number of live nodes at any level is at most $B\dim S$. Recheck the resulting words and remove repetitions. This proves the first bound, including a bound on output size.

For a large explicit field, compute the characteristic polynomial of that endomorphism and its monic gcd with $X^{|k|}-X$ by modular powering. The gcd splits with distinct roots. Guess their sorted list in the fixed field encoding and check the product of the corresponding monic linear factors against the gcd, including the empty list for degree zero. This has exactly one successful guess. Test the actual child kernels at just those roots. Use canonical bases and process the entire queue on a single computation, guessing only such unique lists. This yields the second bound. $\square$

A coordinate probe can always be chosen to lower the dimension of the current kernel if it is nonzero. Hence $B\le |k|^{\dim K}$ suffices, and this is often a loose bound. For example take binary variables $x_1,\ldots,x_m$ with $x_ix_j=0$ for distinct $i,j\ge2$ and degree two in squarefree coordinates. The top kernel has dimension $m-1$ but the probe $x_1$ alone kills it, since its products see all $x_1x_i$. There are $2m$ solutions.

Any uniform test with a fixed polynomial budget may stop and report inconclusive on exceeding the budget. Both positive and negative conclusions following a completed listing are exact. For a verified $M$ relation, one can run the bounded listing on each original score row separately. If every nonempty input has at least its winning row covered, then the presence of any rechecked solution decides membership, with both unambiguous polarities. For an always occupied system with arbitrary winning output, complete coverage of the winning row permits taking the largest recovered score.

## Constructing the space

For equations over $k$ use the homogeneous linear constraints on moments obtained by multiplying each equation by all monomials up to its remaining degree budget. Replace evaluated monomials by moment variables. A constant term uses the constant moment. Do not fix it to one in this linear space. Use a fixed formal degree per family even when some particular residual loses terms. For fixed $D$ the space is of polynomial description size. All solutions give valid moment vectors. Higher equations may be left to final verification.

For systems of the form $F_i(x)=b_i$ with fixed positive degree budgets the kernel on the top layer is independent of $b_i$, since every multiplier of the right side has degree at most $D-1$. More generally the same conclusion holds when target-dependent terms all have degree strictly below their family's formal degree. This simple observation makes the following tests **source-only**.

## Graphs

For equal-size simple graphs let $x_{ui}$ encode a bijection from source vertices $u$ to target vertices $i$. Work in binary squarefree coordinates. Impose row and column sums one, pairwise conflicts in every row and column, and the linear equations $A_X x=x A_Y$. Use degree budgets one, two and one respectively. The constraints enforce permutation matrices and the recheck enforces isomorphism. If $X$ is isomorphic to $Y$, relabelling the target by any transporter carries the self-system to this system and permutes its moment coordinates degree by degree. Thus their kernel dimensions agree.

For fixed $D$ and fixed $c$, the condition $\dim K_{X,X}\le c\log_2(n+2)$ gives deterministic polynomial comparison of $X$ with every $Y$. Compute the pair dimension too and reject if it differs. Otherwise use the listing bound. One can also select a constant number of whole source rows as probes if the joint kernel of their coordinate maps on $K_{X,X}$ is zero. Their answer lists have $n$ possible unit vectors per row. The joint-kernel test transfers under target relabelling without knowing the transporter. Find row sets of fixed bounded size by enumeration, reject a pair that fails the same test and otherwise list. These conditions bound the number of isomorphisms. They need not hold for large stabilizers.

## Tensors in arbitrary characteristic, with scalar multiplicity removed

Use three named slots of positive dimensions $n_i$ over the explicitly presented field $F=\mathbb F_q$, with dense coordinates. Writing separate forward and inverse matrix variables has a basic defect for this test. All genuine ordinary transporters come in scalar families of size $(q-1)^2$, and the raw top layer can contain unconstrained monomials in just one block. We instead use the effective linear map and allow projection from higher degrees.

Put $n=n_1 n_2 n_3$. Take two $n$ by $n$ matrix variables $T,U$ over $F$. Regard each as a three-tensor in the three matrix spaces by pairing the output and input indices in each slot. Impose

$$
 TU=UT=I,\qquad TX=Y,\qquad UY=X,
$$

and all two-by-two minors of each single-slot flattening of each variable. The latter have formal degree two, as do the inverse equations. The vector equations have formal degree one. These lists are polynomial in the dense input length. Invertibility makes the flattened tensors nonzero. The first flattening of rank one splits off a matrix factor. The second then forces the remaining two-slot factor to have rank one, for instance by restricting its rows and columns at a nonzero entry of the first factor. Thus $T=A_1\otimes A_2\otimes A_3$, with each factor invertible since a nonzero kernel vector would give one for $T$. The same holds for $U=T^{-1}$. Conversely any ordinary transporter yields such a point. The three factors can be read by rank-one factorizations with fixed pivots. Any two factorizations differ by nonzero scalars of product one, since every one-slot flattening determines its factor line.

Use $k=F$ or expand in the given basis over $k=\mathbb F_p$ in characteristic $p$. Fix $E\ge D\ge1$ with $E\ge2$. Form the degree-$E$ linear space as above and **project** it onto moments through $D$ to obtain $S$. This allows lower-degree consequences of higher-degree equations to remove free top entries. More generally one can close the constraints through degree $E$ under linear combinations and multiplication by variables whenever the polynomial before multiplication has degree at most $E-1$. At each round intersect the current constraint space with the lower-degree subspace by elimination, multiply a basis and enlarge the span. Stop when stable. Every solution still survives and dimension bounds the number of strict enlargements.

**Equivariance.** On a positive ordinary comparison let $H$ be any pure invertible tensor of matrices carrying $X$ to $Y$. The substitution $(T,U)\mapsto(HT,UH^{-1})$ transports the self-system to the comparison system. The first inverse residual is conjugated by $H$ and the second unchanged. The first vector residual is multiplied by $H$ and the second unchanged. Each matrix factor space is acted on by an invertible linear transformation, so each flattening changes by invertible row and column maps. The new minors are linear combinations of the old minors by determinant expansion, and the inverse gives the reverse inclusions. These identities remain valid in the prime-field coordinates after expansion.

On polynomials the substitution and its inverse preserve the degree filtration, also after reduction to finite-field monomials. They transport the spaces of equation multiples with the stated formal budgets in both directions. The same holds for the closure operation since substituted variables are linear forms. Dually they identify the projected spaces and commute with restriction to lower degrees in their respective bases. In particular $\dim K$ agrees for the comparison and the self-system. Only the existence of $H$ is used in this proof.

**Corollary 2.** With bit length $N$, fixed $E,D$ and fixed $c$, the source condition

$$
                (\dim K_{X,X})\log_2 |k|\le c\log_2(N+2)
$$

gives both unambiguous polarities for ordinary and special-linear comparison against every target. For $|k|$ polynomially bounded in $N$ and $q$ also polynomially bounded, both algorithms are deterministic polynomial time. For the ordinary test only $|k|$ needs this size bound. The same conclusions follow on a pair whenever a uniform probe selection succeeds with polynomial product of answer-list sizes and valid list coverage.

Indeed reject if the kernel dimensions differ. Otherwise list the effective maps by Theorem 1. If $K=0$ no preliminary probes are needed even in large characteristic. For each recovered factorization put $d_i=\det A_i$. An ordinary map has a special-linear lift precisely when there exist $\alpha,\beta\in F^*$ with

$$
     \alpha^{n_1}=d_1^{-1},\qquad
     \beta^{n_2}=d_2^{-1},\qquad
     (\alpha\beta)^{n_3}=d_3.
$$

These equations scale by $\alpha,\beta,(\alpha\beta)^{-1}$ respectively. Enumerate the roots of the first two equations by the sorted-list method and test the third on their Cartesian product. This also counts all special lifts without duplicating a map. The ordinary count is $(q-1)^2$ times the number of effective maps. A deterministic alternative for polynomial $q$ is direct field enumeration. For fixed higher order take one independent scalar per slot except the last, and test the forced final scalar in the same way.

This condition is a check on a specified finite-dimensional system. For example, in format $(1,1,1)$ with nonzero source the two vector equations fix $T,U$ on the self-system. Their multiples fix every positive-degree moment from the constant and $K=0$ for every field. We have no general bound on the required projection degree for larger rigid inputs. In particular a small actual stabilizer alone is not being used as a hypothesis guaranteeing a small relaxation.

## Removing supplied symmetries before listing

There is a useful variant with arbitrarily large stabilizers. Suppose a permutation subgroup $H$ of the source automorphism group is given by generators. For every isomorphism tuple retain only the lexicographically least member under right composition by $H$. The selection is polynomial time by the same orbit procedure as in [Periods](Periods.md). For graphs one can impose it with **quadratic equations and no new variables**. For each $u$ take its orbit under the pointwise stabilizer in $H$ of the earlier source vertices. For each other $v$ in that orbit forbid $x_{ui}x_{vj}=1$ when $i>j$. The inequalities are necessary by composing with a group element fixing the earlier vertices and sending $u$ to $v$. Conversely at the first difference in a competing tuple, the composing element must fix all earlier vertices because the tuple is injective. The inequalities preclude a smaller tuple. Thus each coset has precisely one representative. This applies also to permutation constraints in other systems with an injective list of values and the same right action.

Use the pairwise linear test after adding these constraints. This version depends on the order of target vertices, so the self-system transfer is not asserted. For complete graphs with $H$ the full symmetric group, the inequalities force vertex $u$ to map to $u$. There must be room for $u-1$ smaller images and $n-u$ larger images. Add these forced linear equations before taking moments. At degree two, multiplying the linear equations by each variable kills every top entry on $K$, even though the original transporter count was $n!$. More generally one may use the same bounds within any supplied symmetric block, keeping all choices consistent with the bounds. No small-kernel guarantee follows merely from the availability of a subgroup.
