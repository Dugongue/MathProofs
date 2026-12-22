# Bell agreement with prescribed diagonal and repeated levels

Let $`P`$ be a complex orthogonal projection of rank $`r>0`$ with prescribed diagonal $`p_i<1`$. Omit zero entries when describing the distinct positive levels $`a_j`$, of multiplicities $`n_j`$, $`1\le j\le m`$. Write $`a=\max a_j`$ and

```math
c=\left(\sum_i p_i/(1-p_i)\right)^{-1},\qquad
u=(r-\sum_i p_i^2)/r^2.
```

Consider the excess

```math
E(P)=\min_{X=PXP,\ \operatorname{tr}X=1}\left(\|X\|_F^2-\sum_i|X_{ii}|^2\right).
```

We prove an exact reduction of the maximum for any number of levels, a closed formula for two levels, and a limiting interval under replication. The variational results hold in every dimension.

For the interpretation suppose a complete family of mutually unbiased bases exists, with the coordinate basis omitted. Sum $`|PUP\rangle\langle PUP|`$ over the rank-one projectors $`U`$ in the retained bases using Hilbert–Schmidt vectorization. The largest multiple of $`|P\rangle\langle P|`$ dominated by this sum is $`1+E(P)`$. Indeed the traceless diagonal spaces are orthogonal by unbiasedness and exhaust the traceless matrices by dimension. The full sum before compression is identity plus $`|I\rangle\langle I|`$. Subtract the omitted diagonal projection, compress by $`X\mapsto PXP`$, and test against trace-one matrices. Trace-zero tests hold automatically. For the verification setting see [Zhu and Hayashi](https://arxiv.org/abs/1901.09772).

## Reduction to one operator per level

Write $`P=F^*F`$ with $`FF^*=I_r`$ and columns $`f_i`$. Set $`A_j=\sum_{p_i=a_j}f_if_i^*`$. The feasible tuples are exactly

```math
A_j\ge0,\quad \sum_j A_j=I_r,\quad \operatorname{tr}A_j=n_ja_j,\quad \operatorname{rank}A_j\le n_j.
```

**Theorem.** For any fixed feasible tuple the maximum of $`E(P)`$ over its realizations is

```math
\min_{\operatorname{tr}Y=1,\ Y=Y^*}
\left(\|Y\|_F^2-\sum_j\frac{|\operatorname{tr}(A_jY)|^2}{n_j}\right). \tag{1}
```

Consequently maximizing (1) over these tuples gives the exact upper endpoint without any commutativity assumption.

**Proof.** Write $`X=F^*YF`$. The original quadratic form is bounded below by $`(1-a)\|Y\|_F^2`$ since $`|X_{ii}|^2\le p_i\|Xe_i\|^2`$. Its minimizer is unique and Hermitian by invariance under adjoint. Cauchy–Schwarz within levels gives (1) as an upper bound. A tuple can be realized by factoring $`A_j=G_jG_j^*`$ with $`n_j`$ columns, then rotating these columns to equalize squared norms. Thus the relaxed form is also coercive.

Let $`Y_0`$ minimize (1). Rotate the columns of each $`G_j`$ so that both $`G_j^*G_j`$ and $`G_j^*Y_0G_j`$ have constant diagonals in the new coordinates. For clarity, two Hermitian matrices can be made simultaneously constant on the diagonal over the complex field. Subtract their mean traces and combine as $`B+iC`$. Its numerical range contains zero by convexity and averaging over an orthonormal basis. Pick a unit vector giving zero, compress to its orthogonal complement and repeat, since the compressed traces remain zero. See also [Damm and Faßbender](https://doi.org/10.1137/19M1294265).

Concatenation now realizes the tuple with the prescribed diagonal. The difference between the relaxed and original objectives is a sum of within-level squared deviations, all zero at $`Y_0`$. Its first derivative vanishes there as well. Thus $`Y_0`$ is stationary for the original form under the trace constraint and is its unique minimum.

For later use, $`c\le E(P)\le u`$. The lower bound follows by summing the column estimate above and applying Cauchy–Schwarz to $`\sum_i\langle Pe_i,Xe_i\rangle=1`$ with weights $`1-p_i`$. Equality forces $`X=cP(I-\operatorname{diag}p)^{-1}`$ and hence commutation of $`P`$ with $`\operatorname{diag}p`$. Conversely under commutation this matrix attains equality. The upper bound tests $`X=P/r`$.

## Two levels

Let the levels be $`a>b>0`$ of multiplicities $`n,m'`$ respectively. Put

```math
\mu=na/r,\quad s=1/n+1/m',\quad f=(r-m')_+,\quad g=(r-n)_+,\quad h=r-f-g,
```

```math
\theta=(na-f)/h,\qquad v_*=f(1-\mu)^2+g\mu^2+h(\theta-\mu)^2,
```

```math
v_0=r\mu(1-\mu),\qquad \Phi(v)=u-\frac{(a-b)^2v}{r^2(1-sv)}.
```

Here $`h>0`$ and $`0<\theta<1`$ by $`0<na<n`$, $`0<m'b<m'`$ and $`na+m'b=r`$.

**Theorem.** The maximum is $`\Phi(v_*)`$, equal to $`u`$ exactly when both multiplicities are at least $`r`$. With $`\delta`$ the fractional part of $`na`$,

```math
c\le\min E(P)\le\Phi(v_0-\delta(1-\delta)),\qquad \Phi(v_0)=c.
```

When $`na`$ is integral the exact range is $`[c,\Phi(v_*)]`$. For nonintegral $`na`$ the lower inequality is strict.

Indeed write $`A`$ for the first operator and $`I-A`$ for the second. With $`C=A-\mu I`$, $`v=\|C\|_F^2`$ and $`Y=I/r+Z`$ for traceless Hermitian $`Z`$, the objective in (1) becomes

```math
u-2(a-b)\operatorname{tr}(CZ)/r+\|Z\|_F^2-s|\operatorname{tr}(CZ)|^2.
```

The minimum is $`\Phi(v)`$ by completing squares along $`C`$. The denominator is positive since $`v\le v_0`$ by $`A^2\le A`$, and $`sv_0=ab(n+m')/r<1`$. The spectrum has at least $`f`$ ones and $`g`$ zeros by the two rank constraints. Its smallest variance occurs when the remaining $`h`$ entries all equal $`\theta`$. This feasible list gives $`v_*`$ and $`\Phi`$ decreases. Taking $`\lfloor na\rfloor`$ ones, one fractional entry if needed and zeros elsewhere gives the other estimate by (1). Substitution gives $`\Phi(v_0)=c`$. Commutation would give an integral trace on each diagonal level, proving strictness when $`na`$ is nonintegral.

Every intermediate value occurs. The complex frame space with fixed column norms and frame operator is connected by [Needham and Shonkwiler](https://arxiv.org/abs/1804.05899), with zero columns simply deleted. The minimum defining $`E`$ is continuous since coercivity and the trial value $`u`$ allow a fixed compact ball of $`Y`$.

## Replication at arbitrary levels

Repeat each coordinate $`L`$ times. Let $`[l_L,h_L]`$ be the range of $`LrE(P)`$ at this repeated diagonal. Then

```math
l_L\longrightarrow rc,\qquad h_L\longrightarrow \sup_{j\ge1}h_j.
```

Every strict interior point of the limiting interval occurs at all sufficiently large repetitions. In the two-level case $`h_L=r\Phi(v_*)`$ at every repetition and

```math
0\le l_L-rc\le\frac{(a-b)^2}{4Lr(1-sv_0)^2}.
```

The two-level claims follow by scaling $`v_*,v_0`$ by $`L`$, dividing $`s`$ by $`L`$ and using the derivative of the scaled $`\Phi`$.

For any levels the reciprocal $`1/E`$ adds under direct sums. Off-block entries cost their full squared norms and do not affect trace, so the minimum splits by distributing unit trace with optimal weights proportional to the reciprocal minima. Thus the minimum reciprocal at repetition $`L`$ is subadditive in $`L`$. Fekete's lemma gives the upper endpoint claim using $`h_L\le ru`$.

For the lower endpoint let $`k_j=\lfloor Ln_ja_j\rfloor`$, $`\delta_j=Ln_ja_j-k_j`$, and $`s_0=\sum_j\delta_j<m`$. Split the $`Lr`$ dimensions into orthogonal blocks of sizes $`k_j`$ and one residual space of dimension $`s_0`$. In that space take vectors $`v_j`$ of squared norms $`\delta_j`$ with $`\sum_j v_jv_j^*=I`$. Existence follows from the finite Schur–Horn theorem since the vector of fractional parts is majorized by $`s_0`$ ones and the remaining zeros. For $`s_0=0`$ take zero vectors. Set $`A_j`$ equal to identity on its own block plus $`v_jv_j^*`$ on the residual space, zero elsewhere. These are feasible since $`k_j+\mathbf1_{\delta_j>0}\le Ln_j`$.

Use (1) with a trial matrix scalar $`1/(1-a_j)`$ on each main block and zero on the residual space, normalized by $`S_L=\sum_j k_j/(1-a_j)>0`$ for large $`L`$. This gives

```math
E\le S_L^{-2}\sum_j\frac{k_j-k_j^2/(Ln_j)}{(1-a_j)^2}
=S_L^{-2}\left(S_L+\sum_j\frac{k_j\delta_j}{Ln_j(1-a_j)^2}\right).
```

Here $`S_L=L/c+O(1)`$ and the additional sum stays bounded. Together with $`E\ge c/L`$ this gives $`l_L=rc+O(1/L)`$. Connectivity now gives the interior assertion. Zero padding to a larger dimension leaves the variational quantity unchanged and permits the interpretation in any such dimension supporting complete mutually unbiased bases.
