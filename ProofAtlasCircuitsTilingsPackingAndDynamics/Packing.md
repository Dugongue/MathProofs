# Tammes separation and the moduli of optimal packings

Consider the [Tammes problem](https://arxiv.org/abs/1604.02776), number 473 in [ProofAtlas, edition 36, correction 12](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). Put
$$
 s_N=\max_{x_1,\ldots,x_N\in S^2}\min_{i<j}\|x_i-x_j\|^2 .
$$
The optimal angle is $\arccos(1-s_N/2)$. A contact at squared separation $s$ is a pair at squared distance exactly $s$. All other pairs must have squared distance strictly greater than $s$.

Prior [exponential-size formulas](../GeometricEstimates/Proof.md) already determine $s_N$ and one optimizer in $2^{O(N)}$ bit operations. A [contact-graph approach](../AtlasConstraints/Tammes.md) gives a small degree bound on a joint witness. Mere algebraicity follows from quantifier elimination. The question pursued here is how much of the **whole family** of optimal packings can be retained at exponential cost.

## Theorem

Identify packings up to rotations in $\mathrm{SO}(3)$ and permutations. For each unlabelled simple graph $G$ on $N$ vertices with at least one edge, let $X_G(s)$ be the space of such packings with separation at least $\sqrt{s}$ and contact graph isomorphic to $G$. Use the quotient topology. Write $b_c$ for the sum of the dimensions of rational compactly supported cohomology and $\chi_c$ for its alternating sum.

There is an absolute $C$ with the following properties.

1. The finite real-root formula in Section 2 gives $s_N$ for all $N\ge2$. For the optimal separation one can list **all** occurring contact graphs, give algebraic coordinates of a realization for each, decide whether each $X_G(s_N)$ is finite or has cardinality continuum, and determine its $\chi_c$. One can list all isolated classes, even when there is a continuum, and hence every optimal class if there are only finitely many.
2. For $N\ge3$ and $1/N\le s\le\min(3,16/N)$ one has
   $$
   \sum_{G} b_c(X_G(s))\le C^N .
   $$
   In particular the total number of isolated optimal classes is at most exponential.
3. The interval just specified has a partition into at most $C^N$ points and open intervals with real algebraic endpoints on each of which the entire list of occurring graphs, the finite versus continuum answers, and the Euler characteristics are constant. This includes the cardinalities of all finite spaces.
4. The root formula, lists at the optimum, and the partition with the indicated data have deterministic bit cost at most $C^N$, increasing $C$ as necessary. The coordinate fields for the representatives can each be taken of degree at most $C^N$ over $\mathbb Q$.

The conclusions concern exact algebraic determination and invariants of the moduli spaces. They give no simple expression for the answer as a function of $N$, classification of all positive-dimensional spaces up to homeomorphism, or numerical claim for a new individual size. For related graph enumeration see [Musin and Tarasov](https://arxiv.org/abs/1312.5450). Isolation here concerns actual nearby configurations, which avoids any assumption that infinitesimal rigidity is necessary. See [Cohn, Jiao, Kumar and Torquato](https://arxiv.org/abs/1102.5060) and [Rigidity and Infinitesimal Rigidity of Spherical Codes](https://arxiv.org/abs/2612.21204).

## 1. Linear-size constraints with unique cell assignments

For $N=2$ the answer is $s_2=4$ with one antipodal class. This is the separate base case for the root formula and all lists. Take $N\ge3$. A spherical cap of chord radius $r\le2$ has area $\pi r^2$. Greedily avoiding fewer than $N$ caps of radius $2/\sqrt N$ gives $s_N\ge 4/N$. Disjoint open caps of radius $\sqrt{s_N}/2$ give $s_N\le16/N$. Nonnegativity of the squared norm of the sum of the points gives $s_N\le 2N/(N-1)\le3$. Denote the interval in part 3 by $I_N$.

Divide each face of the boundary of $[-1,1]^3$ into squares of side $h=1/\lceil 2\sqrt N\rceil$. Take the disjoint relative interiors of all squares, edges and vertices of the common subdivision, using shared faces just once. The radial map sends this to a partition of the sphere with $O(N)$ cells. It is nonexpanding in Euclidean distance on the cube boundary, since
$$
 \|u-v\|^2=(\|u\|-\|v\|)^2+
 \|u\|\|v\|\,\|\widehat u-\widehat v\|^2 .
$$
The inverse $x\mapsto x/\|x\|_\infty$ has Lipschitz constant at most $2\sqrt3$ in the maximum norm, by subtracting the two quotients and using $\|x\|_\infty\ge 1/\sqrt3$. Each cell closure therefore has spherical chord diameter at most $\sqrt2 h<1/\sqrt N$.

Make cells neighbors when their closed cube preimages have maximum-norm distance at most $48h$. The number of neighbors per cell is absolutely bounded by counting grid cells in a box of side $O(h)$ on the six faces. Any pair of points at squared chord distance at most $16/N$ must occupy the same or neighboring cells, since $8\sqrt3/\sqrt N<48h$. Thus at the scales in $I_N$ every packing occupies distinct cells and **only neighboring cells need pair tests**.

Take each subset of $N$ occupied cells, ordered by a fixed ordering of the grid. This costs $2^{O(N)}$ choices without a factor $N!$. Each point is specified by the unit equation and a bounded number of linear signs. Indeed, in a face with fixed cube coordinate $\pm1$, impose positivity of the corresponding signed spherical coordinate and impose the two other coordinate ratios by linear tests after multiplying by that positive coordinate. A lower-dimensional cell uses equalities at its fixed coordinates. Coefficients have $O(\log N)$ bits.

Assign to each occupied neighbor pair either equality or strict inequality for its squared distance compared with $s$. Thus there are still at most $2^{O(N)}$ systems, each with $O(N)$ variables and constant-degree tests. Each defines a space of **unordered** configurations in fixed ambient coordinates, represented uniquely in cell order. Its contact graph is already known. All such graphs have bounded degree. They can be grouped up to isomorphism in exponential time even by a direct search. For connected graphs choose the image of a starting vertex, then at each matched vertex try all permutations of its bounded neighbor list, rejecting inconsistencies. For disconnected graphs compare connected component types with multiplicity.

For each graph with an edge, also mark an ordered contact by its occupied cells and impose
$$
 x_{\rm first}=(0,0,1),\qquad
 (x_{\rm second})_2=0,\qquad (x_{\rm second})_1>0.
$$
Every ordered contact has a unique such frame under rotations since $0<s<4$. The resulting space $Y_G(s)$ is the space with an ordered contact marked, modulo rotations and permutations. The map to $X_G(s)$ forgetting the mark has nonempty finite fibers. All quotients under consideration are semialgebraic. For instance the Gram entries and oriented triple determinants separate labelled rotation orbits, since equality of the Gram matrices gives an isometry of spans and the determinants fix its orientation in full rank. These invariants give the quotient topology first on the compact labelled ambient space and then on invariant locally closed subsets. Quotienting further by a finite group can be done with finitely many invariant polynomials separating its orbits, for example the coefficients of the product of the linear factors recording the orbit under an indeterminate linear form. This observation is for topology only. The formulas below use the sparse cells.

## 2. Trace signs and an explicit root formula

Here is a common sign test for the systems in this note. In the geometric systems, write each strict condition as $q>0$ and impose $q=u^2$, $uv=1$ with fresh variables. Keep existing polynomial equalities. For weak inequalities one can use just $q=u^2$. Write $F$ for the sum of squares of all residuals. It has $m=O(N)$ variables $y$, bounded degree, and a constant number of scalar parameters. We use degree at most six for $F$, allowing cubic equations later. Put
$$
 \Psi=\sum_{i=1}^m(y_i^8-8y_i+8),\qquad
 P=F+\epsilon\Psi .
$$
Each summand of $\Psi$ is at least one on the real line. For a fixed choice of parameters, solvability is equivalent to
$$
 \text{for all sufficiently large }R,\quad
 \text{for all sufficiently small }\epsilon>0,\quad
 \exists y\in\mathbb R^m\ \text{with }\nabla P(y)=0,\quad H(y)=\epsilon R-P(y)>0 .
 \tag{1}
$$
If $F$ has a zero, minimize the coercive $P$ globally and take $R$ greater than $\Psi$ at that zero. Conversely at fixed $R$ the points with $H>0$ satisfy $\Psi<R$ and $F<\epsilon R$. Compactness gives a zero as $\epsilon$ decreases. The order of the two tests matters.

For $\epsilon\ne0$ the quotient by the derivatives of $P$ has the basis of monomials with each exponent at most six. In graded order the leading terms after division by $8\epsilon$ are the pairwise coprime $y_i^7$, so the derivatives are a Gröbner basis. Set $B=7^m$ and let $M_f$ denote multiplication by $f$ in this algebra. The trace pairing
$$
 T(f)_{a,b}=\operatorname{Tr}(M_{abf})
$$
on basis monomials has signature equal to the sum of the signs of $f$ over the distinct real critical points. To see this, decompose the finite real algebra into local factors. The trace on each is the residue trace multiplied by its positive length, by filtering by powers of the maximal ideal. At a real residue the pairing factors through the sign form on a line, and a complex residue contributes a form of signature zero. Thus the count in (1) is
$$
 \frac{\operatorname{sig}T(H)+\operatorname{sig}T(H^2)}{2}.
$$
The signature of any such real symmetric matrix is determined by the coefficient signs of its characteristic polynomial and of its reflection in zero. Subtract the second count of sign changes from the first, ignoring zero coefficients. Descartes' bound is exact because all roots are real. After removing a power of the variable, the two counts together are at most the degree by considering each gap between consecutive nonzero coefficients.

Clear positive denominator powers and take signs at $\epsilon\to0^+$ by the first nonzero coefficient, then at $R\to+\infty$ by the leading coefficient. For parameters still free, retain all coefficient polynomials in order to handle every specialization, including degree drops. These rules convert (1) into sign tests in the original parameters. They require no limiting numerical operation.

Use the unmarked systems in Section 1, now including the empty graph. Let $D(s)$ be one if any passes (1), zero otherwise. Combine every nonconstant univariate sign polynomial from this test and linear factors for the endpoints of $I_N$ by multiplication. List the distinct real roots in the interval as $a_1<\cdots<a_l$. In each gap take any rational sample $b_i$. Then
$$
 \boxed{\displaystyle
 s_N=a_1+\sum_{i=1}^{l-1}D(b_i)(a_{i+1}-a_i).}
$$
Indeed $D$ indicates feasibility of separation at least $\sqrt s$, and this is precisely the initial interval ending at $s_N$ by compactness and monotonicity. All signs are constant in each gap. This also covers an optimum at the upper endpoint.

For each marked cell system, existence is decided in the same way. Infinitude is equivalent to existence for all sufficiently small $\eta>0$ of two distinct tuples of point coordinates in that same system with squared distance less than $\eta$. The tuples are bounded, so an infinite set contains arbitrarily close distinct pairs. Use (1) on the two copies, then take eventual signs at $\eta\to0^+$. Auxiliary variables play no role in the distance. By semialgebraic cell decomposition an infinite system has continuum cardinality. The finitely many marked systems and the finite-to-one forgetful map now decide the finite versus continuum assertion.

## 3. Witnesses and every isolated optimum

At an algebraic $s$ the tests can be supplemented by a simultaneous coordinate formula. For any nonempty system of Section 2 it supplies a true sample and every isolated solution of $F=0$. The insistence on joint coordinates avoids combining projections belonging to different configurations.

Let $c=(c_i)$ be indeterminates. Form
$$
 D_0(z,c)=\operatorname{in}_\epsilon \det\left(zI-\sum_i c_i M_{y_i}\right)
$$
where the initial coefficient uses the lowest power of $\epsilon$ in the whole Laurent polynomial. For a sequence $\epsilon\to0^+$ the determinant before taking this coefficient is a product of $B$ linear factors $z-c\cdot y$, one for each complex critical point repeated with its local length. This follows again by the local filtration.

Pass to a subsequence along which the coefficient vector of every linear factor, divided by its Euclidean length, has a limit. Their product is a nonzero polynomial, proportional to $D_0$, because the initial coefficient determines the projective limit of the original polynomial. Thus, up to a nonzero scalar, $D_0$ is a product of factors $z-c\cdot\xi$ for bounded limiting points and factors $c\cdot v$ with $v\ne0$ for points escaping to infinity.

Some bounded real limit solves $F=0$, by taking global minima of $P$ as in (1). Moreover every isolated real zero of $F$ occurs among the bounded limits. There are finitely many such isolated points by semialgebraicity. Around each choose disjoint closed balls with no other zero. On each boundary $F$ has positive minimum. Minimizing $P$ over the ball gives interior critical points for small $\epsilon$, converging to the center. All these choices can be included in the subsequence above.

Choose $c_i=t^{i-1}$ for positive integer $t$, maximizing first the degree in $z$ of the specialization of $D_0$, then the number of distinct complex roots. It suffices to use the first
$$
 1+(m-1)\left(B+\binom{B}{2}\right)
$$
integers. Indeed killing a divergent factor or failing to separate two different bounded limits each excludes at most $m-1$ choices. A zero polynomial specialization is discarded. Over $\mathbb Q(s)$ the distinct-root count is the degree minus the degree of the gcd with the derivative, obtainable by subresultants. For each real root $a$ of multiplicity $r$ recover
$$
 \xi_i=-\frac{(\partial_{c_i}\partial_z^{r-1}D_0)(a,c)}
                   {(\partial_z^rD_0)(a,c)} .
$$
This follows by differentiating the repeated factor in the product. Conjugate distinct limits cannot have the same real projection. Keep only true real solutions by substitution. In calculating the initial coefficient without expanding in $m$ parameters, first find the **smallest** Laurent order among the indicated specializations. It is the generic order by the good choice just proved. Use this order throughout, also to extract the partial derivatives by varying one $c_i$ at a time.

The lift of strict signs to $(u,v)$ has only finitely many choices over each point. In particular every isolated point of a marked cell system lifts to isolated zeros. An isolated point of $X_G(s)$ has only finitely many marked representatives, each isolated in its own system. Consequently the formula supplies candidates for every isolated class, also when other classes are nonisolated.

There is an exact filter for isolation. Fix a candidate in the ordered contact frame. In a sufficiently small neighborhood of its labelled point tuple, every original noncontact remains strict. To test isolation in $X_G(s)$ require the original contact equations and the unit equations in this frame, then ask by (1) for another point tuple at positive squared distance less than $\eta$, for all sufficiently small $\eta>0$. Near the candidate the same number of contacts forces every original contact to persist. This is equivalent to testing isolation modulo rotations and permutations. Indeed convergent unlabelled classes can be aligned and labelled to converge to the candidate by compactness of the rotation group and finiteness of permutations. The continuous adjustment to the unique chosen contact frame preserves convergence. Conversely any single class has only finitely many labelled representatives in that frame.

For isolation among **all** optimal packings, allow the original contacts to become weak distance inequalities and retain the chosen root contact as an equality. Repeat for every ordered original contact in its frame. Any convergent sequence of distinct optimal classes has a subsequence retaining at least one fixed contact after alignment, since all optima have a contact and original noncontacts have strict slack. Thus the test detects nonisolation in the whole optimum space as well. Each test still needs only $O(N)$ constraints. Duplicates can be removed by aligning ordered contacts and comparing the resulting unordered finite sets, using no enumeration of permutations.

## 4. Topology of the contact strata

For one marked system $S$ in the sphere coordinates write the equations as $p=0$ and its $l$ strict inequalities as $q_j>0$. Use the compact real algebraic space
$$
 A=\{p=0,\ q_j=u_j^2\ (1\le j\le l)\},\qquad
 A_J=A\cap\{u_j=0:\ j\in J\}.
$$
Here $A_\varnothing=A$. Compactness follows from the unit equations and the slack equations. Outside the union of the $A_{\{j\}}$ this is a disjoint union of $2^l$ copies of $S$, using the signs of the $u_j$. The exact sequence with compact supports and Mayer–Vietoris give
$$
 2^l b_c(S)\le\sum_{J\subseteq[l]} b_c(A_J),\qquad
 2^l\chi_c(S)=\sum_{J\subseteq[l]}(-1)^{|J|}\chi(A_J).
 \tag{2}
$$
Each $A_J$ is given by a single sum of squares of bounded degree in $O(N)$ variables. [Milnor's bound on Betti numbers of real varieties](https://www.math.uchicago.edu/~shmuel/QuantCourse%20/Milnor%2C%20betti%20numbers%20of%20real%20varieties.pdf#page=1) gives $b_c(A_J)\le C_0^N$.

For fixed $G$ the marked cell systems form a locally closed partition of $Y_G(s)$. In taking limits inside this space distinct points stay in distinct cells, since even the closed cell diameters are strictly smaller than the required separation. More precisely, points in any limiting configuration are still distinct, and any change of a point's cell from its assigned relative interior must go to a proper face of the original closed cell. No original contact disappears, and the fixed edge count precludes new contacts. Thus the filtration by the sum of the occupied cell dimensions has closed sublevels relative to $Y_G(s)$, and each layer is a finite disjoint union of systems open and closed in that layer. The exact sequence with compact supports gives
$$
 \sum_G b_c(Y_G(s))\le \sum_S b_c(S)\le C_1^N .
$$

For clarity about the quotient step, label one abstract copy of $G$ and let $Z$ be its labelled realizations modulo rotations. Write $A_G=\operatorname{Aut}(G)$. Then $X_G=Z/A_G$, and $Y_G$ is the disjoint union of $Z/(A_G)_e$ over representatives of the $A_G$-orbits of ordered edges $e$. All these descriptions respect the topology because the labelled contact types are relatively open and closed in the locus with fixed edge count.

For a finite group $A$ acting on $Z$ we use $H_c^*(Z/A;\mathbb Q)=H_c^*(Z;\mathbb Q)^A$. Indeed the quotient map is proper with finite fibers. Higher direct images of the constant rational sheaf vanish by proper base change, and the invariants in the direct image form the constant sheaf on the quotient. Averaging splits off these invariants and commutes with compactly supported cohomology. Here the spaces are locally compact semialgebraic sets, so sheaf and ordinary compactly supported cohomology agree. No freeness assumption is required. Taking any ordered edge now gives $b_c(X_G)\le b_c(Y_G)$, proving part 2. The spaces are locally compact because at fixed separation exactly $e$ contacts is the difference of two closed conditions, and graph types there are relatively open and closed.

## 5. Euler characteristics without generic symmetry assumptions

We give a sign formula for the ordinary Euler characteristic of every compact $A_J$ in (2). This also applies if we adjoin rotation matrices, fixed by orthogonality equations and determinant one, and any bounded-degree conditions of degree at most three used below.

Let $F$ be the sum of squares for $A_J$. For this Euler test use the smaller perturbation $P=F+\epsilon^2\Psi$. The sublevel $F\le1$ is compact because the sphere equations bound all points, the orthogonality equations bound rotation entries when present, and the residuals $q_j-u_j^2$ then bound the slack coordinates. For small $\epsilon>0$ the sublevel $F\le\epsilon$ retracts onto $F=0$ by semialgebraic triangulation of a function on a compact set. In a triangulation with the zero fiber a subcomplex, one can choose the level below all positive vertex levels and renormalize the barycentric coordinates on the zero vertices. If the zero set is empty the small sublevels are empty.

The sublevels $P\le\epsilon$ have the same Euler characteristic. Here are the regularity details. Near level zero on $F>0$, the gradient norm divided by $F$ tends uniformly to infinity. Otherwise semialgebraic curve selection gives an arc in the compact sublevel with $F\to0$ and $\|\nabla F\|\le C F$. Parametrize by $r=F$ on a monotone tail. Its length is finite by coordinatewise semialgebraic monotonicity, while $1\le Cr\|y'(r)\|$ forces infinite length. For $0\le t\le1$, points on $F+t\epsilon^2\Psi=\epsilon$ have $\epsilon/2\le F\le\epsilon$ for small $\epsilon$, since $\Psi$ is positive and bounded on $F\le1$. The gradients do not vanish along the moving boundary since the gradient of the added term is $O(\epsilon^2)$. Integrating the normal velocity on a compact collar identifies the sublevels along the interpolation.

For this choice of $P$, the critical points are Morse for all sufficiently small positive $\epsilon$. Multiplication by the Hessian determinant has a Laurent polynomial determinant in the gradient quotient. It is nonzero for large $\epsilon$ since after division by $\epsilon^2$ the gradient equations limit to $8(y_i^7-1)=0$ with $7^m$ simple complex solutions, all persisting by the implicit function theorem and accounting for the full quotient dimension. Hence it stays nonzero near zero except at zero itself. Morse theory for the proper function $P$ now gives
$$
 \chi(A_J)=
 \frac{\operatorname{sig}T(W)+\operatorname{sig}T(W(\epsilon-P))}{2},
 \qquad W=\det\nabla^2P .
 \tag{3}
$$
These signatures use the gradient quotient for this $P$. There is no critical point at level $\epsilon$. The right side sums the signs of $W$ below that level, each sign equal to $(-1)^{\text{Morse index}}$.

It remains to count unmarked classes with the correct weights. Let $e_G$ be the number of edges, and let $U_G$ consist of pairs of a marked configuration in its canonical frame and a rotation preserving its **underlying unmarked point set**. For any unmarked class with rotational symmetry group of size $a$, that group acts freely on ordered contacts because two nonparallel vectors determine a rotation. The fiber of $Y_G$ over the class has $2e_G/a$ elements. Each yields exactly $a$ points of $U_G$. The composite $U_G\to X_G$ is semialgebraic with constant finite fiber $2e_G$, whence
$$
 \chi_c(X_G)=\chi_c(U_G)/(2e_G).
$$
This follows by finite semialgebraic trivialization over a partition of the base and additivity of $\chi_c$.

There is no factorial cost to building $U_G$. Partition the nine entries of a rotation in $[-1,1]^9$ by the same disjoint grid convention with mesh $h$. There are polynomially many rotation cells. For fixed source and rotation cells all possible rotated points lie in a box of diameter $O(h)$, by the coordinate formula for matrix multiplication and the diameter bound in Section 1. Their cube preimages therefore meet only constantly many grid cells. A candidate list can be obtained by interval bounds on each coordinate of the product, discarding target cells with disjoint bounding boxes. To keep the size bound, use bounding boxes of the radial image of each target cell from the formula $u/\|u\|_2$ on a cube face, with width $O(h)$ since $\|u\|_2\ge1$. All retained targets then have representatives within $O(h)$ of each other, so the inverse Lipschitz bound again bounds their number. The interval bounds use only rational operations and square roots.

Try all assignments of these bounded destination lists, keeping only bijections of the occupied cells. Add the equations $R x_i=x_{\pi(i)}$ and the rotation and grid conditions. Every actual pair has just one assignment because the cells are disjoint. Summing (2) and (3) for these disjoint systems computes $\chi_c(U_G)$, including configurations with exceptional symmetry.

## 6. Uniform size and scope

There are $2^{O(N)}$ systems in total, including all subsets in (2), both marks and all allowed rotation assignments. Each system has $m=O(N)$ scalar variables, $O(N)$ polynomial conditions of bounded degree, and coefficients of $O(\log(N+1))$ bits before specializing any algebraic data. Only a fixed number of scalar parameters occur in a sign test, including $s$ and the ordered auxiliary parameters.

The gradient reductions start from monomials of total degree $O(m)$, including for the Hessian determinant of degree at most $6m$. Each substitution strictly lowers total degree. Store normal forms by increasing degree, using only $\binom{O(m)+m}{m}=2^{O(m)}$ monomials. A single reduction step is a sum of polynomially many lower-degree entries multiplied by bounded-degree scalar polynomials and divided by a fixed constant times $\epsilon$ or $\epsilon^2$. Over $O(m)$ steps the Laurent orders and parameter degrees are $O(m)$ and coefficient bit lengths stay at most exponential. For the Hessian one can use a division-free characteristic polynomial algorithm over the polynomial ring, or Newton trace identities with exact scalar divisions, retaining the homogeneous degree bounds. This avoids expanding a factorial list of permutations.

All subsequent determinants have exponential order and a fixed number of indeterminates. After clearing common denominators, the degree and coefficient bit lengths of their entries and outputs remain $2^{O(N)}$. Indeed a determinant of order $D$ with polynomial entries of degree $d$ and coefficient bit length $b$ in a fixed number of indeterminates has degree at most $Dd$ and coefficient bit length $O(D(b+\log(D+1)+\log(d+1)))$. Integer grid evaluation, exact elimination and interpolation suffice in polynomial time in these bounds and the order. The indeterminates $c_i$ of Section 3 need never occur simultaneously in the expanded polynomial. The test specializations and one-variable variations there keep the number fixed.

Consequently all coefficient signs required by Sections 2 and 5 are controlled by a list of univariate integer polynomials in $s$ of total degree and coefficient bit length $2^{O(N)}$. Form their product after dropping identically zero and constant factors, and include the interval endpoints. The real roots and the gaps give the partition in part 3. Specialize separately at roots, always handling identically vanishing coefficients by the original sign rules. On every gap all the answers are constant. Repetition of the tests across this partition preserves the exponential bound.

At $s_N$ each representative or isolated point from Section 3 uses a single additional real root of degree at most $7^m$ over $\mathbb Q(s_N)$ and rational operations. Aligning frames for comparisons may use $\sqrt{1-(1-s_N/2)^2}$. In isolation tests and pairwise comparisons the algebraic coordinate data therefore lie in extensions of bounded tower length, with total degrees and coefficient bit lengths $2^{O(N)}$. Rational field operations can use reduced power bases with common denominators, keeping polynomial bit bounds in the expanded determinant and univariate data. Clear a common denominator across the $O(N)$ coordinates of a candidate at once. For subsequent determinants one may lift the field generator to an indeterminate, interpolate before reduction and then reduce modulo its minimal polynomial. Concretely one can use polynomial-time LLL factorization over $\mathbb Q$ to select the minimal factor of the input real root, use successive norm resultants for further real roots and rational isolating intervals to select the desired embeddings. A fixed number of composita can be represented by separating linear combinations of algebraic generators, using the same derivative recovery as in Section 3 on the product of their conjugate lists. Degrees multiply only a fixed number of times. Polynomial multiplication, subresultants, root isolation and sign comparisons cost polynomial time in the expanded degree and bit size. See [Sagraloff](https://arxiv.org/abs/1011.0344) and [Strzeboński and Tsigaridas](https://arxiv.org/abs/1101.4369). The cost bounds also apply when the list of isolated classes is empty.

These arguments prove the theorem. The underlying real algebraic tools include semialgebraic triangulation, curve selection, trivialization and sign determination, as in [Basu's survey](https://arxiv.org/abs/1409.1534) and Basu, Pollack and Roy, *Algorithms in Real Algebraic Geometry*. The bit estimates are mathematical bounds. No experimental search for a packing enters them.

The main distinction for the ranked question is between obtaining an exact algebraic answer uniformly in $N$, which also follows in weaker forms from prior methods, and understanding which geometric structures optimize at particular or infinitely many sizes. The finite root formula supplies the former. The additional contact, topology and isolation results describe more of the latter without predicting a recurring family of optimal arrangements.
