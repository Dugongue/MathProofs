# One round sees every minimal slice decomposition

## 1. The stronger comparison result

Fix a finite field $k=\mathbb F_q$ and use the trilinear notation of [the three-round algorithm](Heavy.md). Suppose $T(X_0,Y_0,Z_0)=0$ with total codimension at most $s$. Enlarge these subspaces while maintaining vanishing until none can be enlarged separately. This is for the proof only. For the resulting triple
$$
 \operatorname{span} T(X_0,Y_0,-)= Z_0^\perp .
$$
Indeed otherwise a vector outside $Z_0$ annihilating this span could be adjoined to $Z_0$. The other two equalities hold by cyclic rotation.

By the spanning bound of [Heavy, Sections 1 and 2](Heavy.md), the values on that rectangle that have **global** frequency at least $q^{-s}/4$ already span $Z_0^\perp$. Thus the common kernel of the first list in that mode lies in $Z_0$. Apply this argument in all three modes to the same triple. The first three kernels are a vanishing triple. They are contained componentwise in **every** such maximal triple of total codimension at most $s$.

Use the paired sampling thresholds in Heavy to transport the lists. Choose independent spanning sublists and pin images by a source stabilizer chain as there. With just one layer these images already determine the full quotient maps. No triangular completion is needed. [The pinned quotient lemma](Pinned.md) gives the simultaneous determinants after each completion, for the terminal kernel, and for a base comparison. We get the same deterministic $q^{O(s)}\operatorname{poly}(N)$ bound with ordinary TI decisions over $k$. This includes polynomial time at logarithmic analytic rank by [Moshkovitz and Zhu, Corollary 1.5](https://arxiv.org/pdf/2603.11038#page=3). At unknown rank increase $s$ from one and check vanishing directly. For nonisomorphic inputs reject first using ordinary TI.

## 2. A quadratic dimension bound

In the trilinear case the **whole** first list, even with the lower threshold $q^{-s}/8$, spans a space of dimension at most $s(s+4)$ in each mode for $s\ge1$ bounding slice rank.

Write $B(x,y)=T(x,y,-)$, and put $R=s+4$. For a listed value $w$, the probability of attaining $w$ with $\operatorname{rank}B(x,-)>R$ is at most $q^{-R-1}$ by conditioning on $x$. Similarly for the other argument. The sum of these bounds is strictly below $q^{-s}/8$. Hence $w$ has a witness $x,y$ with both individual ranks at most $R$.

Take any vanishing triple of codimensions $a,b,c$ with $a+b+c\le s$. Modulo $X_0$ choose a basis of the span of the images of **all** rank-at-most-$R$ arguments, using at most $a$ such arguments $u_i$ as lifts. Similarly choose at most $b$ lifts $v_j$ on the other side. For the witness above write $x=x_0+u$ and $y=y_0+v$, where $u,v$ are combinations of the respective lifts. Then
$$
 w=B(x_0,y_0)+B(u,y)+B(x_0,v)
 \in Z_0^\perp+\sum_i B(u_i,Y)+\sum_j B(X,v_j).
$$
This fixed space has dimension at most $c+(a+b)R\le sR$. No algorithm for choosing the low-rank lifts is required.

In particular, the three explicitly found quotients have total dimension at most $3s(s+4)$. The short **lists** are why the time has a linear exponent in $s$ even though this dimension bound is quadratic.

## 3. Exact slice rank in each fixed order

For any fixed $d\ge2$ there is also a deterministic algorithm **without an oracle** over finite fields. On a dense $d$-linear form of slice rank $s\ge1$ it computes $s$ and enumerates every maximal vanishing tuple of total codimension $s$ in time
$$
 q^{s^2+O_d(s)}\operatorname{poly}(N).
$$
Here maximal means no one subspace can be enlarged. The zero form is immediate. Equivalently the algorithm lists all tuples of spans of the linear factors in minimum slice decompositions. Indeed intersecting kernels gives a vanishing tuple, and expansion in adapted bases gives the converse. At minimum length the linear factors within any one mode must be independent, since a dependence would allow elimination of a slice. Thus the two descriptions correspond by annihilators.

For each output mode let $B$ denote contraction in the other $d-1$ arguments. Suppose a vanishing tuple has codimensions $a_i$ summing to at most a trial bound $h$. On the product of its input subspaces the output lies in the annihilator of the remaining subspace, of dimension $a_{\rm out}$. A nonzero scalar multilinear form of order $d-1$ on these inputs is nonzero with probability at least $(1-1/q)^{d-1}$. To see this, avoid the proper kernel of the first contraction and induct on the number of arguments.

Consequently the outputs on this product having **global** probability at least
$$
 \tau=2^{-(d-1)}q^{-h}
$$
span all outputs on the product. Otherwise separate by a scalar linear functional and apply the preceding observation. The mass outside the proposed span from this product alone is at least $2^{-(d-1)}q^{-\sum_{i\ne{\rm out}} a_i}$ and it is spread over at most $q^{a_{\rm out}}$ possible values. This forces at least one more value at or above the threshold. For a maximal tuple the span is the whole annihilator by the enlargement argument.

Use the character-biased multisets in [Heavy, Section 2](Heavy.md) independently in $d-1$ arguments with bias $\tau/(4(d-1))$. For a fixed output character replace one argument at a time, conditioning on all the others. The character in that argument is again trivial or nontrivial additive, so Fourier inversion bounds each point error by $\tau/4$. List all outputs of empirical frequency at least $\tau/2$. This includes every required value and gives at most $2^d q^h$ candidates per mode in $q^{O_d(h)}\operatorname{poly}(N)$ time. For this enumeration there is no need to transport the lists.

Try $h=1,2,\ldots$. At bound $h$ take all length-$h$ sequences of candidates labeled by their modes. In each mode take the common kernel of its selected covectors and test vanishing by multilinearity. Stop at the first successful length, finishing the enumeration there. Each minimal tuple appears, since one can choose a basis of each annihilator from its own list. Conversely any successful sequence gives a decomposition of length at most $h$. Deduplicate by canonical row reduction and sorting. The number of trials at length $h$ is at most $(d\,2^d q^h)^h$, proving the bound.

For context see [Karam, Small Sunflowers and the Structure of Slice Rank Decompositions](https://doi.org/10.1112/jlms.70485) on the structure of minimal decompositions. Here the output counts tuples of subspaces. It does not enumerate the possible higher-order coefficients realizing those subspaces. Only Section 1 uses a TI decision oracle. It does not run the more expensive enumeration in Section 3. The unrestricted polynomial-time reduction for special-linear TI remains open.

