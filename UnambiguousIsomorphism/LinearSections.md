# Simple layers in the presence of simultaneous linear constraints

A finite relational structure on $\Omega$ carries one additional linear subspace $D\le F^\Omega$ over a fixed finite field. A comparison is a relational isomorphism carrying $D$ onto the corresponding subspace by coordinate permutation. We allow a fixed list of such subspaces, even over different fields. The supplied automorphism group is the full group preserving **all** the data. No bound is imposed on the dimension or codimension of a subspace.

**Theorem.** The [successive nonabelian socle reduction](SimpleLayers.md) works also for these structures, retaining one additional linear constraint per original one. The new full group is the quotient by the removed layers. The comparison correspondence is exact modulo the removed group and comparisons lift in polynomial time. The number of nonabelian layers is unrestricted.

In the construction for one nonabelian layer a point of the new domain has several copies, indexed by a partial choice of orientations. Forming a separate linear constraint for every global choice could be exponential, even for actions of disjoint simple factors. Instead we require every global choice to read a vector in the given subspace, and express **all** those requirements by one linear space of polynomial description size. This requires no splitting of an automorphism group over its inner subgroup.

## 1. Sections of the decorated points

Take one step of the cited construction, removing a normal subgroup
$$
                     N=\prod_{i\in I}S_i
$$
with the $S_i$ nonabelian simple. In the iteration take $N=\operatorname{Soc}(H)'$ for the current full group $H$. Only comparisons conjugating the selected subgroups are considered. In particular this holds for every comparison in the iteration.

Recall the ordinary part of the construction. Identify the simple factors with models $T_i$ common to both inputs, using the same model for isomorphic factors. An orientation in $B_i$ is an isomorphism $S_i\to T_i$ modulo inner automorphisms. A point $x$ has active indices $I(x)$ consisting of the factors moving it. Decorated points are classes of
$$
                      (x,(\phi_i)_{i\in I(x)})
$$
under simultaneous motion by $h\in N$ on the point and precomposition of the actual isomorphisms $\phi_i$ by inverse conjugation by $h_i$.

After fixing one representative for each orientation, write the decorated points as
$$
          (x,\beta),\qquad \beta\in\prod_{i\in I(x)} B_i .
$$
There are also nodes for the orientations and the ordinary relations of the construction. The result there gives all ordinary comparisons, each lifting uniquely modulo $N$ to an original relational comparison conjugating $N$. This statement is used at the level of the ordinary relations before imposing any additional subspace.

For a vector $v$ on the new domain and a global choice $r\in\prod_i B_i$, define
$$
                   \pi_r(v)_x=v_{(x,r|_{I(x)})}.
$$
The new subspace $\widetilde D$ consists of those $v$ with zero entries at the orientation nodes and $\pi_r(v)\in D$ for all $r$. Then
$$
                           \pi_r(\widetilde D)=D
                       \quad\text{for every }r.                         \tag{1}
$$
Indeed every vector of $D$ extends by using its entry at $x$ on all copies of $x$ and zero on orientation nodes. This argument works unchanged for nonempty affine spaces.

Let $\psi$ be an ordinary comparison of the decorated structures, with ordinary lift $f$. It gives a correspondence $r\mapsto r'$ of global orientations. For each $r$, using the selected representatives gives a lift $f_r$ by restricting to points decorated according to $r$. All $f_r$ differ from $f$ by elements of $N$ on the source. More explicitly, changing the actual isomorphisms within their prescribed orientation classes requires one inner adjustment per factor. This adjustment is independent of the point wherever that factor is active. The product therefore works on the entire domain.

Writing a star for transport of vectors by a bijection, we have
$$
                       \pi_{r'}(\psi_*v)=(f_r)_*\pi_r(v).
$$
If $f$ transports $D$ to $D'$, every $f_r$ does so since $N$ preserves $D$. Thus $\psi$ transports the new spaces, by the formula and its inverse. Conversely if $\psi$ transports them, (1) gives transport of $D$ to $D'$ by each $f_r$, hence by $f$. This proves exactness for the linear constraints, including equality of the new full group with $H/N$.

## 2. Compressing all section equations

Take defining equations for $D$, allowing affine right sides. For a single equation with coefficients $a_x$ and right side $t$, the condition on $v$ is that
$$
                 \sum_{x\in\Omega} a_x v_{(x,r|_{I(x)})}-t
$$
vanish identically as a function of $r$. On each finite set $B_i$ use the basis of functions consisting of one and all but one of the point indicators. This works over any field, including when its characteristic divides $|B_i|$.

Products of one basis function per index form a basis on the global product. For each $x$, expand its table of $v$ entries on $\prod_{i\in I(x)}B_i$ in the corresponding product basis, treating the entries as variables. Extend these basis names by constants outside $I(x)$. Only
$$
                     \prod_{i\in I(x)}|B_i|
$$
names are needed for $x$. Add the coefficients on equal names across all points and include the right side at the all-constant name. Set all resulting linear expressions to zero. They are equivalent to the entire family of equations by independence. Use explicit changes of basis on the individual tables. Each name may be written as a list of indices and nonconstant basis labels.

The sum of the displayed sizes over $x$ is exactly the number of decorated points. Thus the cost is polynomial in the input and output domain sizes. Each space can always be stored by at most the current domain size many equations. They add no points or relation names. The polynomial bound over all successive layers from Section 5 of [the socle reduction](SimpleLayers.md) applies unchanged, since the new group actions are precisely the same quotient actions used in that bound. There is no dependence on the number of global orientation choices.

## 3. Combining primes in a normal nilpotent subgroup

Here is a simultaneous version of the [normal core construction](NormalCore.md) on ordinary relational data **before** linear constraints are present. Fix a finite set $\Pi$ of primes and a bound $c$ on the lower exponent-$p$ central lengths of the $N_p=O_p(H)$ for $p\in\Pi$. Take
$$
                                N=\prod_{p\in\Pi}N_p.
$$
These normal subgroups commute since their intersections are trivial. We can pass to a relational structure with one subspace over each $\mathbb F_p$, preserving exactly the comparisons modulo $N$. As before all full groups are given. The construction for fixed-arity relations uses tuple orbits of each named arity and also pair orbits, recording membership in the relations. For a tuple orbit the argument with two coset spaces in the normal core construction uses one coset space per position instead. All tuple sets are of polynomial size.

Every point stabilizer in $N$ splits across these factors, since each primary component of any element is a power of it. Thus each $N$-orbit $O$ of points is the product of the domains
$$
                       O_p=O\Big/\prod_{q\ne p}N_q .
$$
The subgroup $N_p$ is transitive on its domain, and the other factors act trivially. The $N$-orbits on tuples of points from specified orbits are precisely products of the tuple orbits of the $N_p$ on the corresponding domains.

Use a single ordinary structure with the point and tuple orbit nodes for $N$, and for each prime the layer data of the normal core construction on the $O_p$. Label each pair node with the layer differences of its projected pairs whenever defined. All such differences occur. For each tuple orbit node $C$ use the projection of $C$ to the $p$-domains as its subset in the polynomial charts over $\mathbb F_p$. The construction there now gives a subspace over $\mathbb F_p$ on tuple coordinates, using all $C$ simultaneously. Repeated projected subsets are allowed. Add the coordinate nodes and extend by zero on the other sorts.

A genuine comparison transports every such record. Conversely the individual corrections from the linear records give, independently at each prime, a comparison on the $p$-domains taking every projected tuple orbit to its required counterpart. Their product realizes the given tuple orbit correspondence by the Cartesian description. This gives the original comparison, with the indicated action on all difference labels and hence on all records. For lifting at one prime, color each projected tuple by the entire set of tuple orbit names whose projected subsets contain it, using the prescribed correspondence of names. The polynomial-time lifting procedure then matches all these subsets simultaneously, even in the presence of repetitions.

The kernel contains $N$. It is a normal subgroup of $H$ acting inside a product of triangular $p$-groups as in that construction, one group for each prime. It therefore splits as a product of its Sylow subgroups, since again the individual primary components are powers. Each Sylow subgroup is characteristic in the kernel, hence normal in $H$, and thus contained in $N_p$ for its prime. This proves the kernel assertion.

## 4. A reduction with one change to linear constraints

For any group $G$ write $R(G)$ for the last quotient obtained by successively removing the derived subgroup of the socle until that subgroup is trivial. This notation is local to this section. Starting with an ordinary graph and its full group $H$, take
$$
       K=R(H),\qquad N=\prod_{p\in\Pi} O_p(K),\qquad Q=R(K/N).
$$
Assume the bound of Section 3 for these normal $p$-cores in $K$.

First use the ordinary reduction to reach $K$, then Section 3 to reach $K/N$, then Sections 1 and 2 to reach $Q$. This is still polynomial because there are only two runs of the polynomial iteration and a single passage to linear constraints. Incompatible stage counts between two inputs give immediate nonisomorphism. Otherwise we obtain exact comparisons modulo the removed groups and can recover the original maps by successive lifts. Generators for the quotient actions are carried along. In particular if $Q=1$ the resulting data are rigid.

For a **single** prime and $Q=1$, this gives a reduction to ordinary three-tensor isomorphism over $\mathbb F_p$ with only scalar symmetries on both outputs. Indeed the final relations can be encoded as a graph with uniquely determined auxiliary vertices and the subspace extended by zero. Apply the [scalar tensor construction](ScalarTensors.md). A disparity in stage counts can use a fixed negative pair of outputs from that same construction.

For instance this includes any group $H$ with $O_p(H)$ of the prescribed length and $H/O_p(H)$ having no abelian composition factors. One can omit the first simple-layer iteration for this assertion. The extension need not split. As an example of the group pattern, take $V\rtimes A_m$ with $m\ge5$ and $V$ elementary abelian carrying a faithful action. The centralizer of $V$ is $V$, so there is no nonabelian minimal normal subgroup at the start. Factoring out $V$ leaves the simple group. Such groups occur as graph groups with ordered pair labels, for instance by the left regular action with labels $x^{-1}y$.

The one-prime result has the following conditional consequence. Suppose nonisomorphism on the indicated scalar-only tensor pairs has a promise-UP test. Require a proposed graph automorphism group and both groups in every tied [maximum-orbit comparison](MaximumOrbits.md) to satisfy the stated single-prime length condition and $Q=1$. These are polynomial tests on the proposed groups, by the same permutation group operations and bounded-size constructions. On incorrect group data one can stop any malformed construction or time overrun. If all groups are full, the required marked pairs give promised tensor nonisomorphisms with one word each. If the proposal is proper, the last strict stage has a tested isomorphic marked pair with both supplied groups full. This forces a promised positive tensor pair and rejection. Thus verifying fullness together with these group requirements belongs to UP under the hypothesis. Guessing the canonical presentation of the full group by its point stabilizer table and taking the least map modulo that group gives the corresponding source-restricted positive GI result.

There is no claim that the restrictions survive arbitrary stabilizers, which explains the separate tests on marked groups. For several primes the unconditional conclusion is a single relational comparison with simultaneous subspaces over the different fields. The argument does not turn those different characteristics into a single fixed-field tensor or establish the negative-verifier hypothesis.
