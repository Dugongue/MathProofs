# Exact equations for the periods of a finite list of abelian varieties

**Conditional written theorem.** Given abelian varieties over embedded number fields, compute generators of the ideal over $\overline{\mathbb Q}$ of all polynomial relations among the entries of their full degree-one period matrices. Rational Betti bases and algebraic de Rham bases are used. The algorithm can construct the bases or accept specified ones in the presentations below. Thus it decides polynomial identities and computes transcendence degrees for arbitrary sublists and rational expressions with nonvanishing denominators. It uses neither a numerical zero threshold nor an oracle for the Hodge conjecture.

The inputs from OpenAI's December 12 manuscripts are the [period orbit bound](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Monodromy-and-algebraic-relations-among-periods-December-11-2026/build/main.tex#L3210-L3224) and [Mumford–Tate comparison](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-Mumford-Tate-conjecture-for-abelian-varieties-December-11-2026/build/main.tex#L109-L116) at $2$ and $3$ for the product. These general results are outside the [listed comparator scope](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/docs/382.md). The proof below is conditional on their validity.

## Two realizations of a finite tensor list

Pass to the product $A$ over a common number field. Put $V=H^1_B(A,\mathbb Q)$, $D=H^1_{\rm dR}(A/\overline{\mathbb Q})$, and write $P:D_{\mathbb C}\to V_{\mathbb C}$ for the integration matrix. The direct sum bases come from the given factors. A point factor contributes no entries.

We first compute a finite list of pairs $(t_D,t_B)$ in balanced tensor constructions with the following properties.

* $P(t_D)=t_B$, with the induced dual action on dual factors.
* The **full** common stabilizer of the $t_B$ inside $\operatorname{GL}(V)$ is the Mumford–Tate group $G$.

For the first property enumerate motivated expressions for Hodge classes on all powers of $A$. By [André's theorem](https://jmilne.org/math/articles/HAV.pdf), these exhaust the Hodge classes. The expressions use smooth projective auxiliaries, algebraic cycles, products, projections and Lefschetz involutions. It suffices to enumerate data over the algebraic numbers. Complex auxiliary data spread over a connected base over $\overline{\mathbb Q}$ on which the families are smooth projective and cycles flat, after shrinking. Cycle classes, cup product, polarization, the inverse Lefschetz maps and pushforwards commute with parallel transport. The class on the constant target is locally constant and thus stays the same at an algebraic point.

Project to the $H^1$ slots of the Künneth decomposition in $H^{2r}(A^{2r})(r)$ and identify $r$ slots with dual factors by a polarization $V(1)\simeq V^\vee$. Do this in both realizations. The Tate twists cancel upon passage to the balanced tensors. The construction gives comparison-compatible pairs and all balanced rational Hodge tensors occur. These suffice to cut out $G$ by the tensor stabilizer characterization, since weight scalars exclude unbalanced invariants.

## Effective evaluation without integrating a period

We give details of the simultaneous computations, since Betti coordinates alone would only determine the group and would lose the translate on which the relations are evaluated.

In Betti cohomology use oriented semialgebraic triangulations and rational simplicial cochains. Maps can be evaluated using their graph classes and Poincaré duality. A cycle class is obtained by triangulation respecting the algebraic subset and the complex orientation of its smooth locus. The singular locus of an irreducible cycle has real codimension at least two and does not obstruct the top fundamental cycle.

In algebraic de Rham cohomology use the Čech–de Rham total complex of a finite affine open cover, with coefficients over $\overline{\mathbb Q}$. Intersections are affine on a separated variety. Regular differential forms there are effectively presented by polynomial modules with localization, so the cochains are enumerable and equality, differential, restriction and cup product are effective. In particular a claim that a cocycle is a coboundary admits a finite searchable witness. For maps one refines the source cover by finitely many affine opens subordinate to the inverse images, and uses the comparison maps from both covers to this refinement. Such refinements can be obtained by principal opens.

For each smooth projective connected auxiliary variety $X$ of dimension $n$ let $\eta$ be the de Rham hyperplane class, computed by logarithmic differentials of transition functions in the algebraic Chern class convention. Normalize the top trace by $\int_X\eta^n=\deg X$ in the algebraic convention. The degree is obtained from the Hilbert polynomial. The top cohomology is one-dimensional. Hence the trace of an arbitrary top cocycle $u$ can be found by enumerating $a$ and a cochain $b$ until
$$
u-a\eta^n=db .
$$
The trace is $a\deg X$. Treat disconnected varieties componentwise.

The Betti numbers give the required basis lengths by comparison. Search for cocycles in complementary degrees whose matrix of top cup traces is nonsingular of the required size. Poincaré duality guarantees termination and certifies both bases. Coordinates of all subsequent classes follow by the same pairings. Given other bases by cocycles, their change-of-basis matrices are computed this way. This procedure needs no a priori degree bound on the cochains.

Pullbacks are computed on the complexes and proper pushforwards between smooth projectives by trace adjunction. For a singular irreducible cycle take a smooth projective resolution and push forward the unit along its map to $X$. Such resolution data can be found by enumerating projective models and morphisms with certificates of birationality on dense opens, by resolution in characteristic zero. The result is the cycle class because the generic degree is one. Lefschetz involutions are computed by primitive decomposition and linear algebra. The usual comparison sends the algebraic hyperplane class to $2\pi i$ times the Betti class, with the matching choice of Chern convention. Thus all these comparisons respect the indicated Tate twists. In particular algebraic adjunction gives the proper comparison after twisting by the relative codimension. Passing to the balanced tensors above leaves no unknown factor of $2\pi i$.

## A stopping rule that removes all extra components

For each initial segment form its stabilizer $H$ in $\operatorname{GL}(V)$ by polynomial equations. Compute dimension and geometric connectedness by elimination and decomposition over $\overline{\mathbb Q}$. Every such $H$ contains $G$. The descending chain eventually reaches $G$ by Noetherianity. We need to recognize a sufficient stage.

Compute lower bounds from the Galois action on $A[3^k]$, using exact number-field arithmetic on the finite division fields. For each image matrix congruent to $I$ modulo $3$ compute its logarithm modulo $3^k$. The terms of degree $j$ have valuation at least $j-v_3(j)$, and changing lifts affects that term only at valuation at least $k+j-1-v_3(j)$. Nonzero minors modulo $3^k$ of the matrix of vectorized logarithms give lower bounds on the Lie dimension. Indeed each finite matrix lifts to the image, and logarithms near the identity lie in the Lie algebra of its Zariski closure. Conversely [Bogomolov's openness theorem](https://www.math.ru.nl/~bmoonen/Papers/FMMTC.pdf#page=34) guarantees that such logarithms span that algebra. A nonzero maximal minor eventually appears at finite precision. Bases may be chosen compatibly by lifting. Dualization does not change the dimension.

Under the comparison at $3$ the lower bounds converge to $\dim G$. Dovetail until $H$ is geometrically connected and its dimension equals a certified lower bound. This occurs since $G$ is connected. At that stage $H=G$. Equality of dimensions without connectedness would leave a possible finite ambiguity.

## The ideal

In the matrix variable $X$ impose
$$
X(t_D)=t_B
$$
for all selected pairs, using inverse transpose on dual slots and adjoining a variable $u$ with $u\det X=1$. The complex solution set is exactly $G(\mathbb C)P$. Indeed $P$ solves the equations and $XP^{-1}$ fixes the Betti tensors for every other solution. Every polynomial relation on $P$ over the algebraic numbers vanishes on this entire orbit by the period orbit bound and the comparison at $2$. The reverse inclusion holds because $P$ lies on it.

Taking the radical and eliminating $u$ computes the desired relation ideal in affine matrix space, including all relations on the Zariski closure. This also shows why evaluating any individual period numerically is unnecessary. For rational expressions, first test denominators by ideal membership, then introduce variables for the expressions and inverse denominators and eliminate the original coordinates. The resulting prime ideal gives the exact transcendence degree by its dimension.
