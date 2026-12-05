# Exact asymptotic ranks of graph tensors from fractional routing

Two constructions give exact graph-tensor ranks on arbitrarily many vertices. The first extends Tomar's even-cycle complement calculation to Cartesian products and weighted deletions. The second gives dense graphs whose three-block grouping bound is exact and strictly exceeds every flattening. Both constructions use fractional paths. The inputs from prior work are Zhou's complete-graph upper bound and, for the second construction, the exact rectangular matrix-multiplication exponent. [Tomar, *Euclidean prices for tensors and graphs*, Proposition 8.11 and Section 10.2](https://hexagonmath.org/pdf/2612.00226v2) · [Zhou, *Asymptotic Rank of Weighted Graph Tensors via Completely Positive Bounds*, Sections 4–5](https://arxiv.org/html/2610.34273v3) · [Vassilevska Williams, *The exponents for rectangular matrix multiplication are also tight*, Theorem 1](https://people.csail.mit.edu/virgi/rectangularmultopt.pdf)

## Graph tensors and routing

For a finite vertex set \(V\), a field \(F\), and widths \(w_{uv}\ge0\) on its unordered pairs, join the two tensor factors at \(u,v\) by an identity tensor of dimension \(2^{\lfloor t w_{uv}\rfloor}\). The graph tensor is the product of these identity tensors, with all factors at each vertex grouped. Write \(\Gamma_F(w)\) for the limit of \(t^{-1}\) times its base-two log rank. The limit exists for rational widths by submultiplicativity and Fekete's lemma. Coordinatewise rational approximation gives the real-width limit since the log rank is monotone in the integer bit widths and increases by at most one per added bit, by tensoring with a binary identity. For unit weights on a simple graph the same exponent gives asymptotic rank \(q^{\Gamma_F(w)}\) at any integer wire dimension \(q\ge2\). Indeed, in the \(t\)-th tensor power each nontrivial wire dimension \(q^t\) lies between \(2^{\lfloor t\log_2 q\rfloor}\) and \(2^{\lceil t\log_2 q\rceil}\). The same comparison holds with \(q^{w_{uv}}\) on each pair when these are integers. [Zhou, Definitions 2.21 and 2.26 and Lemma 2.28](https://arxiv.org/html/2610.34273v3)

To route demands \(w\) with capacities \(c\) on \(V\), assign nonnegative flow to each simple path of the complete graph on \(V\). The flows between each pair of endpoints sum to its demand, and the load on each edge is at most its capacity. A zero capacity allows no path of positive flow to use the edge.

**Routing lemma.** A routing of \(w\) with capacities \(c\) gives \(\Gamma_F(w)\le\Gamma_F(c)\) over every field. Such a routing exists if and only if every pseudometric \(d\) on \(V\) satisfies
\[
\sum_{u<v} w_{uv}d(u,v)\ \le\ \sum_{u<v} c_{uv}d(u,v).
\tag{1}
\]

For the rank comparison, allocate \(\lfloor t f_P\rfloor\) binary copies on every edge of each path \(P\) of flow \(f_P\). The sum of the allocations on one capacity edge is at most \(\lfloor tc_e\rfloor\). At each interior vertex of a path, pair the two corresponding coordinates by the bilinear form \((e_i,e_j)\mapsto\delta_{ij}\). This produces one binary wire per allocated copy between the endpoints, by requiring all labels along the path to agree. The disjoint bit allocations allow these maps to be tensored at each vertex. Contract the unused bits at both ends against a fixed basis covector. The resulting graph tensor has each intended bit width up to an additive loss bounded by the number of simple paths on \(V\), and the loss costs a constant in log rank. Dividing by \(t\) proves the claim. This is the simultaneous path version of the two-edge restriction used by Zhou. [Zhou, Lemma 5.4](https://arxiv.org/html/2610.34273v3)

Triangle inequalities on the routed paths and the capacity constraints imply (1). Conversely, apply finite linear programming duality to the path variables, using total flow at least each demand, since excess flow can be discarded. The dual obstruction consists of nonnegative edge prices \(\ell_e\) and nonnegative pair prices \(y_{uv}\) with \(y_{uv}\le\sum_{e\in P}\ell_e\) on every \(u\)-to-\(v\) path, and \(\sum w_{uv}y_{uv}>\sum c_e\ell_e\). On the complete graph, the shortest-path pseudometric \(d_\ell\) satisfies \(y_{uv}\le d_\ell(u,v)\le \ell_{uv}\). Equation (1) rules out the obstruction.

## 1. Weighted complements and Cartesian products

**Theorem.** Let \(a_u\ge0\) on \(V\), write \(s=\sum_{u\in V}a_u>0\), and let \(c_{uv}\ge0\). Suppose demands \(a_ua_v\) admit a routing with capacities \(L c_{uv}\), where \(L>0\). Suppose also that a cut \(S\subset V\) satisfies
\[
\sum_{u\in S}a_u=\sum_{u\notin S}a_u=s/2,\qquad
\sum_{u\in S,v\notin S}c_{uv}=\frac{s^2}{4L}.
\]
Then, for every \(\beta\ge0\) such that \(w_{uv}=a_ua_v-\beta c_{uv}\ge0\), one has
\[
\Gamma_F(w)=\frac{s^2}{4}\left(1-\frac{\beta}{L}\right)
\quad\text{for every field } F.
\tag{2}
\]

**Proof.** The cut in the hypotheses gives exactly the right side of (2) by flattening, so it also implies \(0\le\beta\le L\). For every pseudometric \(d\), the routing lemma gives
\[
\sum_{u<v}a_ua_v d(u,v)\le L\sum_{u<v}c_{uv}d(u,v).
\]
Subtracting the \(\beta c\) term shows that \(w\) satisfies (1) against the capacities \((1-\beta/L)a_ua_v\). Thus \(w\) is routable into those capacities. The exponent of a graph tensor of widths \(b_ub_v\), for \(b_u\ge0\), is at most \((\sum_u b_u)^2/4\). For integer \(b_u\), group \(b_u\) vertices of a complete graph at each new vertex \(u\) and delete the resulting internal wires, whose factors are local. The bound follows from Zhou's complete-graph theorem, and scaling and continuity give the real case. Take \(b_u=\sqrt{1-\beta/L}\,a_u\) to conclude. [Zhou, Theorem 4.10 and Lemma 5.1](https://arxiv.org/html/2610.34273v3)

**Cartesian product formula.** In each factor \(H_i\) on \(n_i\ge2\) vertices, take all-pairs demands of one and a routing of maximum edge load \(\ell_i>0\). Form \(H=\square_i H_i\) on \(N=\prod_i n_i\) vertices and give the edges of direction \(i\) capacity \(c_i>0\). Put
\[
L=\max_i\frac{N\ell_i}{n_i c_i}.
\]
If a maximizing factor \(j\) has a balanced cut of cardinality \(n_j^2/(4\ell_j)\) in edges, then for \(0\le\beta\le 1/\max_i c_i\), the graph with weights \(1-\beta c_i\) on the edges of direction \(i\) and weight \(1\) on the other pairs has exponent
\[
\frac{N^2}{4}-\frac{\beta N n_j c_j}{4\ell_j}.
\tag{3}
\]

To prove the routing statement for the product, route one unit for every ordered pair by updating the coordinates in a fixed order. At coordinate \(i\), use the factor routing with its weights sampled independently across coordinates and reverse paths when reversing their endpoints. For a fixed edge of direction \(i\), one endpoint's coordinate is fixed in every other factor by the product location of that edge. The remaining endpoint coordinates have exactly \(N/n_i\) choices. Thus each ordered fiber load is \(N/n_i\) times the factor's ordered load. Dividing the ordered load by two produces a unit routing per unordered pair and maximum load \((N/n_i)\ell_i\) in direction \(i\). The cut that depends only on the \(j\)-th coordinate is balanced and its capacity in \(H\) is \((N/n_j)c_j n_j^2/(4\ell_j)=N^2/(4L)\). Apply (2) with \(a_u=1\).

For a tree factor the unique routes give \(\ell_i=\max_e |S_e|(n_i-|S_e|)\), with \(S_e\) one component after deleting \(e\). An edge splitting the tree in half provides the required cut when this factor maximizes \(L\). For a path that load is \(\lfloor n_i^2/4\rfloor\). For a cycle the shortest paths split evenly in a tie. The load is \(n_i^2/8\) when \(n_i\) is even and \((n_i^2-1)/8\) otherwise, by counting the total lengths of unordered shortest paths and dividing by the number of edges. An even cycle has a balanced cut of two edges. A clique routes directly with \(\ell_i=1\) and has a balanced cut of \(n_i^2/4\) edges when its order is even. Taking one even cycle in (3) recovers \(n_i^2/4-2\) for its complement. Taking \(d\) two-vertex factors gives \(N^2/4-N/2\) for the complement of the hypercube on \(N=2^d\) vertices. [Tomar, Proposition 8.11(a)](https://hexagonmath.org/pdf/2612.00226v2)


## 2. Dense graphs with exact three-block rank

**Three-block routing criterion.** Suppose \(V\) is partitioned into three nonempty blocks \(B_1,B_2,B_3\). Let \(b_u>0\), write \(t_i=\sum_{u\in B_i}b_u\), and suppose the three \(t_i\) satisfy the strict triangle inequalities. Suppose there is a routing of \(w\) into the capacities \(b_ub_v\) and that each crossing-weight sum satisfies
\[
\sum_{u\in B_i,v\in B_j}w_{uv}=t_it_j \quad(i\ne j).
\tag{4}
\]
Then \(\Gamma_F(w)=(t_1+t_2+t_3)^2/4\) over every field.

The routing lemma and Zhou's complete-graph bound give the upper bound. Fix the internal wire labels to a single value and group the factors of each block. Each simple tensor still maps to a simple tensor or zero. The surviving graph tensor is the matrix multiplication tensor with the three widths \(t_1t_2,t_1t_3,t_2t_3\). With the real-width convention, the finite grouping procedure yields the grouped width up to a bounded rounding difference. The strict triangle inequalities on \(t_i\) are precisely those on the reciprocals of the three widths, after a common positive scaling. The exact rectangular formula in this case is
\[
\frac{(xy+xz+yz)^2}{4xyz}\qquad (x=t_1t_2,\ y=t_1t_3,\ z=t_2t_3),
\]
which equals \((t_1+t_2+t_3)^2/4\). This proves the claim. Given positive crossing weights \(x,y,z\), the only possible masses are \(t_1=\sqrt{xy/z},t_2=\sqrt{xz/y},t_3=\sqrt{yz/x}\), so the remaining certificate for a proposed partition is a finite routing problem. [Vassilevska Williams, Theorem 1](https://people.csail.mit.edu/virgi/rectangularmultopt.pdf) · [OpenAI, *Exact square and rectangular matrix multiplication exponents over every field*, formalization summary](https://github.com/openai/math/blob/main/lean/docs/107.md)

**Theorem.** Let \(m=2r\) with integer \(r\ge2\). Take shores \(A,B\) of \(m\) vertices each, and in each shore take the disjoint union of two \(r\)-cliques. Across \(A,B\) take the complement in \(K_{m,m}\) of an arbitrary \(s\)-regular bipartite graph, where \(s\) is an integer satisfying
\[
0\le s,\qquad (5-4/r)s\le m-s.
\tag{5}
\]
Add a universal vertex \(z\) and give every edge weight \(1\). The asymptotic graph-tensor exponent is
\[
\Gamma_F=m(m-s+1)+\frac{m}{4(m-s)}
\tag{6}
\]
over every field \(F\), independently of the missing bipartite graph. This number strictly exceeds maximum cut.

**Proof.** Put \(p=(m-s)/m\) and \(\epsilon=s/m=1-p\). Take \(b_u=\sqrt p\) on \(A\cup B\) and \(b_z=1/\sqrt p\). Thus each pair off \(z\) has capacity \(p\), and every pair incident to \(z\) has capacity one. The crossing sums for the three blocks \(A,B,\{z\}\) are \(m(m-s),m,m\), exactly the products of the block masses \(m\sqrt p,m\sqrt p,1/\sqrt p\). Equation (5), with \(r\ge2\), gives \(p\ge3/4\). The three block masses satisfy the strict triangle inequalities since \(2mp>1\).

We construct the routing. Send each demand at \(z\) directly. On every edge off \(z\), send \(p\) directly and leave residual \(\epsilon\). If \(s=0\) the residual vanishes. For \(s>0\), route the residual of a crossing edge \(a b\) by splitting \(\epsilon/2\) uniformly among the \(s\) missing pairs ending at \(b\) and routing its other \(\epsilon/2\) through the \(s\) missing pairs starting at \(a\). A first type route uses a step inside \(A\) before crossing. A second type crosses first and then uses a step inside \(B\). A missing pair \(a' b'\) gets \((m-s)\epsilon/(2s)\) from the demands ending at \(b'\) and the same from those starting at \(a'\). The sum is \(p\). Each unordered pair of vertices in one shore carries at most \(\epsilon\) of this provisional internal load. Indeed, in each direction at most \(s\) crossing demands can use that step, as the relay endpoint has only \(s\) missing neighbors, and each contributes \(\epsilon/(2s)\).

If a provisional internal step joins different halves of a shore, retain it directly. If it joins the same half, route it as a two-edge step by splitting uniformly over the \(r\) relays in the opposite half. Use the same two-edge route on the residual demand of each clique edge. A same-half pair thus generates at most \(2\epsilon\) of two-edge demand, including its clique residual. For any edge joining opposite halves of a shore, there are \(r-1\) possible contributing pairs from each half, with each giving at most \(2\epsilon/r\). Its total load, including its own direct provisional load of at most \(\epsilon\), is at most
\[
\epsilon+\frac{4(r-1)}r\epsilon=(5-4/r)\epsilon\le p.
\]
Same-half pairs carry only their direct load \(p\). Thus every pair obeys its capacity. Apply the three-block routing criterion to obtain (6), since
\[
\frac{(2m\sqrt p+1/\sqrt p)^2}4=m(m-s+1)+\frac{m}{4(m-s)}.
\]
The cut weights are integers, while the fractional term in (6) lies in \([1/4,1/3]\). Every cut weight is at most the exponent by flattening, proving the strict comparison. In fact the cut between \(A\cup\{z\}\) and \(B\) attains the integer part, so the excess over maximum cut is exactly \(m/[4(m-s)]\). \(\square\)
