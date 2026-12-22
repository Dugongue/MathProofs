# Dimension of diagonal affine measures with Markov dependence and exact overlaps

## 1. Statement and method

Let $(D_i)_{i\in\mathbb Z}$ be a stationary irreducible Markov chain on a finite alphabet, with transition matrix $P$, stationary law $\pi$ and period $d_*$ (possibly greater than one). Label $d$ selects a diagonal affine contraction $\phi_d(x)=A_dx+b_d$ on $\mathbb R^p$ with all diagonal entries nonzero. Allow arbitrary real parameters. Assume that $\chi_j=\mathbb E[-\log |(A_{D_0})_{jj}|]$ are distinct, ordered increasingly. Logs are binary. Let $X=\lim_n\phi_{D_0}\cdots\phi_{D_{n-1}}(0)$ with composition from right to left. For $S\subseteq[p]$ put $c(S)=\sum_{j\in S}\chi_j$ and
$$
 h(S)=\lim_n n^{-1}H((\phi_{D_0}\cdots\phi_{D_{n-1}})_S),\quad
 e(S)=\min_{T\subseteq S}\big(h(T)+c(S\setminus T)\big).
$$
The subscript restricts an affine map to the indicated coordinates, including translation and linear part. $H$ denotes discrete entropy after merging equal outcomes. The limit exists by subadditivity, since a concatenated map is a function of the two successive maps and their marginals are stationary. Thus $h(S)$ uses actual word probabilities summed within each coincidence class.

**Theorem (proposed proof).** The point law is exact dimensional. With $[j]=\{1,\ldots,j\}$ and empty values zero,
$$
 f(S):=I(D_0;\pi_S X\mid D_{-1})=e(S),\qquad
 \dim_H\mathcal L(X)=\sum_{j=1}^p\frac{e([j])-e([j-1])}{\chi_j}.
$$

If distinct admissible words of each fixed length give distinct maps in each single coordinate, every nonempty $h(S)$ equals $H(D_0\mid D_{-1})$. Conditioning in $f$ matters even for separated systems, where the point can reveal the first symbol completely while the entropy rate is smaller than its marginal entropy.

Conditioning on boundary states and block matrices makes translations independent. A uniform comparison of future laws controls windows even when a coordinate first resolves a pair exceptionally late. We give the entropy argument below. For the homogeneous independent case see [Rapaport](https://arxiv.org/abs/2612.02048). We use his Bernoulli content method and the random convolution decomposition of [Z. Feng](https://arxiv.org/abs/2501.17378). For the one-dimensional problem see [Kittle and Kogler](https://arxiv.org/abs/2610.10511) and the discussion of OpenAI's work in Rapaport. With varying ratios, a tiny difference can become visible at an extremely late random scale. Controlling most times need not control those times. We use renewal estimates at specified coordinate crossings, charging exceptional differences to one-dimensional entropy.

## 2. Resolution

For positive coordinate scales $s$ and independent standard Gaussian $Z$ put
$$
 F_s(Y)=I(Y;Y+sZ)=\mathsf h(Y+sZ)-\mathsf h(sZ)
$$
with coordinatewise multiplication and differential entropy $\mathsf h$. This differs from $H(\lfloor Y/s\rfloor)$ by $O_p(1)$. Given the grid index the remaining information is bounded by the Gaussian maximum entropy bound after rescaling. Conversely the grid index differs from the observed index by an integer vector of bounded second moment, hence bounded entropy by adding independent uniform unit-cube noise. $F_s$ increases under addition of an independent input. For $s\le r$, $0\le F_s-F_r\le\sum_j\log(r_j/s_j)$ by degradation and entropy increase under addition of independent noise.

For $v_{n,j}=2^{-n\chi_j}$,
$$
 f(S)=\lim_n n^{-1}F_{v_{n,S}}(\pi_S X).
$$
For each coordinate the centered log contraction $w$ has sums of variance $O(n)$. Indeed $w=(I-P)v$ for a bounded function $v$, since the kernel of $I-P$ consists of constants by irreducibility and the range is the stationary mean-zero space. Summing gives a bounded endpoint difference plus a sum of bounded martingale differences $v(D_{i+1})-(Pv)(D_i)$. This also handles periodic chains.

Write $X_i^S$ for the projected point coded from time $i$ onwards. In the information about the noisy point, reveal $D_{-1}$ first at cost at most $H(D_{-1})$, then the first $n$ labels. The residual information is $O(1+\sqrt n)$ in expectation by the grid bound, bounded support and the preceding variance estimate for log prefix ratios. At step $i$ invert the known prefix. Given the past, one sees $X_i^S$ through rescaled Gaussian noise, with the law of $(D_i,X_i^S)$ depending only on $D_{i-1}$. Thus the contribution averaged over histories is at most $f(S)$ by stationarity. For $i\le n-n^{3/4}$ it tends uniformly to $f(S)$ since the rescaled noise scales tend uniformly in probability to zero by Chebyshev's inequality. Indeed information about a finite label through vanishing noise tends to that in the point by approximation with finite box partitions with null boundaries. There are only finitely many conditioning states, and all contributions are bounded by the log alphabet size.

Revealing instead the projected prefix map and last state bounds the information by the entropy of that map plus $O(1+\sqrt n)$ by the same residual estimate. Hence $f(S)\le h(S)$. The grid bound gives $f(S)\le f(T)+c(S\setminus T)$ for $T\subseteq S$, so $f\le e$.

The shift is ergodic. On a common invariant box each coordinate system consists of similarities. Hence [Feng–Hu, Theorem 2.11](https://arxiv.org/abs/1002.2036) applies to the one-sided stationary law and gives exact dimensionality and the displayed dimension formula with $f$ replacing $e$. Indeed its projection entropy is
$$
 H(D_0\mid X_1^S)-H(D_0\mid X_0^S)
 =I(D_0;X_0^S)-I(D_{-1};X_0^S)=f(S)
$$
by stationarity and conditional independence of the past and coded point given $D_0$.

We prove by induction that $h(S)\ge c(S)$ for all $S$ implies $f([p])=c([p])$. Suppose otherwise. Then $\delta=c([p])-f([p])>0$ and all proper projections satisfy $f(S)=c(S)$ by induction.

## 3. Conditioning

Group $B$ steps with $\gcd(B,d_*)=1$. Write $Z_i=D_{iB-1}$ and $M_i$ for the matrix of block $i$ starting at $iB$. Condition on the environment $\omega=((Z_i,M_i,Z_{i+1}))_{i\ge0}$ with block shift $T$. It is stationary ergodic. Indeed the chain of admissible length-$B$ words is Markov and irreducible. From the end of one word to the start of another some gap of length $1+kB$ is possible since this progression hits every residue modulo $d_*$ and all sufficiently large lengths in the required residue are possible. The environment is a factor of the two-sided word shift.

Put $b=H(Z_0,M_0,Z_1)=O(\log(B+1))$, since the matrix depends only on the counts of the letters. Given the boundary states the probability of each finite sequence of bridges factors by the Markov property. Conditioning additionally on the separate matrices preserves that product. Thus conditional translations are independent, with each law determined by its own triple. Let $Y_\omega$ denote the conditional point. Write $R_t$ for the signed product of the first $t$ matrices, $s_t=|R_t|$ for absolute coordinate ratios and $C_{t,j}=-\log s_{t,j}$. Each increment of $C$ lies in $[a,A]$ for fixed $0<a\le A$, with means $a_j=B\chi_j$. Write
$$
 F_t^S(\omega)=F_{s_{t,S}}(\pi_S Y_\omega),\quad
 g_S(\omega)=I(\text{first translation};\pi_S Y_\omega)
$$
under the conditional law. Omit $S$ for all coordinates. Let $d_k^S$ be the decrease in this mutual information when adding noise at scale $s_{k,S}$. Then $d_k^S\downarrow0$ by degradation and vanishing noise. By the chain rule and rescaling,
$$
 F_t^S=\sum_{i<t}(g_S-d_{t-i}^S)(T^i\omega)+O(1).
 \tag{1}
$$
The remainder is bounded by bounded support at unit noise. Thus $F_t^S/t\to\bar g_S=\mathbb E g_S$ in $L^1$ by ergodicity and Cesàro averaging. Replacing scales by $v_{Bt,S}$ costs $O(\sqrt t)$ in expectation. Conditioning on the first $t$ triples costs at most $tb$ in information at this deterministic resolution. Conditioning further on the future costs $O(1+\sqrt t)$ by revealing all prefix labels as well, independent of the future given the prefix triples. Hence
$$
 Bf(S)-b\le\bar g_S\le Bf(S).
$$
Fix $B$ coprime to the period and large enough that $b<B\delta/10$, and write $D=B\delta$.

## 4. Windows before a crossing

Let $\tau=\min\{t:C_{t,j}\ge r\}$ for any fixed coordinate $j$ and positive level $r$. For any integer $l\ge0$ and nonnegative measurable $W$,
$$
 \mathbb E[1_{\tau\ge l}W(T^{\tau-l}\omega)]\le K\mathbb E W
 \tag{2}
$$
with $K=(2+A/a)/\min_z\pi(z)$. Given the triples before $i>0$ the suffix law is the stationary suffix law conditioned on the specified starting state $Z_i$. Thus it is dominated by the stationary law times $1/\min_z\pi(z)$, a bound valid also at $i=0$. For $l=0$ apply this on each prefix event $\{\tau=i\}$ and sum. For $l\ge1$ sum over $i=\tau-l\ge0$, using the domination to replace the suffix in each integral by an independent stationary draw. With this draw held fixed, $\tau=i+l$ requires
$$
 r-C_{l,j}(\text{draw})\le C_{i,j}(\omega)<r-C_{l-1,j}(\text{draw}).
$$
This interval has length at most $A$, so a single increasing prefix walk visits it at most $2+A/a$ times. Integrating against the draw proves (2).

Fix a large integer $m$. Consider a window $[u,t]$ with $u=\tau-l$, $t=u+m$, $l\ge m$, restricting throughout to $\tau\ge l$. As $m\to\infty$, outside events of probability tending to zero uniformly in $r,j,l$,
$$
 F_t-F_u\le m(\bar g+D/10),\qquad
 F_m^S(T^u\omega)\ge m(\bar g_S-D/10)\quad(S\subsetneq[p]).
 \tag{3}
$$
The second follows from (2) and $L^1$ convergence. For the first, the $m$ new terms in (1) are bounded by the sum of $g$ on the window, handled by (2) and ergodicity. Earlier terms contribute
$$
 \sum_{k=1}^{u}(d_k-d_{k+m})(T^{\tau-l-k}\omega).
$$
The first $J$ terms cost $O(J)$. The rest have total expectation at most
$K\sum_{k>J}\mathbb E(d_k-d_{k+m})\le Km\mathbb E d_J$
by (2). Letting $J$ grow after taking the limsup proves the assertion by Markov's inequality. The same conclusions hold simultaneously for boundedly many windows, along with
$$
 C_{\tau,i}-C_{\tau-l,i}=la_i+o(m)
 \tag{4}
$$
in probability for any fixed positive multiples $l$ of $m$ by (2) and the law of large numbers.

## 5. A visible pair increases entropy

Choose a fixed integer $L$ so large that for arbitrary real numbers $z_i$ (some may be $-\infty$, at least one finite), some $l\in[1,L]$ gives a unique maximum of $z_i-l a_i$ separated from all others by at least $A+4$. Indeed each pair of finite lines forbids at most $2+2(A+4)/|a_i-a_j|$ integers. Call an integer $q\ge(L+1)m$ good for $\omega$ if (3) holds on each window
$$
 t=q-lm,\quad u=t-m,\quad 1\le l\le L,
$$
and (4) at $q$ for shifts $m,2m,\dots,(L+1)m$ has errors at most $\min(1/4,D/40)m$. By Section 4 the probability that a specified crossing is bad, with crossing time at least $(L+1)m$, tends uniformly to zero. This holds also for any bounded number of shifts backwards from that crossing, by using the correspondingly increased offsets in (2)–(4) and subtracting the bounded extra increments.

We claim for fixed sufficiently large $m$ there is $\epsilon>0$ such that at every good $q$ and every displacement $v$ satisfying
$$
 1\le \|v/s_q\|_\infty\le 2^A,
$$
a fair shift by $0$ or $v$ has mutual information at least $\epsilon$ with the shifted $Y_\omega$ observed at noise $s_q$. All constants are uniform over these choices.

Take $z_i=m^{-1}\log |v_i/s_{q,i}|$ and choose $l$ as above with maximizing coordinate $j$. By (4) and the gap, with $P=s_{u,j}/|v_j|$,
$$
 P|v_i|\le s_{t,i}\quad(i\ne j),\qquad |v_j|\le s_{t,j},\qquad
 1\le P\le 2^{(L+1)mA}.
$$
Indeed at time $t$ the log normalized sizes differ by at least $(A+3)m$, and moving from $t$ back to $u$ reduces the winning size by at most a factor $2^{mA}$. At $t$ the largest normalized size is at least $2^{-lmA}$ by the lower bound at $q$, and at most $2^{A-lma}$ by the upper bound there. Let $J$ be independent uniform on $\{0,\ldots,\lfloor P\rfloor\}$ and $Y'=Y_\omega+Jv$. Then
$$
 F_{s_t}(Y')-F_{s_u}(Y')
 \ge F_m^{[p]\setminus\{j\}}(T^u\omega)
      +\log(s_{u,j}/s_{t,j})-O(1).
 \tag{5}
$$
To see this, condition on the first $u$ translations. This lowers the difference by degradation, and conditional coarse information is bounded by bounded normalized support. At fine resolution first observe the tail through all coordinates except $j$. The noise plus the random shifts there has differential entropy at most the Gaussian noise entropy plus $O(1)$ by the scale bounds and the maximum entropy inequality, while adding the shifts cannot decrease output differential entropy. This gives the first term after rescaling. In the next term of the chain rule, given the tail, the information about $J$ in coordinate $j$ is at least the displayed log ratio minus $O(1)$. The smoothed uniform progression has density at most $C/s_{u,j}$ by summing a Gaussian on a grid of spacing $|v_j|\le s_{t,j}$ and dividing by $\lfloor P\rfloor+1$. This proves (5) by the chain rule.

By (4) the log ratio in (5) differs from $ma_j$ by at most $mD/20$. Thus (3), (5) and $b<D/10$ show the difference in (5) exceeds $F_t-F_u$ by at least $mD/2$ for large $m$. Consequently $J$ gives at least $mD/2$ bits through the fine observation, since the coarse entropy cannot decrease.

If the claimed fair-shift information tends to zero along examples for this fixed $m$, Pinsker's inequality makes the two translated output laws arbitrarily close in total variation at $s_q$, hence also at $s_t$. Telescoping translations makes all the boundedly many laws for $J$ arbitrarily close. Their mutual information then tends to zero. Indeed couple each conditional output to the same reference law with small mismatch probability, and bound information by the binary mismatch entropy plus mismatch probability times $\log |\operatorname{supp}J|$. This contradiction proves the claim.

## 6. Bernoulli content for a varying grid

For a finitely supported probability law $\nu$ write $P_l(\nu)$ for the maximum mass decomposable into fair pairs $x,y$ satisfying
$$
 \|(x-y)/s_{l-1}\|_\infty<1\le\|(x-y)/s_l\|_\infty,
$$
allowing a nonnegative remainder. The scales here belong to a fixed environment. For any integer $r\ge1$ and positive integer $k$, with $E=\operatorname{supp}\nu$ and $kE$ its $k$-fold sumset,
$$
 k\big(H(\nu)-H(\lfloor X_\nu/s_r\rfloor)\big)-\log |kE|
 \le C k^3 \sum_{l\ge r}P_l(\nu),
 \tag{6}
$$
where $X_\nu\sim\nu$ and $C$ depends only on the scale bounds and dimension. Here are details adapting the argument of [Rapaport, Section 4](https://arxiv.org/abs/2612.02048).

Begin with the grid at $r$. Recursively subdivide each occupied rectangle at level $l$ using a grid of widths $s_{l+1}$ centered on its conditional mean (the mean sits at a cell center), intersected with that rectangle. There are boundedly many children. In units of $s_l$ each side is at most one and any point outside the child of the mean has distance at least $\rho=2^{-A}/2$ from it in sup norm.

Take $k$ independent samples. Condition on their parent cells, subtract each conditional mean and normalize by $s_l$. Write $a_i'$ for the probability sample $i$ has normalized distance at least $\rho/(4k)$. The event of two or more such samples has probability at most $(\sum a_i')^2$ by independence, and its indicator entropy is at most $C\sum a_i'$ by the binary entropy bound $H_2(x)\le C\sqrt x$. Outside this event, if the normalized sum has norm at most $\rho/2$, every sample lies in its mean child. A larger sum occurs with probability at most $\sum a_i'$. Thus the conditional entropy of all child indices given the sum is at most $Ck\sum a_i'$ by revealing the exceptional indicator and using the bounded child count.

By Markov and Jensen, after averaging the parent choices this is at most $Ck^3$ times the expected normalized distance between a sample and an independent redraw within its own parent. That pair law is symmetric with marginals $\nu$. Its mass at first crossing $h\ge l$ is at most $P_h(\nu)$ by symmetry, and the normalized distance there is at most $2^A 2^{-a(h-l)}$. All nonidentical pairs cross, and none crosses before $l$ by the parent widths. Sum geometrically over $l$, applying the entropy chain rule conditional on the sum until all samples are resolved. The starting indices cost at most $kH(\lfloor X_\nu/s_r\rfloor)$, and the sum costs at most $\log|kE|$. This proves (6).

For the fixed environment let $\theta_n$ be the law of the partial translation through $n$ blocks. Taking expectation over the environment,
$$
 \mathbb E H(\theta_n)\ge n B h([p])-nb\ge n(Bc([p])-b).
$$
Indeed the first $n$ triples determine the conditional translation law even given the entire environment. Conditioning on them costs at most $nb$ bits, and the full product map is determined by the matrices and partial translation. Further,
$$
 \mathbb E H(\lfloor X_{\theta_n}/s_r\rfloor)
 \le\mathbb E F_r+O(1)\le r\bar g+O(1)
$$
by the independent tail and (1). Fix $\gamma>1$ with $\gamma\bar g<Bc([p])-b$ and put $r_n=\lceil\gamma n\rceil$. The sumset satisfies $\log |k\operatorname{supp}\theta_n|\le nQ\log(k+1)$, where $Q$ bounds the number of possible translations at each block, by counting multiplicities at each position. Choose $k$ sufficiently large in (6). For all large $n$ there is a deterministic finite $b_n\ge r_n$ such that
$$
 \mathbb E\sum_{l=r_n}^{b_n}P_l(\theta_n)\ge \xi n
 \tag{7}
$$
for a fixed $\xi>0$, by monotone convergence.

## 7. Avoiding selection bias

We show at least half the bound in (7) survives when requiring that $l-n$ be good for $T^n\omega$. The obstacle is that the pairs maximizing $P_l$ depend on the same future matrices that determine goodness.

For a one-dimensional finite law $\sigma$ let $W_r(\sigma)$ denote the analogous maximum fair-pair mass with distances between $2^{-r}$ and $2^{A+1-r}$ inclusive, for integer $r$. Then
$$
 \sum_{r\in\mathbb Z}W_r(\sigma)\le C H(\sigma).
 \tag{8}
$$
Indeed use a randomly translated nested dyadic grid. Each such pair is certainly separated at width $2^{-r-1}$ and has probability at least $1/2$ of sharing the cell at width $2^{\lceil A\rceil+3-r}$. By concavity of conditional entropy the expected fine-grid entropy given the coarse grid is at least $W_r/2$. Sum over any finite interval of indices using a common translation uniform over one period of the coarsest grid. The increments telescope with bounded multiplicity, proving (8).

For any pair at level $l$ some coordinate $j$ has distance between $s_{l,j}$ and $2^A s_{l,j}$. Hence
$$
 P_l(\theta_n)\le \sum_j W_{\lceil C_{l,j}\rceil}(\pi_j\theta_n).
$$
Given the first $n$ triples, these one-dimensional laws are fixed. For a specified $j,r$ the possible suffix times $l-n$ with $l>n$ and $\lceil C_{l,j}\rceil=r$ are within a bounded number of steps **before or at** the first crossing of $r-C_{n,j}$ by the suffix walk. If such $l\ge r_n$ exists this level is positive and the relevant times exceed $(L+1)m$ for large $n$. By Section 4 and the shifted version in Section 5 the expected number of these $l$ failing goodness is $o_m(1)$ uniformly in the level and prefix. Here the conditional suffix law is dominated by $1/\min_z\pi(z)$ times the stationary law as in Section 4, and the level is fixed once the prefix and $r$ are given. Summing first over $r$ via (8) bounds the discarded expectation by $o_m(1)\,n$, since every projected entropy is at most $n\log Q$. We now fix $m$ sufficiently large to retain $\xi n/2$, and fix the resulting $\epsilon$ from Section 5. In particular the exceptional probability was chosen independently of the possibly tiny entropy increment.

## 8. Disjoint intervals of entropy decrease

Fix an integer $M$ large enough that a fair shift of normalized norm at most $2^A 2^{-aM}$ through unit Gaussian noise carries at most $\epsilon/2$ bits, by the Gaussian entropy bound. For $l\ge M$ let
$$
 G_l(i)=F_{s_l}(R_i Y_{T^i\omega})-
 F_{s_{l-M}}(R_i Y_{T^i\omega}).
$$
It lies in $[0,pAM]$ and decreases weakly with $i$. Indeed
$R_iY_{T^i\omega}$ is the sum of an independent translation with law $R_i\theta_n(T^i\omega)$ (pushforward notation) and $R_{i+n}Y_{T^{i+n}\omega}$. The decrease from $i$ to $i+n$ equals the fine minus coarse information on that translation in the noisy sum. This is nonnegative by degradation. Decomposing the translation law into fair pairs and a remainder gives a lower bound by the weighted decreases for the pairs. This follows by revealing the mixture label first in the information chain rule, since the label's own fine minus coarse information is nonnegative.

Set $h=l-i$. For the pairs counted by $P_h(\theta_n(T^i\omega))$, using the scales of $T^i\omega$, their image displacements have normalized norm between one and $2^A$ at $s_l$. Upon dividing by the signed $R_{i+n}$ these are exactly the relative scale bounds of Section 5 at time $h-n$ in $T^{i+n}\omega$. Thus
$$
 G_l(i)-G_l(i+n)\ge (\epsilon/2)
 P_h(\theta_n(T^i\omega))\,1_{\{h-n\text{ good in }T^{i+n}\omega\}}
 \quad(r_n\le h\le b_n).
 \tag{9}
$$
The coarse contribution is at most $\epsilon/2$ even after adding the independent tail, by degradation.

Take arbitrarily many lengths $n_1<\cdots<n_q$ with $r_{n_1}\ge M$ and $r_{n_j}-n_j>b_{n_k}$ for $k<j$. Let $U>2\max b_{n_j}$ be an integer. For each $M\le l\le U$ use (9) for each $n=n_j$ and each multiple $i$ of $n$ in $[0,U/2]$ satisfying $r_n\le l-i\le b_n$. The intervals $[i,i+n)$ are disjoint. For equal lengths this is by spacing. For two different lengths the shorter one starts after the longer ends by the chosen gap. Hence the total decreases for each $l$ are at most $pAM$. Summing over $l$ and taking expectations counts every $h\in[r_n,b_n]$ once for each such multiple $i$, since $l=i+h$ is in range. Stationarity and Section 7 give
$$
 UpAM\ge(\epsilon/2)\sum_j\frac{U}{2n_j}\frac{\xi n_j}{2}.
$$
This is impossible for large $q$, proving saturation.

## 9. From saturation to every cut

The function $h$ is submodular by taking limits of normalized joint entropies. Thus
$$
 D(S)=\max_{T\subseteq S}(c(T)-h(T))=c(S)-e(S)
$$
is increasing and supermodular, by applying supermodularity of $c-h$ to maximizing subsets and using their union and intersection. Set $r_j=D([j])-D([j-1])$. Then $r_j\ge0$, $\sum_{j\in S}r_j\ge D(S)$ by comparing marginal increases along the restricted order, and $\sum_j r_j=D([p])$.

Take blocks of length $u$ coprime to the period and large enough that every absolute block ratio is less than $1/2$. Let $b_u=O(\log(u+1))$ be the entropy of its matrix. In each coordinate $j$ add to the block translation independent binary digits with total entropy $ur_j+b_u$, using as many as needed and varying their probabilities. Use independent copies across blocks. Multiply each digit by a separate real coefficient, these coefficients and $1$ linearly independent over the countable field generated by all old translations and ratios.

Given the sequence of $n$ block matrices, from the new projected map on $S$ one recovers the old projected map and every added digit in $S$. Equality separates coefficients, and for each binary stream the first unequal digit strictly dominates later differences even with signs. Conditioning on the matrix sequence costs at most $nb_u$ bits of old map entropy. Therefore the new walk entropy on each nonempty $S$ is at least
$$
 uh(S)-b_u+\sum_{j\in S}(ur_j+b_u)\ge uc(S).
$$
The admissible $u$-words form a stationary irreducible Markov chain by the argument in Section 3. Augmenting them by independent digit arrays preserves irreducibility on the support, since every positive-length path can end with any supported array. The new system has exponents $u\chi_j$, still distinct. Saturation gives full information rate $uc([p])$.

The new point is the sum of the original point and the supplementary series driven by the same matrices. At resolution $v_{nu}$ the supplementary series has grid entropy at most
$$
 nb_u+n\sum_j(ur_j+b_u)+O_u(1+\sqrt n)
$$
by revealing the first $n$ matrices and added digits and using the tail estimate of Section 2. Grid entropy of a sum is at most the sum of the grid entropies plus $p$ bits for carries, even with dependence. Divide by $nu$ and let $n\to\infty$. We obtain
$$
 c([p])\le f([p])+D([p])+(p+1)b_u/u.
$$
Letting $u\to\infty$ gives $f([p])\ge e([p])$. Applying the argument to each coordinate subsystem proves the theorem.

The formula assumes distinct **mean** exponents, permits any ordering at individual steps, and uses no rate of separation. It does not by itself give an algorithm for computing the walk entropies.
