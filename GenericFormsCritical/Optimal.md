# An order-sharp interval of Koszul exactness for general quadrics

**Theorem.** There is an absolute constant $c>0$ such that for all $n,r\ge1$, general quadrics $f_1,\ldots,f_r$ in $S=k[x_1,\ldots,x_n]$ over any field of characteristic zero satisfy
$$
 H_p(K(f_i:i\in J))_t=0
 \qquad\left(J\subseteq\{1,\ldots,r\},\ p>0,\ 0\le t\le c\,\frac{n^2}{\max(n,r)}\right).
$$
The degree $t$ includes the Koszul shifts. The same conclusion holds for general bilinear forms on two blocks of $\lfloor n/2\rfloor$ variables each when $n\ge2$. Consequently through the indicated degree, the quotient Hilbert function for a sublist of size $s$ in $n$ variables has generating series given by
$$
 \frac{(1-z^2)^s}{(1-z)^n}.
$$
For bilinear forms one can include the extra unused variable if $n$ is odd. The series assertion follows by Euler characteristic and agrees with Fröberg truncation since the quotient is standard graded.

For $r>n$ the order $\max(1,n^2/r)$ of the guaranteed exact interval, counting the automatic degrees zero and one, is optimal up to constants. The theorem controls an initial interval of the series. It does not settle the full Fröberg conjecture.

## 1. A Gaussian matrix estimate

Let $B_{kl}$, $1\le k,l\le m$, be real $b\times b$ matrices satisfying
$$
 B_{kl}^{\mathsf T}=B_{lk}, \qquad
 \sum_{k,l}B_{kl}^{\mathsf T}B_{kl}=\beta^2 I_b.
$$
For an $rm\times rm$ matrix $H$ indexed by pairs define the block map
$$
 \Phi(H)_{ij}=\sum_{k,l=1}^m H_{ik,jl} B_{kl}
 \quad(1\le i,j\le r).
$$
Write $G_a$ for the real symmetric Gaussian ensemble of size $a$, with independent entries above and on the diagonal of variances one and two respectively, all centered. For any integer $p\ge1$,
$$
 \mathbb E\operatorname{tr}(\Phi(G_{rm})^{2p})
 \le b\beta^{2p}\mathbb E\operatorname{tr}(G_r^{2p}). \tag{1}
$$

Indeed expand the trace by Wick's formula. Each pairing of the $2p$ factors comes with a choice of one of two covariance terms for every pair, since
$$
 \mathbb E[G_{ab}G_{cd}]=\delta_{ac}\delta_{bd}+\delta_{ad}\delta_{bc}.
$$
For a fixed pairing and choices, the equalities on the cyclic block indices $i$ are exactly those in the corresponding trace expansion for $G_r$. Independently, the two local indices $(k,l)$ at each factor are identified with those at its paired factor in either the same or the reverse order. There are no identifications of local indices between different pairs.

The resulting sum of products of the $B$ matrices has norm at most $\beta^{2p}$. To see this, apply the product from right to left. At the first occurrence of a pair append a tensor factor $\mathbb R^{m^2}$ using
$$
 v\longmapsto\sum_{k,l} B_{kl}v\otimes e_{kl},
$$
of norm $\beta$. At its second occurrence remove that factor by the map
$$
 \sum_{k,l} v_{kl}\otimes e_{kl}
 \longmapsto \sum_{k,l}B_{kl}v_{kl}
 \quad\text{or}\quad \sum_{k,l} B_{lk}v_{kl},
$$
also of norm $\beta$ by the transpose identity. These operations act as identity on other pending factors up to permutations. They implement precisely the required sum even for crossing pairs. The trace is bounded in absolute value by $b\beta^{2p}$. Summing over the remaining block indices, pairings and choices proves (1).

With $D=rb$ and $p=\lceil\log(2D)\rceil$, it follows that
$$
 \mathbb E\|\Phi(G_{rm})\|
 \le K\beta\big(\sqrt r+\sqrt{\log(2D)}\big) \tag{2}
$$
for an absolute constant $K$. In fact $\Phi(G_{rm})$ is symmetric, so take $2p$-th roots in (1), using $D^{1/(2p)}\le\sqrt e$ and $\operatorname{tr}(G_r^{2p})\le r\|G_r\|^{2p}$. The bound $(\mathbb E\|G_r\|^{2p})^{1/(2p)}\le K'(\sqrt r+\sqrt p)$ follows from a $1/4$-net of size at most $9^r$ on the unit sphere, obtained by packing disjoint balls of radius $1/8$. The norm is at most twice the maximum absolute quadratic form on the net. Each quadratic form is a centered Gaussian of variance two, so $\Pr(\|G_r\|>u)\le2\cdot 9^r e^{-u^2/16}$. Above $u_0=\sqrt{32\log(2\cdot9^r)}$ this is at most $e^{-u^2/32}$. Integration gives $\mathbb E\|G_r\|^{2p}\le u_0^{2p}+32^p p!$.

## 2. Random multiplication matrices

Write $P_l$ for the real homogeneous polynomials of degree $l$ in $m$ variables with monomials orthogonal and $\|x^\alpha\|^2=\alpha!$. Denote multiplication by $x_k$ by $a_k^*$ and its adjoint differentiation by $a_k$. Use the preceding map with
$$
 B_{kj}=a_k a_j^*\big|_{P_l}, \qquad
 b=\binom{m+l-1}{l},\qquad D=rb.
$$
All matrices are taken in orthonormal bases. We have
$$
 \Phi(I)=(m+l)I,\qquad
 \beta^2=(l+1)(m+l),
$$
since $\sum_k a_k a_k^*=(m+l)I$ on $P_l$ and $\sum_k a_k^*a_k=(l+1)I$ on $P_{l+1}$. Also $\Phi(gg^{\mathsf T})$ for $g=(g_{ik})$ is the Gram operator of
$$
 (w_i)_i\longmapsto\sum_{i,k}g_{ik} a_k^*w_i
 \quad\text{from } P_l^r\text{ to }P_{l+1}.
$$
In particular $\Phi$ preserves positive semidefiniteness.

For independent standard real Gaussian vectors $g_1,\ldots,g_m$ of length $rm$, put
$$
 Y_l=m^{-2}\sum_{a=1}^m\Phi(g_a g_a^{\mathsf T}).
$$
We use [J. A. Tropp, *Comparison theorems for the minimum eigenvalue of a random positive-semidefinite matrix*, Theorem 2.4, equation (2.5)](https://doi.org/10.1090/cams/72). For an iid sum $Y$ of positive semidefinite matrices with finite second moments, take a Gaussian symmetric comparison matrix $Z$ with the same mean as $Y$ and with variance of every trace functional dominating the sum of its **uncentered** second moments on the individual summands. In dimension $D$ the theorem gives
$$
 \Pr\{\lambda_{\min}(Y)\le\mathbb E\lambda_{\min}(Z)-u\}
 \le 2D\exp(-u^2/(2\sigma_*^2)),
 \qquad
 \sigma_*^2=\sup_{\|v\|=1}\operatorname{Var}(v^{\mathsf T}Zv).
$$
Here take
$$
 Z=(1+l/m)I+m^{-3/2}\big(\Phi(G_{rm})+\gamma(m+l)I\big),
$$
where $\gamma$ is an independent standard real Gaussian. For a symmetric test matrix $H$, write $\operatorname{tr}(H\Phi(gg^{\mathsf T}))=g^{\mathsf T}Ag$ with $A$ symmetric. The uncentered second moment equals $2\operatorname{tr}(A^2)+(\operatorname{tr} A)^2$. This equals the variance of $\operatorname{tr}(H\Phi(G_{rm}+\gamma I))$ by the stated covariance formula. The factor $m^{-3}$ in the variance accounts for the $m$ summands scaled by $m^{-2}$, so the required comparison holds with equality. For $H=vv^{\mathsf T}$ with $v$ unit, $A$ is positive semidefinite of trace $m+l$, giving
$$
 \sigma_*^2\le3(m+l)^2/m^3.
$$
Finally by (2), since the scalar noise has mean zero,
$$
 \mathbb E\lambda_{\min}(Z)\ge 1+l/m-
 K\,\frac{\sqrt{(l+1)(m+l)}}{m^{3/2}}
 \left(\sqrt r+\sqrt{\log(2D)}\right). \tag{3}
$$

## 3. Uniform bounds for the two blocks

Let $m\le r$, $T=\lfloor\delta m^2/r\rfloor$ and assume $T\ge2$, with $\delta>0$ an absolute constant chosen sufficiently small. Use independent standard real Gaussians $g_{ika}$ to define the bilinear forms
$$
 f_i=m^{-1}\sum_{k,a=1}^m g_{ika} x_k y_a.
$$
Let $Y^x_l$ denote $Y_l$ formed from the $m$ slices at fixed $a$, acting on degree $l$ in $x$. Let $Y^y_l$ denote the analogous matrix from the slices at fixed $k$ acting on degree $l$ in $y$. Each has the distribution just studied. Let
$$
 Q_{ij}=m^{-2}\sum_{k,a}g_{ika}g_{jka}.
$$
For all sufficiently large $m$, with positive probability
$$
 Y^x_l,Y^y_l \succeq \tfrac78 I \quad(0\le l\le T),
 \qquad Q\preceq\tfrac54 I. \tag{4}
$$

Here are the uniform estimates. For $0<\delta<1$ we have $r\le m^2$, $l\le\delta m$, $l+1\le 2\delta m^2/r$ and
$$
 \log(2D)\le\log(2m^2)+\delta m\log(e(1+\delta)/\delta).
$$
The binomial estimate follows from $\binom{m+l}{l}\le(e(m+l)/l)^l$ when $l>0$ and monotonicity of the logarithm of this bound in $l$. Thus $\log(2D)/m$ can be made arbitrarily small uniformly by first choosing $\delta$ small and then $m$ large. In particular $\log(2D)\le r$ and the error term in (3) is at most $4K\sqrt\delta$, which we require to be at most $1/16$. Since $\sigma_*^2\le12/m$, taking $u=1/16$ gives failure probability at most $2D\exp(-m/6144)$ for each lower bound. Require $\log(2D)\le m/12288$ and sum over $2(T+1)$ events.

For $Q$, a fixed real unit vector $v$ gives $m^2v^{\mathsf T}Qv$ distributed as $\chi^2_{m^2}$. Hence $\Pr\{|v^{\mathsf T}(Q-I)v|>1/8\}\le 2e^{-c_0m^2}$ for an absolute $c_0>0$ by the moment generating function $(1-2s)^{-m^2/2}$ and the exponential Markov bound with small fixed positive and negative $s$. The same $1/4$-net argument as before gives $\Pr\{\|Q-I\|>1/4\}\le2\cdot9^r e^{-c_0 m^2}$. Choosing also $\delta\log 9<c_0/2$ proves (4) by the union bound. No independence between the two families of matrices or between degrees is needed.

## 4. From commutators to exactness

Use monomial factorial norms in both blocks. Write $F_i$ for multiplication by $f_i$ and $F_i^*$ for its adjoint. On polynomials of bidegree $(l,s)$ the operator matrix of commutators satisfies
$$
 ([F_i^*,F_j])_{ij}=Y^x_l+Y^y_s-Q,
$$
with identities on unused factors understood. Indeed, writing $b_a^*$ for multiplication by $y_a$ and $b_a$ for differentiation,
$$
 [a_k b_a,a_j^*b_c^*]
 =\delta_{ac}a_k a_j^*+\delta_{kj} b_a b_c^*-\delta_{kj}\delta_{ac}I.
$$
Consequently (4) gives the lower bound $\tfrac12 I$ on each such matrix for $l+s\le T$. This holds on each principal submatrix too.

For any sublist use orthonormal exterior basis wedges, contractions $\iota_i$ and their adjoint exterior multiplications $\epsilon_i$. The Koszul differential $\partial=\sum_i F_i\iota_i$ satisfies
$$
 \partial\partial^*+\partial^*\partial
 =\sum_i F_iF_i^*+\sum_{i,j}[F_i^*,F_j]\epsilon_i\iota_j.
$$
For a vector $\psi$ in positive exterior degree $p$ and total degree $t\le T$, apply the commutator bound to the list $(\iota_i\psi)_i$ in each exterior coordinate and each polynomial bidegree, which has sum $t-2p$ whenever the term is nonzero. The second summand has quadratic form at least
$$
 \tfrac12\sum_i\|\iota_i\psi\|^2=\tfrac p2\|\psi\|^2.
$$
The first summand is positive semidefinite. A cycle perpendicular to the boundaries is killed by the differential and its adjoint, hence is zero. This proves the exactness assertion for a real tuple.

For general $n$ take $m=\lfloor n/2\rfloor$ and replace $r$ in the construction by $\max(r,m)$, dropping extra forms afterwards. An unused variable preserves exactness through the same degree by splitting into its powers. For $n\ge2$ we have $m\ge n/3$, so one can take $c\le\delta/9$. If the construction has $T<2$, the conclusion through the required degree is automatic. Decrease $c$ further for the finitely many small dimensions, making the required upper degree less than two there. Finally exactness at each positive term is open because the adjacent ranks sum to at most its dimension and equality is open by minors. There are finitely many conditions, with integral polynomial entries in the bilinear parameters or the unrestricted coefficients. The real witness gives a nonzero product of minors over $\mathbb Q$, and hence a nonempty open set over any characteristic-zero field. This proves the theorem. $\square$

## 5. Order of the range

When $n<r<2n$, the sublist of the first $n$ general quadrics is a complete intersection with quotient Hilbert series $(1+z)^n$. Its nonzero top piece in degree $n$ is killed by the next quadric, giving first Koszul homology for the first $n+1$ forms in degree $n+2$ by the mapping cone.

For $r\ge2n$, let $c_j$ be the coefficients of $(1-z^2)^r/(1-z)^n$. Logarithmic differentiation gives $c_0=1,c_1=n$ and
$$
 (j+1)c_{j+1}=n c_j-(2r-n-j+1)c_{j-1} \quad(j\ge1).
$$
Put $u=\lfloor n^2/r\rfloor+1$. For $1\le j\le u$ the factor $2r-n-j+1$ is at least $r$. If the coefficients through $u+1$ were nonnegative, those through $u$ would be positive, since a first zero would force the next coefficient negative. But $u c_u\le n c_{u-1}$, so
$$
 (u+1)c_{u+1}\le(n^2/u-r)c_{u-1}<0.
$$
Exactness in positive homological degrees would force nonnegative coefficients by Euler characteristic. This proves the order claim.

For comparison, [Vojdanovski](https://hexagonmath.org/2610.00195v1) reports the Fröberg formula through $2d$ for fixed degree $d$ and all generator counts in sufficiently many variables. The interval here grows when $r=o(n^2)$ for quadrics and controls every positive Koszul homology group simultaneously.
