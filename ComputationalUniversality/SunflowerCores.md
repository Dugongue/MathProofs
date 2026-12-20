# Sunflower cores and exact shadow exponents

Write $\partial_t\mathcal F$ for the sets of size $t$ contained in members of a finite $k$-uniform family $\mathcal F$, including $\partial_0\mathcal F=\{\varnothing\}$ for nonempty $\mathcal F$. An $r$-sunflower consists of $r$ distinct members with the same intersection for every pair. This intersection is its core.

**Theorem 1.** For $r\ge3$ and $0\le t\le k$ there is a bound
$$
 |\mathcal F|\le B_r^k |\partial_t\mathcal F|,\qquad
 \log_2 B_r=O\!\left(\log^4(2r)\,(\log\log(4r))^{5/2}\right)
 \tag{1}
$$
in each of the following circumstances.

* For each $X\in\mathcal F$, the sunflowers containing $X$ have at most $t$ different core sizes. The permitted sizes can depend on $X$.
* For one prime $p$, the core sizes seen at each $X$ occupy at most $t$ residue classes modulo $p$, all different from the class of $k$. The lists may again vary.
* For a prime power $q$, no sunflower has core size congruent to $k$ modulo $q$, and $t=\min(k,q-1)$.

In particular on $n$ points the bound is $B_r^k\binom nt$. The first case has optimal power $t$ of $n$ for fixed $k,r,t$. Indeed all $k$-sets through a fixed $(k-t)$-set have only the $t$ possible proper core sizes $k-t,\ldots,k-1$ and number $\binom{n-k+t}t$. The same example works in the prime-power case with $t=q-1\le k$.

The proof uses the positive-characteristic column gates of OpenAI, *An exponential bound for sunflowers* (24 November 2026), §§7, 9, 12, together with its Euclidean price theorem. We give the additional argument that charges a projection on a shadow exactly once. The distinction matters when the ground set grows arbitrarily quickly relative to $k$. The general rank estimate in Corollary 12.3 of that manuscript charges a multiple of $\log R$ of order $\log(2r)\sqrt{\log\log(4r)}$ for a rank-$R$ filter.

For context, [*Sunflowers and Ramsey Problems for Restricted Intersections*, Theorem 1.2](https://doi.org/10.1007/s00493-026-00222-1) extracts a subfamily avoiding specified intersection sizes, with a factor depending on the uniformity and an explicit petal exponent. Combining such extraction with classical intersection bounds already gives the fixed-uniformity polynomial order for global lists. Here the estimates are uniform in $k$ and apply also to local lists and to the specific shadow of the input family. No extraction conclusion is claimed.

## 1. The tensor inputs and a simultaneous equality lemma

We specify the inputs from the cited manuscript so the extra proof can be checked separately. All prices and logarithms below use base two. Over an algebraically closed field of positive characteristic there is a finite Euclidean site set $S$ with normalized mean width $w(S)=1$ and a log price $h$ on tensors placed at its sites. The price adds on tensor products, cannot increase under local maps, and assigns a shared diagonal of size $N$ on sites $P$ the price $w(P)\log N$. A gate of cost $c$ increases the price by at most $c$ for every tensor supported on its prescribed control domain, including arbitrary other registers. Basis controls are retained. Gates compose by adding costs, and a sum of gates of costs $c_i$ has cost at most $\log\sum_i 2^{c_i}$ by the direct sum inequality (7.1). A nonzero fixed return tensor of price $h(Q)$ may be subtracted from the gross cost when it factors out on the support of the final output. Lemma 7.2(i) gives an exact broadcast cost of at most $(w(K)-w(P))b$ for extending a common $b$-bit control from $P$ to $K\supset P$ on a domain where those source registers agree.

For disjoint nonempty groups $P_1,\ldots,P_a$ set $K_I=\bigcup_{i\in I}P_i$ and define, for each nonempty $I$,
$$
 \mu(I)=\min_{\mathcal P\text{ partition of } I}\sum_{B\in\mathcal P}w(K_B),
 \qquad s_I=w(K_I)-\mu(I).
$$
In particular $s_I\ge0$ by the one-block partition.

**Lemma 2 (exact equality price).** On the domain where each label is replicated throughout its own group, the gate multiplying by the indicator of equality of all $a$ labels from an alphabet of size $M$ has cost exactly $s_{[a]}\log M$. It needs no return tensor.

**Proof.** We prove the upper bound by induction on the number of groups. For a singleton the cost is zero. Write $s=s_{[a]}$, $K=K_{[a]}$, $w=w(K)$ and first consider $b$-bit labels. We will allow a temporary overhead depending on $a$.

For $b=d+1$ write each label as $(h_i,v_i)$ with one head bit and a tail in $\mathbb F_2^d$. These are just names, independent of field characteristic. Supply two independent shared masks $m_0,m_1\in\mathbb F_2^d$ on $K$ and retain them. Apply the shorter equality gate to $v_i+m_{h_i}$, erasing temporary controls. On identical inputs this gives both full diagonals. When the heads are all the same but the tails disagree it gives zero.

Subtract the terms with both heads occupied. For each nonconstant assignment of heads check the bits locally. In each nonempty class $I$ enforce equality of its tails by induction on the number of groups, and then broadcast the surviving common tail from $K_I$ to $K$. This broadcast is on the guaranteed domain because the equality factor has already killed all other contributions. The two operations for that class cost at most
$$
 (s_I+w-w(K_I))d=(w-\mu(I))d .
$$
Supply a common $d$-bit $z$ on $K$ and output $m_h=v_i+z$ for class $h$, erasing all temporary registers. Each surviving pair of masks has a unique $z$. The subtraction cancels exactly the unwanted terms, with no division by a field element. The two classes $I,J$ satisfy $\mu(I)+\mu(J)\ge\mu([a])$ by joining their minimizing partitions. Consequently each correction costs at most $(2w+s)d$ including $z$.

If $C_b$ bounds the scalar gate cost, after subtracting the price of the two full mask diagonals the sum rule allows
$$
 2^{C_{d+1}}=2^{C_d}+(2^a-2)2^{sd},\qquad C_0=0.
$$
Indeed the result as a map on the entire agreed-within-groups domain is precisely the desired scalar filter tensored with these fixed diagonals. Additivity therefore bounds the scalar gate itself. We obtain $C_b\le sb+\log(1+b2^a)$. For any tensor supported on the original domain, take its $m$-fold tensor power and encode each concatenated label in $\lceil m\log M\rceil$ bits. Testing the concatenations is exactly the tensor power of the original test. Divide by $m$ and let $m$ tend to infinity. This removes the overhead, proving the induction step. For the reverse bound, use independent shared diagonals on the unions $K_B$ of a minimizing partition of $[a]$. These satisfy all the domain conditions. They turn into a single shared diagonal on $K$ under the test, for a gain of exactly $(w-\mu([a]))\log M$. $\square$

## 2. A linear bound in the number of projection values

For the application take $r\ge4$. If $r=3$ use four groups, since each member of a four-petal sunflower belongs to a three-petal sunflower with the same core. Put $H=\log(2r)$ and $L=\log(2H)$.

The layout and column estimates we use are OpenAI, Lemmas 9.1 and 12.2 and §12.3. There are $r$ disjoint enlarged groups whose union has width one. With $\rho^{-1}=O(H\sqrt L)$ and $\alpha=\rho/(10r)$, $0<\rho<10^{-3}$, each of two anchors has width $(1-\rho)/2+\alpha$ and each of the other groups, called satellites, has width $\alpha$. Thus the surplus over singleton groups is $s=9\rho/10$. For any one alphabet there is a gate of net cost at most $f=O(H^3L^2)$ with a fixed nonzero return on constant columns and zero on any column with a repeated symbol and at least two distinct symbols. Each group holds its symbol replicated. This estimate is uniform in the size of the alphabet.

The uniform column bound itself forces $\mu([r])=1-s$. Indeed take any partition having a nonsingleton block. Supply independent size-$M$ diagonals, one shared across the union of the groups in each block. Every column has a repetition. A single application of the column gate, keeping all controls, therefore produces just the full shared diagonal times its fixed return. The price inequality is
$$
 \left(1-\sum_{B\in\mathcal P}w(K_B)\right)\log M\le f .
$$
The layout stays fixed as $M$ grows without bound. Hence every such partition has cost at least one. The singleton partition has cost $1-s<1$, as required.

Let $W$ be a nonempty family of $N$ distinct length-$k$ words, with possibly different finite alphabets in the different coordinates. For a tuple $\mathbf x=(x_1,\ldots,x_r)$ put
$$
 C(\mathbf x)=\{j:x_1(j)=\cdots=x_r(j)\}.
$$
Call a tuple admissible if each column is constant or pairwise distinct. For every $x\in W$ choose a multilinear polynomial
$$
 P_x(Z)=\sum_{I\subseteq[k]}a_{x,I}\prod_{j\in I} Z_j
$$
over the working field, equal to one at the all-ones vector, and satisfying $P_{x_1}({\bf 1}_{C(\mathbf x)})=0$ on all nondiagonal admissible tuples. Let $M_I$ count the distinct projections $x|_I$ among words with $a_{x,I}\ne0$. Then
$$
 \boxed{\displaystyle N\le 2^{kf/s}\left(\sum_{I:M_I>0}M_I^s\right)^{1/s}.}
 \tag{2}
$$

To prove this, take independent size-$N$ shared word diagonals on the groups. In the summand for $I$ first multiply locally at one site of the first group by $a_{x_1,I}$. Replicated controls can compute the projection locally throughout each group. The first projection now belongs to the specified list of $M_I$ possibilities. Check membership in that list at each other group, discarding impossible matches. Apply Lemma 2 to all projections, at cost $s\log M_I$, then erase the computed controls. This multiplies the term by the indicator of $I\subseteq C(\mathbf x)$. Summing the gates costs at most $\log\sum_{I:M_I>0}M_I^s$. Now apply the $k$ column gates, keeping the original word labels. Every inadmissible tuple dies, and the polynomial has killed all other nondiagonal tuples. What remains is a size-$N$ shared diagonal across the entire union times all fixed returns. Subtracting their prices and the initial $(1-s)\log N$ leaves
$$
 s\log N\le kf+\log\sum_{I:M_I>0}M_I^s,
$$
which proves (2).

## 3. From the polynomial test to set systems

Assume $\mathcal F$ is nonempty and $k\ge1$. Color the ground set independently and uniformly with $k$ colors. The expected fraction of sets meeting all colors is $k!/k^k\ge e^{-k}$. Retain at least this fraction for one coloring and write the retained sets as words in color order. Admissible nondiagonal tuples give genuine sunflowers because any nonconstant column distinguishes all the words and every shared element must occur in one color. Their cores are exactly the elements in the constant columns.

Suppose more generally that for each $X\in\mathcal F$ a multilinear polynomial in variables indexed by the elements of $X$ has degree at most $t$, takes value one on $X$, and vanishes on all cores of sunflowers containing $X$, using indicator inputs. Relabel the variables by colors for each retained word. This is precisely the hypothesis of (2). Every nonzero coefficient uses $|I|\le t$. The value $x|_I$ specifies an actual subset of its set $X$ and extends inside $X$ to at least one member of $\partial_t\mathcal F$. Each such member covers at most $2^t$ subsets. For a fixed $I$ it even covers at most one projected word when restricted to extensions within retained sets, since those extensions have distinct colors. Consequently $M_I\le|\partial_t\mathcal F|$. Using at most $2^k$ summands in (2) gives
$$
 |\mathcal F|\le e^k\,2^{k(f+1)/s}\,|\partial_t\mathcal F|,
$$
as required. In fact if the coefficient supports use only sets in a fixed collection $\mathcal D$, we can replace $|\partial_t\mathcal F|$ by $|\mathcal D|$ by counting only the projected words with nonzero coefficients.

For a list $A_X$ of core sizes choose a prime $p>k$ common to all sets. For the residue-class version take the prime in the hypothesis and let $A_X$ be the corresponding residue list. Over the algebraic closure of $\mathbb F_p$, use the multilinearization of
$$
 \prod_{a\in A_X}\frac{\sum_{j\in X}Z_j-a}{k-a}.
$$
No denominator vanishes. Replacing every positive power of a variable by that variable preserves the values on indicators and cannot raise degree.

For $q=p^a$ a prime power the claim is trivial if $q-1\ge k$. Otherwise take $b$ in $[0,q-1]$ with $b+k\equiv q-1\pmod q$. Use the coefficient of $T^{q-1}$ in
$$
 (1+T)^b\prod_{j\in X}(1+Z_jT)
$$
over the algebraic closure of $\mathbb F_p$. At a subset of size $u$ this is the coefficient of $T^{q-1}$ in $(1+T)^{b+u}$. Since $(1+T)^q=1+T^q$, that coefficient is one when $u\equiv k\pmod q$ and zero otherwise. The degree in $Z$ is at most $q-1$. This completes the proof of Theorem 1. $\square$

The local polynomial formulation also allows different classes of tests at different members, provided they use the same characteristic. It supplies a uniform bound even when no single list of $t$ core sizes describes the family.

