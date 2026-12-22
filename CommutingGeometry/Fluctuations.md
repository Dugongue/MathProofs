# Metrics, comparison and fluctuations of random tensor products

Use the [guide](README.md) for the separation construction and the spectral formula $R(T)=\max_F F(T)$. In particular, evaluations of finitely many fixed nonzero tensors range over a compact set with positive coordinates. Define
$$
d_*(A,B)=\log\max_F\frac{F(A)}{F(B)} .
$$
This directed log ratio measures scalar overhead in comparing $A$ to $B$. It can be negative. Its symmetrization $d_*(A,B)+d_*(B,A)$ is the oscillation of the log ratio and is nonnegative.

## 14. All finite directed metrics occur to arbitrary precision

**Theorem.** Suppose $d$ on a finite set is nonnegative, vanishes on the diagonal and satisfies the directed triangle inequality. For every $\epsilon>0$ there are symmetric binary tensors $T_x$ with full flattenings such that $|d_*(T_x,T_y)-d(x,y)|<\epsilon$ simultaneously. In the symmetric case applying this to $d/2$ approximates the given metric by the symmetrized log ratio. Individual cubic rank exponents can be made arbitrarily close to $2/\sqrt3$.

**Proof.** Set $v_{xs}=\exp d(x,s)$. Then $\max_s v_{xs}/v_{ys}=\exp d(x,y)$ by the triangle inequality and equality at $s=y$. Approximate all entries by positive rationals, clearing one common denominator to get positive integers $a_{xs}$ with log ratios as accurate as desired.

Use the separated family $B_s$ of the guide with ranks $r_s$, and take $T_x=\bigoplus_s a_{xs} B_s$. At any spectral point the ratio of evaluations is a weighted average of $a_{xs}/a_{ys}$, with weights proportional to $a_{ys}F(B_s)$. At a point maximizing $B_s$ the other block values divided by $r_s$ tend to zero by polynomial pair separation and $r_t/r_s=n^{o(1)}$. Thus the maximum approaches the desired maximum of ratios. The fixed copy counts do not change the limiting exponents. Direct sums preserve all the stated entry and rank conditions. $\square$

## 15. Exact finite restriction orders with arbitrarily large reverse losses

**Theorem.** Every finite partially ordered set embeds into ordinary tensor restriction on symmetric concise binary tensors. The same witnesses give the identical order under asymptotic restriction. For any prescribed $M>0$ every failed comparison can simultaneously have $d_*(T_x,T_y)>M$. The rank exponents may again approach the sharp cubic exponent.

**Proof.** For each element $x$ take $a_{xs}=b$ if $s\le x$ and one otherwise, for a fixed integer $b>e^M$. Use the direct sums of Theorem 14. If $x\le y$, discard excess blocks of $T_y$ to obtain $T_x$. Otherwise the column $s=x$ gives ratio $b$. The same maximizing-point argument makes the spectral ratio exceed $e^M$ at a sufficiently large common scale, which precludes asymptotic restriction. Finiteness gives simultaneous choices. $\square$

## 16. Mixed spectral strategies and an arbitrarily large support gap

**Theorem.** For nonzero $T_1,\ldots,T_m$ put
$$
\lambda=\inf_{k\ge1}\min_{\sum_i n_i=k}
R\left(\boxtimes_i T_i^{\boxtimes n_i}\right)^{1/k},
$$
using nonnegative integer counts. Then
$$
\log\lambda=\max_\mu\min_i\int\log F(T_i)\,d\mu(F),
$$
where probability measures supported on at most $m$ points suffice. For every $m\ge2$, allowing only $m-1$ points can reduce the exponentiated optimum by an arbitrarily large factor even for symmetric binary tensors.

**Proof.** Write $v(F)_i=\log F(T_i)$. Rational density gives $\log\lambda=\min_{p\in\Delta_m}\max_F p\cdot v(F)$. Replace the compact evaluation image by its convex hull and use finite-dimensional minimax. An optimal mixed vector lies in the face exposed by an optimal $p$, in an affine hyperplane of dimension at most $m-1$. Carathéodory there gives the support bound, since each point of a convex decomposition of that vector with positive weight also lies in the face.

For necessity use $m$ separated blocks $B_i$ with ranks $r_i$. Put $L=\lceil(\log n)\max_i r_i\rceil$ and take $\lfloor L/r_i\rfloor$ copies of each respective block to form $C_i$. Adjoin to each $C_i$ a diagonal summand of size $\lceil aL\rceil$ for fixed $0<a<1$, giving $T_i$. At each spectral point all but at most one normalized value $F(T_i)/L$ are at most $a+o(1)$ by separation. Any $m-1$ points therefore miss some coordinate throughout their support. In contrast, the uniform mixture of the $m$ individual block maximizers gives every normalized geometric mean at least $((1+a)a^{m-1})^{1/m}-o(1)$. The ratio tends to infinity as $a$ decreases after taking the large-scale limit. $\square$

## 17. A limit law at competing spectral maxima

**Theorem.** Draw letters $I_j$ independently with positive probabilities $p_i$ and put $W_k=\boxtimes_{j=1}^k T_{I_j}$. With $v$ as above put $h(p)=\max_F p\cdot v(F)$ and let $\mathcal M(p)$ be its maximizing evaluation vectors. Then
$$
\frac{\log R(W_k)-kh(p)}{\sqrt k}
\ \Longrightarrow\ \max_{v\in\mathcal M(p)} Z\cdot v,\qquad
Z\sim\mathcal N(0,\operatorname{diag}(p)-pp^{\mathsf T}).
$$

**Proof.** For the empirical distribution $\widehat p_k$ the log rank is exactly $k h(\widehat p_k)$. For $t\downarrow0$, $z_t\to z$,
$$
\frac{h(p+t z_t)-h(p)}t\longrightarrow\max_{v\in\mathcal M(p)}z\cdot v .
$$
The lower bound uses a fixed maximizing vector. For the upper bound pass to convergent subsequences of perturbed maximizers. Every limit maximizes at $p$, and their unperturbed scores are at most $h(p)$. This sequential statement implies uniform convergence on compact sets of directions by contradiction. The multinomial central limit theorem, tightness and continuity of the limiting support function prove the law. $\square$

## 18. A fixed pair with a nondegenerate half-normal limit

**Theorem.** Over each field there is a fixed pair of binary tensors for which equal-probability sampling in Theorem 17 gives a positive multiple of the absolute value of a standard Gaussian.

**Proof.** Take one scalene acute normalized logarithmic shape and its image under a transposition of the legs. By the separation proof in the guide there is a binary rectangular block $A$ of rank $r=R(A)$ arbitrarily large such that its transposition $B$ has the same rank and $R(A\boxtimes B)/r^2$ arbitrarily small. Use the ordered block before symmetrization. Write $q$ for this ratio. Take $T_1=A\oplus\Delta_{\lceil r\rceil}$ and $T_2=B\oplus\Delta_{\lceil r\rceil}$.

At any point with equal evaluations on the two tensors their product is at most $(\lceil r\rceil+r\sqrt q)^2$. A point maximizing $A$ gives product at least $(\lceil r\rceil+r)\lceil r\rceil$, strictly larger for sufficiently small $q$ and large $r$. Fix such a pair. Maximizers at equal probabilities maximize this product, so none has equal log coordinates. Transposition permutes the spectrum and swaps the two evaluations. Thus the set of maximizing log differences is symmetric with positive maximum $c$. Here $Z$ has the law of $(G/2,-G/2)$ for a standard Gaussian $G$. Theorem 17 gives $c|G|/2$. $\square$

## 19. Arbitrary compact Gaussian support laws in a triangular array

**Theorem.** Fix positive probabilities $p_i$ and a nonempty compact set $K\subset\{v:p\cdot v=0\}$. There are tuples of symmetric binary tensors depending on the word length $k$, and scales $L_k$, such that for independent letters of law $p$ the centered log rank divided by $\sqrt k$ converges in law to $\max_{v\in K}Z\cdot v$ with $Z$ as in Theorem 17. The centering is $k\log L_k$. This construction varies the tuple, unlike Theorem 18.

**Proof.** At stage $k$ take a finite $1/k$-net $v_s$ inside $K$ and rows $x_{si}=\exp(v_{si})$. These coordinates are uniformly bounded above and away from zero. For this fixed net use separated blocks and form
$$
T_{i,k}=\bigoplus_s\lfloor L x_{si}/r_s\rfloor B_s,\qquad
L=\lceil(\log n)\max_s r_s\rceil.
$$
All but one of the ratios $F(B_s)/r_s$ are uniformly small, since their pair products tend to zero. At a maximizing point for $B_s$ its own ratio is one. Consequently every vector of normalized log evaluations $\log(F(T_{i,k})/L)$ is bounded coordinatewise above by some net row $v_s$ plus $1/k$, and each row has a witness bounded below by that row minus $1/k$, by taking $n$ sufficiently large for this stage. Fix that choice and write $L_k=L$.

For any empirical distribution the maximum normalized log score therefore differs by at most $1/k$ from the maximum over the rows. The net adds another error at most $1/k$ for the maximum over $K$. Since every vector in $K$ has $p$-mean zero, the centered statistic differs from the support function of $K$ at $\sqrt k(\widehat p_k-p)$ by at most $2/\sqrt k$. The central limit theorem proves the claim. $\square$
