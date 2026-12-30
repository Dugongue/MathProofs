# Weighted stable rank for the cubic coefficient equations

Retain the notation of [the linear bound](../LinearCubicBound/README.md) and [the balanced cubic bound](README.md). Thus $e=2g+k$, $g,k\ge1$, and
$$
 M=\max(3,1+g/k),\qquad
 C_0=\max\left(2,\frac{3e+1-g}{2(e+1-g)}\right).
$$
Put $R(p)=p+\sqrt p+1/2$ for $p>0$.

**Theorem.** The ordinary-jet conclusions of the linear bound hold as soon as
$$
 n\ge16 C_0 R(2M).
$$
In particular $311$ variables suffice when $e\ge5g/2$ and $287$ suffice when $e\ge3g$. This applies to every smooth projective cubic in that many variables over an algebraically closed field of characteristic zero, every smooth connected projective source curve and every bundle in the indicated range. The full affine coefficient scheme, with arbitrary terms of degree at most two added to its equations, is a nonempty integral complete intersection with terminal singularities and normal integral jets of the expected dimensions. For the finite local algebra statement in §7 of the linear bound it suffices that
$$
 n\ge40\cdot2^h R(2^h M).
$$

## 1. A weighted estimate from products of subspaces

For a trilinear form $B$ we use the G-stable rank $\rho_\beta(B)$ with positive real weights $\beta=(\beta_1,\beta_2,\beta_3)$. By [Derksen, Corollary 4.2 and Theorem 4.4](https://arxiv.org/pdf/2002.08435) it is the infimum over independent choices of bases in the three arguments of the minimum cost
$$
 \sum_i\beta_i\sum_j w_{ij}
$$
of a fractional cover of the support in those bases. Such a cover assigns a nonnegative weight $w_{ij}$ to each basis vector, with $\sum_i w_{i j_i}\ge1$ whenever the coefficient at $(j_1,j_2,j_3)$ is nonzero.

Suppose that every triple of subspaces satisfying $B(H_1,H_2,H_3)=0$ obeys
$$
 r\le\sum_i c_i\operatorname{codim} H_i
 \tag{1}
$$
for some positive $c_i$. Take $0<\ell_i\le1$ with $\sum_i\ell_i=2$. Then
$$
 \rho_\beta(B)\ge r,\qquad \beta_i=c_i/\ell_i.
 \tag{2}
$$

To see this, the length conditions give the triangle inequalities. Take oriented successive side vectors $v_i$ of a possibly degenerate closed triangle in $\mathbb R^3$ of these lengths. For a uniformly distributed unit vector $z$ on the sphere put
$$
 U_i=\tfrac12(\ell_i+\langle z,v_i\rangle).
$$
The three variables sum to one and each is uniform on $[0,\ell_i]$, since the area of a spherical zone on the unit sphere is $2\pi$ times its height. Fix bases and a fractional cover. In argument $i$ take $H_i$ spanned by the basis vectors with $w_{ij}<U_i$. Every triple of selected vectors has weight sum strictly below one. Thus the form vanishes on those subspaces and (1) gives
$$
 r\le\sum_i c_i\sum_j\Pr(U_i\le w_{ij})
 =\sum_i c_i\sum_j\min(1,w_{ij}/\ell_i)
 \le\sum_i\beta_i\sum_j w_{ij}.
$$
This proves (2) in every choice of bases.

## 2. Matching the weights to geometric rank

Suppose $c=(p,p,1)$. For a trilinear form $Q$ of geometric rank $\gamma(Q)$ there are three subspaces on which it vanishes with codimensions $(a,j,j)$ and $a+j=\gamma(Q)$. Indeed choose a component of a rank-$j$ stratum of the first argument of codimension $a$ realizing the minimum of $a+j$ by counting the second-argument kernels. Use its tangent space at a general smooth point of the reduced component and the two matrix kernels there, as in §2 of the linear bound. In adapted bases give weight one to complementary basis vectors and zero to those in the subspaces. This gives
$$
 \rho_\beta(Q)\le\beta_1 a+(\beta_2+\beta_3)j
 \le\max(\beta_1,\beta_2+\beta_3)\gamma(Q).
$$

Choose $s=\sqrt p$ and $R=R(p)$. The lengths
$$
 (\ell_1,\ell_2,\ell_3)=
 \frac1R\big(s^2,s(s+1),s+1\big)
$$
sum to two. For $p\ge1$ the largest is $\ell_2=(R-1/2)/R<1$. The resulting weights satisfy $\beta_1=\beta_2+\beta_3=R$. This minimizes the displayed maximum among the allowed lengths, since for a maximum $R'$ one has $\ell_1\ge p/R'$ and $\ell_2+\ell_3\ge(s+1)^2/R'$ by Cauchy–Schwarz.

Over the complex numbers let $T$ be the symmetric trilinear tensor of the smooth cubic in $n$ variables. By [balancing the cubic](README.md) its G-stable rank with unit weights equals $n$. By [Derksen, Theorem 5.4](https://arxiv.org/pdf/2002.08435) the weights multiply coordinatewise under the supermultiplicativity inequality. Taking $Q=T\boxtimes B$ now yields
$$
 R(p)\gamma(T\boxtimes B)\ge \rho_\beta(T\boxtimes B)
 \ge \rho_{(1,1,1)}(T)\rho_\beta(B)\ge nr.
 \tag{3}
$$

## 3. Applying the bound to the curve

Take $B=D_\lambda$ given by $\lambda(xyz)$ on three copies of $V_A=H^0(L)\otimes A$, and let $r$ be the rank of the pairing $\lambda(xz)$ on $V_A\times W_A$ with $W_A=H^0(L^2)\otimes A$. The product estimates of §§1 and 7 of the linear bound give
$$
 \operatorname{codim}_{W_A}(H_1H_2)
 \le p(\operatorname{codim}H_1+\operatorname{codim}H_2),
$$
with $p=2M$ in ordinary length and $p=2^hM$ in embedding dimension at most $h$. If $D_\lambda(H_1,H_2,H_3)=0$, then $H_3$ maps into the annihilator of $H_1H_2$ under the pairing. This proves (1) with $c=(p,p,1)$.

The resulting geometric rank inequality (3) holds over every algebraically closed field of characteristic zero. For each functional one can descend the curve, bundle, section spaces and tensor data to a finitely generated field and embed it into the complex numbers. The pairing rank and dimension defining geometric rank are unchanged under algebraically closed extension. The specialization argument of §4 of the linear bound therefore applies directly to (3).

In ordinary length the rank-$r$ stratum for $r>0$ has dimension at most $4C_0r-C_0$ by [the balanced bound, §2](README.md). Hence the exponent after two differences and summing over this stratum is at most
$$
 4C_0r-C_0-\frac{nr}{4R(2M)}\le-C_0\le-2.
$$
In embedding dimension at most $h$ the corresponding exponent is at most
$$
 10\cdot2^h r-5-\frac{nr}{4R(2^h M)}\le-5.
$$
These are the required estimates for the exact subtraction of smooth-centred jets and the remaining arguments in §§5–7 of the linear bound.
