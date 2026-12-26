# Rigidity of Kneser representations and undecidable attainment at every rational value above two

**Theorem 1.** Fix any rational $q>2$. There is an effective family of finite simple graphs $G$ with fractional Haemers bound $\mathcal H_f(G;k)=q$ simultaneously over every field $k$ of characteristic different from two, and with complex projective rank $\xi_f(\overline G)=q$. It is undecidable whether these infima are attained. For each graph either they are all attained in a common block length or none is attained. The minimum fitting rank at block length $l$ is $ql+O_G(1)$.

The endpoint two is different. If either parameter is at most two then the complement of $G$ is bipartite and the infimum is attained, as proved by the odd cycle argument in [the ratio-three case](../HaemersThreeAttainment/README.md).

Our main structural result covers all Kneser graphs with more than twice as many labels as the subset size. It strengthens [the odd Kneser case](../HaemersNearTwo/README.md). The proof uses concavity of consecutive span dimensions and an algebraic splitting of projection differences. It needs neither positivity nor division by the subset size.

## 1. Optimal Kneser representations

A representation of type $(n,l)$ of a graph $H$ over $k$ assigns rank-$l$ idempotents on $k^n$ to the vertices, with both products zero on each edge. For fixed $l$ the least $n$ is the minimum rank of a fitting matrix of $\overline H$, having diagonal blocks $I_l$ and zero blocks on edges of $H$. Indeed a rank factorization gives the idempotents by multiplying the column block by the row block at each vertex. Conversely factor each idempotent through its image. The infimum of $n/l$ is $\mathcal H_f(\overline H;k)$. With complex orthogonal projections it is $\xi_f(H)$.

Let $K(N,m)$ be the graph on $m$-subsets of $[N]$ with disjointness edges.

**Theorem 2.** Suppose $N>2m$ and $m\ge1$. Every representation of $K(N,m)$ over any field satisfies $n/l\ge N/m$. Equality holds precisely for common coordinate representations. There is a decomposition into $N$ summands of a common dimension $d$, and every idempotent $P_S$ is the coordinate projection corresponding to its subset $S$. Thus $n=Nd$ and $l=md$ **even without coprimality**. The decomposition is orthogonal for orthogonal representations.

### 1.1. Consecutive spans

For $m=1$ the graph is complete and the result is immediate. Assume $m\ge2$. Choose any cyclic order of the $N$ labels and write $U_i$ for the image associated to the window of $m$ consecutive labels starting at position $i$. Let $f(t)$ be the average dimension of a sum of $t$ consecutive spaces $U_i$ over the starting positions. Submodularity of dimension gives
$$
2f(t)\ge f(t-1)+f(t+1)
$$
by considering two consecutive strings of length $t$ shifted by one. Their intersection contains the common string.

Write $N=am+b$ with $0\le b<m$. Put $T=(a-1)m+1$ and $s=N-2m+1$. We have $1<s<T$ and
$$
f(1)=l,\qquad f(T)\ge al,\qquad f(s)\le n-l.
$$
Indeed the longer string contains $a$ disjoint windows at spacing $m$. The shorter string occupies $N-m$ consecutive labels and all its images are in the kernel for the complementary window. Concavity yields
$$
n-l\ge f(s)\ge l+\frac{s-1}{T-1}(a-1)l
=\frac{N-m}{m}l.
$$

At equality, $f(T)=al$ and $f$ is affine throughout $[1,T]$, since equality with the chord occurs at an interior point. In particular $f(m+1)=2l$. Each such string contains two disjoint endpoint windows, so the dimension of **every** such span is exactly $2l$.

Let $S,T'$ be disjoint $m$-sets. For every $m$-set $D$ in their union we may order $S$ and then $T'$ consecutively so that $D$ occurs as an intervening window. The preceding argument applies to this order and shows
$$
\operatorname{im} P_D\subseteq\operatorname{im}(P_S+P_{T'}).
$$
Applying the same argument to the transposed representation gives the dual inclusion of row spaces. Thus $P_S+P_{T'}$ depends only on the union. Indeed any other complementary pair inside the union gives an idempotent of the same rank $2l$ with the same image and kernel.

### 1.2. A difference independent of the other labels

For distinct labels $i,j$ put
$$
D_{ij}=P_{B\cup\{i\}}-P_{B\cup\{j\}},
$$
where $B$ is any $(m-1)$-set avoiding both labels. Disjoint choices of $B$ give the same difference by swapping $i,j$ between complementary sets of the same union. Any two choices can be joined by disjointness steps. Indeed single exchanges connect them, and for choices differing by one exchange there is room for a common disjoint $(m-1)$-set among the $N-2$ labels. Thus $D_{ij}$ is well defined. Common bases also give $D_{ij}+D_{jk}=D_{ik}$ for distinct indices.

If $S$ contains neither $i$ nor $j$, choose $B$ disjoint from $S$ to obtain
$$
P_SD_{ij}=D_{ij}P_S=0.
$$
If $S$ contains both labels, take a disjoint $m$-set $T'$. Using $B=S\setminus\{i,j\}$ enlarged by one label of $T'$, both sets in the difference lie in the union. Hence its projection $P_S+P_{T'}$ acts as identity on the difference on both sides. Since $P_{T'}$ kills the difference,
$$
P_SD_{ij}=D_{ij}P_S=D_{ij}.
$$
For four distinct labels $D_{ij}D_{kh}=0$, by writing the first difference with base avoiding $k,h$. Such a base exists since $N-4\ge m-1$.

### 1.3. Extracting the individual coordinates

Define
$$
E_i=D_{ij}D_{ik}
$$
for distinct $i,j,k$. This does not depend on the auxiliary labels. Changing one at a time alters the product by a product of differences on disjoint pairs, which vanishes. The ordered pairs $(j,k)$ of distinct auxiliary labels are connected under these changes since there are at least three choices. This also allows reversal of the factors.

For a set $S$ containing $i$, choose $j\in S$ different from $i$. For $S$ omitting $i$, choose $j$ outside $S$ different from $i$. The preceding identities and reversal give
$$
P_SE_i=E_iP_S=\mathbf 1_{\{i\in S\}}E_i .
$$
Consequently $D_{ij}E_i=E_i$ and $E_i^2=E_i$. Different $E_i$ annihilate one another since some $S$ separates their labels.

To see there is no leftover part, put $R_S=P_S-\sum_{i\in S}E_i$. These are idempotents, annihilating each other on disjoint sets and supported on the complement of $\sum_iE_i$. The differences for this remaining family are the restrictions of the $D_{ij}$ to that complement. All pairwise products of restricted differences vanish. For disjoint index pairs this was proved above, and for a single shared label the product is up to sign the corresponding $E_i$ before restriction. For repeated pairs use
$$
D_{ij}^2=D_{ij}(D_{ik}+D_{kj})=E_i+E_j .
$$
Now $R_S-R_{T'}$ is a sum of restricted differences by exchanging labels. For disjoint $S,T'$ its square is therefore zero, but also equals $R_S+R_{T'}$. Multiplication by $R_S$ yields $R_S=0$.

It follows that the sum of the ranks of $E_i$ on every $m$-set equals $l$. Single exchanges give a common integer rank $d$, so $l=md$ and $n=Nd$. Their images fill the ambient space. In the orthogonal case the $E_i$ are self-adjoint by the reversal identity. Conversely the coordinate representations realize equality. $\square$


## 2. A transfer for all rational ratios above two

Choose $N,m$ with $N/m=q$, $m\ge2$ and $N\ge2m+2$ by scaling as necessary. We prove the following for any graph $X$. The constructed graph $H$ contains $K(N,m)$ and satisfies
$$
H\text{ has type }(Nd,md)
\quad\Longleftrightarrow\quad
X\text{ has type }(3d,d)
$$
for each positive $d$. Also type $(3d+c,d)$ for $X$ implies type $(Nd+c,md)$ for $H$ whenever $c\ge0$. All assertions preserve the orthogonal version.

Choose three active labels $A\subset [N]$ and denote the other labels by $B$. For each vertex $v$ of $X$ add vertices
$$
U_{v,P}\quad(P\subset B,\ |P|=m-1),\qquad
W_{v,Q}\quad(Q\subset B,\ |Q|=m-2).
$$
Join each $U_{v,P}$ to every Kneser vertex disjoint from $A\cup P$. Use the same rule with $A\cup Q$ for $W_{v,Q}$. Join $U_{v,P}$ to $W_{v,Q}$ when $P,Q$ are disjoint. For every edge $vw$ in $X$ join $U_{v,P}$ to $U_{w,P'}$ whenever $P,P'$ are disjoint. This defines $H$.

At exact ratio use Theorem 2 and identify sets of labels with their coordinate subspaces. The complement of $A\cup P$ has size at least $m$, so its $m$-subsets cover the complement. The Kneser adjacencies therefore force $U_{v,P}$ to be supported on $A\oplus P$ on both sides. Similarly $W_{v,Q}$ is supported on $A\oplus Q$. Suppress $v$ temporarily and fix disjoint $P,Q$.

The projection of $\operatorname{im}U_P$ to $A$ has dimension at least $d$. Meanwhile $\ker W_Q$ intersects $A$ in dimension at most $d$, since its kernel inside $A\oplus Q$ has dimension exactly $d$. The projected image lies in this intersection because $W_QU_P=0$ and $W_Q$ kills $P$. Thus equality holds and $\operatorname{im}U_P$ contains all of $P$. Applying this also to transposes shows $U_P$ is identity on $P$ plus a rank-$d$ idempotent $p$ on $A$. In the reverse direction $\operatorname{im}W_Q$ projects into $\ker p$ on $A$, of dimension $2d$, and has dimension $md$. Thus it contains $Q$, and the transpose gives the dual inclusion. The two products on $A$ force $W_Q$ to be identity on $Q$ plus $I_A-p$ on $A$.

Every $P$ has a disjoint $Q$, and any two $P$ differing by one exchange have a common disjoint $Q$ since $|B|\ge2m-1$. Hence the idempotent $p=p_v$ does not depend on $P$. Disjoint pairs $P,P'$ of size $m-1$ exist, so the edges between different vertex families give $p_vp_w=p_wp_v=0$ on edges of $X$.

Conversely start with a type $(3d+c,d)$ representation on a space $V$. Choose three coordinate summands of dimension $d$ in $V$, and add $N-3$ more summands for $B$. Use the coordinate representation on these $N$ summands for the Kneser vertices, leaving $c$ dimensions unused by them. Write $p_v$ for the given idempotents. In $V$ choose a rank-$2d$ idempotent $L_v$ annihilating $p_v$ in both orders by splitting its kernel. Set
$$
U_{v,P}=I_P\oplus p_v,\qquad W_{v,Q}=I_Q\oplus L_v,
$$
extended by zero. All required incidences hold, and orthogonal choices are possible for orthogonal inputs.

## 3. The decision consequence

Use for $X$ the complement of the graphs from [the ratio-three theorem](../HaemersThreeAttainment/README.md). The cited proof gives type $(3d+O_X(1),d)$ for every $d$, with the orthogonal version as well. Exact type $(3d,d)$ either holds at a common $d$ in all the indicated settings or never holds, and deciding which case occurs is undecidable.

Take $G=\overline H$ from Section 2. The Kneser subgraph forces ratio at least $q$. For arbitrary $l$ extend from $d=\lceil l/m\rceil$ and then restrict each rank-$md$ image to dimension $l$, projecting onto that subspace after the old idempotent. This preserves both zero products on each edge. Thus
$$
ql\le h_l(G;k)\le N\lceil l/m\rceil+O_X(1),
$$
where $h_l$ is the fitting rank. The same construction gives the projective rank upper bound in the limit. At equality Theorem 2 forces $m\mid l$, including when $N,m$ have a common divisor. The transfer now identifies the attaining lengths with exactly $m$ times those of the ratio-three input. This proves Theorem 1. $\square$

The characteristic restriction comes only from the undecidable input. Kneser rigidity and the transfer are valid without it.
