# Joint limits of global stable quotients

A single coordinate of a quotient, sampled at two algebraic points, can have dense values at each point separately while the set of possible simultaneous limits encodes an arbitrary decision problem at the first analytic level.

## Statement

Use the real identity component $T=E(\mathbb R)^0$ of
$$
 E: y^2=x(x-1)(x-3).
$$
Give it the effective compact metric structure of a real projective algebraic circle, for example by embedding a projective point as its orthogonal projection matrix. Call a closed set **effectively closed relative to the halting problem** if a program with a halting oracle enumerates basic balls covering exactly its complement.

**Theorem.** For each $d\ge 1$ there is one family of stable bundles over a fixed smooth polarized simply connected projective surface over $\mathbb Q$, parametrized by
$\mathbf P^1\times B$, where $B=E\times\mathbf P^1$. Fix a fibre Hilbert polynomial, a morphism from the relative Quot scheme to $E$, and $d$ real algebraic points of $B$. There is a computable sequence of integer parameters with these properties.

1. At every parameter there are infinitely many global quotients over $B$. The schemes parametrizing these sections are discrete unions of reduced rational points. The relative Quot space at each selected parameter is smooth and geometrically integral as an absolute variety. Each possible geometric target on the surface is slope-stable.
2. Evaluate each global quotient at the $d$ points and apply the same morphism to each value. The resulting set $A\subset T^d$ is Zariski dense in $E^d$. As the parameter varies, its sets of accumulation points are **exactly the nonempty closed subsets of $T^d$ effectively closed relative to the halting problem**. A parameter effectively determines an index for the oracle enumeration of the complement. In the reverse direction an index for an oracle program suffices to compute a parameter without an oracle.
3. For $d=2$ a computable subsequence has both individual evaluations dense in $T$ at every index. Nevertheless, whether the ordinary closure $\overline A$ has an uncountable fibre over the identity in its first coordinate is lightface $\Sigma^1_1$-complete under computable many-one reductions. The fibre in the negative case can always be taken countable and the one in the positive case has cardinality continuum.

Here accumulation requires distinct evaluation vectors. Repeated witnesses at the same vector contribute only once. All closures except the explicit Zariski closure are metric closures.

## A dense cyclic subgroup with algebraic generator

Choose successively odd primes $q_i>48$, each avoiding the prime divisors of all previous $q_j(q_j-16)(q_j-48)$. Take $P_i$ with $x=q_i/16$ and positive real $y$. These points lie on the unbounded branch, hence in $T$. They have infinite order. Indeed the duplication formula
$$
 x(2P)=\frac{(x(P)^2-3)^2}{4x(P)(x(P)-1)(x(P)-3)}
$$
decreases the 2-adic valuation of a rational negative-valuation abscissa by two. Their square classes $q_i(q_i-16)(q_i-48)$ are independent by the new prime at each step. A Galois automorphism can therefore negate just one point. Subtracting conjugate relations proves that $\sum a_i P_i=O$ for integer coefficients forces every $a_i=0$.

Under a circle group identification $T\cong\mathbb R/\mathbb Z$, this excludes every nontrivial character annihilating $P=(P_1,\ldots,P_d)$. By Kronecker's theorem the positive multiples of $P$ are dense in $T^d$, as is every tail. We can search effectively for unused multiples in any prescribed nonempty basic ball by arithmetic with real algebraic numbers. No effective period computation is needed.

## Which limits can a computably enumerable set produce?

Take any uniformly enumerable subset of these multiples. Its accumulation set is closed relative to the halting oracle in the effective sense above. Enumerate balls meeting only finitely many distinct outputs. For each proposed bound the oracle decides whether a larger finite list of distinct hits ever occurs. These balls cover exactly the complement.

Conversely let $F$ be given by an oracle enumeration of its open complement. For a closed rational box $D$ in the ambient matrix coordinates the test
$$
 D\cap F\ne\varnothing
$$
is uniformly $\Pi^0_2$. Indeed disjointness is witnessed by a finite cover of $D\cap T^d$ from that enumeration, testable by real closed field elimination. Existence of such a finite oracle computation is $\Sigma^0_2$ by guessing its transcript and halting witnesses for positive answers, then universally checking negative answers. Write the displayed predicate as $\forall k\,\exists t\,R(D,k,t)$ with computable $R$.

Subdivide a fixed bounding cube into closed dyadic boxes, keeping the parent relation even on shared boundaries. At depth $n$, allow a box meeting the torus to act once when for every ancestor $D$, itself included, and every $k\le n$, a witness $t$ has appeared. Dovetail the searches. On acting, emit a fresh positive multiple within $2^{-n}$ of the box. Also skip the first $n$ multiples. Density ensures termination. Every point of $F$ has arbitrarily fine boxes that act. Conversely, for a convergent sequence of distinct emitted points the depths tend to infinity. Thin to a subsequence with successively constant ancestors by finite branching. Every ancestor on the resulting branch passes all tests, hence meets $F$. Shrinking diameters and closedness put the limit in $F$.

For uniform nonemptiness apply the following normalization to every oracle program. Start with the whole torus and accept each enumerated open ball only if its removal leaves a nonempty compact remainder, as decided by real closed field elimination on the finite list so far. Compactness ensures a nonempty intersection. Valid nonempty inputs are unchanged. Infinitely many distinct outputs occur for every index.

We also require Zariski density, even when $F$ is a singleton. At each action of depth $n$ emit a finite additional batch in the same neighborhood, using only fresh multiples, so that evaluation is injective on restrictions to $E^d$ of multihomogeneous forms of multidegree $(n,\ldots,n)$ modulo forms vanishing identically. This is an effective finite rank test by the plane cubic equations and algebraic arithmetic. A batch exists since every relatively open torus patch is Zariski dense. Indeed it contains a product of real arcs, and on each curve an infinite set is Zariski dense. The available tail is dense in the patch, so point evaluations there span the full dual of this finite-dimensional space. The same accumulation proof applies since each box contributes only finitely many points. Arbitrarily large tested degrees suffice by multiplying a putative nonzero restriction by suitable coordinate powers.

## Implementing the enumeration by stable quotients

The geometric input is the written proof [Undecidable existence of a global quotient in a smooth family of stable bundles](../UniversalRank/Geometry.md), Theorems A and B and Sections 10–12. We use its construction with a specified witness coordinate. Its implementation of a polynomial $f(e,m_1,\ldots,m_l)=0$ over the integers has a blowdown to the product with $E^{l+2}$. On every global section the elliptic outputs as functions of $(p,s)\in B$ are precisely
$$
 ([e]p,[m_1]p,\ldots,[m_l]p,p),
$$
one section for each integer witness tuple. Its identification with the relative Quot scheme supplies the required morphism by projection to the second output. The construction also provides simultaneous local quotients on the two opens deleting respectively $(O,0)$ and $(O,\infty)$. The proof here relies on that realization theorem as a written input.

Let $W_j$ be the positive integers emitted by the normalized algorithm for program $j$. Use the Davis–Putnam–Robinson–Matiyasevich theorem on the enumerable relation in $(e,m_1)$
$$
 e=2^h(2j+1),\quad h,j\ge0,\qquad m_1\in W_j .
$$
The auxiliary variables can be integral by using four squares for nonnegative witnesses. Apply the geometric construction once to this polynomial. All but finitely many parameter fibres are smooth and geometrically integral. Fix $h$ large enough to miss the exceptional integer values on the whole progression, possible after the family is fixed. This fixed bound is a constant in the reduction. At $(P_i,1)$ the evaluation is exactly $[m_1]P_i$. This proves the first two assertions.

## Dense marginals with an analytically complete fibre

Fix an algebraic point $a\ne O$ in $T$. For a uniformly computable tree $U$ on the natural numbers, form a closed subset $K_U$ of binary sequence space by parsing consecutive blocks
$$
 1^n 0 b,\qquad b\in\{0,1\}.
$$
At every completed block require that the list of completed integers belongs to $U$. Violations are effectively open. Streams with only finitely many blocks are countable, since after the last block they must be all ones. An infinite path gives continuum many streams by the free bits. Thus $K_U$ is uncountable exactly when $U$ has an infinite path.

Embed binary sequence space effectively into a real arc of $T$ by using ternary Cantor digits for $x-4$ and the positive square root for $y$. Write $L_U$ for the image of $K_U$. It is effectively closed by the nested finite unions of compact arcs from valid prefixes. Use the preceding construction with
$$
 F_U=(T\times\{a\})\cup(\{a\}\times T)\cup(\{O\}\times L_U).
$$
Both projections of the closure are full. No emitted vector has first coordinate $O$, since $P_1$ has infinite order. Consequently the fibre of the closure there is exactly $\{a\}\cup L_U$. The tree indices can be taken in a standard enumeration of primitive recursive trees with padding, so the chosen program indices can be strictly increasing.

Ill-foundedness of such trees is $\Sigma^1_1$-complete by the recursive tree normal form. For the upper bound, an uncountable compact fibre contains a Cantor set. Equivalently one can guess a binary tree of closed balls of shrinking diameters with disjoint siblings, nested along branches, all meeting the fibre. Meeting a closed ball in the fibre is arithmetic by compactness and arbitrarily close emitted approximations to both the ball and the required first coordinate. Equivalently use the explicit description $\{a\}\cup L_U$ above. This proves the classification.

In particular the fibre test and polynomial-system solvability over $\mathcal O(\mathbb C^2)$ with named $z_1,z_2,e^{2\pi i z_1},e^{2\pi i z_2}$ are computably many-one equivalent, by [D. Ganz, Theorem 4.10](https://hexagonmath.org/pdf/2612.00734v1#page=31). Only this comparison uses the Hexagon preprint. The equivalence concerns decisions and gives no algebraic correspondence between individual solutions and individual quotients.


## A single moduli component with constant integral class

**Corollary conditional on a second Hexagon realization theorem.** Given any positive bound $b$, all the same limit sets occur for maps into one smooth connected component $M$ of a Gieseker moduli scheme on a simply connected complex complete intersection surface with ample cotangent bundle and Picard group generated by the hyperplane class. Every bundle in $M$ is slope-stable and has the same determinant, integral algebraic $K_0$ class and second Chern class in the integral Chow group. The fixed-determinant expected dimension is below $-b$.

Here the maps are exactly the morphisms $u:B_{\mathbb C}\to M$ satisfying
$$
 \pi u=(e,\operatorname{id}_B)
$$
for a fixed morphism $\pi:M\to\mathbf P^1\times B_{\mathbb C}$. Evaluation uses a fixed morphism $M\to E_{\mathbb C}$. The complex moduli component is auxiliary and the decision input remains the integer parameter.

Indeed, take the **whole** projective relative Quot space over the parameter line and $B$, after complex base change. It is smooth and connected by Theorem A of the geometric input. Apply [D. Ganz, Complete Evaluation Kernels and Prescribed Moduli of Stable Bundles on Surfaces, Theorem 1.1](https://hexagonmath.org/pdf/2612.01901v1#page=5) once to this space. The resulting isomorphism onto a connected component transports both morphisms and identifies the indicated maps exactly with sections. Pulling the universal bundle back along these maps gives actual families of bundles. This transfers the joint limits without requiring the second surface or its universal bundle to descend to the rationals.
