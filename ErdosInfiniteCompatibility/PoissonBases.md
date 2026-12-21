# Simultaneous copies at infinitely many Poisson bases and the role of large gaps

Let $a_1>a_2>\cdots>0$ with $a_{j+1}\le q a_j$ for a constant $q<1$. At base $i$ fix a velocity $b_i>0$ and a finite positive measure $\lambda_i$ on $(0,\infty)$. Independently at each base take the complement $F_i$ of the open intervals $(z,z+\ell)$ from a Poisson process of intensity
$$
                         dz\,\lambda_i(d\ell)/\ell
$$
conditioned to retain zero. The conditioning has probability $\exp(-\lambda_i((0,\infty)))>0$ in each separate factor. Equivalently, on the positive half-line keep only starts $z\ge0$ with unchanged intensity.

Consider the set of common times
$$
             T=\{t>0:\ t b_i a_j\in F_i\text{ for all }i,j\}.
$$
Put
$$
                 W=\sum_i\int\min(1,b_i/\ell)\,\lambda_i(d\ell).
$$

**Theorem.** If $W<\infty$, almost surely $T\cap(0,\eta)$ has Hausdorff dimension one for every $\eta>0$. If in addition $a_{j+1}\ge\rho a_j$ for some $\rho>0$, then $W=\infty$ implies $T=\varnothing$ almost surely. Without this lower ratio bound there are examples with $W=\infty$ and dimension one arbitrarily near zero, even with a single common length measure and bounded velocities.

There is an exact integral test on each sufficiently narrow band without the lower ratio hypothesis. We derive it using [the one-base scale capacity calculation](ScaleCapacity.md). For the classical random interval background see [Hawkes](https://doi.org/10.1093/qmath/24.1.427). The new features here are the cumulative effect of intervals comparable to or larger than a displacement and the difference between ordinary geometric gaps and unbounded gaps across infinitely many bases.

## 1. A fixed band

Choose $\theta>1$ sufficiently close to one so $\theta q<1$ and $\theta-1<c/2$ for $c=(1-\theta q)/2$. Put $J=[1,\theta]$, $d=\theta-1$. At band $vJ$, $v>0$, define
$$
 r_{ij}=v b_i a_j,\qquad
 u_i(\ell)=\max_{j: \ell\ge c r_{ij}} r_{ij},\qquad
 R_v=\sum_i\int u_i(\ell)/\ell\,\lambda_i(d\ell).
$$
There is always a largest omitted displacement $u_i(\ell)$ since the sequence decreases to zero. For the smaller holes define
$$
 D_v(s)=\sum_{i,j}\int_{\ell<c r_{ij}}
                  (1-r_{ij}s/\ell)_+\,\lambda_i(d\ell),
 \qquad
 H_v=\frac1d\int_0^d e^{D_v(s)}\,ds.
$$
Then
$$
        \Pr(T\cap vJ\ne\varnothing)>0
           \quad\Longleftrightarrow\quad R_v<\infty\ \text{and}\ H_v<\infty .
           \tag{1}
$$

**Large holes.** At fixed $i,\ell$, the starts hitting the shell $r_{ij}J$ for $\ell<c r_{ij}$ lie in $(r_{ij}-\ell,\theta r_{ij})$ up to endpoints. These intervals of starts are mutually disjoint and disjoint from all starts hitting omitted shells, since consecutive shell gaps are at least $2c r_{ij}$. Starts hitting the omitted shells are contained in $[0,\theta u_i(\ell)]$. Moreover the starts in
$$
            (\max(0,\theta u_i(\ell)-\ell),u_i(\ell))
$$
cover the whole largest omitted shell, killing the entire band. Their length is $\min(u_i(\ell),\ell-d u_i(\ell))\ge c u_i(\ell)/2$ by the choice of $\theta$. Thus avoiding all omitted tests has a sufficient event of probability at least $e^{-\theta R_v}$ and a necessary event of probability at most $e^{-cR_v/2}$. Both are independent of the small-hole tests by disjointness of starts in the marked Poisson space.

**Small holes.** On dividing starts and lengths by $r_{ij}$ in each retained shell, the tests on $J$ become independent stationary interval coverings there, extended to all starts without changing the tests on $J$. Their superposition has the usual two-point survival kernel $L_v(s,t)=\exp(D_v(|s-t|))$. Let
$$
 \mathfrak C_v^{-1}=\inf_{\nu\in\mathcal P(J)}
              \iint L_v(s,t)\,d\nu(s)d\nu(t).
$$
By the capacity calculation for Poisson intervals the probability of a surviving point in $J$ lies between $\mathfrak C_v$ and $2\mathfrak C_v$. The countable superposition is justified by first restricting $i,j\le n$ and $\ell\ge1/n$. At this finite truncation the mean-normalized retained mass gives the lower estimate by its second moment, and the law of the first surviving point gives the upper estimate by fresh starts to its right, as proved in the linked calculation. The finite kernels are continuous and increase to $L_v$, so their minimum energies increase to the limiting minimum by weak compactness and comparison to each fixed truncation. The events decrease to the claimed survival event by nested compactness. In particular
$$
          e^{-\theta R_v}\mathfrak C_v
       \le \Pr(T\cap vJ\ne\varnothing)
       \le 2 e^{-c R_v/2}\mathfrak C_v .
$$

For the uniform probability the energy is at most $2H_v$. For any probability on $J$ and two independent draws $s,t$, the probability of $|s-t|<r$, $0<r\le d$, is at least $r/(3d)$ by splitting into at most $3d/r$ cells of diameter below $r$ and summing squared masses. Integrating the superlevel sets of the decreasing kernel as a function of distance gives energy at least $H_v/3$. This proves (1).

## 2. When the total loss is finite

Write
$$
        W_v=\sum_i\int\min(1,v b_i/\ell)\,\lambda_i(d\ell).
$$
Clearly $R_v\le C W_v$, since $u_i(\ell)\le\min(v b_i a_1,\ell/c)$. For fixed $\ell$ and $0<s\le d$, only terms with $\ell/c<r_{ij}<\ell/s$ can contribute to $D_v(s)$, at most $C_q(1+\log(1/s))$ terms. Their existence also requires $\ell<c v b_i a_1$. Consequently
$$
                D_v(s)\le C W_v(1+\log(1/s)).
                \tag{2}
$$
Constants can depend on $q,a_1,\theta$. If $W<\infty$ then $W_v\to0$ as $v\downarrow0$ by dominated convergence. Thus $R_v\to0$ and the energy of uniform probability in the kernel tends to one. For each $0<\alpha<1$ its energy with the additional factor $|s-t|^{-\alpha}$ is finite for sufficiently small $v$.

Under these estimates the probability that the surviving set in $vJ$ has dimension at least $\alpha$ tends to one. For the finite small-hole truncations, multiply uniform measure on $J$ by the indicator of retention divided by its one-point probability. Integrals against continuous functions form martingales with bounded second moments by the kernel bound. On a countable dense set of test functions including the constant, convergence gives almost sure weak convergence to a finite measure with expected mass one and second moment of its mass bounded by the limiting uniform energy. The limit is supported on the retained set by closedness at each fixed truncation. Its $\alpha$-energy is finite almost surely by lower semicontinuity and the uniform bound with the additional factor. Thus positive mass gives dimension at least $\alpha$ by the energy criterion, and positive mass has probability at least the reciprocal of the limiting uniform energy. Multiply by $e^{-\theta R_v}$ to include the omitted tests. The bound tends to one. Along any fixed sequence $v_n\downarrow0$ the dimension event therefore happens infinitely often almost surely. Take a countable sequence $\alpha\uparrow1$.

The same argument applies along a subsequence whenever $R_{v_n}\to0$, $D_{v_n}(s)\to0$ for $s>0$ and for each $\delta>0$ one has $D_{v_n}(s)\le C_\delta+\delta\log(1/s)$ for $0<s\le d$ and all sufficiently late indices.

## 3. Bounded and unbounded ratios

If $a_{j+1}\ge\rho a_j$, the largest omitted displacement is either $v b_i a_1$ or greater than $\rho\ell/c$, by its predecessor. Hence $R_v\ge c' W_v$ for some $c'>0$. Divergence of $W$ gives divergence for every $v>0$. Apply (1) on the countable covering by $v=\theta^k$, $k\in\mathbb Z$.

**A large-gap example.** Take $a_j=\exp(-16^j)$, $q=1/4$, $\theta=9/8$, $N_k=2^{k^2}$ for $k\ge1$. Use $N_k$ bases of velocity $B_k$ in group $k$, with the same length measure in every group,
$$
          \lambda=\sum_{k\ge1}N_k^{-1}\delta_{\ell_k},
          \qquad \ell_k=B_k\exp(-8\cdot16^k).
$$
Choose $0<B_k<2^{-k}$ successively so that
$$
              N_k B_k\sum_{l<k}1/(N_l\ell_l)<2^{-k}.
$$
The terms with group and atom indices equal have total weight one per group in $W$, so $W=\infty$. All other terms in $W$ have finite sum. For earlier atoms this follows by the choice of velocities and for later ones by $\sum_k\sum_{l>k}N_k/N_l<\infty$. Thus the unmatched contributions to $R_v,D_v$ obey Section 2.

For the matched terms take $v_m=\exp(-10\cdot16^m)$. At group $k$ the ratio of the displacement to hole length is
$$
             r_{ij}/\ell_k=\exp(8\cdot16^k-10\cdot16^m-16^j).
$$
For $k\le m$ every displacement is omitted with ratio at most $\exp(-2\cdot16^m)$. For $k>m$ the terms with $j>k$ are omitted with ratio at most $\exp(-8\cdot16^k)$, and those with $j\le k$ are retained with ratio above $\exp(6\cdot16^k)$. Hence the matched part of $R_{v_m}$ tends to zero, and its contribution to $D_{v_m}(s)$ is at most
$$
                    \sum_{\substack{k>m\\6\cdot16^k<\log(1/s)}} k .
$$
This tends to zero for each $s>0$ and is uniformly $o(\log(1/s))$ near zero, being bounded by a constant times $(1+\log(1+\log(1/s)))^2$. The last criterion of Section 2 proves the claim. The gaps permit entire groups of holes to fall between successive displacements, so testing all displacements differs from testing the full range of velocities.

## 4. One stationary host

When all $\lambda_i=\lambda$ are supported in $(0,L]$ and the velocities are bounded by $B$, the same conclusions hold on a single unconditioned stationary Poisson host $F$ at a fixed grid of bases $x_i=iD$, $D>L+\theta B a_1$. Keep only the bases belonging to $F$ and require $x_i+t b_i a_j\in F$ there for all $j$.

For $v\le1$ all starts relevant to a base and its tested positions on $vJ$ lie in $(x_i-L,x_i+\theta B a_1)$, disjoint between bases. The retention indicators are independent Bernoulli variables of common parameter $p=\exp(-\lambda((0,\infty)))$. Given the indicators the retained windows have the independent conditioned laws above. If $W$ converges it still converges on this subset. In the large-gap example, passing to a subset only decreases both exponents, so the dimension conclusion persists.

For divergence with bounded ratios, consider any fixed band $vJ$, now allowing $v>1$. Split the grid into finitely many residue classes so that within each class the relevant windows are disjoint for this band. At least one class has divergent sum of the weights $w_i=\int\min(1,b_i/\ell)\lambda(d\ell)$. These weights are bounded. Independent Bernoulli retention in this class preserves divergence almost surely, since
$$
       \mathbb E\exp\left(-\sum_i w_i1_{\{x_i\in F\}}\right)
         =\prod_i(1-p+p e^{-w_i})=0
$$
with both sides restricted to the class. Condition only on that class's indicators. Section 3 excludes the band almost surely using the retained members of this class alone. Take the countable cover by bands. This completes the proof. $\square$

These results concern common scales for prescribed probes at an infinite family of random retained bases. The impossibility result for a common time does not give a positive-measure set excluding every individual copy.
