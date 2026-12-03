# Localizing all perturbed zeros by opening cells

## Exact transfer for every choice of cells

Let $X$ be a compact finite simplicial complex, let $f:X\to\mathbb R^n$ be continuous, and use any norm on $\mathbb R^n$. Fix $r>0$. For a set $D$ of top simplices, write $K_D$ for the subcomplex obtained by removing their open interiors. Let
$$
A_r=\{x\mid \|f(x)\|\ge r\},\qquad h_r=f/\|f\|\text{ on }A_r.
$$
Suppose $A_r\cap K_D\subseteq K_D$ is a cofibration, as it is for a rational piecewise linear $f$ and the $\ell_1$ norm. The following are equivalent.

- A continuous $g:X\to\mathbb R^n$ of distance at most $r$ from $f$ has every zero in the union of the open simplices in $D$.
- Such a $g$ exists at distance strictly less than $r$.
- The normalized map on $A_r\cap K_D$ extends to a sphere-valued map on $K_D$.

The equivalence holds for every $D$ simultaneously. Thus any cost on the selected cells, including individual nonnegative weights, has identical optimum in the two formulations. This extends the usual root-existence formulation of robust satisfiability to the full family of places in which zeros may be confined. [Franek and Krčál, §3](https://arxiv.org/html/1402.0858)

For necessity, a segment from $f(x)$ to $g(x)$ at $x\in A_r\cap K_D$ cannot hit zero before its endpoint unless its length exceeds $r$. Its endpoint is nonzero by assumption. Normalize the resulting homotopy. The normalized $g$ is defined on $K_D$, and homotopy extension replaces its restriction by the exact normalized $f$.

For sufficiency let $h:K_D\to S^{n-1}$ extend the normalized map, using the unit sphere of the chosen norm. Put
$$
g_D(x)=h(x)\bigl(\max(\|f(x)\|-r,0)+\epsilon\bigr).
$$
For $x$ in the superlevel set this gives distance $r-\epsilon$ from $f$ when $0<\epsilon<r$. In a neighborhood of that set, $f$ is nonzero, $\|f\|>r/2$, and $\|h-f/\|f\|\|<1/2$. At points of this neighborhood with $\|f\|<r$, taking $\epsilon<r/2$ gives distance at most $\|f\|-\epsilon/2<r$. Off the neighborhood there is a uniform positive gap between $\|f\|$ and $r$ by compactness. Choose $\epsilon$ smaller than that gap. If the superlevel set is empty, the compactness gap alone suffices. The same argument covers an empty retained subcomplex separately by taking $g=f$ on $X$.

The difference $g_D-f$ has norm strictly below $r$ on all of $K_D$. Extend it over each omitted closed simplex by coning its boundary values to the zero vector at an interior point. The norm ball is convex, and all boundaries lie in $K_D$, so the global extension is continuous with the same strict bound. Adding $f$ back gives one perturbation defined on the entire original domain. Every point of the retained subcomplex stays nonzero.

## Converse realization with unit budget

Given a finite simplicial pair $A\subseteq X$ and a simplicial map $a:A\to S^{n-1}$ into a triangulated $\ell_1$ unit sphere, make $A$ a full subcomplex by one barycentric subdivision. The original map on $A$ remains piecewise linear after subdivision. Take the reference values on the vertices of $A$ from $a$, and put the zero vector on the remaining vertices. Extend affinely per simplex to obtain $f$. All vertices belonging to $A$ within any one simplex map into the same sign face of the cross-polytope. Consequently the $\ell_1$ norm is the sum of their barycentric weights, and its unit superlevel set is exactly $A$. The same construction gives rational data from a rational sphere triangulation.

Allow zeros only in designated open top simplices outside $A$. By the transfer above, the least number of such simplices is precisely the minimum top-simplex deletion cost for the sphere extension instance. The initial subdivision does not alter this optimum if one gives each small eligible simplex its parent weight. A map extending outside one omitted original simplex can extend to that simplex with one small open simplex omitted, since the punctured simplex retracts to its boundary. Conversely, deleting any small simplex can make its parent one of the original omissions. These two operations do not increase costs and also preserve the retained lower faces.

Thus all sphere-target results for simplex deletion apply to spatially localized zero removal at a fixed unit perturbation budget. In particular, in the first unstable dimension a sphere with nonzero Whitehead pairing realizes every finite constraint family in this form by the exact constraint theorem. The computably enumerable branch gives no computable constant-factor approximation even on feasible instances with positive optimum. The stable affine theorem gives a nearest-codeword description wherever the sphere obstruction group is elementary abelian. [Constraint realization](ExactConstraintRealization.md) · [Stable obstruction spectra](StableObstructionSpectrum.md)

## A single finite list of radius breakpoints serves all masks

Suppose $f$ is rational piecewise linear and use the $\ell_1$ norm. Refine the triangulation by the sign hyperplanes of the component functions, compatibly with all original faces. Then $\|f\|_1$ is affine on each refined simplex. Keep the original cells as the deletion choices, so each $K_D$ is a subcomplex of this common refinement. For fixed dimensions, this construction uses a polynomial number of rational simplices and vertices of polynomial bit length.

For a threshold $r>0$, the superlevel set in a simplex deformation retracts to the face generated by its vertices of norm at least $r$, by removing the barycentric mass on lower vertices and renormalizing. The retraction and its straight homotopy preserve the superlevel set and agree on faces. The normalized map on the superlevel set is therefore homotopic to its restriction to the resulting high-vertex subcomplex composed with this retraction. Homotopy extension converts either relative extension condition to the other. This proves that, for every retained subcomplex, the existence of the required perturbation depends on $r$ only through which refined vertices have norm at least $r$. In particular the minimum weighted number of cells in which one must permit zeros is nonincreasing in $r$ and constant between successive values of a single finite list of rational vertex norms. The list is independent of the choice of cells and has polynomial size in fixed dimensions. Computing the list does not require evaluating the optimization problem at its breakpoints.
