# Counting bipartite graph packings up to a product of nearly n log m

## Result and scope

Let $H,F$ be simple graphs on $n$ vertices, $H$ bipartite. Let $d,D$ be positive integer upper bounds on their respective maximum degrees. Write $m=\min(d,D)$, $M=\max(d,D)$ and $L=\log m$. Logs are natural. Let $P(H,F)$ count bijections carrying every edge of $H$ to a nonedge of $F$.

**Theorem.** For all sufficiently large $m$, uniformly in $n$, if

$$
\lambda=dD/n\le L-8\log L,
$$

then

$$
P(H,F)\ \ge\ n!\exp\left(-\frac{2|E(H)|\,|E(F)|}{n^2}-O(n/L)\right).
$$

In particular every fixed coefficient below one in front of $n\log m$ suffices for packing as $m$ grows. If $\log n=o(L(\log L)^2)$, almost every injection of the smaller part of $H$ extends, with the corresponding lower bound on the number of completions given below. A final example shows a limitation at coefficient one for **typical injections**. The optimal coefficient for existence is a separate question.

Allen, Böttcher, Skokan and Sudakov [1] place one part at random and match the other. Kang, Kim and Zhang [2] give a logarithmic product improvement with an absolute constant in a much wider setting, including triangle-free graphs. Here the objectives are the coefficient in the bipartite case and a count of packings. We weight the candidate matrix to compensate for varying degrees. A high even moment treats overlapping neighborhoods via a connected quotient of a closed walk. Local conditioning controls the degree estimates even when $n$ is extremely large relative to $m$.

## 1. The matrix and estimates needed

Write $X,Y$ for the parts, $N=|Y|\ge n/2$, and $\pi$ for a uniform bijection from $V(H)$ to $V(F)$. Keep $\pi$ on $X$ and put $Z=\pi(Y)$. Write $R_i=N_H(i)$ for $i\in Y$, $C_v=N_F(v)$ for $v\in V(F)$ and $a_i=|R_i|$, $b_v=|C_v|$. On $Y\times V(F)$ put

$$
z_{iv}=a_i b_v/n,\quad B_{iv}=\mathbf1\{\pi(R_i)\cap C_v=\varnothing\},
\quad A_{iv}=e^{z_{iv}} B_{iv},\qquad Q=A[Y,Z]/N.
$$

Every perfect matching on the support of $Q$ gives a completion. Set

$$
K=m/L^8,\quad \eta=L^{-3}\log L,\quad k=\lceil L/\log L\rceil,
\qquad \mu=\frac{1}{n}\sum_v b_v/D.
$$

We have $A_{iv}\le K$, $n\ge m^2/L$ and $M/n\le L/m$. We will obtain, on a set of probability at least $\exp(-O(n/L))$, all of the following.

* Every row and column sum of $Q$ is within $\eta$ of one.
* For every $i$, $\sum_{v\in Z}Q_{iv}b_v/D\le\mu+\eta$.
* $\operatorname{tr}((QQ^{\mathsf T})^k)\le 3/2$.

The probability tends to one under the extra growth condition in the theorem. All estimates below are uniform as $m$ tends to infinity.

## 2. Concentration before restricting the columns

For full rows use either $u_v=1$ or $u_v=b_v/D$ and require

$$
\left|\sum_v A_{iv}u_v-\sum_v u_v\right|\le \eta n/10.
$$

For columns require $|\sum_{i\in Y}A_{iv}-N|\le \eta n/10$.

The following elementary estimate is useful. If variables $T_j\in[0,K]$ are functions of independent coordinates, each coordinate read by at most $r$ functions, and $\sum_j \mathbf E T_j\le 2n$, then for $0<t\le n$,

$$
\Pr\left(\left|\sum_j(T_j-\mathbf E T_j)\right|>t\right)
\le 2\exp(-c t^2/(rnK))
$$

for an absolute $c>0$. Indeed $\mathbf E\prod_j f_j\le\prod_j(\mathbf E f_j^r)^{1/r}$ for nonnegative functions with these dependencies, by integrating one coordinate at a time using Hölder with constant factors to fill unused slots. Take $f_j=\exp(\theta T_j)$ and use convexity on $[0,K]$. The log moment generating function of the centered sum is bounded by $(e^{r\theta K}-1-r\theta K)\sum_j\mathbf E T_j/(rK)$, giving the claim by either sign of $\theta$ of magnitude a sufficiently small constant times $t/(rnK)$. See also [3].

A row tests a uniform $a_i$-subset $\pi(R_i)$ against the sets $C_v$, with read bound $D$. A column tests a uniform $b_v$-subset $\pi^{-1}(C_v)$ against the sets $R_i$, with read bound $d$. In either case let $s$ be the sample size, $r$ the read bound (also a bound on test-set size), and $u$ the size of one test set. First select points independently with probability $s/n$. The expected compensated indicator is

$$
e^{su/n}(1-s/n)^u=1+O(L^2/m),
$$

because $su/n\le L$ and $s/n\le L/m$. Conditioning on exactly $s$ points costs a factor at most $O(\sqrt{s+1})$ in probability by Stirling's bounds for the binomial mass at its mean. This includes the deterministic empty sample. Thus each full test fails with probability at most

$$
O(\sqrt{s+1})\exp(-c_1\eta^2 n/(rK)).
$$

Call rows the local tests when $d=m$, and columns the local tests otherwise. They use at most $m$ specified images in the first orientation and at most $m$ specified inverse images in the second. Here $r=M$ and $\eta^2 n/(MK)\ge L(\log L)^2$. Their failure probabilities, combining both weights for a row, are at most $\beta=\exp(-c_2 L(\log L)^2)$ for a sufficiently small absolute $c_2>0$.

This last bound holds also given one specified image of a sampled position in the corresponding orientation. The forced point kills at most $M$ summands, costing at most $MK\le n/L^7$. For the others use independent sampling with parameter $(s-1)/(n-1)$ on the remaining points and condition on size $s-1$. The change in the log expectation is $O(M/n)$, so the same proof applies. Empty sampled domains have no failure.

For the opposite tests $r=m$. Their exponent is at least a constant times $nL^2(\log L)^2/m^2$, which dominates both $\log n$ and $n\beta$ since $n\ge m^2/L$.

Finally, given just $\pi(R_i)$, the set $Z$ is uniform of size $N$ outside it. When the full row estimates hold for this row, removing $a_i$ values changes each population mean by $O(dK/n)=O(L^{-7})$. Sampling without replacement from $[0,K]$ has deviation probability at most $2\exp(-c_3 n\eta^2/K^2)$ for mean error $\eta/2$ by bounded differences (couple successive choices by a transposition). This exponent too dominates $\log n$ and $n\beta$. We apply this to the event of a good full row but bad restriction, without conditioning on other rows. These estimates imply the first two desired properties outside the local failures and events of total probability $o(\exp(-4n\beta))$.

## 3. Conditioning away local failures

Use the orientation of the bijection in which the local tests inspect images. Split each local failure into disjoint atoms prescribing the entire injection on its sampled domain. Across different tests retain separate labels. Any one domain point belongs to at most $m$ such test domains, so the sum of atom probabilities incident to it is at most $m\beta$. For any range point the same bound holds, by summing the forced-image estimate over the at most $m$ positions per test, each having probability $1/n$ to hit that point, and at most $n$ tests.

For clarity we give the permutation local lemma argument [4]. Join atoms sharing any domain or range point. For any prescribed partial bijection $J$, conditioning on avoidance of any collection disjoint from its domain and range can only decrease its probability. Indeed force the pairs of $J$ successively by swapping images to put the required value in place. The result is uniform conditional on $J$ by symmetry of the remaining assignment (or counting the equally many preimages at each step). Any already occurring disjoint atom survives. Thus avoidance under the forced law is no more likely than under the original law, proving the assertion by Bayes' rule.

Assign atom $T$ the number $x_T=2\Pr(T)$. Neighboring $x$-mass is at most $4m^2\beta=o(1)$, and individual $x_T\le2\beta$. Conditional on avoiding any subset of other atoms, the probability of $T$ is at most $x_T$. Induct on subset size, first conditioning on nonneighbors and then dividing by the conditional probability of avoiding the neighbors, at least the product of their $1-x$ factors by the smaller cases. This product is at least $1/2$ for large $m$. The same induction ensures positivity of all conditioning events.

Consequently the event $\mathcal G$ of avoiding all local failures has probability at least $\prod_T(1-x_T)\ge\exp(-4n\beta)$. For an arbitrary specification of $t$ pairs the same division gives

$$
\Pr(J\mid\mathcal G)\le\Pr(J)\exp(8tm\beta).
$$

This also holds for a disjoint union of such specifications with size at most $t$. In particular for $t\le k(m+1)$ the multiplier is $1+o(1)$. The degree and weighted estimates of Section 2 therefore hold with conditional probability tending to one.

## 4. Closed walks and overlapping neighborhoods

We show

$$
\mathbf E[\operatorname{tr}((QQ^{\mathsf T})^k)\mid\mathcal G]\le1+o(1).
$$

Expand the trace as a sum over $k$ row labels in $Y$ and $k$ column labels in $V(F)$, with repetitions allowed. The $2k$ factors correspond to the edges of the alternating cycle in position space, column $j$ meeting rows $j$ and $j+1$ cyclically. Require all column labels to lie in $Z$. For each incidence with labels $i,v$ the forbidden rectangle in the permutation board is $R_i\times C_v$. Let $S$ be the sum of the $2k$ areas with multiplicity, and $A_*$ their union area. Let $\ell$ be the number of distinct column labels.

The event that all rectangles are avoided and the column labels belong to $Z$ is determined by at most $km$ images on the smaller side of the board together with at most $k$ inverse images for membership in $Z$. Indeed one may expose all row neighborhoods when $d=m$ and all column neighborhoods otherwise. Revealing these prescribed positions in either direction partitions the event into disjoint partial bijections of size at most $k(m+1)$. Section 3 thus bounds its conditional probability by $1+o(1)$ times its ordinary probability.

Under the ordinary law, membership of the $\ell$ columns has probability $(N)_\ell/(n)_\ell\le(N/n)^\ell$, using falling factorials. Fix their preimages in $Y$. No removed domain point belongs to any $R_i$. Deleting these pairs therefore removes at most $k^2d$ forbidden positions, which is $o(n)$. On the remaining board of order $n'=n-\ell$, orient rows along the smaller neighborhoods, transposing if necessary. At most $km$ rows have any forbidden cells and each has at most $kM=o(n)$ of them. For row forbidden counts $f_j$, Brégman's permanent inequality [5] and Stirling's bounds give log avoidance probability at most

$$
\sum_j\left(\frac{\log((n'-f_j)!)}{n'-f_j}-\frac{\log(n'!)}{n'}\right)
\le -\sum_j f_j/n'+O(km\log n/n)\le -A_*/n+o(1).
$$

The error is uniform by $n\ge m^2/L$. The compensating weights multiply to $e^{S/n}$. Including normalization $N^{-2k}$, summing is now bounded by $1+o(1)$ times the expectation over independent uniform row and column labels of

$$
(n/N)^{k-\ell}\exp((S-A_*)/n).
$$

### Quotient of the cycle

On row positions join equal labels and pairs with neighborhood intersection greater than $d/L^3$. On column positions use the analogous rule with $D/L^3$. Let $r$ be the total number of positions minus the total number of connected components across the two graphs. Then $k-\ell\le r$.

Given one row label, at most $1+dL^3$ choices of another label are joined to it since the sum of intersection sizes is at most $d^2$. For columns the bound is $1+DL^3$. The probability for a fixed forest of $r$ joins is at most $(C L^4/m)^r$ for an absolute $C$, revealing children after parents. There are at most $(2k)^{2r}$ ways to list forest edges. Hence the probability of any specified value $r\ge1$ is at most $(C' L^6/m)^r$.

Identify the positions in each component and retain one cycle edge per distinct pair of components. This connected simple quotient has $2k-r$ vertices. Write $q$ for the number of discarded cycle edges. Connectedness gives $q\le r+1$. If equality holds the quotient is a tree, and the original closed walk traverses each tree edge at least twice. Thus it has at most $k$ distinct edges and $r\ge k-1$ in this case.

Distinct retained rectangles intersect in area at most $dD/L^3$ because one pair of endpoints belongs to distinct components on its side. Counting discarded areas in full and using the pairwise union bound on retained areas gives

$$
(S-A_*)/n\le q\lambda+O(k^2\lambda/L^3)=q\lambda+o(1).
$$

The case $r=0$ contributes at most $1+o(1)$. Since $n/N\le2$ and $e^\lambda\le m/L^8$, the remaining contribution is at most

$$
(1+o(1))\left[\sum_{r\ge1}(C''/L^2)^r
+m\sum_{r\ge k-1}(C''/L^2)^r\right]=o(1).
$$

Indeed the logarithm of the first term of the second series including its prefactor is $L-(2+o(1))L$. This proves the moment estimate.

## 5. From the moment to a dense fractional matching

On the degree event the trace is at least $(1-\eta)^{2k}=1-o(1)$ by testing the unit constant vector. Since this event holds with conditional probability tending to one, the moment estimate and nonnegativity give trace at most $3/2$ with conditional probability tending to one. All three desired properties therefore hold together with probability at least $(1-o(1))\exp(-4n\beta)$. If $\log n=o(L(\log L)^2)$ this tends to one.

For unit vectors $x,y$ orthogonal to the respective constant vectors, let $u$ denote the unit constant vector on either side. By the spectral theorem and convexity, evaluating the positive matrix $(QQ^{\mathsf T})^k$ on $u,x$ gives

$$
3/2\ge (u^{\mathsf T}Qu)^{2k}+|x^{\mathsf T}Qy|^{2k}.
$$

Thus $|x^{\mathsf T}Qy|\le 1-\gamma$ with $\gamma=1/(10k)$ for large $m$, since otherwise the lower bound approaches at least $1+e^{-1/5}>3/2$.

Take row and column sets $U,W$ of relative sizes $a,b$ with $t=a+b-1>0$. Subtract the respective means from their indicators and apply this estimate. Expanding the centered indicators with row, column and total sum errors bounded by $\eta$ in relative terms gives for the entry sum

$$
\frac{Q(U,W)}{N}
\ge (1-3\eta)ab-(1-\gamma)\sqrt{a(1-a)b(1-b)}
\ge (\gamma-3\eta)ab,
$$

since $(1-a)(1-b)\le ab$. This is at least $t$ if $t\le\gamma ab/2$. For larger $t$, subtract the mass of the complementary columns from the mass of $U$, or do the transposed subtraction, to obtain

$$
Q(U,W)/N\ge t-2\eta\min(a,b)\ge t-4\eta ab
\ge (1-8\eta/\gamma)t.
$$

Put $\delta=8\eta/\gamma=O(L^{-2})$. These are exactly sufficient cut inequalities for a doubly stochastic matrix $T\le Q/(1-\delta)$ entrywise. Indeed connect a source to rows and columns to a sink by unit capacities and take the displayed upper bounds as middle capacities. A cut with rows $U$ on the source side and columns $W$ on the sink side has capacity at least $N$ by these inequalities, trivially so for $t\le0$. Apply max-flow min-cut.

## 6. Counting the completions

Let $B'=B[Y,Z]$. The van der Waerden capacity bound [6] gives

$$
\operatorname{per} B'\ge \frac{N!}{N^N}
\inf_{x_v>0}\frac{\prod_i\sum_v B'_{iv}x_v}{\prod_v x_v}
\ge \frac{N!}{N^N}\exp\left(-\sum_{iv}T_{iv}\log T_{iv}\right).
$$

The second inequality follows by weighted AM-GM in each row with weights $T_{iv}$, omitting zero weights, and then using the column sums. On the support of $T$ we have $\log T_{iv}\le z_{iv}-\log N-\log(1-\delta)$. Moreover

$$
\sum_{iv}T_{iv} z_{iv}\le
\frac{1}{1-\delta}\sum_i\frac{a_iD}{n}(\mu+\eta)
\le \frac{2|E(H)|\,|E(F)|}{n^2}+O(n/L).
$$

Here $\sum_i a_i=|E(H)|$ and the error is $O(n\lambda(\eta+\delta))$. Thus each good placement admits at least $N!\exp(-2|E(H)|\,|E(F)|/n^2-O(n/L))$ completions. The three good properties depend only on the injection on $X$. Multiply by the good fraction of the $n!/N!$ injections to prove the theorem.

## 7. Two distinctions about sharpness

**Counting.** The leading cost can be attained up to $o(n)$ in the exponent. Take $d=D=m$ growing, and $n$ the least multiple of $2m$ at least $m^2/(L-8\log L)$. Let $H$ be a union of copies of $K_{m,m}$. Take $F$ binomial with edge probability $p=(m-m^{2/3})/n$. By Chernoff bounds and a union bound its maximum degree is at most $m$ with probability tending to one, and its average degree is $m+O(m^{2/3})$ with the same probability. The expected packing count is exactly $n!(1-p)^{|E(H)|}$. By Markov's inequality some such $F$ has count at most twice this expectation. Since $|E(H)|=nm/2$ and $m^{5/3}=o(n)$, this is at most $n!\exp(-2|E(H)|\,|E(F)|/n^2+o(n))$.

**Typical extension.** For a different sequence put $d=D=m$, $t=\lfloor m/L\rfloor$, $n=t(m+1)$ and let $F$ be $t$ disjoint cliques of order $m+1$. Let $H$ have one copy of $K_{m,m}$ and otherwise isolated vertices, putting the isolates in $Y$. A uniform injection of the $m$ vertices of $X$ leaves an expected number at most $t e^{-m/t}\le1/L$ of cliques untouched. If every clique is touched then every unused vertex is forbidden for every nonisolated vertex of $Y$. Thus almost no such injection extends at $\lambda\sim\log m$, although an injection into one clique readily extends. This limits the random first stage, without giving a nonpacking example.

## References

1. P. Allen, J. Böttcher, J. Skokan and B. Sudakov, *Breaking the Bollobás-Eldridge-Catlin Barrier for Bipartite Graphs*, arXiv:2607.17808.
2. D. Y. Kang, J. Kim and L.-M. Zhang, *Graph packing and fractional chromatic number*, arXiv:2612.33206.
3. D. Gavinsky, S. Lovett, M. Saks and S. Srinivasan, *A Tail Bound for Read-k Families of Functions*, arXiv:1205.1478.
4. L. Lu and L. A. Székely, *Using Lovász Local Lemma in the Space of Random Injections*, Electronic Journal of Combinatorics 14 (2007), R63.
5. J. Radhakrishnan, *An Entropy Proof of Bregman's Theorem*, Journal of Combinatorial Theory A 77 (1997), 161–164.
6. L. Gurvits, *Van der Waerden/Schrijver-Valiant like Conjectures and Stable (aka Hyperbolic) Homogeneous Polynomials*, arXiv:0711.3496.
