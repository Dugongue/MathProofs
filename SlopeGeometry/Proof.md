# Infinite adaptive sections of sets of slopes

A single real parameter can solve countably many simultaneous section constraints, even on certain compact sets of Hausdorff dimension zero. The constraints involve null sets on the circle, singular distributions of directions and nonlinear changes of coordinates. The sets imposed at each step can depend on the unknown parameter and on the previous observations. The conclusion holds almost surely for all sufficiently late constraints together.

This gives a sufficient condition for removing all affine copies of a given infinite pattern. The condition can use the actual centres of copies. We do not establish it for every pattern.

For background see [Mattila on projections and sections](https://arxiv.org/abs/2310.07538) and [Kulkarni and Mora Cuéllar on the similarity problem](https://arxiv.org/abs/2611.15734). Our proof controls the evolution of a measure on slopes as the observations arrive. Its squared masses at a discrete sequence of scales satisfy a triangular inequality. This avoids losses depending on the ratios of successive scales.

## 1. The infinite intersection theorem

Let $r_n$ be strictly decreasing dyadic lengths with $r_1\le 1/2$. Write $\mathcal D_n$ for the half-open dyadic intervals of length $r_n$. Define
$$
 Q_n(\eta)=\sum_{I\in\mathcal D_n}\eta(I)^2,\qquad
 Q_0(\eta)=\|\eta\|^2
$$
for finite positive measures on the line, using total mass $\|\eta\|$. On the line or circle $\mathbb T=\mathbb R/\mathbb Z$, denote the largest mass of a closed interval or arc of length $r$ by $M_\eta(r)$, taking a supremum. Use the gauge $h(r_n)=2^{-14n^2}$, linearly interpolated, with $h(0)=0$ and constant above $r_1$.

Let $S$ be a compact real set carrying a probability $\sigma$ with
$$
 Q_n(\sigma)\le C 2^{-20n^2}. \tag{1}
$$
At step $i\ge1$, using the earlier history $(c_j,x_j)_{j<i}$, choose

* a probability $\nu_i$ on $[1,2]$ and, for every $s\in S$, a probability $\mu_{i,s}$ on the circle, with
$$
 M_{\nu_i}(r_n)+M_{\mu_{i,s}}(r_n)\le B 2^n r_n\quad(n\ge1),
 \tag{2}
$$
* a real number $L_i\ge 1/r_i$ and a real function $f_i(c,s)$ for $c\in(0,3)$, three times continuously differentiable in $c$, with
$$
 |\partial_c^j f_i|\le B,\qquad
 |\partial_c^j(f_i(c,s)-f_i(c,t))|\le B|s-t|\quad (1\le j\le3),
$$
$$
 |\partial_c(f_i(c,s)-f_i(c,t))|\ge b|s-t|. \tag{3}
$$

All choices are Borel in their arguments, including the history, with fixed $B<\infty$ and $b>0$. Draw $c_i$ from $\nu_i$ and $x_i$ independently from normalized length on the circle, conditionally on the history. Call this observation law $\mathbb P$. Write $P_{i,s}=\operatorname{supp}\mu_{i,s}$.

**Theorem 1.** For each such strategy, almost surely, for all sufficiently large $J$, the set
$$
 \{s\in S\mid x_i-L_i f_i(c_i,s)\in P_{i,s}\pmod 1
                    \text{ for every }i\ge J\}
 \tag{4}
$$
is not sigma-finite for $\mathcal H^h$. In particular the same slope works for the entire tail. The threshold $J$ may depend on the observations.

**Example.** Take $r_n=2^{-21n^4}$. In binary expansions allow $20(2n-1)$ free positions in the $n$th block of digits, ending at digit $21n^4$, and set the rest to zero. The compact range $S$ has dimension zero by the covers of size $2^{20n^2}$ at length $r_n$. Independent fair bits at the free positions give (1). For both laws in (2), instead fix just the final digit of every block to zero, give the others independent fair values and translate the direction law by one. The measures are singular because infinitely many digits are fixed, and each dyadic cell has mass at most $2^n r_n$, with no atoms at endpoints. This gives (2) since an arc of that length meets at most three cell closures. The circle law may also be translated by any Borel function of the history and $s$. Examples of (3) on $S\subset[0,1]$ are $cs$ and $cs+c^2s^2$.

## 2. One observation

Suppress the history and the index on $L,f,\nu,\mu_s$. From a finite measure $\eta$ on $S$ form a joint measure on $(s,c,x)$ by taking
$$
 d\eta(s)\,d\nu(c)\,d\mu_s(p),\qquad x=p+Lf(c,s)\pmod 1 .
$$
We disintegrate it over $d\nu(c)\,dx$ using **unnormalized** measures $\eta'_{c,x}$ on $S$. The total mass of such a measure is the density of the observation marginal. We prove existence whenever the right hand side below is finite for $n=0$, and the estimate
$$
 \int Q_n(\eta'_{c,x})\,d\nu(c)\,dx
 \le Q_n(\eta)+A\sum_{m\ge i}4^m Q_{\max(n,m)}(\eta)
 \quad(n\ge0). \tag{5}
$$
Constants depend only on the uniform bounds in (2) and (3).

For $I\in\mathcal D_n$, using the single cell $S$ at $n=0$, consider
$$
 G_I(c,k)=\int_I e^{-2\pi i kLf(c,s)}
                 \widehat\mu_s(k)\,d\eta(s),\qquad
 \widehat\mu_s(k)=\int e^{-2\pi i kp}\,d\mu_s(p).
$$
These are Fourier coefficients of the projected circle measure for a fixed $c$. The terms $k=0$ contribute exactly $Q_n(\eta)$ after squaring and summing. Group the other integers in ranges
$$
 \mathcal K_m=\{k:1/r_m\le L|k|<1/r_{m+1}\},\qquad m\ge i.
$$
Fix one range and put $T=1/r_{m+1}$. For a $C^1$ function $G$ on $(0,3)$ we have
$$
 \int |G|^2\,d\nu\lesssim
 2^{m+1}\int\chi(c)(|G|^2+T^{-2}|G'|^2)\,dc ,
 \tag{6}
$$
where $\chi$ is nonnegative, smooth, compactly supported there and equal to one on $[1/2,5/2]$. Indeed on an interval of length $1/T$ the supremum of $|G|^2$ is at most twice its average plus twice the average of $T^{-2}|G'|^2$ by the fundamental theorem of calculus and Cauchy–Schwarz. Use (2) and sum over grid cells meeting $[1,2]$.

Apply (6) to $G_I(c,k)$. On expanding the two squares in the smooth integral, the kernel in $s,t$, after factoring out the two Fourier coefficients of the circle laws, is bounded by
$$
 C_1(1+L|k||s-t|)^{-2}
 \le C_1(1+|s-t|/r_m)^{-2}.
$$
In fact the amplitude is $\chi$ times either one or
$(2\pi kL/T)^2\partial_c f(c,s)\partial_c f(c,t)$,
with two bounded derivatives. For $s\ne t$ the phase difference divided by $|s-t|$ before multiplication by $2\pi kL$ has first derivative bounded away from zero and three bounded derivatives. Two integrations by parts, each transferring the derivative from the exponential to the amplitude divided by the phase derivative, give the bound together with the absolute estimate.

For the coefficients themselves,
$$
 \sum_{|k|\le T}|\widehat\mu_s(k)|^2
 \lesssim T M_{\mu_s}(1/T)\lesssim 2^{m+1}.
 \tag{7}
$$
Indeed the Fejér kernel of order $2T$ has coefficients $(1-|k|/(2T))_+$ at least $1/2$ in this range. Its value at $u$ is at most a constant times $T(1+T\operatorname{dist}(u,\mathbb Z))^{-2}$ by the geometric sum formula. Integrate it at $p-q$ against two copies of the law, summing arcs of length $1/T$.

Since $L\ge1$, Cauchy–Schwarz and (7) control the sum of the absolute coefficient products over the whole range by $O(2^{m+1})$. The contribution to the left hand side of (5) from $\mathcal K_m$ is therefore bounded by
$$
 A_1 4^m\sum_I\iint_{I\times I}
       (1+|s-t|/r_m)^{-2}\,d\eta(s)\,d\eta(t).
$$
For $n\ge m$ the sum of integrals is at most $Q_n$. For $n<m$ drop the same-cell restriction and group by pairs of $r_m$-cells at index difference $j$. Their mass products sum to at most $Q_m$ for each $j$ by Cauchy–Schwarz and the kernel is $O((1+|j|)^{-2})$. This proves the required coefficient estimate, regardless of the gap between $r_m$ and $r_{m+1}$.

For $n=0$ square summability gives an $L^2(d\nu\,dx)$ density of the projected observation measure by Fourier series and uniqueness of measures on the circle. The restricted projections for each $I$ are dominated by this projection. Ordinary disintegration of the joint finite measure, multiplied by the marginal density, thus gives $\eta'_{c,x}$, and Parseval gives (5). All spaces are standard Borel. With random histories one can disintegrate jointly over history and observation, since the calculation applies at almost every history and the projected marginal is then absolutely continuous relative to the reference transition. Countably many interval masses identify the resulting kernel up to null sets.

## 3. Iteration and the infinite tail

Fix $J$. On a second probability space choose $s$ with law $\sigma$, run the observations before $J$ independently of $s$ according to $\mathbb P$, then at each $i\ge J$ use the same rules except that $x_i$ is drawn as $p+L_i f_i(c_i,s)$ with $p$ of law $\mu_{i,s}$ independently of $c_i$ given $s$ and the past. This specifies a joint probability on slopes and infinite histories by successive probability kernels.

Relative to the reference law of the first $i$ observations, let $\eta_i$ be the unnormalized conditional measure on slopes under the second law, starting with $\eta_{J-1}=\sigma$. Put $e_{i,n}=\mathbb E_{\mathbb P} Q_n(\eta_i)$. By (5),
$$
 e_{i,n}\le e_{i-1,n}+A\sum_{m\ge i}4^m e_{i-1,\max(n,m)}.
 \tag{8}
$$
We verify finiteness inductively so each disintegration is justified. For some $D\ge1$ independent of $J$ and $C\ge1$ from (1),
$$
 e_{i,n}\le C D^{i-J+1}2^{-20n^2+2in}
 \qquad(n\ge i,\ n\ge1).
 \tag{9}
$$
This holds at $J-1$. To check a step for $n\ge i$, terms $i\le m\le n$ use the previous bound at $n$ and $\sum_{m\le n}4^m\le 2\cdot4^n$ for positive indices. The remaining sum uses
$$
 \sum_{m>n}2^{-20m^2+2im}\le 2^{-20n^2+2in}
$$
by a geometric series. This proves (9) with $D=1+3A$. For $0\le n<i$ the added term in (8) is at most
$$
 2AC D^{i-J}2^{-18i^2},
$$
by the same series starting at $m=i$. These estimates on the previous measures show the right hand side of (5) is integrable at every step.

Consequently, with constants independent of $J$,
$$
 \sup_{i\ge J-1}e_{i,0}\le1+C_2 2^{-17J^2},\qquad
 \sup_{i\ge J-1}e_{i,n}\le C_3 2^{-17n^2}\quad(n\ge1).
 \tag{10}
$$
Indeed for $i\le n$ use (9), and for later steps sum the increments. The factor $D^i$ is absorbed by a constant times $2^{i^2}$.

The masses $\eta_i(S)$ are a mean-one martingale under $\mathbb P$, by consistency of finite marginals. They converge in $L^2$ to a density $Z_J$ of the entire second observation law relative to $\mathbb P$, as is seen by testing finite histories. Thus
$$
 \mathbb P(Z_J=0)\le\mathbb E_{\mathbb P}(Z_J-1)^2\le C_2 2^{-17J^2}.
$$
Disintegrate the second law over the full history and multiply by $Z_J$ to obtain $\eta_\infty$. For each dyadic interval $I$ its mass has conditional expectation $\eta_i(I)$ given the first $i$ observations. Hence by martingale convergence and Fatou, (10) holds also for the limit measure. It gives full mass to (4) almost surely because the second joint law satisfies every constraint from $J$ onward. The support-membership conditions are Borel by testing positive mass in each open ball of radius $1/k$.

The expected $\eta_\infty$-mass of the union of $r_n$-cells with mass exceeding $2^{-16n^2}$ is at most $2^{16n^2}\mathbb E Q_n(\eta_\infty)\le C_3 2^{-n^2}$. Thus almost surely the subsets on which all cells containing the point from level $N$ on have mass at most $2^{-16n^2}$ exhaust the measure as $N\to\infty$. Whenever $Z_J>0$, restrict to such a subset of positive mass within (4). An interval of length in $(r_{n+1},r_n]$ for $n\ge N$ has restricted mass at most $3\cdot2^{-16n^2}$, which is $o(h(r_{n+1}))$. Singletons have zero mass. By covering, every set of finite $\mathcal H^h$ measure has zero restricted outer mass. This proves non-sigma-finiteness, and summability of the failure probabilities over $J$ proves Theorem 1. $\square$

## 4. Removing affine copies

Let $E$ be compact of positive length and let $A$ be a bounded infinite real pattern. Translate $A$ to contain zero and fix distinct $a_i\in A$ starting with $a_1=0$. Choose the lengths as above, satisfying
$$
 r_n\le 2^{-n}\min(1,d_n),\qquad
 d_n=\min_{1\le j<k\le(n+1)^4}|a_j-a_k|.
$$
For positive integers $q$ put
$$
 S_q=\{s:1/q\le |s|\le q,\ y+sA\subset E\text{ for some }y\in E\}.
$$
These sets are compact by projection of a closed subset of a compact rectangle.

**Theorem 2.** For each nonempty $S_q$ suppose there is a strategy as in Section 1 with $S=S_q$, using (2) and (3) but without assuming (1). Suppose on a measurable event of positive reference probability the set of slopes in $S_q$ meeting all sufficiently late constraints is sigma-finite for $\mathcal H^h$. Then for every $\epsilon>0$ there is a compact subset of $E$ of length greater than $|E|-\epsilon$ avoiding all translates of every nonzero dilate of $A$.

For example, let $y(s)$ be the least allowed centre, a Borel function since the sublevel sets are compact projections. For a fixed compact circle set $P$ supporting a probability as in (2), take the translated law by $L_i y(s)$ and take $f_i(c,s)=cs$. The test can then ask about the actual affine maps through
$$
 x_i-L_i(y(s)+c_i s)\in P\pmod 1
$$
simultaneously for all late $i$. The laws of the evaluation points $c_i$ may themselves change with the previous answers.

**Proof.** Theorem 1 rules out (1) with any constant on $S_q$, since (4) is a subset of the eventual solution set. We detail the deletion argument, which uses the finite cut method of *Removing all affine copies by slicing the set of slopes* with stronger decay in (1).

For every $N$, cover $S_q$ by finitely many closed dyadic intervals at lengths $r_n$ with $n\ge N$ and total cost below one, at price $2^{-20n^2}$ per interval. Indeed, use the tree of closed cells meeting $S_q$, with the usual dyadic parent relation between successive selected levels. If no such cover exists, every finite truncation from level $N$ can transmit one unit of flow from a common root to the last level with cell capacities equal to the prices. At a leaf take the capacity, then recursively at each cell take the minimum of capacity and sum of child values. This gives both the maximal flow and the cheapest cut below or at that cell, and every cut from the root covers $S_q$. Take a diagonal limit of unit flows. The resulting probability on paths, splitting in proportion to the flows, gives a probability on $S_q$ by nested closed intervals and compactness. Every interval of length $r_n$ meets at most three level closures, so for $n\ge N$ its mass is at most $3\cdot2^{-20n^2}$. This gives (1), adjusting the constant for the finitely many earlier levels, a contradiction.

At each level used, mark the half-open grid cells of mesh $r_n$ independently with probability $n^{-3/2}$ in a fixed bounded region containing all candidate points $y+sA$ for $y\in E$ and $|s|\le q$. Remove open concentric enlargements by the factor $4+4\sup_{a\in A}|a|$. The expected cost is $O_{A,E,q}(\sum_{n\ge N}n^{-3/2})$.

For fixed $y$ and one cover interval meeting $S_q$ at level $n$, choose a representative slope in the intersection. The first $(n+1)^4$ probe points at that slope have spacing at least $d_n/q>r_n$ for large $N$. Marking any of their cells eliminates the copy for the entire interval at this centre, by the enlargement margin. The probability of survival is bounded by $\exp(-n^{5/2})$. Delete also all centres admitting any remaining copy at slopes in $S_q$. They form a compact set by projection, and by integration their expected length is at most
$$
 |E|\sum_{n\ge N}2^{20n^2}\exp(-n^{5/2}).
$$
Both costs tend to zero. Since zero belongs to $A$, deleting a centre eliminates the corresponding copy. Choose realizations within summable budgets over $q$ with sum strictly below $\epsilon$, then take a compact subset of the remainder by inner regularity. $\square$
