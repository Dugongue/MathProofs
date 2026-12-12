# Reducing an abelian action on a simple bimodule to field multiplication

This lemma is used by [the many-field argument](Arbitrary.md). It controls the **index** of a restriction on an abelian group independently of the number of generators. No choice of generators of large finite fields is required.

## 1. The setup and result

Let $k$ be a fixed finite field. Let $R\subseteq \operatorname{End}_k(W)$ be a unital subalgebra, $J$ its radical, $S=R/J$. Let $G$ be a finite abelian group of order prime to the characteristic, given with generators, relations and known smooth orders. Here smooth means all prime divisors are polynomially bounded with factorizations available. For each generator we have a lift $u_g$ normalizing $R$, giving a homomorphism
$$
 G\longrightarrow N_{\mathrm{GL}(W)}(R)/R^\times .
$$
The lifts need not commute. For a word take the product of the indicated lifts.

Let $Z$ be a simple module for the combined actions of the two sides of $S$, the lifts of $G$, and optionally another abelian group of linear transformations commuting with these actions. Denote the action of a lift by $U_g$ on $Z$. We use the following compatibility.

* The lift acts semilinearly for the conjugation action on both copies of $S$. For instance $U_g(a z b)=\gamma_g(a)U_g(z)\gamma_g(b)$ with $\gamma_g$ induced by $u_g$.
* A word giving the identity in $G$ has lift $r\in R^\times$ and acts on $Z$ as $\operatorname{Ad}(\bar r)$, where $\bar r\in S^\times$ and $\operatorname{Ad}(c)z=c z c^{-1}$. Thus multiplication of a lift by any element of $R^\times$ changes the action by the corresponding inner bimodule map.

The optional commuting group may be supplied by the algebra of its projectors and their descent. Put $F$ equal to the endomorphism ring of $Z$ commuting with all the above actions. It is a finite field by simplicity and the finite division ring theorem. It is computed by linear equations.

**Vertex lemma.** There is a computable subgroup $K\le G$ of index at most $(\dim W)^6$ such that for each of its generators $g$ one can compute $c_g\in S^\times$ and $\lambda_g\in F^\times$ with
$$
 U_g=\operatorname{Ad}(c_g)\lambda_g .
$$
Here a generator may use any specified word in the original lifts. We can make the order of $\lambda_g$ supported on primes of the order of $g$ in $G$. The algorithm is deterministic polynomial time, using only polynomial-degree fields, even if $G$ has many generators.

## 2. The geometric vertices

Use the faithful semisimple action of $S$ on
$$
 L=\operatorname{gr}_J W=\bigoplus_i J^iW/J^{i+1}W .
$$
Faithfulness follows because an element acting trivially on all layers lies in an ideal whose sufficiently long products vanish on $W$, hence in $J$. Over the algebraic closure the matrix factors of $S$ are indexed by vertices $v$ and
$$
 L_v=V_v\otimes B_v,\qquad S_v=\operatorname{End}(V_v).
$$
Here $B_v$ is the total multiplicity space of dimension $b_v>0$. The lifts preserve the filtration. On the graded space they permute the vertices and act between the corresponding spaces by tensor products $A_{g,v}\otimes M_{g,v}$, unique up to reciprocal scalars. Indeed the implementing map on the simple modules is unique up to scalar and after composing it out the remaining map is in the commutant. The projective classes of the multiplicity maps depend only on $g$ because $R^\times$ acts on the first factors. Their compositions obey the group law projectively. All these decompositions and factorizations use matrix units and linear equations.

Let $\sigma$ denote the Frobenius of $k$. Regard a vertex for a rational factor $M_a(k')$ as an embedding of $k'$ into the algebraic closure. It has $\sigma$-orbit length $[k':k]$. Choose the decompositions by extension from $k'$ and their Frobenius conjugates. There is no need to form a joint splitting field. Each vertex and computations on it are defined over its own field, since the actions of lifts and the algebra are rational and any vertices related by a lift have equal degrees.

Call a vertex incident if its idempotent acts nontrivially on either side of $Z$ over the algebraic closure. The nonzero ordered pairs of left and right vertices form one orbit under $G$ and $\sigma$ together. Otherwise summing the corresponding summands on one orbit gives a nonzero proper rational submodule, stable also under the optional commuting group. Hence the incident vertices are a union of at most two orbits under $G$ and $\sigma$. These permutations commute. In particular, fixing one vertex per joint orbit under $G$ fixes all vertices in that orbit. Passing to $K_0\le G$ fixing all incident vertices costs index at most $(\dim W)^2$.

## 3. The projective obstruction has polynomial order

For one representative $v$ per joint orbit, let $G_v$ be its stabilizer in $G$. It acts projectively on $B_v$. For $g,h\in G_v$ the commutator of any two multiplicity lifts is a scalar $\beta_v(g,h)$. This alternating bicharacter has order dividing $b_v$ in each value by determinants. Its radical has index at most $b_v^2$. In fact a lift of $g$ is an eigenvector under conjugation by all the lifts, with character $\beta_v(-,g)$. Representatives of distinct radical cosets have different characters and are therefore linearly independent in $\operatorname{End}(B_v)$.

Intersect $K_0$ with these at most two radicals to get $K$. The index bound follows. Orbit and stabilizer generators can be obtained by tracing words on the polynomial-size vertex sets. To compute the radical restrictions, for each generator of $K_0$ evaluate the commutators with generators of each $G_v$. The resulting homomorphism has polynomial-size image by the bound just proved. Enumerate the image by group operations on these lists of field scalars and take the kernel generators by Schreier's lemma. Explicitly fix a word for each image and for each edge of the generator graph take the word at the start, the generator, and the inverse word at the end. These generate the kernel by telescoping paths. This requires no discrete logarithms. Only a bounded number of these stabilizer and kernel operations are used.

## 4. Making a generator commute on all multiplicity spaces

Fix a generator $g\in K$ with the chosen lift $u_g$. On a representative vertex $v$, its multiplicity component $M_{g,v}$ is a matrix on $B_v$ defined up to scalar. We wish to make a choice of representatives $L_{g,w}$ at every incident vertex $w$ such that
$$
 L_{g,hw}=M_{h,w}L_{g,w}M_{h,w}^{-1},\qquad
 L_{g,\sigma w}=\sigma(L_{g,w}).
 \tag{1}
$$
The first rule is well-defined along the $G$-orbit of $v$ by the radical condition. It always produces a lift of the desired projective class by commutativity of $G$ and the projective composition law.

For the simultaneous descent, let $e$ be the Frobenius orbit length of $v$, and let $a$ be the least positive integer such that $\sigma^a v=h v$ for some $h\in G$. This is the length of the Frobenius orbit on $G$-orbits and divides $e$. The operator
$$
 X\longmapsto M_{h,v}^{-1}\sigma^a(X)M_{h,v}
$$
on the one-dimensional line of scalar multiples of $M_{g,v}$ over $k_e=\mathbb F_{|k|^e}$ preserves that line. Its $(e/a)$-th power is the identity there. Indeed the multiplicity maps for the conjugate vertices are the Frobenius transforms projectively, and multiplying them implements $h^{e/a}\in G_v$. Its conjugation fixes $M_{g,v}$ by the radical condition. Thus there is a nonzero fixed vector on the line. Explicitly the semilinear operator in a basis has the form $x\mapsto c x^{|k|^a}$ with norm of $c$ equal to one. Cyclicity of the multiplicative group shows solubility of $x^{|k|^a-1}=c^{-1}$, and one finds a nonzero solution by linear equations over $k$.

Use this fixed vector at $v$, then propagate along $G$ and Frobenius. The return relation, the stabilizer condition and commutation of the two transports on matrices prove (1) for all vertices. The algorithm only needs words for a polynomial set of vertices. Equivalently the scalar multipliers of the initial multiplicity matrices can be solved for by linear equations with Frobenius, separately on each joint orbit. Every nonzero solution on a given orbit is nonzero at all its vertices.

Write the action of $u_g$ on an incident $L_w$ as $C_w\otimes L_{g,w}$. By the Frobenius rule these $C_w$ descend to a unit $c$ of $S$ after putting identity at unused vertices. Choose any lift $\widehat c\in R^\times$, possible by nilpotence. The adjusted lift $\widehat c^{-1}u_g$ acts as $1\otimes L_{g,w}$ there. Consequently it centralizes the incident factors of $S$ and commutes on the incident graded pieces with every original lift by (1). The commutator in $\mathrm{GL}(W)$ belongs to $R^\times$ because $G$ is abelian. Its image in $S$ is the identity on the incident factors by faithfulness on those pieces. It therefore acts trivially on $Z$.

We conclude that $\operatorname{Ad}(c^{-1})U_g$ commutes with both $S$ actions and all the original lift actions on $Z$. It also commutes with the optional group. Hence it is a scalar $\lambda$ in the explicitly computed field $F$.

## 5. Order control and use of the result

Let $m$ be the order of $g$ in $G$. The $m$-th power of the adjusted lift lies in $R^\times$, so $\lambda^m$ acts by a known inner bimodule map. Choose an integer $d$ congruent to one modulo $m$ and zero modulo the part of $|F|-1$ supported outside the primes of $m$. Then $\lambda^d$ has order supported on those primes, and the difference $\lambda^{1-d}$ is a computable inner action since $m\mid 1-d$. Absorb this difference into $c$ to obtain $c_g,\lambda_g$ as claimed. This also works if $m=1$.

There is no need for a homomorphic choice of the individual scalar lifts. For generators $g_i$ of $K$, use a product of cyclic groups with coordinates of orders $\operatorname{lcm}(\operatorname{ord}(g_i),\operatorname{ord}(\lambda_{g_i}))$. Map it onto $K$ and use the homomorphism to $F^\times$ given by the product of the indicated powers of the scalar lifts. Two words representing the same element of $K$ act on $Z$ by the same scalar up to an inner bimodule action. Thus testing equality of $S^\times$-orbits with these scalar parameters loses no information. The scalar image has smooth order and admits discrete logarithms by prime-power digit lifting. Preimages of scalar cosets and their projections to $K$ can be computed by ordinary integer linear congruences, for example by Smith form. This completes the vertex lemma.
