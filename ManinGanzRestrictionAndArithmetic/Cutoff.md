# The extension cutoff on infinite cyclic covers

## A decision algorithm below the first rational relation and analytic completeness at it

Let $Y$ be any simply connected finite simplicial complex. Choose homogeneous lifts of a basis of the positive-degree indecomposables of $H^*(Y;\mathbb Q)$. Map the free graded-commutative algebra on these generators onto $H^*(Y;\mathbb Q)$. Let $D(Y)$ be the least degree of a nonzero element of the kernel, or $\infty$ if the map is injective. The sign rules, including zero squares in odd degree, are already built into the free algebra.

**Theorem 1.** The following statements hold with no conjectural arithmetic input.

1. If $d<D(Y)$ there is an algorithm for extension to $Y$ on **any infinite cyclic cover** $X$ of a finite complex of dimension at most $d$. The input includes the base, its integral deck cocycle, a finite subcomplex $A\subset X$ and a simplicial map $f:A\to Y$. The algorithm is uniform also in $Y,d$ under the stated hypotheses. It computes $D(Y)$.
2. If $D=D(Y)<\infty$, one fixed finite $D$-complex with fundamental group $\mathbb Z$ suffices for $\Sigma^1_1$-complete extension on its universal cover. The marking is on a fixed finite wedge of spheres. Just **one sphere** varies, carrying the class $e u$ for $e\in\mathbb N$ and a fixed $u$ of infinite order. Every marking extends over every compact piece containing the marking. One can also take the universal cover of a fixed closed smooth $2D$-manifold with fundamental group $\mathbb Z$ for the same existence and compact-extension conclusions.

Here and below $\Sigma^1_1$ denotes the lightface analytic class, with computable many-one reductions. Finite simplicial models may use subdivisions. An infinite cyclic cover need not be simply connected in part 1. In part 2 it is simply connected. In particular there is no dimension with such hardness for a rationally contractible target.

**Theorem 2.** At the finite cutoff, there are fixed finite complexes $B\subset K$, both with fundamental group $\mathbb Z$, and with inclusion inducing an isomorphism on fundamental groups. On their universal covers write $\mathcal E_B,\mathcal E_K$ for the spaces of homotopy classes relative to the marking, equipped with the quotient of the compact-open topology. For the same one-parameter form of marking, restriction $\rho:\mathcal E_K\to\mathcal E_B$ has the following classifications.

| Question about the index of the marking | Completeness |
| --- | --- |
| Does any extension to the large cover exist? | $\Sigma^1_1$ |
| Does every extension on the smaller cover extend further? | $\Pi^1_2$ |
| Does $\rho$ have a continuous right inverse? | $\Sigma^1_1$ |
| Does $\rho$ have a Borel right inverse? | $\Sigma^1_2$ |

Every map on the smaller cover respecting the marking extends across the smaller cover together with any compact piece of the larger one. The section questions concern classes. For arbitrary $Y$ the construction allows many distinct classes for one arithmetic witness.

These are written proofs. [Manin's Theorem A](https://arxiv.org/abs/2007.10632) treats finite sources in the rationally split range. [Ganz, Theorems 4.16 and 4.19 and §4](https://hexagonmath.org/pdf/2612.00484v2) proves the finite-source cutoff and develops the higher Whitehead product construction used here. [Ganz, §15](https://hexagonmath.org/pdf/2612.00539v1) treats analytic hardness on a cyclic cover for the two-sphere. The infinite positive case requires controlling integral solutions on **both** ends of a cover. Our proof first reduces all torsion data to a finite diagram, then computes the lattice of states admitting bi-infinite integral trajectories. The negative case uses the [periodic system and choice theorems in the companion paper](Universality.md) and a way to read arbitrary free sphere classes as arithmetic inputs.

## 1. Locating the threshold

We recall the standard rational homotopy facts used below. In the minimal Sullivan model $(\Lambda V,\partial)$ of a simply connected finite complex, $V^j$ is dual to $\pi_j(Y)\otimes\mathbb Q$, and the differential of generators in degree $j$ represents the rational Postnikov invariant of degree $j+1$ over the preceding rational stage. We use this identification when all earlier differentials vanish. See [Ganz, §4.1–4.2](https://hexagonmath.org/pdf/2612.00484v2) and the references there.

If $r$ is the first degree of a generator with nonzero differential, the algebra on generators below $r$ is free in cohomology through degree $r$. In degree $r$ the additional indecomposables are precisely the kernel of the differential on $V^r$. There are no boundaries in these degrees. A nonzero differential in degree $r$ is now a genuine relation in degree $r+1$ among lower generators by decomposability and simple connectivity. This establishes $D=r+1$, including the infinite convention. Changing lifts of indecomposables is an invertible triangular change of generators after changing homogeneous bases.

The invariant is computable by ordinary rational cup products. For $m=\dim Y>0$, it suffices to check through $2m$. Indeed if a nonzero free monomial of degree above $m$ exists, the first partial product exceeding $m$ has degree at most $2m$ and is already a relation. The zero-dimensional case has no generators. In particular for $d<D$ the Postnikov stage through $d-1$ is rationally a product of Eilenberg–Mac Lane spaces.

## 2. Reducing the rationally split range to finite tables

Here is the precise reduction. For $d\ge2$ and $d<D$ we can compute

$$
L=\prod_{j=2}^{d-1} K(\mathbb Z^{b_j},j),\qquad
L_m=\prod_{j=2}^{d-1} K((\mathbb Z/m)^{b_j},j),
\qquad Z=L\times_{L_m} V
$$

for some $m\ge1$ and a Kan fibration $V\to L_m$ with finite computable tables in each degree. There is a computable map $Y\to Z$ inducing isomorphisms on homotopy groups below $d$ and a surjection in degree $d$. Thus a prescribed map on a subcomplex extends to $Y$ in dimension at most $d$ exactly when its image extends to $Z$. Indeed the relative lifting obstructions for a fibration replacement of this comparison start in degree $d+1$. The homotopy extension property recovers the given boundary exactly. Strict simplicial extension into the Kan model computes the homotopy question by the simplicial mapping-space fibration for a cofibration. These facts hold for infinite CW sources too. The cases $d\le1$ need only path connectedness.

Take $b_j$ equal to the number of indecomposables in degree $j$. Choose integral cohomology classes giving a rational basis modulo decomposables, clearing denominators in that basis. Their cocycles define $v:Y\to L$ in the standard cocycle models. The rational splitting through $d-1$ shows that $v$ is an isomorphism on rational homotopy groups through $d-1$, since a generator pairs with the corresponding homotopy classes and products restrict trivially to spheres. The homotopy fibre has finite homotopy groups through $d-1$ by the exact sequence and finite generation, using also $\pi_d L=0$.

Apply [Čadek, Krčál and Vokřínek, Definition 3.1 and Theorem 3.3](https://arxiv.org/pdf/1307.6444#page=16) with trivial equivariance to $v$ through stage $d-1$. The spaces are simply connected with effective homology, including $L$ by the [Eilenberg–Mac Lane construction](https://arxiv.org/abs/1211.3093). The tower starts at $R_0=L$. Each $R_i$ adds an $i$-cochain with coboundary $k_i$ on $R_{i-1}$, with finite coefficient group $F_i$ from the fibre. The stages are simply connected and have effective homology, and the comparisons from $Y$ are computable. We explain why one may replace this tower by one pulled back from finite tables.

**Descent lemma.** Suppose a stage is $Z_0=L\times_{L_m}V_0$ with $Z_0$ simply connected. For $m\mid n$ put $V_0(n)=L_n\times_{L_m}V_0$. Every class in $H^k(Z_0;F)$, $F$ finite abelian, is the pullback of a class on some $V_0(n)$.

In the simplicial abelian group models, $L\to L_n$ is a fibration with kernel $nL\cong L$. Thus $Z_0\to V_0(n)$ has fibre $L$ and the base is simply connected. For $n\mid n'$ the comparison between these fibrations is the identity on total spaces, reduction on bases, and multiplication by $n'/n$ on the identified fibres. With finite coefficients some multiplication kills positive-degree cohomology of the fibre in any bounded range. For clarity, if $qF=0$, take $s=q\,k!$ in degrees $1$ through $k$. Pull a positive-degree class back under addition of $s$ copies, and split by the commuting projections setting individual coordinates to zero. A term active on $t$ specified coordinates belongs to the reduced tensor factors of those copies by the natural Eilenberg–Zilber equivalence and the basepoint splitting of chains. It vanishes for $t>k$, and the empty term vanishes by positive degree. On the diagonal all terms of a given size are equal by symmetry, and their multiplicity $\binom{s}{t}$ is divisible by $q$ for $1\le t\le k$. This proves the claim without any tensor-product assumption on cohomology with finite coefficients.

Take the filtered direct limit, ordered by divisibility, of the cohomology Serre spectral sequences of these fibrations. On the second page every positive fibre row vanishes in the limit since a refinement kills its coefficient map. The zero row is the direct limit of the base cohomologies. Filtered colimits of abelian groups are exact, and for each total degree the filtrations are finite and the relevant differentials stabilize after boundedly many pages. The edge map therefore identifies the zero row with $H^*(Z_0;F)$, proving descent.

Inductively keep a computable isomorphism of the cochain towers $R_{i-1}\cong Z_0$ over $L$, initially the identity with $m=1$. Search over multiples $n$ and finite-valued cocycles on $V_0(n)$ of degree $i+1$ until the pullback of one, say $\kappa$, differs from $k_i$ by a coboundary. Each test is effective on $R_{i-1}$ by effective homology. In fact a chain equivalence to an effective complex carries the test to integer linear algebra with finite coefficients and its chain homotopy transports a primitive back, as in [Čadek et al., §2](https://arxiv.org/abs/1307.6444). Descent ensures termination. If $k_i-\kappa_{\rm pulled}=\delta b$, subtract $b$ from the new coordinate to obtain the next isomorphism. Over $V_0(n)$ add the cochain with coboundary $\kappa$, obtaining a fibration with finite tables. In each fixed degree only a finite list of values on faces occurs. This proves the reduction, with the final comparison supplied by the tower.

## 3. An integral recurrence on the entire line

**Lemma.** Let $E\le\mathbb Z^s\times\mathbb Z^s$ be an explicitly given subgroup. The group $H$ of vectors $x_0$ lying on bi-infinite paths $(x_i,x_{i+1})\in E$ is computable. Moreover one can decide existence when a finite labelled graph prescribes the residue sequences of these paths modulo a given $m$ via bi-infinite walks, together with arbitrary finite systems of linear equalities and congruences on a bounded window.

**Proof.** Over $\mathbb Q$ start with the whole state space and repeatedly intersect the two projections of the relation restricted to the current space in both coordinates. This gives a descending sequence stabilizing by dimension, with endpoint $V$. The restricted relation projects onto $V$ on both sides. It can be written

$$
y=T x+n,\qquad n\in N
$$

with $T$ an invertible rational operator on $V$. Indeed $N$ is the set of outputs at zero. The analogous input kernel and $N$ have equal dimension, and the relation induces an isomorphism of the two quotients. Lift it using complements and any isomorphism of the kernels.

Let $C=\sum_{j\ge0}T^j N$, a computable invariant space also stable under $T^{-1}$. On $V/C$ the transition is a single automorphism $\overline T$. Retain just the primary summands of $\overline T$ whose monic irreducible polynomials have integral coefficients and constant term $\pm1$. Let $V'$ be their inverse image in $V$. This calculation uses rational factorization. Every integral bi-infinite path lies in $V'$. Indeed the subgroup generated by its projected orbit lies in the image of the lattice $V\cap\mathbb Z^s$ and is finitely generated. Both $\overline T$ and its inverse preserve it. On its rational span the characteristic polynomial is integral and monic with constant term $\pm1$, hence so are its monic irreducible factors.

We claim that $H$ has full rank in $V'$. Fix $b\ge1$ with $C=\sum_{0\le j<b} T^j N$. Every rational vector in $C$ can be reached from zero in $b$ steps and returned to zero in $b$ steps, by prescribing the correction in $C$ to the endpoint $T^b x$. Clear denominators to obtain finite-support paths for multiples of a basis. In clearing denominators, also clear the finite index of $E$ in $(\mathbb Q E)\cap\mathbb Z^{2s}$.

On $V'/C$ there is a full lattice $\Lambda$ invariant in both directions. Take the lattice generated by the first $\dim(V'/C)$ iterates of a rational basis, starting at iterate zero, and use the characteristic equation and its unit constant term. Choose a rational linear section $S$ to $V'$. From $S(y)$ one can reach $S(\overline T^b y)$ in $b$ rational steps since the required correction lies in $C$. Choose the intermediate states linearly in $y$ using a linear right inverse for the endpoint correction. One common multiple clears denominators and the index just mentioned on all of $\Lambda$, by checking a basis. Concatenating these blocks at $\overline T^{jb}y$ for all $j\in\mathbb Z$ gives integral paths spanning the remaining directions modulo $C$. This proves the claim.

Now repeat the two-projection trimming over the integers starting from $V'\cap\mathbb Z^s$, using the actual subgroup $E$. All intermediate groups contain $H$. They stabilize because $H$ has finite index in the starting lattice. The stable group is exactly $H$, since each of its members has both a predecessor and a successor inside it. These operations are effective by integer normal forms. Merely trimming the original lattice could fail to terminate, for example for $x_{i+1}=2x_i$.

The relation on $H$ projects onto both factors. Reduce it modulo $mH$ on each side. Any residue edge lifts starting from **any** representative of its source. Given one lift, correct the first coordinate by $mh$ by adding $m$ times an edge starting at $h$. The corresponding assertion holds backwards. Consequently a finite residue path with an integral lift on the prescribed window admits any compatible infinite residue tails in both directions. Form the product graph with the finite-state constraints, using the map $H/mH\to\mathbb Z^s/m\mathbb Z^s$ for the observed residues. Enumerate the finite possibilities on the prescribed window and solve their lift conditions by linear algebra. Both tails exist exactly when the left endpoint is reachable from a cycle and the right endpoint can reach a cycle. This finishes the lemma. $\square$

## 4. Applying the algorithm

Use a finite ordered triangulation downstairs, lifting the vertex orders simplexwise. A simplicial map to $L$ is a tuple of normalized integral cocycles. List their values on a chosen lift of each relevant simplex, then at all its translates. The coboundary equations are homogeneous integer linear equations with finitely many shifts. The map to $V$ consists of finite choices per simplex through dimension $d$, subject to the local face conditions and equality of its image in $L_m$ with the reductions of the cocycles. The last equality uses just the cochain coordinates of faces. Degeneracies are determined by the nondegenerate simplices. All these conditions have bounded width computed from the finite list of incidences. Prescribing the given map on $A$ fixes certain finite labels and integral values in a finite interval.

Group the integer tracks in overlapping windows long enough that each linear equation fits in a pair of adjacent windows. Their overlaps and the equations give a subgroup $E$ as in §3. The finite labels with their compatibility and residue tests give finite-state constraints by the same window construction. The lemma now decides extension. In particular this is a uniform algorithm in the covering data, even though no bound on the width, the modulus or the size of the finite tables was assumed.

The proof also permits periodic prescribed data on an invariant subcomplex in addition to a finite marking. Fixed periodic right sides can be handled by grouping a period into a single site and adding a constant integral coordinate propagated unchanged and pinned to one at a single site.

If $Y$ is rationally contractible, $L$ is a point in every dimension. Thus §2 gives a finite table problem for **any** deck group, independently of the one-dimensional recurrence argument. The latter is the step that decides the problem on the integer line.

## 5. Obtaining the first nonzero tensor

Let $D<\infty$, $r=D-1$ and $L_j=\pi_j(Y)/\mathrm{tors}$. The rational $r$-stage is the homotopy fibre of the first nonzero invariant

$$
\kappa:\prod_{j=2}^{r-1} K(L_j\otimes\mathbb Q,j)
\longrightarrow K(L_r\otimes\mathbb Q,D).
$$

Write its coordinate polynomials using the basis dual to integral bases of $L_j$. Take the least length $s$ of a monomial with nonzero coefficient in any coordinate. By minimality of the Sullivan differential $s\ge2$. Choose one such monomial and list its factor degrees $n_1,\ldots,n_s$. Their sum is $D$ and each is at least two. In particular each $n_i\le D-2$.

For $P=\prod_i S^{n_i}$ let $F$ be its fat wedge, the union of the proper coordinate subproducts. Let $\theta:S^{D-1}\to F$ attach the top cell. We need two properties, which we verify to make explicit the effects of lower torsion and nonunique choices of fillings. These are the ingredients of [Ganz, Proposition 4.10 and Lemma 4.12](https://hexagonmath.org/pdf/2612.00484v2).

**Top coefficient.** For any $f:F\to Y$, the rational image of $[f\theta]$ depends multilinearly on the classes of the individual factors. Indeed project to the base of the rational stage. Its classes on $F$ extend to $P$ since their degrees are below $D-1$. Use a homotopy to arrange agreement on $F$. The obstruction to the given lift on $F$ extending across the top cell is the relative class of the pulled-back invariant with its given nullhomotopy on $F$. The relative group in degree $D$ maps isomorphically to the absolute group since $\dim F\le D-2$. Under the homotopy sequence identification of $\pi_r$ with the group of the fibre this obstruction evaluated on the top cell is $[f\theta]$ up to one orientation sign. Indeed glue the given nullhomotopy on the attaching sphere to the invariant evaluated on the extending disk. The resulting $D$-sphere is adjoint to the boundary map in the fibre. Both $\pi_r$ and $\pi_D$ of the base vanish, so there is no indeterminacy in this identification.

Write each pulled-back generator as a combination of products of sphere classes. To contribute to the coefficient of the full product, a monomial of length at least $s$ must use exactly $s$ factors and one distinct sphere class in each. Hence only the restrictions to individual factors occur. On the basis inputs dual to the chosen monomial, that monomial contributes its coefficient times the factorials of all multiplicities up to sign. Repetitions can occur only in even degree, so these terms add. No other monomial contributes on those inputs.

**Integral realizability.** There are positive integers $b_i$ such that arbitrary sphere classes multiplied by $b_i$ extend simultaneously over $F$. Start on the individual factors. Visit all proper subsets $J$ of size at least two in increasing order of size, attaching the corresponding product cell at each visit. Its obstruction lies in $\pi_{n_J-1}Y$ with $n_J=\sum_{i\in J}n_i$. It is torsion for every partial map. Indeed the rational stage through $n_J-1$ is split, and every class of degree at most $n_J-1$ on the fat wedge of this subproduct extends over the product, by the cell structure. Precompose the **whole** partial map by a degree equal to the torsion exponent on one factor in $J$, identity elsewhere. This preserves the current subcomplex and multiplies the obstruction by that exponent. To see the multiplication, the product map has that relative degree on the top disk modulo its fat wedge, and the connecting map on relative homotopy gives the attaching class. The relative group in degree $n_J$ is generated by the disk by cellular connectivity and relative Hurewicz. Thus the obstruction vanishes. Accumulate the products of all scalings to obtain the $b_i$. Homotopy extension gives the assertion for any representatives of the scaled classes.

Fix the remaining slots $3,\ldots,s$ at the scaled basis inputs above. Varying the first two slots before scaling gives a nonzero integral bilinear map

$$
B:L_{n_1}\times L_{n_2}\longrightarrow L_r.
$$

The top coefficient shows independence of the choice of integral representatives and extensions. Integral realizability ensures the values lie in the lattice.

**Using a row of equations.** Represent variables on left and right spheres of dimensions $n_1,n_2$. For each term use a fresh copy of $F$ glued along its sphere wedge via the indicated degrees $b_i$ and paths to the variable and constant spheres. Use a mapping cylinder of the wedge map so that its source spheres have the prescribed scaled classes. All these spaces have dimension at most $D-1$. For a row $\sum_j a_j B(u_j,v_j)=0$ attach one $D$-cell by the pinched sum of the $\theta_j$ with coefficients $a_j$ multiplied by the torsion exponent of $\pi_rY$. A map extending the sphere data across this assembly exists exactly when the row holds. Necessity follows by taking the free quotient and cancelling the exponent. For sufficiency, make arbitrary allowed extensions on the fat wedges. The row obstruction before multiplication is torsion and is therefore killed. Distinct terms can share sphere inputs, with no further intersection required. In particular this works at the **first** rational obstruction even when every ordinary rational Whitehead product in that degree vanishes.

## 6. Reading an unrestricted sphere as an integer

Here is the arithmetic fact needed for restriction maps. A nonzero integral bilinear map $B$ between free lattices, with fixed input constants allowed, can express integral arithmetic by finite conjunctions of rows as above with existential auxiliary vectors. Moreover there is a surjective homomorphism

$$
\lambda:L_{n_1}\longrightarrow\mathbb Z
$$

such that **the value $\lambda(u)$ can be read from an arbitrary left input**. It is important that no constraint on that input is required in advance.

Divide out the two radicals to get lattices $U,V$. They are free since the output is torsion-free, and we use fixed lifts of basis vectors to the original lattices. Let $A$ consist of adjoint pairs $(R,S)$ of integral endomorphisms satisfying

$$
B(Ru,v)=B(u,Sv)
$$

for all inputs. This is a ring under $(R,S)(R',S')=(RR',S'S)$, a finitely generated free lattice additively. Each projection determines the pair, by nondegeneracy. Its center $C$ is a nonzero commutative ring, free of finite rank over $\mathbb Z$. We spell out the use of this standard scalar ring in the pinned case, related to [Ganz, §2](https://hexagonmath.org/pdf/2612.00484v2).

Encode $R,S$ by their columns on bases $u_i,v_j$. The adjoint identities on basis pairs are allowed rows. To enforce commutation with a fixed additive basis $(P,Q)$ of $A$, impose

$$
B(RP u_i,v_j)=B(R u_i,Q v_j).
$$

These are rows since $P,Q$ are fixed. They say $RP=PR$ by the adjoint identities and nondegeneracy. For $x,y,z\in C$, the tests $B(R_x u_i,S_y v_j)=B(R_z u_i,v_j)$ give exactly $xy=z$. Addition, equality and constants are tested by pairing columns with the opposite basis. More generally $w=R_x u$ on $U$, even for a variable $u$, is tested by $B(w,v_j)=B(u,S_xv_j)$. All vector equalities here concern the radical quotients. All tests are insensitive to the choices of lifts.

Choose a maximal ideal of $C\otimes\mathbb Q$ and let $\mathfrak p$ be its contraction to $C$. Then $R=C/\mathfrak p$ is an order in a number field $F$. Equality modulo $\mathfrak p$ is existential, since additive generators of this ideal generate it as a $C$-ideal. Thus we can calculate in $R$ using representatives in $C$.

By [Koymans and Pagano, Theorem 1.2](https://arxiv.org/pdf/2412.01768#page=2), $\mathbb Z$ is Diophantine in $\mathcal O_F$. It follows that $\mathbb Z$ is Diophantine in $R$ with fixed coefficients. Indeed each integral witness is a representative of one of finitely many cosets plus an element of $R$. Try the finitely many choices and clear denominators in the resulting equations. A union of finite systems over the domain $R$ is existential by introducing disjoint witness tuples and requiring every product formed by choosing one equation from each alternative to vanish. A failed alternative has at least one nonzero residual for every witness tuple. This proves the union assertion. We use the resulting integer test on representatives modulo $\mathfrak p$. In particular all integral polynomial equations can be tested. Integer nonvanishing can also be used, by writing the integer or its negative as one plus four squares.

The lattice $W=(U/\mathfrak p U)/\mathrm{tors}$ has positive rank. In fact $U\otimes\mathbb Q$ is faithful over $C\otimes\mathbb Q$. If the maximal ideal times this module were the whole module, expressing a finite generating list in terms of itself with entries in that ideal would give a matrix $M$ for which $\det(1-M)$ annihilates the module. This contradicts faithfulness since that determinant is one modulo the ideal.

Choose lifts $w_1,\ldots,w_b$ of a $\mathbb Z$-basis of $W$. Let $l$ kill the torsion of $U/\mathfrak p U$, with $l>0$. For $u\in U$ introduce $x_j\in C$ required to have integer classes modulo $\mathfrak p$, and impose

$$
l\left(u-\sum_j R_{x_j}w_j\right)\in\mathfrak p U.
\tag{3}
$$

The right side is tested using a sum of fixed ideal generators acting on new $U$ variables. All operations were implemented above. The integer classes are exactly the coordinates of $u$ in $W$, since the torsion is killed by $l$ and $W$ is free. Take $\lambda$ to be the first coordinate on the original left lattice. This proves the assertion, including surjectivity. None of the arithmetic witnesses needs to be unique. For each successful finite arithmetic instance with prescribed integer inputs one can select witnesses by enumeration. For a known integer solution one may use scalar representatives $x\cdot 1_C$ on shared integer wires and choose all local witnesses independently. All constants here are fixed for the target.

## 7. A fixed inclusion of covers

Use the [companion paper, Theorem 1 and §§1–2](Universality.md). The input family consists of effectively closed sets

$$
F_e\subseteq 2^{\mathbb N}\times\mathbb Z^{\mathbb N}.
$$

We use its finite translation-invariant list of integer equations on the line. When $p_0=1$ and $E_0=e$, the designated two streams at times $n\ge0$ give precisely $F_e$. A solution can be chosen continuously from any pair in $F_e$. Every finite window can be solved with arbitrary prescribed streams, whether or not the full system has a solution.

**The smaller cover.** Choose $\xi\in\pi_{n_1}Y$ with $\lambda(\bar\xi)=1$, where the bar denotes passage to the free quotient. Let $A$ be a finite based bouquet containing the spheres needed for all fixed vector constants in §6 and all remaining slots of §5. Use representatives with the scalings required at the fat wedges, applying the scaling on the gluing map if the representative was chosen before scaling. Add three $n_1$-spheres for a unit, a clock and a parameter. Prescribe classes $\xi,0,e\xi$ on these three and the fixed classes on the others. All these maps can be chosen simplicially with subdivisions. Only the last depends on $e$.

At each $n\in\mathbb Z$ put a copy $A_n$ of $A$, marking just $A_0$. Join $A_{n+1}$ to $A_n$ by the mapping cylinder of the self-equivalence of $A$ fixing all spheres except the clock and sending that sphere by pinching to clock plus unit. Subtraction of the unit supplies a homotopy inverse. The basepoints trace the integer line. At vertex $n$ also put a **free** sphere of dimension $n_1$, with no cylinder on it. Call the resulting complex $X_B$. Its shift quotient is a finite complex $B$.

The clock class at $n$ is $n\xi$ in every extension and the parameter class is always $e\xi$. The inclusion of the marked bouquet into the telescope without the free spheres is a homotopy equivalence. On any finite interval containing zero this holds by retracting to the left end and using the self-equivalences. Passing to homotopy groups gives the assertion on the whole telescope by compactness and Whitehead's theorem. It is a cofibration, so the telescope retracts by a deformation relative to $A_0$.

Consequently the smaller relative class space is

$$
\mathcal E_B\ \cong\ \mathcal U=(\pi_{n_1}Y)^{\mathbb Z}.
$$

Indeed normalize the telescope map relative to $A_0$ by homotopy extension. The references on its vertices can all be the chosen basepoint, by taking based representatives and based homotopies along the cylinders. Each free sphere then contributes its based class independently. Simple connectivity makes transport independent of the paths used during normalization. Conversely, fixing these representatives and choosing a representative on each free sphere is a continuous section from the product of discrete groups. Restriction to any fixed sphere is locally constant on classes, since nearby maps into the finite polyhedron are homotopic. These two facts give the asserted homeomorphism.

Define $b: \mathcal U\to 2^{\mathbb N}$ by

$$
b(u)_n=\lambda(\bar u_n)\bmod 2,\qquad n\ge0.
$$

It has a continuous section $j$ by using $0,\xi$ and a zero past.

**The larger cover.** Add the integer tracks of the companion system using the arithmetic of §6. On each site read the integers $t,c,v$ given by $\lambda$ on the clock, parameter and free spheres. Impose the two local rules

$$
t=0\ \Longrightarrow\ (p=1,\ E=c),\qquad
t\ge0\ \Longrightarrow\ \text{first visible digit}\equiv v\pmod 2.
$$

These are integer Diophantine tests. For the first use the disjunction with $t\ne0$. For the second use $t<0$ or a difference equal to twice an integer. Negativity is tested by four squares for $-1-t$. Alternatives can be combined by the finite-union construction in §6. Since $t=n$, the rules impose exactly the required initial pins and the intended visible data. In particular they place no restriction on the free spheres at negative times. This clock prevents an arbitrary choice on an unmarked translate from being mistaken for the distinguished input.

Use §5 for each of the finitely many types of rows, with the same choices at every translate. New input spheres are attached at the vertices, and the paths in the cylinder spine carry all required basepoint transports. All cells occur in bounded intervals and each interval meets only finitely many attaching supports. This gives a locally finite complex $X_K$ with finite shift quotient $K$. The complexes upstairs are simply connected. For the telescope this follows on finite intervals, and adjoining spheres, gluing the simply connected fat wedges by cylinders along connected sphere wedges, and attaching the top cells preserves it. Thus $X_B\subset X_K$ is the claimed inclusion of universal covers with the same deck generator. All dimensions are at most $D$ and the large construction uses $D$-cells. The marked spheres have dimensions at most $D-2$.

To compare the two projections define

$$
\mathcal P_e=\{(u,y)\in\mathcal U\times\mathbb Z^{\mathbb N}:(b(u),y)\in F_e\}.
$$

There are continuous maps over $\mathcal U$

$$
\mathcal E_K\xrightarrow{\ r\ }\mathcal P_e
\xrightarrow{\ s\ }\mathcal E_K,\qquad r s=1_{\mathcal P_e}.
\tag{4}
$$

For $r$, restrict to the smaller cover and read the second stream from the arithmetic wires on the spheres. This is well defined on homotopy classes since each such class on a sphere is intrinsic. Every output coordinate uses finitely many sphere restrictions followed by functions between discrete sets. The resulting map on actual maps is continuous, and hence continuous on the quotient.

For $s$, given $(u,y)$ take the normalized representatives on the smaller cover. Use the companion continuous construction for $(b(u),y)$. Choose scalar matrices on shared arithmetic wires, then choose the other arithmetic witnesses by a fixed selection for each finite local input. In particular (3) works on the given free sphere classes without changing them. Choose maps on new spheres representing the resulting classes. Choose the partial maps on every fat wedge with those boundary values and then fillings of the top cells by §5. Each such choice can be fixed once for every tuple of data on its finite support. For fixed $e$ the normalized telescope is fixed, and every compact subset meets only finitely many cells. Thus this construction even gives a continuous map to actual representatives. By construction it reads back to $(u,y)$. This proves (4).

Exactly the same local choices work on an arbitrary compact piece together with the smaller cover. Enlarge the piece to the finitely many blocks required for its cells. Solve their bounded window with first stream $b(u)$ and any second stream, then use the arithmetic witnesses and topological fillings on those blocks. If the original smaller map was not normalized, a homotopy back to it extends over the union of these blocks and the smaller cover, which is a CW pair. Restrict to the requested piece.

**Consequences.** Nonemptiness of $\mathcal E_K$ is equivalent to nonemptiness of $F_e$. Surjectivity of restriction is equivalent to fullness of the first projection of $F_e$. A continuous or Borel section of that projection gives a section of restriction by evaluating at $b(u)$ and applying $s$. Conversely evaluate a section of restriction on $j(x)$ and use $r$ to read the second stream. These are equivalences for the very same indices. By the [companion paper, §§4–5](Universality.md), they give all four completeness assertions, including the upper bounds. No standard Borel hypothesis on the abstract homotopy quotient is required. For the Borel statement take Borel sets from the respective topologies. In the forward implication the pair $(u,y(b(u)))$ is Borel into the second-countable space $\mathcal P_e$ and the last map $s$ is continuous.

## 8. Passing to a closed smooth manifold

We give the dimension argument. Replace the finite CW model by a smooth $2D$-dimensional handlebody $V$ of the same homotopy type with handles of index at most $D$. For clarity the construction only needs the following elementary handle facts. Build in increasing index, keeping a stable tangent trivialization. At index $k\le D$, the preceding handlebody has dual handles of index at least $2D-k+1$ relative to its boundary. Thus the attaching $(k-1)$-spheres can be represented in the boundary. General position embeds them disjointly since $2(k-1)<2D-1$. Their normal bundles are stably trivial because the spheres and boundary are stably parallelizable. Rank $2D-k>k-1$ puts these bundles in the trivial range on $S^{k-1}$. The framing may be changed so the stable tangent trivialization extends over each new handle. Indeed the obstruction is a stable change of frame on $S^{k-1}$, and $\pi_{k-1}O(2D-k)\to\pi_{k-1}O$ is onto by the sphere fibrations of the orthogonal groups. Start with balls and use the usual tubes for the one-skeleton. Retraction to cores at each attachment gives the required homotopy type.

Embed the marked bouquet in the interior representing its given inclusion by general position, using a common point and otherwise disjoint spheres. The homotopy equivalence may be adjusted on this bouquet by homotopy extension. On universal covers this gives a homotopy equivalence under the chosen lift of the bouquet, by the relative Whitehead theorem. Hence extension transfers both ways, and compact extendability transfers by compact images.

Double $V$ along the boundary. Its boundary is connected and maps onto $\pi_1 V$ by the dual handles of index at least $D$. Van Kampen therefore gives $\pi_1$ of the double equal to $\pi_1 V=\mathbb Z$. Inclusion and folding lift to an inclusion and retraction of the universal covers, preserving the distinguished marking. This transfers existence in both directions and compact extendability. The double can have additional homotopy classes. This proves the manifold assertion of Theorem 1.

## 9. Examples and checks

* For an even sphere $S^k$ the first relation is the square in degree $2k$. For an odd sphere the rational algebra is exterior on one generator and the algorithm works in every finite dimension.
* For $\mathbb{CP}^m$, $m\ge1$, the relation is $x^{m+1}=0$ with $|x|=2$. Thus the cutoff is $2m+2$. For $m>1$ the ordinary rational Whitehead product of two bottom classes is zero. In the rational normalization with differential $x^{m+1}$ the product of $m+1$ spheres in §5 reads the coefficient $(m+1)!$ before scaling, explaining why this case still has analytic hardness.
* For finite products, $D(Y_1\times Y_2)=\min(D(Y_1),D(Y_2))$ by the rational Künneth isomorphism and the free tensor presentation. A rationally contractible factor does not affect the answer. For $S^2\vee S^3$ the first relation is already $x_2^2=0$ in degree four.
* The integral pruning in §3 treats $x_{n+1}=2x_n$ by retaining only zero. For $2x_{n+1}=x_n$ it does the same. For an integral unimodular transition it retains the whole lattice. A modular cycle alone cannot certify integral viability, as the first example modulo three shows.


## 10. Two self-maps and the full theory of sets of natural numbers

Extra homotopy classes over the same integer data need not prevent a first-order interpretation. We use two copies of a quotient of the verifier complex to construct a common retraction. This avoids any need to choose arithmetic witnesses intrinsically from a class.

**Theorem 3.** Assume $D(Y)=D<\infty$. There is a fixed finite $D$-complex $L$ with fundamental group $\mathbb Z$, two fixed self-maps with specified lifts and markings as in Theorem 1. On the space $M_e$ of relative classes into $Y$ from the universal cover let $P,Q$ be the operators induced by precomposition. Then
$$
P^2=P,\qquad Q^2=Q,\qquad PQ=Q,\qquad QP=P.
$$
On their common image $V_e$ define
$$
I(v,w)\iff\exists m\in M_e\ (Pm=v\ \wedge\ Qm=w).
$$
Every lightface analytic reflexive directed graph $R$ on $\mathcal B=\mathbb Z^{\mathbb N}$ occurs, for a suitable $e$, in the following sense. There is a continuous surjection $a:V_e\to\mathcal B$ with a continuous right inverse and
$$
I(v,w)\iff R(a(v),a(w)).
$$
If distinct vertices of $R$ have different incoming or outgoing neighborhoods, the graph $R$ itself is recovered by a first-order definable quotient, also with the correct quotient topology. For one **fixed marking** the first-order theory in the signature of just the two unary functions is computably many-one equivalent to true second-order arithmetic with full set semantics. The same conclusions hold on the universal cover of a closed smooth $2D$-manifold.

**Proof.** Write $R$ as the projection of an effectively closed set $F\subseteq\mathcal B^3$, by the recursive tree description of lightface analytic sets. Since $R$ is reflexive we may include the entire diagonal with a constant zero witness. Formally, prefix a digit 1 to all old witnesses and add the closed set of triples $(x,x,0^\infty)$. This gives a fixed continuous choice on the diagonal. Use the family in [the companion paper, Theorem 1](Universality.md) with three Baire streams and take the index $e$ of this enlarged set.

Carry out §7 with two free spheres per site over the same telescope $T$, and read the two visible streams by $\lambda$ itself at $n\ge0$, using equality instead of congruence. The third stream is hidden. Write $S$ for $T$ together with the two free families and $G$ for the larger complex, both upstairs. As in §7, a map on $S$ extends to $G$ exactly when its two streams form an edge. This applies to arbitrary representatives by homotopy extension. Over diagonal inputs using equal sphere representatives there is a continuous choice of extensions for the standard representatives obtained by multiplying $\xi$ by the input digits and using a zero past. Indeed use the constant witness and the local choices in (4).

Let $J$ be the quotient of $G$ identifying corresponding visible spheres pointwise. Keep all other cells separate. Equivalently, push out the cofibration $S\subset G$ along the fold from $S$ to $T$ with one free family. The latter space is a subcomplex of $J$. Make two copies $J_x,J_y$ with their telescopes identified. Attach a fresh copy of $G$ along $S$ by matching the first visible family to that in $J_x$, the second to that in $J_y$ and the common telescope identically. Call the result $X$. All these operations commute with translations and preserve local finiteness. The pushouts are along connected spaces and preserve simple connectivity by van Kampen, using mapping cylinders to compute pushouts along cofibrations. Thus $X$ is the universal cover of a finite quotient $L$ of dimension $D$. With the copy inclusions $i_x,i_y:J\to X$ there is a common retraction $s:X\to J$ given by the identity on each copy and by the quotient on the fresh $G$. These maps are equivariant and fix $T$.

Set $P=s^*i_x^*$ and $Q=s^*i_y^*$. The identities follow from $s i_x=s i_y=1$. The common image is homeomorphic by restriction to the relative class space on $J$, since pullback is continuous and has a continuous left inverse. Read $a$ from the single visible family of $J$. The continuous diagonal choice descends to $J$ and gives a continuous section of $a$. For any two prescribed classes on $J$, normalize their telescope maps to the same reference relative to the marking, extending the homotopies separately. Their visible spheres and telescope now give a map on $S$. The fresh $G$ can be filled precisely for an edge of $R$, independently of all the other cells of the two copies. Gluing gives an actual representative on $X$. Conversely restricting such a representative to the fresh $G$ forces the edge. This proves the incidence assertion, including for classes with unrelated auxiliary witnesses.

The set $V_e$ is defined by $Pv=v$. Equality of both neighborhoods under $I$ is a first-order equivalence relation on it. When $R$ has no two distinct vertices with the same two neighborhoods, surjectivity makes these equivalence classes precisely the fibres of $a$. A continuous surjection with continuous section is a quotient map, giving the topological assertion.

Use now [the graph in the proof of Theorem 4 of the companion paper](Universality.md). It interprets the natural numbers and **all** their subsets with addition, multiplication and membership. It also satisfies the neighborhood condition. Indeed equal neighborhoods of two distinct vertices in a reflexive graph force arrows in both directions. Only a marker and its companion have this property in that construction, and their outgoing neighborhoods differ at the private sink. This proves the lower reduction.

For the upper reduction, maps on the cover and homotopies on its product with the interval are coded in second-order arithmetic. In a fixed effective locally finite triangulation, give a rapidly converging uniform approximation on each closed simplex by rational piecewise linear maps into ambient Euclidean space. Require limits in $Y$, agreement on common faces and the prescribed restrictions. These are arithmetic conditions on codes, by uniform error bounds and testing on dense rational subsets. They code all continuous maps by compact approximation simplex by simplex and the weak topology. Equality of relative classes is expressed by existence of a homotopy code with the specified ends and fixed marking. Precomposition by the fixed piecewise linear lifts is tested on representatives by the same dense sets. Thus each sentence translates effectively, even when equality of classes appears negated. No Borel classification of the entire space of classes is assumed.

Finally use §8 on $L$. The double upstairs admits maps to and from $X$ under the marking with composite on $X$ homotopic to the identity relative to the marking. Use folding and inclusion together with the relative homotopy equivalence of the handlebody, all lifted from downstairs. On classes this gives a split pair $j:M_e\to M'_e$, $h:M'_e\to M_e$ with $h j=1$, where $M'_e$ refers to the double. The induced operators $jPh,jQh$ have the same identities and exactly the same incidence graph on the common image via $j$, since $h$ is onto. The finite maps may be taken piecewise linear by relative approximation, so the upper reduction still applies. This completes the proof.
