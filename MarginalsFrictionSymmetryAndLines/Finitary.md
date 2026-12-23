# When a sparse observation determines a finitary process

For a finitary observation of a Markov random field, finite expected coding volume suffices for the entropy interpolation theorem of [Sparse observations](Sparse.md). In fact it suffices that almost surely each input site is read by only finitely many output sites.

The moment hypothesis is sharp as a universal guarantee. On the integers, for **any** nondecreasing $\phi:[0,\infty)\to[0,\infty)$ with $\phi(t)=o(t)$, a finitary coding of independent fair bits with $\mathbb E\phi(R)<\infty$ can have its entire stationary law uniquely determined by its restriction to one set of zero upper Banach density. Here $R$ is the ordinary coding radius. The output retains a full bit of entropy per site. The same uniqueness holds after deleting any finite subset of the observing set.

## 1. Finitely many readers per input

Let $G$ be a countably infinite amenable group. All fields have finite alphabets and stationarity means invariance under left translation. Write $h$ for entropy rate. A stationary finite-range Markov random field $Z$ has a finite symmetric neighborhood $D$ containing the identity such that for finite $A$, its conditional law on $A$ given the exterior depends only on $AD\setminus A$.

At center $g$, read $Z$ by a deterministic decision tree translated from the identity. Each query is at a site $gu$ chosen from previous answers. The tree stops almost surely and outputs $X_g$. Write $Q_g$ for the finite set of sites queried and $T_g$ for the stopping depth. Assume that almost surely

$$
\#\{g:v\in Q_g\}<\infty\qquad\text{for each }v\in G. \tag{1}
$$

It is enough to have $\mathbb E|Q_e|<\infty$, since stationarity gives

$$
\sum_g\Pr(e\in Q_g)=\sum_g\Pr(g^{-1}\in Q_e)=\mathbb E|Q_e|.
$$

In particular one may read successive nested neighborhoods until the observed cylinder determines the output, up to null sets. Finite expected volume of the stopping neighborhood then suffices. This includes finite mean coding radius on $\mathbb Z$.

For a nonempty family $\mathcal S$ of subsets of $G$ put

$$
\delta=\inf_{0<|F|<\infty}\ \sup_{S\in\mathcal S,\ g\in G}\frac{|S\cap gF|}{|F|}.
$$

**Theorem 1.** Under (1), if $h(X)>0$, there is a stationary zero-entropy process having the same restriction law as $X$ on every $S\in\mathcal S$ if and only if $\delta=0$. In that case every rate in $[0,h(X)]$ is attainable with the same support as $X$. Ergodicity and mixing of all orders can each be retained when $Z$ has the corresponding property.

The lower bound $h(Y)\ge\delta h(X)$ for any stationary match $Y$ follows from the entropy infimum formula in [Sparse observations, Section 1](Sparse.md). We prove sufficiency.

### A decreasing set of revealed input labels

Let $K_j$ be the finite set of all offsets that the tree can query within its first $j$ steps, enlarged to contain the identity. Define

$$
B_j=\bigcup_{g:T_g>j} Q_g.
$$

These sets decrease to the empty set almost surely, by (1) and the finiteness of the stopping depth at every center. Define a side field $C_j$ with two entries at each site $v$,

* $Z_v$ if $v\in B_j$, and a blank otherwise,
* $X_v$ if $T_v>j$, and a blank otherwise.

The probability of a nonblank symbol tends to zero, so $h(C_j)\le H(C_j(e))\to0$. Three facts about these fields give the proof.

1. $X$ is a local function of $(C_j,Z)$. Run at most $j$ steps and use the second entry if the tree has not stopped.
2. For $i<j$, $C_i$ is a local function of $(C_j,Z)$. The extra sites in the union defining $B_i$ come from paths with $i<T_g\le j$. To decide whether such a path visits $v$, only centers in $vK_j^{-1}$ need be inspected. Likewise, the extra output symbols can be read by depth $j$.
3. Given $C_j$, the hidden field $Z$ still has a finite-range conditional law. The kernel for a finite set $A$ depends only on the side field on a finite neighborhood of $A$ and on the hidden exterior within a finite neighborhood of $A$.

For the third fact, fix the exterior of $A$ and the realized $C_j$. An alternative filling preserves $C_j$ precisely when it agrees with the revealed labels on $A\cap B_j$ and preserves the condition of stopping by depth $j$ for every originally short path. Indeed, every originally long path is entirely revealed, hence its answers, stopping time and output cannot change. If a short path became long the second entry of the side field at its center would change. Conversely keeping all those paths short and all revealed labels fixed preserves both entries everywhere. Only short paths with centers in $AK_j^{-1}$ could be affected. Their depth tests use just $AK_j^{-1}K_j$.

For each fixed exterior only finitely many fillings exist, so conditioning further on the side field amounts to restricting the original kernel to the indicated fillings and normalizing, almost surely. This proves the third fact, with hidden neighborhood $D\cup K_j^{-1}K_j$. The same reasoning applies if independent finite-valued iid layers are appended to $Z$, since the side field ignores them.

### Compression with the side field held fixed

At each finite stage the current output is a local function of $(C_i,U)$, where $U$ consists of $Z$ and finitely many independent finite-valued iid layers. The first two facts let us write this output as a local function of $(C_j,U)$ for arbitrarily large $j$. For any $\eta>0$, first choose $j$ so that $h(C_j)<\eta/2$. Fix this representation and its finite window $K$. Keep $C_j$ unchanged and compress $U$ given $C_j$.

Here are details of how [the entropy reduction in Section 2](Sparse.md) applies. Use as tests all translates of $SK$, $S\in\mathcal S$. This family is uniformly sparse since finite right thickenings preserve zero density. Work with a hidden neighborhood enlarged as there to contain the conditional neighborhood from the third fact. Use fresh independent partition labels. Given the partition, $C_j$ and the hidden labels on the separator, complementary components admit independent fillings with the prescribed conditional kernels. This follows by conditioning any one component on its full exterior and iterating over finite lists.

The sparse convex replacement of each filling now uses its conditional kernel, retaining precisely the same marginal tests as in that section. For each fixed size bound there are finitely many rooted shapes, side patterns and boundary assignments. Thus one can still sample by a local function of $(C_j,U)$ and fresh finite-valued iid labels. Conditional on the recorded information, the law on each test is preserved, so the joint law with the side field on each test is preserved. Mixing the sparse and original kernels with a common parameter $\lambda\in[0,1]$, independently per component, keeps the support unchanged for $\lambda<1$.

In the entropy count first transmit the side field on the observing window and its fixed finite enlargement, at rate $h(C_j)$. Once this is known, the list of available sparse fillings for each possible root depends only on the same hidden boundary data as before. Thus at $\lambda=1$ the additional rate is bounded by the estimate in Section 2 with the alphabet size of $U$ and the enlarged neighborhood. Choose the sparsity tolerance and then the separator density so this is less than $\eta/2$. The common-switch coupling still proves continuity of the observed entropy in $\lambda$, since it keeps the side field fixed. At $\lambda=0$ the original law is recovered. We can therefore realize any intermediate target strictly between $\eta$ and the current rate, using $\lambda<1$. The result again has the finite-stage representation, now with side field $C_j$.

For completeness, to attain $a<h(X)$ take successive rates halfway from the current rate to $a$. At each step protect also all sets with at most $r$ sites, increasing $r$ to infinity and taking it at least the size of a finite entropy witness whose normalized entropy is within a vanishing error of the current rate. Such extra tests preserve uniform sparsity. Finite-dimensional laws stabilize. Every finite normalized entropy in the limit is at least $a$ and the protected witnesses force the infimum to equal $a$. Every finite pattern retains its original positivity status. Cylinder correlations of each fixed order and fixed window sizes agree at all translations with those at a single finite stage. Each stage is a measurable factor of $Z$ with independent iid layers. Mixing therefore transfers by approximation of events by cylinders, and ergodicity transfers by the averaged correlation criterion as in [Section 3](Sparse.md). The endpoint $h(X)$ uses $X$ itself.

## 2. A sharp counterexample for every sublinear moment

**Theorem 2.** Fix a nondecreasing $\phi:[0,\infty)\to[0,\infty)$ with $\phi(t)/t\to0$. There exist a stationary four-symbol process $U$ on $\mathbb Z$ and a deterministic set $S$ of zero upper Banach density such that

* $U$ is a finitary function of iid fair bits with a coding radius $R$ satisfying $\mathbb E\phi(R)<\infty$. Its inverse on the source is a one-site projection.
* For every finite $F\subset\mathbb Z$, the stationary law of $U$ is the unique stationary law with its restriction to $S\setminus F$. Moreover, that restriction almost surely determines the entire realization.

The two conclusions about determination are logically different. To obtain uniqueness among stationary laws we must also force the decoding identities on every competitor.

### Scales and the coding rule

Choose integers $g_n$ with $|g_n|\le n$ so each integer occurs infinitely often. Put $s_0=L_0=0$, $D_0=1$, $D_1=100$. Having fixed $D_n$, choose an integer $s_n>s_{n-1}$, and set

$$
b_n=s_n-s_{n-1},\qquad L_n=n^2 2^{s_n},\qquad
D_{n+1}=10(s_nD_n+L_{n-1}D_{n-1}+n+1).
$$

Choose $s_n$ large enough that

$$
2^{-s_n}\phi(L_nD_n)\le 2^{-n},\qquad
2^{-s_n}D_{n+1}\le 2^{-n}. \tag{2}
$$

This is possible since $2^{-s_n}L_nD_n=n^2D_n$ is fixed at this step and $D_{n+1}$ grows only linearly in $s_n$.

Use marker offsets $a_{s_{n-1}+r}=rD_n$ for $1\le r\le b_n$. They increase strictly and their successive gaps tend to infinity. Write $A=\{a_j:j\ge1\}$. For iid fair bits $M_x$ set

$$
N_x=\min\{j\ge1:M_{x+a_j}=1\}.
$$

It is finite almost surely at every site. When $N_x=s_n$ set

$$
P_x=\bigoplus_{k=0}^{L_n} M_{x-kD_n}, \tag{3}
$$

where $\oplus$ is addition modulo two. At other stopping indices put $P_x=0$. Our process is $U_x=(M_x,P_x)$. It is stationary and isomorphic by projection to the iid source, with entropy one bit per site and mixing of all orders.

One may take $R=a_{N_0}$ except at $N_0=s_n$, where $R=L_nD_n$. The mean cost of finding the first marker is finite, since

$$
\mathbb E a_{N_0}
=\sum_n 2^{-s_{n-1}}D_n\sum_{r=1}^{b_n}r\,2^{-r}
\le 2\sum_n2^{-s_{n-1}}D_n<\infty
$$

by (2). Now $\phi(t)\le C(1+t)$ and the exceptional stops contribute at most $\sum_n 2^{-s_n}\phi(L_nD_n)<\infty$. This proves the moment bound.

### The sparse observing set

For each $n$ include the following sites in $S_n$ and no others,

$$
\begin{aligned}
&g_n+kD_n &&(1\le |k|\le L_n+1),\\
&g_n+qD_n+a_j &&(1\le q\le L_n+1,\ 1\le j\le s_n).
\end{aligned}
$$

Put $S=\bigcup_{n\ge1}S_n$. Every stage omits its target $g_n$. The extra probe $q=L_n+1$ will enforce the full parity identity.

We check uniform sparsity. The set $\{0\}\cup A$ has zero upper Banach density since consecutive gaps diverge. Each stage is a union of clusters based at nonzero multiples of $D_n$ translated by $g_n$. Each cluster consists of its base and possibly some offsets from $\{a_j:j\le s_{n-1}\}$. The later offsets are themselves multiples of $D_n$ and just add further bases. Cluster diameters are at most $D_n/10$ and gaps between clusters are at least $9D_n/10$. Every point of stage $n$ has absolute value between $D_n-n$ and $3L_nD_n$. Because $D_{n+2}\ge10L_nD_n$, stages of the same parity of $n$ are separated by gaps tending to infinity.

For any $\epsilon>0$, each cluster meets any interval of length $m$ in at most $\epsilon m+C_\epsilon$ sites by the density property of $\{0\}\cup A$. In either parity class discard a finite initial segment so gaps between successive cluster intervals exceed $C_\epsilon/\epsilon+1$. For an interval of length $m$, sum the cluster estimate on its intersections with these disjoint cluster intervals. The sum of intersection lengths is at most $m$ and the number of intersections at most $1+m\epsilon/C_\epsilon$, taking $C_\epsilon\ge1$. The discarded stages are finite. Letting $m$ tend to infinity and then $\epsilon$ to zero proves zero upper Banach density.

### Reading the omitted bit

At each stage consider the $L_n$ probes $x_q=g_n+qD_n$ for $1\le q\le L_n$. Their success events $N_{x_q}=s_n$ are visible on $S_n$ and have probability $2^{-s_n}$.

These events have pairwise nonpositive covariance. Indeed the last block of marker tests at probe $q$ reads the sites with grid indices $q+1,\dots,q+b_n$. If two such blocks overlap, the final one-bit of the earlier block conflicts with a required zero of the later block. If they are disjoint, the full marker tests are disjoint. All marker offsets from blocks strictly before $n$ are strictly between $0$ and $D_n/10$, hence off this grid and distinct across probes.

The success count has mean $n^2$ and variance at most $n^2$. The probability of no success is at most $1/n^2$. By the first Borel–Cantelli lemma almost surely all sufficiently late stages succeed. For a successful probe all terms of (3) except $M_{g_n}$ are directly observed on $S_n$, as is its left side. Thus one recovers $M_{g_n}$. Every integer is targeted infinitely often, and each finite deletion loses only finitely many stages. This reconstructs all of $M$, and then all of $U$.

### Uniqueness among stationary laws

Fix finite $F$ and let another stationary process $(M',P')$ have the same law on $S\setminus F$. At each sufficiently late stage, the entire implication

$$
N_x=s_n\ \Longrightarrow\ P_x=\bigoplus_{k=0}^{L_n}M_{x-kD_n}
$$

is visible at $x=g_n+(L_n+1)D_n$. In fact all bit indices on the right now have positive grid index, and the stopping event uses only the displayed marker tests. Equality in law imposes the implication there for the primed process. Stationarity imposes it at every site almost surely, simultaneously over the countably many sites and sufficiently late stages.

The success events and the decoded bits are functions of the restriction alone. Almost surely the eventual successful probes therefore recover all of $M'$ by the very same rule. In particular $M'$ has the iid law. Choose any fixed $x\in S\setminus F$. The joint law of $P'_x$ and the entire reconstructed $M'$ agrees with that of $P_x$ and $M$. Hence the complete coding rule, including small indices and dummy outputs, holds at $x$ almost surely. Stationarity propagates this to all sites, proving uniqueness.

For example, one can take $\phi(t)=t/\log(2+t)$ to obtain a single process with every radius moment of order strictly below one. Theorem 1 precludes even a different representation of this law by a finite-alphabet finite-range Markov field with almost surely finitely many readers at every input site.

## 3. A necessary radius cost for each fixed observing set

There is a reason for choosing $S$ after the moment function in Theorem 2. For any fixed infinite $S\subseteq\mathbb Z$ put

$$
w_S(t)=|S\cap[-t,t]|.
$$

For a finitary coding of iid input with coding radius $R$, if $\mathbb E w_S(R)<\infty$ then the completed tail of the output on $S$ is trivial. This tail is the intersection over finite deletions of the completed sigma fields of the remaining observations.

Indeed, resample the input at any finite set $I$ independently. The expected number of old coding windows centered in $S$ that meet $I$ is at most

$$
\sum_{i\in I}\mathbb E|S\cap[i-R,i+R]|
\le\sum_{i\in I}(\mathbb E w_S(R)+2|i|)<\infty.
$$

All other observed symbols stay unchanged since their original certificates are intact. For a tail event choose a representative after each of the countably many finite deletions. Almost surely the representatives agree on the original sample and also on the resampled one, separately. Delete the finitely many sites of disagreement to see that the event is unchanged by resampling. Given the input outside $I$ the two indicators are conditionally independent copies, so their equality implies that their conditional variance vanishes. Thus the event belongs to the completed exterior field for every finite $I$, and is trivial by independence. The same argument works whenever each input site almost surely has only finitely many readers in $S$.

For a set of zero upper Banach density, $w_S(t)=o(t)$. Hence no one such set can support the full tail recovery of Theorem 2 for every prescribed sublinear moment. For comparison, [Ornstein and Weiss](https://doi.org/10.1007/BF02760793) study bilateral determination using both remote tails. Here recovery survives restriction to one sparse set, and Theorem 2 also identifies the law among stationary competitors.

## Related questions

For prediction from a set of times in zero-entropy processes see [Chandgotia and Weiss, *Predictive sets*](https://arxiv.org/abs/1911.04935). Theorem 2 fixes a positive-entropy law and determines it among all stationary competitors. For the role of coding volume and adaptive queries in reconstruction of observables in spin systems see [*Sparse reconstruction in spin systems II*, Section 4](https://doi.org/10.1007/s00440-025-01395-4). Theorems 1 and 2 concern equality of whole restriction laws on infinite sets.
