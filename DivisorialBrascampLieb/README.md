# A divisorial nonlinear Brascamp–Lieb inequality in arbitrary characteristic

Let $X,Y_1,\ldots,Y_s$ be smooth irreducible varieties over an algebraically closed field, $\dim X=n\ge2$. Let $\pi_j:X\to Y_j$ be smooth dominant maps, with $d_j=\dim Y_j>0$, and fix a closed point $x\in X$. Set
$$
 V=T_x^* X,\qquad W_j=d\pi_j^*(T_{\pi_j(x)}^*Y_j).
$$
For nonnegative weights $a_j$ suppose
$$
 \sum_j a_j\dim(U\cap W_j)\le\dim U
 \qquad(U\subseteq V).
 \tag{1}
$$
We use log discrepancy on smooth varieties for divisorial valuations, extended by homogeneity and with value zero on the trivial valuation.

**Theorem.** For every divisorial valuation $v$ over $X$ whose center contains $x$, each restriction $v_j$ to $k(Y_j)$ is divisorial up to scale or trivial, and
$$
 \boxed{\displaystyle \sum_j a_j A_{Y_j}(v_j)\le A_X(v).}
$$
In particular, for arbitrary ideals $\mathfrak b_j$ log canonical at $\pi_j(x)$ with their given exponents, the weighted product of their pullbacks with weights $a_j$ is log canonical at $x$. Here log canonicity is defined by divisorial inequalities, so no resolution in positive characteristic is required.

For linear projections (1) is also necessary for this universal conclusion. For nonlinear maps the inequalities need only be checked **at the one point**. The result uses the dimension data of the [nonlinear Brascamp–Lieb inequality](https://arxiv.org/abs/1811.11052). The statement here concerns individual divisors. The proof is algebraic and includes a quantitative correction and a rigidity result.

## A correction term

Let
$$
 \gamma=\min_{0\ne U\subsetneq V}\left(\dim U-\sum_j a_j\dim(U\cap W_j)\right),\qquad
 \gamma_0=n-\sum_j a_j d_j .
$$
The minima involve finitely many rank patterns. At a normalized $v$, write $\lambda_1\le\cdots\le\lambda_n$ for the elementary divisor orders of the pullback from ordinary differentials on $X$ to differentials on a smooth model allowing a logarithmic pole along the divisor of $v$. Then
$$
 \sum_j a_j A_{Y_j}(v_j)\le
 A_X(v)-\gamma_0\lambda_1-\gamma(\lambda_n-\lambda_1).
 \tag{2}
$$

Indeed work locally near the generic point of the divisor on a smooth open of a birational model. Write $t$ for a uniformizer. The target logarithmic lattice has basis $dt/t$ and differentials of lifts of a separating residue transcendence basis. All $\lambda_i$ are nonnegative and their sum is $A_X(v)$ by the canonical divisor formula.

First consider a nontrivial restriction $w=v_j$. Its value group is a nonzero subgroup of $\mathbb Z$. Its residue field has transcendence degree at least $d_j-1$, since lifts of elements of the larger residue field algebraically independent over the smaller one are algebraically independent over $k(Y_j)$. This follows by normalizing a putative relation by a coefficient of smallest value and reducing. The opposite bound follows by adjoining a positive-value element to lifts of a residue basis. This realizes a divisorial valuation. Explicitly, over the rational field of the lifted basis and a positive-value element it is a multiple of order at that element's zero divisor. Normalize in the finite extension and take the center over the generic point of that divisor. The resulting discrete valuation ring is the valuation ring by domination. One may take a graph closure over $Y_j$ since the map is defined there by the given center.

Let $h_j$ be the order of the wedge of a local basis of $Y_j$ differentials in the target logarithmic lattice upstairs. Then
$$
 A_{Y_j}(v_j)\le h_j .
$$
This is immediate for trivial restriction. Otherwise write $v_j=e\,\operatorname{ord}_D$ and express the downstairs volume in a logarithmic basis at $D$. Its coefficient has order $A_{Y_j}(D)$. All logarithmic basis forms pull back integrally in the upstairs logarithmic lattice, since the downstairs uniformizer maps to $t^e$ times a unit. Thus the wedge order is at least $eA_{Y_j}(D)$, including when the residue extension is inseparable.

The dimension inequalities with their margins remain valid at the generic point of the center of $v$ and after residue extension. Indeed each violation with specified lower bounds on intersection dimensions is the image of a closed incidence condition under the proper relative Grassmannian projection near $x$. Any violation at that generic point would specialize to one at $x$.

Reduce a Smith basis of the source lattice modulo $t$, and let $U_i$ be the span of its last $n-i$ vectors. Let $\bar W_j$ be the reduced cotangent images, which have dimension $d_j$ by smoothness. Scanning the coordinate rows of a basis matrix for $\bar W_j$, select each row increasing the rank. The selected minor lifts to a unit in the source, and its image has order the sum of the selected elementary divisor orders. Exactly $\dim(\bar W_j\cap U_i)$ selected rows occur after row $i$. Thus as in the [linear box argument](../StableBoxRigidity/README.md),
$$
 h_j\le d_j\lambda_1+
 \sum_{i=1}^{n-1}(\lambda_{i+1}-\lambda_i)\dim(\bar W_j\cap U_i).
$$
Weighting and summing proves (2). For the ideal application the center of each nontrivial restriction contains $\pi_j(x)$, so the individual log canonical inequalities apply.

## Sharpness for linear maps

If (1) fails at $U$, take the linear subspace cut out by $U$ after translating $x$ to zero. Its ordinary blowup valuation has discrepancy $\dim U$ (take the divisor itself in codimension one). On each target take the ideal generated by the independent forms corresponding to $U\cap W_j$, with exponent $\dim(U\cap W_j)$, using the unit ideal for zero intersection. These pairs are log canonical by the smooth-center blowup formula. Their weighted pullback has value $\sum_j a_j\dim(U\cap W_j)$, violating log canonicity. This also forces failure of the divisorial inequality.

## Rigidity at a stable datum

Suppose $\gamma>0$ and $\gamma_0=0$ in characteristic zero. The ordinary blowup of $x$ attains equality since a smooth submersion pulls a regular parameter system back to part of one, and its restriction is ordinary order at the image. This is the **only** normalized equality valuation with center containing $x$.

Indeed equality forces all elementary orders to equal some $\lambda>0$. All local coordinate differentials then vanish in residue differentials. In characteristic zero this forces the center to be the point $x$, since otherwise its function field would have a nonconstant residue with nonzero differential. Each regular parameter at $x$ has order exactly $\lambda$, since its differential has logarithmic order $\lambda$ by the Smith form and differentiating a positive power of $t$ times a unit preserves that order. On the ordinary blowup the discrepancy after adding the exceptional divisor with coefficient one is $A_X(v)-n v(\mathfrak m_x)=0$. A smooth coefficient-one boundary has only itself as a discrepancy-zero place, by the local parameter wedge argument in [stable box rigidity](../StableBoxRigidity/README.md).

Consequently in this stable case, for any target ideals with positive rational exponents $s_j$ defining log canonical pairs there, the product $\prod_j(\pi_j^*\mathfrak b_j)^{a_j s_j}$ has a discrepancy-zero place over a center containing $x$ exactly when
$$
 s_j\operatorname{ord}_{\pi_j(x)}\mathfrak b_j=d_j
 \qquad\text{for every }j\text{ with }a_j>0 .
$$
Necessity follows by the equality characterization and termwise equality. Sufficiency follows by testing the blowup. $\square$
