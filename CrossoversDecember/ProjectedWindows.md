# A projected volume formula for lattice patterns with different observation windows

Let $F$ be a rectangular integer Laurent matrix with $n$ columns on $\mathbb Z^d$, acting on fields by $x^v h(u)=h(u+v)$. For each coordinate $j$ fix a compact convex body $K_j\subset\mathbb R^d$ with nonempty interior. Observe coordinate $j$ on the integer sites in $mK_j$, giving a set $W_m$ of site-coordinate pairs. Write $r_m$ for the VC dimension of the positive sets of bounded integer solutions of $Fh=0$ restricted to $W_m$, and $P_m(H)$ for the number of distinct restrictions of solutions of global height at most $H$.

Let $s$ be the largest dimension of a torsion translate of a connected subtorus contained in the locus $\operatorname{rank} F<n$. If none exists the only solution is zero. Otherwise let $C$ run over **all distinct complex** such translates of dimension $s$. Restricting monomials to $C$ induces an exponent projection $\pi_C$ onto the character lattice of its underlying subtorus. Use volume normalized by that lattice. Over the function field of $C$ define

$$
b_C(I)=\dim\operatorname{span}\{\bar e_j:j\in I\}
\quad\text{in}\quad
\mathbb C(C)^n/\operatorname{rowspan}F|_C.
$$

**Theorem.** For $s\ge1$,
$$
r_m=m^s A+O_{F,K}(m^{s-1}),\qquad
A=\sum_C\int_{\mathbb R^s} b_C(\{j:y\in\pi_C K_j\})\,dy .
$$
For $s=0$ the formula is eventually exact with a point given mass one. In both cases
$$
\lim_{m,H\to\infty}\frac{\log P_m(H)}{m^s\log H}=A
$$
without a relation between the rates. In particular a common body $K$ gives the sum of projected volumes weighted by the generic nullities. The error estimate for rank is uniform under separate translations of the bodies.

For example take $F=(1,-1)$ in the first row and $(x_d-1,0)$ in the second, in dimension at least two. The leading term uses the volume of the **union** of the two projections onto the first $d-1$ coordinates. The rank function accounts for the shared information on their overlap.

## Proof

We use the [integer lattice shattering theorem](LatticeShattering.md), specifically its column description and two height bounds. The rational column rank is unchanged on extending scalars to $\mathbb C$. Each cyclotomic coefficient space then splits by its embeddings, so we use ordinary Laurent polynomial entries on the cosets and their conjugates. The lists are finite by the construction there. Every dimension-$s$ coset above occurs, since its torsion points are dense and a finite union of proper closed subsets cannot cover it. Conversely a dimension-$s$ test that is nonzero comes from such a coset at its generic rank. Repeated tests and copies may be dropped. Lower dimensional tests contribute at most $O(m^{s-1})$ rank for $s>0$ by counting exponents separately for each coordinate, and are absent for $s=0$.

For each top coset group its determinant tests into one vector of Laurent polynomials per coordinate, denoted $v_j$. Its translated columns have the form
$$
\omega(u)t^{\pi_C u} v_j
$$
with nonzero scalar $\omega(u)$. Over the fraction field the rank of the $v_j$ for $j\in I$ is exactly $b_C(I)$, since vanishing of all augmented minors characterizes membership in the generic row span.

Work in lattice coordinates. Divide the projected space into finitely many regions $E_I$ by exact membership in the closed bodies $\pi_C K_j$. Only nonempty index sets matter. For any fixed radius, a neighborhood of that radius around all the scaled boundaries contains $O(m^{s-1})$ lattice points. Indeed enlarge the radius by a unit cube diameter and compare volumes using inner and outer homotheties of each body about an inscribed ball center with scale factors $1\pm O(1/m)$. Counting unit cubes also gives
$$
\#(mE_I\cap\mathbb Z^s)=m^s\operatorname{vol}(E_I)+O(m^{s-1}).
$$
All constants are independent of translations.

For an upper bound group the columns on this coset by the region containing their exponent. For a given $I$, project the polynomial vectors to $b_C(I)$ entries injectively on their fraction-field span, possible by a nonzero minor. Each retained entry is supported in a fixed finite enlargement of the region in lattice coordinates. Its dimension is bounded by the preceding count plus the boundary error. Summing over regions and cosets proves the upper estimate.

For the reverse estimate choose for each $C$ a Laurent polynomial $g_C$ vanishing identically on all other top cosets and nonzero on $C$. Multiply one separating equation per other coset, possible by irreducibility and equal dimensions. Allow complex coefficients since we are computing complexified rank. On $C$ this multiplies every $v_j$ by the same nonzero polynomial.

For a lattice exponent $a$ in $mE_I$ sufficiently far from all the scaled boundaries and each $j\in I$, there exists an integer lift $u$ of $a$ with
$$
u+\operatorname{supp}g_C\subset mK_j .
$$
Indeed contract $mK_j$ about its ball center by factor $1-L/m$ for a sufficiently large fixed $L$. Its projection contains the specified exponent if the boundary margin exceeds $L$ times the projected diameter, by the radial description of a convex body. A real lift in the contraction has distance at least $L$ times the original inradius from the complement. Round in its affine fibre, at bounded cost because the projection is a lattice surjection and its kernel lattice has finite covering radius in the real kernel. The remaining margin accommodates the finite support.

Choose $b_C(I)$ indices giving a fraction-field basis for this region. At each retained exponent use the rows $x^u g_C e_j$ for those indices, which are linear combinations of allowed observations. Their images are independent within a region by fraction-field independence and independence of distinct monomials. By making the fixed boundary margin larger than twice all support radii of the products $g_C|_C v_j$, different regions use disjoint output supports. Different cosets are separated by the factors $g_C$. We have therefore exhibited an independent family of the required size up to the boundary error. For $s=0$ use the single exponent, all indices available, and the same lifting argument with no projected boundary. This proves the rank formula. The two height bounds in the cited proof give the joint limit directly. $\square$
