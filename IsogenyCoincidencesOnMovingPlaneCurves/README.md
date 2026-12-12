# Listing isogeny coincidences on moving plane curves

**Status.** Written implications of three OpenAI manuscripts dated December 11, 2026, released in [family 383](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/docs/383.md). The deductions below have no independent formal verification. They use no conjectural uniform isogeny bound and no assumptions from the separate Alpöge announcements.

Write $u\sim v$ for geometric isogeny of elliptic curves with finite $j$-invariants $u,v$. Fix $d\ge4$. The input is a smooth plane curve $C=V(F)$ of degree $d$ over $\mathbb Q$, with primitive integer coefficients of bit length at most $B\ge1$. In the chart $Z=1$ write $x=X/Z$, $y=Y/Z$. Assume $F$ does not vanish at $[1:0:0]$ or $[0:1:0]$ and $C$ is not a modular correspondence $\Phi_n(x,y)=0$.

**Theorem.** Both of the following sets can be listed in deterministic polynomial time in $B$, without any input bound on isogeny levels.

1. All affine $(x,y)\in C(\mathbb Q)$ with $x\sim y$.
2. All affine $(x,y)\in C(\overline{\mathbb Q})$ with $x\sim y\sim x^2$.

The first list has cardinality $O_d(1)$, logarithmic heights $O_d(B)$ and least isogeny degrees $O_d(B^2)$. The second list, **over all fields of definition**, is contained in a single effectively computable finite set of algebraic pairs depending only on $d$, independent of $F$. Algebraic points may be returned as Galois orbits. Both algorithms can return the least cyclic levels.

The first assertion uses the uniform curve inequality in [*The abc conjecture*, Theorem C](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/paper.pdf). Its uniform count uses [*Vojta's conjecture and strong Bombieri–Lang*, Theorem C](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf) and a classical implication. The second assertion uses [*Effective Zilber–Pink for mixed Shimura varieties*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/paper.pdf). Constants for fixed $d$ may be hardwired. No feasible numerical values are claimed.

## Rational points

Smoothness implies geometric integrality by Bézout. Here $g=(d-1)(d-2)/2\ge2$. Apply the uniform curve inequality with no marks, base field $\mathbb Q$, one defining form and $\eta=(g-1)/d$. The count and logarithmic root discriminant vanish. The result is

$$
\frac{g-1}{d}\,h(P)\ll_d 1+h(F)\ll_d B .
$$

Independently, strong Bombieri–Lang implies weak Lang over number fields since the geometric exceptional set on a variety of general type is proper. [Caporaso, Harris and Mazur's uniformity theorem](https://www.math.brown.edu/dabramov/PAPERS/CLAY/lectures.pdf#page=24) then bounds $\#C(\mathbb Q)$ solely in terms of $g$ for the fixed field $\mathbb Q$. This deduction uses the implication through weak Lang. A separate numerical uniform count is outside the scope of the quoted OpenAI finiteness statement.

If $d$ varies, Theorem A of the Vojta manuscript gives an effective way of finding all rational points without a polynomial running-time claim. Take empty boundary and choose both the big bundle and the canonical bundle to be $\mathcal O_C(d-3)$ by adjunction, with the same height presentation and $\varepsilon=1/2$. Outside the computed proper closed set one has an explicit height bound. The exceptional set is zero-dimensional and can be solved by elimination.

## Algebraic triples in all fields at once

In $Y(1)^3=\mathbb A^3$ consider the graph

$$
Y=\{(x,y,x^2): F(x,y,1)=0\}.
$$

It is irreducible of degree at most $2d$. As maps on the projective curve, $x$ and $y$ both have degree $d$ because their projection centers miss $C$. Thus $x^2$ has degree $2d$. A modular polynomial relating two coordinates forces the degrees of those maps to agree, since the two projections of the irreducible modular correspondence have equal degree. The remaining pair $x,y$ is excluded by hypothesis. This hypothesis is a finite test, as $\Phi_n$ is irreducible and has degree $\psi(n)=n\prod_{p\mid n}(1+1/p)\ge n$ in each variable, so only $n\le d$ could define this plane curve.

By the description of special subvarieties of products of modular curves by CM constants and modular relations, $Y$ has special closure the whole threefold. Its defect is two. Each point with the three coordinates mutually isogenous lies on a special subvariety of dimension at most one by two independent modular equations. Its defect is at most one, hence it is optimal on this irreducible curve. This includes CM points.

Theorem 1.1 of the Zilber–Pink manuscript bounds their number by the recursive bound for the total degree of optima at $2d$ for this fixed immersion. Every conjugate of a solution is a solution by the integral modular equations. Consequently

$$
[\mathbb Q(x,y):\mathbb Q]\le F_{Y(1)^3}(2d).
$$

Use the geometric isogeny estimate of [Gaudron and Rémond, Theorem 1.4](https://arxiv.org/abs/1105.1230) and the height comparisons in [Pazuki, Theorems 1.1 and 3.3](https://arxiv.org/pdf/1611.01094). For isogenous $j$-invariants over a common field of bounded degree, a least isogeny degree $n$ satisfies

$$
n\ll (1+h(j_1)+h(j_2))^2,\qquad
|h(j_1)-h(j_2)|\le 9.204+12\log n .
$$

Indeed curves with these invariants can be chosen over that field, and their stable Faltings heights are bounded above by a constant times $1+h(j)$. A bounded-degree extension adjoining the $12$-torsion of both curves suffices if semistability is needed.

Apply the estimates to $x$ and $x^2$. Since $h(x^2)=2h(x)$, they imply $h(x)\le O_d(1)+24\log(1+h(x))$. Thus **$h(x)=O_d(1)$ independently of the coefficient sizes**. Applying the same estimates to $x,y$ gives $h(y)=O_d(1)$. The constants are computable using the recursive degree bound and explicit isogeny estimates. One can enumerate a finite superset by the coefficient bound for the primitive minimal polynomial of a number of degree $e$ and height $h$, namely $2^e\exp(eh)$. This proves the finite-set assertion.

## Bit complexity

For the rational problem $h(x),h(y)\ll_d B$, so the isogeny estimate bounds the required levels by $O_d(B^2)$. A least-degree isogeny has cyclic kernel, since a noncyclic finite subgroup of an elliptic curve contains the full $p$-torsion for some prime $p$, permitting factorization through multiplication by $p$.

Intersect $F(x,y,1)=0$ with each $\Phi_n(x,y)=0$ up to the bound. The intersections are zero-dimensional by the exclusion in the theorem. Eliminate $y$ by the resultant, find rational roots of the nonzero univariate polynomial by deterministic polynomial-time factorization over $\mathbb Q$, and recover possible $y$ by the same method on $F(x,Y,1)$, whose leading coefficient is a nonzero constant. Direct substitution filters candidates. For the algebraic problem precompute the finite superset above and test the relations by modular equations up to the constant level bound. Testing $F$ on this fixed list takes polynomial time. In either case retain the least successful levels.

For completeness, classical modular polynomials can be computed deterministically in time polynomial in the **value** of $n$, including composite levels. Use the defining product

$$
\Phi_n(j(\tau),Y)=\prod_{ad=n,\ 0\le b<d,\ \gcd(a,b,d)=1}
\big(Y-j((a\tau+b)/d)\big).
$$

There are $\psi(n)\le n^2$ factors. In $q^{1/n}$, where $q=e^{2\pi i\tau}$, a factor has pole order at most $n^2$ and coefficients in $\mathbb Q(\zeta_n)$. Truncating each through exponent $n^2\psi(n)$ suffices for the product through exponent zero. The needed coefficients of $j=E_4^3/\Delta$ follow by series arithmetic on divisor sums and the Euler product. They have polynomial bit size, for example by bounding the series on $|q|=1/2$ after removing the pole. Multiplication of polynomially many truncated series preserves polynomial bit size by bounding sums of products, reducing root-of-unity exponents modulo $n$ before cyclotomic reduction. Recover the coefficients as polynomials in $j(\tau)$ by matching the polar and constant terms, a triangular linear system of polynomial size with polynomial-bit entries. Resultant degrees and bit sizes are then polynomial by the determinant formula.

## Lines through a point on one smooth hypersurface

For each $d$ there is **one smooth hypersurface over $\mathbb Q$** with marked points $p(F)$ such that lines through $p(F)$ correspond to projective points of $C$. The algorithms list the lines with the stated isogeny relations on their affine direction coordinates. For the second list a fixed finite set of directions suffices across all allowed $F$.

Let $B_d$ be the projective space of ternary degree-$d$ forms. In $B_d\times\mathbb P^3$ take the relative cone $F(X,Y,Z)=0$ with fourth coordinate $T$. Embed by $\mathcal O(2,1)$. Every geometric line projects constantly to $B_d$ by degree. Through the vertex $[0:0:0:1]$ the lines in that fiber have precisely the directions $[X:Y:Z]\in C$. Enlarge the ambient projective space by more coordinates than the cone's dimension. The incidence argument of [Ganz, §2.2](https://hexagonmath.org/pdf/2612.00619v1#page=8) applies as follows.

At each point of the cone the added coordinates times complementary forms supply independent normal derivatives. Their number exceeds the dimension of the cone, so a general equation containing it is smooth there and Bertini applies off the cone. On a line outside the cone some ideal generator of degree at most a fixed $b$ restricts nontrivially. Its multiples impose at least $D-b+1$ independent linear conditions for a degree-$D$ equation to vanish on that line. Choose $D$ so this exceeds the dimension of the ambient line Grassmannian. Both bad incidences then miss a nonempty open in the parameter space, which has rational points. This proves the correspondence on geometric points required for the algorithms.
