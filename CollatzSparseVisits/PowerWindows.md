# When do powers of different polynomials become distinguishable?

Take $T(x)=x/2$ for even $x$ and $T(x)=(3x+1)/2$ for odd $x$. A finite mark is a finite-valued real function $f$ with $f(Tx)=f(x)$ outside a finite set. For example, passage through 5 is a binary mark. Write $p=(p_a)$ for the natural frequencies of its colors and use $s\ge2$ colors of positive mass, dropping any null colors from the limiting law.

## Input and order of limits

We assume the polynomial sampling theorem of Plasma AI, [*Limit laws, the backward tree and orbit constraints for the Collatz map*, “Joint laws at polynomial samples”](https://github.com/plasma-ai/collatz/blob/356812b5f350b4c518d42897b2b8d17495ff7754/paper/parts/p02_two_starts/polynomial_samples.tex). Its [introduction, Theorems B and D](https://github.com/plasma-ai/collatz/blob/356812b5f350b4c518d42897b2b8d17495ff7754/paper/parts/front_matter/introduction.tex), gives the density inputs, in particular $0<p_5<1$ for the event of visiting 5. All deductions here depend on those stated results.

In the one-variable version, fix finitely many polynomials with integer coefficients and positive leading terms. For a uniform base $n\le X$ let $X\to\infty$. Values at nonpositive inputs may be filled arbitrarily, as their probability tends to zero. The limiting marks can be sampled by running particles from zero until their respective degrees. On time interval $(j-1,j]$ group active polynomials by equality of their parts of degrees at least $j$, up to a factor in $\Gamma=2^{\mathbb Z}3^{\mathbb Z}$. Distinct groups use independent Brownian motions. Within a group motions coalesce on contact. Give each final block a fresh independent color of law $p$. This law also holds on any fixed arithmetic progression of bases. Different total degrees always give independent groups.

All window limits below take $X\to\infty$ **first**, with the entire finite window fixed. We make no estimate uniform in the base cutoff. In particular the limiting infinite process need not describe the powers of a single fixed integer.

## 1. A distance formula

Take $m$ fixed polynomials $P_i$ of degrees $d_i\ge1$ with positive leading coefficients $a_i$. Observe the array

$$
 f(P_i(n)^k),\qquad 1\le i\le m,\quad K\le k<K+L.
$$

For each pair put $\ell_{ij}=\operatorname{lcm}(d_i,d_j)$ and, writing $\ell=\ell_{ij}$, set

$$
 A_i=(P_i/a_i)^{\ell/d_i},\qquad A_j=(P_j/a_j)^{\ell/d_j}.
$$

Assume $A_i\ne A_j$ for every pair. Define the contact $c_{ij}$ to be $\ell-\deg(A_i-A_j)$ if $a_i^{\ell/d_i}/a_j^{\ell/d_j}\in\Gamma$, and zero otherwise. Put $\gamma_{ij}=2\sqrt{c_{ij}}/\pi$. Let $\mathcal P_{K,L}$ denote the limiting array law.

**Theorem 1.** Compare with another family of the same ordered degrees, satisfying the same hypotheses, with parameters $\eta_{ij}$ and law $\mathcal Q_{K,L}$. One may also take independent colors for $\mathcal Q$, with $\eta=0$. As $K\to\infty$ and $L/K\to\lambda<\infty$, put

$$
V=(s-1)\sum_{i<j}\frac{(\gamma_{ij}-\eta_{ij})^2}{\ell_{ij}}
\left[\log\!\left((1+\lambda)\frac{\min(d_i,d_j)}{\max(d_i,d_j)}\right)\right]_+ .
$$

Here $[x]_+=\max(x,0)$. With $\Phi$ the standard normal distribution function,

$$
\boxed{\displaystyle
d_{\rm TV}(\mathcal P_{K,L},\mathcal Q_{K,L})
\longrightarrow 2\Phi(\sqrt V/2)-1.}
$$

If $L/K\to\infty$ the distance tends to one whenever the parameters differ. Equal parameters give exactly equal limiting laws for every finite window.

For a binary mark on $n^k$ and $(n+h)^k$ with fixed nonzero $h$, the distance to independent colors tends to $2\Phi(\sqrt{\log(1+\lambda)}/\pi)-1$. Thus independence in total variation holds precisely for $L=o(K)$. For $n^k$ and $(n^2+1)^k$, the two degree ranges must overlap before a signal appears. The limiting distance is zero up to $\lambda=1$, and positive beyond it.

### Proof

Group the cells by total degree $t=kd_i$. Each such row contains at most one cell per index. If both $i,j$ occur then $\ell_{ij}$ divides $t$. Raising a positive rational to an integer power preserves membership and nonmembership in $\Gamma$ by prime factorization. For eligible leading terms, factoring the difference of powers of $A_i,A_j$ shows the degree after cancellation is $t-c_{ij}$, since the other factor has nonzero leading coefficient. The particles therefore share a group precisely in the final $c_{ij}$ units of time, with zero meaning never. This proves the assertion about equal parameters by the construction of the partition.

The two-particle marginal can be read by giving this pair priority when paths merge, as in the sampling theorem. Its merger probability is

$$
 r_{ij,t}=\frac2\pi\arcsin\sqrt{c_{ij}/t}
 =\frac{\gamma_{ij}}{\sqrt t}+O(t^{-3/2}).
$$

Indeed the absolute separation at grouping has law $\sqrt{2(t-c_{ij})}|Z_1|$. The maximum displacement toward contact in the remaining time has law $\sqrt{2c_{ij}}|Z_2|$ by reflection, with independent standard normals. Rotational symmetry gives the formula.

There is probability $O(t^{-1})$ of two or more mergers. To verify this, set $D=\max_{i<j}\ell_{ij}$ for $m\ge2$ and take $t>D$. Until $t-D$ the starting motions are independent. Generate free independent motions over the last $D$ time units and retain the higher priority path at every allowed contact. Two mergers require two distinct intersecting pairs of free paths. The two edges form a forest. Conditional on the last increments, let $R$ be the largest absolute displacement on any of these paths. Each edge requires an initial gap at most $2R$. Integrating from roots to children against independent normal densities costs at most $(4R/\sqrt{2\pi(t-D)})^2$. The second moment of $R$ is finite. Sum over the finitely many possibilities.

Relative to product colors on the row define

$$
 Z_{ij}(x)=\frac{{\bf1}_{x_i=x_j}}{p_{x_i}}-1.
$$

For one merged pair the likelihood is $1+Z_{ij}$. All partition likelihoods are bounded because $m$ is fixed and $\min p_a>0$. The multi-merger bound and the pair probabilities give, uniformly on the finite row space,

$$
 f_{\gamma,t}=1+t^{-1/2}\sum_{i<j\ {\rm present}}\gamma_{ij} Z_{ij}+O(t^{-1}).
$$

Under independent colors these scores are centered with variance $s-1$. Distinct scores are orthogonal, even with one index in common, by conditioning on its color.

Under the second law write $U_t=f_{\gamma,t}/f_{\eta,t}-1$. For large $t$ the denominator is uniformly bounded away from zero. Then $U_t$ is exactly centered, is $O(t^{-1/2})$, and

$$
\mathbb E_\eta U_t^2=\frac{s-1}{t}
 \sum_{i<j\ {\rm present}}(\gamma_{ij}-\eta_{ij})^2+O(t^{-3/2}).
$$

The contribution of a pair comes from multiples of $\ell_{ij}$ in

$$
[K\max(d_i,d_j),(K+L)\min(d_i,d_j)).
$$

The sum of their reciprocals tends to the positive part of the logarithm in the statement divided by $\ell_{ij}$. Thus the total variance tends to $V$. Different rows are independent. The bounded triangular array central limit theorem yields $\sum U_t\Rightarrow N(0,V)$, with convergence to zero in mean square when $V=0$. Moreover $\sum U_t^2$ converges to $V$ in probability since its variance is $O(\sum_{t\ge K}t^{-2})$. The cubic remainders have vanishing absolute sum. Hence the log likelihood ratio under the second law tends in distribution to $N(-V/2,V)$.

Total variation is the expectation of $(1-\exp(z))_+$ at this log likelihood. This function is bounded and continuous. Integrating on the negative half-line, completing the square in the exponential term, gives $2\Phi(\sqrt V/2)-1$. For diverging window ratios take subwindows of arbitrarily large fixed ratio and use monotonicity under projection. This proves the theorem. $\square$

## 2. Recovering the contact of a pair

In the limiting process on all positive exponents the rows of different total degrees are independent. For a fixed pair take the two colors at exponents $t/d_i,t/d_j$ for multiples $t$ of $\ell_{ij}$. Let $H_N$ be the sum of $1/t$ over these multiples up to $N$. Then almost surely

$$
\frac{\sum_{t\le N,\ \ell_{ij}\mid t}t^{-1/2} Z_{ij,t}}{(s-1)H_N}
\longrightarrow\gamma_{ij}.
$$

Indeed $\mathbb E Z_{ij,t}=(s-1)r_{ij,t}$ by the two-particle marginal. The difference between the expected numerator and $(s-1)H_N\gamma_{ij}$ stays bounded. The series of centered summands divided individually by $H_t$ converges almost surely by independence and the summable variance bound $C\sum 1/(tH_t^2)$ on these multiples. Kronecker's lemma gives the result. Distinct contact matrices therefore give mutually singular laws on the infinite arrays. For actual bases, rounding to the nearest possible value yields successful recovery with probability tending to one in the stated iterated limit.

## 3. Finite patterns at a density-one set of bases

Take distinct fixed shifts $h_i$ and a prescribed rectangle of colors on $(n+h_i)^{k+j}$ for $0\le j<b$. For every lower bound $k_0$, the set of positive bases realizing the rectangle for some $k\ge k_0$ has natural density one.

Indeed in the limiting process a block of $b$ consecutive rows has success probability tending to the product of the prescribed color masses as its starting exponent grows. This is positive, and disjoint blocks are independent. The upper density of bases missing every block is bounded by the limiting probability of missing any finite initial collection of disjoint blocks. That bound tends to zero.

In particular, if a counterexample exists, failure to reach 1 and success both have positive density by the invariant-set result of Plasma AI. Any fixed finite pattern of these two outcomes can then be required simultaneously for powers of translated bases. The density-one assertion quantifies over one fixed rectangle and lower bound at a time. It does not exchange natural density with countable intersection.

## 4. An infinite product and the exact overlap of two laws

For $k\ge2$ let $P_k$ be the limiting joint color law of $n^k,(n+1)^k$, and put $Q=p\otimes p$. Define the affinity and its product by

$$
a_k=\sum_{x}\sqrt{P_k(x)Q(x)},\qquad A_N=\prod_{k=2}^N a_k .
$$

These quantities use only the single and paired natural frequencies of the mark. Put $\beta=(s-1)/(2\pi^2)$. For $s\ge2$ there is a constant $C_p\in(0,\infty)$ such that

$$
A_N\sim C_p N^{-\beta},\qquad
1-d_{\rm TV}\left(\bigotimes_{k=2}^N P_k,\ Q^{\otimes(N-1)}\right)
\sim \frac{C_p N^{-\beta}}{\sqrt{\pi\beta\log N}}.
$$

The second expression is the sum of pointwise minima of the two window laws. Unlike the proportional windows in Theorem 1, these windows start at a fixed exponent and grow without bound.

**Proof.** Write $Z=Z_{12}$ as above and $r_k=(2/\pi)\arcsin(k^{-1/2})$. The exact likelihood $P_k/Q=1+r_k Z$ is positive, since $r_k\le1/2$. As $\mathbb E_Q Z=0$ and $\mathbb E_Q Z^2=s-1$, Taylor expansion gives

$$
\log a_k=-(s-1)r_k^2/8+O(r_k^3)=-\beta/k+O(k^{-3/2}).
$$

Here error constants may depend on the fixed color masses. Summing proves existence and strict positivity of $C_p=\lim N^\beta A_N$.

Under the independent row laws $R_k(x)=\sqrt{P_k(x)Q(x)}/a_k$, set $Y_k=\log(1+r_k Z)$ and $S_N=\sum_{k=2}^N Y_k$. The sum of pointwise minima is exactly $A_N\mathbb E_R\exp(-|S_N|/2)$. The linear term in $\sqrt{1+u}\log(1+u)$ is $u$ and its quadratic term vanishes. Thus $\mathbb E_R Y_k=O(r_k^3)$, $\operatorname{Var}_R Y_k=(s-1)r_k^2+O(r_k^3)$, and the centered third absolute moments are $O(r_k^3)$. The total mean stays bounded and the total variance is $V_N=8\beta\log N+O(1)$.

The Berry–Esseen inequality for sums of independent variables gives a uniform distribution-function error $O(V_N^{-3/2})$ against a normal variable with the same mean and variance, since the third moments sum to a bounded quantity. The function $\exp(-|x|/2)$ has total variation 2, so its expectation incurs an error of the same order. For the normal expectation, multiply by $\sqrt{2\pi V_N}$ and use dominated convergence. The integral tends to $\int_{\mathbb R}\exp(-|x|/2)\,dx=4$. This yields the asserted equivalent. $\square$

**A dichotomy for the Collatz conjecture.** Use the mark of reaching 1. If every start reaches 1 then $A_N=1$ identically. If there is a counterexample, both colors have positive density by the invariant-set input. In that case

$$
 A_N\sim C_p N^{-1/(2\pi^2)}.
$$

Thus, under the stated inputs, positivity of this infinite product is equivalent to the conjecture. The decay exponent on the other side is independent of how small the density of counterexamples might be. The product criterion itself does not determine which side holds.
