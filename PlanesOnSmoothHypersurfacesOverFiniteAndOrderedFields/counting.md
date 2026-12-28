# Local points, cubic isomorphism loci and the size of companion sets

Two questions involve quite different witnesses. One asks for a rational parameter at which an isomorphism exists. The other counts global forms of a single variety which become isomorphic at every completion. We give a construction joining the two questions over each number field.

* Any prescribed hypersurface can be included in a geometrically locally factorial terminal Fano hypersurface with exactly the same points over every extension of degree at most a prescribed bound. The ambient hypersurface and its standard affine chart always have index one and adelic points surviving étale Brauer–Manin. The chart is exactly the isomorphism locus of a polynomial substitution into a fixed pencil of rational cubic tenfolds.
* Among trace cubics in $N$ variables split by elementary abelian $2$-extensions, the largest number of abstract companions has logarithm $\tfrac14 N\log N+O(N)$. An explicit family of rational cubics, including the varying pencil as a direct summand, has at least $\exp(\tfrac18 N\log N-O(N))$ companions for even $N$.
* The Fano hypersurfaces that carry the parameter condition are singular. Their smooth loci have a local obstruction. The tenfolds being compared are smooth at every arithmetic parameter under consideration. Arbitrarily many unknowns can enter a polynomial substitution even though the pencil itself has one parameter.

All statements on transferring points and counting companions are independent of undecidability hypotheses. We state separately where a Diophantine input enters.

## 1. A homogeneous polynomial with local zeros and a large minimum degree

Let $K$ be a number field, $n\ge1$ and $b\ge1$. Write $x=(x_0,\ldots,x_n)$. We first construct a nonzero form $H(x)$ with the following properties.

1. Over every field of degree at most $b$ over a purely transcendental extension of $K$, the only vector zero of $H$ is the origin.
2. Over every completion of $K$ there is a zero with $x_0=1$. Such points can be taken integral at almost all finite places.
3. There are zeros on this same chart over two finite extensions of coprime degrees.

Choose an odd prime $\ell>\max(b,n+1)$. There is an extension $M/K$ with group $(\mathbb Z/\ell)^2$ in which all decomposition groups are cyclic. Here are details ensuring the local assertion at ramified primes. Choose a rational prime $p_1\equiv1\bmod\ell$ unramified in $K$. Take a different unramified prime $p_2$ splitting completely in

$$
   \mathbb Q(\zeta_{p_1},\zeta_\ell,p_1^{1/\ell})
$$

by Chebotarev, avoiding $\ell$. Take the compositum of the degree-$\ell$ subfields of $\mathbb Q(\zeta_{p_i})$. Each ramified prime splits in the other subfield. For $p_2$ this follows from the congruence modulo $p_1$, and for $p_1$ from its being an $\ell$-th power modulo $p_2$. The two inertia groups generate the full product group. Its intersection field with $K$ is trivial since every nontrivial subfield ramifies at one of these primes. After base change to $K$ the group is therefore unchanged, and decomposition groups are subgroups of the original cyclic ones.

Take every degree-$\ell$ subfield $L/K$ in $M$ and also a separable extension of another prime degree $\ell'>\max(b,n+1)$. For each field choose $1,\theta_1,\ldots,\theta_n$ linearly independent over $K$, with $\theta_1$ primitive. Put

$$
 H(x)=\prod_L N_{L/K}(x_0+\theta_1 x_1+\cdots+\theta_n x_n).
$$

Each field factor stays a field after the bounded extensions in (1). Pure transcendence preserves its prime degree, and the further degree is coprime to that degree, so the tower formula gives linear disjointness. This proves (1). Each local decomposition group lies in an order-$\ell$ subgroup, hence some corresponding $L$ admits a local embedding. Use $x_1=-1/\theta_1$ in that embedding and all further coordinates zero. The finitely many choices of algebraic numbers are integral away from a finite set. This proves (2) and the same formula proves (3).

## 2. Prescribing all points of bounded degree

**Theorem 1.** Let $F$ be a nonzero homogeneous polynomial over $K$ in $x$, possibly constant. There is a geometrically integral, geometrically locally factorial terminal Fano hypersurface $Y$ in ordinary projective space, with a linear inclusion of $V(F)$, such that

$$
 Y(L)=\{[x:0]\mid [x]\in V(F)(L)\}
 \tag{1}
$$

for every field $L$ as in Section 1(1). The same identity holds on $x_0=1$ with the dehomogenized equation, so arbitrary affine equations can be used. The degree and dimension of $Y$ depend only on the input format, $K$ and $b$. For both $Y$ and $U=Y\cap\{x_0\ne0\}$ the following hold.

* The index is one. After every finite extension $k/K$ the adelic set is nonempty and equals the étale Brauer–Manin set.
* Over an algebraic closure the étale fundamental and cohomological Brauer groups are trivial. The geometric Picard group of $Y$ is generated freely by the hyperplane bundle, and that of $U$ is zero.
* All points in (1) are singular, and at a specified finite place every local point is singular.

Here index means the gcd of the degrees of closed points on the indicated whole scheme, allowing singular points. In particular taking $F=1$ gives a variety with no points of any degree up to $b$.

**Construction.** Put $G=HF$, $e=\deg G$. Choose a finite place $v$ above a sufficiently large rational prime $p>229$, with residue size $q$, and $\pi\in K$ with $v(\pi)=1$. Take $r$ a sufficiently large multiple of every $q^f-1$ for $1\le f\le b$. Put

$$
 s=\left\lfloor (r-1)/b\right\rfloor-1,\qquad m=s(p-1),\qquad D=er.
$$

We may ensure $m\ge D+4$ by first choosing $p-1>be$ and then increasing $r$. In $\mathbb P^{n+m}$ set

$$
 B(x,y)=G(x)^r+
       \sum_{i=1}^s\pi^i\sum_{j=1}^{p-1}y_{ij}^{D},\qquad Y=V(B).
 \tag{2}
$$

For a finite extension of $K$ of degree at most $b$, extend $v$, retaining $v(\pi)=1$. Write $a$ for the ramification index. In each nonzero row of the double sum, divide the variables by one of least valuation. The nonzero residues among the normalized variables have $D$-th power one since the residue degree is at most $b$. Their number is between $1$ and $p-1$. The row including its coefficient has valuation exactly

$$
             i+D\min_j v(y_{ij}).
$$

Different nonzero rows, including the initial term as row zero, have distinct valuations because $as<r$. Thus $B=0$ forces $y=0$ and $G=0$. In addition, whenever $B\ne0$,

$$
                       v(\pi B)\ne0,                         \tag{3}
$$

since $1\le a(i+1)<r$. This argument works also over the completion itself. Section 1 proves (1) over number fields. For the purely transcendental version, an alleged point violating (1) over a finite extension of a rational function field specializes to a violation over a number field of degree at most the same bound. Indeed use a primitive element and its monic polynomial, clear finitely many denominators, and spread the normalized coordinates over a finite free algebra on a nonempty open of affine space. Invert the norm of a nonzero offending coordinate or value as well. Specialize at a $K$-point of that open and pass to any residue field of the specialized algebra. This also proves the corresponding assertion for avoiding any fixed closed set of bad scalar parameters when that avoidance holds over bounded number fields.

The zeros in Section 1(2) and (3), with $y=0$, give the adelic points and index on both charts and persist for adelic existence after base change. Differentiation gives the singular set exactly $y=0$, $G=0$ set-theoretically.

**Geometry.** Work over an algebraic closure. The singular locus has codimension $m$ in $Y$. In particular $Y$ is integral since different hypersurface components would intersect in codimension one and repeated components would be singular generically. Serre's criterion gives normality. The hypersurface is locally factorial even after strict henselization by [SGA 2, XI, Corollary 3.14](https://arxiv.org/pdf/math/0511279#page=113), using regularity through codimension three. Adjunction gives $-K_Y=\mathcal O(n+m+1-D)$.

For terminality consider a prime divisor over $Y$ centered in its singular locus and work on an $x$-chart at the generic point of the center. Write $\nu$ for the normalized divisorial valuation and $h=\min\nu(y_i)\ge1$, flattening the row indices. Choose $j$ attaining $h$. A local generator of the dualizing sheaf is represented by the hypersurface residue

$$
  \frac{dx_1\wedge\cdots\wedge dx_n\wedge
                 \bigwedge_{i\ne j}dy_i}{D c_j y_j^{D-1}},
$$

where the $x$'s are the free chart coordinates and $c_j$ is the coefficient of $y_j^D$. On a smooth model at the generic point of the divisor, writing $y_i=t^{\nu(y_i)}u_i$ shows that at most one differential can lose one power of the uniformizer $t$, since $dt\wedge dt=0$. Thus the discrepancy is at least

$$
              (m-1)h-1-(D-1)h=(m-D)h-1>0.
$$

Exceptional divisors centered in the smooth locus already have positive discrepancy. This proof is independent of the singularities of $F$.

## 3. The entire étale Brauer–Manin set

Write $V=Y_{\rm reg}$ and $W=U_{\rm reg}$ over an algebraic closure. We give details because removing the hyperplane at infinity can change both fundamental and Brauer groups.

On $Y$, the geometric Picard assertion follows from [SGA 2, XII, Corollary 3.7](https://arxiv.org/pdf/math/0511279#page=129). The hyperplane $T=Y\cap\{x_0=0\}$ is integral. Indeed its partials in the $y$ variables show that its singular locus has codimension at least $m-1$, even if $G$ vanishes identically at infinity. The same intersection argument as for $Y$ applies. It follows from the divisor sequence and local factoriality that $U$ has only constant geometric units and trivial Picard group. The same holds for $W$ by codimension.

Pass temporarily to complex points. By [Hamm–Lê, Theorem 1.1.3](https://numdam.org/item/10.24033/bsmf.2023.pdf#page=5), successive general hyperplane sections of $V$ down to dimension three preserve $\pi_1$ and $H^2$ with finite coefficients. At every step the larger smooth open is obtained up to homotopy by attaching cells of dimension at least its complex dimension. The final section misses the boundary and is a smooth projective hypersurface. Classical Lefschetz gives trivial fundamental group and $H^2$ with $\mathbb Z/d$ coefficients generated by the hyperplane class, for every $d\ge1$. Riemann existence, finite-coefficient comparison, invariance under algebraically closed extension in characteristic zero and Kummer give $\pi_1^{\rm et}(V)=1$ and $\operatorname{Br}(V)=0$.

For $W$, remove first from $V$ the closed subset $T\cap V\cap\{y=0\}$ of codimension at least $m-1$. This does not affect $H^2$ by purity, stratifying into smooth pieces. In the remaining open the boundary is the smooth divisor $T^\circ=T\cap\{y\ne0\}$. The same general-section argument on $T^\circ$ gives $H^1(T^\circ,\mathbb Z/d)=0$. The Gysin sequence now gives $H^2(W,\mathbb Z/d)=0$, since the divisor class generates $H^2$ before removing it. In particular $\operatorname{Br}(W)=0$.

Here is a direct check of simple connectivity of $W$. The affine Fermat fiber $\sum_{i=1}^m z_i^D=1$ is simply connected for $m\ge3$. Project to $z_1$ off the $D$-th roots of one. This is a locally trivial bundle by rescaling, with connected fiber since the projective Fermat compactification of the fiber is smooth and integral. Its fundamental group is generated by the image of a fiber and lifts of base loops. The open surjects on the full fundamental group by general position. The fiber over zero contracts in the full space by moving $z_1$ from zero to one and scaling the other coordinates by $(1-z_1^D)^{1/D}$. Over any large disc in the base there is a continuous section, taking $z_2$ a sufficiently large constant and taking a continuous $D$-th root for $z_3$ with the other coordinates zero. Lifts of generating loops along this section contract. This proves the assertion, with changes of basepoint along connected fibers understood.

Now project $W$ to the affine $x$-space over $G(1,x)\ne0$. Again this is a locally trivial bundle by rescaling, with the simply connected Fermat fiber. The open surjects on $\pi_1(W)$ by general position. Each base loop bounds a disc in the full affine space, and on a ball containing the disc there is a section into $W$ by using one large nonzero $y$ coordinate and solving for a second by a continuous root. The lifted loop therefore contracts in $W$, proving simple connectivity.

A connected finite étale cover of either whole variety stays connected on its smooth open by normality. For the Brauer group let $j$ denote the smooth-open inclusion. Normality gives $j_*\mathbf G_m=\mathbf G_m$, and $R^1j_*\mathbf G_m=0$ since on a strict localization the removed set has codimension at least two and the local ring is factorial. Leray injects the Brauer group of the whole variety into that of the smooth open.

Over any number field extension the geometric units are constant and the geometric Picard groups are zero or trivial Galois modules $\mathbb Z$. Hence Hochschild–Serre makes the Brauer groups constant. Every torsor under a finite étale group comes from the field by the fundamental group exact sequence. A twist with a section lifts any adelic point along the section, orthogonally to all Brauer classes by functoriality and reciprocity. This proves Theorem 1. The argument also works for any finite iteration of such tests by pulling each next torsor back along the preceding section.

The singularity qualification is essential. The smooth locus has empty local set at $v$. This gives no counterexample for smooth projective geometrically simply connected varieties. Compare [Poonen's insufficiency theorem](https://arxiv.org/abs/0806.1312) and the related [complete intersection argument](../PlaneExtensionsMotivesAndArithmeticOfSmoothHypersurfaces/counting.md).

## 4. A cubic tenfold with the prescribed comparison locus

Recall the [arithmetic pencil, Propositions 1 and 2](../UniversalIncidenceOnSmoothFanoHypersurfaces/structure.md). Let $X_t$ be the cubic in $\mathbb P^{11}$ with equation

$$
 P_t=\sum_{i=1}^3\left(z_i w_i(z_i+w_i)+u_i v_i(u_i+v_i)+z_i^2u_i\right)
                          + t z_1z_2z_3=0.
$$

On the smooth open its abstract isomorphism locus with $X_0$ is scheme-theoretically $t=0$. Briefly, the centroid of its polarization over a characteristic-zero field is the algebra of triples $(d_1,d_2,d_3)$ with $t(d_i-d_j)=0$. Its primitive idempotents project onto three four-dimensional spaces at zero and onto one twelve-dimensional space otherwise. The cited ring argument shows that an isomorphism forces $t=0$ even on nonreduced bases. Smooth members are rational via the residual intersection on a line between complementary five-planes. A singular scalar would satisfy
$t^3=c_1c_2c_3$ with each $c_i$ one of $3/4,3/4\pm4/\sqrt3$, all units above our $p$.

**Corollary 2.** Substitute $t=\pi B(1,x,y)$. Every specialization at a tuple over any field in Section 1(1) is a smooth rational Fano cubic, by (3) and the specialization argument there. On the smooth parameter open the comparison locus is exactly $U$. The relative isomorphism scheme itself is

$$
       U\times_K\operatorname{Aut}(X_0).
$$

Indeed an isomorphism forces factorization through $U$, where the family is literally constant. The identity section carries any adelic point of $U$ to a point surviving étale Brauer–Manin on this scheme, by functoriality. If $F=1$, there is still no comparison over any field in Section 1(1).

The scalar pencil alone is easy. In it the answer is exactly $t=0$. More generally, if a given smooth cubic family of dimension at least four over a nonempty open of the parameter line is geometrically nonisotrivial, its comparison locus with any fixed cubic is finite. Indeed it is constructible by projecting the projective transporter equations, and a dense constructible subset would contain the generic point. One can eliminate to this finite set, retain the rational scalars and test each transporter. For two given smooth cubics the transporter is finite in characteristic zero. A tangent matrix after subtraction of a scalar gives a linear syzygy on the quadratic partials, impossible since they form a regular sequence. Thus the transporter equations reduce to a finite algebra and a rational-point test by univariate factorization. Geometric Picard rigidity justifies use of projective transporters throughout. These arguments leave a separate issue for general geometrically isotrivial families with varying arithmetic twists.

### Fixed degree, dimension and one external input

Suppose $\mathbb Z$ is Diophantine over $K$. This is the specific input used here, stronger than mere undecidability. Compare [Burungale and Bhargava, version 2](https://arxiv.org/abs/2612.08971v2) and [Jaswal and Ryan](https://hexagonmath.org/pdf/2612.01489v2). The general-field arguments there draw on a separate $abc$ input. We do not audit these results here.

Fix a computably enumerable complete set of nonnegative integers. By the Davis–Putnam–Robinson–Matiyasevich theorem and the Diophantine hypothesis, a fixed system with one supplied integer $a$ and finitely many unknowns over $K$ represents membership. Both $Y_a$ and its chart $U_a$ can be made to represent it simultaneously, with all dimensions and degrees fixed and coefficients polynomial in $a$.

Here are details preventing extra solutions at infinity. Use [Poonen, Theorem 1.3](https://arxiv.org/pdf/0712.1782#page=2) once, obtaining a projective variety $R$ with a morphism to $\mathbb P^d$ whose image on $K$-points is precisely $\mathbb A^d(K)$, where $d$ counts unknowns. On $R$ impose the pulled-back homogenized equations. In a fixed projective embedding these can be given by homogeneous equations polynomial in $a$. For example use the graph and the Segre embedding, balancing bidegrees by multiplication by all monomials of the missing degree. Take a further Veronese embedding with one coordinate an anisotropic norm form on the old ambient coordinates, using a field extension of degree the number of those coordinates. Every $K$-point lies in that chart. To express equations in this embedding, raise their degrees to divisible degrees using all monomials and include the Veronese relations. Add an unused coordinate constrained to vanish if necessary. Raise all degrees to a common value in the same way. A finite collection $f_i$ of equal-degree forms combines into one form $F_a=\sum_{i=1}^c \lambda^i f_i^u$, with $\lambda$ a uniformizer at a finite place and $u>bc$. Distinct valuations give the simultaneous vanishing test over extensions of degree at most $b$. The fixed unused-coordinate equation ensures that $F_a$ never vanishes identically. Apply Theorem 1 with the same choices for every $a$.

Consequently on this fixed family each of the following is computably enumerable complete under the indicated arithmetic input.

* Existence of a $K$-point on the terminal Fano hypersurface or on its chart.
* Validity of the Hasse implication for that individual variety, or of sufficiency for existence of the étale Brauer–Manin obstruction there, since both relevant adelic sets are always nonempty.
* Existence of a rational tuple specializing the cubic family to $X_0$, even if one asks only for geometric isomorphism.

Here $a$ indexes instances. It does not replace the tuple of existential parameters by a single unknown scalar.

### The real closure of rational points

Under the same Diophantine input and a real embedding of $K$ one can arrange that the closure of $Y(K)$ in $Y(\mathbb R)$ has infinitely many connected components. Use a system representing the integers in one selected coordinate, with no external input, and take the fixed projective model above using $(\mathbb P^1)^d$ in place of $\mathbb P^d$. Its projection to the selected factor is a morphism, and the image on solutions is precisely $\mathbb Z$. All points of $Y(K)$ lie on that closed projective model with $y=0$. The projection on their real closure is continuous, takes values in $\mathbb Z\cup\{\infty\}\subset\mathbb P^1(\mathbb R)$ and hits every integer. Every connected subset of this last set is a singleton. This proves the assertion, also on the chart. The argument uses a singular Fano model, and concerns the finite-component question in [Mazur's topology discussion](https://numdam.org/item/AST_1995__228__165_0.pdf).

## 5. Counting abstract companions

A companion of a smooth projective $K$-variety is a $K$-isomorphism class of varieties isomorphic to it over every completion of $K$. This count is finite for each smooth cubic hypersurface in $N\ge6$ variables. Indeed local isomorphism implies geometric isomorphism by passage to an algebraically closed overfield and descent of existence for finite-type isomorphism data. The geometric automorphism group $A$ is finite by the tangent argument in Section 4. Over the finite Galois extension splitting its action, a locally trivial cocycle restricts to a homomorphism trivial on each decomposition group. Chebotarev makes this homomorphism trivial. Consequently such classes are represented by cocycles of the finite Galois image in $\operatorname{Aut}(A)$.

There is even a uniform bound $\exp(O(N^6))$ on this count. In projective matrix space the stabilizer equations expressing proportionality have degree three. Every invertible solution is isolated, so the projective Bézout bound on isolated points gives $|A|\le 3^{N^2-1}$. A finite group of order $h$ is generated by at most $\log_2 h$ elements. Thus with $h=|A|\ge2$ the Galois image has order at most $h^{\log_2 h}$ and at most $(\log_2 h)^2$ generators. A cocycle is determined on those generators. The trivial case is immediate. This addresses a different range from [Ganz's proposed infinite companion set for a sixfold](https://hexagonmath.org/pdf/2612.01546v1), which is not used here.

For a degree-$N$ étale $K$-algebra $E$, put $C_E=V(\operatorname{Tr}_{E/K} x^3)$. Over an algebraic closure it is the smooth Fermat cubic. Let $A_K(N)$ be the maximum size of the **full abstract companion set** of $C_E$ as $E$ ranges over algebras split by elementary abelian $2$-extensions.

**Theorem 3.** With natural logarithms, uniformly in the number field $K$,

$$
                   \log A_K(N)=\tfrac14 N\log N+O(N).
 \tag{4}
$$

**Reduction to étale algebras.** We extend the [cubic genus argument](../CubicCompanions/README.md) to abstract companions. If $Z$ is a companion of $C_E$, the geometric hyperplane generator has a descent obstruction in $\operatorname{Br}(K)$, locally zero by the given isomorphisms. Brauer–Hasse–Noether kills that obstruction, so its complete linear system realizes $Z$ as a cubic over $K$. Any isomorphism is projective by the same hyperplane argument.

On the Fermat cubic the derivative space is the span of the individual coordinate squares. Its rank-one lines recover the unordered coordinate covector lines, since a diagonal matrix has rank one exactly when just one entry is nonzero. These lines define a degree-$N$ étale algebra $D$ over $K$. Choosing a nonzero covector over the field of each orbit and taking its conjugates gives independent coordinates and writes the form as $\operatorname{Tr}_{D/K}(c x^3)$ with $c\in D^\times$. Local isomorphism gives $D_v\simeq E_v$ and $c\in K_v^\times D_v^{\times3}$ at every place by monomiality. Chebotarev in a common Galois splitting field gives equal permutation characters for $D,E$, hence equal kernels since these are the elements fixing every letter. Thus $D$ splits over the same elementary abelian extension.

The ratio $(c\otimes1)/(1\otimes c)$ in $D\otimes_K D$ is locally a cube everywhere and hence a cube. Indeed in each number field factor a cubic binomial with no root is irreducible, so its Galois group contains a three-cycle and Chebotarev produces a place without a root. Take any field factor $L$ of the second copy of $D$ and norm down from $D\otimes_K L$ to $D$. This gives

$$
            c^{[L:K]}/N_{L/K}(c_L)\in D^{\times3}.
$$

Since $[L:K]$ is a power of two, $c$ is scalar times a cube. This proves a bijection between all abstract companions and the étale algebras locally isomorphic to $E$.

**Upper bound.** Let $\Gamma$ be the elementary abelian splitting group. Each orbit $\Gamma/H$ contributes exactly the characters of $H^\perp$ once each. Write $S$ for the support of the common character decomposition in $\Gamma^*$, so $|S|\le N$. An orbit of size $2^j$ corresponds to a $j$-space spanned by members of $S$, giving at most $N^j$ options. With $t_j$ such orbits one must count unordered choices. For fixed multiplicities with $\sum 2^j t_j=N$ there are at most

$$
         \prod_{j\ge1,\ t_j>0}\binom{N^j+t_j-1}{t_j}
             \le \prod_{j\ge1,\ t_j>0}(2\mathrm e N^j/t_j)^{t_j}
$$

possibilities. Its logarithm is bounded by

$$
   \sum_{j\ge1}(j-1)t_j\log N+
   \sum_{j\ge1,\ t_j>0}t_j\log(N/t_j)+O(N).
$$

The second sum is $O(N)$ by $x\log(1/x)\ll\sqrt{x}$ and $t_j/N\le2^{-j}$. The first is at most $\tfrac14 N\log N$ since $(j-1)/2^j\le1/4$. The number of multiplicity vectors is at most $(N+1)^{1+\log_2 N}$, absorbed in the error.

**Lower bound.** Obtain elementary abelian $2$-extensions of any rank with cyclic decomposition groups by adjoining square roots of rational primes successively congruent to one modulo eight and all previous primes. Avoid ramification in $K(\zeta_3)$. Dirichlet supplies the primes, quadratic reciprocity gives cyclic decomposition at them, and the dyadic and real places split over $\mathbb Q$. Every nontrivial quadratic subfield ramifies at a chosen prime, so the extension over $\mathbb Q$ is disjoint from $K(\zeta_3)$. Over $K$ all decomposition groups are still cyclic. For such groups equality of permutation characters gives equal local sets, since on a group of order two the fixed and moved counts determine the set.

Start with a dual space $V=\mathbb F_2^{2h}$. Partition its nonzero vectors into triples $\{x,y,x+y\}$. Each triple spans a two-space and supplies one orbit of size four. Every partition gives the same permutation character, with each nontrivial character once and $(4^h-1)/3$ trivial copies. Distinct partitions give distinct étale algebras. Write $N_h=4(4^h-1)/3$ for their common degree.

To count partitions write $V=H\oplus\mathbb F_2^2$, $|H|=u=4^{h-1}$. Partition $H$ recursively and cover the other three cosets by the triples

$$
      (x,e_1),\quad (\sigma(x),e_2),\quad(x+\sigma(x),e_1+e_2),
                   \qquad x\in H,
$$

where $\sigma$ and $x\mapsto x+\sigma(x)$ are permutations. The partition recovers $\sigma$. By [Eberhard, Manners and Mrazović, Theorem 1.2](https://arxiv.org/pdf/2003.01798#page=2), the logarithm of the number of these complete mappings is $u\log u-O(u)$ as a lower bound. The Hall–Paige condition holds since each nontrivial $H$ has noncyclic Sylow two-subgroup. For small ranks a direct sum of order-three maps on two-space supplies at least one mapping, and the trivial group has one. Hence the logarithm of the number of partitions is at least

$$
        \sum_{i=0}^{h-1}4^i\log(4^i)-O(4^h)
        =\tfrac14 N_h\log N_h-O(N_h).
$$

For arbitrary $N$ take greedily the largest available blocks of degrees $N_h$ on independent dual summands and fill the final remainder with fewer than four fixed points. Since $N_{h+1}=4N_h+4$, at most four blocks of each size occur. Their nonzero supports are disjoint, so all choices remain distinguishable. The cost in replacing the sum of $N_h\log N_h$ by $N\log N$ is $O(N)$, again by $x\log(1/x)\ll\sqrt{x}$ and geometric decay of the block sizes relative to the largest. This proves (4).

## 6. Rational cubics with both phenomena

For each of the locally equivalent algebras $E$ in the lower-bound construction of degree $k$, use the cubic in $N=12+2k$ variables

$$
       Q_{E,t}=P_t+\operatorname{Tr}_{E/K}\bigl(xy(x+y)\bigr).
$$

Here $x,y$ are independent elements of the vector space underlying $E$. For every smooth $P_t$ the new cubic is smooth by disjoint variables and the smoothness of each binary summand. It is rational by adjoining the $x$ and $y$ spaces to the respective complementary planes for $P_t$. Every term still uses both sides and the two bidegrees are present, so residual intersection gives the same birational parametrization.

At the same $t$ these cubics are isomorphic over every completion, uniformly in $t$, by the local algebra isomorphisms. They are pairwise globally nonisomorphic even when one allows different smooth scalars for different algebras. To check this, over a splitting field the binary part is diagonalized using $x-\zeta_3 y,x-\zeta_3^2 y$ since the difference of their cubes is $-3(\zeta_3-\zeta_3^2)xy(x+y)$. In a direct sum of concise trilinear forms the centroid is the product of the centroids. Moving an endomorphism between a slot in one summand and a slot in another, with the third argument in the latter, kills each off-diagonal block by concision. Smooth cubics in characteristic zero are concise since a missing variable gives a singular vertex. The centroid therefore has rank-one primitive projections precisely on the diagonal binary coordinates. Their Galois set is the set of embeddings of $E$ times the set of two primitive cube roots. Restricting to the Galois group over $K(\zeta_3)$ recovers two copies of the original set with its full elementary abelian action by disjointness. Cancellation of orbit multiplicities recovers $E$. The remaining projections have ranks $4,4,4$ or $12$ according as $t=0$ or $t\ne0$.

Consequently for every sufficiently large even $N$ at least

$$
                    \exp\!\left(\tfrac18 N\log N-O(N)\right)
$$

distinct rational cubics occur in one companion set at each smooth scalar. After the substitution in Corollary 2, comparison over $K$ of $Q_{E,t}$ with $Q_{D,0}$ holds exactly when $E\simeq D$ and the parameter belongs to $U(K)$. For each diagonal choice $D=E$ the identity section over $U$ still supplies adelic comparisons surviving étale Brauer–Manin. For different choices a stronger opposite conclusion holds.

**Corollary 4.** For $F=1$, every comparison problem in this array has local witnesses everywhere and no global witness. On the diagonal the étale Brauer–Manin set of the comparison scheme is nonempty. Off the diagonal even its Brauer–Manin set is empty.

Indeed off the diagonal let $S$ be the finite étale scheme of isomorphisms between $Q_{E,0}$ and $Q_{D,0}$. It has no $K$-point. On the comparison scheme over the smooth open, all geometric points lie over $t=0$ by the ranks above, so its reduction maps to $S$. This map extends uniquely across nilpotents by formal étaleness, using that the projective comparison scheme is of finite type. One can equivalently work with the abstract relative isomorphism scheme. The hyperplane argument of Section 4 identifies the two, since it applies to all smooth cubics of these dimensions.

For any finite étale scheme $S$ without a $K$-point, $S(\mathbb A_K)^{\rm Br}$ is empty. An adelic tuple selects at each finite place a degree-one place of one of the field factors of $S$. Choose a factor $L$ selected at some finite place and denote that selected place of $L$ by $w$. Since $[L:K]>1$, a different finite prime splitting completely in the normal closure provides a place $w'$ of $L$ that was unselected. A Brauer class on $L$ with invariants $1/2$ exactly at $w,w'$ exists by Brauer–Hasse–Noether. Extended by zero on the other factors, it pairs nontrivially with the tuple. Pullback to the comparison scheme proves the claim.

Thus one array of smooth rational cubics separates failure to find a global parameter from failure to identify two global forms, with opposite behavior under descent. No equality of Chow motives is required or inferred.
