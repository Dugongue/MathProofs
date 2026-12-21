# One retraction class per integer solution

Let $P_1,\ldots,P_r$ be integer polynomials in $m$ variables. Write $Z$ for their common integer zero set. There is a finite zero-one cost matrix $C$ with $m+1$ disjoint marked identity blocks of size four for which, simultaneously at every $0\le t<1/4$, the degree map is a bijection

$$
\pi_0\{r:Y_t(C)\to D_0\mid r|_{D_0}=\mathrm{id}\}
\;\longrightarrow\; Z,\qquad
[r]\longmapsto (\deg(r|_{D_1}),\ldots,\deg(r|_{D_m})).
$$

Here $Y_t(C)$ is the expected-cost sublevel and $D_j$ is the sphere of disjoint-support pairs on the marked block, as in [Marked.md](Marked.md). The left side means homotopy classes through retractions, equivalently path components for the compact-open topology. The assertion counts classes for the complete input tuple. Projecting away existential integer variables can identify many different classes.

The extra issue beyond the degree spectra in [Spectra.md](Spectra.md) is the choice of extensions over four-cells. Each such choice can carry a two-torsion ambiguity. The construction below removes all these ambiguities without introducing additional integer solutions.

## The equations and a single wedge

Express the polynomials by arithmetic circuits over the integers. Use a variable $x_0$ fixed to one. Give each gate its output variable, write each multiplication as $uv=x_0w$, and homogenize linear and constant terms to degree two using $x_0$. Impose zero at every required output. This gives homogeneous quadratic equations $Q_i(x)=0$, $1\le i\le l$. Each solution of the original system extends uniquely to all gate variables with $x_0=1$.

Let $W$ be a based wedge of two-spheres for these variables, including the distinguished sphere $A$ for $x_0$. Add further two-spheres to the wedge indexed by $z_0,\ldots,z_l$. Denote inclusions for $x$ by $\iota_j$ and for $z$ by $\nu_j$. Let $\eta:S^3\to S^2$ be the Hopf map. Choose a sum $\beta_i$ of Whitehead products of the $\iota_j$ representing the coefficients of $Q_i$. For instance $c x_a x_b$ contributes $c[\iota_a,\iota_b]$, also when $a=b$.

Attach $l+1$ four-cells to $W$ by

$$
\alpha_0=\sum_{j=0}^l \nu_j\eta,\qquad
\alpha_i=\beta_i+\nu_i\eta\quad(1\le i\le l).
$$

Denote the resulting space by $X$. Consider maps to $A=S^2$ fixing $A$ pointwise. A map on $W$ has degrees $x_j,z_j$ with $x_0=1$, which completely determine its homotopy class relative to $A$.

A degree $z$ map on $S^2$ sends $\eta$ to $z^2\eta$. This follows from the Hopf invariant by pulling back the degree-two cohomology generator in the mapping cone, whose square scales by $z^2$. The Whitehead square of the identity is $\pm 2\eta$, obtained by folding the attaching map of $S^2\times S^2$ and squaring the sum of its two generators. Thus the zeroth obstruction is $\sum z_j^2$ times $\eta$, forcing every $z_j=0$. The remaining obstructions are precisely $\pm 2Q_i(x)\eta$. As $\pi_3(S^2)$ is infinite cyclic, these are exactly the desired integer equations.

## Why moving the zero-degree spheres identifies all choices

We use the classical facts that $\pi_4(S^2)$ is cyclic of order two and its generator is $\eta\circ\Sigma\eta$, recorded for example in [Vogel's discussion of the low homotopy groups](https://www.mathematik.uni-muenchen.de/~tvogel/preprints/non-loose-unknot-clean.pdf#page=18).

Fix one feasible tuple and a map $F:W\to S^2$ representing it, constant on the $z$ spheres. Every extension with these degrees can be moved by homotopy relative to $A$ to agree with $F$ on $W$, by homotopy extension. The remaining choices are nullhomotopies of the composites $F\alpha_j$. We may work with based nullhomotopies. Indeed one can collapse the basepoint radius of each attaching cone to the basepoint, giving the reduced cones. Collapsing this contractible tree of radii is a homotopy equivalence and fixes $W$ under the identification of its image.

For each cell the classes of nullhomotopies of its fixed boundary form a torsor for $\pi_1(\operatorname{Map}_*(S^3,S^2),0)=\pi_4(S^2)$. In elementary terms the nullhomotopies are paths to the constant map. Comparing two by reversing one gives a loop. A loop of maps on $W$ based at $F$, fixing $A$, changes the chosen paths by concatenating their initial ends with the corresponding boundary loops, up to reversal. This produces a homotopy through maps of the whole space. At time $u$ one uses the new map on $W$ and follows the boundary loop backwards from $u$ to zero before the original nullhomotopy. Endpoint reparametrizations do not affect path classes.

On the $j$-th auxiliary sphere run the loop of based maps adjoint to $\eta:S^1\wedge S^2\to S^2$, fixing all other summands. Its boundary action on the term $\nu_j\eta$ has adjoint

$$
S^1\wedge S^3\xrightarrow{\,1\wedge\eta\,}
S^1\wedge S^2\xrightarrow{\,\eta\,} S^2.
$$

This is precisely the generator of $\pi_4(S^2)$. In a sum of attaching maps represented by a pinch map, the other terms give fixed summands. Adding a fixed summand translates the based loop space $\Omega^3 S^2$ by a homotopy equivalence, so the nonzero loop class stays nonzero. No $\beta_i$ involves these auxiliary spheres.

Write $e_0,\ldots,e_l$ for the coordinate vectors of the group of extension ambiguities $(\mathbb Z/2)^{l+1}$. The loop on $z_0$ acts by $e_0$. The loop on $z_j$ for $j>0$ acts by $e_0+e_j$. These generate the whole group. Consequently every feasible tuple gives exactly one homotopy class relative to $A$. Distinct original tuples are separated by the degrees of the input spheres.

## Passing to actual marked blocks

Here are details ensuring that the conversions preserve classes relative to the target mark.

For a compact triangulable pair $(P,A)$ with subcomplex $A$, the retraction space is the fiber at the identity of the restriction fibration

$$
\operatorname{Map}(P,A)\longrightarrow\operatorname{Map}(A,A).
$$

The same holds for closed semialgebraic pairs by compatible triangulation. A map of pairs $(P',A')\to(P,A)$ inducing homotopy equivalences separately on both spaces and both marks preserves the path components of retractions. Indeed precompose with the pair map, and separately postcompose retractions of $P'$ with the map on marks. Both comparisons land in the space of maps $P'\to A$ whose restriction is the given $A'\to A$. In each comparison the total mapping spaces and bases of the restriction fibrations are homotopy equivalent by composition with homotopy inverses. The comparison of fibers is therefore a weak equivalence, using the homotopy-fiber property of fibrations. With orientations transported along the maps all other marked degrees agree. This argument also applies to CW pairs and the collapse of radii above.

Replace the wedge by disjoint triangulated two-spheres joined by a tree as in [Spectra.md](Spectra.md). Transfer the attaching maps by a homotopy inverse to the tree collapse. For each attach a simplicial domain, the joins with image simplices, and the cone as there. The joins retract onto the initial complex by straight interpolation sending each domain vertex to its image. Thus the union before filling the cones is homotopy equivalent to the wedge, and each attaching inclusion corresponds up to homotopy to the specified attaching map. Filling by cones preserves this equivalence by homotopy invariance of mapping cones, leaving the individual sphere inclusions unchanged up to the tree collapse. In particular the target restriction is preserved.

Finally use the relative subdivision and matrix construction of [Spectra.md](Spectra.md). The comparisons through the projected row space are maps of pairs inducing precisely the equivalences required above, and also respecting each of the other marked degrees. This proves the bijection. For two thresholds in the stated range, restriction from the larger sublevel to the smaller induces the identity on the recorded tuples and hence a bijection on retraction classes.
