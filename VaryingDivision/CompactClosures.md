# Algebraic closures of maximal compact intersections

In a finite-type algebraic family of complex vector extensions of abelian varieties, the **Zariski closures** of intersections of algebraic sets with translates of maximal compact subgroups have uniformly bounded degree. This holds also for the Zariski closures of their graphs of complex conjugation, and these admit a more precise description by components of algebraic intersections. We prove an analogous real statement first.

We use dimension tests in the spirit of [Habegger and Pila, Section 6](https://arxiv.org/abs/1409.0771), allowing arbitrary vector extensions, real logarithmic subspaces, and varying ambient groups. Compare [Kirby, Theorem 4.6](https://arxiv.org/abs/0708.1352) in the semiabelian setting and the finite-direction question in [the universal mixed setting of the anonymous project *gln*](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ZilberPink/UniversalFamily/Statement.lean). The result concerns the actual closures of compact intersections. No effectivity or arithmetic finiteness assertion is made.

## 1. Statement over the reals

Let
$$
 0\longrightarrow V\longrightarrow G\xrightarrow{\pi} A\longrightarrow 0
$$
be a vector extension of an abelian variety over $\mathbb R$. Write $K\subset G(\mathbb R)$ for the maximal compact subgroup, allowing all components. For a real abelian subvariety $B\subseteq A$ let $C(B)\subseteq G$ be its smallest connected algebraic lift and put
$$
 b=\dim B,\qquad l_B=\dim C(B)-b .
$$
We use complex algebraic dimension after base change, and take Zariski closures in complex varieties. In particular a real-defined variety of dimension $d$ has real manifold dimension $d$ at smooth real points.

**Theorem.** Let $X\subseteq G$ be a closed real algebraic set and $u\in G(\mathbb R)$. There is a decomposition of
$$
 Y=X(\mathbb R)\cap(u+K)
$$
into finitely many connected real analytic manifolds $M$ such that the following conclusions hold. Put $a=\dim_{\mathbb R}M$ and $D=\overline M^{\rm Zar}$.

1. There is a real abelian subvariety $B\subseteq A$ such that the smallest algebraic coset containing $D$ is $x+C(B)$ for $x\in M$. We have the equality
$$
 \dim D=a+l_B .
 \tag{1}
$$
2. The variety $D$ is irreducible and is the closure of an irreducible component of
$$
 S\cap(x+C(B))
 \tag{2}
$$
where $S$ belongs to a finite stratification of $X$ into smooth locally closed real algebraic varieties, chosen independently of $u$. In particular $D$ is generically transverse at real points of $M$ to the compact translate inside this coset.
3. In a finite-type algebraic family of these data the number of pieces and the degrees of the $D$ are uniformly bounded. The $B$ come from finite lists over finite covers of locally closed pieces of the group parameter space, after complexification. With a fixed group there is a single finite list over the whole family.

We use algebraic families with smooth separated group schemes of finite type in the indicated extensions. Degree bounds are relative to fixed projective embeddings of the abelian varieties and locally closed projective-space embeddings of the groups, on finitely many base pieces as needed. Such embeddings exist after stratifying by spreading from the generic fibres. Degrees of locally closed sets refer to their projective closures. All assertions are qualitative.

## 2. Compact directions

The minimal lift $C(B)$ exists by [Formal directions, Section 1](FormalDirections.md). It is defined over $\mathbb R$ by uniqueness. One takes the joint kernel in $\pi^{-1}B$ of all additive characters to the vector group of dimension one. Indeed these characters are determined by their linear restrictions to $V$. The quotient by any connected subgroup projecting onto $B$ is a vector group, proving minimality.

The maximal compact subgroup of $G(\mathbb C)$ projects isomorphically as a real Lie group to $A(\mathbb C)$. The periods project isomorphically to those of $A$ by contractibility of the vector kernel. Their real span projects isomorphically to the Lie algebra of $A$ regarded as a real vector space. Exponentiating this span gives the claimed compact group with quotient a real vector group. Taking conjugation fixed points gives $K$ projecting isomorphically to $A(\mathbb R)$. Functoriality gives
$$
 k\in K,\quad\pi k\in B(\mathbb R)\quad\Longrightarrow\quad k\in C(B)(\mathbb R),
 \tag{3}
$$
by applying the same assertion to $C(B)$. In particular for every real connected algebraic subgroup $H$,
$$
 \dim_{\mathbb R}(U\cap\mathfrak h)=\dim\pi H ,
 \qquad U=\operatorname{Lie}K,\quad\mathfrak h=\operatorname{Lie}H(\mathbb R).
 \tag{4}
$$
Throughout, connected algebraic subgroups are geometrically connected. We use lower-case fraktur letters for real Lie algebras.

## 3. Stratification and the exact dimension

Stratify $X$ into smooth locally closed real algebraic strata $S$ such that
$$
 T_y S\xrightarrow{\text{translation}}\mathfrak g_{\mathbb C}
              \longrightarrow \mathfrak g_{\mathbb C}/U_{\mathbb C}
 \tag{5}
$$
has constant rank on each stratum, also at complex points.

This is obtained by passing to smooth open parts of constant rank and repeating on the complement. It can be done in a finite-type family with the linear subspace treated as an extra Grassmannian parameter. For instance over the generic point of each irreducible parameter variety perform the finite stratification, spread the strata and shrink the base so smoothness, dimensions, covering, disjointness and ranks persist fibrewise. Noetherian induction finishes. One may take strata of pure dimension.

Take the connected components $M$ of $S(\mathbb R)\cap(u+K)$. These are real analytic manifolds by the constant rank theorem in local logarithmic coordinates. For each $x\in M$ the complex germ
$$
 S(\mathbb C)\ \cap\ (x+\exp U_{\mathbb C})
 \tag{6}
$$
using only the local exponential near zero is smooth of complex dimension $a=\dim_{\mathbb R}M$. Indeed the differential of a local logarithm is the translation identification of tangent spaces. This germ is the complexification of the real manifold germ. The complex Zariski closure $D$ of $M$ is irreducible by the identity theorem on a connected real analytic manifold. It is also the Zariski closure of the complex germ at any $x\in M$ by analytic continuation.

Let $H$ be the algebraic subgroup generated by $D-x$ and $B=\pi H$. The group is connected by irreducibility, and real-defined since $M$ consists of real points. By (3) all differences of points in $M$ belong to $C(B)$, so
$$
 H=C(B).
$$
For $a=0$ we have a single point and $H=B=0$, so (1) is immediate. For $a>0$ the Ax inequality with rank term, [Local dimension and algebraic excess, Section 1](CompactExcess.md), applied to the germ (6) gives
$$
 \dim D\ \ge\ a+\dim H-\dim(U\cap\mathfrak h)=a+l_B .
$$
In taking the formal germ one obtains the same Zariski closure by injectivity of Taylor expansion on the smooth analytic germ.

For the opposite inequality we give a useful stronger fact. Suppose $J\supseteq H$ is any real connected algebraic subgroup and $Z$ is any irreducible subvariety of $S$ lying in $x+J$ and containing $D\cap S$. Here and below a subvariety of a stratum is taken relatively closed in that stratum. By the complex analytic dimension theorem applied inside $x+J$, intersecting $Z$ locally with $x+\exp(U_{\mathbb C}\cap\mathfrak j_{\mathbb C})$ at $x$ gives dimension at least
$\dim Z-\dim J+\dim\pi J$. This intersection lies in (6), so
$$
 \dim J-\dim Z\ \ge\ \dim\pi J-a .
 \tag{7}
$$
Taking $J=H$ proves (1), and shows that $D\cap S$ is a component of (2). At any smooth point of $D$ on $M$, its tangent space meets the translated compact tangent in exactly $T_x M$ by inclusion in $S$ and the constant rank condition. Equality (1) gives transversality there.

For later use put
$$
 d=\dim D,\qquad \delta=\dim H-d=b-a .
$$
Inequality (7) is **strictly larger than $\delta$ on its right** whenever $\pi J$ strictly contains $B$. Enlarging only the vector part need not give such a strict gain.

## 4. Real subspaces and dimension tests

To extract the actual $B$ in (1) uniformly, work for now with an arbitrary smooth real algebraic stratum $S$ in $G$ and a real $x\in S$. For a real linear space $L\subseteq\mathfrak g$ let
$$
 a_x(L)=\dim_{\mathbb R,x}\big(S(\mathbb R)\cap(x+\exp L)\big),
 \qquad \alpha_x(L)=\dim L-a_x(L)
$$
using the local exponential germ. Use the real dimension of the set, measured by smooth pieces arbitrarily near $x$.

Use the following tests.
$$
\begin{array}{ll}
 {\rm (i)} & \alpha_x(L')>\alpha_x(L)
              \quad\text{for every } L'\supsetneq L,\\
 {\rm (ii)}& a_x(F)<a_x(L)
              \quad\text{for every } F\subset L
                \text{ with } d\pi F\subsetneq d\pi L .
\end{array}
 \tag{8}
$$

**Claim.** If $L$ passes the tests, $d\pi L$ is the Lie algebra of a real abelian subvariety.

We first prove a property of (i) alone. Suppose $F\subseteq L$ and $a_x(F)=a_x(L)$. Choose a connected real analytic piece $N$ of dimension $a_x(F)$ in the local intersection for $F$, with $x$ in its closure. Use a small relatively compact coordinate ball and real subanalytic stratification to do this. Its complex Zariski closure relative to $S$, denoted $Z$, is irreducible, real-defined and contains $x$. Let $J$ be the connected algebraic group generated by $Z-x$, defined over the reals.

At a point of $N$ use the complexification of the smooth analytic piece. Its algebraic closure is again $Z$ within $S$, and logarithmic differences are in $F_{\mathbb C}$. The rank inequality of [Local dimension and algebraic excess](CompactExcess.md) gives
$$
 \dim Z\ \ge\ a_x(F)+\dim J-\dim(F\cap\mathfrak j).
 \tag{9}
$$
For dimension zero take $N=\{x\}$ and $J=0$. The real local dimension of $Z$ at $x$ is $\dim Z$ even when $x$ is singular. Indeed smooth real points of $Z$ occur on $N$ arbitrarily near $x$ by Zariski density of each nonempty relatively open part of $N$.

Consequently $a_x(L+\mathfrak j)\ge\dim Z$ since $Z\subseteq x+J$. From (9) and $F\subseteq L$ we get
$$
 \alpha_x(L+\mathfrak j)\le \alpha_x(L).
$$
Test (i) forces $\mathfrak j\subseteq L$. Now $\dim Z\le a_x(L)=a_x(F)$, so (9) gives
$$
 \mathfrak j\subseteq F,\qquad \dim Z=a_x(L).
 \tag{10}
$$
Taking $F=L$ yields $a_x(\mathfrak j)=a_x(L)$. By (ii) we get $d\pi L=d\pi\mathfrak j$, proving the claim.

## 5. Recovering the exact projected group

Return to $M,D,H,B$ of Section 3. Take $x\in M$ smooth on $D$ and on no other component of $S\cap(x+H)$ than $D\cap S$. Such a point exists since the coset is constant on $M$ and $M$ is Zariski dense in $D$. Then
$$
 a_x(\mathfrak h)=d,\qquad \alpha_x(\mathfrak h)=\delta .
$$

We will use this observation. If $Z\subseteq S$ is an irreducible subvariety through $x$, contained in $x+J$ for a real connected algebraic $J\supseteq H$, and
$$
 \dim J-\dim Z\le\delta ,
 \tag{11}
$$
then $D\cap S\subseteq Z$. Indeed the dimension of $Z\cap(x+H)$ at $x$ is at least
$$
 \dim Z-(\dim J-\dim H)\ \ge\ d .
$$
The only available component of dimension at least $d$ through $x$ is $D\cap S$, proving the inclusion. By (7) we then have equality in (11) and $\pi J=B$.

Choose $L\supseteq\mathfrak h$ of largest dimension subject to $\alpha_x(L)\le\delta$. It passes (i). Apply (10) first with $F=L$, obtaining $Z$ and its generating group $J_0$ with $\mathfrak j_0\subseteq L$, $\dim Z=a_x(L)$. Use $J=H+J_0$. Then
$$
 \dim J-\dim Z\le\dim L-a_x(L)\le\delta.
$$
By the observation, equality holds throughout and $\pi J=B$. In particular
$$
 L=\mathfrak j,\qquad d\pi L=\operatorname{Lie} B(\mathbb R).
$$

For every $F\subseteq L$ with $a_x(F)=a_x(L)$ repeat (10). The resulting $Z_F$ is contained in $x+J$ with the same dimension as $Z$, since its generating group has Lie algebra in $F$. Thus (11) implies $D\cap S\subseteq Z_F$. Hence the generating group of $Z_F-x$ contains $H$, giving $\mathfrak h\subseteq F$ and $d\pi F=d\pi L$. This proves (ii). The two tests therefore recover the exact projected direction of each piece, even if optimizing requires extra vertical directions.

## 6. Uniformity in families

All definability here is in the o-minimal structure $\mathbb R_{\rm an,exp}$. The real compact subgroups and their Lie algebras are definable in families by the period description in Section 2 and [Uniform counting, Section 1](UniformCounting.md), applied after complexification. Indeed the latter supplies definable logarithms and period bases, and one tests membership in the real span of the periods. Thus the strata of Section 3, with $U$ among their parameters, and the real intersections on those strata form definable families. Their numbers of connected components are uniformly bounded.

The tests (8) are also definable. For the local logarithm use small real semialgebraic coordinate balls at the identity with inverses of the chart maps depending semialgebraically on the parameters. This follows by relative étale coordinates, shrinking the balls fibrewise by semialgebraic choice. Integrating the invariant differential along the images of radial segments gives a definable local logarithm by [Cluckers and Miller, Theorem 1.3](https://arxiv.org/abs/0911.4373), as in the cited counting argument. Shrink to an injective neighborhood by definable choice. Translate back by $x$ and impose membership in the indicated linear subspace. Local real dimensions are definable, and the quantifiers in (8) range over Grassmannians.

It follows that the projected Lie algebras of all passing subspaces constitute a definable family. For fixed $A$ they lie in a countable set since complex abelian subvarieties are determined by their rational period subspaces. Thus only finitely many occur by o-minimality, also if $X$ or the extension varies.

For varying $A$ we explain why even the degrees of the abelian subvarieties are uniformly bounded. Work where $A$ has a fixed relative projective embedding, and stratify the algebraic base into smooth pieces. The family of passing projected Lie algebras, complexified, is a definable set with finitely many connected components. On this set the dimension and degree of the corresponding abelian subvariety are locally constant. To see this, locally trivialize the period lattices of the complex family. One can use the integral first homology local system of the smooth proper family, integrating invariant differentials, or locally lift a lattice basis by the inverse function theorem for the relative Lie exponential. In the resulting continuous real coordinates each Lie subspace is spanned over $\mathbb R$ by a rational subspace. As the Lie subspaces vary continuously on the parameter set of pairs consisting of a fibre and a subspace, they are constant in these coordinates on any connected neighborhood by countability. Such neighborhoods exist locally by definability of the parameter set.

The period sublattice is the full lattice in the indicated subspace. Its degree for the chosen embedding is obtained by pairing the appropriate power of the hyperplane class with the fundamental class of the corresponding subtorus. Both classes are locally constant in these homology coordinates, the first because the line bundle is relative and the second by the fixed sublattice with complex orientation. This proves the degree assertion.

There are thus finitely many Hilbert polynomials, by Riemann–Roch on abelian varieties with trivial tangent bundle. The relative Hilbert schemes give finite-type parameter spaces for the corresponding complex abelian subvarieties. Here one restricts to smooth connected fibres containing zero and closed under the group operations, all constructible conditions. The maps to the base are quasi-finite by countability of the fibres. They may be stratified into finite covers of locally closed pieces, by spreading over dense opens of image closures and Noetherian induction. This gives the asserted finite algebraic lists.

For each such family $B$, the minimal lifts $C(B)$ are also algebraic in families after further stratification. One direct verification uses the extension class of $\pi^{-1}B$ as the linear map
$$
 V^\vee\longrightarrow H^1(B,\mathcal O_B)
$$
classifying its one-dimensional pushouts. This varies algebraically since it is the class of the underlying vector torsor and coherent cohomology commutes with base change here, or one can shrink to ensure base change and use induction. Its kernel consists precisely of restrictions of additive characters. Such a character exists exactly when the corresponding pushout splits, by retracting its vector kernel. Thus the dimension of the minimal lift is constant on rank strata. Spread the generic minimal lift over a dense open where it maps onto $B$ and has this dimension. It is then minimal in every fibre there. Noetherian induction proves the assertion.

All intersections in (2) consequently belong to finite-type algebraic families, including arbitrary translation parameters. The degrees of closures of their components are uniformly bounded. For instance use finitely many projective coordinate charts and write each locally closed condition as equations with inequations. Taking the open part keeps only components meeting it, and the degrees of components of the equations are bounded by Bézout. This completes the proof of the theorem. $\square$

## 7. Complex groups

Let $G$ now be a complex vector extension of an abelian variety $A$, with $X\subseteq G$ closed and $K\subseteq G(\mathbb C)$ maximal compact. Take restriction of scalars to $\mathbb R$ in the theorem. Its complexification is
$$
 G\times\overline G\ \longrightarrow\ A\times\overline A ,
$$
with the real points given by the conjugation graph. Thus the pieces of
$$
 \{(x,\overline x):x\in X(\mathbb C)\cap(u+K)\}
$$
have closures described by (1)–(2), with $B\subseteq A\times\overline A$ stable under conjugation exchanging the factors. In particular when $G=E(A)$ is the universal vector extension, $C(B)=E(B)$ and $l_B=\dim B$. For a piece of real dimension $a$ the exact formula becomes
$$
 \dim_{\mathbb C}D=a+\dim_{\mathbb C}B.
$$
The minimal lifts in this case follow from the description by coherent cohomology in [Formal directions](FormalDirections.md), using additivity of universal extensions under products.

In families over a complex base the restriction of scalars uses the parameter paired with its conjugate after complexification. Projecting the closures to the first factor and taking Zariski closures gives the closures of the original pieces in $G$. These also have uniformly bounded degrees. For instance take the graphs of the projections on the varieties in (2), a finite-type family. Their component closures have bounded degrees in a Segre embedding. The degree of a projected image closure is bounded by the graph degree, by intersecting with general hyperplanes in the image and then complementary hyperplanes on the graph. Since the number of pieces is bounded, the degree of the whole Zariski closure is uniformly bounded. The same argument applies if one keeps any union of pieces, in particular an individual connected component of the compact intersection.

This describes algebraic closures without requiring a specified bound on their dimensions. For dimension bounds on the projected directions in universal vector extensions see [Maximal compact intersections](CompactIntersections.md) and [Local dimension and algebraic excess](CompactExcess.md). These proofs are informal.
