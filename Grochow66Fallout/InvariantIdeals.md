# Transferring circuit degrees to graph and special-linear invariants

Throughout this note the field $k$ has characteristic zero. Circuit degrees are measured in the original ambient coordinates, using polynomial-size arithmetic oracle circuits and polynomially bounded input and output arity and degree. We transfer the no-minimal construction to genuine prime ideals of invariant rings.

## A fiberwise transfer criterion

Let the ambient variables split linearly into parameters $a$ and variables $b$. Suppose that $J=(J_1,\ldots,J_m)$ is a polynomial tuple computable with polynomial-size circuits and degree, and for fixed $a$ is affine linear in $b$. Suppose this linear part has rank $m$ at some value of $a$. Let $R$ be any subring of $k[a,b]$ containing all $J_i$. For a prime ideal $I$ in $k[x_1,\ldots,x_m]$, there is a prime ideal $P$ in $R$ containing every $h(J)$ with $h\in I$. The map $h\mapsto h(J)$ preserves and reflects circuit degrees and their order for families in $I$. Each nonzero polynomially bounded member family of $P$ is above the image of at least one such member family of $I$. Therefore if $I$ has no minimal degree, neither does $P$.

Indeed, fix a nonzero maximal minor $\delta(a)$ of the linear part and localize at it. Solving for its pivot variables identifies the localized ring with $k[a,\delta^{-1},w,J]$, with $w$ its remaining free coordinates. Extend $I$ to this ring, where it remains prime because the quotient is $(k[x]/I)[a,\delta^{-1},w]$. Contract this prime to $R$ to define $P$. Given a nonzero $H$ in $P$, express it using the new coordinates and choose constant values for $a,w$ with $\delta(a)\ne0$ where the resulting polynomial in $J$ stays nonzero. Such a point exists over our infinite field by clearing denominators and preserving any one nonzero coefficient. These choices give an affine substitution $b=b(x)$ with $J=x$. Membership in the extended ideal ensures the restricted polynomial $h(x)$ lies in $I$. The affine substitution preserves the degree bound and needs polynomially many scalar parameters and arithmetic operations. Thus $h$ reduces to $H$. Conversely, substitution of the tuple $J$ is a polynomial-size composition. For expressions originally of the form $h(J)$, the affine left inverse gives an equivalence of degrees. A strictly smaller member of $I$ than $h$ therefore has image strictly below $H$: if $H$ reduced to that image, so would $h$. The argument applies independently at each index and preserves the chosen nonzero support.

## Weighted graph invariant rings

**Theorem.** For the action of vertex permutations on undirected loopless weighted graph coordinates, the full invariant ring admits prime ideal families with no minimal circuit degree. In fact, the preceding transfer works for any prime ideal in $m$ formal coordinates, with $4m+1$ vertices.

Use $m$ vertex-disjoint four-cycles and a common extra vertex. Write $A_{ij}=A_{ji}$ for the edge variables of the complete graph and $\rho_i=\sum_{j\ne i}A_{ij}$ for its row sums. The linear map to row sums is surjective: a linear dependence would give coefficients $c_i+c_j=0$ for every pair, hence all $c_i=0$ in characteristic zero. Take the row sums as parameter coordinates and linearly split off their kernel.

Choose distinct constants $\alpha_i$ for the $4m$ cycle vertices such that their sum differs from each one, for example the integers $1,\ldots,4m$. Give the extra vertex this sum as its marker. There is a simultaneous specialization with this row-sum vector and one independent variable $x_r$ on a chosen edge of each four-cycle. Place $x_r,-x_r,x_r,-x_r$ in cycle order. Connect the extra vertex to the cycle vertices with their respective constants $\alpha_i$, and make the other edges zero. The signed cycle contributions to every row sum cancel.

For each marked vertex $u$ let $L_u$ be the Lagrange polynomial of its marker among all the markers. If $(u,v)$ is the chosen edge of cycle $r$, put
$$
J_r(A)=\sum_{i\ne j} L_u(\rho_i)L_v(\rho_j) A_{ij}.
$$
It is invariant under every vertex permutation. On a row-sum fiber it is linear in the edges up to the constant of the chosen linear splitting. On the designated fiber it restricts to $x_r$ on the explicit cycle specialization. Thus the rank is $m$ there. The degrees, arities and circuit costs are all polynomial, so the criterion transfers the tail ideal and its degree descent. This construction uses formal weighted edges. [Graph invariant context, Grochow and Urisman](https://arxiv.org/html/2606.26244v2)

## Special-linear left–right invariant rings

**Theorem.** For the left–right action of $\mathrm{SL}_m\times\mathrm{SL}_m$ on triples of $m$-square matrices, the full invariant ring admits prime ideal families with no minimal circuit degree. A transfer is again available for any prime ideal in $m$ formal coordinates.

Take matrices $A,C$ as parameters and $B$ as the remaining variables. For $0\le r<m$ let $J_r$ be the coefficient of $t^r s$ in
$$
\det(A+tC+sB).
$$
These are simultaneous left–right invariants and are linear in $B$. Their degree is $m$ and their circuits have polynomial size, by a determinant circuit and bivariate interpolation. At $A=I$ and $C=\operatorname{diag}(c_1,\ldots,c_m)$ with distinct nonzero scalars, take $B=\operatorname{diag}(x_1,\ldots,x_m)$. The coefficient of $s$ becomes
$$
\sum_{i=1}^m x_i\prod_{\ell\ne i}(1+c_\ell t).
$$
The $m$ displayed coefficient vectors are independent: evaluation at $t=-1/c_i$ isolates the term with index $i$. Hence the linear part in $B$ has rank $m$ on this fiber. Apply the criterion to the invariant ring and the smooth graph-tail ideals. Comparing determinant invariants on triples is the setting of this result. It makes no general tensor isomorphism or orbit-separation algorithm claim. [Matrix semi-invariant context, Derksen and Makam](https://arxiv.org/abs/1512.03393)
