# An unbounded additive cost for nonnegative five-site wires

In [Xi-jia Shen's five-site problem](https://hexagonmath.org/pdf/2701.00087v1) the nonnegative two-term price satisfies

$$
F_+(n)=101.995n-51.25+\Delta_n,\qquad
\Omega(\log^* n)\le\Delta_n\le O(\sqrt n).
$$

In particular the limiting slope cannot be attained with bounded additive error. More generally the excess diverges uniformly as the number of common bits left per term tends to infinity. The proof merges three sites after exploiting the simultaneous near-equalities in Shen's cut bound. It also gives a comparison with ordinary matrix multiplication subrank for support-preserving terms.

## Statement

All logarithms have base two and $\log^*$ counts iterations until the argument is at most one. At $a=(-1,0), b=(1,0), p=(0,3/4), c=(0,9999/200), d=(0,-3/4)$ prepare the tensor

$$
\sum_{i,\beta=1}^{2^n}
 e_i^a\otimes e_i^b\otimes e_i^p\otimes e^c_{i,\beta}\otimes e^d_\beta.
$$

A term assigns each edge $ij$ a positive integral width $w_{ij}$. Start with independent pair tensors $\sum_{\ell=1}^{w_{ij}}e_\ell\otimes e_\ell$ and apply one joint real linear map per site to its incident legs. The price is $\sum_{i<j}|i-j|\log w_{ij}$, where $|i-j|$ denotes Euclidean distance. Minimize the largest term price in a sum of at most $2^r$ terms, for $0\le r\le n$. Write $u=n-r$ and $P=51.25u+50.745n$. Denote the excess over $P$ by $\Delta_+$ when local maps are nonnegative, and $\Delta_{\rm supp}$ when local maps are arbitrary but each term vanishes outside the target support.

For a positive integer $N$, let $b_{\mathbb R}(N)$ be the least common width of a triangle that yields a three-site diagonal with $N$ labels under real linear maps. This is the inverse ordinary subrank function for square matrix multiplication. Let $b_+(N)$ use nonnegative maps. Then for either choice, with $\Delta$ the corresponding excess,

$$
0\le\log b(2^u)-u/2\le K\Delta
$$

for an absolute $K$. Indeed the lower inequality follows from a singleton rank. Moreover $\Delta_+\ge c_0\log^* u-O(1)$ for an absolute $c_0>0$, and $\Delta_{\rm supp}\le\Delta_+\le O(\sqrt u)$ for $u\ge1$. No lower bound for sums allowing off-support cancellation is inferred from the triangle comparison.

## The cut estimate controls three widths at once

Choose a term with at least $2^{u+n}$ nonzero target entries. This is possible by covering the support and uses no disjointness assumption. In the nonnegative case support containment follows automatically. Write $z$ for the log of its support size and $x,y$ for the logs of the numbers of distinct $i,\beta$ respectively. Thus $z\ge u+n$, $x\ge u$, $y\le n$ and $x+y\ge z$.

For a side $S$ write $l(S)$ for the sum of log widths across its cut. The log of the matrix rank across it is at most $l(S)$ by expansion in the wire indices. The following weights are from Shen's Section 3.

| Side | $a$ | $b$ | $d$ | $c$ | $ad$ | $bd$ | $pd$ | $abd$ |
|---|---|---|---|---|---|---|---|---|
| Weight times 200 | 51 | 51 | 1 | 9800 | 149 | 149 | 49 | 1 |
| Log rank | $x$ | $x$ | $y$ | $z$ | $z$ | $z$ | $z$ | $z$ |

The singleton rows have distinct nonempty supports for distinct active labels, and on the last five cuts each side reads both labels. Each edge length is the sum of weights on cuts separating its endpoints, as follows by adding the listed numerators. Thus the price is at least

$$
\frac{10148z+102x+y}{200}
=\frac{10149z+101x+(x+y-z)}{200}\ge P.
$$

Every cut slack is nonnegative and every weight at least $1/200$. Hence $z=u+n+O(\Delta)$, $x=u+O(\Delta)$, $y=n+O(\Delta)$, and each $l(S)$ is the displayed log rank up to $O(\Delta)$. In particular

$$
2\log w_{ad}=l(a)+l(d)-l(ad)=O(\Delta)
$$

and likewise for $bd$. Now

$$
2\log w_{ab}=l(a)+l(b)+l(d)-l(abd)-2\log w_{ad}-2\log w_{bd}
=u+O(\Delta).
$$

Merge $p,c,d$ into one site, absorbing the internal wires. The resulting triangle has log widths $\log w_{ab}$, $l(a)-\log w_{ab}$ and $l(b)-\log w_{ab}$, all $u/2+O(\Delta)$. There are at least $2^u$ different first labels. For each chosen first label retain one nonzero coordinate on the merged site and rescale it to one. Project the other two outputs to the chosen labels. These maps produce the diagonal, and preserve nonnegativity when required. Padding the three widths to their maximum proves the comparison.

## Nonnegative maps and triangle removal

Here is the removal argument, related to the zeroing-out method of [Alman and Błasiok](https://arxiv.org/abs/2302.11476). Let $N=2^u$ and $m=b_+(N)$. Make three vertex classes of size $m$, one per wire index. For each diagonal output choose one contributing triple of wire indices. Each pair of indices used at a site can contribute only that site's designated label on this triple. Otherwise changing just its output would give a positive off-diagonal coefficient. In particular the $N$ selected triangles are edge-disjoint.

Retain only their edges. In any triangle of the resulting graph, each edge carries the label of the chosen triangle that supplied it. The three labels must agree, since their product contribution would otherwise be off-diagonal. We chose just one triangle per label, so the graph has exactly $N$ triangles.

Let $R=3m$ and $\epsilon=N/(2R^2)$. Deleting $\epsilon R^2$ edges cannot destroy all triangles. By [Fox's graph removal lemma, Theorem 1](https://arxiv.org/pdf/1006.1300#page=3), the graph has more than $R^3/T$ triangles for a tower $T$ of twos of height $O(1+\log(1/\epsilon))$. Since $N\le m^2$, this forces $T>R$. Thus

$$
\log^* u\le\log^* R+O(1)
\le O(1+\log(R^2/N))=O(1+\Delta_+).
$$

This proves the claimed divergence.

## Matching leading coefficient

For completeness, split the first alphabet into $2^r$ equal blocks and use the direct wire $cd$ for the independent label. Each block of $2^u$ common labels can be prepared around $c,p,a,b,c$ with all four log widths at most $u/2+O(\sqrt u)$.

Indeed choose $A\subseteq[1,M]$ of size $M2^{-O(\sqrt{\log M})}$ such that $x+y+z=3t$ in $A$ forces equality throughout. For large $M$ use $h=\lfloor\sqrt{\log M}\rfloor$ digits in base $3q$ with $q=\lfloor M^{1/h}/3\rfloor$, restricting the digits to $0,\ldots,q-1$ and keeping a most populous level of their squared norm. Add one to each encoded integer. At least $q^h/(1+h q^2)$ remain. The equality has no carries after removing the translation, and strict convexity of squared norm forces the digit vectors to agree.

Use wire labels from one to $4M$. Require three successive increments around the cycle to lie in $A$, and the last to be $-3t$ with $t\in A$. Thus the four labels must be $s,s+t,s+2t,s+3t$. Each vertex reads $(s,t)$ from its incident pair and outputs that basis vector, rejecting locally invalid pairs and pairs outside a fixed list with $1\le s\le M$. Each listed output occurs exactly once. Choosing $\log M=u/2+O(\sqrt u)$ with sufficient allowance permits a list of size $2^u$. For $u=0$ unit widths suffice.

The cycle length is $102.5$ and $|c-d|=50.745$, proving the upper bound. The additive obstruction concerns exact nonnegative maps and does not change the leading coefficient.
