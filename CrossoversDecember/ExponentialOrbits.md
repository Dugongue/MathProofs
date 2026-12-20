# Arithmetic of simultaneous exponential orbits

A tuple of operators is **disjoint hypercyclic** if one initial vector, evolved for the same number of steps under each operator, gives a dense orbit in the product of the spaces. We construct a flow for which this property on a prescribed countable set is exactly linear independence of the times over the rationals. Each individual map has a noncyclic direct square.

## Statement

Let $X$ be any separable infinite-dimensional complex Banach space. Fix a countable set $L$ of complex numbers and a countable family $\mathcal S$ of infinite subsets of the positive integers. There is a nuclear quasinilpotent operator $T$ on $X$, of arbitrarily small norm, with the following properties.

* For any finite list $\lambda_1,\ldots,\lambda_k$ in $L$ and any positive integer $r$, the operators $\exp(\lambda_j T^r)$ are disjoint hypercyclic if and only if the list is linearly independent over $\mathbb Q$.
* In the independent case the same vector $a$ works for all lists and all $r$, even if the common iteration count is restricted to any $S\in\mathcal S$. In fact a single dense linear subspace has this property for each of its nonzero vectors.
* For **every** complex $\lambda$ and every positive $r$, the direct sum of $\exp(\lambda T^r)$ with itself is not cyclic. Thus even two maps in the same flow with a dense simultaneous orbit may each fail cyclicity on doubling.

There is a polynomial version. Specify also any countable set $\mathcal P\subset z\mathbb C[z]$. For a finite list $q_1,\ldots,q_k$ in this set, consider the sequence

$$
   \big(\exp(q_1(nT))x,\ldots,\exp(q_k(nT))x\big),\qquad n\ge1 .
$$

The same conclusions about density hold, with rational linear independence of the polynomials in place of independence of the times. In both versions rational dependence rules out density for every initial vector, even without restrictions on $n$.

The construction uses the commutative multiplication approach of S. Shkarin, [Chaotic Banach algebras](https://arxiv.org/abs/1008.3271). We give the finite extension and completion arguments in full. The role of rational independence is to separate the polynomial frequencies in every product of the prescribed orbit coordinates.

## A finite extension

Write $A_d=t\mathbb C[t]/(t^d)$ for $d\ge2$. Fix a basis on $A_d$ and targets $p_j(t)\in A_d$. Take a rationally independent list $q_j\in z\mathbb C[z]$.

We will extend $A_d$ to $A_{md}$, in a basis consisting of the old basis followed by new vectors. The dimension is fixed before taking a real scale $R\to\infty$. All old products stay exact, every product involving a new basis vector tends to zero in the prescribed coordinates, and generators $x$ satisfy

$$
 x\longrightarrow t,\qquad x\exp(q_j(Rx))\longrightarrow p_j(t).
$$

Exponentials are taken in the unitization. All limits here are in fixed finite-dimensional coordinates.

Put $D=2d+2$. The series

$$
 y^i\prod_{j=1}^k\big(y\exp(q_j(y))\big)^{b_j},
 \qquad i+\sum b_j\le D,\quad i,b_j\ge0
$$

are linearly independent. Indeed, grouping by $b$ gives a sum of polynomials times exponentials with distinct exponent polynomials $Q_b=\sum b_jq_j$. No two differ by a constant. Choose a ray $y=se^{i\theta}$ on which the leading term of each nonzero difference has nonzero real part for $s>0$. Only finitely many angles are excluded. Among terms with nonzero polynomial coefficients there is an eventual strict maximum of $\Re Q_b$ on this ray. Dividing by its exponential makes all other terms decay exponentially or faster, which would force its polynomial coefficient to tend to zero. This is impossible. For fixed $b$ the ordinary powers are distinct. A formal relation would be an entire identity, so the series are independent as claimed.

Choose $m\ge2$ so independence still holds modulo $y^m$. This is possible by stabilization of the descending kernels of the finite jet maps on the finite-dimensional coefficient space. In $B=\mathbb C[y]/(y^{md})$ put $z=y^m$, embed $t=z/R$, and take $x=y/R$. Over $B_0=\mathbb C[z]/(z^d)$, the ring $B$ has basis $1,y,\ldots,y^{m-1}$. Define

$$
 v=y-z,\qquad w_j=y\exp(q_j(y))-R p_j(z/R).
$$

Use $1$ and all monomials of degrees $1$ through $D$ in $v,w_1,\ldots,w_k$, completed by some $y^\ell$ with $1\le\ell<m$, as a new $B_0$-basis. Indeed, modulo $z$ this is a scalar basis by the jet argument and ordinary basis completion. The change matrix has bounded entries in the fixed coefficient coordinates as $R\to\infty$, since each $p_j$ has no constant term. Its reduction is fixed invertible, so its inverse is bounded as well by the finite geometric series for a matrix divisible by $z$ after factoring out the reduction. Thus in the scalar basis obtained by multiplying by $z^s$ for $0\le s<d$, all structure coefficients are bounded.

For each nonconstant basis member $b$ assign its monomial degree $h$ in $v,w_j$, assigning $D$ to each added $y^\ell$. The actual new vectors are

$$
 E_{s,b}=R^{-\alpha(h)}z^s b,\qquad \alpha(h)=h/2+1/4.
$$

Together with $t^i$ for $1\le i<d$ these are a basis of $yB$. Multiplication by $t^i$ shifts $s$ by $i$ with coefficient $R^{-i}$ or gives zero. Two new members of degrees summing to at most $D$ give zero or another new member with coefficient $R^{-1/4}$. For a larger sum $h+h'$ the coefficients are bounded by a constant times

$$
 R^{\max\{d-1,\alpha(D)\}-\alpha(h)-\alpha(h')},
$$

which tends to zero. No scalar term occurs. A fixed change to the given old basis preserves these estimates. Finally, $x-t=v/R$ and each orbit error is $w_j/R$, hence all errors tend to zero. This proves the extension.

## Completion on the prescribed space

Include all positive integers as one more allowed time set and include $1$ in $L$. Choose a biorthogonal sequence $(u_i,\psi_i)$ in $X\times X^*$ with dense vector span. For example run through a countable dense set, subtract the current finite projection $\sum u_i\psi_i$ from each incoming vector, skip zero residuals, and append each nonzero residual with a Hahn–Banach functional taking value one there and vanishing on the old span.

Start on $\mathbb C u_1=A_2$ with zero product and generator $u_1$. On a finite initial span of length $l$ extend the current product to all of $X$ by

$$
 \mu(b,c)=\sum_{i,j\le l}\psi_i(b)\psi_j(c)\,\mu(u_i,u_j).
$$

When passing to a larger span, the sum of $\|\psi_i\|\|\psi_j\|\|\mu(u_i,u_j)\|$ over all newly added pairs can be made arbitrarily small. Indeed the extension dimension is fixed before choosing $R$, hence every new vector and functional norm is fixed. Identify new basis members in order with the additional $u_i$.

Schedule every independent finite list in both versions, every allowed set $S$, and every target tuple from the rational complex span of the $u_i$, infinitely often. Use expanding finite prefixes of an enumeration, deferring targets outside the current span and inserting a singleton zero-target request if needed. Dimension grows at each step. Express the targets in the current generator $t$. For the polynomial version use $R=n$ with $n\in S$. For the flow version use $q_j(y)=\lambda_j y^r$ and $R=n^{1/r}$ with $n\in S$. In either case take $n$ larger than all previous times.

At step $h$ require error less than $2^{-h}$ on the new request. Require the new pair cost and generator change each less than $\delta 2^{-h}$ for a fixed $0<\delta<1$. Also require that the value of each earlier recorded expression at its recorded time change by less than $2^{-h}$. These are finitely many continuous conditions on the product in bilinear norm and on the generator in vector norm. Continuity follows from local uniform convergence of the exponential series for bounded products and bounded generators, at each fixed time. The extension therefore meets all requirements.

The limiting product is associative and commutative by continuity. It has norm at most $\delta$, and the generator limit $a$ has norm at most $\|u_1\|+\delta$. The accumulated final error on request $h$ is at most $2^{1-h}$. With $T=L_a$, left multiplication by $a$, this gives the asserted simultaneous density at $a$. The cost bound gives a nuclear expansion for $T$ with sum of rank-one costs at most $\delta(\|u_1\|+\delta)$ by evaluating one argument of the product at $a$.

Every finite initial algebra constructed above remains nilpotent in the limit. Given any $b\in X$, approximate it by such nilpotent elements $c$. The operators $L_c$ are nilpotent and commute with $L_b$. The spectral radius of $L_b$ is at most $\|L_b-L_c\|$ by the binomial formula with only finitely many surviving powers of $L_c$. Thus every $L_b$ is quasinilpotent.

## Dense subspace, resonance and direct squares

The span of $a,a^2,\ldots$ is dense by the singleton flow request with $\lambda=r=1$. The span starting at $a^2$ is also dense, since the dense orbit lies in $a+\overline{\operatorname{span}}\{a^2,a^3,\ldots\}$. Consequently $T$ has dense range, as does every nonzero polynomial in $T$ by quasinilpotence and factorization. Applying the same such polynomial in every coordinate transfers all simultaneous density assertions to each nonzero vector in the span of the powers of $a$.

If a simultaneous orbit of a vector $x$ were dense, its first component would be dense. The span of $x,Tx,T^2x,\ldots$ would therefore be dense. No power $x^m$ could vanish, since that would make all products of $m$ elements in this span zero, hence all products of length $m$ zero by continuity. This contradicts density of the powers of $a$ in infinite dimension.

An integer relation splits into two different nonnegative multi-indices $b,c$ with equal weighted sums of frequencies or polynomials. Let $M=\max(|b|,|c|)$, using sums of entries. The orbit coordinates $y_j$ satisfy

$$
 x^{M-|b|}\prod_j y_j^{b_j}=x^{M-|c|}\prod_j y_j^{c_j}
$$

in the unitization, by multiplication of exponentials. Density would impose this identity for all tuples. Substituting $y_j=s_jx$ contradicts $x^M\ne0$ since the two scalar monomials differ.

Finally take any pair $(u,v)$. Its simultaneous cyclic span under two copies of any one flow map lies in the kernel of $(b,c)\mapsto bv-cu$, because all the maps act by multiplication in the unitization. If this map is nonzero its kernel is proper. Otherwise both $u$ and $v$ annihilate the whole algebra, and the pair is fixed. Neither case gives a cyclic vector.
