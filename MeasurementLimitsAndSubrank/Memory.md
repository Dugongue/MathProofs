# Dispersion, rigidity and both error exponents for graph colouring with memory

## 1. Statements

Let $G$ be a finite nonempty simple graph on an alphabet of size $N$. In $G^{\vee n}$ two words are adjacent if an edge occurs in **any** coordinate. We retain a set of words and colour its induced graph exactly. The only error allowed is omission of words. This is the OR product, even in the quantum versions.

The source is a stationary Markov chain on the alphabet with all transition probabilities positive. Section 7 extends every assertion to hidden Markov sources with positive hidden transitions and arbitrary finite emissions. Write $P_n$ for its $n$-letter law. With natural logarithms put
$$
 A_n(R)=\max\{P_n(S):\chi(G^{\vee n}|_S)\le e^{nR}\},
 \qquad
 C_n(e)=\min_{P_n(S)\ge1-e}\chi(G^{\vee n}|_S).
$$
We treat the following models, described precisely below.

| Colour cost $\chi$ | Packing corner | Rank $\xi$ |
|---|---|---|
| Classical | Stable set | Fractional chromatic number |
| Projective quantum, maximally entangled, or entanglement assisted | Matrix projection | Complex projective rank |
| Commuting projective | Tracial projection | Tracial rank |

For each corner let $H_n(Q)$ be its entropy for the word graph under a law $Q$, and let $J_n$ be the negative log of its optimizing profile under $P_n$. Put $b=\log\xi(G)$.

**Theorem 1 (dispersion and rigidity).** There are $h\in[0,b]$ and $V\ge0$ with
$$
 H_n(P_n)=nh+O(1),\qquad
 \sqrt{\operatorname{Var}_{P_n} J_n}=\sqrt{nV}+O(1).
$$
Furthermore
$$
 V=0\quad\Longleftrightarrow\quad h=b.
$$
If $V>0$, $(J_n-nh)/\sqrt{nV}$ converges to the standard normal. For every fixed $0<e<1$,
$$
 \log C_n(e)=nh+\sqrt{nV}\,\Phi^{-1}(1-e)+o(\sqrt n),
$$
where $\Phi$ is its distribution function. At zero dispersion the remainder is $O(\log(2n))$.

**Theorem 2 (both sides of the threshold).** For $\lambda\in\mathbb R$ define
$$
 F_n(\lambda)=\max_Q\{\lambda H_n(Q)-D(Q\Vert P_n)\},\qquad
 f(\lambda)=\lim_n F_n(\lambda)/n ,
$$
where $D$ is relative entropy. The limit exists with $|F_n(\lambda)-nf(\lambda)|\le K$ for a source constant independent of $\lambda$. It equals $F_1(\lambda)$ for independent letters. We have
$$
 \lim_n -n^{-1}\log A_n(R)
   =\sup_{s\ge0}\{-sR-f(-s)\},\qquad 0<R<h ,
$$
$$
 \lim_n -n^{-1}\log(1-A_n(R))
   =\sup_{s\ge0}\{sR-f(s)\},\qquad h<R<b .
$$
Both exponents on the indicated intervals are finite and strictly positive. In particular the strong converse for independent letters uses a single-letter formula even when the optimizing negative tilt is less than $-1$.

**Theorem 3 (curvature and moderate deviations).** At zero,
$$
 f(\lambda)=\lambda h+\tfrac12 V\lambda^2+o(\lambda^2).
$$
For every $r_n\downarrow0$ with $\sqrt n\,r_n\to\infty$ and $V>0$,
$$
 \lim_n\frac{-\log A_n(h-r_n)}{n r_n^2}
 =\lim_n\frac{-\log(1-A_n(h+r_n))}{n r_n^2}
 =\frac{1}{2V}.
$$

For orientation, Tasnádi and Vrana [1] study first-order equipartition for ambiguous alphabets. The optimizer here is allowed to change with the entire block length. No representation of it as a Markov additive functional is assumed. The two key properties are conditional restrictions of packings and a two-sided exponential bound on the error in joining consecutive optimal costs.


## 2. Conditional corners and arbitrary subsets

For a graph $F$, let $\mathcal K(F)$ be the convex hull of indicators of independent sets in the classical case. In the matrix case use the closure of the vectors of normalized traces of families of projections $P_v$ in a common full matrix algebra, satisfying $P_vP_w=0$ on edges. In the tracial case allow finite von Neumann algebras with a faithful normal tracial state. The corners are compact, convex by direct sums and closure, and downward closed by trimming (allow amplifications, or an independent diffuse factor). They contain the probability simplex and are contained in the unit cube. Restricting to an induced graph is coordinate projection of corners, by extension by zero.

Define $1/\xi(F)=\max_{x\in\mathcal K(F)}\min_v x_v$. We use the following comparison for every nonempty induced graph in an $n$-letter space:
$$
 \xi(F)\le\chi(F)\le L_n\,\xi(F),\qquad L_n=40\log(2N^n). \tag{1}
$$
The projective and tracial upper estimates are [2]. A projective colouring is a projection-valued partition of unity per vertex with equal colours orthogonal on edges, in the respective algebra. Taking the direct sum over colours proves the lower bound. In the assisted model the partitions are positive matrices with row sum a common density matrix $\rho$, again with equal colours orthogonal on edges. The maximally entangled convention takes scalar $\rho$. A projective strategy is allowed after scaling. Conversely compress to the support of $\rho$ of dimension $k$. The direct sum of support projections over $c$ colours has rank at least $k$ in dimension $ck$, proving the lower bound. Classically a colouring gives a uniform mixture of independent sets, and sampling $\lceil \xi(F)\log(2|V(F)|)\rceil$ independent sets from an optimal mixture covers all vertices with positive probability, proving (1).

Here is the product property needed below. If $x_{ij}$ is a profile on $F\vee H$ then there are profiles $a$ on $F$ and $b_i$ on $H$ with
$$
 x_{ij}=a_i b_i(j).
$$
Indeed take in each fibre the join of its projections and use its trace for $a_i$. These joins are orthogonal across edges. Normalize the trace in each nonzero corner under its join to obtain $b_i$, choosing the zero vector for zero joins. Pass to closure by compactness. Classically use the probability of meeting a fibre and the conditional law of the intersection. Conversely **unconditional** products $a_i b(j)$ are feasible by tensor products. No converse for conditional profiles is needed. In particular $\xi$ multiplies, by testing the minimum coordinate fibre by fibre.

For any such corner and probability $Q$ use
$$
 H_{\mathcal K}(Q)=\min_{x\in\mathcal K}\mathbb E_Q[-\log x],
$$
omitting zero probabilities. For an optimizer $x$, the vector $y_i=Q_i/x_i$ on the support, zero elsewhere, satisfies $\langle y,z\rangle\le1$ on the entire corner by differentiation along segments. The optimizer is unique on the support by strict convexity. The functional is concave and continuous: mixing in weight $\epsilon$ of the uniform vector gives a continuous restricted minimum within $-\log(1-\epsilon)$ of the original. Its maximum over laws is $\log\xi$ by the constant profile for one direction, and finite-dimensional minimax applied to the payoff $\langle Q,x\rangle$, followed by Jensen, for the other.

Subscripts indicate word length. For every joint law $Q$ of words $U,W$ of lengths $a,b'$ the product property gives
$$
 H_a(Q_U)+\mathbb E_U H_{b'}(Q_{W|U})
 \le H_{a+b'}(Q)
 \le H_a(Q_U)+H_{b'}(Q_W). \tag{2}
$$
In particular independent products give equality. Moreover, products of nonnegative dual vectors (those pairing to at most one on the corner) are dual, directly by testing conditional profiles.

Two finite-length bounds apply to any full-support word law. With $J=-\log x$ at its optimizer and any real $z$, the set $\{J\le z\}$ can be coloured with at most $L_n e^z$ colours by (1). Conversely, on any set $S$ colourable with $c$ colours, the profile $\mathbf 1_S/c$ is feasible. Thus
$$
 P(S\cap\{J\ge z\})\le c e^{-z} \tag{3}
$$
by testing against $P/x$. These estimates avoid any hypothesis that $S$ is a union of types.


## 3. Joining optimal costs

Write $P_{a+m}/(P_a P_m)$ for the ratio at a split into consecutive blocks. It is the transition probability across the split divided by the stationary mass of the destination. Thus its logarithm is bounded in modulus by a constant $K$. Evaluate all block costs on their respective consecutive words and set
$$
 D_{a,m}=J_{a+m}-J_a-J_m .
$$
We have
$$
 \mathbb E e^{D_{a,m}}\le1,\qquad
 \mathbb E e^{-D_{a,m}}\le e^K . \tag{4}
$$
The first pairs the dual vector for the whole word with the product of the two optimal profiles. The second uses the likelihood ratio bound and pairs the product of the two dual vectors with the whole optimizer. Consequently the mean costs $h_n=H_n(P_n)$ satisfy $-K\le h_{a+m}-h_a-h_m\le0$. Subadditivity and repetition give $0\le h_n-nh\le K$ for $h=\lim h_n/n$.

Put $Z_n=J_n-h_n$ and $\sigma_n=\|Z_n\|_2$. The centered joining defects have a uniform exponential moment by (4). We also have
$$
 \sup_n\max_x\bigl(|\mathbb E[Z_n\mid X_1=x]|+
                      |\mathbb E[Z_n\mid X_n=x]|\bigr)<\infty . \tag{5}
$$
Indeed split off the first letter. The conditional mean of the centered defect is bounded by its first absolute moment divided by the smallest stationary mass. The remaining conditional mean is the transition operator applied to the analogous function of the starting state for length $n-1$. This operator contracts the sup norm on stationary-mean-zero functions by a factor less than one, since its rows all contain a common positive multiple of the stationary distribution. Iterate and use the reversed chain for the other endpoint.

The covariance of two consecutive centered block costs is bounded by a constant, by conditioning on their boundary letters and using (5). Thus
$$
 \left|\sigma_{a+m}-\sqrt{\sigma_a^2+\sigma_m^2}\right|\le C \tag{6}
$$
by the triangle inequality and (4). For each $n$, the sequence $2^{-j/2}\sigma_{2^j n}$ converges, with its limit differing from $\sigma_n$ by at most a uniform constant, by summing the successive errors in (6). The square of that limit is additive in $n$ by (6) on scaled lengths. Hence it equals $nV$.

### Why zero dispersion forces maximal entropy

If $h=b$, the inequalities $nh\le h_n\le nb$ force equality. The constant profile $e^{-nb}$ is optimal, giving zero variance. Conversely assume $h<b$. Fix a length $m$ with $m(b-h)>\log N$, and a maximizing law $Q$ for $H_m$. In $k$ consecutive blocks of length $m$, independently overwrite each block with probability $\theta$ by a fresh word of law $Q$. Call the resulting law $P^\theta$.

Given the overwrite pattern, successive untouched runs and the fresh blocks have respective marginal costs at least length times $h$, and $mb$ per fresh block. Fresh blocks are independent of everything else. Each untouched run after the first untouched run loses at most $\log N$ in applying (2) conditionally on the preceding pieces. To see this, for any additional information $U$ about a block $W$,
$$
 \mathbb E H_{\mathcal K}(P_{W|U})\ge H_{\mathcal K}(P_W)-I(U;W).
$$
Indeed for any $Q'$ supported on a law $P$ with optimizer $x$, pairing its optimizer with $P/x$ and applying Jensen gives
$$
 \mathbb E_{Q'}[-\log x]-D(Q'\Vert P)
 \le H_{\mathcal K}(Q')\le\mathbb E_{Q'}[-\log x]. \tag{7}
$$
Use this on conditional laws. Here dependence on the past passes through one boundary letter, so the mutual information is at most $\log N$.

With $j$ overwrites the conditional cost is therefore at least $kmh+j[m(b-h)-\log N]$. With no overwrites use the exact cost $h_{km}$. By concavity, the right derivative at zero is bounded below by
$$
 k\bigl(m(b-h)-\log N-K\bigr)
$$
using $h_{km}\le kmh+K$. Enlarge $m$ initially so the bracket is strictly positive. The derivative exists by (7), since $P_{km}$ is strictly positive and divergence has zero first derivative there.

On the other hand this derivative is the covariance under $P_{km}$ of $Z_{km}$ with the sum over the $k$ blocks of the individual overwrite likelihood ratios minus one. Each ratio depends only on that block and its immediate neighbours (the exterior boundary letters when present), by the Markov property. It is bounded by a constant depending only on the chain and $m$: it divides $Q$ by the conditional probability of the original block given the exterior. The variance of the sum is $O_m(k)$, even by orthogonality of nonadjacent summands, since each centered ratio has zero conditional mean given the exterior. Cauchy–Schwarz forces $\sigma_{km}\ge c_m\sqrt k$. Thus $V>0$.


## 4. Gaussian fluctuations and exponential moments

We record a uniform bound valid for all sufficiently large $n$:
$$
 \mathbb E e^{s Z_n}\le e^{C n s^2},
 \qquad |s|\le c n^{-1/4}. \tag{8}
$$
First consider a sum of $l$ centered functions of successive disjoint nonempty blocks, each having a uniformly bounded absolute exponential moment at some fixed positive argument. Reveal whole blocks in order. The expected sum of strictly future terms conditional on the current end state is bounded uniformly. Indeed the expected value of a future term given its start state is bounded by positivity of the stationary masses, is centered and is contracted geometrically for each intervening transition. Thus the Doob martingale differences of the sum are each one block function plus a bounded correction. The block functions have a bounded conditional exponential moment given the past, since the next start law is dominated by a fixed multiple of the stationary law. Centering and Taylor's formula give each martingale difference conditional moment generating function at most $e^{C s^2}$ for small fixed $|s|$. Iteration bounds the sum by $e^{C l s^2}$ in moment generating function.

Split the word recursively into halves of lengths differing by at most one until reaching letters, ignoring singleton branches thereafter. The centered cost is the sum of centered letter costs and the centered joining defects at internal nodes. At depth $j$ the defects are on disjoint blocks, numbering at most $2^j$, with uniform exponential moments by (4). With $L=\lceil\log_2 n\rceil$, group them by depth and put all letters at depth $L$. Hölder with weights proportional to $2^{(j-L)/4}$ for $0\le j\le L$ gives (8): the smallest weight is at least a constant times $n^{-1/4}$ and the sum of $2^j$ divided by the respective weights is $O(n)$.

Take $l=\lfloor n^{1/4}\rfloor$ long blocks of nearly equal lengths separated by gaps of length $\lceil A\log n\rceil$, filling the word exactly. Replacing $Z_n$ by the sum of centered long-block costs has $L^1$ error $O(l+l\sqrt{\log n})=o(\sqrt n)$ by (4) and (6). Their joint law differs in total variation from the product of their laws by $o(1)$ for $A$ large: the conditional start law after each gap is exponentially close to stationarity by the same contraction as in (5), and these errors sum. For independent blocks the sum of variances is $nV+o(n)$, and the sum of third absolute moments is $O(l(n/l)^{3/2})=o(n^{3/2})$ by (8). The Lyapunov central limit theorem proves the normal limit when $V>0$. When $V=0$ the centered cost divided by $\sqrt n$ tends to zero in $L^2$.

For $V>0$, (1) and (3) now give the claimed normal approximation. At the lower and upper normal quantiles displaced by any fixed positive amount on the standardized scale the probabilities straddle $1-e$ strictly in the limit. The lower test in (3) may use a buffer of $\log n$ in log colour count and the upper test costs $\log L_n$. When $V=0$ the centered cost has bounded variance, so fixed sufficiently wide buffers about its mean, followed by (1) and (3), give the stated logarithmic error.

## 5. Curvature

For independent blocks with law $P_a P_m$, the maximum defining $F$ is the sum of the two maxima for every real $\lambda$. For $\lambda\ge0$ use the upper inequality of (2) and superadditivity of divergence to a product law. For $\lambda<0$ use the lower inequality of (2) and the conditional chain rule for divergence, optimizing each conditional law separately. Independent optimizing laws give equality in both cases. Changing to $P_{a+m}$ changes divergence by at most $K$. Hence $|F_{a+m}-F_a-F_m|\le K$, and repetition as in Section 3 gives $|F_n-nf|\le K$.

Write $\Lambda_n(s)=\log\mathbb E\exp(sJ_n)$. For $\lambda>-1$, $F_n(\lambda)$ lies between
$$
 \Lambda_n(\lambda)\quad\text{and}\quad
 (1+\lambda)\Lambda_n(\lambda/(1+\lambda)). \tag{9}
$$
Indeed use (7), reversing the inequalities for negative multipliers, and the entropy variational formula for a log moment (subtract divergence to the exponentially tilted law).

For any fixed real $u$ and any $u_n\to u$, the normal limit and uniform integrability from (8) give
$$
 \Lambda_n(u_n/\sqrt n)-u_n\sqrt n\, h\longrightarrow u^2 V/2 .
$$
By (9) this holds for $F_n$ too. For any fixed $A>0$ now take $n=\lfloor A^2/\lambda^2\rfloor$ as $\lambda$ tends to zero from either side. The limit superior of
$$
 \left|\frac{f(\lambda)-\lambda h}{\lambda^2}-\frac V2\right|
$$
is at most $K/A^2$. Letting $A$ increase proves the curvature assertion. This use of the uniform bounded defect avoids differentiating a limit of optimized functions.

For $s$ near zero, $\Lambda_n(s)$ lies between $F_n(s)$ and $(1-s)F_n(s/(1-s))$ by (9) applied twice. Thus if $r_n\to0$ and $\sqrt n\, r_n\to\infty$,
$$
 \frac{\Lambda_n(u r_n)-u r_n n h}{n r_n^2}\ \longrightarrow\ u^2 V/2
$$
for all fixed real $u$. For $V>0$ this gives both tail exponents $a^2/(2V)$ at $nh\pm n r_n a$ for fixed $a>0$, with speed $n r_n^2$. Explicitly the upper probabilities use exponential Markov. For the lower bound tilt by $u r_n$, with $uV$ just beyond the required signed level. Under the tilt, $(J_n-nh)/(n r_n)$ concentrates at $uV$ by the same moment limit at $u$ and $u\pm\delta$ for small fixed $\delta>0$. Undo the tilt on a small interval there, then shrink the interval and approach the signed level. The exponents are unchanged for open tails or levels converging to the same nonzero limit by squeezing.

Use a buffer $\gamma_n=o(nr_n)$ with $\gamma_n\gg nr_n^2+\log n$, possible under the hypotheses. For budget $e^{nR}$, (1) and (3) give
$$
 P_n(J_n\le nR-\gamma_n)
 \le A_n(R)
 \le P_n(J_n<nR+\gamma_n)+e^{-\gamma_n}.
$$
The corresponding complement bounds follow by subtraction. This proves Theorem 3.


## 6. Exact exponents

We include arbitrarily negative tilts, where concavity in the optimizing law cannot be assumed. First fix any finite graph and strictly positive one-letter law $P$, and use independent letters. Temporarily write $H(Q)$ for its corner entropy, $D(Q)=D(Q\Vert P)$ and $F(\lambda)=F_1(\lambda)$ for this source.

For $0<R<b$ the success exponent is
$$
 \inf\left\{\sum_j t_jD(Q_j):\ \sum_j t_j H(Q_j)\le R\right\}
   =\sup_{s\ge0}[-sR-F(-s)], \tag{10}
$$
where the infimum is over finite probability mixtures. The equality follows by taking the compact convex hull of the planar pairs $(H(Q),D(Q))$ and a supporting line to the nonincreasing lower cost function at $R$. The domain starts at zero by point masses.

For the converse, condition the product source on any retained nonempty set within budget. The conditional law has corner entropy at most $nR$ by (1), and divergence equal to minus the logarithm of retained probability. Use $F_n(-s)=nF(-s)$ to give the lower bound on this exponent.

To attain it, take strict entropy slack in (10) by mixing in a point mass. Use independent letters under a new law with successive segments of relative lengths tending to $t_j$, using $Q_j$ in segment $j$. The product of the corresponding optimizing profiles is feasible. With probability tending to one under the new law, its negative log divided by length is less than $R$ by a fixed margin and the log likelihood ratio per letter against the original source is at most $\sum t_jD(Q_j)+\epsilon$. Indeed both are averages of bounded independent costs on the respective supports. Retain this typical set. The profile and (1) ensure exact colourability within budget, while change of law gives the desired mass.

For the omission exponent the formula on $0<R<b$ is
$$
 \min_{Q:H(Q)\ge R}D(Q)=\sup_{s\ge0}[sR-F(s)]. \tag{11}
$$
Here the value function is convex and nondecreasing by concavity of $H$ and convexity of $D$. It has a supporting line at $R$, giving the equality. The law can be required to have $H(Q)>R$ at arbitrarily small extra cost by mixing in a maximizer.

For the upper bound on the exponent use such a law $Q$ independently across letters. Its optimizing profile tensorizes by (2). Under this law the retained probability tends to zero by the law of large numbers and (3), applied on the support, for every sequence of colourable sets in the budget. The omitted set therefore costs at most $D(Q)$ in exponent under $P$, by restricting to typical log likelihood ratios. For the lower bound retain the union of types with $H(Q)\le R-\epsilon$. On the type of empirical law $Q$ the product of its one-letter optimizing profile has constant value $e^{-nH(Q)}$. By (1) one can colour all retained types on disjoint palettes within budget for large $n$: there are at most $(n+1)^N$ types, and independent colourings can use a common space by tensoring. The probability of each remaining type is at most $e^{-nD(Q)}$, by comparing with the product of its empirical law. Let $\epsilon$ tend to zero using continuity of the convex value function in the interior. This proves (11).

Finally apply (10) and (11) to independent blocks of length $m$ with graph $G^{\vee m}$ and law $P_m$. Divide their exponents by $m$, at block rate $mR$. They differ from the respective suprema in Theorem 2 by at most $K/m$, uniformly in $R$ in the interior, because $|F_m-mf|\le K$. For $l$ consecutive blocks their actual Markov probabilities and the independent-block probabilities differ by factors between $e^{-(l-1)K}$ and $e^{(l-1)K}$. This applies to any retained set or its complement and hence to the optima. Thus along multiples of $m$ both normalized exponents have limit bounds within $2K/m$ of the desired values.

For clarity, at a fixed log budget the optimal retained probability is nonincreasing in length. From any longer retained set choose one extension per retained prefix. An edge of prefixes remains an edge of those extensions, so the prefix set admits the same colouring and its probability dominates. This compares arbitrary lengths with the neighbouring multiples of $m$ at rates $R\pm\epsilon$ for sufficiently large lengths. The proposed exponents are continuous on $0<R<b$ as finite convex functions there (by the uniform block bound). Let $\epsilon$ decrease to zero and then $m$ tend to infinity. Strict positivity on the stated sides follows by choosing a small nonzero tilt of the corresponding sign and using Theorem 3. This proves Theorem 2.

## 7. Hidden Markov sources

**Corollary.** All three theorems hold for a stationary finite hidden Markov chain with strictly positive hidden transition matrix and any finite state-dependent emission laws, allowing zeros. Assume every visible letter occurs, deleting unused letters from the graph if needed. Conditional on the hidden trajectory the emissions are independent. In the formulas one uses the visible graph, visible distributions and visible profiles.

**Proof.** Enlarge the hidden state to an admissible pair of hidden state and emitted letter. Transitions among these pairs are strictly positive, as each multiplies the hidden transition by the destination emission probability. Thus it suffices to pull the graph back along a surjective letter map $p$ from a strictly positive chain, taking adjacency exactly when the two images are adjacent.

Word adjacency is again exactly pullback adjacency. Any colouring of a retained image set pulls back, and a colouring upstairs restricts to one representative of each retained image word. Enlarging any retained set upstairs to the full preimage of its image therefore costs no colours. This proves equality of the optimal retained probabilities and of the integer costs.

Feasible profiles downstairs pull back as well. Conversely every profile upstairs is dominated by the pullback of a feasible profile downstairs. Take the join of projections over each fibre, preserving edge orthogonality, or take the image of the random independent set in the classical case. Pass to limits by compactness. Thus for every distribution upstairs its corner entropy equals that for its pushforward, with identical optimizing costs on the support by uniqueness. This also preserves the maximum entropy and the dispersion. Finally, at fixed visible law the least divergence upstairs against the lifted source is precisely the visible divergence, by keeping the source conditional laws within fibres. Hence all the pressure functions agree. $\square$

## 8. Scope and references

The proof uses the disjunctive product and a fixed, strictly positive transition matrix. It makes no claim of bounded worst-case colouring overhead, of an endpoint exponent at $R=0$ or $R=b$, or of a corresponding strong-product channel theorem. The profile method separates the entropy and fluctuation arguments from exact completion of projective measurements. The common analytic principle with the harmonic comparison [3] is to control the two tails separately with positive tests. The cancellation and measurement arguments in [2] are used through the finite inequality (1).

1. T. Tasnádi and P. Vrana, [Asymptotic equipartition property for a Markov source having ambiguous alphabet](https://arxiv.org/abs/2207.13789).
2. [A single logarithm for projective and tracial graph colouring](../VisibilityAndSubrank/Graph.md). The completion bound is used in (1). The exact leading constant in that bound is immaterial here.
3. [The harmonic asymptote for incompatibility of arbitrary quantum measurements](../VisibilityAndSubrank/Harmonic.md).
4. P. Vrana, [Probabilistic refinement of the asymptotic spectrum of graphs](https://arxiv.org/abs/1903.01857).
5. I. Csiszár, J. Körner, L. Lovász, K. Marton and G. Simonyi, [Entropy splitting for antiblocking corners and perfect graphs](https://www.renyi.hu/~simonyi/csklms.pdf), Combinatorica 10 (1990), 27–40.

This is an informal mathematical proof. No numerical or formal verification is used.
