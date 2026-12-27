# Sharp loss of subrank information in all bipartition ranks

## Abstract

A direct sum of products of shared diagonal tensors can have minimum flattening rank $r$ and asymptotic subrank as small as order $r^{1/(d-1)}$ in order $d$. We prove that this exponent is optimal over every field for this class. More strongly, one fixed list of **all** bipartition ranks, even supplemented by ordinary, border and asymptotic rank, admits linearly many distinct asymptotic subranks. The resulting growth exponents fill the interval $[1/(d-1),1]$. At the low endpoint the subrank of every fixed power $k$ grows as $r^{\lfloor k/(d-1)\rfloor}$, whereas at the high endpoint it grows as $r^k$. Both examples are sums of stars with a common center.

## 1. A variational formula

Use local linear restriction over an arbitrary field. Write $Q$ for the largest size of a diagonal tensor obtainable by restriction and $\widetilde Q(T)=\lim_{k\to\infty}Q(T^{\otimes k})^{1/k}$, with corresponding parties grouped. All logarithms are natural. For a subset $e$ of at least two parties, a shared label of dimension $b$ is the diagonal tensor of size $b$ on $e$ with one-dimensional factors elsewhere. A hypergraph tensor is a product of such labels. Empty products are permitted.

Let $T=\bigoplus_{i=1}^m H_i$ for hypergraph tensors on the same $d\ge2$ parties. Every party carries the summand index. For a nontrivial bipartition $S$ let

$$
c_{iS}=\log\operatorname{rank}_S(H_i)
      =\sum_{e\text{ crossing } S}\log b_{ie}.
$$

The rank across $S$ of $T$ is $\sum_i\exp(c_{iS})$. A cut and its complement represent the same bipartition.

**Theorem 1.** With $p$ a distribution on summands and $\lambda$ a distribution on cuts,

$$
\log\widetilde Q(T)
=\max_p\left[H(p)+\min_S\sum_i p_i c_{iS}\right]
=\min_\lambda\log\sum_i\exp\left(\sum_S\lambda_S c_{iS}\right).
$$

Here $H(p)=-\sum_i p_i\log p_i$. The same value results if extraction is restricted to deleting coordinates and relabeling.

**Proof.** For any tensor, subrank is at most partition rank by the diagonal theorem of [Naslund](https://arxiv.org/abs/1701.04475). Partition rank is subadditive and at most each flattening rank. Expand the $k$th power as a direct sum over words $w$ of length $k$. Choosing a separate cut for each word gives

$$
Q(T^{\otimes k})\le\sum_w\exp\left(\min_S\sum_{j=1}^k c_{w_j S}\right)
\le\left[\sum_i\exp\left(\sum_S\lambda_S c_{iS}\right)\right]^k .
$$

For the converse we use the single-hypergraph min-cut theorem of [Vrana and Christandl](https://arxiv.org/abs/1603.03964). We detail why its extraction applies in this field-independent coordinate model. With common label size $n$ and unweighted edge connectivity $a>0$, their equations (13) through (19) and Theorems 2 and 3 assign integer weights to local coordinates. The sum on each supported tuple is nonnegative, and the tuples of weight zero form a diagonal of size $M\ge C n^a$ for a constant depending only on the hypergraph. If all edges span all parties the conclusion is immediate. In $l$ copies at fixed $n$, the $M^l$ diagonal words have only polynomially many vectors of local weight sums. Keep the largest class by projecting each party onto its specified weight sum. Every retained supported word then has total weight zero, hence has weight zero in each copy. This extracts at least $M^l/\operatorname{poly}(l)$ diagonal terms by coordinate deletions over every field. Taking $n=2^j$ and letting $j$ grow gives the binary-label theorem. For unequal sizes, in $t$ copies truncate label $e$ to $\lfloor t\log_2 b_e\rfloor$ binary labels. The cut loss is at most one bit per original label. Divide by $t$ and pass to the limit. A zero minimum cut gives subrank one directly.

Now fix rational $p$ and take $k$ divisible by its denominator. Retain all words with multiplicities $kp_i$. Each gives the same product up to local permutations. Extract diagonals from these products in parallel. As $k$ grows through these multiples the single-hypergraph result applied to the fixed denominator block gives rate $\min_S\sum_i p_i c_{iS}$. The multinomial number of words adds rate $H(p)$ by Stirling's formula. Continuity extends this lower bound to all $p$. Finally finite-dimensional convex minimax interchanges maximum in $p$ and minimum in $\lambda$ for $H(p)+\sum_{i,S}p_i\lambda_S c_{iS}$. Maximizing in $p$ gives the log-sum-exp expression, proving equality. $\square$

In particular the direct sum of one size-$n$ label for every $j$-subset, $2\le j\le d$, has

$$
\widetilde Q=\binom dj n^{j/d}.
$$

Uniform summands give the lower bound since the number of crossing subsets is smallest at a singleton cut, by discrete convexity of $s\mapsto\binom sj+\binom{d-s}j$. Uniform singleton cuts give the reverse bound.

## 2. A sharp bound from the minimum flattening

**Theorem 2.** If $r=\min_S\operatorname{rank}_S T$ and $h=d-1$, then

$$
r^{1/h}\le\widetilde Q(T)\le r.
$$

**Proof.** Fix any distribution $\lambda$ on cuts. Join two parties when their probability of separation is strictly below $1/h$. This graph is disconnected. Otherwise a spanning tree would have expected number of crossing edges strictly below one, yet every cut crosses that tree. Take a component cut $S$. Each hyperedge crossing $S$ contains a pair separated with probability at least $1/h$. Hence $\sum_D\lambda_D c_{iD}\ge c_{iS}/h$ for every $i$. The dual expression before taking its logarithm is at least

$$
\sum_i\exp(c_{iS}/h)\ge\left(\sum_i\exp c_{iS}\right)^{1/h}\ge r^{1/h}.
$$

The upper bound is immediate. $\square$

## 3. Exact calculations for stars

Take $d=h+1\ge3$ with center $0$ and leaves $[h]$. A star $B(x)$ has a size-$x_j$ label between the center and leaf $j$. A cut is specified by its nonempty side $S\subseteq[h]$ away from the center. For $X=\bigoplus_i B(x_i)$ its rank there is $\sum_i\prod_{j\in S}x_{ij}$. The full leaf cut realizes the number of elementary terms in the displayed expression for $X$, so ordinary, border and asymptotic tensor rank all equal this cut rank. These tensors are concise in their displayed local spaces.

For every $k\ge1$,

$$
Q(X^{\otimes k})=\sum_{w\in[m]^k}\min_{j\in[h]}\prod_{a=1}^k x_{w_a j}.
$$

Indeed each word is a star. At the center keep the tuples in which all leaf indices agree, giving the indicated diagonal. The reverse inequality follows from partition rank word by word. Thus partition rank and slice rank also equal the displayed quantity, since each word uses only a singleton cut for its upper bound.

When the multiset of stars is invariant under permuting leaves, Theorem 1 gives

$$
\widetilde Q(X)=\sum_i\left(\prod_{j=1}^h x_{ij}\right)^{1/h}.
$$

In the dual objective one may replace any cut by a singleton it contains, then average over leaf permutations by convexity.

For arbitrary common-center sums of stars one also has $Q(X^{\otimes h})\ge r$. In copy $j$ project all other leaves by all-ones covectors. The remaining center-to-$j$ matrix has rank $\sum_i x_{ij}\ge r$ since its rows for distinct summand and leaf labels have disjoint nonempty supports. Combining the copies gives a star with every dimension at least $r$. Consequently $Q(X^{\otimes k})\ge r^{\lfloor k/h\rfloor}$ for all $k$.

## 4. A fixed list of ranks with linearly many subranks

**Theorem 3.** For fixed $h\ge2$ and every sufficiently large integer $N$, there are $\Omega_h(N)$ distinct values of $\widetilde Q$ among concise order-$(h+1)$ tensors with the identical cut ranks

$$
F_N(S)=h2^s+Ns2^{s-1},\qquad s=|S|\ge1.
$$

They also have the same ordinary, border and asymptotic tensor ranks $h2^{h-1}(N+2)$. For each $\alpha\in[1/h,1]$ one can choose a member at each $N$ with $\widetilde Q=\Theta_h(N^\alpha)$. The two endpoint families have finite-power subranks $\Theta_{h,k}(N^{\lfloor k/h\rfloor})$ and $\Theta_{h,k}(N^k)$ for every fixed $k$.

**Proof.** Let $L_N$ consist of $h$ stars. Star $i$ has dimension $N+2$ at leaf $i$ and two elsewhere. Its sum has profile $F_N$, minimum rank $N+2h$ and

$$
\widetilde Q(L_N)=h[2^{h-1}(N+2)]^{1/h}.
$$

In a word of length $k$ with letter counts $a_j$, the minimum leaf dimension is $2^k(1+N/2)^{\min_j a_j}$. The largest possible minimum count is $\lfloor k/h\rfloor$, proving the finite-power claim at this endpoint.

We construct a fixed sum $V$ of bounded stars with profile $D s2^{s-1}$ for an integer $D$ depending only on $h$. Put $q=8h$, $D=4q^h$. For each $B\subseteq[h]$ use the star of dimensions $1+q\mathbf1_{j\in B}$ with multiplicity $D y_B$, where

$$
m_A=q^{-|A|}(|A|+(-1)^{|A|}/4),\qquad
y_B=\sum_{A\supseteq B}(-1)^{|A|-|B|}m_A .
$$

These are integer multiplicities. To check positivity write $b=|B|$, $u=h-b$. Binomial expansion gives

$$
q^b y_B=(1-1/q)^u\left(b-\frac{u}{q-1}\right)
        +\frac{(-1)^b}{4}(1+1/q)^u.
$$

Here $u/(q-1)<1/4$ and $((q+1)/(q-1))^u<2$ by the exponential bound. The formula is positive for $b=0$ and for $b\ge1$. By inversion $\sum_{B\supseteq A}y_B=m_A$. Therefore for $s\ge1$,

$$
\sum_B y_B(1+q)^{|S\cap B|}
=\sum_{A\subseteq S}q^{|A|}m_A
= s2^{s-1}.
$$

The alternating part sums to zero on precisely the nonempty sets. This freedom to change the empty-set value changes the number of summands while preserving all observed ranks after compensation.

For $0\le t\le\lfloor N/D\rfloor$ take

$$
X_t=L_{N-Dt}\oplus V^{\oplus t}.
$$

Its profile is $F_N$. By leaf symmetry its asymptotic subrank equals

$$
h[2^{h-1}(N-Dt+2)]^{1/h}+t\widetilde Q(V).
$$

For $0\le t\le N/(2D)$ the derivative of the first term with respect to real $t$ is $O_h(N^{1/h-1})$ in magnitude. Thus the displayed values increase strictly for sufficiently large $N$. Taking $t=\lfloor N^\alpha/(2D)\rfloor$ realizes the stated exponents. Taking $t=\lfloor N/(2D)\rfloor$ gives linear ordinary subrank already from the copies of $V$, so every fixed power attains order $N^k$. $\square$

## 5. Scope

For a single product of shared labels, the smallest cut determines the asymptotic subrank exactly. For direct sums the sharp exponent loss persists even when every cut is known in every power, since flattening ranks multiply. The construction uses only zero and one coefficients. It yields examples within a restricted class and does not assert the lower bound of Theorem 2 for arbitrary tensors.

For context, [Briët, Christandl, Leigh, Shpilka and Zuiddam](https://arxiv.org/abs/2306.01718) study discreteness and dimension bounds for general three-tensors. Here the ranks grow with $N$, and each fixed profile supports a finite family. The lower bound in Section 2 uses the product-of-labels hypothesis inside each block. The finite-copy result in Section 3 additionally uses a common star center.

## 6. Matching subranks through the first $d-2$ powers

Even adding the exact early subranks to the observations leaves a sharp polynomial ambiguity. Write $R$ for ordinary tensor rank and retain $r$ for the minimum flattening rank.

**Theorem 4.** Fix $h=d-1\ge2$. For common-center star sums with the same $R,r$ and the same single-copy subrank, the ratio of the larger to the smaller asymptotic subrank is at most

$$
R^{1/h}r^{-1/h^2}.
$$

When $R=O_h(r)$, the exponent $(h-1)/h^2$ in $r$ is optimal even if all bipartition ranks are prescribed and subrank, slice rank and partition rank are prescribed for **every** power $1\le k<h$. There are families with $\Omega_h(r)$ distinct asymptotic subranks under these constraints.

**Proof.** Let $u$ be the common single-copy subrank. A star sum has at most $u$ summands by Section 3. Uniform singleton leaf cuts in Theorem 1 and concavity of the $h$th root bound its asymptotic subrank by

$$
\sum_i\left(\prod_j x_{ij}\right)^{1/h}\le u^{1-1/h} R^{1/h}.
$$

The lower bound is $\max(u,r^{1/h})$. The quotient of these estimates is maximized at $u=r^{1/h}$.

Take an integer $m\ge2$, $N=m^h$, and a list $z_1,\ldots,z_m$ of positive integers summing to $N$. For every leaf $i$ and every list entry $a$, include one star of dimension $z_a$ at $i$ and one elsewhere. In other words, each summand carries just one shared label. Every cut away from the center with $s$ leaves has rank

$$
sN+(h-s)m.
$$

Thus $R=hN$ and $r=N+(h-1)m$. In each word of length $k<h$ some leaf never occurs, so Section 3 gives exactly $(hm)^k$ for all three ranks of that power. The asymptotic subrank is

$$
h\sum_{a=1}^m z_a^{1/h}.
$$

For the concentrated list $(N-m+1,1,\ldots,1)$ this is $\Theta_h(m)$. For the uniform list with entries $N/m$ it is $hm(N/m)^{1/h}$. Their ratio attains the claimed exponent. Moving one unit at a time from the first entry of the concentrated list to any entry still below $N/m$ takes $N-N/m$ steps and strictly increases the displayed sum by strict concavity. This gives the asserted number of distinct values. $\square$

In fact, the first distinguishing power has a larger polynomial gap. For fixed $k\ge h$, the concentrated example has subrank $\Theta_{h,k}(m^k)$ by supermultiplicativity and its asymptotic upper bound. The uniform example has subrank

$$
\Theta_{h,k}\left(m^k(N/m)^{\lfloor k/h\rfloor}\right),
$$

since every word of leaf indices has $m^k$ list choices and a balanced word maximizes the minimum leaf count. At $k=h$ the ratio is $\Theta_h(r^{1-1/h})$. Taking $h$ arbitrarily large shows that no fixed number of initial powers, even together with all flattening ranks and tensor rank, determines the asymptotic subrank uniformly in the order.

## 7. Arbitrary delay already in order three

**Theorem 5.** Fix any integer $L\ge2$. There are families of concise three-tensors over every field with all three flattening ranks, ordinary rank, border rank and asymptotic rank fixed within each family, and with identical subrank, partition rank and slice rank in the first $L$ powers. With minimum flattening rank $r$ tending to infinity, a single family realizes $\Omega_L(r)$ distinct asymptotic subranks. Two members have subranks at power $L+1$ differing by a factor $\Theta_L(r^{1/L})$ and asymptotic subranks differing by a factor

$$
\Theta_L\left(r^{(L-1)^2/[L(L^2-L+1)]}\right).
$$

**Proof.** Let $a=L-1$, $N=b^L$ and $m=b^a$ for an integer $b$ tending to infinity. For a list $z$ of $m$ positive integers summing to $N$ take the two-leaf star sum

$$
Y_z=B(N^a,1)\oplus\bigoplus_{i=1}^m B(1,z_i).
$$

Call the first summand $A$ and the others the list summands. The cut ranks are $N^a+m$, $1+N$ and $N^a+N$. The last is also the ordinary, border and asymptotic rank, and $r=1+N$.

For $k\le L$, a word containing $A$ has first leaf dimension at least $N^a$ and second leaf dimension at most $N^{k-1}\le N^a$. A list-only word has first leaf dimension one. Section 3 therefore gives

$$
Q(Y_z^{\otimes k})=(1+N)^k-N^k+m^k
$$

and the same formula for partition and slice rank.

Compare the concentrated and uniform lists of Section 6. At power $L+1$, words with one $A$ in the uniform example have second leaf dimension $b^L=N\le N^a$, giving total contribution $(L+1)N^L$. For the concentrated example the all-large choice of list entries in such words contributes at most $(L+1)N^a$, and the remaining choices contribute at most

$$
(L+1)\left[N^L-(N-m+1)^L\right]=O_L(mN^{L-1}).
$$

For either example words with at least two copies of $A$ contribute $O_L(N^{L-1})$ by the second leaf bound, and list-only words contribute $m^{L+1}=N^{L-1/L}$. This proves the first ratio.

By Theorem 1, since the center cut dominates both leaf cuts,

$$
\widetilde Q(Y_z)=\min_{0\le t\le1}\left[N^{at}+\sum_{i=1}^m z_i^{1-t}\right].
$$

For the concentrated list this is $\Theta_L(N^{a/L})$, using the lower bound $m$ and testing $t=1/L$. For the uniform list it is the minimum of $N^{at}+N^{1-t/L}$, of order $N^{aL/(aL+1)}$ by equating exponents. Subtraction gives the asserted asymptotic gap.

Finally all minimizing points lie in the open interval for large $N$. The derivative at zero is at most $a\log N-N\log(N/m)<0$ by convexity of $x\log x$. At one it is at least $(aN^a-m)\log N>0$. Each balancing step of Section 6 strictly increases the objective at every interior point, so evaluating at a new minimizer shows that the minimum strictly increases. This proves the count. $\square$

Thus even in fixed order three, an arbitrarily long finite initial segment of exact extraction data, together with all the stated rank data, cannot determine the asymptotic rate. The dimensions increase in this assertion.
