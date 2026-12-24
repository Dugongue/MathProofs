# A single-transformation criterion under diagonal translation invariance

Simultaneous translation of two integers preserves their difference. Suppose it also changes the empirical law of a pair of sequences by vanishing total variation. We show that the universal classification question in [B. Kuca, *Joint ergodicity — 40 years on*, Problem 17](https://arxiv.org/pdf/2603.18974#page=34) then depends only on the difference sequence. A failure can always be witnessed with all transformations equal.

## Statement

Let $\ell\ge2$. For an integer tuple $a$ let $\mu_N$ give mass $1/N$ to each of its first $N$ rows, counted with multiplicity. Assume

$$
\|\tau_v\mu_N-\mu_N\|_1\longrightarrow 0
\quad\text{for } v=e_1+e_2,\ e_3,\ldots,e_\ell .
\tag{1}
$$

Here $\tau_v$ denotes translation and the norm sums absolute masses. Write $\lambda_N$ for the law of $d=t_2-t_1$ under $\mu_N$.

Use commuting invertible probability-preserving transformations on a standard probability space $(X,\rho)$ and write $T_i$ also for their actions on functions. Expectations in $t$ use $\mu_N$.

* $J$ means that $\mathbb E_t\prod_i T_i^{t_i}f_i$ converges in $L^2(\rho)$ to $\prod_i\int f_i\,d\rho$ for every tuple of bounded functions.
* $P$ means that $\mathbb E_t\bigotimes_i T_i^{t_i}$ converges strongly on the product $L^2$ space to the projection onto constants.
* $D$ means that every $\mathbb E_t T_i^{t_i}T_j^{-t_j}$ for $i\ne j$ converges strongly to the projection onto constants. Write $D_w$ for the same assertion with weak operator convergence.

**Theorem.** Under (1), on each system,

$$
J\quad\Longleftrightarrow\quad P\ \text{and}\ D_w.
\tag{2}
$$

In particular $P$ and $D$ always imply $J$. The equivalence of $J$ with $P$ and $D$ holds on every system if and only if the following single-transformation condition holds.

> For every ergodic invertible probability-preserving transformation $R$, if $\sum_d\lambda_N(d)R^d$ tends weakly to the projection onto constants, it also tends strongly to that projection.

The same conclusions apply to arbitrary sequences of finitely supported probability laws satisfying (1).

## 1. Reduction to a pair

Either $J$ or $P$ implies that each $T_i$ is ergodic, by testing a single invariant indicator. Assume henceforth that all are ergodic. For $i\ge3$, (1) allows us to replace $f_i$ in a joint average by $H^{-1}\sum_{h=1}^H T_i^h f_i$ with an error tending to zero for each fixed $H$. The change for each shift is bounded in norm by the translation error times the product of the sup norms. The mean ergodic theorem then allows replacement by the integral, since the other factors are uniformly bounded. Use the same argument on simple tensors for $P$, extending by density and contraction. For a difference involving such a coordinate the identical averaging, using negative shifts if needed, gives strong convergence to constants. Thus it suffices to handle the first two coordinates.

Write $S=T_1$, $T=T_2$, $(u,v)=(t_1,t_2)$, $W=S\otimes T$ and let $Q$ be the orthogonal projection onto $\operatorname{Fix}(W)$. The product operators $P_N=\mathbb E_{u,v} S^u\otimes T^v$ tend strongly to zero on the orthogonal complement of this fixed space. Indeed (1) gives $\|P_N(I-W)\|\to0$ and the range of $I-W$ is dense in that complement.

We recall why $\operatorname{Fix}(W)$ is spanned in the closed sense by tensors of eigenfunctions with reciprocal eigenvalues. For $f\otimes g$ the squared norm of the projection is the mass of $zw=1$ for the product of the scalar spectral measures of $f$ under $S$ and $g$ under $T$. This follows by applying the mean ergodic theorem to $W$ and integrating the squared absolute Cesàro kernels. By Fubini only matched atoms contribute. The corresponding eigenprojections of $f$ and $g$ give orthogonal tensors in the fixed space whose squared norms sum to exactly that mass. Simple tensors are total. All eigenfunctions here are bounded since their moduli are invariant.

## 2. Joint convergence and the weak difference test

Suppose $J$ holds. Integrating the joint average of $f$ and $\overline g$ gives the weak difference test by invariance and commutation, first for bounded inputs and then by density. On a reciprocal eigenpair with eigenvalues $z,z^{-1}$, the joint average is the product of the two eigenfunctions times $\mathbb E_{u,v} z^{u-v}$. For $z\ne1$ the product has constant positive modulus for nonzero eigenfunctions, and the target is zero. Thus this scalar tends to zero. For $z=1$ both functions are constant. The description of $Q$ and the preceding complement argument give $P$.

Conversely assume $P$ and $D_w$. For a finite sum $F=\sum_i f_i\otimes g_i$ of bounded simple tensors put

$$
L_{u,v}F=\sum_i (S^u f_i)(T^v g_i),
\qquad A_N F=\mathbb E_{u,v}L_{u,v}F .
$$

These formulas use only the algebraic tensor product. No bounded restriction map from the product $L^2$ space to the diagonal is needed.

For every such $G$,

$$
\mathbb E_{u,v}\|L_{u,v}G\|_2^2\longrightarrow\|G\|_2^2.
$$

Indeed the cross term for indices $i,j$ is an average of integrals of $S^u(f_i\overline{f_j})T^v(g_i\overline{g_j})$. By $D_w$ it tends to the product of the two integrals. Summing gives the assertion.

Let $G_H=H^{-1}\sum_{h=1}^H W^h F$. For fixed $H$, (1) gives $\|A_N F-A_N G_H\|_2\to0$. Jensen's inequality and the preceding identity give

$$
\limsup_N\|A_N F\|_2\le \|G_H\|_2.
$$

Sending $H$ to infinity yields

$$
\boxed{\displaystyle\limsup_N\|A_N F\|_2\le\|QF\|_2.}
\tag{3}
$$

Subtract the integral of $F$ so that $F$ has mean zero. Approximate $QF$ in $L^2$ by a finite sum $E$ of reciprocal eigenpairs with nontrivial eigenvalues. By $P$, each corresponding scalar $\mathbb E_{u,v} z^{u-v}$ tends to zero, so $A_NE\to0$. Applying (3) to $F-E$ bounds the remaining limsup by $\|QF-E\|_2$, arbitrarily small. This proves $J$ and (2).

## 3. A single transformation suffices

Suppose the single-transformation condition holds and $J$ holds. The difference operators $D_N=\mathbb E_{u,v} S^{-u}T^v$ tend weakly to the constants projection by (2). By (1) they tend strongly to zero on the orthogonal complement of $\operatorname{Fix}(S^{-1}T)$, using the range argument of Section 1. On that fixed space $S$ and $T$ coincide, because they commute and preserve it. It is the $L^2$ space of the invariant sigma field of $S^{-1}T$. The induced common action $R$ is ergodic, as a factor of an ergodic map. This factor admits a standard model, for instance by coding the orbits of a countable generating family modulo null sets, which exists by separability. There $D_N$ is exactly $\sum_d\lambda_N(d)R^d$, so convergence is strong by hypothesis. The reversed difference has the same conclusion since the operators are normal and the constants reduce them. Thus $D$ holds.

Conversely take an ergodic $R$ with the stated weak convergence and put every transformation equal to $R$. We have $D_w$ by the assumption and Section 1. For any nontrivial eigenvalue $z$ of $R$, applying weak convergence to an eigenfunction gives $\sum_d\lambda_N(d)z^d\to0$. This handles every matched nonconstant eigenpair in Section 1, by conjugation if needed. Hence $P$ holds and (2) gives $J$. If the universal equivalence holds then $D$ follows, which gives precisely the required strong convergence. This proves the theorem. $\square$

For example, if $\sum_d\lambda_N(d)z^d\to0$ for every unit complex number $z\ne1$, the spectral theorem and dominated convergence give the strong convergence directly for every ergodic $R$. There is a different sufficient case when $\lambda_N$ converges in total variation to a probability on the integers. The operators then converge in operator norm for every $R$, so any weak limit is automatically the strong limit. This includes constant differences.
