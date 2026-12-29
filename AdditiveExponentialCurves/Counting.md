# Counting exponential points over algebraic curves

Write $\mathbb T^n=(\mathbf C^\times)^n$ and use coordinatewise exponentiation. This note gives an unconditional case of [Zilber's exponential-algebraic closedness, ProofAtlas 269](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json), with bounds on exceptional solutions. It also gives a bound for common zeros of exponential polynomials in one variable.

## 1. Results

**Theorem 1.** Let $X\subset\mathbf C^n$ be an irreducible algebraic curve on which no nonzero integral linear form is constant. Let $V\subset X\times\mathbb T^n$ be irreducible of dimension $n$, dominating $X$, and suppose that no nontrivial monomial of the torus coordinates is constant on $V$. Then the transverse points $(z,\exp z)$ are Zariski dense in $V$.

This settles the stated existence question for additive projection of dimension one. Rotundity forces dimension at least $n$, and in dimension $n+1$ one has the full product. In that case Zariski density follows from exponential independence on a curve as recalled below. The general question for higher-dimensional additive projections remains open here. See [Gallinaro](https://arxiv.org/abs/2203.13767) for definitions and the linear product case.

Here is a quantitative version. On the smooth projective model $C$ of $X$ write the additive coordinates as meromorphic functions $z=(z_1,\ldots,z_n)$. Over $\mathbf C(C)$ the generic torus fibre of $V$ is defined by one irreducible Laurent polynomial
$$
 P(w)=\sum_{m\in A}p_m w^m
$$
by factoriality, with $p_m\ne0$ and $|A|\ge2$. At a point of $C$ take a rational local parameter $1/t$, so that $|t|$ tends to infinity. Put
$$
 D=\max_{a\in A-A}\{\text{pole order of }a\cdot z\},
$$
using order zero for functions regular there. Some point has $D>0$ by additive freedom. At any such point fix $m_0\in A$, let $a_m$ be the coefficient of $t^D$ in $(m-m_0)\cdot z$, and put
$$
 h(\theta)=\max_{m\in A}\Re(a_m e^{iD\theta}).
$$
For fixed $0<c<1$ and any proper closed algebraic subset $Y\subset V$, the number of distinct transverse exponential points off $Y$ in $cR<|t|\le R$ is
$$
 \frac{D(1-c^D)}{2\pi}
 \left(\int_0^{2\pi}h(\theta)\,d\theta\right) R^D+o(R^D).
 \tag{1}
$$
The integral is positive. The total number of solutions there lying on $Y$ or failing transversality, counted even with multiplicity, is
$$
 O(R^{D/2}(\log R)^B)
 \tag{2}
$$
for some constant $B$. The pole orders of the individual $z_j$ can be much larger than $D$.

The exponent in (2) is sharp in general. Take $z=(t,t^2/(2\pi i))$, and $V$ given by $w_1+w_2=2$. The coordinate functions and the torus curve satisfy both freedom conditions, the latter by the distinct zeros of the two coordinate functions. Here $D=2$ and every $t=2\pi i j$, $j\in\mathbf Z$, gives $(w_1,w_2)=(1,1)$ on a proper closed subset. There are order $R$ such points in the annulus.

**Theorem 2.** Let
$$
 f(t)=P(t,e^{\lambda_1 t},\ldots,e^{\lambda_n t}),\qquad
 g(t)=Q(t,e^{\lambda_1 t},\ldots,e^{\lambda_n t})
$$
where the $\lambda_j\in\mathbf C$ are linearly independent over $\mathbf Q$ and $P,Q$ are nonzero coprime Laurent polynomials in the torus variables over $\mathbf C(t)$. The number of common zeros in $|t|\le R$ is $O((1+\log R)^B)$ for $R\ge2$, with some finite $B$, even counting common multiplicities. The conclusion permits polynomial coefficients and arbitrary complex frequencies after choosing a basis of their finitely generated additive group and imposing coprimality in that presentation.

For linear phases the polylogarithmic estimate for distinct common zeros already appears in [Qing-Ye Yao, *Structure of Common Zeros of Exponential Polynomials*](https://arxiv.org/abs/2612.14963), which also treats polynomial phases. We give the line case here as a consequence of the arc argument used for general algebraic curves. The bounded multiplicity observation below passes from distinct points to common multiplicities at infinity.

This is a sparsity conclusion related to [Shapiro's conjecture](https://ems.press/content/serial-article-files/43355#page=1). Finiteness of the common zero set is not asserted.

## 2. Analytic preliminaries

If $b_j$ are meromorphic functions on a compact Riemann surface with pairwise nonconstant differences, then the $\exp b_j$ are linearly independent over its meromorphic function field, as germs at an ordinary point. Indeed in a shortest relation divide by one term to obtain constant term one. Differentiation gives a shorter relation unless all the other divided terms are constant. The latter is impossible since the exponential of a nonconstant meromorphic function has an essential singularity at a pole.

On our curve this proves that for every $k\in\mathbf R^n$ the function
$$
 F_k=P(\exp(z-2\pi i k))
 \tag{3}
$$
is not identically zero. Its zero orders on a small punctured neighborhood of our chosen pole are bounded by $|A|-1$, uniformly in $k$. Indeed the functions $p_m\exp(m\cdot z)$ are linearly independent, hence have a nonzero Wronskian. For instance take a basis of their span with distinct initial Taylor orders at an ordinary point and use the Vandermonde determinant for the leading Wronskian term. After taking out the exponential factor from each column the Wronskian is meromorphic across the pole. Thus it is nonzero on a sufficiently small punctured neighborhood. We may differentiate throughout in any rational local coordinate with nonzero differential there.

We next count zeros of $F_0$ with multiplicity. For related growth and zero distribution results in the polynomial case see [Heittokangas, Ishizaki, Tohge and Wen](https://arxiv.org/abs/2202.01574). Divide $F_0$ by $\exp(m_0\cdot z)$ and denote the result by $F$. Group its terms by the full principal part of $(m-m_0)\cdot z$ at the pole, obtaining a finite sum of exponentials of distinct polynomials in $t$ without constant term, with coefficients meromorphic at infinity. Each grouped coefficient is nonzero as a germ by exponential independence. The polynomials have degrees at most $D$. On compact subsets of $0<|\zeta|<\infty$ we have
$$
 U_R(\zeta)=R^{-D}\log |F(R\zeta)|\le H(\zeta)+o(1),\qquad
 H(\zeta)=\max_m\Re(a_m\zeta^D).
$$
There is pointwise convergence to $H$ off finitely many rays. Indeed for every pair of distinct polynomials avoid the rays on which the leading term of their difference is purely imaginary. Then one term dominates the others exponentially in a positive power of $R$.

In fact $U_R\to H$ in local $L^1$. For a compact annulus cover it by discs of a small fixed radius $\rho$ centered off the exceptional rays, with bounded overlap and slightly larger compact union away from zero. This is possible by perturbing a square grid. By the subharmonic mean inequality, on each disc the average of $H-U_R$ is at most the oscillation of $H$ there plus $o(1)$, using convergence at the center. The same holds with absolute values by the uniform upper bound. First let $R\to\infty$, then $\rho\to0$.

Taking distributional Laplacians and dividing by $2\pi$ gives local weak convergence of the positive measures of the scaled zeros with multiplicity and weight $R^{-D}$ to $\Delta H/(2\pi)$. This last measure gives zero mass to circles and has mass
$$
 \frac{D(1-c^D)}{2\pi}\int_0^{2\pi}h(\theta)\,d\theta
$$
in $c<|\zeta|\le1$. Indeed by testing against radial functions the angular derivative term integrates to zero while $H(r e^{i\theta})=r^D h(\theta)$. Positivity of this mass follows since one $a_m$ is zero and another is nonzero. This proves (1) with multiplicities and without exclusions.

## 3. Proper subvarieties and logarithms on arcs

Let $Y\subset X\times\mathbb T^n$ be closed of dimension at most $n-1$. Work over a fixed affine open of the smooth curve, with $Y$ cut out there by finitely many Laurent equations. In Theorem 1 we take $Y$ inside $V$ and include $P$ among the equations. In Theorem 2 take $z=(\lambda_1 t,\ldots,\lambda_n t)$ and use both $P$ and $Q$ on the line. Their common zero set over $\mathbf C(t)$ has codimension at least two, or is empty, by coprimality. Shrinking away finitely many $t$ suffices to ensure the dimension assumption.

Consider a real analytic arc $k=k(s)\in\mathbf R^n$ whose coordinates are algebraic over $\mathbf R(s)$, and a nonconstant analytic lift $z=z(s)\in X$ such that
$$
 (z,\exp f)\in Y,\qquad f=z-2\pi i k .
 \tag{4}
$$
We use germs after complexification. By the one-parameter dependence argument in [the GLn collection](https://math.mit.edu/~drew/gln/), revision `2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474`, file `ZilberPink/SiegelEffective/PointCount/ArcGerms.lean`, theorem `dep`, the $k$ coordinates together have transcendence degree at most one. Indeed adjoining $s$ leaves only algebraic extensions. Since the pair in (4) has transcendence degree at most $n-1$,
$$
 \operatorname{trdeg}_{\mathbf C}\mathbf C(f,\exp f)\le n.
$$
By [Ax's differential theorem](https://annals.math.princeton.edu/1971/93-2/p03) there is a nonzero integral row $b$ with $bf$ constant.

Recall a proof of this step. If all germs are constant there is nothing to show. Otherwise on the displayed field the $n$ closed rational forms
$$
 \omega_j=d(\exp f_j)/\exp f_j-df_j
$$
annihilate the nonzero derivation into the field of meromorphic germs. The space of differentials has dimension at most $n$, so the forms are dependent. In a minimal dependence express one as a linear combination of independent others. Taking exterior derivative and contracting with the derivation shows all coefficients of this combination have derivative zero, since the independent forms stay independent over the larger germ field. Thus there is a nontrivial constant dependence. Taking residues at prime divisors of a smooth projective model shows that the integral order vectors of the $\exp f_j$ fail to span. Here the exact differentials have zero residue. An integral annihilator gives a monomial in the $\exp f_j$ with zero divisor, hence constant. Differentiating proves the assertion.

Consequently $bz$ is algebraic over $\mathbf C(s)$. It is nonconstant by additive freedom and the nonconstant lift to $X$. Hence every $z_j$ is algebraic over $\mathbf C(s)$, since the field of a curve is finite over the field of any nonconstant rational function on it. Thus **all** the $f_j$ are algebraic functions on the arc.

For each Laurent equation defining $Y$, partition its exponents by
$$
 m\sim m'\quad\Longleftrightarrow\quad (m-m')f\text{ is constant}.
$$
By the exponential independence of Section 2 on a common finite cover of the parameter curve, each class of terms vanishes separately. In particular normalizing by a representative exponential in each class gives a rational identity on $X$, since the constant multipliers are fixed and $z$ varies.

In Theorem 1 the differences within classes from $P$ alone must span dimension at least two. If their span were zero the single terms could not vanish. If it were a line with primitive integral generator $a$, then $af$ is constant, say $b_0$. Our rational identities show that $P$ vanishes on the full coset $w^a=\exp b_0$ over $\mathbf C(C)$. Indeed ratios within a class have the same fixed values throughout that coset. The coset is irreducible by primitivity. Thus the generic divisor would be this coset and $w^a$ would be constant on $V$, a contradiction.

In Theorem 2 use differences from both equations together. If they span just a line the same argument gives a common binomial factor, impossible. In both theorems there are therefore two independent rows $a,b$ from a **fixed finite list** of support differences such that
$$
 af,\ bf\quad\text{are constant along the arc}.
 \tag{5}
$$
For Theorem 1 we can and do take the list entirely in $A-A$.

## 4. Passing from arcs to integer points

We spell out the counting step because polynomial bounds on the number of parameters in an arc would be inadequate. We use the block form of [Binyamini, Novikov and Zak, *Wilkie's conjecture for Pfaffian structures*](https://annals.math.princeton.edu/2024/199-2/p05), in the notation of [Theorem 2, Sections 2–3 and Proposition 5 in the preprint](https://arxiv.org/pdf/2202.05305#page=2).

The following consequences suffice.

* For a restricted sub-Pfaffian set of bounded format and degree, its integer points of height at most $H$ lie in $(1+\log H)^{O(1)}$ basic blocks contained in the set. A block is a connected regular definable manifold relatively open in a regular semialgebraic manifold $S$ of the same dimension, with $S$ of bounded format and degree $(1+\log H)^{O(1)}$. Relative openness follows by equality of dimensions.
* Sharp cell decomposition splits a relation of bounded format and degree with finite fibres into boundedly many continuous graphs over cells, still of bounded format and degree. Sets obtained using fixed first-order formulas from this data and from $S$ have $(1+\log H)^{O(1)}$ connected components, by the sharp complexity rules and component bound. One may use the empty Pfaffian chain for semialgebraic sets. These facts only require the complexity bound on $S$, without any such estimate on its relatively open subset.

For Theorem 1 take a fixed small punctured neighborhood at the chosen point and the annulus $cR<|t|\le R$. Use a rational local parameter $1/t$ on $C$, working on its specified sheet. This is a semialgebraic restriction by taking a small affine neighborhood where the map is injective. For Theorem 2 take a large fixed exterior region up to $|t|\le R$.

Take the real relation in $(k,t)$ specified by (4), the region just described and
$$
 |\Im z_j-2\pi k_j|\le\pi\quad(1\le j\le n).
 \tag{6}
$$
Here $t$ is represented by its two real coordinates and the real vector $k$ is initially arbitrary. Every exponential point of interest occurs at some integral $k$. There is a fixed power bound $H=O(R^{C_1})$ on all $k$ and $z$ coordinates by their pole orders. The relation has restricted sub-Pfaffian format and degree bounded independently of $R$. Indeed all underlying algebraic charts use fixed equations, real exponentials are restricted to a finite interval of length $O(H)$, and sine and cosine only to $[-\pi,\pi]$. After scaling to a fixed box the chain for a real exponential still has bounded degree, regardless of the constant in its exponent. Trigonometric functions on the fixed interval are covered by finitely many pieces using tangent of a shifted half-angle, with polynomial derivative in the tangent and rational formulas for sine and cosine. Thus we may use bounded boxes and projections throughout, just as in the restriction argument preceding Theorem 2 of the cited preprint.

Fibres over $k$ are finite by (3) and compactness of the closed annuli in an ordinary open. For Theorem 2 use any one equation with at least two terms. A monomial equation has no zeros off a fixed finite set. If necessary partition further by the multiplicity of the chosen equation at $t$, bounded by Section 2. All conditions on derivatives of bounded order are of the same bounded complexity by the exponential differentiation rule. Use sharp cell decomposition to handle one continuous root selection over a cell at a time, with the multiplicity fixed.

Cover the integer points in this base cell by blocks as above. On one such block in $S$, the selected $t$ is locally the restriction of a real analytic function of $k$. Indeed take the derivative of order one less than its multiplicity in the chosen equation. This derivative has a simple zero in $t$ and the claim follows by the implicit function theorem and continuity.

We claim the block is covered by $(1+\log H)^{O(1)}$ pieces on each of which either $t$ is fixed or (5) holds for a fixed pair with fixed constants. For this, consider the sets of points interior to the base cell relative to $S$ at which $t$ is locally constant on $S$, or one of the finitely many pairs in (5) is locally constant on $S$. These sets are specified by fixed formulas and have at most the claimed number of connected components. Each function in question is constant on the relevant component.

Their union is dense in the block. Indeed any nonempty relatively open patch contains a smaller patch with Nash coordinates on $S$, by semialgebraic stratification. In such coordinates the root selection and all candidate functions are real analytic. If none of the alternatives held on any smaller patch, one could take a line segment in the coordinates on which $t$ and each candidate pair are nonconstant. To see this, take a point where each has a nonzero differential in at least one real component, by analytic uniqueness, and avoid the finitely many kernels in choosing the direction. The segment gives an arc with $k$ algebraic over the parameter and analytic lift with $z$ nonconstant, contradicting Section 3. This proves density, also trivially in dimension zero. Since there are finitely many components, continuity extends their fixed values to their closures inside the block. This proves the claim.

## 5. Two integer coordinates and transversality

A piece with fixed $t$ contributes only one point. On any other piece every integral $k$ gives
$$
 (az,bz)=(c_1,c_2)+2\pi i(ak,bk)
$$
for fixed $c_1,c_2$. The image of $X$ under $(a,b)$ has irreducible plane curve closure and bounded fibres because $az$ is a nonconstant rational function on the compact model. If the plane curve is a line, it contains at most one such lattice pair. Two distinct pairs would give an integral direction and hence an integral linear combination of $az,bz$ constant on $X$, impossible. This finishes Theorem 2, since all these images of a line are lines. Multiplicities are bounded at infinity by Section 2, and any remaining compact set gives finitely many common zeros.

For Theorem 1 the two functions $az,bz$ are $O(R^D)$, by the choice of support differences. On translating and scaling the plane curve we therefore need to count integer points in a square of side $O(R^D)$, possibly far from the origin. For degree $d\ge2$, [Pila's integer point bound](https://people.maths.ox.ac.uk/pila/alcurves.pdf#page=1) gives
$$
 O_d(R^{D/d}(1+\log R)^{2d+3})
$$
uniformly in the translate, with the fixed size constant allowed in the implicit bound. If the complex curve is not defined over the reals, its real points lie on the intersection with its distinct conjugate, of size at most $d^2$ by Bézout. Summation over the pieces and use of the multiplicity bound gives (2) for any fixed algebraic exclusion.

Finally include failure of transversality among the exclusions. In a rational local coordinate write a prime for differentiation and put
$$
 P^\dagger(w)=\sum_{m\in A}(p'_m+p_m\,m\cdot z')w^m.
$$
Then $F_0'=P^\dagger(\exp z)$. The latter polynomial cannot vanish identically on $V$. Otherwise $P$ divides $P^\dagger$ in the Laurent ring over the function field, and the quotient is a scalar there, including possibly zero. Indeed Newton polytopes add under multiplication by considering exposed terms in generic directions, and the numerator's polytope is contained in that of $P$ if nonzero. Comparing coefficients for distinct indices would give a constant function
$$
 (p_m/p_{m'})\exp((m-m')\cdot z),
$$
contradicting additive freedom by its essential singularity. Hence failure of the simple zero condition lies in a proper closed subset after taking closure from the ordinary open. On this open a simple zero gives smoothness and transversality since $V$ is cut out in $X\times\mathbb T^n$ by the single equation $P$ and the graph over $X$ is parameterized by $t$. The graph over $\mathbf C^n$ is already transverse to $X\times\mathbb T^n$. This proves both estimates and Theorem 1.

