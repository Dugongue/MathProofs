# A computable uniform Mordell bound over all number fields of bounded degree

**Conditional theorem.** Assume [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). There is an algorithm taking integers $g\ge2$ and $d\ge1$ and returning an integer $B(g,d)$ such that

$$
\#C(F)\le B(g,d)
$$

for every number field $F$ of degree at most $d$ and every smooth projective geometrically integral curve of genus $g$ over $F$. The algorithm takes no equations of the curve or field as input.

[Pacelli](https://arxiv.org/abs/alg-geom/9601004) established the qualitative implication from weak Lang. The issue here is computing the bound uniformly in both indices. We use [Abramovich's fibered power theorem, Theorem 0.1](https://arxiv.org/abs/alg-geom/9604024) and a search for witnesses to its conclusion. A separate descent argument keeps the ground field fixed throughout the recursion. No feasible running time is asserted.

## 1. Effective non-density

For a smooth geometrically integral projective variety $W$ of general type and positive dimension over a number field $L$, we can compute a proper closed subset containing $W(L)$.

Write $K=K_W$ and take a very ample $H$. Find $m>0$ with a nonzero section of $mK-H$ by enumeration and linear algebra. This is possible by bigness. In particular obtain a nonzero section $s$ of $mK$. Choose a high multiple $U$ of $H$ such that $U,U+K$ are globally generated and

$$
H^0(U+K)^{\otimes m}\longrightarrow H^0(m(U+K))
$$

is surjective. This follows by Serre vanishing on $W^m$ for the ideal of the small diagonal twisted by the exterior product of the $m$ copies of $U+K$. Test successive multiples until the conditions hold.

Use basis coordinates and present $h_K=h_{U+K}-h_U$. For a basis $u_i$ of $H^0(U)$ the sections $s u_i^m$ are degree $m$ polynomials in the $U+K$ coordinates. Away from the zeros of $s$ their joint projective height is $m h_U$. The polynomial evaluation bound gives $m h_U\le m h_{U+K}+c$ with computable $c$, by bounding coefficient norms and the number of terms at each place. Thus $h_K\ge-c/m$ there.

Apply the assumed Theorem A over $L$ with empty boundary, degree bound one, $A=K$ with this same presentation and tolerance $1/2$. Prescribe an integer constant $C$ so negative that

$$
2\left(\frac{\log|\operatorname{Disc} L|}{[L : \mathbb Q]}+C\right)<-c/m.
$$

The resulting inequality excludes all $L$-points off the computed exception and the zeros of $s$. Their union is proper.

## 2. A family lemma

Fix a number field $k$. Let $T$ be a constructible parameter space over $k$ and $Y\subseteq T\times\mathbb P^N$ a constructible family over $k$ whose geometric fibers are closed sets. Suppose that in every complex fiber **each positive-dimensional integral closed subvariety is of general type**, meaning that a smooth projective resolution has big canonical bundle. Under this promise there is an algorithm giving a common bound for $\#Y_t(k)$ over all $t\in T(k)$.

Here and below constructible data are given by finite polynomial formulas. We record the effective geometric operations used in the proof.

* One can work piecewise with homogeneous equations for the closed fibers. For example, split quantifier-free formulas into locally closed pieces on standard charts, take the projective closure of each fiber piece by saturation and homogenization and take their union. The generic Gröbner computations work on opens where their certificates and leading terms specialize. Repeating on the complements gives finitely many strata. The degree sum of the geometric components has a computable bound by Bézout.
* Every reduced closed set of degree sum at most $D$ is cut out set-theoretically by forms of degrees at most $D$ when it is nonempty and proper. Indeed for an integral component of dimension $a$, project to $\mathbb P^{a+1}$ from a general center so that a given outside point misses the image and the component maps generically finitely onto a hypersurface. Such a center exists by choosing the fiber through the outside point disjoint from the component. The hypersurface degree is at most the component degree. In codimension one use its own equation. Multiply the separating forms over the components. Degree can be raised to $D$ by multiplying by forms nonvanishing at the outside point. Over a field of definition the degree $D$ vanishing space descends by linear algebra. A basis padded with zeros to the dimension of all forms suffices, also for the entire ambient space.
* In particular geometric irreducibility of a nonempty fiber is a constructible test. Reducibility is witnessed by two proper closed subsets covering it, each cut out within the fiber by bounded lists of forms of the degree bound just given, by partitioning its components. Use quantifier elimination over algebraically closed fields. Fiber dimensions follow from Gröbner computations. All tests concern reduced supports.

We induct on the maximum fiber dimension $r$. For $r\le0$ use the degree sum bound, including zero for the empty fiber. At the next stage first treat families with all geometric fibers irreducible of dimension $r>0$, by a subsidiary induction on the base dimension.

### Irreducible fibers

Stratify the base into geometrically integral locally closed pieces over $k$, discarding sets without $k$-points as necessary. In detail, on a closed support take the geometric components, remove their pairwise intersections and handle these intersections recursively. The pieces on non-invariant components have no $k$-points since a $k$-point lies on every conjugate. Intersect with the given constructible conditions and stratify into opens and lower-dimensional complements. All components and their Galois action can be computed over finite extensions.

On such an irreducible base we may shrink to a dense open $T_0$ on which the reduced total family is integral with geometrically integral generic fiber and the fiber powers are irreducible. Indeed take a projective equation stratum as above, keep the dominating component, and shrink for flatness and geometric integrality. In characteristic zero the reduced generic fiber is geometrically reduced. Its geometric irreducibility follows from the fiber test. The powers are flat with geometrically integral fibers there. Lower-dimensional omitted bases are handled by the subsidiary induction.

Resolve the generic fiber projectively and spread the resolution over a smaller open to a smooth projective family. Its fibers there are birational to the original fibers, after shrinking so that the birational open meets every fiber densely. The hypothesis gives general type. Abramovich's theorem applied over $\mathbb C$ yields an integer $n\ge1$ and a dominant rational map

$$
Y_{T_0}^{\,n}\dashrightarrow W
$$

to a positive-dimensional smooth projective variety of general type, after replacing the target by a smooth projective model. Here the source denotes the fiber product over $T_0$ and passing to the birational family does not affect the existence of this map.

One can **find** such data over some finite extension $L/k$. Enumerate $n$, equations for $W$, rational maps, and positive integers $m$ witnessing a section of $mK_W-H$ for the embedding bundle $H$. Test smoothness, geometric integrality, dimension, dominance by elimination and the section condition by coherent cohomology. To see existence over $\bar k$, spread the complex data, including a nonzero section, over an integral finitely generated $\bar k$-algebra in $\mathbb C$. Shrink for smooth geometrically integral target fibers and nonvanishing of the section as a section on each fiber. Dominance persists on an open by constructibility of the map image and the fiber dimension test. A closed point gives data over $\bar k$, defined over a finite extension. Thus no effective estimate for the power in Abramovich's theorem is required.

Pull back the set from Section 1 on the domain of the map and include the complement of this domain. This gives a computable proper closed subset $E$ of the fiber power over $L$ such that

$$
Y_t(k)^n\subseteq E_t\qquad (t\in T_0(k)).
$$

We may take the union of its finitely many conjugates to work over $k$, preserving properness. The locus where $E_t=Y_t^n$ is constructible and misses the generic point. Apply the subsidiary induction on its closure inside $T_0$.

On the remainder choose a positive common upper bound $D$ for the degrees in each point block in multihomogeneous equations for $E$ on finitely many base charts. Put $S=Y_t(k)$. There exists a degree $D$ form over $k$ vanishing on $S$ without vanishing on all of $Y_t$. Otherwise every form of degree at most $D$ vanishing on $S$ vanishes on $Y_t$, by multiplication with monomials. This implication persists over $\bar k$ since the evaluation rows on $S$ have entries in $k$ and span a finite-dimensional space. Applying the implication in one block at a time to an equation vanishing on $S^n$ makes it vanish on $Y_t^n$, a contradiction.

There is no need to learn $S$ to choose this form. Add **all** degree $D$ forms $G$ as parameters, imposing $Y_t\not\subseteq V(G)$. The family

$$
(t,G)\longmapsto Y_t\cap V(G)
$$

has dimension at most $r-1$ in every fiber by irreducibility and inherits the general type hypothesis. The outer induction gives a bound for its rational points. For each rational $t$ one rational parameter $G$ covers $S$, which proves the claimed bound. This finishes the subsidiary induction.

### Arbitrary fibers

Let $D\ge1$ now bound the degree sum of the original fibers. Within each fiber, all $k$-points can be covered by a bounded number of geometrically integral subvarieties defined over $k$ of bounded degree. To verify this, start with each geometric component $V$. If invariant, retain it. Otherwise choose a distinct conjugate $V'$ and replace $V$ by the geometric components of $V\cap V'$. Every $k$-point on $V$ remains covered and dimension decreases strictly. The replacement stays in the original fiber for $t\in T(k)$. At a step with degree bound $a$, Bézout bounds both the number of children and their degrees by $a^2$. Thus starting with at most $D$ components and iterating at most $r+1$ times gives computable bounds $J$ for the number retained and $D'$ for their degrees.

Parameterize all nonempty geometrically irreducible closed subsets contained in a fiber cut out by a padded list of degree $D'$ forms in the ambient projective space. This is constructible by the tests above, and every retained set occurs at a $k$-parameter. Apply the already proved irreducible case in dimension $r$ and the outer induction in smaller dimensions to these families. Multiply the maximum bound by $J$. This finishes the family lemma without adjoining any field depending on the fiber in the arithmetic induction.

## 3. Encoding variable number fields

Fix $1\le e\le d$. A genus $g$ curve as in the theorem embeds over its own field by $3K_C$ in $\mathbb P^{5g-6}$ with degree $a=6g-6$, by Riemann–Roch and very ampleness in degree at least $2g+1$. We can use a fixed list size and fixed degree of equations generating its ideal sheaf. For instance [Gotzmann regularity](https://arxiv.org/abs/math/0305215) gives the bound

$$
R=a+1-g-a(3-a)/2
$$

from the Hilbert polynomial $ax+1-g$. Indeed the first $a$ degree-one binomial summands sum to $ax+a(3-a)/2$ and the remaining summands are ones. Use a basis in degree $R$ padded to the number of all monomials of degree $R$.

Take parameters over $\mathbb Q$ for a monic separable polynomial $f$ of degree $e$ and for each coefficient of the list of forms as a polynomial of degree $<e$ modulo $f$. Over an ordered set of roots $\alpha_1,\ldots,\alpha_e$ require the evaluated equations at every root to define a smooth geometrically integral projective curve $C_i$ with the stated Hilbert polynomial. This is a constructible condition by flat stratification, the Jacobian criterion and the preceding geometric tests. Root ordering can be eliminated.

Write $N=5g-6$. For points $P_i=(p_{ij})_{j=0}^N$ on these curves use as projective coordinates the coefficients in variables $z_{jb}$ of the nonzero polynomial

$$
\prod_{i=1}^e
\left(\sum_{j=0}^N\sum_{b=0}^{e-1}\alpha_i^b p_{ij} z_{jb}\right).
$$

The image is independent of root ordering and is a constructible family over $\mathbb Q$ by elimination. Each geometric fiber is closed and isomorphic to $\prod_i C_i$. Indeed the Vandermonde change of variables separates the variables into $e$ independent blocks and the coefficient map becomes the Segre embedding followed by a linear inclusion.

Every positive-dimensional integral subvariety $V$ of such a product is of general type. Select $\dim V$ curve factors onto whose product $V$ projects dominantly and generically finitely. This is possible by adjoining the coordinate function fields of nonconstant projections successively whenever they increase transcendence degree. Each increase is by one and together they generate the function field. The selected product has ample canonical bundle. On a resolution of $V$ the ramification formula gives a big canonical bundle.

The family lemma over $\mathbb Q$ therefore bounds the number of rational points in these fibers by a computable integer depending only on $g,e$. For a field $F$ of degree $e$, take the minimal polynomial of a primitive element and express the equations in its power basis. Each $P\in C(F)$ gives a tuple of conjugate points and hence a rational projective coefficient vector by Galois invariance. This assignment is injective by the Segre description. The maximum of the computed bounds for $1\le e\le d$ proves the theorem.
