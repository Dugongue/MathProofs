# Finite ratio certificates and the real fibres of the archimedean spectrum

We treat the normalized points from [Archimedean heights](ArchimedeanHeights.md). Arbitrary simultaneous lower and upper bounds on ratios admit a finite simulation criterion with scalar weights. Every point over the reals extends to the complex numbers, and its extensions form exactly one orbit under complex conjugation.

These are results for the archimedean variant, distinct from the nonarchimedean [scalar assumptions](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Scalars.lean) of the anonymous project *gln*. The proof combines the multiplier method of [logarithmic bounds](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/LogBounds.lean) with the partial replacements of [relative tensor prices](../QuantumBoxHeights/RelativePrices.md) and the calibration step of [valued interpolation](../QuantumBoxHeights/ValuedInterpolation.md).

## 1. Exact simulation and the criterion

Let $K$ be a subfield of $\mathbb C$. Use $d\ge2$ labelled sites, grouped products denoted by juxtaposition, and direct sums with separate blocks at every site. For $0<p\le1$ let $\Sigma_p(K)$ consist of nonnegative tensor functions $f$ which are multiplicative on products, additive on direct sums, equal to $|c|^p$ on scalars, and monotone for exact box simulation.

Write $S\sqsubseteq T$ if $S$ is simulated by $T$. For each partition of the sites into groups, use as labels at a group the tuples of its site labels. To simulate $S$, assign to each subset of its labels at a group a subset of the labels there for $T$, with the assignments chosen separately by group. For every tuple of requested subsets the sum of entries in their box in $S$ must be the sum in the assigned box in $T$. This is exactly the complete experiment characterization of [Archimedean heights, Section 1](ArchimedeanHeights.md), and is preserved by tensoring and taking direct sums. Ordinary sums are simulated by direct sums.

Consider any family of nonzero tensor pairs $A_i,B_i$ over $K$ with targets $\lambda_i>0$. Adjoin to this family
$$
 (A_i,B_i,\lambda_i)=(\Delta_m,1,m)
 \qquad (m\ge1),
$$
where $\Delta_m$ is the direct sum of $m$ unit scalars. For finitely supported nonnegative integer vectors $k$ use $A^k=\prod_i A_i^{k_i}$, and similarly for $B,\lambda$.

**Criterion.** There exists a single $f\in\Sigma_p(K)$ with
$$
 f(A_i)\ge\lambda_i f(B_i)\quad\text{for every }i
 \tag{1}
$$
if and only if every exact simulation
$$
 A^k\sqsubseteq\bigoplus_j c_j A^{k-u_j} B^{u_j},
 \qquad 0\le u_j\le k,\quad c_j\in K
 \tag{2}
$$
satisfies
$$
 \sum_j |c_j|^p \lambda^{-u_j}\ \ge\ 1 .
 \tag{3}
$$
Upper bounds and equalities are included by reversing the pair and inverting the requested ratio. There is no lower restriction of one on any ratio, and infinite families are allowed. Each witness to failure involves only finite data.

## 2. Proof

Necessity follows from applying $f$ to (2) and dividing by $f(A^k)$, which is positive by entry selection. For sufficiency define
$$
 P(T)=\inf\left\{\sum_j |c_j|^p\lambda^{-u_j}:
  T A^k\sqsubseteq\bigoplus_j c_j A^{k-u_j}B^{u_j},\quad 0\le u_j\le k
 \right\}.
$$
It is finite by the entry expansion with $k=0$, since one diagonal label per entry with that scalar weight simulates the tensor. We have $P(1)=1$ by (3), and $P$ is homogeneous of exponent $p$ by scaling and reversing the scaling. It is zero on the zero tensor and monotone for simulation. Tensoring two witnesses gives submultiplicativity. Increasing $k$ by adjoining common $A$ factors preserves a witness, so two witnesses may be brought to a common $k$ and combined by direct sum. This proves direct-sum subadditivity.

Further,
$$
 P(TA_i)\ge \lambda_i P(TB_i)
 \quad\text{for all }T,i.
 \tag{4}
$$
Tensor any witness for $TA_i$ by $B_i$ and include the displayed factor $A_i$ with $A^k$ on the left. Both $k$ and each $u_j$ increase by $e_i$ and the cost is divided by $\lambda_i$.

Choose a pointwise minimal nonnegative function $q\le P$ with the preceding properties, including unit normalization, scalar homogeneity, monotonicity, both subadditivity on direct sums and submultiplicativity, and (4). This is possible by Zorn's lemma since descending chains have pointwise infima with those properties. In the inequalities involving two inputs the two infima can be approximated simultaneously along the chain. By entry selection $q(T)\ge\max_i |T_i|^p$. Also $q(\Delta_m)=m$ by (4) at $T=1$ and the direct-sum upper bound.

Replace $q$ by
$$
 q_\infty(T)=\lim_n q(T^n)^{1/n}=\inf_{n\ge1}q(T^n)^{1/n}.
$$
The limit exists by submultiplicativity. This function retains all the properties. For (4), apply it successively to the $n$ displayed copies of $A_i$ before taking roots. For direct sums take $a>q_\infty(T)$ and $b>q_\infty(S)$, so $q(T^n)\le C a^n$ and $q(S^n)\le C b^n$ for some constant and all $n\ge0$. Expanding the power of the direct sum gives an upper bound $C^2(a+b)^n$ by subadditivity and submultiplicativity. Take roots and then infima. By minimality $q=q_\infty$, so $q$ has exact powers.

For fixed nonzero $U$, next replace $q$ by
$$
 q_U(T)=\lim_n q(TU^n)/q(U)^n .
$$
The ratios decrease from $q(T)$ and are one for the unit. Again all properties persist. For the product use $q(TS U^{2n})\le q(TU^n)q(SU^n)$. For the direct sum use distributivity and for (4) include $U^n$ with $T$. Minimality now gives $q=q_U$. Shifting the index yields $q(TU)=q(T)q(U)$.

Finally the $n$-th power of $T\oplus S$ simulates any one of its groups of summands containing the same number of copies of $T$. Since these groups are products with shared diagonals, $q(T\oplus S)^n$ dominates each binomial term of $(q(T)+q(S))^n$. It therefore dominates their sum divided by $n+1$. Taking roots gives additivity, proving the criterion with $f=q$. $\square$

## 3. Extension to the complex numbers

For every $K$ the restriction map
$$
 \Sigma_p(\mathbb C)\longrightarrow\Sigma_p(K)
 \tag{5}
$$
is onto. Indeed prescribe a given point by exact ratios to the unit on all nonzero tensors over $K$. If a finite violation (2)–(3) exists after extension to $\mathbb C$, fix the subset assignments in all complete experiments. Matching the box sums is then a finite system of linear equations in the $c_j$ with coefficients and constant terms in $K$. The strict cost violation persists under sufficiently small perturbation. If $K$ is dense in $\mathbb C$, use linear elimination to approximate the solution within the solution space by one over $K$. If $K$ is real, first take real parts of the $c_j$, which retains the equations and cannot increase the cost. Approximate this real solution by a $K$-solution. Either way there is a contradiction over $K$.

Every point satisfies
$$
 |f(T)-f(Q)|\le\sum_j|T_j-Q_j|^p
 \tag{6}
$$
on each shape, by ordinary subadditivity and the entry expansion. Thus (5) is injective if $K$ is nonreal, and for real $K$ the fibres are the same as for $K=\mathbb R$.

**Real fibres.** The fibres of restriction to $\mathbb R$ are exactly the orbits under $f\mapsto\bar f$, where $\bar f(T)=f(\overline T)$.

To prove this, first recover
$$
 M(T)=\max(f(T),f(\overline T))
$$
from the real data alone. Indeed set
$$
 m_n=\max\{f(\operatorname{Re}T^n), f(\operatorname{Im}T^n)\}.
$$
The usual real and imaginary parts applied entrywise, scalar homogeneity and ordinary subadditivity give
$$
 M(T)^n\le 2 m_n,\qquad m_n\le 2^{1-p} M(T)^n.
$$
Thus $M(T)=\lim_n m_n^{1/n}$.

The sum $f(T)+f(\overline T)$ is $M(T\oplus\overline T)$. Therefore we know the unordered pair of values for every $T$. If they agree everywhere there is no remaining ambiguity. Otherwise choose one $U$ with unequal values and orient by $f(U)>f(\overline U)$, conjugating if necessary. For every $T$ and all sufficiently large $n$ we have
$$
 f(T)=M(U^{\oplus n}\oplus T)-n M(U).
$$
This orients the entire point, proving the claim. It leaves open whether a two-element orbit occurs.

In particular the real spectrum is homeomorphic to the complex spectrum modulo conjugation, in the topology of pointwise convergence. Indeed each spectrum is compact Hausdorff, being defined by closed conditions in a product of intervals with upper endpoints $\sum_j|T_j|^p$ by entry expansion. One can use standard finite label sets throughout. The continuous bijection from the compact quotient to the real spectrum is thus a homeomorphism.

## 4. A direct test for matrix simulations

For a concrete family of restrictions on (2), flatten by any bipartition of sites into nonempty groups. We record a strengthening of the Gaussian argument in [Schatten boxes, Section 2](SchattenBoxes.md). If $T\sqsubseteq Q$ with the tensors now viewed as these matrices, then every matrix $ATB^*$ with the columns of $A,B$ of Euclidean norm at most one is **exactly** a matrix $A' Q B'^*$ with the same column bounds. No tensor powers are needed for this assertion.

Indeed let $g$ be a standard complex Gaussian in the output dimension for $A$ and $c=\mathbb E(\operatorname{Re}g_1)_+$. Any zero-one variable $Z$, with arbitrary dependence on $g$, satisfies
$$
 \|\mathbb E[gZ]\|_2
 =\sup_{\|v\|_2=1}\mathbb E[\operatorname{Re}(v^*g)Z]
 \le c .
$$
Generate the question $a$ on row labels of $T$ as in the cited proof so that $\mathbb E[g a^{\mathsf t}]=cA$. Explicitly, for each nonzero column $u$ take the bit for $\operatorname{Re}(u^*g)>0$ thinned by independent probability $\|u\|_2$, and use zero for the zero column. Use an independent Gaussian $h$ and question $b$ on column labels for $B$. The separate assigned questions $a',b'$ on $Q$ preserve the box sum for each realization. Taking expectations after multiplying on the left by $g$ and on the right by $h^*$ gives the asserted identity with
$$
 A'=c^{-1}\mathbb E[g(a')^{\mathsf t}],\qquad B'=c^{-1}\mathbb E[h(b')^{\mathsf t}].
$$
The displayed bound on each bit proves the column constraints.

Consequently the Schatten examples in the cited proof give points fixed by conjugation for every $p$ and each bipartition. Their conjugation invariance also follows directly by conjugating the optimizing matrices. All arguments are informal.
