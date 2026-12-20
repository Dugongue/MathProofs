# Arbitrary systems of cup squares at infinity in a five-manifold

## One homology generator at a time

A class on a noncompact space can vanish on every compact piece without vanishing globally. Here this happens to the cup-square obstruction to retracting a manifold onto a two-sphere. We compute the products and realize arbitrary countable systems of integral quadratic equations, using a third homology group of rank one.

**Theorem 1.** Let $Q_1,Q_2,\ldots$ be any finite or countably infinite list of homogeneous integral quadratic forms in a finite or countably infinite set of variables $I$. Each form uses finitely many variables. There exists a one-ended simply connected smooth open five-manifold $U$ with
$$
 H_2(U;\mathbb Z)=\bigoplus_{i\in I}\mathbb Z,\qquad
 H_3(U;\mathbb Z)=\mathbb Q,
$$
and all other positive integral homology zero. The spherical classes in $H^2(U;\mathbb Z)=\prod_{i\in I}\mathbb Z$ are precisely
$$
                     \{x:Q_i(x)=0\ \text{for all equations }i\}.
$$
Every class restricts to a spherical class on every compact subset. More precisely, choose distinct primes $q_1,q_2,\ldots$ for the equations, leaving at least one prime unused. Under an identification
$$
              H^4(U;\mathbb Z)\simeq
           \left(\prod_{p\ {\rm prime}}\mathbb Z_p\right)/\mathbb Z
$$
with the integers embedded diagonally, the cup square of $x$ is the class of the vector whose $q_i$ component is $2Q_i(x)$ and whose unused components are zero. The entire multiplication on degree two is obtained by the corresponding bilinear polarizations.

Here a class is spherical if it is the pullback of the orientation generator of $H^2(S^2;\mathbb Z)$. Integral coefficients will be understood unless specified.

**Theorem 2.** Fix two homology classes $P,R$ and consider embedded two-spheres in the classes $P+tR$, $t\in\mathbb Z$.

1. Every subset of $\mathbb Z$ occurs as the set of parameters for which such a sphere is a retract of a fixed manifold as in Theorem 1. One may require all the classes to be primitive and represented in a single compact stage. Every compact subset containing the sphere admits a retraction onto it, for every parameter.
2. With a computably specified exhaustion by finite homotopy models the sets obtained are exactly the lightface analytic subsets of $\mathbb Z$, in particular including a $\Sigma^1_1$-complete set. The construction can also be given by a computable locally finite triangulation admitting a smoothing. The effective conventions are given below.
3. When the second Betti number is finite, the exact range for fixed one-ended simply connected open five-manifolds is the computably enumerable sets. The realizations still have $H_3=\mathbb Q$. In this finite-variable case one can instead arrange $H_3=\mathbb Z[1/2]$ with a fixed compact stage type and only finitely many types of inclusion.

These results answer [D. Ganz, *Arithmetic and universality in six-dimensional topology*, Question 30.5](https://hexagonmath.org/pdf/2612.01531v1). The preprint gives a six-dimensional open construction in Theorem 29.1 and isolates in Theorem 29.3 the five-dimensional obstruction in $\operatorname{Ext}^1(H_3,\mathbb Z)$. Our five-dimensional construction uses no nontrivial square test on a compact piece.

## A geometric inclusion

For a finite set $J$ write $N(J)$ for the compact five-manifold with boundary obtained as a boundary connected sum of copies of $S^2\times D^3$ labelled by $J$ and one copy of $S^3\times D^2$. It is homotopy equivalent to the wedge of the indicated core spheres. Denote the two-sphere generators by $a_i$ and the three-sphere generator by $b$. Paths to basepoints do not affect the homotopy classes by simple connectivity.

For an integral quadratic form $P(x)=\sum_{i\le k} c_{ik}x_i x_k$, write
$$
                      W(P)=\sum_{i\le k} c_{ik}[a_i,a_k]
$$
using Whitehead products and a chosen order of the variables. Use the sign in which the top cell of $S^2\times S^2$ attaches to the wedge by the indicated product. Under degrees $x_i$ into $S^2$, the class $W(P)$ goes to $2P(x)$ times a Hopf generator. This follows by bilinearity and naturality, with the factor two obtained by folding the wedge onto one sphere and squaring the sum of the two degree-two generators on $S^2\times S^2$.

**Lemma 3.** If $J\subseteq J'$ are finite, $d$ is a positive integer and $P$ is a quadratic form using $J'$, there is a smooth embedding
$$
                N(J)\hookrightarrow\operatorname{int}N(J')
$$
carrying $a_i$ to $a_i$ and $b$ to $d b+W(P)$.

**Proof.** Reserve disjoint parallel copies of the original two-sphere cores for the images of the $a_i$. Take other parallel copies for every occurrence of a Whitehead product, using two distinct copies even for a square. Take $d$ disjoint parallels of the target three-sphere core. All of this occurs in the interiors of the original product summands.

We explain how to represent a product $[a_i,a_k]$ by an embedded three-sphere disjoint from the reserved cores. Arrange the two copies of the two-spheres to meet in exactly one point, locally as the two coordinate planes of $\mathbb R^2\times\mathbb R^2\times\{0\}$ in $\mathbb R^5$. To do so, in a separate ball use a pair of small round two-spheres in the two subspaces $\mathbb R^2\times0\times\mathbb R$ and $0\times\mathbb R^2\times\mathbb R$, tangent to the middle hyperplane at the origin and lying on opposite sides. Flatten near the origin and join each by embedded connected sum to its specified parallel. The small spheres are nullhomotopic in the ambient ball. The joining arcs can have disjoint interiors avoiding all the spheres by general position, and sufficiently thin tubes preserve disjointness away from the specified point. Do this for all products with distinct balls and copies.

Each of the resulting two-spheres has trivial oriented rank-three normal bundle. The ambient boundary sum is spin, as can be checked on its two-sphere generators, and $TS^2$ has even Euler number. Thus $w_2$ of each normal bundle is zero, the complete obstruction over $S^2$. Choose normal framings extending the coordinate framings on a smaller disk around the intersection. This prescribes a framing only on a disk, so a global framing can be adjusted there. Thicken each sphere in the first two normal directions, using the other sphere's coordinate plane near the intersection and keeping the fifth direction normal to the thickening. With thin enough disk fibres the two disk bundles meet exactly in the common plumbing chart $D^2\times D^2$. The local identification exchanges base and fibre. Their union, after rounding corners, is the plumbing of two trivial disk bundles, equivalently $S^2\times S^2$ with an open four-ball removed. The latter description follows by taking
$$
                (S^2\times D^2)\cup(D^2\times S^2)
                          \subset S^2\times S^2 .
$$
It deformation retracts to the two core spheres meeting in a point. Its boundary is an embedded three-sphere giving the top-cell attaching map, hence the desired Whitehead product up to orientation. The construction is simultaneous because the finitely many prescribed pairs of cores are disjoint from each other and from the reserved spheres.

Choose the signs by orientation. Form an embedded connected sum of the resulting three-spheres and the $d$ parallel three-spheres. The arcs can again avoid all other cores and each other. The resulting sphere represents the sum in $\pi_3$, by collapsing the joining tubes to paths. Its oriented rank-two normal bundle is trivial since $H^2(S^3)=0$. Take tubular neighbourhoods of this sphere and of the reserved two-spheres, and join them by one-handles along a tree of disjoint arcs. The resulting domain is the required boundary sum with the specified action on the cores. $\square$

## The infinite manifold and its product

Take finite sets $J_j$ increasing to $I$, indexed by $j\ge0$. Using Lemma 3 form a nested union, by embeddings into interiors,
$$
       N(J_0)\subset N(J_1)\subset\cdots,\qquad
       b_j\longmapsto d_j b_{j+1}+W(P_j).
$$
The indices $d_j$ and forms $P_j$ will be chosen below. Give the union $U$ the smooth structure from the open interiors. Every compact set is contained in an interior stage, and each stage is simply connected. The complement of any stage in each later one is connected. Indeed a path from an exterior point to the stage first meets its connected boundary, whose exterior collar connects all such approaches. Thus $U$ is one-ended. Passing to direct limits gives the homology in degree two as claimed, and in degree three the subgroup
$$
            \bigcup_{j\ge0} L_j^{-1}\mathbb Z\subset\mathbb Q,\qquad
           L_0=1,\qquad L_{j+1}=L_j d_j .
$$
The other positive homology groups vanish.

There is a convenient CW model. Start with a wedge of one two-sphere for each variable and one three-sphere for each level. Attach one four-cell for each $j$ by
$$
                    d_j b_{j+1}-b_j+W(P_j).
                                                        \tag{1}
$$
Map the wedge into $U$ by the cores, choosing a two-sphere when its variable first appears. The attaching maps are null there, so this extends over the four-cells. The cellular boundary in degrees four to three is injective on finite chains, as is seen at the first occupied index, and its cokernel gives the displayed direct limit. Thus the map is a homology equivalence of simply connected spaces of CW type, hence a homotopy equivalence.

Consequently
$$
 H^4(U)=\prod_{j\ge0}\mathbb Z\big/
           \{(y_j-d_j y_{j+1})_j:y\in\prod_{j\ge0}\mathbb Z\}.
$$
In this quotient the square of $x$ is represented by $(2P_j(x))_j$. Indeed collapse the wedge of three-spheres in the model. The four-cells now attach solely by the Whitehead terms. For each individual cell the cup-square coefficient is the Hopf invariant of its attaching map after applying degree $x_i$ on each two-sphere. This follows by mapping to the cone of the resulting map to $S^2$, with degree one on the added cell. Pulling back from the quotient gives the asserted representative. The mixed product works in the same way by integral polarization before passing to the quotient.

For clarity, the vanishing of that square is also sufficient for sphericality **directly**. On the wedge take the prescribed degrees $x$ and choose Hopf indices $y_j$ on its three-spheres. The attaching maps become null precisely for
$$
                   y_j-d_jy_{j+1}=2P_j(x)\qquad(j\ge0).
                                                        \tag{2}
$$
The solutions exist exactly when the class in the quotient vanishes. Filling all the cells defines a continuous map by the CW topology. In contrast every stage is homotopy equivalent to a wedge of spheres, so its restrictions always pose no obstruction.

The indicated quotient of products of integers identifies with
$$
             \left(\varprojlim_j\mathbb Z/L_j\mathbb Z\right)/\mathbb Z
$$
by sending $(z_j)$ to $\sum_{j\ge0} L_j z_j$ in the inverse limit, modulo the diagonal integers. Every compatible residue vector can be expanded by choosing successive digits. Telescoping takes a coboundary to $y_0$, and conversely if the sum represents an integer $y_0$, then
$$
                 y_j=\frac{y_0-\sum_{k<j}L_k z_k}{L_j}
$$
is integral and solves the coboundary equations.

### Choosing the inclusions

Take the $d_j$ to be a sequence of primes with every prime repeated infinitely often. Then the degree-three homology is $\mathbb Q$ and the inverse limit is the full profinite completion $\prod_p\mathbb Z_p$. For each prime $p$ prescribe a polynomial $R_p$, equal to $Q_i$ if $p=q_i$ and zero otherwise. Enlarge the finite variable sets as necessary so $J_{j+1}$ contains the variables of every $R_{d_k}$ with $k\le j$.

Inductively arrange that $S_j=\sum_{k<j}L_k P_k$ agrees coefficientwise with $R_p$ modulo $p^{v_p(L_j)}$ for every prime dividing $L_j$. At step $j$ put $p=d_j$, $e=v_p(L_j)$. The difference $R_p-S_j$ is divisible by $p^e$, and $L_j/p^e$ is invertible modulo $p$. Choose the finitely supported quadratic $P_j$ with
$$
                  (L_j/p^e)P_j\equiv (R_p-S_j)/p^e\pmod p .
$$
This advances the required precision at $p$ and preserves the other congruences. There is no bound on the sizes of the coordinates of $x$ in this argument. The identities are imposed on coefficients of finite polynomials.

The square now has the vector of prime components in Theorem 1. If it comes from a single integer, an unused prime forces that integer to be zero. Each remaining component then gives $Q_i(x)=0$, and the converse is immediate. This proves Theorem 1. $\square$


## Affine marks and countable arithmetic

Include variables $a,s,\ell$ from the first stage and impose the homogeneous quadratic
$$
                               a\ell=s^2 .
$$
Let $e_a,e_s$ denote the corresponding homology generators. Use the affine marks
$$
                         A_t=(1+3t)e_a-3e_s .
$$
These are primitive. They have smooth embedded representatives inside the first stage, by taking signed parallel cores and joining by tubes. A map to the two-sphere restricts with degree one exactly when
$$
                         (1+3t)a-3s=1.
$$
Then $\gcd(a,s)=1$, so $a\ell=s^2$ forces $a=\pm1$. The congruence $a\equiv1\bmod3$ gives $a=1$ and then $s=t$. Conversely these choices work with $\ell=t^2$. A degree-one map on the embedded sphere is homotopic to its identity after identifying the target with the sphere. Homotopy extension for the embedded sphere converts that condition to a retraction onto it. Thus the test depends only on its homology class. Each compact subset containing a chosen representative lies in the interior of a stage, where the degrees $a=1,s=t$ can always be used. Homotopy extension on that stage and restriction prove the compact assertion.

For an arbitrary subset $E\subseteq\mathbb Z$ include, for each $k\notin E$, the equation
$$
                   (s-ka)^2-a^2=\sum_{\nu=1}^4 z_{k,\nu}^2
$$
with separate new variables. On the anchor slice this excludes exactly $s=k$ by the four-square theorem. Theorem 1 proves part 1 of Theorem 2. This assertion allows a noncomputable list of equations.

For part 2, use the tree characterization of the lightface analytic sets. The parameter $t$ belongs to the set exactly when there exists an infinite integer sequence $(v_j)_{j\ge1}$ avoiding a computably enumerable list of forbidden initial tuples $(k,b_1,\ldots,b_h)$ of $(t,v_1,v_2,\ldots)$. Equivalently one may use an infinite branch of a recursive tree, with the usual effective bijection between integers and natural numbers. The universal test for existence of a sequence avoiding the output of a given enumerator is itself of this form and is complete, by feeding the enumerator the parameter of any particular test.

For each forbidden tuple impose
$$
             (s-ka)^2+\sum_{j=1}^h(v_j-b_ja)^2-a^2
                       =\sum_{\nu=1}^4 z_\nu^2 ,
$$
with four private variables. This excludes exactly the indicated prefix on the slice $a=1$. The list may be made computable by using one output slot per time step, with zero equations in empty slots. The variable sets at the stages can be made computable by reserving consecutive finite blocks of variables, always including the initial marks and eventually including every variable. The inclusions of Theorem 1 are now given on finite wedge models by a computable list of degrees and Whitehead products.

Here an effective exhaustion by finite homotopy models means an exhaustion by compact domains nested in interiors together with finite polyhedra modelling the stages up to homotopy, computable lists of simplicial maps up to subdivision modelling the inclusions up to homotopy, and specified cycles for the initial marks. Each inclusion of domains is a cofibration. The wedge maps just used have effective simplicial descriptions by pinching, folds and the product-cell attaching maps.

Conversely a global map of degree one on the mark is equivalent to a sequence of maps on the stages, compatible up to homotopy under restriction and of the specified initial degree. Sufficiency follows by making one stage at a time agree exactly on its predecessor by homotopy extension. The interiors cover the union. On finite models the data consist of simplicial representatives on subdivisions and finite witnesses to homotopy between consecutive restrictions. Such witnesses can be expressed by simplicial approximation on a prism, allowing subdivision and contiguity to the prescribed end maps. All these finite data can be checked effectively, including the initial degree by integral homology. Thus a sequence of valid successive witnesses is an analytic test of precisely the kind just used. This proves the upper bound.

### Triangulated presentations

The finite-model convention above is sufficient for the complexity statement. One can also obtain a computable triangulated open manifold. We give the details to distinguish effective homotopy data from a claim about smooth coordinate functions.

Fix the standard compact piecewise linear models of the product boundary sums, with the core maps. Given a finite triangulated stage with an identification with the standard piecewise linear model, search for a finite next stage containing it unchanged as an interior subcomplex, with a piecewise linear identification to the next standard model, an exterior collar of the old boundary, and witnesses that the inclusion on each labelled core is homotopic to the prescribed map. The identification need only be piecewise linear after subdivision. These are enumerable finite certificates. Piecewise linear identifications and collars can be witnessed by isomorphic subdivisions of finite polyhedra and simplicial maps thereon. For prescribed combinatorics the conditions for geometric subdivisions of standard simplices are first-order over the real closed field of the reals. One may use real algebraic coordinates whenever they can be satisfied. The homotopies of the finitely many maps have finite simplicial witnesses as above.

Existence follows from the smooth embedding in Lemma 3 and smooth triangulation of compact manifolds relative to their collared boundaries. Equivalently triangulate the exterior separately and join the two boundary triangulations across a product collar, interpolating by a common subdivision. Smooth triangulations give the compatible piecewise linear structure on the standard products and boundary sums. These are the usual smooth triangulation and smoothing results, see [M. W. Hirsch and B. Mazur, *Smoothings of Piecewise Linear Manifolds*](https://doi.org/10.1515/9781400881680). Thus the searches terminate. As each previous stage lies in the interior of the next, stars of old vertices stabilize and the union is a computable locally finite piecewise linear manifold. A piecewise linear five-manifold admits a compatible smoothing, also recalled in [J. Lurie, *Comparison of Smooth and PL Structures*, Lecture 23](https://people.math.harvard.edu/~lurie/937notes/937Lecture23.pdf). This asserts existence of a smooth structure. The effective data here are the triangulation and homology marks. The same CW model and argument apply since the homotopy classes of the core maps are certified.

## Finite second Betti number

For the lower bound in Theorem 2(3), every computably enumerable set has a finite Diophantine presentation by the Davis–Putnam–Robinson–Matiyasevich theorem, see [Yu. V. Matiyasevich, *Diophantine representation of enumerable predicates*](https://doi.org/10.1070/IM1971v005n01ABEH001004). For signed inputs one can represent $t$ as a difference of two natural numbers and use the enumerable relation on the pair. Replace natural-number witnesses by sums of four integer squares and introduce variables for the gates of a polynomial computation. On setting $a=1$, homogeneous equations $ab=cd$, $ab=a(c+d)$ and the corresponding constant equations implement multiplication, addition and constants. Including the affine mark equations gives a finite list of variables and quadratics. Theorem 1 already gives the rank-one realization with $H_3=\mathbb Q$.

Here is an alternative using just the multiplier 2. Take $m\ge1$ forms $Q_1,\ldots,Q_m$, use all the variables at every stage, set $d_j=2$, and use $P_j=0$ except at indices $j=k!$ for $k\ge3$. There use $Q_1,\ldots,Q_m$ cyclically in order. Then $H_3=\mathbb Z[1/2]$ and the inverse limit calculation uses $\mathbb Z_2/\mathbb Z$. If the square vanishes, its expansion
$$
              \sum_{k\ge3} 2^{k!}\,2 P_{k!}(x)
$$
equals an ordinary integer $h$ in $\mathbb Z_2$. Its partial sum through $k$ therefore agrees with $h$ modulo $2^{(k+1)!}$. For fixed $x$ the coefficients are bounded independently of $k$, so the ordinary absolute difference is strictly smaller than that modulus for all large $k$. The partial sums then equal $h$ exactly. Consecutive differences show that every $Q_i(x)=0$, and conversely these equations suffice. Only the $m+1$ inclusion types for the listed forms and the zero form are required.

We include the upper bound and the minimality in rank to specify the scope of the result. Let $U$ now be any one-ended simply connected smooth open five-manifold. For coefficients $R=\mathbb Z$ or a prime field,
$$
                    H_4(U;R)=H_5(U;R)=0 .
$$
Indeed by compactly supported duality these are $H^1_c(U;R)$ and $H^0_c(U;R)$. The latter vanishes by connectedness and noncompactness. For the former, use the exact sequence at infinity and $H^1(U;R)=0$. A locally constant function outside a compact set becomes constant farther out. To see this take a compact connected smooth domain containing that set. Its boundary has finitely many components and each complementary component meets a boundary collar. Only one complementary component can have noncompact closure by the one-end hypothesis. Swallow the finitely many relatively compact components into a larger compact set. This proves the assertion about locally constant functions and hence the vanishing. The universal coefficient theorem with prime field coefficients now shows that $H_3(U;\mathbb Z)$ is torsion-free.

A class $u$ on $U$ is spherical precisely when $u^2=0$. Necessity is immediate. For sufficiency let $L$ be the complex line bundle of class $u$. A nowhere-zero section of $L\oplus L$ gives two sections generating $L$ fibrewise, hence a map to the projective line pulling the quotient line back to $L$. The primary section obstruction is $c_2(L\oplus L)=u^2$. The only higher obstruction through dimension five lies in $H^5(U;\pi_4(S^3))=H^5(U;\mathbb F_2)=0$. Cellular obstruction theory applies on an infinite triangulation since there are only five dimensions. If $H_3$ is free, then $H^4(U)=0$ by universal coefficients. Every class is then spherical and the evaluations on $P,R$ form a subgroup of $\mathbb Z^2$. With a fixed finite generating list $(p_i,r_i)$, retraction is the elementary test $\gcd_i(p_i+tr_i)=1$, with no solutions for the zero subgroup. In particular a rank-zero third homology group cannot support the complexity above. Rank one suffices.

Finally if $\dim H_2(U;\mathbb Q)<\infty$, then $H^2(U)=\operatorname{Hom}(H_2(U),\mathbb Z)$ embeds into a finite power of $\mathbb Z$ by evaluation on integral representatives of a rational basis. Choose a finite basis of this group. Its pairwise products generate a finitely generated abelian subgroup of $H^4(U)$, regardless of the rest of $H^4(U)$. In fixed invariant-factor coordinates, membership in the retraction set is existence of an integer vector solving the square equations and the one degree equation. This is computably enumerable. The finite constants are for the fixed manifold and marks, with no claim of uniform recovery from an arbitrary presentation at infinity. This proves Theorem 2. $\square$

