# Generic exact counts and compact analytic families

All functions on the sphere are real and smooth. Write $\Delta=\operatorname{div}\nabla$ for the unit round Laplacian and use normalized area. Realizations are exponents solving $1-\Delta u=K e^{2u}$ on the given sphere. A realization is regular if the equation
$$
 -\Delta h-2K e^{2u}h=0
$$
has trivial kernel. A target is regular if all its realizations are regular, including the case of an empty fiber. We count individual exponents, with no identifications by symmetries.

**Theorem 1.** Among strictly positive smooth functions, those satisfying
$$
 \gamma(K)=\min_{x\in S^2}\big(|\nabla K(x)|+|\Delta K(x)|\big)>0
$$
and regularity form an open dense set in the smooth topology. On this set the number of realizations is finite, locally constant even for sufficiently small smooth perturbations measured in $C^3$, and admits the finite real algebraic counting certificates of [Counting](Counting.md). Perturbations establishing density can be chosen to be spherical polynomials.

**Theorem 2.** Let the parameter set $D\subset\mathbb R^d$ be compact semianalytic. Suppose $\lambda\mapsto K_\lambda$ is continuous from $D$ into smooth functions in the smooth topology and extends near $D$ to a real analytic map into $C^0(S^2)$. Assume every $K_\lambda$ is strictly positive with $\gamma(K_\lambda)>0$. The following hold without regularity assumptions on the fibers.

* The solution family admits a compact semianalytic model in a fixed finite-dimensional space, preserving the parameter and the topology of the exponents.
* The solvable parameters, the parameters admitting a singular solution and the parameters with any specified exact finite number of solutions are globally subanalytic. So is the set of parameters with infinitely many solutions.
* Only finitely many homeomorphism types of solution spaces occur on $D$. In particular the finite numbers of realizations are uniformly bounded.

The second theorem also holds for bounded families in the following sense. One may drop positivity and the condition on $\gamma$ if one counts only solutions with $\|(1-\Delta)u\|_2\le B$ for a fixed $B>0$. A uniform bound for all solutions therefore suffices in place of the two assumptions. These statements concern variation within a family. They give no uniform cutoff at which a polynomial counting certificate must succeed at a particular parameter.

## 1. Compactness and regularity

Use the Hilbert space $X=L^2(S^2)$, $R=(1-\Delta)^{-1}$ and the coordinates $y=(1-\Delta)u$. Put
$$
 T_K(y)=Ry-1+K e^{2Ry},\qquad F_K(y)=y-T_K(y).
$$
As in [Counting, Section 1](Counting.md), $R$ maps $X$ compactly into continuous functions with norm at most 2. Thus $F_K$ is real analytic jointly in $y$ and $K\in C^0$ by the uniformly convergent exponential series on bounded sets. Its derivative in $y$ is the identity minus a compact operator, Fredholm of index zero. The derivative is invertible exactly at regular realizations by substituting $h=R\,\delta y$ and using elliptic regularity.

If $K_j\to K$ uniformly and $F_{K_j}(y_j)=0$ with $\|y_j\|_2\le B$, pass to a subsequence on which $Ry_j$ converges uniformly. Then $y_j=T_{K_j}(y_j)$ converges strongly to a zero of $F_K$. For smooth convergence of $K_j$ the exponents converge smoothly along this subsequence by elliptic estimates and bootstrapping.

For positive $K$ with $\gamma(K)>0$, all solutions lie strictly inside one such ball, uniformly in a small $C^3$ neighborhood. Indeed the positive lower bounds on $K$ and $\gamma$ persist. The upper bounds on $K$, $|\nabla\log K|$ and the Taylor constants in [Balance, Section 6](Balance.md) can be fixed throughout this neighborhood by the common $C^3$ bound. Sections 2–7 there give a uniform density bound. [Counting, Section 4](Counting.md) converts it into the required bound on $\|y\|_2$. A compact parameter set as in Theorem 2 therefore has a single common ball by a finite cover.

At a regular target under this uniform bound the solution set is compact and discrete, hence finite. Each solution extends to a unique nearby analytic branch in $y$ for data varying in $C^0$, by the implicit function theorem. Regularity persists on the branches. For targets sufficiently close in $C^3$ there are no additional solutions, since any contrary sequence would have a subsequence tending to an original solution in one of its uniqueness neighborhoods. This gives the claimed openness, count stability and the hypotheses of the certificate in [Counting, Section 2](Counting.md).

## 2. Density with polynomial perturbations

First add a small linear function $a\cdot x$. Vanishing of both the gradient and the Laplacian of the perturbed function at $x$ requires
$$
 a=-\nabla K(x)+\tfrac12\Delta K(x)x.
$$
The image of this smooth map from the sphere into $\mathbb R^3$ has measure zero by Sard's theorem. Arbitrarily small perturbations therefore give $\gamma>0$ while preserving positivity.

Now fix such a target $K$ and the local uniform bound of Section 1. At each zero $y$ the derivative in the target direction $q$ is $-q e^{2Ry}$. As $q$ ranges through all spherical polynomials these vectors span a dense subspace of $X$, since the multiplier is bounded away from zero. Their images therefore fill the finite-dimensional cokernel of $D_y F_K$. Some finite harmonic space $V_n$ through degree $n$ suffices at that zero.

Surjectivity of the joint derivative on $V_n\times X$ persists locally since a surjection of Hilbert spaces has a bounded right inverse. Cover the compact zero set by finitely many such neighborhoods and take the largest cutoff. For sufficiently small $q$ in this fixed space, the joint derivative is onto at every zero of
$$
 (q,y)\longmapsto F_{K+q}(y).
$$
Indeed the local uniform bound and subsequential compactness of Section 1 exclude any sequence of missed zeros as $q\to0$. If the original zero set is empty the openness argument already suffices.

Restrict to this small open ball of perturbations. Its joint zero set is a smooth finite-dimensional manifold of dimension $\dim V_n$, since the surjective derivative has Fredholm index $\dim V_n$. A value $q$ is regular for projection of this manifold to $V_n$ precisely when all solutions above it are regular. The differential has equal source and target dimensions and its kernel consists of variations $(0,\delta y)$ with $D_y F_{K+q}\,\delta y=0$. Sard's theorem in finite dimensions gives regular parameters arbitrarily close to zero. All smooth seminorms tend to zero with $q$ in this fixed space. This proves Theorem 1.

## 3. A common semianalytic model

Consider the parameter set in Theorem 2, using a common bound $B$ or the specified truncation. The set of pairs
$$
 \mathcal Y=\{(\lambda,y)\in D\times X : \ F_{K_\lambda}(y)=0,\ \|y\|_2\le B\}
$$
is compact by Section 1. Its coordinates in exponents $u=Ry$ have the same topology, including for the smooth topology of the exponents, by the convergence argument there.

Take $L$ bounding the supremum norms of $K_\lambda$ on a neighborhood of $D$ in the analytic extension. Let $P$ project onto $V_n$ and $Q=I-P$, now choosing $n$ so large that
$$
 \|D_y T_{K_\lambda}(y) Q\|\le
 \frac{1+2L e^{4(B+1)}}{n+1}<1/2
 \qquad (\|y\|_2<B+1).
$$
This follows from $\|RQ\|_{2\to\infty}\le1/(n+1)$ as in [Counting](Counting.md). For fixed $\lambda,z$ with $z\in V_n$, the equation $h=QT_{K_\lambda}(z+h)$ has at most one solution $h\in QX$ in $\|z+h\|_2<B+1$, by the derivative bound along segments. Thus
$$
 (\lambda,y)\longmapsto(\lambda,Py)
$$
is a homeomorphism of $\mathcal Y$ onto its compact image $Z$.

Near each point of $Z$ the high equation determines $h=h(\lambda,z)$ real analytically on an open neighborhood in $\mathbb R^d\times V_n$, by the implicit function theorem and the bound on the high derivative. Shrink the neighborhood to retain $\|z+h\|_2<B+1$. By uniqueness, $Z$ is given there by
$$
 \lambda\in D,\qquad
 G(\lambda,z)=P F_{K_\lambda}(z+h(\lambda,z))=0,\qquad
 \|z+h(\lambda,z)\|_2^2\le B^2 .
$$
The finite equations and inequality are analytic, including the norm squared since it is a continuous quadratic form. This proves semianalyticity, including points on the norm boundary. The singular locus of the curvature equation in this model is given by the additional analytic equation $\det D_zG=0$. Indeed the high derivative in $h$ is invertible, so solving the linearized high equation identifies the kernel of the full derivative at fixed parameter with that of $D_zG$.

## 4. Variation of the fibers

The model and its singular locus are compact semianalytic sets, so both are definable in the real field with restricted analytic functions. To see this, take finitely many closed boxes covering the sets, small enough that each local analytic description extends past its box. Rescale each box to a unit cube. The resulting bounded descriptions use only restricted analytic functions and Boolean operations.

We use the classical o-minimality and global subanalyticity theorem for this structure $\mathbb R_{\rm an}$, as developed by Denef and van den Dries in *p-adic and real subanalytic sets*. In particular definable sets are globally subanalytic and projection preserves definability. Projecting the model and its singular locus gives the assertions about solvability and singular solutions.

Apply [Hardt's theorem for definable families, Coste, Theorem 5.22](https://perso.univ-rennes1.fr/michel.coste/polyens/OMIN.pdf#page=63) to the projection onto the parameter coordinates. This gives a finite definable partition into pieces over which the model is topologically trivial as a family. Include the empty fibers on the complement of its projection. Each piece has a single fiber homeomorphism type, so there are only finitely many finite cardinalities. The sets for each exact count, and for infinite fibers, are unions of pieces. The homeomorphism of Section 3 transfers these conclusions to the original exponents. This proves Theorem 2.
