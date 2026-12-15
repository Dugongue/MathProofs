# When do optimal observation sets force the same geometry at every address?

The finite encoding by shared tables has a version with separate questions for different transcripts. Its optimum still has an exact extremal formula. The new issue is whether a minimizer must use the same pattern at every address.

## 1. An exact correspondence

Use the model and construction of *Exact finite encoding of extremal hypergraph numbers*. Let $\mathcal J$ be a finite nonempty family of nonempty $s$-uniform hypergraphs, $s\ge1$, and let $m$ exceed all their orders. There are $m$ address questions. Replace the question $y_A$ for each $s$-set $A$ of erased coordinates by distinct questions $y_{A,p}$ indexed by the visible binary strings $p$ on $[m]\setminus A$.

Keep the auxiliary tasks supported on $k_0+1$ address coordinates. For each original task associated with $H\in\mathcal J$ and an injection $\phi:V(H)\to[m]$, take a separate task at every binary baseline address $x$. Give it those address bits, set the remaining baseline bits to zero, and take as extras precisely the questions
$$
 y_{A,x|_{[m]\setminus A}},\qquad A=\phi(E),\quad E\in H .
$$
The notation $E\in H$ means that $E$ is an edge of $H$.

For a fixed question set define $G_x$ on $[m]$ by taking $A$ as an edge exactly when the question $y_{A,x|_{[m]\setminus A}}$ is omitted. Write $x^i$ for $x$ with bit $i$ flipped. Then
$$
 G_x\text{ and }G_{x^i}\text{ have the same edges containing }i .
 \tag{1}
$$
Conversely any family satisfying (1) gives well-defined choices of which extra questions to omit, since changes of arbitrary bits inside $A$ preserve its membership.

The fixed criterion in the finite encoding shows that the set suffices precisely when it contains every address coordinate and every $G_x$ avoids $\mathcal J$. The number selected is then
$$
 P=m+2^{m-s}\left(\binom ms-\mathbb E_x |G_x|\right),
$$
with uniform binary $x$, since each erased address has $2^s$ completions. A constant family of extremal hypergraphs attains the minimum
$$
 P_{\min}=m+2^{m-s}\left(\binom ms-\mathrm{ex}(m,\mathcal J)\right).
$$
Equality holds exactly when each $G_x$ is extremal. The adaptive price is still $m+1$. Ask the full address, then the corresponding $y_{A,p}$ if $s$ erasures occurred. Any task still having all rows compatible must have baseline agreeing on $p$, with $A$ the image of an edge, so this last question distinguishes its baseline and opposite rows. The lower bound follows by keeping only the tasks with zero baseline address and the auxiliary tasks. These give the original finite encoding, and the other question labels have constant truthful values there. Equivalently on the zero-reply traversal erasing the first $s$ requested address coordinates, all address coordinates must be requested by the auxiliary task argument, leaving no room at depth $m$ for the required final question.

## 2. A sharp consistency threshold

Assume $s\ge2$ and take $\mathcal J$ to forbid any three distinct $s$-edges on $s+1$ vertices. These triples of edges are all isomorphic. Put
$$
 B=\binom ms,\qquad U=\frac{m}{s^2}\binom m{s-1}.
$$
The next statement applies when $U$ is the extremal number, with a rounding refinement for graphs below. Its stability inequality holds whether or not the bound is attained.

For two $s$-graphs write $\mathrm{dist}(F,G)=|F\triangle G|/B$. Call a binary labeling of the $s$-sets a cocycle if its sum on every $(s+1)$-set is zero modulo two. Identify a graph with its indicator labeling. For an arbitrary sufficient fixed set put
$$
 \delta=\frac{U-\mathbb E_x|G_x|}{B}.
$$

**Theorem.** Every such $G_x$ has at most $U$ edges. There exists a single admissible graph $G$ avoiding $\mathcal J$ with
$$
 \mathbb E_x\mathrm{dist}(G_x,G)+\frac{U-|G|}{B}
 \le \big((s+1)m+1\big)\delta .
$$
There also exists one cocycle $C$ with
$$
 \mathbb E_x\mathrm{dist}(G_x,C)\le(s+1)(m+1)\delta .
$$
The cocycle need not itself be admissible. If $U=\mathrm{ex}(m,\mathcal J)$, every optimum consists of one constant extremal graph used at all addresses. In that case $\delta=(P-P_{\min})/(2^{m-s}B)$ is the excess fraction of final questions.

*Proof.* For an admissible $s$-graph $F$, write $d_F(T)$ for the number of edges containing the $(s-1)$-set $T$ and $L(F)$ for the number of $(s+1)$-sets with exactly one edge. Then
$$
 L(F)+\sum_{|T|=s-1}\left(d_F(T)-\frac ms\right)^2
 =m(U-|F|).
 \tag{2}
$$
In fact $\sum_T d_F(T)^2$ counts $s$ contributions from each edge paired with itself, and one for each ordered pair of distinct edges in a common $(s+1)$-set. A set with two edges contributes twice to the latter count. Counting incidences of edges and $(s+1)$-sets gives $\sum_T d_F(T)^2=m|F|-L(F)$. Now expand the squares using $\sum_T d_F(T)=s|F|$. This proves (2) and the bound.

Every star, the edges incident to a fixed vertex $i$, specifies a unique cocycle. Keep those incident values and for an $s$-set $A$ missing $i$ assign the parity of the $s$ other $s$-sets in $A\cup\{i\}$. This enforces evenness on all sets containing $i$. On every remaining $(s+1)$-set the sum is zero because each contributing incident value occurs twice. The number of errors when reconstructing $F$ from its star at $i$ is exactly $L_i(F)$, the number of its single-edge $(s+1)$-sets containing $i$.

By (1) the same reconstruction applies at $x$ and $x^i$. Hence
$$
 |G_x\triangle G_{x^i}|\le L_i(G_x)+L_i(G_{x^i}).
$$
For independent uniform addresses $x,y$ replace the bits of $x$ in order by the corresponding bits of $y$. Before each step the current string is uniform, and conditional on that string a change occurs with probability one half. By the triangle inequality and $\sum_iL_i(F)=(s+1)L(F)$,
$$
 \mathbb E_{x,y}\mathrm{dist}(G_x,G_y)
 \le\frac{1}{2B}\sum_i\mathbb E_x|G_x\triangle G_{x^i}|
 \le\frac{s+1}{B}\mathbb E_x L(G_x)\le(s+1)m\delta.
$$
Add the normalized deficit of $G_y$ before averaging to obtain the first claim. Instead reconstruct $G_y$ from a uniform random star. The additional mean error is at most $(s+1)\delta$, giving the second claim. At zero deficit every $G_x$ is a cocycle by (2), and equality of the stars along cube edges forces equality of the entire graphs, proving rigidity. $\square$

**Triangle-free graphs.** For $s=2$ one can replace $U=m^2/4$ by $\lfloor m^2/4\rfloor$ throughout. For odd $m$ each square in (2) is at least $1/4$, exactly compensating for rounding. The balanced complete bipartite graph attains the bound. Every optimizer is a cocycle and hence a cut, since its star at any vertex specifies the two parts. Maximum size requires balance. Thus all optimal observation sets correspond to one balanced cut independent of the address.

## 3. The linear loss in stability is necessary

Suppose equality in the edge bound holds along an unbounded sequence of orders for some fixed $s$, allowing the graph rounding just discussed. Choose an extremal graph $F$ and a relabeling $F'$ such that
$$
 \mathrm{dist}(F,F')\ge2p(1-p),\qquad p=|F|/B .
$$
Such a permutation exists by averaging over all of them, and $p\to1/s$. Use $F$ for addresses with $x_1=0$ and $F'$ for the others, in both cases deleting every edge containing vertex one. This satisfies (1) since only changing the first bit changes the graph, and its corresponding star is always empty. Each graph remains admissible.

The normalized deficit is at most $\binom{m-1}{s-1}/B=s/m$. Yet the two graphs after deletion have distance at least $2p(1-p)-s/m$. For any single fixed graph, even without an admissibility restriction, its average distance to them is at least half this number by the triangle inequality. Consequently an excess of order $1/m$ can allow persistent dependence on a single bit, whereas excess $o(1/m)$ forces agreement with one template up to a vanishing fraction of entries.
