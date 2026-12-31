# Projective packing and rank are exact rates of quantum codes and colourings

## Results

All graphs are finite, simple and nonempty. Measurements are finite-dimensional complex projective measurements unless specified otherwise. Write $p(G)$ for projective packing number and $\xi(G)$ for projective rank. Use $tG$ for a disjoint union of $t$ copies, $G[H]$ for lexicographic product (outer graph first) and $G^{[n]}$ for lexicographic powers. Denote the edgeless graph by $E_t$.

**Theorem 1.** For every $G$,
$$
\lim_{t\to\infty}\frac{\alpha_q(tG)}{t}=p(G),\qquad
\lim_{t\to\infty}\frac{\chi_q(G[K_t])}{t}=\xi(G).
$$
In fact for $N=|G|$, $0<\epsilon\le1/8$ and $t\ge 16N^5\epsilon^{-5}$ the first ratio is between $(1-4\epsilon)p(G)$ and $p(G)$, and the second between $\xi(G)$ and $(1+10\epsilon)\xi(G)$.

**Theorem 2.** There are positive constants $a_N,b_N$, effectively determined by the order alone, such that for every $n\ge1$
$$
 a_N p(G)^n\le\alpha_q(G^{[n]})\le p(G)^n,
 \qquad
 \xi(G)^n\le\chi_q(G^{[n]})\le b_N\xi(G)^n .
$$
Thus the corresponding roots converge with bounded additive error in the logarithm before division by $n$.

**Theorem 3.** Assuming the degree realization theorem of Ganz [G] and the finite graph separation of Li [L] specified below, any ordered pair of computably enumerable Turing degrees occurs for the limiting roots of quantum colouring and quantum independence on the lexicographic powers of **one connected graph** $Y$. One can simultaneously arrange, for an integer $m$, that
$$
 \vartheta(Y)=h_{\mathbb C}(Y)=\mathcal H_f^{\mathbb C}(Y)=m,
 \qquad \alpha_{\rm ME}(tY)=\alpha_*(tY)=tm
$$
for every $t\ge1$, with dimension six sufficient for each of the last two equalities. Moreover at every ordinary strong block length $n\ge1$,
$$
 \alpha_q(Y^{\boxtimes n})\le p(Y)m^{n-1}<m^n
 =\alpha_{\rm ME}(Y^{\boxtimes n})=\alpha_*(Y^{\boxtimes n}).
$$
Here $p(Y)<m$. When both degrees are the halting degree, each of the four integer sequences in Theorem 1 and the lexicographic part of Theorem 2 separately computes the halting problem and is computable from it.

The effective estimates of Theorems 1 and 2 do not use a graph universality theorem or an assumption on computation. Theorem 3 distinguishes additive uses of a noiseless side channel, lexicographic composition and ordinary strong products. It makes no claim of noncomputability for the ordinary strong-product quantum Shannon capacity.

## 1. Definitions and upper or lower certificates

A packing consists of orthogonal projections $P_v$ on $\mathbb C^d$, $d>0$, with $P_vP_w=0$ on edges. Write $p_v=\operatorname{rank}(P_v)/d$. Then $p(G)$ is the supremum of $\sum_v p_v$, allowing zero projections. The reciprocal of $\xi(G)$ is the supremum of the common $p_v$ in a packing with all ranks equal. In particular $1\le p,\xi\le N$.

A quantum code with $r$ messages assigns a projection $F_{ix}$ to message $i$ and output vertex $x$. For each $i$ the projections partition the identity, and for distinct messages the products vanish at equal or adjacent outputs. The maximum $r$ is $\alpha_q$. A quantum colouring assigns a projective measurement with the same $c$ colours to each input vertex, with products at equal colours zero for adjacent inputs. The minimum $c$ is $\chi_q$. In $\alpha_{\rm ME}$ the code measurements may be positive operator valued instead, and in $\alpha_*$ the positive rows may sum to a common positive definite matrix. These are the zero-error conventions of [L].

Summing a code down each output column gives a packing of value $r$, so $\alpha_q\le p$. Taking the direct sum of the projections over all colours at each input gives a common-rank representation of ratio $c$, so $\xi\le\chi_q$. Also $p(tG)=tp(G)$ by restriction and repetition.

Both $p$ and $\xi$ multiply under lexicographic product. Tensoring gives $p(G[H])\ge p(G)p(H)$ and $\xi(G[H])\le\xi(G)\xi(H)$. Conversely let $S_v$ be the span of all ranges in fibre $v$ of a packing on $G[H]$. The projections onto $S_v$ pack $G$. The sum of the ranks in that fibre is at most $p(H)\dim S_v$, proving the reverse packing inequality after summation. For a common rank $r>0$, each $\dim S_v\ge r\xi(H)$. Choose subspaces of the smallest such dimension in every fibre. Their projections pack $G$ at common rank, whence $d\ge \xi(G)r\xi(H)$. It also gives the certificate bounds in both theorems since $\xi(K_t)=t$.

## 2. Turning arbitrary packings into complete measurements

The difficulty is that the ranges at different vertices need not commute. We allow a small missing subspace in each tentative measurement and then complete **all** measurements exactly using a shared palette of extra symbols. Only the projection products along edges will be used.

Fix one packing. Put $\delta=\epsilon/N$, $B=\lceil 1/\delta\rceil$, $l=\lceil BN/\delta^2\rceil$. In $(\mathbb C^d)^{\otimes l}$ let $P_{vj}$ act by $P_v$ in slot $j$ and by the identity elsewhere. For a fixed $v$ the $l$ projections commute. Their joint measurement has outcomes $S\subseteq[l]$ with projections
$$
 D_{vS}=\prod_{j\in S} P_{vj}\prod_{j\notin S}(I-P_{vj}).
$$
The normalized rank of this outcome is $p_v^{|S|}(1-p_v)^{l-|S|}$. Define
$$
 k_v=\max(0,\lfloor l(p_v-\delta)\rfloor),\qquad R=\sum_v k_v.
$$
For $1\le i\le k_v$, group the outcomes by the $i$th smallest member $j$ of $S$. Let $A_{vij}$ be the corresponding sum and $D'_{vi}$ the residual sum over $|S|<i$. Thus
$$
 \sum_{j=1}^l A_{vij}+D'_{vi}=I
$$
is a projective measurement. Each $A_{vij}\le P_{vj}$. For fixed $v,j$ different $i$ give orthogonal projections. For adjacent $v,w$ the projections $A_{vij},A_{wi'j}$ are orthogonal for every $i,i'$.

For each $v$ the residual ranges are nested. The largest has normalized dimension at most $1/(4l\delta^2)$ by the binomial variance bound and Chebyshev's inequality, taking the residual to be zero if $k_v=0$. The span $S_0$ of all residual ranges therefore has dimension at most $d^l N/(4l\delta^2)\le d^l/B$. Choose $B$ unitaries on this same space taking $S_0$ to mutually orthogonal subspaces. Such unitaries exist by extending orthonormal bases. Conjugate the entire family by the $b$th unitary to form batch $b$.

Make one row for each $(b,v,i)$, with $Bl+R$ possible symbols. In row $(b,v,i)$ put its conjugated $A_{vij}$ at $(b,j)$ and its conjugated residual at the extra symbol $(v,i)$, all other entries zero. Crucially the extra symbol does **not** record $b$. When two different rows share that symbol their residuals are orthogonal by construction.

For coding, use $Bl+R$ copies of $G$ and output vertex $v$ in the copy indexed by the symbol. The only potential conflicts occur at a common symbol with vertices equal or adjacent. They vanish by the preceding orthogonality checks. For colouring, use $(b,v,i)$ as the input over $v$ and the symbol as the colour. Conflicts vanish by the very same checks. In particular,
$$
 \alpha_q((Bl+R)G)\ge BR,\qquad
 \chi_q(G[K_{Bk}])\le Bl+Nk \quad\text{when every }k_v=k>0.
$$
The code and the colouring have no failure event. Rank estimates controlled the number of extra symbols needed to obtain exact measurements.

## 3. Estimates uniform in the representation dimension

We have $1/l\le\delta/4$, $N/B\le\epsilon$, $B\le2/\delta$, $l\le2BN/\delta^2$, hence
$$
 Bl+R\le(1+\epsilon)Bl\le16N^5\epsilon^{-4}.
$$
For coding choose $\sum_v p_v\ge p(G)-\epsilon/4$. Then
$$
 R/l\ge p(G)-3\epsilon/2,\qquad
 \frac{BR}{Bl+R}\ge \frac{1-3\epsilon/2}{1+\epsilon} p(G).
$$
For $t$ copies, repeat the construction $\lfloor t/(Bl+R)\rfloor$ times using disjoint output copies, ignoring any excess copies. The data in each repetition use the same Hilbert space. The omitted fraction is at most $\epsilon$ under the stated threshold, proving the $(1-4\epsilon)$ lower bound.

For colouring choose the common $p_v\ge(1-\epsilon/4)/\xi(G)$. Then $k/l\ge(1-3\epsilon/2)/\xi(G)>0$, and
$$
 \frac{Bl+Nk}{Bk}\le \frac{1+\epsilon}{1-3\epsilon/2}\xi(G).
$$
Repeat the colouring on groups of $Bk$ clones with separate palettes, rounding the number of groups up. Since $Bk\le Bl$, this costs a further factor at most $1+\epsilon$. The resulting upper factor is at most $1+10\epsilon$ throughout the specified range. This proves Theorem 1.

## 4. Turning the extra symbols into actual graph coordinates

For every pair of graphs $A,H$,
$$
 \alpha_q(A[H])\ge\alpha_q(\alpha_q(A)H),\qquad
 \chi_q(H[A])\le\chi_q(H[K_{\chi_q(A)}]).
$$
For the first inequality, let $F_{i,(j,v)}$ code the disjoint copies of $H$ and $Q_{ja}$ code $A$. Use $\sum_j F_{i,(j,v)}\otimes Q_{ja}$ at output $(a,v)$. Each row partitions the identity. For distinct messages at confusable outputs with distinct $j$ labels the $Q$ product vanishes. With equal $j$ and distinct $a$ it vanishes by row orthogonality. With equal $j,a$ the $F$ product vanishes. For the second inequality, let $D_{a,j}$ colour $A$ and $C_{(v,j),c}$ colour the blowup. At $(v,a)$ use $\sum_j D_{a,j}\otimes C_{(v,j),c}$ for colour $c$. Terms for adjacent $v$ vanish by the blowup colouring. If $a,a'$ are adjacent and $v=v'$, equal $j$ terms vanish by the colouring of $A$ and distinct $j$ terms by the clique over $v$. These are all edges of the lexicographic product.

If $G$ is complete the packing and coding claim is exact. Otherwise $\alpha_q(G^{[s]})\ge 2^s$ by a classical independent set. Likewise if $G$ is edgeless the colouring claim is exact, and otherwise $\chi_q(G^{[s]})\ge 2^s$ by a clique. Handle the two inequalities separately in what follows.

For $r\ge1$ use $\epsilon_r=2^{-r-4}$ on $H=G^{[r]}$. Choose an integer $C\ge1$ with $2^C\ge 2^{29}N^5$. Then for all $s\ge Cr$,
$$
 2^s\ge 16(N^r)^5\epsilon_r^{-5}.
$$
Applying the composition inequalities with $A=G^{[s]}$ and Theorem 1, and using multiplicativity, gives
$$
 \frac{\alpha_q(G^{[r+s]})}{p(G)^{r+s}}
 \ge (1-4\epsilon_r)\frac{\alpha_q(G^{[s]})}{p(G)^s},
 \qquad
 \frac{\chi_q(G^{[r+s]})}{\xi(G)^{r+s}}
 \le (1+10\epsilon_r)\frac{\chi_q(G^{[s]})}{\xi(G)^s}.
$$
For a current exponent $n\ge C+1$ set $r=\lfloor n/(C+1)\rfloor$, $s=n-r$, and recurse on $s$. Each positive $r$ occurs at most $C+1$ times since the exponents strictly decrease. Thus the total of all errors $\epsilon_r$ used is at most $(C+1)/16$. The final exponent is at most $C$ and the trivial normalized bounds there are $N^{-C}$ and $N^C$. Using $\log(1-4u)\ge-8u$ for $0\le u\le1/8$ and $\log(1+10u)\le10u$ proves Theorem 2 with
$$
 a_N=N^{-C} e^{-(C+1)/2},\qquad b_N=N^C e^{10(C+1)/16}.
$$

## 5. Ordinary strong products and the quantum Shannon capacity

**Corollary 4.** Write $\Theta_q(G)=\sup_{n\ge1}\alpha_q(G^{\boxtimes n})^{1/n}$. Then
$$
 p(G)\le\Theta_q(G)
 =\sup_{n\ge1}p(G^{\boxtimes n})^{1/n}
 =\lim_{n\to\infty}p(G^{\boxtimes n})^{1/n}.
$$
In particular every finite packing of value $w$ guarantees codes of size at least $a_N w^n$ on every strong power of length $n$.

Indeed, a strong edge has an adjacent pair at its first differing coordinate, so it is a lexicographic edge. A code on the lexicographic power therefore works on the strong power. Theorem 2 gives the stated finite bound and hence $p(G)\le\Theta_q(G)$. Apply this inequality to $G^{\boxtimes k}$ and use $\Theta_q(G^{\boxtimes k})\le\Theta_q(G)^k$, immediate by restricting the supremum to block lengths divisible by $k$. The reverse bound follows from $\alpha_q\le p$. Finally tensoring packing projections gives supermultiplicativity for strong products, so the limit equals the supremum by the superadditive lemma for logarithms.

As a consequence, on the graph $Z$ of [L, Theorem 1.1(a)] the regularized projective packing number is **strictly smaller** than the one-use ME code size. In particular regularizing projective packings does not yield an upper bound for unrestricted assisted capacity. This application uses a different graph from the one used below.

## 6. Fixing the assisted code and retaining both degrees

We state the inputs explicitly to separate this application from the preceding elementary identities.

* [G, Theorem 1.1] supplies a nonempty finite graph $X$ with $\xi(X),p(X)$ of any prescribed pair of c.e. degrees.
* [L, Theorem 1.3 and its construction in Sections 6 and 9] supplies a nonempty graph $L$ partitioned into $M=7487$ cliques. It has a dimension-six ME code of size $M$, complex fractional Haemers number $M$, and tracial packing number strictly below $M$. In particular $p(L)<M$, since matrix projections with normalized trace are tracial packings.
* We use the standard bound $\alpha_*(G)\le\vartheta(G)$ [B], with the Lovász number in the independence convention. A partition into $u$ cliques gives $\vartheta\le u$ and a rank-$u$ fitting matrix over the complex numbers, namely the matrix of equal clique labels. Here $h_{\mathbb C}$ is the minimum rank of a fitting matrix having diagonal one and zeros on distinct nonedges. Its fractional version permits block size $d$ with diagonal $I_d$ and divides rank by $d$.

For two graphs on disjoint sets write $A+B$ for disjoint union and $A*B$ for their join, adding every cross edge. Under disjoint union $p$ adds and $\xi$ takes the maximum. For the first assertion restrict a packing to each part for the upper bound and use separate tensor factors for near-optimal packings for the lower bound. For the second, equalize the two positive ranks by taking direct-sum repetitions separately, then embed the two spaces in a common space of the larger dimension. Under join $p$ takes the maximum and $\xi$ adds. Indeed the two spans are orthogonal, giving the packing upper bound by the dimension-weighted average and the rank lower bound by summation. Zero projections on one part prove the reverse packing inequality. For the reverse rank inequality equalize the two ranks and use orthogonal spaces. These arguments also handle infima that are not attained.

Let $D=|L|$, $J=L+K_D$. Choose $k=|X|+1$ and put $\rho=k-p(X)\in[1,k)$. Choose a positive integer $u$ large enough that
$$
 u(M-p(L))>k,\qquad m=u(M+1)>k .
$$
Form the connected graph
$$
 Y=(uJ)*(X+E_{m-k}).
$$
The formulas above give
$$
 p(Y)=\max\{u(p(L)+1),p(X)+m-k\}=m-\rho,\qquad
 \xi(Y)=D+\xi(X).
$$
Indeed $\xi(L)\le D$ and $\xi(K_D)=D$. Both Turing degrees are unchanged by the integer translations. Also $\alpha(Y)=m-k+\alpha(X)$ since the classical independence number of the first branch is at most its packing number, which is less than $m-k$.

The first branch partitions into $m$ cliques, the second into at most $m$ cliques by singletons. Merge corresponding cliques across the join. The first branch alone carries an ME code of size $m$ in dimension six by repeating the code on $L$ and using one further message per $K_D$. The dimensions do not multiply across disjoint copies because outputs in different copies never conflict. This also gives $tm$ messages on $tY$ in dimension six. There are clique partitions of size $tm$ on $tY$ and $m^n$ on the strong power by taking disjoint copies and products respectively. Tensoring the ME code on strong powers and using the theta bound sandwiches the assisted counts at the asserted values.

Fractional Haemers number is monotone on induced subgraphs and additive on disjoint unions, since fits on a union are block diagonal across components and one can equalize block sizes by repetitions. Thus the first branch gives the lower bound $u(M+1)=m$. The clique partition gives the upper bound $m$ even for ordinary minrank.

For the quantum deficit, slice a packing on $Y^{\boxtimes n}$ by the $m^{n-1}$ product cliques in the last $n-1$ coordinates. On each slice sum at each first vertex over its remaining coordinates. These are projections, since the vertices being summed form a clique, and adjacent first vertices have orthogonal sums by the strong product rule. Each slice contributes at most $p(Y)$. This proves the asserted bound.

Finally each limiting value is computable from its sequence by the effective estimates. Each integer sequence is computable from the halting problem, since existence at a specified message or colour count is enumerable by testing finite dimensions with real closed field decision and all counts are bounded by graph order. This proves the degree assertion. Conversely the limiting values have c.e. degrees since projective rank and packing have respectively upper and lower semicomputable values by the same dimension search. The degree realization here is existential. The choice of $u$ requires no algorithm to estimate the size of the gap for arbitrary input graphs.

## 7. Arithmetic of the limits and dimension of near-optimal protocols

Two further applications use [G, Theorems 1.4 and 1.6], respectively.

**Corollary 5.** For any finite list of pairs of c.e. degrees, the connected graphs of Theorem 3 can be chosen so that all their lexicographic limiting roots together are algebraically independent Liouville numbers.

Indeed choose the input graphs simultaneously by [G, Theorem 1.4]. The construction translates each parameter by an integer, preserving its degree, the Liouville property and joint algebraic independence. Different graphs may use different integer translations.

**Corollary 6.** There is a single connected graph $Y$ with the assisted equalities and quantum deficit of Theorem 3 such that the following holds for every fixed rational $C>1$. For either coding or colouring, the minimum Hilbert space dimension of a protocol within a factor $C$ of optimum on $Y^{[n]}$ eventually exceeds **every total computable function of $n$**. This allows at least $\alpha_q/C$ messages or at most $C\chi_q$ colours, respectively. In particular the effect persists under fixed multiplicative slack.

Choose $X$ by [G, Theorem 1.6] for both dimension lower bounds and form $Y$ as before. We first transfer the bounds through the join. Any packing of $Y$ within $\tau<1/2$ of $p(Y)$ induces a packing of $X$ within $\tau$ of $p(X)$ in at most the same dimension. Indeed the first branch has value strictly below $m-k$, while the maximum exceeds or equals $m-k+1$. Normalize the packing in each nonzero branch span. Their dimension-weighted average, with unused space valued at zero, forces the second branch to have value at least $p(Y)-\tau$. Discard the $m-k$ isolated vertices in that branch, losing at most $m-k$. For projective rank, a representation within $\tau$ of $\xi(Y)$ restricts in the span of the second branch to one of ratio at most $\xi(X)+\tau$, because the first branch uses at least $D$ times the common rank. Restrict further to $X$.

Now cap ambient dimension by $d$ in the definitions of $p$ and $\xi$, writing $p_d,\xi_d$ and using $+\infty$ for an empty infimum. The fibre-span proofs in Section 1 give
$$
 p_d(Y^{[n]})\le p_d(Y)^n,\qquad
 \xi_d(Y^{[n]})\ge \xi_d(Y)^n .
$$
Indeed the inner representations take place in subspaces of the original space and the outer one uses the same space, so neither step increases the cap. A code in dimension $d$ as in the claim therefore gives $p_d(Y)\ge (a_{|Y|}/C)^{1/n}p(Y)$. A colouring with $c$ colours in dimension $d$ gives $\xi_{cd}(Y)\le (Cb_{|Y|})^{1/n}\xi(Y)$ by the direct sum over colours, with $c\le C|Y|^n$. The two errors are at most $H/n$ for a fixed positive integer $H$ by the mean value theorem. One may increase $H$ to allow for approximating the suprema and infima.

For any total computable bound $f(n)$ on candidate dimensions, group the lengths by $j=\lfloor\log_2(n/H)\rfloor$. The maximum of $\lceil C\rceil |Y|^n f(n)$ on $H2^j\le n<H2^{j+1}$ is a total computable function of $j$. A protocol meeting the bound at any such length with $j$ large would, by the preceding transfers, approximate the corresponding parameter of $X$ within $2^{-j}$ below or at that dimension. This contradicts the eventual lower bound in [G, Theorem 1.6]. The claim follows for both tasks.

The same conclusion holds for any positive, computable, nondecreasing, unbounded integer function $g(n)$ with slack factor $2^{n/g(n)}$ in place of $C$. Indeed the errors above are at most $H/\min(n,g(n))$ for another constant $H$, and one can bound $c$ by $(2|Y|)^n$. Group by the binary scale of $\min(n,g(n))/H$. The upper endpoint of each nonempty group can be bounded effectively by searching for the first length crossing its upper threshold. This is sufficient for the same computable maximum argument.

## Sources and scope

* [G] D. Ganz, [Computably enumerable degrees of projective rank and packing on finite graphs](https://hexagonmath.org/pdf/2612.11018v1#page=1), Theorems 1.1, 1.4 and 1.6.
* [L] Y. Li, [Entanglement-Assisted Shannon Capacity Can Exceed the Complex Haemers Bound](https://hexagonmath.org/pdf/2612.13034v1#page=2), Theorem 1.3 and [the labelled-outcome construction](https://hexagonmath.org/pdf/2612.13034v1#page=22).
* [B] S. Beigi, [Entanglement-assisted zero-error capacity is upper-bounded by the Lovász theta function](https://arxiv.org/abs/1002.2488).
* For related quantum independence and packing definitions see [Quantum Perfect Matchings](https://doi.org/10.1007/s00023-025-01632-5), Section 2.3.

This is an informal proof. The two recent preprints [G] and [L] are used as stated in Sections 5–7. Their proofs are not verified here.
