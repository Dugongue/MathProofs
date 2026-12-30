# A single arc tracing the hyperspace of compact star-shaped sets

Fix $d\ge1$ and $k\ge1$. A star here is a nonempty compact subset of the closed unit ball of $\mathbb R^d$ containing the segment from zero to each of its points.

**Theorem.** There is one homogeneous integer polynomial field in finite dimension, preserving Euclidean volume and norm, with all moving orbits periodic, a linear observation $L$ and a rationally parametrized arc $E(x)$ of unit equilibria, $0\le x\le1$, with the following properties.

1. Take unit starts approaching $E(x)$. The set $M_x$ of limits of individual full-period averages of $L$ equals the set of limits of instantaneous observations at arbitrary forward times. Include stationary observations in both definitions.
2. The map $x\mapsto M_x$ is a continuous surjection onto the space of all stars in Hausdorff distance. It has a Borel right inverse.
3. Every weak limit of the individual period distributions of $L$ is supported on a single segment $[0,w]$ with $w\in M_x$. Conversely every probability on at most $k$ points of any one such segment occurs.

In particular no effectiveness restriction is imposed on the individual compact sets. The proof changes the rotating block of Cross31, *Universal escape profiles in a volume-preserving polynomial flow with only periodic motion*, Sections 1–6, then uses the volume-preserving clock of OrbitSpectra, *Local laws of individual periodic orbits*, Sections 2–3. We assume the estimates and lifting results in those texts.

## 1. A continuous family of directions and lengths

Let $Q=[-1,1]^d$. On the ternary Cantor set interpret the digits as bits. Assign consecutive fixed-length blocks in breadth-first order to all dyadic subcubes of $Q$, including the root. A block selects a nonempty subset of the children surjectively, with both constant blocks selecting only the lower-corner child. Use enough bits for this redundancy. Starting at the root keep selected children recursively. The branch limits form a compact set $Q_x$. Every nonempty compact subset occurs by retaining children meeting it. Agreement through level $j$ bounds Hausdorff distance by $2\sqrt d\,2^{-j}$.

Across a complementary gap $(a,b)$ the endpoint sets are finite rational sets because both addresses are eventually constant. Pair every $u\in Q_a$ with every $v\in Q_b$ at distance at most their sets' Hausdorff distance. Both projections are onto. At relative position $\lambda$ take all $(1-\lambda)u+\lambda v$ over these pairs. This is a Lipschitz interpolation staying within that Hausdorff distance of both endpoint sets. The resulting graph is effectively closed. Indeed the Cantor cylinders coding the first $j$ levels, together with all gaps internal to each cylinder, have image diameter at most three times the level bound. The finitely many intervening gaps have explicit finite linear interpolations. These give effective arbitrarily fine compact covers of the graph by using the closed cylinder spans with the level-cube approximations enlarged by the level bound, and subdividing the intervening line segments. The covers shrink to the graph in Hausdorff distance. The same bounds give continuity, including at gap endpoints.

Set
$$
 f(q)=\frac{2q}{1+|q|^2},\qquad A_x=\bigcup_{q\in Q_x}[0,f(q)].
$$
This operation is Hausdorff continuous by uniform continuity on the compact product with the unit interval. The map $f$ takes the closed Euclidean unit ball onto itself, by its monotone radial formula there. For any star $S$, choose $Q_x=f^{-1}(S)\cap\overline B(0,1)$. The child intersection tests are closed conditions on $S$ by compact projection. Taking the first code for each choice and a default on inactive cubes gives a Borel right inverse.

## 2. Replacing the rotating block

Use the grid construction of Cross31 Section 1 for the closed graph of $Q_x$ in $[0,1]\times Q$. Explicitly enumerate rectangles exhausting its open complement. Put open subrectangles with closure inside their parents into slots $j$ with clearance greater than $3/j$ in the maximum norm, using ambient rectangles and delaying slots as necessary. Exhaust every parent and allow empty slots. Keep $(n,a,c)$ for $n\ge1$, $0\le a\le n$, $c\in\mathbb Z^d$, $|c_i|\le n$ if $(a/n,c/n)$ avoids the first $n$ subrectangles. All limits as $n\to\infty$ lie on the graph, and nearest grid approximants to each graph point survive by clearance. A fixed index $i=0$ can be appended to all samples to keep the index test of Cross31. Apply the same Davis–Putnam–Robinson–Matiyasevich representation with integer witnesses to this enumerable set. Write $m$ for the polynomial degree and choose even $M>m+2$.

Retain the base equations, reversal, clearing of denominators and homogenization there, except for $Y$. Use $Y\in\mathbb R^{d+2}$ starting at the affine pole $p=e_{d+1}$. With $e=e_{d+2}$ put
$$
 V=(b_{c_1},\ldots,b_{c_d},b_n,0),\quad J=eV^\top-Ve^\top,\qquad
 Y'=A^2 r^M b_n U v^2 JY .
$$
Here $b$ is the scaled witness vector, $r$ its scale variable, and $A,U,v$ are the original amplitude, weight and turning coordinate. Observe minus twice the first $d$ homogeneous $Y$ coordinates. The skew generator has norm $|V|$, acts only in the plane of $e,V$ when $V\ne0$, and has trace zero. Thus norm, divergence and reversal arguments are unchanged. All non-$Y$ blocks remain uniformly close to their equilibrium values along approaching orbits, and the homogeneous scale tends to one half.

For clarity, in the detuned case the angle estimate of Section 4 becomes
$$
 |r|^M |b_n||V|\left(2R+C_0 A^2 R^2/|r|^{m+2}\right)
$$
with $R$ the turning radius. It tends to zero, and at $r=0$ rotation vanishes. Otherwise the rounding argument of Section 5 gives an exact sample with errors at most $|r|^{m+2}$ in $b$ compared with $r$ times the integral vector, and $a/n\to x$. The remaining angle bound $2R|b_n||V|/r^2$ tends to zero on bounded $n$ since $|c_i|\le n$. For nonvanishing excursions take a subsequence with $n\to\infty$ and $c/n\to q\in Q_x$. Up to sign the unit direction of $V$ converges to $(q,1,0)/\sqrt{1+|q|^2}$.

Rotating the pole through angle $\theta$ therefore gives limiting observation
$$
 (1-\cos\theta)\frac{q}{1+|q|^2}.
$$
The error tends uniformly to zero over all angles by orthogonality and convergence of the initial state and plane. Thus each such sequence has a subsequence uniformly confined up to vanishing error to a single limiting segment. Vanishing excursions give zero. Conversely for each $q\in Q_x$ use the exact samples above. The angle lower bound in Cross31 Section 6 uses $|b_n||V|/r^2\ge n^2$ on exact samples, with turning radius $n^{-1/2}$. It diverges. The finite-segment lift and radial normalization there provide individual periodic orbits visiting approximants to every point of the segment in a full turn.

## 3. Time distributions

Use the $k$-factor clock lift of OrbitSpectra, extending the arc by zeros. Its projection is stationary or follows the same base orbit with changed speed, so the uniform support conclusion persists. For any desired finite list on one segment choose one visiting orbit as above. For distinct visited states $w_j$ the invariant clock slice of that lift weights old time proportionally to
$$
 \prod_j (|z-w_j|^2+\epsilon_j^2)^{-1}.
$$
Unused factors can be constant. On a fixed regular orbit the contribution near visit $j$ is asymptotic to $c_j/\epsilon_j$ with
$c_j=\pi/(|F(w_j)|\prod_{\ell\ne j}|w_j-w_\ell|^2)$
for base field $F$. This follows by rescaling time about the unique visit on a minimal period. The remainder away from visits is bounded. Choose $\epsilon_j=\delta c_j/p_j$ for desired positive masses $p_j$ and let $\delta$ tend to zero before passing diagonally along the visiting sequence. The clock coordinates can tend to zero and radial renormalization tends to the identity. The zero law is obtained at equilibrium. Every segment to an interior radial point is contained in one of the generated segments. This proves the finite-law claim. Every average is a barycenter on a limiting segment by compactness, and one atom suffices for every point. Thus $M_x=A_x$.

## 4. Boundary values from polynomial observations

Assume the homogeneous approximation theorem stated by Matthew Colbrook in [Homogeneous polynomial approximation on symmetric convex bodies](https://zenodo.org/records/23621753), v1. For every origin-symmetric convex body $K=M_x$ with interior and every real continuous $h$ on its boundary, there are state polynomials $P_n$ each a sum of homogeneous terms of degrees $n,n+1$ such that
$$
 \lim_{n\to\infty}\sup\{|b-h(y)|:(y,b)\text{ a joint limiting period mean of }(L,P_n),\ y\in\partial K\}=0 .
$$
Indeed a limiting law with boundary mean $y$ lives on one segment $[0,w]\subset K$. Since zero is interior, every point short of $w$ is interior. Necessarily $w=y$ and all mass sits at $y$, even on a flat face. Compose the two-degree approximants of the cited theorem with $L$. Each joint limit above $y$ now has second coordinate equal to the approximant at $y$, giving the asserted uniform limit.