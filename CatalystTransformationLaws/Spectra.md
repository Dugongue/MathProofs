# Exact catalytic restriction and spectral contact for flagged matrix tensors

Work over the complex numbers. Let $X$ be the identity matrix of size two, viewed as a three-tensor with third dimension one. For a nonzero polynomial $p$ with nonnegative integer coefficients, let $T_p=p(X)$ using direct sum and tensor product, with $X^0$ the scalar tensor. Thus the third slices consist of independent scalar multiples of identity blocks of sizes $2^i$, repeated $p_i$ times. A restriction uses arbitrary linear maps on the three legs. A catalytic restriction means
$$
                    T_p\otimes C \ \ge\ T_q\otimes C
$$
for some nonzero finite three-tensor $C$. The catalyst need not have the block form. Its size is the largest of its three flattening ranks.

## Classification

Write $h=p-q$. Catalytic restriction exists exactly in the following cases.

1. $h=0$.
2. $h>0$ on the closed interval $[1,2]$.
3. $h(1)=0$ and $h(x)/(x-1)$, evaluated as a polynomial, is strictly positive for every $x>0$.
4. $h(2)=0$ and $h(x)/(2-x)$, evaluated as a polynomial, is strictly positive for every $x>0$.

In every positive case a catalyst of the form $T_c$ suffices. We study exact restriction and make no assertion that orbit closure has the same criterion.

Any normalized additive multiplicative restriction monotone takes $X$ to a point of $[1,2]$ since $2\ge X\ge1$. The quantum functionals of [Christandl, Vrana and Zuiddam](https://arxiv.org/abs/1709.07851) attain this entire interval by varying the sum of the weights on the two entangled legs from zero to one. Thus testing only weak inequalities on this spectrum loses the distinction at contact. The following proof is independent of the existence of these functionals.

## Interior necessity by slice ranks

Trim all tensors to their flattening supports. Write $W$ for the dual of the third leg of $C$, with $w\in W$ representing the matrix $C(w)$. Put
$$
 F_t(C)=\min_{S\le W}\left(t\operatorname{codim} S+
                 \max_{w\in S}\operatorname{rank} C(w)\right),\qquad t>0 .
$$
This is monotone under restriction. Pull a candidate subspace back along the dual of the third map, which cannot increase its codimension, and use rank monotonicity on the other two legs. This argument also handles zero directions before trimming.

The function is additive on direct sums. For a subspace of a sum, project it to each summand. The sum of the codimensions of the projections is at most the original codimension. Each projected maximum rank is attained simultaneously on a nonempty open subset of the original subspace, since it requires only the nonvanishing of finitely many minors. This gives one inequality, and direct sums of minimizing subspaces give the other. Also
$$
 F_t(X^i\otimes C)=2^i F_{t/2^i}(C).
$$
Set $w_j=2^j F_{2^{-j}}(C)$ for all integer $j$. For a catalytic restriction,
$$
          v_k=\sum_i h_i w_{i-k}\ \ge0\qquad(k\in\mathbb Z)
$$
by taking $t=2^k$ and dividing by $2^k$. With $r=\max_w\operatorname{rank} C(w)$ and $s=\dim W$, we have $w_j=s$ for $2^j\ge s$, and $w_j=2^j r$ for $2^{-j}\ge r$. Indeed every nonzero subspace gives maximum rank at least one, and every proper subspace has codimension at least one.

Consequently on $1<|z|<2$ we have absolutely convergent series
$$
          \sum_{k\in\mathbb Z}v_k z^k=h(z)\sum_{j\in\mathbb Z}w_j z^{-j}.
                                                        \tag{1}
$$
The second factor is strictly positive on the real interval. If $h$ is nonzero the left side has at least one positive coefficient and is strictly positive there too. Thus $h(x)>0$ in the interior. The endpoint inequalities follow by continuity.

## Endpoint rigidity

Suppose first $h(1)=0$. The third map is invertible on trimmed spaces by equality of dimensions. For each $u>0$ the span of slices of rank at most $u$ can therefore only increase in dimension under restriction. This dimension adds on direct sums since each projection of a low-rank block matrix has low rank, and single-block slices are available. Let $b_j$ be the increment of the dimension for $C$ when the cutoff grows from $2^{j-1}$ to $2^j$. Then $b(x)=\sum_j b_j x^j$ is a nonzero polynomial with nonnegative coefficients. For $T_p\otimes C$ the increment polynomial is $pb$. Thus all partial sums of coefficients of $hb$ are nonpositive. Since the total sum is zero, $hb/(x-1)$ has nonnegative coefficients. This gives case 3 when $h\ne0$.

Suppose instead $h(2)=0$. Both matrix legs must be invertible after trimming. Regard the list of slices as a representation of a two-vertex quiver with one arrow per slice, all in the same direction. The third map forms linear combinations of the arrows. By [Krull–Schmidt, Theorem 3.18](https://staff.fnwi.uva.nl/j.v.stokman/Syllabustotal.pdf), each representation splits uniquely up to isomorphism and order into indecomposables. Consider the total dimension at a fixed vertex of all summands whose isomorphism type has multiplicity at least $2^j$. Forming combinations of arrows cannot decrease this total. Indeed $m$ identical copies become $m$ identical copies of the changed representation. Any further splitting gives each new type at least $m$ copies, and mergers of isomorphism types can only increase multiplicities. Invertible changes of bases preserve these counts.

For $C$, let $a_l$ be the total dimension at the first vertex contributed by types with multiplicity in $[2^l,2^{l+1})$. In $T_p\otimes C$, a block $X^i\otimes C$ repeats the original quiver representation $2^i$ times with zero arrows on the other blocks. Different blocks use disjoint arrow sets, so types from different blocks cannot coincide. Indeed no summand has all arrows zero because the matrix legs were trimmed. Appending zero arrows within a block preserves decompositions and isomorphism types. Thus the polynomial recording the masses $a_l$ for the input is $p(2x)a(x)$, where $a(x)=\sum_l a_l x^l$. All upper tail sums of $h(2x)a(x)$ are nonpositive by the preceding comparison and the total is zero. Hence $h(2x)a(x)/(1-x)$ has nonnegative coefficients. For $h\ne0$ this proves case 4.

## Sufficiency

We first explain how to implement a coefficient identity
$$
           hc=A(x)(x-1)+B(x)(2-x)+D(x)                    \tag{2}
$$
where $c,A,B,D$ are nonnegative rational coefficient polynomials and $c\ne0$. Clear denominators. At level $i$ one may replace one block of level $i+1$ by one of level $i$ by matrix compression. Conversely two blocks at level $i$ give one at $i+1$ by identifying their flags. Discarding is also allowed. If both directions are used on the same edge of the chain of levels, cancel as many matching operations as possible and add the excess to discards, since $(x-1)+(2-x)=1$. The remaining directed graph is acyclic. Process in topological order. The coefficient identities ensure that the available blocks suffice at each step, leaving precisely $qc$ from $pc$. This implements a catalytic restriction.

Any rational polynomial $P>0$ on $(0,\infty)$ admits a multiplier $(1+x)^n$ making all coefficients nonnegative. Remove any initial power of $x$ and write $d=\deg P$. Divide the coefficient at $k$ of $(1+x)^n P$ by $\binom{n+d}k$. It equals
$$
 \sum_i P_i\frac{(k)_i(n+d-k)_{d-i}}{(n+d)_d}
   =\sum_i P_i u^i(1-u)^{d-i}+O_P(1/n),\qquad u=k/(n+d),
$$
uniformly by expansion of the falling factorials. The limiting polynomial is strictly positive on the closed unit interval. This proves the assertion and handles cases 3 and 4 via (2).

For case 2 apply the same coefficient formula to $h$, with $M=n+\deg h$. The coefficients $b_k$ of $h(x)\,(1+x)^n$ are positive for $k/M$ in a fixed neighborhood of $[1/2,2/3]$. Set $L=\lfloor M/2\rfloor$ and $U=\lceil2M/3\rceil$. For each negative coefficient below $L$ use $|b_k|(x^L-x^k)$, a nonnegative polynomial multiple of $x-1$. For each negative coefficient above $U$ use $|b_k|(2^{k-U}x^U-x^k)$, a nonnegative polynomial multiple of $2-x$.

The charges at $L$ and $U$ fit for large $M$. Indeed $|b_k|\le C_h\binom Mk$, while $b_L,b_U$ dominate fixed positive multiples of the corresponding binomial coefficients. For the lower tail, the sum of $\binom Mk$ outside a fixed neighborhood below $M/2$ is exponentially small relative to $\binom ML$, by the ratio of successive terms. For the upper tail use $2^k\binom Mk$ above $2M/3$ in the same way. In each case the ratios outward are bounded strictly below one throughout a stretch of length proportional to $M$ preceding the charged tail. Thus the uncharged remainder has nonnegative coefficients, proving (2).

## Sharp cost of lifting an interior contact

Fix rational $1<a<2$ and integer $d\ge1$. Choose $b$ a positive integer clearing denominators of $(x-a)^{2d}$. For positive integers $m$, let $p_m,q_m$ be the positive and negative coefficient parts of
$$
                 h_m(x)=1+m b(x-a)^{2d}.
$$
For the least catalyst size $R_m$ permitting this restriction we have
$$
                 \boxed{\ \log R_m=\Theta_{a,b,d}(m^{1/(2d)})\ }.       \tag{3}
$$
Thus an entire hierarchy of exponents occurs for **exact algebraic restriction** with arbitrary returned auxiliary tensors. The error parameter here is a normalized spectral surplus $1/m$, unrelated to a norm error in implementing the restriction.

For the lower bound put $D=\deg h_m=2d$, $R$ the size of any successful catalyst and $K=\lceil\log_2 R\rceil+D+2$. In (1), $v_k$ is constant for $k\le-K$ and proportional to $2^{-k}$ for $k\ge K$, by the exact tails of $w$. For any $\rho$ in a fixed compact subinterval of $(1,2)$ normalize the nonnegative numbers $v_k\rho^k$ to a probability. Their expected $|k|$ is at most $K+O(1)$, since the conditional overshoots on the two tails are geometric, uniformly in $\rho$. If $h_m(\rho e^{i\theta})=0$, the characteristic function of this probability vanishes at $\theta$ by (1). Therefore $1\le |\theta|(K+O(1))$ by $|1-e^{iu}|\le |u|$. Apply this to the root $a+(mb)^{-1/(2d)}e^{i\pi/(2d)}$. Its argument is of order $m^{-1/(2d)}$, proving the lower bound.

For the upper bound use the classical sine multiplier for a quadratic, related to [Kepka and Korbelář on nonnegative multiples](https://arxiv.org/abs/1210.6868). Put $T=(mb)^{1/(2d)}$. For large $m$ factor $h_m$ as its positive constant term times $d$ real quadratics of the form $1-2\cos(\theta)y+y^2$, with $y=x/\rho$, where $\rho e^{i\theta}$ ranges over the upper half-plane roots. All $\rho$ stay in a compact subinterval of $(1,2)$ and $\theta\asymp 1/T$.

For each factor take $n=\lceil2\pi/\theta\rceil$, $\phi=\pi/(n+2)$ and
$$
 C(y)=\sum_{j=0}^n\frac{\sin((j+1)\phi)}{\sin\phi}y^j .
$$
Then
$$
 (1-2\cos(\theta)y+y^2)C(y)
      =1+y^{n+2}+2(\cos\phi-\cos\theta)y C(y).
$$
The coefficients of $C$ are between $1$ and $O(T)$ and $\cos\phi-\cos\theta\gg T^{-2}$. After substitution all coefficients of $C$ and of the displayed product, through their respective degrees, lie between $\exp(-O(T))$ and $\exp(O(T))$. The same holds for the product $c_0$ of these multipliers and for $h_m c_0$, since $d$ is fixed and their coefficients have no gaps. Both degrees are $O(T)$.

Multiply $c_0$ by $\exp(A T)$ with sufficiently large fixed $A$, rounding each coefficient to the nearest integer to obtain $c$. The error in each product coefficient is at most $\sum_i |(h_m)_i|=O(m)$, so $h_m c$ remains coefficientwise positive. Now $T_c$ works by discarding surplus blocks, and its largest flattening rank $c(2)$ is at most $\exp(O(T))$, finishing (3).

For comparison, replacing $h_m$ by $b(x-a)^{2d}$ gives weak spectral domination everywhere yet no exact catalyst by (1). The perturbation uses a single additional scalar block after scaling by $m$. The lower bound in (3) holds even if one abandons the block model for the catalyst.


## Several contacts and degeneration

Let $H,G$ be fixed integer polynomials with $\deg G\le\deg H$, $H\ge0$ on $[1,2]$, positive at both endpoints, and with a nonempty set of interior zeros $a$. Assume $G(a)>0$ at each such zero. Write $2d_a$ for its order of vanishing in $H$, and $d_*=\min_a d_a$. For the positive and negative parts of
$$
                              h_m=mH+G
$$
the least catalyst sizes under either exact restriction or degeneration satisfy
$$
                         \log R_m=\Theta(m^{1/(2d_*)}).
$$
Here degeneration means that the target belongs to the Zariski closure of all restrictions to the target format, using the same fixed catalyst on both sides. The full endpoint classification above is only asserted for exact restriction.

Indeed $F_t$ is monotone under degeneration too. For a tensor in fixed format, the condition $F_t\le u$ is a finite union over eligible subspace dimensions and rank caps of projections of closed incidence sets. Vanishing of all the relevant minors on the entire subspace is closed by expanding in local bases of the tautological bundle. The Grassmannian is projective so these projections are closed. This gives (1) and all its consequences for interior contacts, including the lower bound of (3), even for degeneration.

Set $\epsilon=1/m$. Near each $a$ the polynomial
$$
   \epsilon^{-1}(H+\epsilon G)(a+\epsilon^{1/(2d_a)}z)
$$
tends uniformly on bounded sets to $c_a z^{2d_a}+G(a)$ with $c_a>0$. The limiting roots are simple and nonreal, hence each gives one nearby root by Rouché's theorem. The associated arguments in the original variable have magnitude comparable to $\epsilon^{1/(2d_a)}$. Taking $a$ minimizing $d_a$ gives the lower bound as before.

For the upper bound factor $H+\epsilon G=P_\epsilon Q_\epsilon$, where $Q_\epsilon$ is the product of constant-term-one quadratics for these pairs of roots. Then $P_\epsilon$ converges coefficientwise to $P_0=H/\prod_a(1-x/a)^{2d_a}$, strictly positive on $[1,2]$. Convergence follows by division in ascending powers since each denominator has constant term one. The degrees of $P_\epsilon$ are fixed for small $\epsilon$.

Apply the folding proof above over the reals to $P_0-\delta\sum_{j=0}^{\deg P_0}x^j$ for some fixed sufficiently small $\delta>0$. With a fixed multiplier $c_0=(1+x)^n$ we thus have
$$
 P_\epsilon c_0=A(x)(x-1)+B(x)(2-x)+D_\epsilon(x),
$$
where $A,B$ are fixed nonnegative coefficient polynomials and $D_\epsilon$ has coefficients bounded uniformly below by a positive constant in every degree from zero through $\deg(P_\epsilon c_0)$. Indeed the restored $\delta$ term gives strict slack throughout this range, and the small change in $P_\epsilon$ preserves it.

Use the sine construction with $T=m^{1/(2d_*)}$ for $Q_\epsilon$ to obtain a polynomial $c_1$ of degree $O(T)$ such that both $c_1$ and $Q_\epsilon c_1$ have all coefficients between $\exp(-O(T))$ and $\exp(O(T))$ throughout their degrees. Each individual scale is at most $T$ and the number of factors is fixed. Multiply the last identity by $m Q_\epsilon c_1$ to obtain (2) for $h_m$ with multiplier $c_0 c_1$. The resulting discard polynomial has coefficients at least $\exp(-O(T))$ throughout the full degree range of $h_m c_0 c_1$.

Finally scale this identity by $\exp(A_0 T)$ for a sufficiently large fixed $A_0$. Round the multiplier and the two move polynomials to nearest integers, and define the discard polynomial by subtraction. Every resulting discard coefficient changes by $O(m)$, absorbed by the strict slack. All move degrees plus one were within the product degree in the folding construction, so no terms above this range are introduced. This gives an integer implementation with catalyst size at most $\exp(O(T))$. Thus among several simultaneous contacts the smallest multiplicity governs the exponent.
