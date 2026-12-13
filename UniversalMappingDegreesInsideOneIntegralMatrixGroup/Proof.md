# Universal mapping degrees inside a fixed integral matrix group

**Theorem.** There exist a closed connected oriented smooth aspherical $13$-manifold $N$ and fixed integers $r,D$ with the following property. For every computably enumerable $S\subseteq\mathbb Z$ containing zero there is a closed connected oriented smooth $13$-manifold $X$ such that

* the set of degrees of maps $X\to N$ is exactly $S$,
* $\pi_1X$ is a subdirect product of $r$ copies of $\Gamma=\pi_1N$, meaning a subgroup projecting onto every factor,
* both fundamental groups embed in $\operatorname{GL}_D(\mathbb Z)$,
* every map of nonzero degree is surjective on fundamental groups, and zero too can be realized by such a surjection.

Moreover $X$ can have a number of generators of its fundamental group bounded independently of $S$. In particular, take a fixed computably enumerable complete $S$ containing zero. Even between two fixed manifolds with torsion-free integral linear fundamental groups and decidable word problems, the mapping degree problem can be computably enumerable complete. The reduction still works if one asks only for maps surjective on fundamental groups.

The starting points are [Ganz, §10.5 and Question 10.21](https://hexagonmath.org/pdf/2612.00860v1) and the [ten-dimensional realization proof](../EveryComputablyEnumerableSetContainingZeroIsAMappingDegreeSet/Proof.md) in this collection. We use the four-dimensional cycle, bundle calculation and arithmetic relations of that proof. We give the changes in the rigid base, a linear representation, and the argument for keeping just a bounded number of quotient maps. In particular we cannot assume that imposing arbitrary arithmetic relations preserves linearity.

## 1. A rigid base with decomposable Euler classes

Take two closed oriented hyperbolic three-manifolds $P_1,P_2$ with trivial isometry groups and **distinct** first Betti numbers, both at least three. Use the unbounded Betti number observation of §3 of the ten-dimensional proof, from the free quotients in Ganz's Lemma 10.17. Write $P=P_1\times P_2$. Choose a nonzero integral degree-one class $a$ on $P_1$ and three rationally independent integral degree-one classes $b_i$ on $P_2$. Use
$$
\beta_i=a\smile b_i
$$
on $P$, suppressing pullbacks. These are rationally independent by Künneth.

Take the same four-manifold $Y$ and classes $\eta_i$ as in §§1–2 of the ten-dimensional proof. Let $N,M$ be the principal three-torus bundles over $P\times T^4,P\times Y$ with Euler classes $\beta_i+s t_i,\beta_i+\eta_i$ respectively, where $s,t_1,t_2,t_3$ are the standard classes on $T^4$. Use product and fiber orientations. The target is aspherical by the homotopy sequence.

We verify the rigidity required for §§3–4 of that proof. In a hyperbolic factor group the centralizer of a finite-index subgroup is trivial, since nontrivial elements have cyclic centralizer. The centralizer of a finite-index subgroup of $\Gamma$ is therefore precisely the central fiber lattice $C\cong\mathbb Z^3$. After projection to both hyperbolic factors is killed, commutation with lifts of a finite-index torus sublattice forces the torus projection to be zero by the three forms $s t_i$.

A nonzero-degree map $M\to N$ has finite-index image on fundamental groups. It carries the central fiber to the fiber and straightens to a fiber-preserving map by asphericity of the target base and homotopy lifting. Its base map has nonzero degree. Each projection of the base map to $P_j$ has finite-index image on fundamental groups. Among the commuting images of the two hyperbolic factors and $\pi_1Y$, exactly one has noncyclic image and the others are trivial. Indeed a noncyclic subgroup has trivial centralizer there, and commuting cyclic images alone cannot generate a finite-index subgroup. The nilpotent group $\pi_1Y$ has cyclic image since a nontrivial nilpotent image has nontrivial center.

Thus up to homotopy each projection factors through one of the two hyperbolic factors. They must use different factors, by pulling back the top class of $P$. Each resulting three-manifold map has nonzero degree. The factors cannot be exchanged, since nonzero degree gives an injection on rational cohomology and their first Betti numbers differ. Each self-map has absolute degree one by simplicial volume. It induces a surjection on fundamental groups by the covering degree formula, hence an automorphism by Hopficity, and is homotopic to the identity by Mostow rigidity and asymmetry.

Now the pullbacks of $s,t_i$ have parts $u,v_i$ on $P$ and $y,x_i$ on $Y$. Nonzero base degree makes $y,x_1,x_2,x_3$ independent. The mixed Euler terms $u\otimes x_i-v_i\otimes y=0$ force $u=v_i=0$. Independence of the $\beta_i$ gives the identity matrix on $C$ by restriction of the Euler equations to $P$. On $Y$ the equations are $yx_i=\eta_i$. Thus exactly the original calculation applies, giving degree $n^2$ with the signed integer $n$ recorded by the loop $L$ of §4 there.

## 2. A fixed linear target

Let $T_0$ be the central extension of $\mathbb Z^4$ by $\mathbb Z^3$ defined by the three cup products of the first coordinate with the other three. It is the group of block upper unitriangular integral matrices with consecutive block sizes $1,1,3$, whose first superdiagonal blocks are a scalar and a row. Indeed multiplication adds their cross product to the central row, giving the indicated extension classes up to choice of central signs.

The group $\Gamma$ embeds in
$$
\pi_1P_1\times\pi_1P_2\times\mathbb Z^4\times \operatorname{GL}_6(\mathbb Z) .
$$
To see this, pull back one copy of $T_0$ along the four characters $a,b_1,b_2,b_3$ and a second along $s,t_1,t_2,t_3$ on the base group. Take the fiber product over the base and add the two central lattices by quotienting by the antidiagonal. This gives exactly the central extension with classes $\beta_i+s t_i$, since central extensions add by adding cocycles. For the claimed embedding one must also realize the quotient faithfully. Choose the standard cocycles above. Keep the base element, store **both** pairs of first superdiagonal blocks in a single matrix with block sizes $1,2,3$, and put the summed central coordinate in its top right row. Matrix multiplication gives precisely the sum of the two cross products. This defines an injective homomorphism since the base and central coordinate are retained.

The fundamental groups of closed hyperbolic three-manifolds are virtually compact special by the virtual special theorem, see [the account in *Decision problems for 3-manifolds and their fundamental groups*](https://www.math.ucla.edu/~matthias/pdf/decision_problems_052314_submitted%20version.pdf). Thus a finite-index subgroup embeds in a finitely generated right-angled Artin group, hence in an integral linear group by the Davis–Januszkiewicz embedding into a right-angled Coxeter group and its geometric representation. Inducing the faithful integral representation from the finite-index subgroup gives a faithful integral representation of the whole group. Indeed an element acting trivially must fix the identity coset and then act trivially on its block. This proves integral linearity of $\Gamma$. Torsion-freeness also follows directly from the extension of a torsion-free group by $C$.

## 3. The arithmetic maps

We spell out which conclusions of §§4–6 of the ten-dimensional proof we need. Use its construction with the new $P$ and replace all dimension-ten surgeries by dimension-thirteen surgeries. In $G=\pi_1M$ denote the inverse images of the two base factors by $B_P,B_Y$. In $\Gamma$ use $B_P,B_T$ respectively. The two inverse images in either group commute with each other, generate the group, and meet in $C$. Here $B_T$ is isomorphic to $T_0$. The fiber injects because the Euler classes vanish on spheres. The $B_P$ subgroups are naturally identified by the common restricted bundle.

Use the same eight copies of $G$ agreeing on $B_P$, four with each orientation, and the same new generators and relators as in §5 of that proof. Denote the group by $\Lambda$. Use one fixed universal Diophantine system for membership of the signed sum of the eight squares in the set of index $e$, then specialize $e$ to an integer constant indexing $S$. Thus the number of generators and gates is bounded, with no bound needed on exponents of constant relators. Let $\xi\in H_{13}(\Lambda,\mathbb Z)$ be the signed sum of the images of the fundamental classes of $M$.

For a homomorphism $f : \Lambda\to\Gamma$ write $d(f)$ for the integer coefficient of $f_*\xi$ relative to $[N]$. Then

1. $d(f)\in S$ for all $f$, and $d(f)\ne0$ forces $f$ surjective.
2. There is a nonempty family $\mathcal F$ of surjections attaining every element of $S$, each the identity on $B_P$, sending every $B_Y$ and all new generators to $B_T$.

Indeed if some summand has nonzero degree, §1 forces the common restriction to fix $C$ and to project onto $\pi_1P$, with zero torus coordinates. Commutation sends each $B_Y$ and the new generators into $B_T$. Thus the other summands also descend to base maps with identity on the rigid base up to homotopy, identity on the fiber and $yx_i=\eta_i$, exactly the compatibility argument of §4 there. In the torus projection $(s,t)$ the commutator is $s t'-s't$. The relations on $Z,B_i$ in §5 there force $s(Z)=\delta=\pm1$ and $(s,t)(B_i)=(0,\delta e_i)$. In particular the image covers the torus lattice, and contains $C$ and projects onto the rigid factor with zero torus coordinates. This gives surjectivity. The arithmetic variables read out by commutators have input values $\delta n_\ell$, where $n_\ell^2$ are the degrees of the summands before signs. The signed sum belongs to $S$ by the arithmetic system. If all degrees vanish use $0\in S$.

Conversely the compatible maps constructed there from integer solutions take the identity on $B_P$ and have the stated $B_T$ property. Their images contain $B_P$ and project onto the torus lattice. Every integer is a difference of two sums of four squares, so these maps realize all of $S$, including zero. Take these maps for $\mathcal F$.

## 4. Finitely many projections suffice

Map $\Lambda$ diagonally by all the maps in $\mathcal F$, and write $H$ for the image in $\prod_{f\in\mathcal F}\Gamma$. There is a diagonal copy of $B_P$. Let $U$ be generated by the images of the eight $B_Y$ subgroups, the new generators and the diagonal $C$. It is a subgroup of a product of copies of $B_T$, hence torsion-free and nilpotent of class at most two. Its number of generators is bounded by a fixed $k$ by the universal system. It commutes with the diagonal $B_P$, and
$$
H=B_P U,\qquad B_P\cap U=C
$$
in diagonal notation, since $B_P\cap B_T=C$ in each factor. In particular $H$ is finitely presented. Indeed $U$ is finitely generated nilpotent, hence polycyclic and finitely presented, and $H$ is a quotient of $B_P\times U$ by the finitely generated central antidiagonal copy of $C$.

The Hirsch length of $U$ is at most $r=k+\binom k2$ by its abelianization and the generating commutators for its derived group. Starting with $U$, whenever the kernel of projection on the coordinates so far chosen is nontrivial, choose another coordinate detecting some nonidentity element in it. Its image there is infinite by torsion-freeness, so additivity of Hirsch length strictly decreases the kernel length. After at most $r$ choices the remaining kernel is trivial, since a torsion-free polycyclic group of length zero is trivial. At least one projection is used since $C$ is nontrivial. This projection to a finite product is injective on all of $H$. Indeed if $bu$ projects to the identity then $b$ lies in $B_P\cap B_T=C$ by any selected coordinate, and $bu$ already belongs to $U$. Repeat coordinates to reach exactly $r$. Every projection is onto by construction. Block diagonal representations now give a single matrix size $D$.

## 5. Realizing the quotient without changing degrees

Use the connected sum of the eight signed copies of $M$ and a copy of $S^1\times S^{12}$ for each additional generator. Its fundamental group maps onto $H$. Since both groups are finitely presented the kernel is finitely normally generated. Perform surgery on disjoint embedded circles representing these normal generators, with trivial oriented normal bundles. The resulting $X$ has fundamental group $H$ by van Kampen. The classifying map to $BH$ extends over the surgery traces, so its fundamental class image is the image of $\xi$ under $\Lambda\to H$, by the pinch formula and the zero contributions from the circle summands.

Every map to $N$ is classified up to homotopy by a homomorphism $H\to\Gamma$ up to conjugacy. Precomposition with the quotient from $\Lambda$ gives exactly its degree by the class calculation, hence a value in $S$, and surjectivity for nonzero degree. Conversely **all** original coordinates indexed by $\mathcal F$ factor through $H$, including those omitted from the finite embedding. They therefore give the required surjections of every degree in $S$. The word problems are decidable by multiplying matrices of a fixed generating set. The argument is existential and makes no assertion of a uniform algorithm for selecting the finite coordinates from an index of $S$.
