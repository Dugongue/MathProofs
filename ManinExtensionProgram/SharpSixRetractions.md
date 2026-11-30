# The sharp six-dimensional threshold for retracting onto an embedded sphere

There is a fixed closed simply connected smooth nonspin six-manifold $M$ with torsion-free integral homology and a computable sequence of based smooth embeddings $i_n:S^2\hookrightarrow M$ with the following properties.

1. Deciding whether $i_n$ has a continuous left inverse is computably enumerable complete. The same predicate decides whether $i_n^*:H^*(M;\mathbb Z)\to H^*(S^2;\mathbb Z)$ has a unital graded ring section.
2. The set of restriction degrees of maps $M\to S^2$ is $\mathbb Z$ at positive inputs and $\mathbb Z\setminus\{-1,1\}$ at negative inputs.
3. Every $i_n$ splits after every proper localization of the integers, including rationalization and localization at each prime, and after completion at every prime. The cohomology restriction has one section over $\widehat{\mathbb Z}$ whose reductions give compatible sections over every finite cyclic coefficient ring.
4. Every map from the marked sphere representing a torsion class in $\pi_2(Y)$ extends, for any connected CW target $Y$. For each finite Postnikov target, meaning a target with finitely many nonzero homotopy groups all of finite order, restriction of pointed mapping spaces has a continuous section. For each choice of a common degree $m\geq 2$ prime to the orders of the higher homotopy groups, the splitting is natural in that class of targets in the homotopy category.
5. One common map splits every once-suspended marking up to homotopy, and all once-suspended marked homotopy types agree.

For arbitrary triangulated closed simply connected smooth manifolds of dimension at most five, deciding whether a marked $S^2$ retracts is computable, uniformly in the marked pair. This gives the first dimension in which the integral retraction problem can be undecidable. The same threshold holds for cohomology-ring sections.

General extension to $S^2$ from finite complexes is already undecidable in dimension four. Here the source is a closed smooth six-manifold, which can be fixed while only the embedded sphere varies. This strengthens the project’s previous eight-dimensional marked-sphere construction and joins it to the six-manifold cup-product realization method. In dimension six a spin manifold can have a secondary obstruction to realizing a square-zero class by a sphere map. We use a single fixed nonspin summand and Li–Pan–Wu’s spherical-class criterion. The arithmetic constraints are carried by the other summand. [Čadek–Krčál–Matoušek–Vokřínek–Wagner, Extendability of Continuous Maps Is Undecidable](https://doi.org/10.1007/s00454-013-9551-8) · [Earlier eight-dimensional construction](https://github.com/Dugongue/MathProofs/blob/55df4ae7a8146e5f8bdf21c7699cf1b743b7b52f/ComplexityLensIntegralLocalGlobal/Topology.md) · [Previous finite-Postnikov application](https://github.com/Dugongue/MathProofs/blob/55df4ae7a8146e5f8bdf21c7699cf1b743b7b52f/ManinResearchFourDirections/FinitePostnikovTargets.md) · [Li–Pan–Wu, Proposition 4.4(1)](https://doi.org/10.1112/tlm3.70010)

## 1. Realizing arbitrary quadratic solution sets by maps to $S^2$

Let $Q_1,\ldots,Q_s$ be any fixed homogeneous integral quadrics on a free abelian group $V$. There exists a closed simply connected smooth nonspin six-manifold $M_Q$ with free integral homology and a specified direct summand $V\subset H^2(M_Q;\mathbb Z)$ such that
$$
\operatorname{im}\!\left([M_Q,S^2]\xrightarrow{f\mapsto f^*\omega}H^2(M_Q;\mathbb Z)
\longrightarrow V\right)
 =\{x\in V:Q_1(x)=\cdots=Q_s(x)=0\}.
$$
In fact, each vector on the right is realized by a map whose entire degree-two class is the displayed vector in that direct summand.

To prove this, take $D$ free with basis $d_1,\ldots,d_s$ and put $L=V\oplus D$. Define a symmetric trilinear form $\mu$ on $L$ by
$$
\mu(d_j,x,x)=12Q_j(x)\qquad (x\in V),
$$
and set its all-$V$ values and its values with at least two entries from $D$ to zero. This is integral with every basis coefficient divisible by six. In a $V$-basis its $d_j,v_k,v_\ell$ coefficient is 12 times the square coefficient if $k=\ell$, and six times the mixed coefficient otherwise. Wall's realization theorem gives a closed simply connected spin smooth six-manifold $M_0$ with free integral homology, $H^3(M_0;\mathbb Z)=0$, $H^2(M_0;\mathbb Z)=L$, this triple cup form and zero first Pontryagin class. The required congruences are $\mu(x,x,y)\equiv\mu(x,y,y)\pmod 2$ and $\langle p_1 x,[M_0]\rangle\equiv 4\mu(x,x,x)\pmod{24}$, both satisfied by divisibility by six. [Wall, On certain 6-manifolds](https://doi.org/10.1007/BF01389738)

Set $M_Q=M_0\#(\mathbb CP^2\times S^2)$, giving a nonspin manifold with the same freeness and vanishing $H^3$. Cohomology in degree two is the direct sum of the degree-two groups of the two summands, and the cubic is their orthogonal sum. For a square-zero class $z=x+d+e$ with $x\in V$, $d\in D$, and $e$ in the additional summand, evaluation of $z^2d_j$ on the fundamental class gives $12Q_j(x)=0$. This proves the necessary equations since $f^*(\omega)^2=0$. Conversely, if all the equations hold, take $z=x$. Its square pairs to zero against every degree-two class by the definition of the cubic. Poincaré duality implies $x^2=0$ integrally. By Li–Pan–Wu’s Proposition 4.4(1), $x$ is pulled back from the standard generator $\omega$ by a genuine map to $S^2$. Thus the realization works for all quadrics simultaneously and their integral solutions appear without extra coordinates in the pulled-back class. [Li–Pan–Wu, Proposition 4.4(1)](https://doi.org/10.1112/tlm3.70010)

The same argument works for simultaneous degrees on any list of specified homology classes in $V^*\subset H_2(M_Q;\mathbb Z)$. By Hurewicz each is represented by a sphere. In dimension six general position gives smooth embedded representatives with disjoint images for a finite list. The image of the degree vector is exactly the evaluation of the common quadratic solution set on the chosen list. The necessity argument for square-zero classes also works over the integers independently of the theorem realizing them by sphere maps.

## 2. A single moving mark with an exact degree spectrum

Fix a computably enumerable complete set $K\subseteq\mathbb N$ and use a fixed universal polynomial $P(t,\mathbf y)$ whose integer witness set at parameter $t\geq0$ recognizes $K$. Such a polynomial exists by DPRM, with nonnegative witnesses replaced by sums of four squares if needed. We extend the earlier homogeneous circuit by one square variable to obtain a common suspended retraction. [Matiyasevich, The Diophantineness of Enumerable Sets](https://www.mathnet.ru/eng/dan35274) · [Homogeneous marking construction](https://github.com/Dugongue/MathProofs/blob/55df4ae7a8146e5f8bdf21c7699cf1b743b7b52f/ComplexityLensIntegralLocalGlobal/Topology.md)

Use integer input wires $x,b_1,\ldots,b_4$. First compute $z=2+\sum b_i^2$, then $xz-1$, and constrain the circuit output $(xz-1)P(t,\mathbf y)$ to be zero. Arrange that $x$ is used only in $xz$. Homogenize by a scalar $a$ using the constraints
$$
a(v-ca)=0\quad\text{for a constant wire }v,\qquad
a(v-v_1-v_2)=0\quad\text{for an addition wire},\qquad
av-v_1v_2=0\quad\text{for a multiplication wire}.
$$
A subtraction gate is handled by the same linear rule with reversed sign. Constrain the output $h$ by $h^2=0$, and use three extra coordinates $u,w,s$ with $au=t^2+s^2$ and $aw=u^2$. The fresh coordinate $s$ is unused by the circuit. Denote the list of quadrics by $Q$. For each nonnegative parameter $j$, define the integer marking functional
$$
\lambda_j=(1+j^2)a-2jt+u.
$$
Its coefficient on $u$ is one.

For an integral solution with $\lambda_j=1$, multiplication by $a$ gives
$$
a=a^2+(t-ja)^2+s^2.
$$
Since $a^2-a\ge0$ for integral $a$, the only possibilities are $a=0,1$, with $t=ja$ and $s=0$. If $a=0$, then $aw=u^2$ gives $u=0$, contrary to the marked degree. Hence $a=1,t=j$. The wires are then actual circuit values. The factor $xz-1$ is nonzero at every integer assignment because $z\ge2$. So $P(j,\mathbf y)=0$. Conversely an integral witness for $P$ extends to wires with $a=1,t=j,s=0,u=j^2,w=j^4$ and $x=b_1=\cdots=b_4=0$, giving marked degree one.

For every integer $m\ge2$, parameter $j\ge0$, and integer $s$, there is a square-zero degree vector with distinguished coordinates
$$
(a,t,u)=m(1,j,j^2+s^2)
$$
and zero $D$ and added-summand coordinates. Choose $b_i\in\mathbb Z$ with $\sum b_i^2=m-2$. Put $a=1,t=j,u=j^2+s^2,w=(j^2+s^2)^2,\mathbf y=0,x=1/m$. The factor $xz-1$ vanishes, and only $x$ may be nonintegral. Evaluate all wires then multiply every coordinate by $m$ to solve the homogeneous system integrally. The case $s=0$ gives marked degree $m$. Negation supplies all degrees at most $-2$, and the zero vector supplies zero. The existence of $+1$ is equivalent to that of $-1$ because the equations are homogeneous. Thus the spectrum is exactly as stated.

Apply Section 1 to this one system and fix the manifold $M=M_Q$. Use the corresponding classes $\lambda_n\in V^*$ as the marks. In a fixed smooth triangulation the embeddings can be specified by their homology vectors, or by effective embeddings. For the latter, choose smooth representatives for a basis of $H_2(M;\mathbb Z)$, with trivial need for any uniform computation of $M$ from the arithmetic program. Each basis class is spherical by Hurewicz and has a smooth embedded representative by general position. Codimension four allows disjoint parallel copies in normal charts, and a connected sum along a tree of tubes gives a sphere representing each desired integral combination. The oriented normal bundle on a basis sphere has a nowhere-zero section since its rank is four over a two-sphere, so parallel copies are available even when it is nontrivial. Uniform PL representatives alternatively follow by simplicial approximation and general position in the fixed triangulation. Choose the $u$-sphere once and retain a based point away from the tubes.

The quadratic realization proves the degree spectrum. Degree one on the marking means homotopic to the identity on $S^2$, and the homotopy extension property of the embedding makes the left inverse strict. A unital graded ring section of $i_n^*$ is exactly a degree-two square-zero class evaluating to one on the mark. In the present nonspin six-manifold this is equivalent to degree-one realizability. The algorithmic assertion follows from the exact integral degree-one equivalence with $n\in K$.

## 3. Splittings for finite and localized tests

Write $F_{j,m}:M\to S^2$ for a map realizing the degree vector from Section 2 with $s=0$ and $m\ge2$. Up to based homotopy its restriction to the $j$-mark is the degree-$m$ map $d_m$. The based point can be fixed by homotopy extension at the ambient basepoint.

If a pointed map from the mark to a connected $Y$ represents a torsion element $x\in\pi_2(Y)$, choose $m$ coprime to its order and an integer $k$ with $kmx=x$. Composing $F_{j,m}$ with a sphere map representing $kx$ extends $x$ up to homotopy, and homotopy extension gives the original specified map on the mark. This also applies to unpointed maps by taking their basepoint values as the basepoint of $Y$. It works for the degree-two torsion classes of arbitrary connected targets.

If a single $m$ is invertible on each $\pi_i(Y)$, $i\ge2$, the precomposition map $d_m^*$ on $\operatorname{Map}_*(S^2,Y)\simeq\Omega^2Y$ is a weak equivalence. On the identity component it multiplies the adjoint sphere homotopy groups by $m$, and it multiplies $\pi_0$ by $m$. One can choose $d_m$ as a suspension of a circle degree map. It then preserves the suspension pinch up to homotopy, making $d_m^*$ an $H$-map. Translation between components gives the same isomorphisms on each component. By Milnor's function-space theorem, the based sphere mapping space has CW homotopy type, so this weak equivalence has an actual homotopy inverse. Composing its inverse in the homotopy category with $F_{j,m}^*$ gives a right inverse to restriction, natural in all targets for that fixed choice of $m$. Restriction along the based sphere inclusion is a Hurewicz fibration by the homotopy extension property. Lifting the homotopy from the composite to the identity makes the section strict. A finite Postnikov target admits such an $m$ by taking a prime outside the orders of its finitely many higher homotopy groups. [Milnor, Theorem 3](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/milnorcw.pdf)

After inverting any nonempty set of primes, use one inverted prime as $m$. For $p$-completion, take $m$ prime to $p$. The corresponding degree map becomes an equivalence, so the localized or completed map $F_{j,m}$ followed by its inverse splits the marking. The prime-completed left inverses assemble into a single left inverse for the product of the completed markings. This uses nilpotent localization and completion of the simply connected spaces. [Bousfield–Kan, Homotopy Limits, Completions and Localizations](https://doi.org/10.1007/BFb0080155)

For coefficients in $\mathbb Z_p$, the class $m^{-1}F_{j,m}^*\omega$ gives a section whenever $m$ is prime to $p$. Use $m=2$ except at $p=2$, where $m=3$. The cellular complexes of $M$ and $S^2$ are finite, so cohomology over the product $\widehat{\mathbb Z}=\prod_p\mathbb Z_p$ is the product of the corresponding cohomology rings. This can be seen on finite simplicial cochains, where differential and cup products are coordinatewise. The chosen section tuple defines a single section over $\widehat{\mathbb Z}$. Reducing this one section gives all the finite cyclic coefficient-ring sections compatibly.

## 4. All the once-suspended marked pairs agree

Use the four sphere maps from Section 2 with $j=0$, $m=2,3$, and $s=0,1$, and denote them by $F_{m,s}$. Their distinguished coordinates are $(m,0,ms^2)$. Form
$$
R=(\Sigma F_{3,1}-\Sigma F_{2,1})-(\Sigma F_{3,0}-\Sigma F_{2,0})
\quad\text{in }[\Sigma M,S^3]_*.
$$
The subtraction uses the suspension pinch map on the domain. On reduced homology it takes the corresponding difference of homological functionals, with distinguished coordinates $(0,0,1)$. Therefore the same map $R$ has degree one on every suspended marking.

Write $J,J'$ for the suspended markings. The class of
$$
\operatorname{id}_{\Sigma M}+(J'-J)\circ R
$$
in $[\Sigma M,\Sigma M]_*$ sends $J$ to $J'$, because $J$ is itself a suspension and respects the pinch map, and $RJ$ has degree one. The correction is supported on $H_3$ and sends $h$ to $R_*h\cdot([J']-[J])$. Its square vanishes since $R_*$ takes both $[J']$ and $[J]$ to one. The map is therefore an integral homology equivalence, and a homotopy equivalence of the simply connected suspension by the homology Whitehead theorem. The homotopy extension property of the suspended inclusion makes this self-equivalence send the first mark to the second as maps. This proves equality of the marked homotopy types and their homotopy cofibers after one suspension. Individual actual suspended retractions follow by homotopy extension. The same homotopy left inverse $R$ works for the entire family.

## 5. The lower-dimensional decision theorem

For a finite CW complex $N$ of dimension at most four, the image of $[N,S^2]\to H^2(N;\mathbb Z)$ is the set of square-zero classes. Necessity is naturality of the cup product. For sufficiency the first $k$-invariant of $S^2$ lies in $H^4(K(\mathbb Z,2);\mathbb Z)$, generated by the square of the universal class. For a square-zero class it therefore vanishes, giving a lift to the third Postnikov section of $S^2$. The fiber of $S^2\to P_3S^2$ is 3-connected, and all remaining lifting obstructions are above dimension four.

For an oriented closed connected four-manifold, the normalizing equation is $\langle u,i_*[S^2]\rangle=1$, and the square-zero test is one integral quadratic form equation because $H^4(N;\mathbb Z)\cong\mathbb Z$. Compute a lattice parametrization for the linear equation by Smith normal form. Substituting leaves one inhomogeneous quadratic equation in integers, which is decidable by Grunewald–Segal. Empty lattices or a constant result are decided directly. Below dimension four the square equation vanishes and one uses the linear equation alone. [Grunewald–Segal, How to solve a quadratic equation in integers](https://doi.org/10.1017/S030500410005787X)

For a closed simply connected smooth five-manifold, the Smale–Barden decomposition writes it as a connected sum of copies of the two oriented $S^3$-bundles over $S^2$ and summands with finite $H_2$. The free part of $H^2$ comes from the sphere-bundle summands, and every such class is spherical. Pinch to the wedge of summands, project the bundle summands to $S^2$ followed by maps of the required degrees, and use constant maps on the finite-homology summands. The induced class has exactly the specified coordinates. Since $H^4\cong H_1=0$, again the linear equation decides both problems. This use of the classification is structural, and the algorithm only computes the cohomology and the marked evaluation from its finite input. [Barden, §0.6 and Corollary 2.2.1](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/barden.pdf)

In every case a degree-one map is converted to a strict retraction by homotopy extension. This proves the stated decision threshold for the full class of these marked closed simply connected manifolds. The same algorithms decide whether any specified degree $k$ occurs by replacing the right-hand side of the linear normalization with $k$.

## 6. Consequences for the extension program

The quadratic realization theorem supplies degree images for entire families of sphere marks in one fixed closed geometric target. Its projection to any specified list of marking classes is valid simultaneously. Combined with the sharp threshold, this locates precisely the first manifold dimension in which varying only a marked sphere can turn integral retraction into a halting-complete problem. The same family is locally split, cohomologically split at every finite modulus with compatible choices, and indistinguishable after one suspension as a marked homotopy type.

In every ambient dimension at least eight the fixed-manifold hardness and exact degree spectrum carry over by taking the product with a sphere of dimension at least two and placing the mark in one slice. They also carry over in dimension seven. Let $W=M\setminus\operatorname{int}D^6$, with the fixed ball disjoint from the basis spheres and their tube region, and use $\partial(W\times D^2)$ as the 7-manifold. Its decomposition into $W\times S^1$ and $S^5\times D^2$ makes it simply connected by van Kampen. It contains a slice $W$ and projects onto $W$. The restriction $H^*(M;\mathbb Z)\to H^*(W;\mathbb Z)$ is an isomorphism in degrees two and four. A map from this 7-manifold to $S^2$ therefore yields via the slice a square-zero class on the 6-manifold with the same marked degree, which is realized by a map $M\to S^2$ by Section 1's spherical-class criterion. Conversely the projection and inclusion realize on the 7-manifold every degree realized on $M$. Thus in these higher dimensions the topological exact degree spectrum, the prime-local splittings and the finite-Postnikov consequences follow as well.

The companion [Lean module](SharpSixRetractionArithmetic.lean) kernel-checks three integer lemmas in Lean 4.33.0. They cover the unit-degree selector, all scaled degrees, and the evaluation of the four-term suspended inverse. The axiom audit used only standard Lean axioms. The topological existence and decision theorems have written proofs that use the cited manifold realization and spherical-class results. External priority beyond the checked sources remains provisional.

