# Independent residue fields and exact multiplicities for integral Chow companions

We combine the [field profiles of multisections](../FieldProfiles/README.md) with the [integral Chow companion construction](../IntegralChowCompanions/README.md). The issue is that small extensions of the ground field may acquire extra cosets in a twist. We construct a finite solvable group for which the desired coset is unique and every other orbit is larger than a prescribed bound. This removes all extra multiplicities in the tested range.

## 1. Statement

Write $F=\mathbb Q(s)$. Fix integers $B,n,m\ge1$. For each label $a=1,\ldots,m$ and level $i=1,\ldots,n$ choose a finite list of finite extensions $E/F$ of degree at most $B$, counted up to $F$-isomorphism. Give each entry a positive integer multiplicity. Empty lists are allowed. Denote the resulting multiplicities by $c_{a,i}(E)$, taken as zero off the list.

There exist $m$ marks on a single smooth rational cubic over $\mathbb Q$. The full schemes $X_{a,j}$ of linear extensions of mark $a$ by $j$ dimensions admit compatible maps to $\mathbb P^1_s$. The following statements hold.

1. The diagrams are mutually isomorphic over every completion of $\mathbb Q$, over the unchanged line. The corresponding total spaces and generic fibres are isomorphic by integral finite correspondences over their respective ground fields, and have isomorphic integral Chow motives. The same comparison holds for smooth fibres over a common rational parameter.
2. The total spaces and geometric generic fibres are smooth projective geometrically integral with ample canonical bundle and arbitrarily large dimension. Every closed point of the line lifts over its residue field. The generic fibres have index one and points over every completion at a nontrivial absolute value of $F$ and over every henselization at a nontrivial Krull valuation.
3. For every $L/F$ of degree at most $B$, the number of closed points with residue field $F$-isomorphic to $L$ on the generic fibre at $(a,j)$ is
$$
 \begin{cases}
 \infty &\text{if some }i>j\text{ and some }E\hookrightarrow_F L
                      \text{ satisfy } c_{a,i}(E)>0,\\
 c_{a,j}(L)&\text{otherwise}.
 \end{cases}
$$
   Here infinity is countable. The formula counts closed points, without counting choices of residue-field identifications.

In particular the top-level lists can be completely independent and need not be closed under taking overfields. The same holds for the list at a single level when all higher lists are empty. For example one companion may have exactly one rational point on the generic fibre and no closed point in degrees $2,\ldots,B$, while a second has no closed point of any degree through $B$. A version over number fields in §6 gives exact counts on all bounded-degree extensions and on finite étale covers. No Diophantine-definition hypothesis is needed.

## 2. A group with no small exceptional orbits

Start with a finite solvable group $H$ and an outer automorphism $\alpha$ implemented by conjugation by a unit $w$ of $\mathbb Z[H]$, supplied by [Hertweck's normalizer counterexample](https://annals.math.princeton.edu/articles/10997). Choose a prime $r>B|H|+2$ and put
$$
 P=H^r\rtimes\langle\tau\rangle,\qquad
 |\tau|=r,
$$
where $\tau$ cyclically permutes the $r$ positions. Its centre $D$ is the diagonal copy of $Z(H)$. Indeed a nontrivial shift cannot centralize elements supported on one coordinate, and an element of the base centralizing both the base and the shift is a constant central tuple. Set $J=P/D$.

Applying $\alpha$ to every coordinate and fixing $\tau$ gives an automorphism $\beta$ of $P$. Conjugation by $w^{\otimes r}\in\mathbb Z[H^r]^\times$ implements it, since that tensor is shift-invariant. The quotient gives an automorphism $\gamma$ of $J$ implemented by the image unit $v\in\mathbb Z[J]^\times$. We need two properties.

**Large conjugacy classes.** Every nonidentity conjugacy class of $J$ has size greater than $B$. For a noncentral element of $P$ in the base, a nonconstant tuple has $r$ distinct cyclic translates. A constant noncentral tuple has at least $2^r$ conjugates by the base. For an element involving a nontrivial shift, a base tuple commuting with this element is determined by its first coordinate. Indeed the commuting equations successively specify the entries around a single cycle by conjugation. Hence the base orbit has size at least $|H|^{r-1}$. Each bound is at least $r$. Passing to $J$ shrinks a class by at most $|D|\le |H|$. In particular $J$ is centreless.

**No inner restriction at small index.** There is no subgroup of $J$ of index at most $B$ on which $\gamma$ agrees with conjugation by an element of $J$. Suppose otherwise and lift the subgroup and the conjugating element to a subgroup $U\subseteq P$ and an element $g\in P$. On $U$ the map
$$
 x\longmapsto \beta(x)(gxg^{-1})^{-1}
$$
takes values in $D$. It is a homomorphism since the discrepancy is central. On its kernel the two maps agree exactly. Intersect that kernel with $H^r$ to obtain a subgroup $V$ of index at most $B|D|<r$ in $H^r$.

If $g$ has zero shift, the projections of $V$ to all coordinates are proper subgroups of $H$. Otherwise $\alpha$ agrees with an inner automorphism on all of $H$ in that coordinate. Thus the index is at least $2^r$. If the shift is nonzero, the relation $\beta(x)=gxg^{-1}$ determines every coordinate of $x$ from the first by cycling around the positions, using invertibility of $\alpha$. The index is at least $|H|^{r-1}$. Both cases contradict the index bound.

## 3. Matching and nonmatching twists

Choose $q\ge1$ with $2^q\ge m$ and select $m$ distinct binary strings $\lambda$ of length $q$. In $G=J^{q+1}$ put
$$
 \rho_\lambda(h)=
 (h,\gamma^{\lambda_1}(h),\ldots,\gamma^{\lambda_q}(h)).
$$
For any two strings the unit
$$
 1\otimes v^{\mu_1-\lambda_1}\otimes\cdots\otimes v^{\mu_q-\lambda_q}
 \in\mathbb Z[G]^\times
$$
intertwines $\rho_\lambda$ with $\rho_\mu$.

Consider $T_\lambda=G/\rho_\lambda(J)$ with its left action by $\rho_\mu(J)$. We claim that among its orbits of size at most $B$ there is exactly one singleton when $\lambda=\mu$, and no orbit when $\lambda\ne\mu$.

Each coset has a unique representative with first coordinate $1$, written $(1,x_1,\ldots,x_q)$. Acting by $h\in J$ replaces $x_i$ by
$$
 \gamma^{\mu_i}(h)\,x_i\,\gamma^{\lambda_i}(h)^{-1}.
$$
For equal strings the orbit projects onto the conjugacy class of each $x_i$. By §2 a small orbit requires all $x_i=1$, which does give a fixed point. For different strings choose a differing coordinate. If the stabilizer had index at most $B$, on that subgroup the coordinate formula would make $\gamma$ conjugation by $x_i$ or $x_i^{-1}$. Section 2 excludes both alternatives.

Since $J$ is solvable, choose a Galois extension $K/\mathbb Q$ of group $J$ with cyclic decomposition groups everywhere, by [Shafarevich's theorem as stated by Kim and König, Theorem 5.1](https://arxiv.org/pdf/1911.08742#page=13). Regard $T_\lambda$ as a constant finite scheme before twisting. Its twist using $\rho_\mu$ has exactly the above orbit sizes as closed-point degrees. This remains true over $F$ since $K$ and $\mathbb Q(s)$ are linearly disjoint. In particular, over **any** extension of $F$ of degree at most $B$, the only possible point is the distinguished rational one in the matching case. A point over such an extension must factor through a residue field of degree at most $B$. The same conclusion holds over number fields of degree at most $B$.

## 4. Building the diagrams

Write $\lambda_a$ for the string of label $a$. For each listed field $E/F$ use the normalization $C_E$ of the parameter line in $E$, finite over the line. Take the prescribed number of disjoint copies. Multiply each block for label $a$ by $T_{\lambda_a}$, and form the disjoint union over all labels and entries at each level. At the last level add two blocks with trivial action.

* The auxiliary norm block $W_{B+1}$ of [the multisection theorem, §§2–3](../MultisectionDegrees/README.md) gives smooth lifts over every residue number field and has no generic points over extensions of degree at most $B$.
* The constant finite block $Z$ of [the same construction, §4](../MultisectionDegrees/README.md) has two coprime point degrees greater than $B$ and points over every completion of $\mathbb Q$.

Apply the construction of [the multisection theorem, §4](../MultisectionDegrees/README.md) with the finite group $G$ permuting copies of the blocks and acting trivially on the auxiliary product of curves, the parameter line and the column space. Here are the details ensuring compatibility with the twists.

Embed the blocks equivariantly in disjoint coordinate spaces. As in [the companion construction, §3](../LocalCompanions/README.md), take the invariant equations for the prescribed unions of blocks using orbit products. Outside the union one may choose an equation of a common bidegree nonzero at every point of a given finite orbit by avoiding finitely many linear conditions. Taking its product over the group and then a basis of the span of such products recovers the intended set. Invariant forms of sufficiently divisible degree generate the hyperplane power everywhere by the same argument applied to linear forms. Use these generating forms in the full-rank prescriptions on all accessible auxiliary slices except the distinguished one. Thus the matrix evaluation and first-jet arguments remain valid. This procedure preserves the prescribed **sets** of points on the distinguished slice. We will only count closed points there. The smooth total incidence schemes are identified with the full extension schemes on all tests by the original quadratic presentation.

Twist this diagram by $\rho_{\lambda_a}$ for each label. The ambient coordinate vector space descends as a vector space by linear Galois descent. The incidence matrices in the descended coordinates therefore have rational coefficients. As in [the integral companion theorem, §2](../IntegralChowCompanions/README.md), use a common degree for their presentations in extension directions, linear in the last factor before forming quadrics. Apply the simultaneous realization over a disjoint union of $m$ rational points, giving all marks on a single cubic.

The conclusions on smoothness, connectedness, positivity and dimension follow from the multisection construction, since they hold before twisting and descend. The two common blocks give the local and index assertions by [the multisection theorem, §5](../MultisectionDegrees/README.md). In particular one lifts on the norm block before mapping to the incidence family at a horizontal place. The geometric flag identifications and maps to the auxiliary product descend because $G$ acts trivially on the column space and the product.

The units of §3 imply elementwise conjugacy by equality of complex characters, hence conjugacy on each cyclic decomposition group. This gives the asserted local isomorphisms over the parameter line. The same units yield inverse integral finite correspondences by [integral descent of the graph cycles](../FiniteCorrespondences/README.md). The construction applies over $\mathbb Q$ to the total spaces and over $F$ to the generic fibres using $K(s)/F$, and gives integral Chow isomorphisms. The graphs respect the base and auxiliary coordinates.

## 5. Counting the closed points

Over any extension of $F$ of degree at most $B$, the auxiliary curve argument of the multisection theorem confines the point to the distinguished slice. The two common blocks supply no points in this range. By §3 the coset coordinate is unique on the matching blocks and absent elsewhere. Thus the small-degree points in diagram $a$ are precisely those of its own blocks with the original multiplicities. There is no extra factor from embeddings of the listed fields.

More explicitly, a block of level $i$ over its generic field $E$ contributes to level $j\le i$ its product with $\operatorname{Gr}(j,i)$, since the disjoint columns give kernel the first $i$ coordinate directions. This description is on underlying points. It computes residue fields as well, because the block and the Grassmannian coordinates recover the point in both directions. Over a perfect field equality of geometric point sets of closed subschemes also identifies their reductions.

At $j=i$ a finite copy therefore contributes exactly one closed point with residue field $E$. At $j<i$ there is a positive-dimensional affine chart over $E$. It supplies infinitely many closed points with residue field isomorphic to any prescribed finite extension $L$ of $E$ in the degree range. Fix an embedding $E\hookrightarrow_F L$, use a primitive element of $L/E$ in one coordinate and vary it by translation in $E$. Each closed point has only finitely many conjugate presentations. Conversely every residue field arising here contains a copy of $E$.

These observations give the formula in §1. If desired one may add a block $C_E\times\mathbb P^1$ to force infinite multiplicity at the same level as well. In that variant the infinity clause also applies at this level for every overfield of $E$.

## 6. Exact bounded number-field counts and finite covers

There is a separate version without the parameter line. Fix any nonnegative integers $c_1,\ldots,c_m$. In the one-level construction over a point take $c_a$ copies of the coset scheme $T_{\lambda_a}$ for each label, together with the common finite $Z$ but no norm block. Use the same group and the bounded-degree curve construction of [the smooth extension theorem](../SmoothExtensions/README.md). Write $A$ for the auxiliary product of curves and $o$ for its distinguished rational point. Then the resulting smooth projective varieties $X_a$ satisfy
$$
 \#X_a(L)=c_a\qquad ([L: \mathbb Q]\le B).
$$
Indeed every point projects to $o$ and there is a unique rational matching coset, with no other coset accessible over $L$. The column space has dimension one.

The [finite cover comparison](../FiniteCorrespondences/README.md) gives the equivalence of finite étale cover categories by pullback from $A$, with local isomorphisms over $A$ and natural integral finite correspondences after every finite étale pullback. In this version the point multiplier is exactly one. For each finite étale $T\to A$,
$$
 \#(X_a\times_A T)(L)=c_a\,\#T_o(L)
 \qquad ([L: \mathbb Q]\le B).
$$
This follows directly by counting fibres at $o$. The comparison on all covers uses the same units and all supports lie over equal values in $A$. The common finite block still gives index one and a nonempty étale Brauer–Manin set. In this version each mark is a linear space on the same smooth rational cubic, and these assertions again need no arithmetic conjecture.
