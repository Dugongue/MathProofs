# Nilmanifold orbit models for finite sources and a dimension-dependent cutoff

Let $X$ be a connected finite piecewise Euclidean simplicial complex and $N=\Gamma\backslash G$ be a compact nilmanifold with the quotient of a left-invariant Riemannian metric. Here $G$ is simply connected of class $c\ge1$ and dimension $n$. For $s\ge1$, let $M_s$ consist of the maps $X\to N$ with Lipschitz constant at most $s-1$. Use the uniform topology.

**Theorem.** There are $A,B\ge1$, independent of the mapping-space component and homological degree, and a start filtration $E_R$, $R\ge1$, with compatible maps
$
M_s\longrightarrow E_{As},\qquad E_R\longrightarrow M_{BR^c}.
$
The composite from $E_R$ is the inclusion into $E_{ABR^c}$. The composite from $M_s$ is homotopic to the inclusion into $M_{B(As)^c}$. Given a finite simplicial input and rational Mal'cev data for $(G,\Gamma)$, the rational persistence of $E$ is computable in each bounded window, component by component, with the component labels given by homomorphisms $\pi_1 X\to\Gamma$ up to conjugacy. For every homological degree and every coefficient ring there is a constant $C$, independent of degree and component, such that
$
\ker\bigl[H_*(M_s)\longrightarrow H_*(\operatorname{Map}(X,N))\bigr]
=
\ker\bigl[H_*(M_s)\longrightarrow H_*(M_{Cs^D})\bigr],
\qquad
D=c^{c+1}\bigl(1+(n+1)^2\bigr).
$
The argument gives the same $D$ in the relative parameter formulation: if a continuous family indexed by a finite CW complex is already in $M_s$ on a subcomplex meeting every parameter component, it can be deformed relative to the subcomplex into $M_{Cs^D}$.

The start filtration was previously compared at linear shifts for graphs, and a polynomial cutoff with unspecified exponent was known for general finite sources. This gives the computable group-theoretic model for arbitrary finite sources and an explicit exponent depending only on the class and dimension. Prior sharp free-loop examples of class three show that a uniform exponent depending only on class cannot replace the class-and-dimension bound. [Earlier graph model and class-two bound](https://github.com/Dugongue/MathProofs/blob/86927be88d99e367268a5489576d1efea828a8f6/ManinResearchFourDirections/NilmanifoldPersistence.md) · [Earlier polynomial cutoff and class-three examples](https://github.com/Dugongue/MathProofs/blob/main/ManinTop20/ManinPersistenceAndDegrees.md) · [Block–Manin–Weinberger, Question 1.4, arXiv v2](https://arxiv.org/html/2505.16907v2#S1.SS3)

## Uniform interpolation for every mapping-space component

Choose rational complements $V_j$ with $\mathfrak g_j=V_j\oplus\mathfrak g_{j+1}$ for the lower central series and denote the $V_j$-coordinate of a logarithm by its subscript $j$. Give this coordinate weight $j$. A bracket of inputs in weights $j_1,\ldots,j_k$ has coordinates only in weights at least $j_1+\cdots+j_k$. The weight-$j$ part of BCH therefore has weighted degree at most $j$.

For $R\ge1$, a path from the identity with length at most a fixed multiple of $R$ has log coordinates $O(R^j)$ in weight $j$. More precisely, in left logarithmic velocity coordinates $u$ its log coordinate derivative is $O(R^{j-1})|u|$. Indeed the inverse of the left-trivialized differential of the exponential expresses this derivative as the finite polynomial $\operatorname{ad}z/(1-e^{-\operatorname{ad}z})$ applied to $u$, where $z$ is the running logarithm and the constant term of the polynomial is 1. Each nonlinear term in weight $j$ involves lower coordinates of $z$ with combined weight at most $j-1$. Induction in $j$, integrating the derivative from the identity, proves the claim. Conversely, if all coordinate velocities are $O(R^j)$ in weight $j$ and the positions obey the same bounds, applying the left-trivialized differential shows the path speed is $O(R^c)$. The speed conclusion applies to Lipschitz paths and maps by the almost-everywhere derivative and length bounds.

Choose a vertex $v_0$, a lift of every vertex in the universal cover, and finitely many based loops representing a fixed generating set $\gamma_i$ of $\pi_1X$. In the component of $\rho:\pi_1X\to\Gamma$, use $\rho$-equivariant lifts, modulo left translation by $C_\Gamma(\rho)$. Define the start as the lift's value $x$ at $v_0$, viewed in $C_\Gamma(\rho)\backslash G$, and give it height
$
h_\rho(x)=\max\left(1,\max_{i,j,k}|\log(x^{-1}\rho(\gamma_i)x)_{j,k}|^{1/j}\right).
$
The formula is invariant under $C_\Gamma(\rho)$. Let $E_R$ be the disjoint union of these height-$R$ sublevel sets over conjugacy classes of $\rho$, interpreting an empty generator set as height 1. Lengths of the chosen loops, the preceding coordinate bound, and local lifting give $h_\rho(x)\le As$ on $M_s$.

The canonical map over a start assigns every chosen vertex lift to $x$ and obtains all other vertex values by $\rho$-equivariance. On a simplex with barycentric weights $t_i$ and vertex values $g_i$, use the unique solution $g$ of
$
\sum_i t_i\log(g^{-1}g_i)=0 .
$
For uniqueness and polynomiality, take logarithms of the unknown and inputs. In layer $j$, the sum equation is the unknown coordinate with coefficient $-1$, the weighted sum of the input coordinates, and a polynomial in lower layers. Solve successively from layer 1 to layer $c$. The answer is polynomial in weights and input coordinates, with weighted degree at most $j$ in the input coordinates in layer $j$. This also shows continuity and compatibility on faces. The defining equation is left-equivariant.

Translate everything by $x^{-1}$ when estimating a finite set of representative simplices. Each of their vertices is the translate of a chosen vertex lift by a fixed word of bounded word length. For $h_\rho(x)\le R$, BCH applied to the conjugated generator logs bounds all the translated vertex coordinates by $O(R^j)$, with a constant the same in every component. The interpolation and its barycentric derivatives have the same bounds by the polynomial weight estimate. The left-log velocity bound therefore gives $O(R^c)$ as the Lipschitz bound on representative simplices. Equivariance and the length metric give the same bound globally. The canonical map evaluates exactly to its start.

Given $f\in M_s$, its $\rho$-equivariant lift on each representative simplex, after translation by $x^{-1}$, has coordinates and spatial derivatives in layer $j$ bounded by $O(s^j)$. For the positions, join the base lift to the finite set of representatives by bounded-length source paths. For the derivatives, use the left-log derivative estimate, now with spatial velocity bounded by $s-1$. Join the lift pointwise to its canonical lift by
$
p\exp\bigl(u\log(p^{-1}q)\bigr),\qquad 0\le u\le1,
$
where $p,q$ are the old and canonical lifts. BCH and differentiation preserve the weight bounds, giving speed in the source variables $O(s^c)$ along each homotopy slice. This homotopy fixes the start, is left-equivariant, and also works without bounds for continuous families. Evaluation is continuous in the uniform topology since small variations of a map lift uniquely after making a small change to the lifted basepoint. For instance, join the values by short geodesics in the target within its injectivity radius and lift this homotopy. Continuity of canonicalization in the uniform topology follows from the same local chart and finitely many continuous simplex formulas. Choose $B$ large enough for the additive 1 in the parameter $s$ and all canonicalization bounds. This proves both composition claims.

## Rational finite-window model

Write $a=(\log\rho(\gamma_i))_i$ and let $\mathcal O_a$ be its simultaneous adjoint orbit. The orbit parameter of a start $x$ is $b=\operatorname{Ad}_{x^{-1}}a$. The orbit is semialgebraic by real quantifier elimination on the polynomial tuple $\exp(\operatorname{ad}u)a$. The polynomial reconstruction below also shows the orbit is closed, so its height sublevel cut out by $|b_{i,j,k}|\le R^j$ for $R\ge1$ is compact. The polynomial adjoint section constructed below gives product coordinates
$
C_\Gamma(\rho)\backslash G
\cong F_a\times\mathcal O_a,\qquad
F_a=C_\Gamma(\rho)\backslash C_G(\rho).
$
The coordinate formula is $x\mapsto([x s(b)],b)$, where $\operatorname{Ad}_{s(b)}a=b$. Its inverse uses $x=z s(b)^{-1}$. The start filtration is the product of the constant $F_a$ and the orbit filtration. The simultaneous Lie centralizer is rational as it is defined by linear bracket equations over $\mathbb Q$, so $F_a$ is a compact nilmanifold. Nomizu's theorem and extension of scalars compute its rational Betti numbers from the Chevalley–Eilenberg complex. Natural Künneth over $\mathbb Q$ gives the rational persistence of the product by tensoring the orbit persistence with that fixed graded vector space. [Nomizu](https://doi.org/10.2307/1969716) · [Basu–Karisani](https://arxiv.org/abs/2202.09591)

For $R\le T$, there are finitely many relevant representations and they can be found effectively. Translate a witnessing start into a compact Mal'cev fundamental region, conjugating the homomorphism by the same lattice element. Its new generator logs are bounded explicitly because their conjugates by points in that fixed compact region satisfy the height inequality. The fixed polynomial inverse between first-kind and second-kind Mal'cev coordinates bounds the integer entries of the lattice tuples. Enumerate this finite box, test the finitely many relators of $\pi_1 X$, deduplicate by simultaneous conjugacy in $\Gamma$, and test nonemptiness at $T$ by quantifier elimination. This recovers exactly the components of $E$ meeting the window. It provides a component-labelled model in time sufficient to enumerate the box and run the indicated algorithms. The ambient real dimension for each orbit is at most $n$ times the number of chosen generators, independently of $T$. Rank comparisons in the mapping space follow by factoring the inclusions. For example when $(s/B)^{1/c}\ge1$ and $B(As)^c\le t$,
$
r_E\bigl((s/B)^{1/c},At\bigr)\le r_M(s,t)
\le r_E\bigl(As,(t/B)^{1/c}\bigr).
$
All ranks here are over $\mathbb Q$ in any fixed degree. [Mal'cev coordinates](https://arxiv.org/abs/1503.03888) · [Simultaneous nilpotent conjugacy](https://arxiv.org/abs/1706.01092)

## Explicit bounds for the simultaneous orbit contraction

Fix a component meeting $M_s$, and conjugate its chosen representative as in the enumeration argument using one start in that sublevel. Put $R=s$ and allow fixed multiplicative constants depending on $G,\Gamma,X$. The entries of its tuple $a$ are $O(R^c)$ and have a common denominator independent of the component and $R$, since log of a lattice element is a fixed rational polynomial in its integral Mal'cev coordinates. The tuple $b$ at any $M_s$ start has coordinates $O(R^c)$ as well.

Let $H_j$ be the stabilizer of $a$ modulo $\mathfrak g_{j+1}$, with $H_1=G$. It is the exponential of the kernel of the linear map $v\mapsto ([v,a_i]\bmod\mathfrak g_{j+1})_i$, because for nilpotent $T$, $\exp(T)-1$ equals $T$ times an invertible polynomial. In $H_{j-1}$, the change in layer $j$ under $\exp v$ is the linear map $v\mapsto ([v,a_i]\bmod\mathfrak g_{j+1})_i$; subsequent brackets are zero in that quotient.

Set $K=c(n+1)^2$. For each layer this map has a right inverse on its image of norm $O(R^K)$, choosing a suitable right inverse for each fixed $a$. To verify this, clear a fixed denominator in the equations for $\operatorname{Lie}(H_{j-1})$. A pivot minor and the cofactor formula give a spanning basis of integral kernel vectors of norm $O(R^{cn})$. More explicitly, choose the free entries one at a time to be the pivot determinant and zero elsewhere, and solve for the pivot entries by multiplying the free column by the adjugate. The resulting layer-image matrix has a fixed denominator and entries of order $O(R^{c(n+1)})$. Choose a maximal nonzero minor of size $r\le n$; the fixed denominator bounds the reciprocal of its absolute determinant, and inverse entries are $O(R^{c(n+1)(r-1)})$. Solving on the corresponding columns and returning to the kernel basis gives norm $O(R^{cn+c(n+1)(n-1)})$, which is $O(R^K)$. Zero ranks use the zero inverse.

Given $b\in\mathcal O_a$, correct its second-layer difference from $a$ by $v_2$ using this inverse and replace $b$ by $\operatorname{Ad}_{\exp(-v_2)}b$. The latter is in the orbit of $H_2$ through $a$, as it is in the full orbit and agrees with $a$ modulo $\mathfrak g_3$. Continue to layer $c$. This constructs the global polynomial section
$
s(b)=\exp(v_2)\cdots\exp(v_c),\qquad \operatorname{Ad}_{s(b)}a=b .
$
Extend each chosen right inverse linearly to the whole layer-coordinate space, for example by applying the same inverse pivot matrix to the same row coordinates. The formula for $s(b)$ is now polynomial in exponential coordinates on the entire ambient tuple space. The polynomial map $b\mapsto\operatorname{Ad}_{s(b)}a$ takes values in $\mathcal O_a$ and restricts to the identity there. Thus $\mathcal O_a$ is the closed polynomial equalizer of this map and the identity. The choice of inverses is fixed for the component. If the residual at layer $j$ has size $O(R^{M_j})$, with $M_2=c$, then the correction is $O(R^{K+M_j})$. The adjoint polynomial has degree at most $c-1$ in the correcting vector and is linear in the residual. Thus one can set
$
M_{j+1}=M_j+(c-1)(K+M_j),\qquad K+M_j=(K+c)c^{j-2}.
$

Keep the centralizer coordinate fixed and contract the orbit to $a$ along the simultaneous adjoint orbit of
$
\exp((1-u)v_2)\cdots\exp((1-u)v_c),\qquad 0\le u\le1 .
$
For starts from $M_s$, the maximum ordinary coordinate exponent of the resulting orbit tuples is at most
$
c+(c-1)\sum_{j=2}^c (K+M_j)
\le (K+c)c^{c-1}.
$
This bounds the height too, since each root in the definition of the height has exponent at most 1. Converting back via the canonical section multiplies the exponent by at most $c$. It gives exactly the stated $D$ as a uniform upper bound. The same proof at $c=1$ uses the empty product and a singleton adjoint orbit.

First canonicalize a family and then perform this contraction in product coordinates. The canonical maps over the centralizer factor have a uniform $Cs^D$ bound throughout any component admitting an $M_s$ start, regardless of where the original family was. In each parameter component choose $a$ from a boundary start, so the homotopy restricted to the boundary stays within $M_{Cs^D}$. For detail, let $H$ be the resulting homotopy on the parameter pair $(Z,B_0)$ and attach $B_0\times[0,1]$ with $B_0\times\{1\}$ glued to $B_0\subset Z$, obtaining $W$. The inclusion $Z\to W$ deforms to a map $j:Z\to W$ with $j(b)=(b,0)$, by homotopy extension of the boundary paths down the collar. For the collapse $q:W\to Z$, this gives $qj\simeq\operatorname{id}_Z$ relative to $B_0$. For $v\in[0,1]$ define a map from $W$ into the mapping space by $H(z,v)$ on $Z$ and $H(b,vt)$ on the collar. The two formulas agree at $t=1$. Precompose with $j$ to get a homotopy fixed on $B_0$, from $H(-,0)\circ qj$ to a family in $M_{Cs^D}$. The homotopy $qj\simeq\operatorname{id}_Z$ handles the first endpoint relative to $B_0$. For the homology formula no boundary-free hypothesis is required: a singular bounding chain for a cycle in $M_s$ can be restricted to components containing its cycle. Apply the retraction into the canonical centralizer fibers to the bounding chain and append the bounded homotopy prisms on the cycle. Conversely every boundary at the asserted level is a boundary in the full mapping space.

## Realizing full homology near the first representative

Suppose one map in a component lies in $M_s$. Its start gives an orbit point $b$ of height at most $As$. In the product start coordinates, the entire fiber $F_a\times\{b\}$ has that same height. The canonical map takes the fiber to $M_{B(As)^c}$. The orbit is contractible by the polynomial section and contraction above. The fiber therefore carries all homology of the full mapping component, in every degree and over every coefficient ring. The argument yields polynomial scales in $1+\mathrm{Lip}$ in the direction of Question 1.4. A bounded additive gap after the logarithmic change of scale remains a stronger target.

## Verification status

The result is a written proof. There is no Lean certification of this theorem in this report.
