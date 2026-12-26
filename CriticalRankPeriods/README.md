# Sharp repetition period for asymptotic inner rank on a truncated plane

Let $R=k[x,y]/(x,y)^h$ with $h\ge5$. Consider direct sums of critical matrices with the same orientation and one-dimensional leading quotient as defined below. Write $M$ for such a sum. The inner rank $\operatorname{irank}_R M$ is its minimum free factorization size. Define
$$
\beta(M)=\lim_{l\to\infty}\frac{\operatorname{irank}_R(M^{\oplus l})}{l}.
$$

**Theorem.** For every such sum the least positive repetition $l$ attaining the limiting average is at most
$$
2(h+1)(h+2).
$$
Over every infinite field this is sharp for every $h\ge5$, even when all summands are three-by-three matrices with directional Smith orders $3,h-1$.

We give an explicit maximum formula for $\beta$ with no optimization over degree distributions. The extremal denominator comes from the last step of a binary-form dimension function. The example uses two collections of functionals whose contraction spaces have different dimensions.

## 1. Rank data

Put $D=h+2$, $t=D-1$, $N=2t$, and $S_j=k[x,y]_j$. A critical matrix has constant nonzero Smith orders on all substitutions $x=\alpha z,y=\beta z$ modulo $z^h$ along projective directions over the algebraic closure. Those orders have sum $D$ and their count $\rho$ is strictly less than the inner rank. We use the orientation with constant leading row space and require $\rho+1$ rows. After removing the constant leading column directions the exceptional leading column has two entries $P,Q$ of degree $D$ with no common projective zero. See [critical Smith lifting](../CriticalSmithLifting/README.md) for these frames.

For each type $i$ use a nonzero linear functional $\ell_i$ on $S_N$ annihilating $P_i S_{D-2}+Q_i S_{D-2}$. Its middle pairing on $S_t$ is nondegenerate. Conversely every such nondegenerate middle-pairing functional is realized by an oriented critical three-by-three matrix with orders $3,h-1$, by [the binary-form construction](../HeterogeneousSmithRanks/README.md).

Let $m_i$ be the positive multiplicities, $m(I)=\sum_{i\in I} m_i$, and $m$ the total, assumed positive. For any nonempty set $I$ put
$$
f_I(x)=\dim_k\left(\sum_{i\in I}\{\ell_i(u\,\cdot):u\in S_{N+1-x}\}\right)
$$
at integer points $1\le x\le 2t+1$, with the notation meaning the dimension of the indicated subspace. Interpolate linearly between integers. Here the scalar argument $x$ indexes dimensions independently of the polynomial variable.

We recall from [exact ceiling and degree concavity](../ConcaveCriticalRanks/README.md) the following facts. The functions $f_I$ are concave with integral slopes at most one, and $f_I(D)=D$. For completeness, write $W_j$ for the summed contraction space in degree $j$. Contractions by the two variables give an injection $W_{j+1}\to W_j^2$ followed by a surjection $W_j^2\to W_{j-1}$ with zero composite, using $(X,Y)$ and $(Y,-X)$ for the two arrows. This proves concavity by dimensions. The slope bound follows from $f_I(1)=1,f_I(2)\le2$.

Write $R_0=\sum_i m_i\rho_i$. The [critical quotient rank formula](../CriticalQuotientMixtures/README.md) and the exact ceiling theorem give
$$
\beta=R_0+\gamma,\qquad
\operatorname{irank}(M^{\oplus l})=lR_0+\lceil l\gamma\rceil ,
$$
where $\gamma$ is the least nonnegative real mass $q$ for which there exists $x\in[D,2t+1]$ with
$$
q f_I(x)\ge m(I)\qquad\text{for every nonempty }I. \tag{1}
$$
Indeed a degree distribution of total mass $q$ can be replaced by the two adjacent points bracketing its mean, improving every constraint by concavity. Thus the first attaining repetition is the reduced denominator of $\gamma$.

## 2. Eliminating the mean

For each unit interval $[x,x+1]$ with integer $D\le x\le2t$ and nonpositive slope on $I$, put $c=f_I(x)-f_I(x+1)\ge0$ and $A=f_I(x)+cx$. Then
$$
\boxed{\displaystyle
\gamma=\max\left\{\frac{m}{2t+1},\quad
\frac{m(I)+cm}{A}\ \text{over all such }I,x\right\}.} \tag{2}
$$

To prove necessity, any feasible mean $y$ satisfies $qy\ge m$ from the full set and $f_I(y)\le y$. Concavity gives $f_I(y)\le A-cy$ on the whole interval of allowed means, proving the bound.

Conversely the displayed maximum $q$ is at most $m/D$ since this mass is feasible at mean $D$. Hence $y=m/q$ belongs to the allowed interval. Every nonpositive supporting line satisfies $q(A-cy)\ge m(I)$. Any positive slope is one and belongs to an initial segment with $f_I(y)=y$ there, since the slopes are nonincreasing integers bounded by one and $f_I(D)=D$. The corresponding supporting line therefore also satisfies $qy=m\ge m(I)$. A piecewise linear concave function is the minimum of its supporting segment lines. This proves (1) and (2).


## 3. Bounding the denominator

Write $p=f_I(2t+1)=\dim\operatorname{span}\{\ell_i:i\in I\}$. The last slope loss is at most $p$, since $f_I(2t)\le2p$ by the two variable contractions. Concavity therefore gives $c\le p$. A nonpositive slope at $x$ implies $f_I(x+1)\ge p$, so $c\le f_I(x)-p\le x-p$. Thus $c\le x/2\le t$ and
$$
A=f_I(x)+cx\le 2t(t+1).
$$
All numerators and denominators in (2) are integers and $2t+1\le2t(t+1)$. This proves the upper bound on the first attaining repetition.

## 4. Forcing the full denominator

Suppose $k$ is infinite. Choose a $t$-dimensional subspace $W\subset S_{2t}^*$ and $t+1$ functionals in it with the following properties.

1. Any $t$ of the functionals form a basis of $W$, and all have nondegenerate middle pairing.
2. The map $W\oplus W\to S_{2t-1}^*$ given by the sum of the two contractions is bijective.

To verify existence, choose $t$ variable functionals and use their sum for the last one. The determinant in condition 2 is a nonzero polynomial in their coordinates. Indeed taking the functionals extracting coefficients with odd exponents of the first variable gives all coefficient functionals in degree $2t-1$ by the two contractions. Each middle determinant, including the one for the sum, is separately a nonzero polynomial, since the middle coefficient functional gives a perfect pairing. The product is nonzero and the field is infinite. The contraction condition implies independence, so adjoining the sum gives condition 1.

Call these the first collection. For the second collection choose $t+2$ further functionals with nondegenerate middle pairings, any $t+1$ of whose images in $S_{2t}^*/W$ are independent. This follows by the same polynomial nonvanishing argument, since the quotient has dimension $t+1$.

Give the first collection multiplicity $2t$ each, increasing just one multiplicity by one. Give the second collection multiplicity one each. Write
$$
M_1=2t(t+1)+1,\qquad M_2=t+2,\qquad m=M_1+M_2.
$$
For the subset consisting of the first collection the last two heights are $2t,t$. Formula (2) gives
$$
\gamma\ge q=\frac{M_1+t m}{2t(t+1)}.
$$
This is reduced. The numerator is one modulo $t$ and minus one modulo $t+1$. It is odd, since for even $t$ it has the parity of $M_1$ and for odd $t$ it has the parity of $M_2$.

To prove equality define $\theta$ by
$$
q\theta=\frac{M_2}{t+1}.
$$
Here $0<\theta<1$ since $q>t$ and $t\ge6$. Directly from the definition of $q$,
$$
q(2-\theta)t=M_1,\qquad q(2t+\theta)=m.
$$
Consider any subset containing $i$ members of the first collection and $j$ of the second. Put $r=\min(i,t)$. Its height at $2t$ is at least $2r$ by injectivity of the contraction map on $W\oplus W$. Its final height is at least $r+\min(j,t+1)$ by independence in the quotient. Thus the capacity at mean $2t+\theta$ is at least
$$
q(2-\theta)r+q\theta\min(j,t+1)
=\frac{M_1}{t}r+\frac{M_2}{t+1}\min(j,t+1).
$$
The first term covers every first-collection demand because each individual multiplicity is at most $2t+1<M_1/t$ and all together total $M_1$. The second covers $j$ for every $0\le j\le t+2$. All inequalities (1) hold, so $\gamma=q$.

The reduced denominator is exactly $2t(t+1)=2(h+1)(h+2)$, as asserted. $\square$
