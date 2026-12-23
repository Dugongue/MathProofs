# Tight order for coloring hyperedges of polynomial face codegree

Let $F(d,r)$ be the largest number of colors needed to color the edges of a finite simple $d$-uniform hypergraph subject to two conditions. Each $(d-1)$-set belongs to at most $r$ edges, and edges sharing a $(d-1)$-set must receive different colors. We call the $(d-1)$-sets faces.

**Theorem.** For every fixed real $C\ge1$, uniformly over integers $d\le r\le d^C$ as $d\to\infty$,

$$
\left(\frac{1}{2(C+1)}-o(1)\right)\frac{dr}{\log d}
\ \le\ F(d,r)\ \le\ O\left(\frac{dr}{\log d}\right).
$$

In particular the ratio to the bound $r+d-1$ proposed in [Rosenfeld’s question](https://www.openproblemgarden.org/op/a_generalization_of_vizings_theorem) is unbounded. All logarithms are natural.

## Upper bound

In the graph whose vertices are hyperedges and whose adjacency means sharing a face, the maximum degree is at most $\Delta=d(r-1)$. Around a hyperedge $A$ write each neighbor as $A-x+y$ with $x\in A$ and $y\notin A$. Two such neighbors are adjacent precisely when their removed elements agree or their added elements agree. The degree within this neighborhood is therefore at most $(r-2)+(d-1)$. Each neighborhood spans at most $\Delta(r+d-3)/2\le\Delta^2/d$ edges. [Alon, Krivelevich and Sudakov, Theorem 1.1](https://www.tau.ac.il/~nogaa/PDFS/logf4.pdf) gives the upper bound. If the actual maximum degree is smaller, adjoin a disjoint star of degree $\Delta$ before applying the theorem.

## Counting packings of a fixed density

For the counting argument fix $d\ge2$ and take $n\to\infty$. Write

$$
M=\binom n{d-1},\qquad D=n-d+1 .
$$

Let $\mathcal A$ be the auxiliary hypergraph on the $M$ faces of $[n]$ whose edges are the boundaries of $d$-sets, each boundary consisting of all $d$ faces in that set. It is $D$-regular and linear, meaning two distinct edges meet in at most one vertex. Color classes are matchings in $\mathcal A$.

**Lemma.** Let $N_t$ count matchings of size $t$ in $\mathcal A$, where $q=dt/M$ tends to a fixed number in $(0,1)$. Then

$$
\log N_t\le M\left(-(1-q)\log(1-q)
 +\frac qd\left(\log(D/q)-(d-1)\right)+o(1)\right).
\tag{1}
$$

The proof uses a weighted form of the random-order entropy argument in [Luria, Theorem 3.1](https://arxiv.org/abs/1705.05225). To control the weights we reveal the coverage of all faces touching a small random set of labels. Each new label reveals all but one face of any boundary containing that label. This allows a bound treating coverage on a random boundary as approximately independent after conditioning.

### Revealing coverage

Use $\log 0=-\infty$ and assume $N_t>0$. Choose a uniform matching $X$ of size $t$. Write $Y_v$ for the indicator that face $v$ is covered, $Y=(Y_v)_v$, and $U=\{v:Y_v=1\}$. Denote entropy by $H$ and write $h(z)=-z\log z-(1-z)\log(1-z)$ with the usual continuous endpoint values.

Choose $m=\lfloor\sqrt n\rfloor$ independent uniform labels from $[n]$ with replacement, independently of $X$. Let $\mathcal G_j$ reveal the first $j$ labels and all $Y_v$ for faces containing any of these labels. Independently choose $J$ uniformly from $0,\ldots,m-1$ and set $\mathcal G=(J,\mathcal G_J)$ and $p_v=\mathbb E[Y_v\mid\mathcal G]$. At most $m\binom{n-1}{d-2}=o(M)$ indicators are revealed. By conditioning first on the independently chosen labels and $J$, then applying the chain rule and subadditivity,

$$
H(Y)\le o(M)+\sum_v\mathbb E h(p_v).
\tag{2}
$$

We claim that, averaged over a uniform auxiliary edge $e$ independent of the experiment,

$$
\mathbb E_{e}\mathbb E\left|
\mathbb E\left[\prod_{v\in e}Y_v\ \middle|\ \mathcal G\right]
-\prod_{v\in e}p_v\right|=o(1).
\tag{3}
$$

Indeed write $p_{v,j}=\mathbb E[Y_v\mid\mathcal G_j]$. For each fixed $v$, orthogonality of successive conditional expectation increments gives

$$
\mathbb E(p_{v,J+1}-p_{v,J})^2
=\frac{\mathbb E p_{v,m}^2-\mathbb E p_{v,0}^2}{m}\le \frac1m .
$$

The next label $i$ after stage $J$ is independent of $(X,\mathcal G)$. Choose $v$ uniformly and independently, and restrict to $i\notin v$, an event of probability $D/n$. The boundary $e$ of $v\cup\{i\}$ with distinguished face $v$ is then a uniform edge with a uniform distinguished face. Every other face of $e$ contains $i$, so its indicator is revealed at the next stage. For this fixed pair $v,i$ and any subset $S\subseteq e\setminus\{v\}$ we have, conditionally on $\mathcal G$ and the next label $i$,

$$
\left|\mathbb E\left[(Y_v-p_v)\prod_{u\in S}Y_u\ \middle|\ \mathcal G,i\right]\right|
\le \mathbb E\left[|p_{v,J+1}-p_{v,J}|\ \middle|\ \mathcal G,i\right]
$$

by first taking the conditional expectation at stage $J+1$. On the left, with $v,i,S$ fixed, the conditioning on the next label may be dropped by independence. The mean right side under this sampling is at most $\sqrt{n/(Dm)}$ by Cauchy–Schwarz. Order the faces of a random edge uniformly and replace their indicators one at a time by their conditional means in the product. Each position has the distinguished-face distribution just considered. The bound holds for every choice of the other unreplaced positions and the already replaced factors lie in $[0,1]$. Thus the mean absolute difference is at most $d\sqrt{n/(Dm)}$, proving (3).

### Weighted matching entropy

Fix $0<\epsilon<1$, put $a_v=\max(p_v,\epsilon)$ and give edge $e$ weight $w_e=\prod_{v\in e}a_v^{-1}$. In particular $w_e\le\epsilon^{-d}$. For $v\in U$ put

$$
D_v=\sum_{\substack{e\ni v\\ e\subseteq U}}w_e .
$$

By (3), since the weights are measurable given $\mathcal G$ and $w_e\prod_{v\in e}p_v\le1$,

$$
\mathbb E\sum_{v\in U}D_v
=d\sum_{e\in\mathcal A}\mathbb E\left[w_e\prod_{v\in e}Y_v\right]
\le MD(1+o(1)).
\tag{4}
$$

Condition on $Y,\mathcal G$. Expose the matching edge at each covered vertex in decreasing order of independent uniform priorities in $[0,1]$. A vertex already in an exposed edge contributes no entropy. Otherwise the possible edges belong to the available set of edges inside $U$ through the vertex disjoint from all exposed edges. For a choice of edge $E$ among available edges, its conditional entropy is bounded by

$$
\log\sum_{e\ \mathrm{available}}w_e-\mathbb E[\log w_E\mid\text{history}],
$$

by comparing its law with probabilities proportional to the weights. In the chain rule the subtracted terms count each matching edge once in expectation. Their net signed contribution is $\sum_{v\in U}\log a_v$.

For the first terms, fix the matching and the priority $x$ of $v$. The chance that $v$ comes first in its edge is $x^{d-1}$. Conditional on this event the matching edge is available. Each alternative edge through $v$ meets $d-1$ other distinct matching edges by linearity. It is available precisely if all $d(d-1)$ priorities in these edges are below $x$, an event of probability $x^{d(d-1)}$. Hence the conditional expected available weight is at most $\epsilon^{-d}+x^{d(d-1)}D_v$. Jensen’s inequality and $y=x^d$ give

$$
H(X\mid Y,\mathcal G)\le
\mathbb E\left[
\frac1d\sum_{v\in U}\int_0^1
\log(\epsilon^{-d}+y^{d-1}D_v)\,dy
+\sum_{v\in U}\log a_v
\right].
$$

Average over a uniform member of $U$ and the experiment. Since $|U|=qM$ deterministically, (4) and concavity bound the integral term by

$$
\frac{qM}{d}\int_0^1\log\left(\epsilon^{-d}
+y^{d-1}(D/q)(1+o(1))\right)\,dy
=\frac{qM}{d}\big(\log(D/q)-(d-1)+o(1)\big).
$$

After subtracting $\log(D/q)$, dominated convergence applies using a constant plus $(d-1)|\log y|$ for fixed $\epsilon,d$.

Given $Y$, the extra information in $\mathcal G$ comes from independent choices, so $H(X\mid Y)=H(X\mid Y,\mathcal G)$. Moreover $\mathbb E\sum_{v\in U}\log a_v=\sum_v\mathbb E[p_v\log a_v]$. Combining with (2) in $H(X)=H(Y)+H(X\mid Y)$, use

$$
h(p)+p\log\max(p,\epsilon)
\le -(1-p)\log(1-p)+\epsilon/e .
$$

This follows by maximizing $p\log(\epsilon/p)$ for $p\le\epsilon$. The first term on the right is concave in $p$, and $\sum_v p_v=qM$. Jensen’s inequality proves (1) with an extra $\epsilon/e$ inside the parentheses. Taking the upper limit as $n\to\infty$ and then letting $\epsilon\downarrow0$ proves the lemma.

## Random selection and deletion

For each large fixed $d$ and $d\le r\le d^C$ put

$$
\lambda=r(1-d^{-1/4}),\qquad
b=\frac{2(C+1)\log d}{d},\qquad t=\lceil bM/d\rceil .
$$

Retain each $d$-set independently with probability $\lambda/D$ for sufficiently large $n$. Apply (1) to $N_t(\lambda/D)^t$. The upper limit of the logarithm of this expected number of retained matchings divided by $M$ is at most

$$
-(1-b)\log(1-b)-b+\frac bd(1+\log(\lambda/b)).
$$

Since $-(1-b)\log(1-b)\le b-b^2/2$ and

$$
1+\log(\lambda/b)
\le 1+(C+1)\log d-\log(2(C+1)\log d)<bd/2
$$

for sufficiently large $d$, the probability of a retained matching of size $t$ is at most $\exp(-cM)$ for some $c>0$ depending on the fixed parameters.

Delete every retained edge touching a face of retained codegree greater than $r$. Given that one edge is retained, the number of other edges at any of its faces has distribution $\operatorname{Bin}(D-1,\lambda/D)$. The probability of at least $r$ others is at most $\exp(-(r-\lambda)^2/(2r))$ by the exponential moment bound with parameter $\log(r/\lambda)$. A union bound over the $d$ faces leaves expected edge count at least

$$
\frac{\lambda M}{d}\left(1-d\exp(-r/(2\sqrt d))\right).
$$

The exceptional event of a size-$t$ matching before deletion contributes at most $\binom nd\exp(-cM)=o(M)$ to this expectation. Thus for sufficiently large $n$ some outcome outside that event retains at least $(1-o_d(1))rM/d$ edges, uniformly since $r\ge d$ and we may choose $n$ separately for each $d,r$. Each color class has fewer than $bM/d$ edges. Division proves the lower bound and completes the proof. $\square$
