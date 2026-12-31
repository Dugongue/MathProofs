# Rigidity and quantitative stability of the four-setting qutrit incompatibility bound

Four qutrit measurements attain the sharp generalized visibility if and only if they are a complete set of mutually unbiased bases, allowing disjoint classical splittings of outcomes. More precisely, excess visibility is comparable to the least total loss in decoding such a set of bases, with constants independent of outcome counts. This answers the minimizer question in the notes to Physics Commons PC-91218 [A]. The result includes standard Borel outcome spaces.

**Input.** We use the finite sum-of-squares certificate of Abylkairov [A, Proposition 8] as an external computer-assisted result. In particular we use strict Gram positivity, which is stronger than the value of the optimum alone. The new argument is analytic and algebraic. It does not reverify the certificate. We give the symbolic entries needed for the estimates.

## 1. Statement

Let $E=(E_x)_{x=1}^4$ be four positive operator valued measures (POVMs) on $\mathbb C^3$, normalized by $E_x(\Omega_x)=I$. Let $\eta_g(E)$ be the supremum of $\eta$ such that a POVM on the product of the outcome spaces has each marginal $M_x\ge\eta E_x$ in the operator order on every measurable set. Noise may depend on the setting. Call the excess over
$$
 c=\frac{3+\sqrt5}{8}
$$
the visibility gap.

Write $\tau_x=\operatorname{tr}E_x$ and $E_x(da)=\rho_x(a)\tau_x(da)$. The density is positive of trace one almost everywhere, by taking scalar Radon–Nikodym derivatives of the matrix entries and testing on a countable dense set. In finite sums zero effects may be omitted.

A complete set $P$ of mutually unbiased bases (MUBs) consists of four orthonormal bases of ray projections $P_{xj}$, $j=0,1,2$, with $\operatorname{tr}P_{xj}P_{yk}=1/3$ for $x\ne y$. Define
$$
 D(E)=\min_P \sum_x\int\left(1-\max_j\operatorname{tr} P_{xj}\rho_x(a)\right)\,d\tau_x(a).
$$
The minimum exists by compactness and continuity. Equivalently $D(E)/12$ is the smallest average error probability when the setting is known, a uniformly random vector of the corresponding basis is measured, and settings are equally likely.

**Theorem 1.** There is a constant $b>0$ such that for every quadruple
$$
 bD(E)\le \eta_g(E)-c\le D(E)/12 .
$$
Consequently equality $\eta_g(E)=c$ holds exactly when each setting is a disjoint splitting of its basis measurement in a complete MUB. Explicitly, up to null sets there are partitions $\Omega_x=\coprod_j A_{xj}$ with $E_x(da)=P_{xj}\tau_x(da)$ on $A_{xj}$ and $\tau_x(A_{xj})=1$. All complete qutrit MUBs are equivalent up to a common unitary and permutations of settings and outcomes. For finite measurements a splitting allows repeated rays with positive weights summing to one and arbitrary zero effects.

We give a second equivalent measure of the gap. Refine each $E_x$ into rank-one projections $Q$ with weight measure $\mu_x$, so that $\int Q\,d\mu_x=I$ and forgetting the extra label returns $E_x$. Define
$$
 \delta(Q,R)=\operatorname{tr}(QR)-1/3,\qquad
 B_{xy}=\iint \delta(Q,R)^2\,d\mu_x(Q)d\mu_y(R),\qquad
 B=\sum_{x<y}B_{xy}.
$$
Labels may be retained in these integrals. The gap is comparable to the supremum of $B$ over refinements. For rank-one measurements one can use the original $B$ itself.

## 2. Extracting three squares from a strict face

We specify the input of [A, §§3–5]. For unit vectors $v_i$ put $Q_i=v_iv_i^*$ and $\delta_{ij}=\delta(Q_i,Q_j)$. The symmetric positive parent density $F$ of [A] integrates to $I$ against $\prod_i d\mu_i$. Its first marginal density with respect to $\mu_1$ is
$$
 c Q_1 + S_1(Q_1),\qquad
 S_1(Q_1)=\int\Psi(Q_1,Q_2,Q_3,Q_4)\,d\mu_2 d\mu_3 d\mu_4 .
$$
Here $\Psi$ averages two positive blocks over permutations of slots $2,3,4$. One summand before averaging is $G N Y N^*G^*$, where $G$ has the 49 column generators of residual block D, $N$ is its coefficient matrix and the real symmetric $44\times44$ matrix $Y$ is positive definite. In particular $Y\ge\lambda I$ for a fixed $\lambda>0$.

The same input applies to integrals. Indeed [A, Proposition 8] uses linear combinations of pointwise determinant relations, permutations, and single-slot cancellations from $\int Q\,d\mu=I$ and $\int d\mu=3$. Alternatively, for each slot the integrals of the finitely many real and imaginary monomials in these identities, including the first moments, are reproduced by finite positive quadrature. Apply the convex hull theorem to their joint compact range on the unit sphere after dividing the measure by three. Apply the finite identities to those quadratures, keeping slot 1 fixed for the marginal assertion. A measurable unit representative of a ray is obtained by making its first nonzero coordinate positive.

Set
$$
 U=v_2\langle v_4,v_3\rangle+v_3\langle v_4,v_2\rangle ,
$$
with inner product linear in its second argument. With zero-based indices the following are entries of [A, certificate, block D]:

| Generator | Column vector |
|---|---|
| $g_0$ | $U$ |
| $g_1$ | $Q_1 U$ |
| $g_{10}$ | $\operatorname{tr}(Q_2Q_3)U$ |
| $g_{11}$ | $\operatorname{tr}(Q_1Q_4)U$ |

Columns $43,40,23,9$ of $GN$ are respectively
$$
 g_0-3g_{15},\quad g_1-3g_{15},\quad
 g_{10}-g_{15},\quad g_{11}-g_{15}.
$$
Subtract the second from the first, and a third of the first from each of the last two. This gives
$$
 (I-Q_1)U,\qquad \delta_{23}U,\qquad\delta_{14}U.
$$

For a column $h$ write $[h]=hh^*$. Since $[h-k]\le2[h]+2[k]$, the sum of the three extracted squares is bounded by four times the sum of the original four squares. The identity permutation in the average has weight $1/6$. Hence
$$
 \Psi\ \ge\ \frac{\lambda}{24}\left([(I-Q_1)U]
                 +\delta_{23}^2[U]+\delta_{14}^2[U]\right).
 \tag{1}
$$
By symmetry we can permute the last three labels freely in this inequality.

## 3. From local slack to a global gap

For fixed $Q_4$ or fixed $Q_2,Q_3$, respectively, expansion and frame normalization give
$$
 \int[U]\,d\mu_2d\mu_3=2(I+Q_4),
 \qquad
 \int[U]\,d\mu_4=(Q_2+Q_3)^2 .
$$
Indeed the cross terms in the first formula each give $Q_4$ and in the second they give $Q_2Q_3$ and $Q_3Q_2$. Integrating over all three slots gives $8I$.

Fix $Q_1$ and a unit test vector $z$, and put $Z=zz^*$, $a=1-\operatorname{tr}(Q_1Z)$, $s=z^* S_1(Q_1) z$ and $k=\lambda/24$. Using the three terms of (1) separately, including the exchange $2\leftrightarrow4$ for the middle term, gives
$$
 s\ge8ka,\qquad
 s\ge2k\int\delta_{12}^2\,d\mu_2,\qquad
 s\ge k\iint\delta_{23}^2\, z^*(Q_2+Q_3)^2 z\,d\mu_2d\mu_3 .
$$

The last term alone can miss directions. To recover them, use
$$
 1/3\le |\delta_{12}|+\sqrt{2a}+\operatorname{tr}(ZQ_2).
$$
This follows from the Hilbert–Schmidt norm of $Z-Q_1$. The square of the final summand is at most $z^*(Q_2+Q_3)^2 z$ by positivity and Cauchy–Schwarz. Squaring the inequality and integrating against $\delta_{23}^2 d\mu_2 d\mu_3$ gives
$$
 B_{23}\le27\left(3\int\delta_{12}^2\,d\mu_2+18a+s/k\right)\le 135s/k ,
$$
using $|\delta_{23}|\le1$. Therefore, with $h=k/135$, every marginal satisfies
$$
 S_i(Q_i)\ge h B_{xy} I\qquad (i\notin\{x,y\}).
 \tag{2}
$$

Choose a pair $x,y$ with $B_{xy}\ge B/6$ and put $r=hB/6$. Both settings outside that pair have visibility at least $c+r$ under this parent, since $I\ge Q_i$. The inequality persists under forgetting labels.

There is a second parent giving $2/3$ on both $x$ and $y$. Measure one of them with equal probabilities and output all unmeasured coordinates independently according to $\tau_i/3$. On either chosen setting the marginal is $\tfrac12 E_i+\tfrac16 I\tau_i\ge\tfrac23 E_i$. Mix this parent into the first with weight $r/(1+r)$. On the pair the gain over $c$ is at least $(2/3-c)r/(1+r)$. On the other settings it is at least $(1-c)r/(1+r)$. Since $B\le54$ and $c<2/3$, this proves
$$
 \eta_g(E)-c\ \ge\
 \frac{(2/3-c)h}{6(1+9h)} B
 \tag{3}
$$
for every refinement, including refinements of measurements with nonprojective effects.

## 4. Selecting four triples by squared determinants

We now prove $D(E)\le C B$ for rank-one measurements. All constants below are absolute. The idea is to record a common choice of independent columns by a determinant, as in the common-column arguments of [G, §10.1] and [J, §2.1]. Here the squared determinant supplies a probability weight, and we retain costs involving columns outside the selected set.

Work in the real eight-dimensional Euclidean space of traceless Hermitian matrices with Hilbert–Schmidt inner product. Define $q(Q)=Q-I/3$ and the operator
$$
 T_x=\int q(Q)\otimes q(Q)\,d\mu_x(Q)
$$
where $u\otimes u$ stands for $H\mapsto\langle u,H\rangle u$. Then $\operatorname{Tr}T_x=2$, since $\|q(Q)\|^2=2/3$. Moreover $0\le T_x\le I_8$, since $(\operatorname{tr}QH)^2\le\operatorname{tr}QH^2$ and $\int Q\,d\mu_x=I$. We have $\operatorname{Tr}T_xT_y=B_{xy}$ for distinct settings. For $t=\operatorname{tr}QR$,
$$
 e_x=\iint t(1-t)\,d\mu_x(Q)d\mu_x(R)
     =2-\operatorname{Tr}T_x^2 .
$$
Indeed the integral of $t$ is 3 and that of $t^2$ is $1+\operatorname{Tr}T_x^2$. Taking the squared Hilbert–Schmidt norm gives the exact identity
$$
 \sum_x e_x+\left\|\sum_x T_x-I_8\right\|_{\rm HS}^2=2B .
 \tag{4}
$$

At each setting independently select an ordered triple of rays with joint law
$$
 \frac{|\det(v_1,v_2,v_3)|^2}{6}\prod_{j=1}^3 d\mu_x(Q_j) .
$$
To see normalization, integrate out $v_3$ using the resolution of the identity. The squared volume becomes $1-\operatorname{tr}Q_1Q_2$, the squared area of the first two columns. Integrating out $v_2$ gives 2, and finally 6 after integration over $v_1$. Thus a single slot has law $\mu_x/3$ and two slots have density $(1-t)/6$ against $\mu_x^{\otimes 2}$.

Write $R_{xj}$ for the selected rays. Consider the following three nonnegative costs:

1. The sum over all settings and unordered pairs of slots within each setting of $\operatorname{tr}R_{xj}R_{xk}$.
2. The sum over $x<y$ and all $j,k$ of $\delta(R_{xj},R_{yk})^2$.
3. The sum over ordered pairs $x\ne y$ and slots $j$ of $\int \delta(Q,R_{yj})^2\,d\mu_x(Q)$.

Their expectations are respectively $\sum_x e_x/2$, $B$, and $2B$. By (4) there is a choice with total cost at most $4B$. In particular the selected unit representatives within each setting have off-diagonal inner products $O(\sqrt B)$ and all cross-setting squared moduli differ from $1/3$ by $O(\sqrt B)$. The third cost will control even the rays that were never selected.

## 5. Rounding twelve rays and controlling the rest

**Lemma 2.** Suppose four triples of unit vectors in $\mathbb C^3$ have within-triple off-diagonal inner products of modulus at most $u$ and cross-triple squared moduli within $u$ of $1/3$. For sufficiently small $u\ge0$ their ray projections are each within $O(u)$ in Hilbert–Schmidt norm of a complete MUB, with the specified grouping.

**Proof.** We give the details because compactness alone would lose the exponent. Orthogonalize the first triple by polar decomposition. Its Gram matrix differs from the identity by $O(u)$, so the correction is $O(u)$ by the scalar estimate for the inverse square root near 1. Apply a common unitary to send the corrected triple to the coordinate basis. All later estimates permit changing the absolute constant in $O(u)$.

Write $\omega=\exp(2\pi i/3)$. We use the following elementary fact. Three numbers of modulus one whose sum is $O(u)$ are, after permutation, within $O(u)$ of $\alpha(1,\omega,\omega^2)$ for some $|\alpha|=1$. Indeed divide by the first to get $1+s+t=O(u)$. Then $|1+s|^2=1+O(u)$ forces $\Re s=-1/2+O(u)$ and therefore $s=\omega^{\pm1}+O(u)$. This determines $t$. If their product is one then $\alpha^3=1+O(u)$, so they are within $O(u)$ of a permutation of the three cube roots of unity.

All entries of the last three triples have modulus $1/\sqrt3+O(u)$. By diagonal phases make the first vector of the second triple close to the constant vector, and adjust individual vector phases so that first coordinates are positive. Its other two vectors, by near-orthogonality to the constant vector and the preceding fact, are close to the two remaining normalized Fourier columns. They must use distinct columns by near-orthogonality to each other.

For a vector in either remaining triple write its entries as $z_r/\sqrt3+O(u)$ with $|z_r|=1$, $z_0=1$, indices modulo three. Its near-unbiasedness to the Fourier basis says
$$
 \left|\sum_r z_r\omega^{-ar}\right|^2=3+O(u)\qquad(a=0,1,2).
$$
Fourier inversion of this expanded square gives $\sum_r z_{r+1}\overline{z_r}=O(u)$. These three ratios have product one. They are close to a permutation of the cube roots. Every permutation of $\mathbb F_3$ is affine with nonzero slope, so the ratios are $\omega^{2br+b+a}+O(u)$ for some $b\ne0$ and $a\in\mathbb F_3$. Multiplying consecutive ratios shows that the vector is close to
$$
 f_{b,a}(r)=3^{-1/2}\omega^{br^2+ar}.
$$
For fixed $b$ the three columns form a basis. For unequal $b$ the squared inner products are $1/3$, since on expanding the squared Gauss sum each nonzero difference of arguments leaves a nonconstant linear character. Thus each remaining triple uses three distinct columns of one basis, and different triples must use different bases for sufficiently small $u$. This proves the lemma. At $u=0$ it recovers the classification of complete qutrit MUBs [B]. $\square$

Apply the lemma to the choice in Section 4, obtaining $P_{yj}$ within $O(\sqrt B)$ of $R_{yj}$. We may assume $B$ sufficiently small, since $D\le12$ deals with all larger values by changing the constant. The third cost, Cauchy–Schwarz and the bounded total mass imply
$$
 \sum_{x\ne y}\sum_j\int\delta(Q,P_{yj})^2\,d\mu_x(Q)\le C_1 B .
$$

For each setting $y$ the three centered projections $P_{yj}-I/3$ form a Parseval frame for the two-dimensional traceless diagonal space of that basis. Indeed the inner products with a traceless matrix are its diagonal entries in the basis. These four spaces are orthogonal by unbiasedness and exhaust the traceless space. Hence, with $p_j=\operatorname{tr}(Q P_{xj})$,
$$
 1-\max_j p_j
 \ \le\ 1-\sum_j p_j^2
 \ =\ \sum_{y\ne x}\sum_j \delta(Q,P_{yj})^2 .
$$
Integration gives the promised bound for rank-one measurements.

## 6. Why arbitrary effects cannot hide a different equality case

An arbitrary spectral refinement can have small loss even when forgetting labels destroys the information. We use two refinements at once.

At a trace-one density $\rho=\sum_{i=0}^2 p_i[e_i]$ choose an orthonormal eigenbasis in decreasing order of eigenvalue. For general outcome spaces this can be done measurably by projecting the coordinate vectors into the ordered spectral subspaces and using Gram–Schmidt with the first nonzero pivot. Define
$$
 w_k=\sum_{i=0}^2\sqrt{p_i}\,\omega^{ki} e_i,\qquad k=0,1,2.
$$
These are unit vectors and $\rho=\tfrac13\sum_k[w_k]$. Refine $\rho$ with weights $p_i/2$ on $e_i$ and $1/6$ on $w_k$. Multiply by $d\tau_x$ on the original labels. This defines one refinement before choosing any candidate bases.

Fix a basis $P_j$ in the setting and write $f(v)=1-\max_j v^*P_jv$. For unit vectors $v,w$ and $t=|\langle v,w\rangle|^2$ we have
$$
 t(1-t)\le2(f(v)+f(w)).
$$
If the maximizing labels agree, use the triangle inequality for the distance $\sqrt{1-t}$, the Hilbert–Schmidt distance of the ray projections divided by $\sqrt2$. If they differ, project onto the maximizing ray of $v$ and its complement to obtain $|\langle v,w\rangle|\le\sqrt{f(w)}+\sqrt{f(v)}$.

Write $e=\tfrac12\sum_i p_i f(e_i)+\tfrac16\sum_k f(w_k)$. For $v=e_0,w=w_k$ one has $t=p_0\ge1/3$. Averaging yields
$$
 1-p_0\le6\left(f(e_0)+\tfrac13\sum_k f(w_k)\right)\le36e .
$$
Consequently
$$
 1-\max_j\operatorname{tr}(P_j\rho)
 \le1-p_0+p_0 f(e_0)\le38e .
$$
Apply the rank-one result to this joint refinement and use its candidate complete MUB in the last inequality. Thus $D(E)\le38 C_1 B$ for this refinement. Together with (3) this gives the lower bound of Theorem 1.

## 7. The upper bound by four column volumes

Select one ray per setting of a complete qutrit MUB. Write $S$ for their sum. We prove
$$
 \|S\|\le L=(3+\sqrt5)/2=4c
 \tag{5}
$$
by hand. Use Lemma 2 at zero error to work with the coordinate basis and the three bases $f_{b,a}$ above for $b=0,1,2$.

Each triple of selected vectors has squared determinant 0 or $1/3$. For a triple including a coordinate vector this follows by expanding along that column, leaving a difference of cube roots divided by three, up to phase. For three chirps one can first move any one of their bases to the coordinate basis. Multiplication by $\omega^{-br^2}$ sends the chosen basis to Fourier columns, then inverse Fourier transform sends it to the coordinate basis. These operations permute the collection of bases up to phases and column permutations. For the second operation this follows by completing the square in $\sum_r\omega^{dr^2+(a-s)r}$ for $d\ne0$, whose dependence on the output index $s$ is the factor $\omega^{-(a-s)^2/(4d)}$.

At least one triple is singular. Translate indices so the selected coordinate vector is at 0, which preserves the other bases up to phases and column permutations. Write the other selected columns as $f_{b,a_b}$. If two $a_b$ coincide then, on deleting row 0, those columns are proportional since $1^2=2^2$ modulo three. Otherwise $a_b=mb+n$ with $m\ne0$. In the matrix of the three chirps, row $-m$ is proportional to row 0, since $r^2+mr=0$ there.

Cauchy–Binet now gives $\det S\le1$. Since $\operatorname{tr} S=4$ and $\operatorname{tr} S^2=8$, every eigenvalue $z$ satisfies $z(z-2)^2=\det S$. This is increasing for $z>2$ and equals 1 at $L$, proving (5).

Choose a minimizing $P$ for $D(E)$ and at each outcome choose a maximizing label $j_x(a)$, resolving ties by the first index. For any parent $M$ at visibility $\eta$ integrate the sum of the four assigned projections against $M$ and take the trace. By (5) this gives
$$
 \eta(12-D(E))
 \le \sum_x\int\operatorname{tr}( P_{x,j_x(a)} M_x(da))
 \le 3L=12c .
$$
Here the first inequality follows by the marginal inequalities on the three label sets. Therefore $\eta-c\le\eta D(E)/12\le D(E)/12$. Taking the supremum proves the upper bound. Combining this with (3) and Section 6 proves the comparison with the supremal refinement energy.

Finally $D(E)=0$ forces $\rho_x(a)$ to be the assigned pure state almost everywhere. Normalization gives mass one to each label set. The converse follows directly. This proves Theorem 1. $\square$

## 8. Consequences

**Recovery in trace norm.** If $\eta_g(E)\le c+\varepsilon$, postprocess each measurement by its three decoded labels. The resulting POVMs are within $O(\sqrt\varepsilon)$ in summed trace norm of a complete MUB. In fact there is a splitting of a complete MUB on the original outcome spaces this close in total trace-norm variation, for small enough $\varepsilon$.

To see this, replace each density by its assigned projection. The integrated trace-norm error summed over settings is at most $2\sqrt{12D(E)}$ by Cauchy–Schwarz and $\|\rho-P\|_1\le2\sqrt{1-\operatorname{tr}(\rho P)}$ for a ray $P$. The latter follows by convexity from the pure-state identity. At each setting the sum of absolute deviations of the three label masses from 1 equals the trace norm of the replacement's normalization error, hence is no greater than the replacement cost. For small gap all masses are positive. Rescale the measure on each label set to mass one. This costs at most the replacement cost a second time.

**The quadratic scale is necessary.** Rotate the first two coordinate vectors of the standard MUB by a small real angle $\theta$ and keep the other bases fixed. Using the original MUB in the decoding bound gives $D\le2\sin^2\theta$. The squared overlap of the first rotated ray with the constant Fourier vector is $(1+\sin(2\theta))/3$, so (3) gives a gap at least a positive constant times $\sin^2(2\theta)$. The overlap discrepancy is also a lower bound, up to an absolute factor, for the summed trace-norm distance to any disjoint splitting on the same three labels per setting. Indeed such a splitting is a basis measurement and the change of an overlap is bounded by the sum of the trace norms of the changes of its two arguments. Thus the square-root recovery exponent cannot be increased.

## References

* [A] Y. Sultan Abylkairov, [Four mutually unbiased qutrit bases are maximally incompatible under arbitrary noise](https://github.com/sultan11th/physics-commons-research/tree/82e890800faef1e188350ef424abedc937e2d145/pc-91218), Physics Commons [PC-91218](https://github.com/OpenRSI-Foundation/physics-commons/issues/11558). See the [proof](https://github.com/sultan11th/physics-commons-research/blob/82e890800faef1e188350ef424abedc937e2d145/pc-91218/proof.md), §§3–5, and the [certificate](https://github.com/sultan11th/physics-commons-research/blob/82e890800faef1e188350ef424abedc937e2d145/pc-91218/certificate.json), residual block D.
* [B] S. Brierley, S. Weigert and I. Bengtsson, [All mutually unbiased bases in dimensions two to five](https://arxiv.org/abs/0907.4097), Quantum Information and Computation 10 (2010), 803–820.
* [D] S. Designolle, [Most incompatible measurements and sum-of-squares optimisation](https://arxiv.org/abs/2509.10381).
* [G] D. Ganz, [The complexity of tensor subrank and border subrank](https://hexagonmath.org/2612.02495v1), §10.1. For a different universal measurement certificate see [Sharp universal incompatibility of three four-outcome quantum measurements](https://hexagonmath.org/2612.00398v1).
* [J] A. Ju, [Symmetry, ordered words and arithmetic at scalar saturation of multiplication tensors](https://hexagonmath.org/2612.13386v1), §2.1.
