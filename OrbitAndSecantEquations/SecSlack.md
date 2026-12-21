# Symbolic powers, reductions and individual separators

We work over $\mathbb C$. Two extensions of the [local circuit transfer](Transfer.md) are useful. The first is uniform in the order of vanishing, including unbounded orders. The second gives a dichotomy for individual separating polynomials on a family of explicit exterior points. The tensor applications use the [Segre construction](SecProduct.md) and the matrix multiplication construction. We use the degree-component border lower bound for the permanent in OpenAI, *Circuit lower bounds for Hamiltonian cycle and the permanent*, Theorem 1.1, November 24, 2026.

Write
$$
               G_b(X)=(-1)^{n-|b|}\prod_i\sum_j X_{ij}b_j,
               \quad D=2^n,\quad
               P(X,t)=\prod_{b\in\{0,1\}^n}(t-G_b(X)).
$$
Here $n\ge1$. Distinct subsets give distinct polynomials, including the zero polynomial at the empty set. Their sum is $\operatorname{per}_n$ by inclusion-exclusion. In all statements the lower bound called superpolynomial below is
$$
             \exp\left(\Omega\left(\frac{(\log n)^2}{(\log\log n)^2}\right)\right)
$$
on border arithmetic circuit size. Inputs may include arbitrary scalars at no cost. Output and intermediate degrees are unrestricted.

## 1. Uniform orders and reductions

Let $V$ be an irreducible affine variety in a vector space with ideal $I$, and $\Phi(X,t)$ a polynomial map of polynomial arithmetic circuit size as a function of $n$. Suppose the graphs $t=G_b$ map into $V$ and
$$
                   \Phi^* I=(P)
$$
in the formal power series ring at the origin. This holds for the Segre secant, the determinant orbit closure and the matrix multiplication orbit closure in the constructions cited above and in the determinant construction.

**Theorem 1.** Fix any integer $m\ge1$, allowed to vary freely with $n$. Let $\mathcal F$ consist of polynomials in the symbolic power $I^{(m)}$, and $J$ be the ideal they generate at $\Phi(0,0)$. Suppose $I^m$ is integral over $J$ there, meaning every element $f$ of $I^m$ satisfies an equation
$$
                 f^k+\sum_{i=1}^k a_i f^{k-i}=0,
                 \qquad a_i\in J^i.
$$
Then some member of $\mathcal F$ has superpolynomial border circuit size. In particular this holds for generators of any ideal between $I^m$ and $I^{(m)}$, and for any reduction of $I^m$. It suffices that the integrality hold after completion.

**Proof.** For $F\in I^{(m)}$, every partial derivative of order below $m$ vanishes on $V$. In fact choose $g\notin I$ with $gF\in I^m$, differentiate and use the product rule inductively modulo the prime $I$. Consequently the derivatives in $t$ of $F\circ\Phi$ of order below $m$ vanish on every graph. Since the characteristic is zero, all branch factors occur at least $m$ times. They are distinct primes. Thus
$$
                       F\circ\Phi=P^m H_F
$$
with $H_F$ polynomial.

There exists $U\in I$ with pullback $P$ times a unit at zero, since these pullbacks generate $(P)$ there. If every $H_F$ vanishes at zero, pull the integral equation for $U^m$ back to the completed parameter ring. Divide by $P^{mk}$. The first term becomes a unit and all other terms belong to the maximal ideal, a contradiction. Hence $H_F(0,0)=a\ne0$ for some member.

Scale $X\mapsto\epsilon X$, $t\mapsto\epsilon^n t$ and divide by $a\epsilon^{nmD}$ to obtain $P^m$ in the limit. Then
$$
                 \lim_{\rho\to0}\frac{1-P(\rho X,1)^m}{m\rho^n}
                           =\operatorname{per}_n(X).
$$
These operations on the already obtained polynomial cost only polynomially many extra gates, independently of $m$, since the large powers used for normalization are scalar inputs. As in the local transfer, circuit closures allow the successive limits. This proves the theorem.

More generally this argument works with the differential vanishing condition on the specified graphs instead of symbolic powers. For ordinary powers only, the distinctness hypothesis can also be dropped because the pullback of $I^m$ already lies in $(P^m)$.

## 2. Individual equations with excess degree

Choose an integer $h\ge1$ polynomially bounded in $n$ and put $L=2^h$. Encode each $j$ from 1 to $L$ inclusive by one plus the integer represented by $h$ fresh bits. Use a new scalar variable $y$ and the graphs
$$
             t=j+yG_b(X),\qquad
             B(X,y,t)=\prod_{j=1}^L\prod_b (t-j-yG_b(X)).
$$
This branch family has an arithmetic branching program of size $O(n^2+h)$ by concatenation and addition. It is therefore available for the Segre tensor and matrix multiplication sections. Let $\Psi(X,y,t)$ be any such map of polynomial circuit size taking these graphs into $V$, and assume its pullback ideal is $(B)$ globally. The point
$$
                          Q=\Psi(0,0,0)
$$
lies outside $V$ since $B(0,0,0)\ne0$. In the Segre construction it has rank and border rank exactly $r+1$ at threshold $r$. In both constructions the $t$ direction changes just one entry.

**Theorem 2.** Let $F\in I^{(m)}$ with $F(Q)\ne0$. Then
$$
                  \deg_t F(\Psi(0,0,t))\ge mDL .
$$
If this univariate degree is **less than** $(mD+1)L$, then $F$ has superpolynomial border arithmetic circuit size. Thus for $m=1$ there is an additive window of $L$ consecutive degrees beginning at the minimum possible degree of the line restriction. This condition looks at the polynomial on one line only, without any bound on its degree elsewhere.

**Proof.** As before, $F\circ\Psi=B^m H$. This gives the first assertion. The univariate polynomial $H(0,0,t)$ is nonzero and has degree less than $L$ under the second hypothesis. Thus $H(0,0,j)\ne0$ for some $j$. Set $y=1$ only after the following rescaling. Replace
$$
 X\mapsto\epsilon X,\qquad
 y\mapsto\epsilon y,\qquad
 t\mapsto j+\epsilon^{n+1} t .
$$
The block with center $j$ gives the exact factor $\epsilon^{(n+1)mD}\prod_b(t-yG_b(X))^m$. All other blocks and $H$ tend to nonzero constants. Divide by their limiting constants and the indicated power of $\epsilon$ and take the limit. Specialize $y=1$ and apply the permanent extraction of Theorem 1. This proves the assertion. To see attainment on the line, take a polynomial combination of ambient equations after substitution giving $B$. At $X=y=0$ it gives the minimum-degree univariate polynomial in the restricted ideal. This last observation concerns the restricted ideal, and does not assert that a single ambient polynomial restricts to that minimum unless coefficients in $t$ lift to ambient coordinates.

In the two applications here $t$ does lift on the line by the designated varying entry. Hence one can lift the coefficients of that univariate combination to obtain a single polynomial in $I$ whose restriction to the line is $B(0,0,t)$. Its $m$th power attains the asserted lower endpoint in $I^{(m)}$. For instance choose $h=n^2$. Then the window length is $2^{\Omega(\sqrt r)}$ for the Segre side $r=O(n^4)$ and $2^{\Omega(N)}$ for matrix size $N=O(n^2)$, taking the indicated constructions without further padding.

## 3. When the restriction to the entire line is zero

The same circuit conclusion holds for $F$ with $F\circ\Psi\ne0$ if
$$
                      \deg_t(F\circ\Psi)<(mD+1)L
$$
even when the restriction to the particular line of Theorem 2 vanishes identically. Write $H=y^a H_0$ with $H_0(X,0,t)\ne0$ as a polynomial. Over the field $\mathbb C(X)$ this has $t$-degree below $L$, so choose $j$ with $h_j(X)=H_0(X,0,j)\ne0$. Now scale only $y\mapsto\epsilon y,\ t\mapsto j+\epsilon t$. Dividing by $\epsilon^{mD+a}$ and the nonzero limits of the other blocks gives
$$
                     y^a h_j(X)\prod_b(t-yG_b(X))^m.
$$
Set $t=1$ and denote this polynomial by $K(X,y)$. Then for any nonzero constant $\rho$ the circuit closure also contains $\rho^{-a}K(X,\rho)$ at constant additional cost, interpreted at each separate instance. Taking the limit as $\rho\to0$ gives $h_j(X)$. Next subtract this limit from $\rho^{-a}K(X,\rho)$, divide by $-m\rho$ and take the limit. This gives $h_j(X)\operatorname{per}_n(X)$.

Pick $c$ with $h_j(c)=u\ne0$. Evaluate the last two polynomials at $c+X$, and multiply the shifted product by
$$
                   \frac1u\sum_{i=0}^n(1-h_j(c+X)/u)^i .
$$
The result agrees through degree $n$ with $\operatorname{per}_n(c+X)$. Its degree-$n$ component is thus the permanent. This uses at most a constant multiple of the original circuit budget plus polynomial overhead, also on closures, by using separate copies and supplying $u^{-1}$ as a scalar. The degree-component lower bound proves the claim.

The degree hypothesis in these individual results is essential to the proof. An equation vanishing to excess order at all $L$ centers can lie outside their scope, even when it separates $Q$.
