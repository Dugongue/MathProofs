# An exact dimension cutoff for existential questions in commutative C*-algebras

## The role of one complex-valued function

Let $X$ be a nonempty finite simplicial complex in its standard rational realization. Use the unital complex C*-algebra $C(X)$ with its supremum norm. An existential value is the infimum over a finite tuple of functions in specified closed norm balls of a continuous semialgebraic combination of norms of *-polynomials. Coefficients, radii and descriptions of the connectives are over the real algebraic numbers and their complexification. Parameters, when allowed, are continuous functions given by semialgebraic graphs over the same field. This includes the usual rational piecewise linear continuous syntax. We allow no quantifiers inside the expression being minimized.

**Theorem.**

1. For $\dim X\le1$, existential values with parameters are real algebraic and computable exactly. Whether the infimum is attained is decidable. These procedures are uniform in the graph, parameters and formula.
2. For every fixed $X$ of dimension at least two there is **one fixed complex-valued piecewise linear parameter** $z$ such that deciding strict rational upper cuts of existential values with $z$ is computably enumerable complete. Hardness holds for the promise of value zero attained versus value one. Alternatively one fixed formula works with a varying tuple of piecewise linear parameters.
3. Without parameters, exact values and attainment are decidable in all dimensions. For connected positive-dimensional finite complexes even the set of possible tuples of norms of a fixed finite list of terms is independent of the complex.

In particular one passes from an exact algorithm on an interval to undecidability on a closed square. Both spaces are contractible. This mechanism complements the parameter-free **full** theory in [the ordered K-theory paper](Operators.md), where alternation permits intrinsic selection of a generator.

## 1. Continuous sections over graphs

We first prove a parameter-uniform fact. Let $G$ be a finite graph, including possible isolated vertices. Let $B$ be a semialgebraic set of parameters and $Z\subset B\times G\times\mathbb R^d$ a semialgebraic relation. Then the set of $b$ for which there is a continuous $v:G\to\mathbb R^d$ satisfying $(b,x,v(x))\in Z$ everywhere is effectively semialgebraic. Whenever such a section exists, it may be taken semialgebraic over the real parameters.

On each open edge use coordinate $s\in(0,1)$. Apply [Hardt's semialgebraic triviality theorem](https://doi.org/10.2307/2374240) to projection onto $(b,s)$. Refine its partition by cylindrical decomposition with $s$ last. Over each base cell the edge now consists of finitely many ordered point sections and intervening open strips. Over a strip the projection is a semialgebraic product with a fixed fibre. Split that fibre into finitely many connected components, each semialgebraically path connected. These give finitely many pieces of the total relation above the strip.

Fix $b$. At each point section and original vertex choose one admissible value. On each open interval select one component piece, requiring that both chosen endpoints with their values belong to its closure **at that fixed $b$**. These are semialgebraic conditions. For instance the closure test quantifies over every positive radius and asks for a point of that piece on the interval at the same parameter within the given radius. Empty fibres allow no choice. Use only one value for every shared vertex.

A continuous section satisfies the tests, since in a product trivialization the interval is connected. Conversely semialgebraic curve selection at an endpoint gives an arc limiting to the chosen endpoint value. Its horizontal coordinate is nonconstant near the end and strictly monotone after shrinking by semialgebraic monotonicity. Invert that coordinate to obtain a section on a short end interval. Do this at both ends. On the remaining compact middle interval the two fibre values can be joined by a semialgebraic path in the chosen component of the trivialization. Gluing gives the required section. This argument uses closure in the original coordinates and never assumes that a product chart has limits at both ends.

For effectiveness, one may search for a finite semialgebraic partition with specified product homeomorphisms. Graph descriptions, bijectivity, compatibility with projection and continuity in both directions can all be checked by real closed field elimination. If real coefficients occur in an existing finite description, quantifying them existentially shows that real algebraic choices suffice. It is enough to trivialize over the image, treating its complement separately. Connected component lists can also be obtained by a cell decomposition, joining two cells whenever one meets the relative closure of the other. Joined cells are connected together and a union of disconnected graph parts is relatively clopen. The resulting components are path connected by curve selection and paths within cells. This proves the effective assertion.

## 2. Norms and their maximizers

Let $T_i(x,v)$ be the scalar functions obtained by evaluating the terms pointwise at the parameter values and a tuple $v$ of complex numbers. For proposed norms $s_i\ge0$ take an extra variable $x_i\in X$ for each norm. Require at each $x$ the pointwise ball bounds and
$$
|T_i(x,v)|\le s_i,\qquad x=x_i\ \Longrightarrow\ |T_i(x,v)|=s_i .
$$
The compactness of $X$ makes this exact. All conditions define a semialgebraic relation with parameters $(s_i,x_i)_i$. In dimension at most one apply §1 and project out the maximizers. The resulting semialgebraic set consists precisely of realizable norm tuples. Its image by the final connective has algebraic infimum, obtained by real closed field elimination, and membership of that infimum is decidable. No compactness of the norm balls of $C(X)$ was assumed.

Without parameters the allowable scalar set at fixed bounds $s_i$ is independent of $x$. On a positive-dimensional connected component of $X$ the values of a continuous tuple lie in a single connected component of this scalar set. Conversely choose finitely many points in that scalar component where the required maxima are realized. Join them by a path and precompose with a continuous surjection of the component of $X$ onto an interval, for instance a normalized nonconstant piecewise linear function. A singleton component just takes one value. Allocate the norm maxima among components and use semialgebraic triviality in $s$ to test these finite choices. This proves part 3.

## 3. A fixed norm gap on the disk

Take a finitely presented group with a many-one complete word problem and a fixed finite connected simplicial presentation space $K$ for it. For the group input see the [Higman embedding argument here](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/algorithmically-finite-universal-and-universal-groups/4E4FF5B43806F18C55CB7D526610F92C). Start with a computable list of involutions and impose triviality exactly on the indices of a complete computably enumerable set, with no further relations. Each remaining generator survives by projecting onto its own two-element factor.

For clarity one can get explicit words without a countable effective embedding theorem. In a free group on $a,b,c,d$ take $a_i=b^iab^{-i}$ and $c_i=d^icd^{-i}$ for $i\ge1$. Each family is a free basis of its span. Let $U$ be the countable involution-generated group with generators $u_i$ above. In the free product of $U$ with the free group the $a_i u_i$ freely generate by projecting away $U$. Adjoin a stable letter $s$ with $s c_i s^{-1}=a_i u_i$. The HNN embedding theorem preserves $U$, and each $u_i=a_i^{-1}s c_i s^{-1}$ is explicit. Eliminating the $u_i$ gives a finite generating set and an enumerable presentation. Higman embedding finishes the construction, since for the final embedding only finitely many words must be fixed. The upper bound on word triviality follows by enumerating proofs.

Use the square $D=[-1,1]^2$ and let $\gamma_w: \partial D\to K$ be the polygonal loop spelling the given word. A map of $D$ extending it exists exactly for trivial words. Use the standard simplex realization of $K$ with $l$ vertices. A tuple $v$ of $l$ real coordinates lies in $K$ precisely when all coordinates are nonnegative, their sum is one and $\prod_{i\in F} v_i=0$ for every nonface $F$ of $K$.

Write $\rho(x)=\|x\|_\infty$, $h=(2\rho-1)_+$ and $g(x)=\rho(x)\gamma_w(x/\rho(x))$ for $x\ne0$ with $g(0)=0$. Each parameter is effectively piecewise linear on a rational triangulation, by coning the edge pieces. Quantify complex unit-ball functions $u_i$, put $v_i=u_i^*u_i$, and let $R$ be the largest of the norms below.
$$
\left\|\sum_i v_i-1\right\|,\qquad
\left\|\prod_{i\in F}v_i\right\|,\qquad
\left\|h(\rho v_i-g_i)\right\| .
$$
An extension on the square of radius $1/2$, followed by the radially constant loop outside it, realizes zero by continuous square roots.

There is an effective rational $\delta>0$ independent of the word such that $R<\delta$ forces extendability. Indeed $K$ is a finite polyhedron with a neighborhood retraction. An explicit choice on sufficiently close points of the cube is to subtract a small fixed $\epsilon<1/(4l)$ from all coordinates, take positive parts and renormalize. If the input is within $\epsilon/2$ in maximum norm of a point of $K$, its surviving support is a nonempty face contained in the support of that point. The operation is continuous there. On the boundary an input this close to $\gamma_w$ therefore rounds to a loop homotopic to $\gamma_w$ by straight interpolation within each original face. To guarantee the closeness to $K$ on the entire square take $\delta$ small by compactness of $[0,1]^l$ and the zero locus of the first two tests. One can find it by real closed field decision. Take also $\delta<\epsilon/2$ for the boundary test. The rounded map on the square supplies a disk for the rounded boundary, hence for $\gamma_w$. The infimum of $\min(1,R/\delta)$ gives the required fixed formula.

## 4. A single fixed parameter

For any finite complex of dimension at least two, place a small rational square inside a two-simplex and take a piecewise linear retraction $r:X\to D$ in the chosen coordinates. One can extend the inverse coordinate map from the square by assigning values in $D$ to the other vertices of a subdivision and interpolating. Pull back the entire construction along $r$. Exact witnesses pull back, and any approximate witnesses restrict to the embedded square with no increase of defects. This proves the fixed-formula assertion.

Now name only $z=(r_1+\mathrm i r_2)/2$. Recover the two real coordinates using $z,z^*$. Approximate the finitely many parameter functions of §3 on $D$ by rational polynomials in these coordinates uniformly to any prescribed tolerance. Existence follows from polynomial approximation on a box, and the approximants can be found by enumeration with real closed field decision. Choose the tolerance so that, on all candidate values $0\le v_i\le1$, the residual $R$ changes by less than $\delta/4$. This uses the uniform bounds on $h,\rho,g_i$ and only the displayed multiplications. Replace the last cutoff by a rational piecewise linear function zero through $\delta/4$ and one from $3\delta/4$ on. In a positive instance the original exact witnesses still attain formula value zero. In a negative instance all values are one.

For the upper bound enumerate piecewise linear candidates over algebraic coordinates on subdivisions, respecting the norm balls. They are dense by uniform approximation and inward scaling. Real closed field decision evaluates the strict cut on each tuple. Continuity gives semidecision of the strict upper cut of the infimum. This proves part 2 and the theorem.

The disk argument works by the same restriction and pullback on any compact Hausdorff space containing an embedded closed disk, using coordinatewise Tietze extension into the square. This gives hardness with one named element there. Effective upper bounds require a separate presentation of the algebra.
