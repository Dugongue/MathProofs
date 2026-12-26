# Simultaneous discrepancy approximation and a relative determinant formula

Let $X$ be a smooth irreducible variety over an algebraically closed field $k$ of characteristic zero, and let $v$ be a real valuation of $k(X)$ centered at a closed point $x$, trivial on $k$, with $A_X(v)<\infty$.

**Theorem.** Suppose $v_\iota$ is any net of positive multiples of divisorial valuations centered at $x$, converging pointwise to $v$ with $A_X(v_\iota)\to A_X(v)$. For **every** dominant map $X\to Y$ to a smooth irreducible variety, regular at $x$,
$$
 A_Y(v_\iota|_{k(Y)})\longrightarrow A_Y(v|_{k(Y)}).
$$
No compatibility of the approximating divisors with the maps is required. In particular one net works for all the maps at once.

This gives a signed extension of the [projected discrepancy cone theorem](../DiscrepancyRankCone/README.md) to all real valuations of finite discrepancy. Lower semicontinuity alone would only handle one side. The crucial step is lower semicontinuity of the **difference** of discrepancies, obtained by factoring a determinant norm. We give an algebraic proof with finite tests. For context on differential norms see [Temkin's treatment of Kähler seminorms](https://arxiv.org/abs/1410.3079).

## Absolute determinant formula

Use $|f|=\exp(-v(f))$. For a finitely generated field $F/k$ of transcendence degree $d$ and rational volume form $\omega$ define
$$
 C_F(\omega)=\sup_{f_i\in F^\times}
 \left|\frac{d\log f_1\wedge\cdots\wedge d\log f_d}{\omega}\right|.
$$
For a local generator $\omega$ of the canonical bundle at the center on a smooth variety,
$$
 \log C_F(\omega)=A_F(v)
$$
where the right side denotes discrepancy on that variety. For dimension zero take the empty wedge to be one.

Indeed use the [log-smooth retraction definition](https://arxiv.org/abs/1011.3699) of discrepancy. On a log resolution making the chosen functions monomial times units and containing the relative canonical support in the boundary, each logarithmic differential is integral in the boundary logarithmic lattice at the center. The order of $\omega$ in the top logarithmic lattice is exactly the discrepancy of the retraction, since each boundary component adds one to its relative canonical coefficient. This bounds each test from above. Conversely take a local logarithmic basis on any such model, using boundary parameters and ordinary differentials of functions completing them to étale coordinates. Shift the latter by constants to be units at the center and take their logarithmic differentials. This realizes the retraction value, proving the formula.

## A bounded derivation lemma

Let $F$ be a valued field containing the trivially valued characteristic-zero field $k$. Take an algebraic closure with an extension of the absolute value. Suppose a $k$-derivation $D$ on $F$ with values in this closure satisfies
$$
 |Df|\le C|f|\qquad(f\in F).
$$
Its unique extension to the algebraic closure satisfies the same inequality there.

Here is a proof by induction on the degree of an element $y$ over $F$. Let $P$ be its minimal polynomial of degree greater than one, and $\rho$ the smallest distance from $y$ to another root. The maximum of the absolute values of the coefficients of $P(y+T)$ weighted by the corresponding powers of $\rho$ equals $\rho |P'(y)|$. Indeed the linear coefficient attains this value and the product over the roots gives the upper bound.

There is a root $z$ of $P'$ with $|y-z|=\rho$. To see this, scale $T$ by an element of norm $\rho$ and divide the shifted polynomial by its resulting linear coefficient. The reduction has nonzero linear coefficient and also a nonzero root from the closest other root. Its derivative is therefore nonconstant with nonzero constant term by residue characteristic zero. Factoring the scaled derivative over the algebraic closure shows that it has a root of norm one. Explicitly, a polynomial normalized to have coefficient maximum one reduces to the product of the reduced linear factors each normalized the same way, up to a residue unit. A nonconstant reduction with nonzero constant term requires a unit root.

If $|y|<\rho$ instead use $z=0$. In either case put $R=|y-z|\le |y|$ and write $P(z+T)=\sum_i a_i T^i$. The maximum of $|a_i|R^i$ is $R|P'(y)|$ by the same estimate at radius $R\le\rho$ and invariance under shifts of norm at most $R$ by the binomial formula. The elements $z,a_i$ have degrees strictly smaller than that of $y$, since they belong to $F(z)$ of degree at most $\deg P-1$. Differentiating the equation at $T=y-z$ gives
$$
 |P'(y)|\,|Dy-Dz|\le\max_i |Da_i|R^i\le C R |P'(y)|.
$$
Together with the bound on $Dz$ this proves the lemma.

## Multiplicativity up a tower

For finite algebraic $E/F$, $C_E(\omega)=C_F(\omega)$ under pullback. For a simple transcendental extension $E=F(t)$,
$$
 C_E(\omega\wedge dt)=C_F(\omega)\cdot
 \sup_{h\in F(t)^\times}|\partial_t h/h|.
 \tag{1}
$$
Here $\partial_t$ fixes $F$. The lower bounds are immediate by taking logarithmic wedges from $F$ and, for (1), adding one more logarithmic differential. We need the converse when the top quantity is finite, so the lower bounds also ensure finite positive quantities below.

Choose logarithmic differentials from $F$ whose determinant relative to $\omega$ has norm $B>C_F(\omega)/(1+\epsilon)$. The dual derivations $D_i$ satisfy
$$
 |D_i f/f|\le 1+\epsilon
$$
for $f\ne0$ by replacing one column of the determinant. In the algebraic case the lemma extends these bounds to all test elements, so every determinant is at most $B(1+\epsilon)^d$. Letting $\epsilon$ tend to zero proves the finite case.

For (1) fix a finite tuple of test functions in $F(t)^\times$. Factor them over an algebraic closure of $F$ inside a valued algebraic closure of $F(t)$. Extend $D_i$ uniquely to the algebraic constants. Among all finite zeros and poles of the test functions choose $a$ minimizing $|t-a|$ and prescribe $D_i t=D_i a$. If all functions are constant in $t$, the wedge is zero anyway. For each root or pole $b$ we have
$$
 |D_i(t-b)|=|D_i(a-b)|\le (1+\epsilon)|a-b|
 \le (1+\epsilon)|t-b|.
$$
The same relative bound holds on products and quotients by the ultrametric inequality, including their constant factors. Evaluate the tested wedge on the extended $D_i$ and $\partial_t$. The reference wedge evaluated there has absolute value $1/B$, independently of the choices of $D_i t$. Expansion along the last row bounds the tested ratio by $B(1+\epsilon)^d$ times the supremum in (1). This proves (1). The choices need only work for one finite tuple at a time.

## Continuity along discrepancy-convergent nets

Put $F=k(Y)$, $E=k(X)$. Choose local volume generators at the two centers. For a transcendence basis $t_1,\ldots,t_r$ of $E/F$ write
$$
 \omega_X=g\,\omega_Y\wedge dt_1\wedge\cdots\wedge dt_r .
$$
The remaining finite extension is separable. With $F_i=F(t_1,\ldots,t_i)$, repeated use of (1) gives the exact formula
$$
 A_X(v)-A_Y(v|_F)=v(g)+
 \sum_{i=1}^r\sup_{h\in F_i^\times}\log|\partial_{t_i}h/h|.
$$
The derivative fixes the preceding field. Each supremum is bounded below by the test $h=t_i$. Thus the difference is lower semicontinuous for pointwise convergence, and so is the target discrepancy by the absolute formula. Since their sum converges to its finite limit, both converge individually.

Such nets exist by resolving any prescribed finite set of functions together with the maximal ideal, refining a model already approximating the discrepancy and then approximating the monomial weights by positive rational weights on the same stratum. See the [real valuation stability argument](../SharpValuationBrascampLieb/README.md) for details.

In particular for coordinate blocks write $A(S)$ for every restricted discrepancy and $d(S)$ for the corresponding dimension. Both $TA$ and $T(A-d\,v(\mathfrak m_x))$ belong to the closed linear rank cone in characteristic zero, where $(Tf)(S)=f([s])-f([s]\setminus S)$. Indeed for each normalized approximating divisor one may divide its entire differential matrix by the uniformizer to the power $v_{\rm div}(\mathfrak m_x)$ before the kernel construction in the [rank proof](../DiscrepancyRankCone/README.md). Every entry is divisible by that power. Scale the resulting rank function by the divisor's positive approximation weight and pass to the limit. This works for any finite list of blocks and retains inequalities with arbitrary signs. $\square$
