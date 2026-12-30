# Everywhere locally isomorphic morphisms with independently prescribed rational images

Assume the [Diophantine definition of the integers in the rationals](https://arxiv.org/abs/2611.16130). We strengthen the [quadratic twist construction](../UniversalTwistImages/README.md) using a pair of permutation actions. The two diagrams agree locally at **every place at once**. Their rational Chow motives agree as well. Their rational images can be prescribed independently.

## 1. Statement

Fix a positive integer $n$. There exist one smooth rational Fano cubic over $\mathbb Q$ and two families of marked linear spaces $L_{a,d}$ on it, with $a=0,1$ and $d\in\mathbb Q^\times$. Denote by $X_{a,k,d}$ the full scheme of linear extensions of the mark by $k$ dimensions for $1\le k\le n$. There are morphisms
$$
 f_{a,k,d}: X_{a,k,d}\longrightarrow B=\mathbb P^1
$$
agreeing along flags of nested extensions. They have the following properties.

* The total spaces are smooth geometrically integral projective varieties with ample canonical bundle. Each morphism is flat and surjective with geometrically connected fibres and is smooth over every real parameter. All diagrams are mutually isomorphic over $\overline{\mathbb Q}$ over the unchanged target.
* For fixed $d$ the two diagrams are isomorphic over $\mathbb Q_v$ for **every** place $v$. Their corresponding total spaces have isomorphic Chow motives with rational coefficients over $\mathbb Q$, as do corresponding fibres at every rational point of the smooth locus. Their Hasse–Weil local factors agree degree by degree at all finite places. At places of common good reduction the corresponding reductions have equal zeta functions.
* For every pair of nested lists of computably enumerable subsets of $B(\mathbb Q)$,
$$
 S_{a,1}\supseteq\cdots\supseteq S_{a,n}\qquad(a=0,1),
$$
there are infinitely many primes $d$ such that simultaneously
$$
 f_{a,k,d}(X_{a,k,d}(\mathbb Q))=S_{a,k}.
$$
  For example one diagram can have empty rational image at every level and its companion full rational image at every level.
* Every rational fibre has index one and a nonempty étale Brauer–Manin set. Both diagrams admit compatible sections over a single cubic number field, independent of $d$.

Section 6 gives a further version in which the prescribed sets control the existence of rational sections, even with every rational fibre soluble. The comparison of zeta functions concerns the two companions at a common $d$. It makes no assertion of equality as $d$ varies.

## 2. Two permutation actions

Let $K=\mathbb Q(\sqrt{13},\sqrt{17})$ with group $H\simeq(\mathbb Z/2)^2$. Each decomposition group is cyclic. At unramified finite primes this follows from the cyclic residue group. At $13$ the number $17$ is a square since it reduces to $4$. At $17$ the number $13$ is a square since $8^2$ reduces to $13$. Use Hensel lifting in both cases. The two fundamental discriminants are odd, and the extension is totally real.

Take the following two $H$-sets of size six.

1. The regular set together with two fixed points.
2. The disjoint union of the three coset sets $H/J$ for the three subgroups $J$ of order two.

Both are faithful. Choose orderings to obtain embeddings $\rho_0,\rho_1:H\to G=S_6$. Their images $H_0,H_1$ are not conjugate since their orbit sizes differ. Every nonidentity element has two fixed points and two transpositions in both actions. Thus the embeddings are conjugate on each cyclic subgroup, in particular on every decomposition group.

Let $T_a$ be the constant finite scheme on the set $G/H_a$, with the left $G$-action. Twisting its descent by $\rho_c$ gives a rational point precisely when $c=a$. Indeed a fixed coset means $H_c\subseteq gH_ag^{-1}$, which is equality by order. This test distinguishes the two twists globally while the twists of any $G$-scheme are isomorphic locally everywhere.

## 3. Encoding two lists and imposing symmetry

Enumerate pairs of nested systems, with repetition, as in [the twist proof, §2](../UniversalTwistImages/README.md), with distinct prime tags $p_e$ common to both members of the pair. For each $a,i$ construct the projective family $V_{a,i}$ over $B$ obtained by pulling the tagged witnesses back along $r=z^2$. Thus its sign twist by $p_e$, given by $r=p_e z^2$, has precisely the rational image in the $i$-th set of system $a$ at index $e$. Write $\Delta=\{1,-1\}$ for the sign group and $\Pi=G\times\Delta$.

Use as the $i$-th witness block the disjoint union
$$
 (T_0\times V_{0,i})\ \sqcup\ (T_1\times V_{1,i}).
$$
Adjoin the fixed $B\times Z$ of the twist proof at the last level with trivial action. Embed the copies of each projective witness in separate identical coordinate blocks so that $G$ permutes the copies and $\Delta$ acts linearly by sign on the coordinates from $z$. This gives a rational linear action of $\Pi$ on the coordinate vector space for $\mathbb P^N_x$.

The following two details ensure that the entire construction can be made invariant under $\Pi$.

First, the unions of the blocks of indices $i\ge j$ can be cut out **as sets** by invariant equations. Take equations of a common bidegree generating the ideal sheaf on charts and include their translates. For any geometric point outside the union its finite orbit is outside the union. A rational linear combination of the equations can be chosen nonzero at every point of that orbit, by avoiding finitely many proper linear conditions over the algebraic closure. Its product over $\Pi$ is invariant and nonzero at the given point. Use a basis of the span of all such products. One may start with common degrees for all the unions, increasing them before taking products. Thus the common $x$ degree $h$ can be a sufficiently large multiple of $|\Pi|$, and the base degree can be even and at least four. As in the twist proof only the underlying points of the prescribed slice enter this step.

Second, invariant forms of degree $h$ on $\mathbb P^N$ generate $\mathcal O(h)$ everywhere. Use powers of orbit products of linear forms nonzero on the given orbit. Fix a rational basis of these invariant forms. On the other prescribed slices replace each list of pure $x$ powers in [the fixed-plane construction, §1](../FixedPlaneImages/README.md) by this list of forms, keeping separate rows for different columns. The same rank test holds since there is no common geometric zero. Choose the row count $m$ large enough for these lists before choosing the number $R$ of curve factors.

Now apply the invariant smoothing argument of [the twist proof, §3](../UniversalTwistImages/README.md). The group acts trivially on the auxiliary product $A$ of curves, its finite set of rational points, the base and the column space. Every required matrix evaluation off the prescribed slices remains surjective because of the second detail. At the distinguished origin all first derivatives in the $A$ directions are available by multiplying sections with prescribed jets by an invariant form nonzero at $x$. The rank loss there costs $R-mk+1$ conditions. Take $R-mn>N+n^2+7$. The real compactness and generic smoothness arguments therefore give invariant incidences $J_k$ with the same geometric conclusions as before.

For $a=0,1$ twist the whole diagram by the homomorphism
$$
 \sigma\longmapsto
 \big(\rho_a(\sigma|_K),\chi_d(\sigma)\big)\in\Pi,
$$
where $\chi_d$ is the quadratic character of $\sqrt d$. The two homomorphisms for fixed $d$ are conjugate on every local Galois group by §2, since the second component is identical. A conjugating element gives an isomorphism over the completion, respecting the target and all flags. At the distinguished slice the coset test selects exactly block type $a$ on rational points, and the quadratic tag then selects the desired index. The prescribed full ranks on the other slices persist geometrically. The coordinate flag in the kernel supplies every positive test. The trivial block $B\times Z$ still gives index one and the fixed cubic sections. The comparison with $A$ and the adelic argument of [the twist proof, §3](../UniversalTwistImages/README.md) apply unchanged, as can also be seen from the split ambient coordinates below.

## 4. One ambient cubic

For each $a$ choose a rational eigenbasis for the commuting involutions from $H_a$ and $\Delta$ on the coordinate space of $x$. This is possible by simultaneous diagonalization of commuting operators with split square-free minimal polynomials. In that basis an eigencharacter of $H$ corresponds to one of $1,13,17,221$ via the quadratic characters of their square roots. Multiply each coordinate by the corresponding square root, and also by $\sqrt d$ on the negative sign eigenspace. Each entry of the defining matrix is invariant. Thus in each monomial the exponents of $\sqrt{13},\sqrt{17},\sqrt d$ in this substitution are separately even. The resulting coefficients are rational and polynomial in $d$. The diagonal substitution identifies the resulting incidence with $J_k$ over the splitting field and gives exactly the descent action in §3.

Take the external projective base to be two disjoint copies of the $d$ line. Homogenize the two matrix families in that variable to the same degree. The uniform quadratic presentation of [the twist proof, §4](../UniversalTwistImages/README.md) applies in the same relative projective space to both families, using the same Veronese degree and keeping degree one in the column-space coordinates. Embed the external lines in disjoint coordinate blocks and take a common positive base degree. Forms on either line extend to the ambient base coordinates with zero restriction on the other by using only the coordinates of their own block. Thus [the simultaneous construction](../LinesAndFieldsOnCubics/Simultaneous.md) applies once over this projective base. The external marks are two disjoint curves of planes on a single smooth rational cubic. On each line the Plücker coordinates supply all monomials of a common degree as in the twist proof. As there, linear spaces of directions project constantly to all factors except the last, giving the incidence functors in all ranks with the original embeddings. This identifies the diagrams just constructed with the claimed actual extension diagrams.

## 5. Correspondences over the ground field

We prove the motive assertion in a form that also applies to any common smooth fibre over a rational parameter. Write $Y$ for the untwisted smooth projective variety and $Y_0,Y_1$ for its two twists at fixed $d$. There is a unit $u\in\mathbb Q[G]$ with
$$
 u\rho_0(h)=\rho_1(h)u\qquad(h\in H).
$$
Indeed in every irreducible complex representation of $G$ the restrictions along the two embeddings have equal characters by elementwise conjugacy. They are therefore isomorphic, giving an invertible intertwiner in every matrix block of the complex group algebra. The intertwining equations are rational linear equations and the nonvanishing determinant of left multiplication is a rational open condition. Since this open is nonempty over the complex numbers, rational density in the linear solution space gives a rational unit.

Choose a common finite Galois splitting field and identify both twists with $Y$ there. For $u=\sum_g c_g g$ take the rational correspondence from $Y_0$ to $Y_1$ given under these identifications by
$$
 \sum_g c_g [\Gamma_g],
$$
where $\Gamma_g$ is the graph of the action by $g$. The graph convention sends composition of maps to composition of correspondences. Galois acts on this sum by left multiplication by the target cocycle and right multiplication by the inverse source cocycle. The two sign factors cancel since they commute with $G$. The intertwining equations therefore give Galois invariance. Push down and divide by the degree of the splitting field to descend the correspondence. Its pullback is the original sum by the restriction-transfer formula. The same argument with $u^{-1}$ gives the inverse. Their compositions are the diagonals after extension, hence already over $\mathbb Q$ by injectivity of restriction with rational coefficients. This proves the isomorphism of rational Chow motives.

The graphs respect the projection, so the same argument works on any smooth fibre defined over the ground field. Cohomological realization gives equality of Hasse–Weil factors, also following directly from local isomorphism by taking local Galois representations on geometric étale cohomology. At a prime of common good reduction smooth proper base change and the trace formula give equality of the reduction zeta functions. This argument does not claim isomorphism of arbitrary integral models.

## 6. A section problem with every rational fibre soluble

In a variant one can replace the image criterion of §1 by the criterion
$$
 t\in S_{a,k}
 \quad\Longleftrightarrow\quad
 \text{the map to }\mathbb P^1_s\text{ at fixed }t
 \text{ has a rational section over }\mathbb Q
$$
for the prime realizing the pair. The maps now have target $\mathbb P^1_s\times\mathbb P^1_t$. Every rational pair $(s,t)$ has a rational lift at every level in both diagrams. The two diagrams remain isomorphic over every completion and the smooth projective total spaces still have isomorphic rational Chow motives.

Pull back the genuine witness blocks of §3 by the projection to $t$. In the last block adjoin one more disjoint family with trivial group action. Take it to be the product of the $t$ line with a projective family $D\to\mathbb P^1_s$ having full rational image but no rational section. For completeness, build $D$ on the finite chart as in [the numerator and denominator construction](../UniversalTwistImages/Sections.md). Require integer coordinates $u,v$ with $v\ne0$ and $s=u/v$, encoding integrality by the assumed definition. Compactify the graph, retaining its original affine open, and apply Poonen's theorem so that all rational points upstairs map into this open and every rational point of the open has a lift. Adjoin a separate point over infinity. A rational section would give rational functions $u,v$ on the line taking integer values at all but finitely many rational arguments. On a real interval avoiding poles, continuity and density would make both constant, contradicting $s=u/v$. Hence there is no rational section.

Here are the smoothness details for the two-dimensional base. Use high even degrees in both variables and the positive product
$$
 (s_0^2+s_1^2)^{e_s/2}(t_0^2+t_1^2)^{e_t/2}
$$
in the compact perturbation. For the extra full-rank rows on the other accessible slices use all products $s_i^{e_s}t_j^{e_t}$ times the invariant generating forms, on separate rows. Equalize the degrees of the prescribed equations by complementary monomials in both variables. Off the slices the variations still generate. At the origin the dimension to beat is $2+N+k(n-k)$, below $R-mk+1$ by the choice of $R$. This gives smooth total spaces and geometrically smooth fibres of expected dimension above every real pair. The connectedness and adjunction calculations from [the fixed-plane proof, §3](../FixedPlaneImages/README.md) use the product of the two projective lines in place of one, with positive canonical twists in both directions. The quadratic embedding in §4 likewise uses the two lines together in the first factor. The local and correspondence arguments have not changed.

Fix rational $t$. A rational point of the generic fibre over $\mathbb Q(s)$ projects constantly to $A$, since there is no nonconstant map from the projective line to an elliptic curve. Thus the prescribed slices force the origin. The generic witness there must lie in one of the disjoint blocks. The finite $Z$ has no $\mathbb Q(s)$-point, and $D$ would give a forbidden rational section. A witness in a genuine block lies in a constant projective variety over $\mathbb Q(s)$ at this fixed $t$. Specialization at a rational value of $s$ where the point is defined gives a rational witness, hence the desired membership. Conversely such a witness gives a constant choice of all auxiliary coordinates as $s$ varies, with the coordinate flag, giving an actual section. Full rational image of $D$ guarantees lifts of all rational pairs even in the negative cases.

Consequently on a fixed pair of diagrams the section problem as $t$ varies can be decidable on one side and undecidable on the other. The generic fibres at rational $t$ have points over every $\mathbb Q_v(s)$ by the constant finite block, and the companions are isomorphic over each of these fields. This statement concerns these indicated completions of the constants and makes no assertion about every valuation of $\mathbb Q(s)$.
