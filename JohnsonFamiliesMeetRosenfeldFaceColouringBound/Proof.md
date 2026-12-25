# Johnson families meeting Rosenfeld's face-colouring bound, and a first-moment barrier

## 1. Setting

Let $d\ge2$ and let $\mathcal B$ be a finite family of distinct $d$-element subsets (*blocks*) of a finite set. A *face* is a $(d-1)$-subset of a block; its *degree* is the number of blocks containing it. Let $G(\mathcal B)$ be the graph on $\mathcal B$ in which two blocks are adjacent if and only if they share a face, i.e. $|S\cap T|=d-1$. Put
$$F(d,r)=\max\{\chi(G(\mathcal B)) : \text{all face degrees of }\mathcal B\text{ are at most } r\}.$$
M. Rosenfeld (*A generalization of Vizing's theorem?*, Open Problem Garden, 2007) asked whether $F(d,r)\le r+d-1$. For $d=2$, $G(\mathcal B)$ is the line graph of a simple graph of maximum degree $r$, and the bound is Vizing's theorem. The preprint *Coloring hyperedges that share a face* (Hexagon 2612.06965) obtains failures of the bound for every $d\ge6$ (we do not re-examine those proofs), and asks about uniformities $3$, $4$, $5$.

We write $J(n,d)$ for the family of all $d$-subsets of an $n$-set; its face degree is $n-d+1$, and $G(J(n,d))$ is the Johnson graph.

## 2. Elementary facts

**Lemma 2.1 (sum colouring).** If $\mathcal B$ is a family of $d$-subsets of $\mathbb Z/n$, then $c(S)=\sum_{x\in S}x\bmod n$ is a proper colouring of $G(\mathcal B)$. Hence $\chi(G(\mathcal B))\le n$.

*Proof.* This is Theorem 2.2 of the package *Rosenfeld's face-colouring bound on small ground sets and for sliced families*, where it is proved: adjacent blocks differ in exactly one element, so their sums modulo $n$ differ. ∎

In particular $\chi(G(J(n,d)))\le n=(n-d+1)+d-1$, so complete families never violate Rosenfeld's bound, and they attain it exactly when $\chi(G(J(n,d)))=n$.

**Lemma 2.2 (complements).** $S\mapsto [n]\smallsetminus S$ is an isomorphism $G(J(n,d))\cong G(J(n,n-d))$.

*Proof.* $|S\cap T|=d-1$ if and only if $|S^c\cap T^c|=n-2d+(d-1)=(n-d)-1$. ∎

**Lemma 2.3 (cliques).** Every clique of $G(\mathcal B)$ consists either of blocks containing one common face or of $d$-subsets of one $(d+1)$-set. Hence $\omega(G(\mathcal B))\le\max(r,d+1)$.

*Proof.* Let $S_1,S_2,S_3$ be pairwise adjacent with $S_1\cap S_2=F_{12}\ne F_{13}=S_1\cap S_3$. Write $S_2=F_{12}\cup\{x\}$, $S_3=F_{13}\cup\{y\}$ with $x,y\notin S_1$. Then $S_2\cap S_3=(F_{12}\cap F_{13})\cup(\{x\}\cap\{y\})$, and $|F_{12}\cap F_{13}|=d-2$, so $x=y$ and $S_1,S_2,S_3\subseteq S_1\cup\{x\}$. If $S_1\cap S_2=S_1\cap S_3=F$, then $F\subseteq S_2\cap S_3$, so all three contain $F$.

Now let $Q$ be a clique with $S_1,S_2\in Q$, $F=S_1\cap S_2$, $U=S_1\cup S_2$. If every member of $Q$ contains $F$ we are done. Otherwise some $S_3\in Q$ does not contain $F$, so $S_3\subseteq U$ by the first paragraph, and $F'=S_1\cap S_3\ne F$. Let $S_4\in Q$. Applying the first paragraph to $S_1,S_2,S_4$: either $S_4\subseteq U$, or $S_4\supseteq F$. In the second case apply it to $S_1,S_3,S_4$: either $S_4\subseteq S_1\cup S_3=U$, or $S_4\supseteq F\cup F'=S_1$, i.e. $S_4=S_1\subseteq U$. So $Q\subseteq\binom U d$. ∎

**Proposition 2.4.** $F(d,2)=d+1$, and $F(d,r)\le d(r-1)$ for $r\ge3$.

*Proof.* A block has $d$ faces, each lying in at most $r-1$ further blocks, so $\Delta(G(\mathcal B))\le d(r-1)$. For $r=2$, greedy colouring gives $\chi\le d+1$, and $J(d+1,d)$ (a clique on $d+1$ blocks with face degree $2$) attains it. For $r\ge3$, if $\Delta(G)<d(r-1)$ greedy colouring suffices; if $\Delta(G)=d(r-1)\ge4$, Brooks' theorem gives $\chi\le\Delta$ unless some component is a complete graph on $\Delta+1$ vertices, which is impossible because cliques have at most $\max(r,d+1)<d(r-1)+1$ vertices (Lemma 2.3). ∎

## 3. Johnson families attaining $r+d-1$

**Proposition 3.1.** For odd $d$, the family $J(d+2,d)$ has face degree $3$ and $\chi(G(J(d+2,d)))=d+2$.

*Proof.* By Lemma 2.2, $G(J(d+2,d))\cong G(J(d+2,2))$, the line graph of $K_{d+2}$. A colour class is a matching of $K_{d+2}$, of size at most $(d+1)/2$ since $d+2$ is odd, and there are $\binom{d+2}2$ edges; so at least $d+2$ colours are needed, and $d+2$ suffice by Lemma 2.1. ∎

For a family of triples, a colour class of $G(\mathcal B)$ is a *packing*: a set of triples pairwise meeting in at most one point.

**Theorem 3.2.** If $n\equiv4\pmod6$, then $\chi(G(J(n,3)))=n$.

*Proof.* In a packing, the triples through a fixed point use disjoint pairs of the other $n-1$ points, so there are at most $\lfloor(n-1)/2\rfloor=(n-2)/2$ of them. Hence a packing has at most $\lfloor n(n-2)/6\rfloor$ triples. Since $n(n-2)\equiv4\cdot2\equiv2\pmod6$, this is $(n(n-2)-2)/6$. Therefore
$$\chi\ge\binom n3\Big/\frac{n(n-2)-2}6=\frac{n(n-1)(n-2)}{n(n-2)-2}>n-1,$$
because $n(n-1)(n-2)-(n-1)(n(n-2)-2)=2(n-1)>0$. So $\chi\ge n$, and $\chi\le n$ by Lemma 2.1. ∎

**Theorem 3.3.** $\chi(G(J(6,3)))=6$.

*Proof.* The upper bound is Lemma 2.1. Suppose the $20$ triples of $[6]$ are partitioned into $5$ packings $P_1,\dots,P_5$.

*Step 1: each $P_i$ is a "transversal class".* Through each point there are at most $2$ triples of a packing, so $|P_i|\le4$, hence $|P_i|=4$ for all $i$ and every point lies in exactly $2$ triples of $P_i$. The $4$ triples of $P_i$ cover $12$ distinct pairs; at each point $x$ they cover $4$ of the $5$ pairs at $x$, so the $3$ uncovered pairs form a perfect matching $\mu_i$ of $K_6$. No triple of $P_i$ contains a pair of $\mu_i$, so each triple of $P_i$ is a *transversal* of $\mu_i$ (one point from each of its three pairs). Writing transversals as vectors in $\{0,1\}^3$ (choice of point in each pair), two transversals meet in exactly one point if and only if they differ in exactly two coordinates. Any two triples of $P_i$ meet: the $6$ points each lie in exactly one pair of triples of $P_i$ that intersect there, and two triples meet in at most one point, so the $6$ pairs of triples of $P_i$ are all intersecting. Hence $P_i$ consists of $4$ transversals pairwise differing in two coordinates, i.e. $P_i$ is one of the two parity classes (each of size $4$) of transversals of $\mu_i$.

*Step 2: the $\mu_i$ form a one-factorisation.* A pair $\{x,y\}$ lies in $4$ triples, which lie in $4$ different packings (a packing covers each pair at most once). So $\{x,y\}$ is uncovered in exactly one $P_i$, i.e. lies in exactly one $\mu_i$. Thus $\mu_1,\dots,\mu_5$ partition the edges of $K_6$.

*Step 3: the one-factorisation of $K_6$ is unique.* Let $\{\mu_i\}$ be any one-factorisation. The union of two of its matchings is a union of even cycles of length $\ge4$ on $6$ vertices, hence a hexagon. Relabel so that $\mu_1=\{12,34,56\}$ and $\mu_2=\{23,45,61\}$. The remaining $9$ edges are the diagonals $14,25,36$ and the edges of the triangles $135$ and $246$. A perfect matching inside these $9$ edges uses at most one edge of each triangle. None of $\mu_3,\mu_4,\mu_5$ is the matching $\{14,25,36\}$ of diagonals: otherwise the other two would consist of triangle edges only, and no matching inside a triangle covers its three vertices. So each of $\mu_3,\mu_4,\mu_5$ uses exactly one edge of the triangle $135$; the third vertex of that triangle is then matched by its diagonal, and the two remaining vertices of $246$ by an edge of the triangle $246$. Thus each remaining matching uses exactly one edge of the triangle $135$, one diagonal, and one edge of the triangle $246$, and the choice of the edge in $135$ determines the matching: $\{13,25,46\}$, $\{35,14,26\}$, $\{15,36,24\}$. Hence, up to relabelling of points,
$$\mu_1=\{12,34,56\},\ \mu_2=\{23,45,16\},\ \mu_3=\{13,25,46\},\ \mu_4=\{35,14,26\},\ \mu_5=\{15,36,24\}.$$

*Step 4: the parity classes.* For each $\mu_i$ the two classes of transversals are:

| matching | class $\mathcal C_i$ | class $\mathcal C_i'$ |
|---|---|---|
| $\mu_1$ | $135,146,236,245$ | $136,145,235,246$ |
| $\mu_2$ | $135,124,256,346$ | $246,125,134,356$ |
| $\mu_3$ | $124,156,236,345$ | $234,145,126,356$ |
| $\mu_4$ | $123,346,156,245$ | $125,234,136,456$ |
| $\mu_5$ | $123,146,345,256$ | $235,126,134,456$ |

(Each class is obtained from its first triple by switching an even number of coordinates.) Inspecting the table, each of the $20$ triples lies in exactly two of the ten classes, belonging to two different matchings, and the two classes containing a given triple are either both unprimed or both primed. For instance $123\in\mathcal C_4\cap\mathcal C_5$, $135\in\mathcal C_1\cap\mathcal C_2$, $246\in\mathcal C_1'\cap\mathcal C_2'$, $456\in\mathcal C_4'\cap\mathcal C_5'$; the full list is: $123\,(4,5)$, $124\,(2,3)$, $135\,(1,2)$, $146\,(1,5)$, $156\,(3,4)$, $236\,(1,3)$, $245\,(1,4)$, $256\,(2,5)$, $345\,(3,5)$, $346\,(2,4)$ in unprimed classes, and $125\,(2,4)$, $126\,(3,5)$, $134\,(2,5)$, $136\,(1,4)$, $145\,(1,3)$, $234\,(3,4)$, $235\,(1,5)$, $246\,(1,2)$, $356\,(2,3)$, $456\,(4,5)$ in primed classes. So any two distinct unprimed classes share a triple, and any two distinct primed classes share a triple.

*Step 5: contradiction.* By Steps 1 to 3, after relabelling, each $P_i$ is a class of a different matching $\mu_{\sigma(i)}$, and the five classes are pairwise disjoint. At most one of them is unprimed and at most one is primed, by Step 4. That gives at most two classes, not five. ∎

**Corollary 3.4.** If Rosenfeld's bound holds, then $F(d,r)=r+d-1$ in each of the following cases, and in each case $F(d,r)\ge r+d-1$ holds unconditionally:

1. $r=2$, every $d$ (family $J(d+1,d)$);
2. $r=3$, every odd $d$ (family $J(d+2,d)$);
3. $d=3$, $r=4$ (family $J(6,3)$), and $d=3$, every $r\equiv2\pmod6$ (family $J(r+2,3)$);
4. $r=4$, every $d\equiv1\pmod6$ (family $J(d+3,d)$).

*Proof.* Items 1 and 2 are Proposition 2.4 and Proposition 3.1. In item 3, $J(r+2,3)$ has face degree $r$ and chromatic number $r+2$ by Theorem 3.3 and Theorem 3.2. In item 4, $J(d+3,d)$ has face degree $4$, and by Lemma 2.2 its graph is $G(J(d+3,3))$, which has chromatic number $d+3$ by Theorem 3.2 since $d+3\equiv4\pmod6$. ∎

## 4. A barrier for the first-moment criterion

For integers $K\ge r\ge1$ let $(K)_r=K(K-1)\cdots(K-r+1)$ and
$$\Phi_d(r,K)=\ln\frac{(K)_r}{K^r}+\frac rd\ln K .$$
The quantity $\Phi_d(r,K)$ is the exponent per face in the first-moment count of proper $K$-colourings: in a family with $m$ faces of degree $r$ (hence $rm/d$ blocks), a uniformly random $K$-colouring of the blocks is injective on a given face with probability $(K)_r/K^r$, so heuristically there are about $K^{rm/d}((K)_r/K^r)^m=e^{m\Phi_d(r,K)}$ proper colourings. The preprint cited in Section 1 constructs families with face degrees at most $r$ and chromatic number greater than $K$ under the hypothesis $\Phi_d(r,K)<0$. The next proposition shows that this hypothesis never holds at or above Rosenfeld's value when $d\le5$, and Proposition 4.3 with Corollary 4.4 shows that for every $d$ it can hold at Rosenfeld's value $K=r+d-1$ for at most finitely many $r$. These are statements about the criterion only; they say nothing about whether Rosenfeld's bound holds.

**Proposition 4.1.** Let $d\in\{2,3,4,5\}$, $r\ge1$ and $K\ge r+d-1$. Then $\Phi_d(r,K)>0$; equivalently $(K)_r^{\,d}>K^{r(d-1)}$.

*Proof.* For fixed $r$, $(K)_r/K^r=\prod_{i<r}(1-i/K)$ and $\ln K$ increase with $K$, so it suffices to take $K=r+d-1$, i.e. to show
$$\ln A_d(K)>0,\qquad A_d(K)=\Big(\frac{K!}{(d-1)!}\Big)^{d}K^{-(d-1)(K-d+1)},\qquad K\ge d .$$
Indeed $(K)_r=K!/(d-1)!$ when $K=r+d-1$, and $d\Phi_d(r,K)=\ln\big((K)_r^{\,d}K^{-r(d-1)}\big)=\ln A_d(K)$.

*$d=2$.* Here $A_2(K)=(K!)^2K^{-(K-1)}$ with $K\ge2$. Pairing $j$ with $K+1-j$ gives $(K!)^2=\prod_{j=1}^Kj(K+1-j)$, and $j(K+1-j)-K=(j-1)(K-j)\ge0$ for $1\le j\le K$. Hence $(K!)^2\ge K^K$ and $\ln A_2(K)\ge\ln K>0$.

For $d\in\{3,4,5\}$ we use Robbins' form of Stirling's formula, $\ln K!>K\ln K-K+\tfrac12\ln(2\pi K)$ for $K\ge1$. Substituting (this step is valid for every $d\ge2$ and $K\ge d$),
$$\ln A_d(K)>\psi_d(K):=K\ln K-dK+c_d\ln K+\tfrac d2\ln(2\pi)-d\ln((d-1)!),\qquad c_d=(d-1)^2+\tfrac d2 .$$
We use the elementary bounds $\ln2<0.6932$, $1.0986<\ln3$, $1.3862<\ln4$, $1.6094<\ln5$, $\ln6<1.7918$, $1.8378<\ln(2\pi)$, $2.39<\ln11$, $2.9177<\ln18.5$, $\ln24<3.1781$, $3.3322<\ln28<3.3323$, $3.3672<\ln29$, which follow from standard values of logarithms of small integers.

*$d=3$.* $\psi_3'(K)=\ln K-2+5.5/K$. The function $\ln K+5.5/K$ has its minimum on $K>0$ at $K=5.5$, where it equals $\ln5.5+1>2$; so $\psi_3$ is increasing, and
$$\psi_3(3)=8.5\ln3-9+1.5\ln(2\pi)-3\ln2>9.3381-9+2.7567-2.0796>1.01>0.$$

*$d=4$.* $\psi_4'(K)=\ln K-3+11/K$, whose minimum over $K>0$ is $\ln11-2>0$; so $\psi_4$ is increasing, and
$$\psi_4(4)=15\ln4-16+2\ln(2\pi)-4\ln6>20.793-16+3.6756-7.1672>1.30>0.$$

*$d=5$.* Here $\psi_5(K)=K\ln K-5K+18.5\ln K+\gamma$ with $\gamma=2.5\ln(2\pi)-5\ln24>4.5945-15.8905=-11.2960$, and $\psi_5''(K)=(K-18.5)/K^2$.

On $[5,18.5]$, $\psi_5$ is concave, so its minimum there is at an endpoint:
$$\psi_5(5)=23.5\ln5-25+\gamma>37.8209-25-11.296>1.52,\qquad \psi_5(18.5)=37\ln18.5-92.5+\gamma>107.9549-92.5-11.296>4.15.$$
On $[18.5,\infty)$, $\psi_5$ is convex and $\psi_5'(K)=\ln K-4+18.5/K$ is increasing, with
$$\psi_5'(28)<3.3323-4+0.6608<0,\qquad \psi_5'(29)>3.3672-4+0.6379>0 .$$
So the minimum of $\psi_5$ on $[18.5,\infty)$ is attained at some $K^*\in(28,29)$, and by convexity
$$\psi_5(K^*)\ge\psi_5(28)+\psi_5'(28)(K^*-28)\ge\psi_5(28)-0.0071,$$
using $\psi_5'(28)>3.3322-4+0.6607=-0.0071$. Finally $\psi_5(28)=46.5\ln28-140+\gamma>154.9473-140-11.296>3.65$. Hence $\psi_5>3.6>0$ on $[18.5,\infty)$, and $\psi_5>0$ on $[5,\infty)$. ∎

**Remark 4.2.** The proposition is sharp in $d$: for $d=6$, $r=35$, $K=40$, the upper bound $\ln K!<K\ln K-K+\tfrac12\ln(2\pi K)+\tfrac1{12K}$ gives
$$\ln A_6(40)<65\ln40-240+3\ln(80\pi)+\tfrac1{80}-6\ln120<239.7785-240+16.5804+0.0125-28.7244<-12,$$
using $\ln40<3.6889$, $\ln(80\pi)<5.5268$, $\ln120>4.7874$. So $\Phi_6(35,40)<0$, which is the case used in the cited preprint to show $F(6,35)\ge41$.

For $d\ge6$ the criterion does apply for some $r$, but only for finitely many.

**Proposition 4.3 (every uniformity, large face degree).** Let $d\ge2$ and $r\ge1$ with $r+d-1\ge e^d$, and let $K\ge r+d-1$. Then $\Phi_d(r,K)>0$.

*Proof.* As in the proof of Proposition 4.1 it suffices to take $K=r+d-1$ and to show $\psi_d(K)>0$, since $\ln A_d(K)>\psi_d(K)$ for every $K\ge d$ by Robbins' bound. Now $\ln K\ge d$, so $K\ln K\ge dK$ and $c_d\ln K\ge d\,c_d=d(d-1)^2+\tfrac{d^2}2$. Hence
$$\psi_d(K)\ge d(d-1)^2+\tfrac{d^2}2+\tfrac d2\ln(2\pi)-d\ln((d-1)!)>d\big((d-1)^2-(d-1)\ln(d-1)\big),$$
using $\ln((d-1)!)\le(d-1)\ln(d-1)$. The right side equals $d(d-1)\big((d-1)-\ln(d-1)\big)$, which is positive because $\ln y<y$ for $y\ge1$. ∎

**Corollary 4.4.** For every $d\ge2$, the set of $r\ge1$ with $\Phi_d(r,r+d-1)\le0$ is contained in $\{r:\ r<e^d-d+1\}$; in particular it is finite, and by Proposition 4.1 it is empty for $d\le5$.

*Proof.* If $r\ge e^d-d+1$ then $r+d-1\ge e^d$, and Proposition 4.3 gives $\Phi_d(r,r+d-1)>0$. ∎

So, in each fixed uniformity, the first-moment criterion can certify more than $r+d-1$ colours for at most finitely many face degrees $r$; by Remark 4.2 the set is non-empty for $d=6$.

Proposition 4.1 says that for $d\le5$ the expected number of proper $(r+d-1)$-colourings in the first-moment heuristic is exponentially large in the number of faces, so counterexamples in uniformities $3$, $4$, $5$, if they exist, must come from structure that the first moment does not see. The Johnson families of Section 3 are examples of such structure at $d=3$: there the first moment predicts fewer colours than are needed.
