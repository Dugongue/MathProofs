# A one-unit border rank question with undecidable disk fillings

There is one fixed rational affine family of cubics on a five-dimensional real ball, taking just two consecutive border ranks, for which no algorithm decides the smaller possible maximum rank of a disk filling a given polygonal loop of minimum-rank forms. All hypersurfaces in the ball are smooth over the complex numbers. The result also holds if rank is replaced by a sufficiently accurate distance test. The disk is required to stay in the prescribed family. Testing the rank at a single parameter is a different problem.

We first give a more general realization. Throughout, complex border rank is allowed even at real inputs. Real border rank uses Euclidean limits of real decompositions, allowing signed coefficients in sums of powers. All parameter embeddings and the piecewise linear data defining the loops can be taken rational.

## 1. Prescribing successive rank levels

**Theorem 1.** Given polynomials $p_1,\ldots,p_s$ over the rationals in $q$ variables and a positive integer $d\ge 3$, there is an injective rational affine pencil of symmetric tensors $G(x)$ of order $d$ and an integer $R$ such that

$$
 \operatorname{brank}G(x)=\operatorname{brank}_{\rm sym}G(x)
 = R+\#\{i:p_i(x)\ne 0\}.
$$

The identity holds for complex parameters over the complex numbers. On real parameters both real ranks agree with these values as well. Every member is concise. On any prescribed bounded ball of parameters the projective hypersurfaces can all be required smooth, with the normalized family arbitrarily close in coefficients to a single sum of powers of a basis. The same numerical prescription is possible for ordinary rank of a symmetric matrix pencil, without the smoothness or conciseness condition.

**Proof.** Represent $p$ by a finite directed acyclic network whose path weights from a source to a sink sum to $p$. Use separate chains for each monomial with constant or variable edge labels and combine parallel edges by addition. With vertices in topological order let $A$ be identity minus weighted adjacency. It is unit triangular and $p=u^t A^{-1}v$ for the corresponding coordinate vectors. In

$$
 B=\begin{pmatrix}0&A&v\\ A^t&0&u\\v^t&u^t&0\end{pmatrix}
$$

the last Schur complement is $-2p$. Direct sums give a constant rank plus one for every nonzero polynomial. Include additional summands $\left(\begin{smallmatrix}0&1\\1&x_j\end{smallmatrix}\right)$ so that the affine dependence is injective. Call the result $Q$.

Apply [Cubic secant sections, Theorem 1](../CubicSectionsAndQuadraticFlows/Sections.md). For clarity, with $m$ rows of $Q$ the core has symmetric entries $T_{z^{d-1}c}=1$ and $T_{z^{d-2}x_i x_j}=Q_{ij}$, using $x_i$ here as form letters independent of the external parameters. Add the powers of the $3(m+2)$ basis elements constructed there with common positive weight $M$. The complex rank formula adds $3(m+2)+2$ to matrix rank by the exterior flattening and the smoothable algebra.

For the real upper bound diagonalize the nondegenerate quotient pairing over the reals with signs. Its algebra has unit, socle element $s$ killing the radical, and mutually orthogonal generators with squares $\pm s$. Deform one generator by $u^2=\pm s+t u$ for real nonzero $t$. This is associative on basis triples and $u^2/t^2$ is an idempotent splitting off a real factor. Its product with $u$ is $u$, and the complementary algebra has one fewer generator. The last dual-number algebra splits by deforming $s^2=t s$. Induction gives approximation by split real algebras. Reading the socle coefficient of the power of the algebra-valued linear form as in the cited proof gives a limit of real weighted powers. The complex lower bound applies, proving equality.

In basis coordinates the normalized form is $\sum y_i^d+T/M$. On the complex unit sphere some $|y_i|\ge N^{-1/2}$ for $N$ letters, so the gradient of the first term has norm at least $dN^{-(d-1)/2}$. The perturbing gradient is bounded uniformly by sums of coefficient bounds divided by $M$. Thus an effectively chosen positive integer $M$ works on any ball of given rational radius, and scaling the whole pencil by $1/M$ preserves its ranks. $\square$

**Theorem 2.** Every finite increasing filtration of nonempty finite simplicial complexes of dimension at most $k$ is realized up to simultaneous homotopy equivalence by the successive rank sublevels $R,\ldots,R+s-1$ of a single pencil as in Theorem 1 on a closed ball of real dimension $2k+1$, where $s$ counts the stages. All four ranks work. For the two complex ranks one can instead use a complex ball of complex dimension $2k+1$, with levels $R,R+2,\ldots,R+2s-2$. The equivalences commute with the inclusion maps. In either case the actual simplices sit in the sublevels by the same rational affine embedding on each simplex.

**Proof.** Place the vertices of the last complex at distinct rational points on the moment curve in dimension $2k+1$. Any at most $2k+2$ are affinely independent by Vandermonde. Hence the affine spans of any two simplices intersect precisely in the affine span of their common vertices, with empty intersection for disjoint simplices. The same holds after complexification. Choose a closed ball centered at zero containing all vertices in its interior.

Let $X_i$ be the union of the affine spans of all simplices at stage $i$, intersected with the ball. It strongly deformation retracts onto the geometric complex. On each span write the unique affine barycentric coordinates $\lambda_j$ and replace them by

$$
 \frac{|\lambda_j|}{\sum_l|\lambda_l|}.
$$

The denominator is nonzero, the definitions agree on all overlaps and straight interpolation stays in the span and the ball. This fixes the geometric simplex pointwise. The very same homotopy preserves every stage.

Over the reals use one polynomial per stage, the product over maximal faces of sums of squares of rational affine equations cutting out the corresponding spans. An empty equation list gives a zero sum. The stage polynomials vanish exactly on the indicated unions within the ball. A point first entering at stage $i$ fails precisely $i-1$ tests. Theorem 1 proves the assertion.

Over the complex numbers use the list of all products choosing one affine equation from each maximal span at that stage. A point outside every span has a nonvanishing product. For a stage equal to the entire space use the zero polynomial. To charge two units for failure of a whole list, express its polynomials as entries of one row $u^tA^{-1}V$ using a common source and separate sinks. Form the rectangular pencil

$$
 L=\begin{pmatrix} A&V\\u^t&0\end{pmatrix}.
$$

Its rank is the size of $A$ plus the zero-or-one rank of that row. Use $\left(\begin{smallmatrix}0&L\\L^t&0\end{smallmatrix}\right)$ for the stage and repeat the tensor construction. $\square$

## 2. The complexity of contracting loops

**Theorem 3.** For each fixed order $d\ge3$ there is a single pencil of smooth forms on a closed rational ball in five real parameters with just two consecutive ranks $R,R+1$ such that the following question is many-one complete for the computably enumerable sets. Given a rational polygonal loop from a fixed finite alphabet of based loops in the rank-$R$ set and their inverses, can it be filled by a continuous disk of maximum rank $R$? All four ranks give the same problem. With five complex parameters one obtains the same conclusion for the two complex ranks with values $R,R+2$.

Even without a prescribed loop, simple connectivity of the minimum locus is undecidable as the pencil varies in these same parameter dimensions.

**Proof.** Start with a computably enumerable complete set $E$ of positive integers. Take generators $a,b$ and relations $[a,b^n a b^{-n}]=1$ for $n\in E$. For $n$ outside $E$ that commutator is nontrivial. Indeed take the group with generators $a_i$ indexed by integers, imposing just pairwise commutations at distances in $E$, and form its semidirect product by the shift. Send $a$ to $a_0$ and $b$ to the shift. Within the base group the two letters $a_0,a_n$ generate a free group since killing all other letters retracts onto that free group. By the Higman embedding theorem the two-generator recursively presented group embeds in a finitely presented group. The two fixed image words suffice for the reduction. Trivial words in a finite presentation are enumerable by products of conjugates of relators.

Realize the finite presentation by a connected finite simplicial complex of dimension at most two, using a generator graph and triangulated mapping cylinders for the relator walks capped by disks. See also [the singular-locus construction](../CubicSectionsAndQuadraticFlows/Pinching.md). A single stage in Theorem 2 has precisely this fundamental group, with polygonal representatives from the rational generator graph. Both rank values occur since finitely many proper flats do not cover a ball. A boundary word fills at the minimum precisely when trivial, and always fills at the larger level by convexity. The variable-pencil assertion follows from Adian–Rabin undecidability of triviality of finite group presentations. All steps in passing from presentations to pencils are effective. $\square$

**Theorem 4.** The undecidable distinction for a fixed pencil persists with a positive gap in distance from the full ambient complex secant cone, and under uniformly small continuous errors in the tensor values. Moreover there is no recursive upper bound in word length on the number of triangles needed for piecewise affine minimum-rank fillings of all fillable words.

**Proof.** Let $X$ be the minimum locus in the parameter ball $B$. It is compact semialgebraic. By compatible triangulation it is a subcomplex, full after subdivision. It retracts from a relative open neighborhood $U$ in $B$ by normalizing the barycentric coordinates on its vertices where their sum is positive. Write $D(x)$ for the distance of the given tensor to the complex ordinary rank-at-most-$R$ **border** cone. This continuous function vanishes precisely on $X$, also when restricted to real parameters. The same holds for the symmetric cone. Shrink $U$ if necessary so its complement is nonempty. Choose rational $\eta>0$ such that both distances are greater than $4\eta$ on the compact complement.

For either distance and any continuous tensor-valued perturbation of sup norm below $\eta$, a trivial word still has a disk with distance everywhere below $\eta$. Every disk for a nontrivial word must leave $U$, hence attain distance above $3\eta$. Disks and loops are taken in the parameter domain and the perturbed tensor is evaluated along them. One may equally use the distance to the corresponding real border cone on real parameters, shrinking $\eta$ if needed. This argument requires only a fixed positive gap. It makes no assertion that an arbitrary perturbation preserves exact ranks.

A trivial edge loop admits a finite simplicial disk diagram, allowing degenerate triangles, by the edge-path description of the fundamental group. This gives a piecewise affine filling in $X$. If a recursive triangle bound existed, enumerate disk triangulations up to that bound with marked boundary subdivisions, allowing a further linear number of boundary splits for the input breakpoints. For each, existence of vertex images with the prescribed boundary and every affine triangle in $X$ is a sentence over the real closed field of reals. Use ordered boundary parameters for extra subdivision points and universal barycentric coordinates to test each triangle. Complex parameters use pairs of real coordinates. Quantifier elimination would decide the word problem, a contradiction. $\square$

## 3. A unique moving decomposition scheme does not decide filling

**Theorem 5.** In the cubic case the preceding fixed examples can be chosen so that each parameter has a unique shortest complex spanning scheme, even in three independent slots. The family of these schemes over the minimum level projects homeomorphically onto that level. The same filling problem is therefore undecidable for lifted loops of pairs consisting of a form and its unique minimum scheme. This remains true if the boundary data include the scheme explicitly. In the example over five complex parameters, before restriction to the ball, the incidence at the minimum length and the two secant sections can all be made equal as schemes over the parameter space, with their common scheme reduced.

**Proof.** Use [the four-point construction](Cubics.md) instead of the three added powers per basis element. Its rank formula replaces the additive shift $3(m+2)+2$ by $4(m+2)+2$. The real upper bound and the uniform smoothness proof still apply, since the core is unchanged and the added points are again a basis. The embedding of the core can be realized in rational coordinates by sending each basis letter to the sum of its four new letters. Conciseness and uniqueness in both models follow from Theorem 1 there.

At the minimum, $Q$ has constant rank. On charts with a fixed invertible pivot its vector quotient and socle algebra give a finite flat family by rational formulas. These families agree on overlaps, hence give a continuous inverse into the parameter space times the Hilbert scheme of points with its complex topology. The forward map is projection. Over a real parameter ball we use the same complex Hilbert scheme. On each boundary segment the pivot charts and the core multiplication equations, together with the fixed extra points, describe the lift explicitly. In fact the Schur pivots from the network suffice throughout the minimum locus. A disk in the minimum level lifts by this section, and a disk of such pairs projects to a disk there.

For the last assertion in the complex construction, use generators of the intersection of the rational affine ideals of the maximal spans, in place of all products. Such generators can be obtained by elimination, using the intersection of two ideals $I,J$ as the contraction of $tI+(1-t)J$ in a fresh variable. The equality follows by evaluating at zero and one and by writing a common element as the sum of its two weighted copies. Formation of the intersection commutes with field extension. Its ideal is radical, as an intersection of primes. Use the single row for these generators and the rectangular linearization of Theorem 2. The rank formula is unchanged and [Cubic rigidity, Theorem 3](Cubics.md) now identifies the incidence and both sections with the prescribed reduced union, even on nonreduced test bases. $\square$
