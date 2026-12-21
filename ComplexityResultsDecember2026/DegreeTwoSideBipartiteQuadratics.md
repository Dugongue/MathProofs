# Exact query complexity for bipartite incidence graphs of arbitrary skeletons

**Status.** Self-contained informal universal theorem and complexity corollary; no Lean kernel audit. It covers connected skeletons with arbitrarily many cycles and right vertices of degree exactly two.

Let \(H=(L,F)\) be any connected simple graph on \(h\ge1\) vertices. For every edge \(e=\{u,v\}\in F\), choose a nonempty disjoint group \(R_e\) of right vertices. Form a bipartite graph \(G_H\) by joining each \(w\in R_e\) to exactly \(u,v\), and let \(R=\bigsqcup_eR_e\), \(n=h+|R|\). For arbitrary linear coefficients \(s_L,s_R\), define
\[
f_s(x_L,x_R)=\sum_{uw\in E(G_H)}x_ux_w+\sum_{u\in L}s_ux_u+\sum_{w\in R}s_wx_w.
\]
Let \(M\in\mathbb F_2^{L\times F}\) be the vertex-edge incidence matrix of \(H\), and set
\[
\ell=\left[\sum_{u\in L}s_u\ne(h\bmod2)\right]\in\{0,1\},
\quad
\delta=\min_{z\in\mathbb F_2^L}
  \big|\{w\in R_e :\ s_w+z_u+z_v=0,\ e=\{u,v\}\}\big|.
\]
The braces in \(\delta\) range over every right vertex \(w\) in every edge group. Then
\[
D(f_s)=C(f_s)=bs(f_s)=n-\max(\delta,\ell),
\qquad
s(f_s)=n-\delta-\ell.
\]
Thus \(bs-s=1\) exactly when \(\delta\ge1\) and \(\ell=1\).

## Incidence-space facts

Each column of \(M\) has even parity. Since \(H\) is connected, a vector \(z\) satisfies \(M^\mathsf Tz=0\) exactly when it is constant on all vertices; hence \(\operatorname{rank}M=h-1\). The image of \(M\) is therefore the whole even-parity subspace of \(\mathbb F_2^L\). This remains true when \(H\) has cycles; cycles affect the possible right-side edge toggles, which the definition of \(\delta\) optimizes over exactly.

For \(e\in F\), put \(t_e=\sum_{w\in R_e}x_w\). Because the right groups are nonempty and disjoint, the \(t_e\) vary independently. The sensitivity vectors are
\[
y_L=s_L+Mt,\qquad y_w=s_w+x_u+x_v\quad(w\in R_{\{u,v\}}).
\]
Consequently \(y_L\) ranges over every left vector of parity \(\sum_Ls_u\), while \(y_R\) has at most \(|R|-\delta\) ones and can attain that number. These choices are independent: \(x_R\) controls \(y_L\) and \(x_L\) controls \(y_R\). This immediately gives \(s(f_s)=(h-\ell)+(|R|-\delta)=n-\delta-\ell\).

## Two decision-tree upper bounds

Query all left variables first. The residual function on \(R\) is linear with coefficient vector \(y_R\), so at most \(|R|-\delta\) further variables need querying, giving \(D(f_s)\le n-\delta\). Query all right variables first. The residual linear coefficient vector on \(L\) is \(y_L\), whose parity differs from all ones when \(\ell=1\); hence at most \(h-\ell\) further queries are required, giving \(D(f_s)\le n-\ell\). Thus \(D(f_s)\le n-\max(\delta,\ell)\).

## Matching block-sensitivity witnesses

Choose \(x_L\) attaining the minimum \(\delta\) right-side zeros. Independently choose \(x_R\) to control \(y_L\). If \(\ell=0\), take \(y_L=\mathbf1_L\); the other \(n-\delta\) bits are sensitive singletons, so \(bs(f_s)\ge n-\delta\). If \(\ell=1,\delta=0\), take \(y_L\) with a single zero anywhere; the other \(n-1\) bits are sensitive singletons, so \(bs(f_s)\ge n-1\).

If \(\ell=1,\delta\ge1\), choose one right vertex \(w\) with \(y_w=0\), lying in some group \(R_{\{u,v\}}\). Choose \(y_L\) with its sole zero at \(u\), which is attainable because it has the required parity. Then \(\{u,w\}\) is a sensitive two-bit block: both singleton derivatives vanish and the graph edge \(uw\) contributes one. It is disjoint from the other \(n-\delta-1\) sensitive singleton blocks. Thus \(bs(f_s)\ge n-\delta=n-\max(\delta,1)\). The universal inequalities \(bs\le C\le D\) close every case.

## Exact Max-Cut specialization

Take one right vertex for each edge of \(H\), put every right linear coefficient zero, and put every left linear coefficient one. Then \(\ell=0\), and at a left assignment \(z\), the right sensitivity bit for edge \(\{u,v\}\) is \(z_u+z_v\), one exactly when the edge crosses its cut. Thus \(\delta=|F|-\operatorname{MaxCut}(H)\) and
\[
D(f_s)=C(f_s)=bs(f_s)=s(f_s)=|L|+\operatorname{MaxCut}(H).
\]
Therefore deciding any of these four measures is at least a threshold is NP-complete within the one-right-vertex-per-edge subclass with the displayed fixed linear coefficients, and deciding it is at most a threshold is coNP-complete on that same subclass. Membership follows from the displayed formula and a cut witness; hardness uses the classical NP-completeness of unweighted Simple Max-Cut from [Garey, Johnson and Stockmeyer (1976)](https://www.sciencedirect.com/science/article/pii/0304397576900591). Connected Max-Cut remains hard by joining components with bridges and increasing the target by their number: componentwise flips can make all bridges cross. Every right vertex of the constructed bipartite graph has degree exactly two.

For a tree skeleton, the edge toggles \(M^\mathsf Tz\) vary independently and \(\delta=\sum_e\min(c_e,|R_e|-c_e)\), recovering the tree-indexed petal formula. For cyclic skeletons, \(\delta\) is a weighted cut optimization. The theorem determines the exact query measures even when computing their numerical value is NP-hard.


## All bipartite graphs with one side of maximum degree two

The equality \(D=C=bs\) extends from the incidence construction to **every finite simple bipartite graph** \(G=(L\sqcup R,E)\) in which every vertex of \(R\) has degree at most two, for every choice of linear term. The same holds when the bounded-degree side is \(L\), after swapping colors. There is no closed numerical formula asserted for the general degree-at-most-two graph; the exact incidence formula above is the base case of the induction.

For completeness, let \(q(x)=\sum_{ij\in E}x_ix_j+\sum_i s_ix_i\), with binary adjacency matrix \(A\). At input \(x\), put \(y=Ax+s\) and \(Z=\{i:y_i=0\}\). A minimal sensitive block is either a singleton \(i\notin Z\) or an edge of \(G[Z]\). Indeed a block using a sensitive singleton is not minimal, and any sensitive block contained in \(Z\) has an odd number of induced graph edges and hence contains a sensitive two-vertex edge. Thus
\[
bs_x(q)=|V\setminus Z|+\nu(G[Z]),
\]
where \(\nu\) is maximum matching size. This formula is additive across disconnected graph components; the maxima over their independent inputs are additive too. Evaluating components sequentially gives \(D(q)\le\sum_iD(q_i)\), so componentwise \(D=bs\) implies global \(D=bs\). The inequalities \(bs\le C\le D\) then give all three equal.

Here is the needed pivot lemma. If \(e_p\in\operatorname{col}(A)\), then for each branch \(q_b=q|_{x_p=b}\),
\[
bs(q_b)\le bs(q)-1.
\]
Fix an input of \(q_b\), extend it by \(x_p=b\), and calculate its full sensitivity vector \(y\) and zero set \(Z\). The branch local block sensitivity is the singleton count and matching number after deleting \(p\). If \(y_p=1\), the full input adds a sensitive singleton. If \(y_p=0\) and deleting \(p\) decreases \(\nu(G[Z])\), the full input adds a matching block. Otherwise \(\nu(G[Z])=\nu(G[Z\setminus\{p\}])\). Since \(e_p\in\operatorname{col}(A)\), another full input has sensitivity vector \(y+e_p\); at it the zero set is \(Z\setminus\{p\}\), the singleton count is one larger than in the branch, and the matching count is unchanged. In all cases \(bs(q)\) is at least the branch local value plus one. Taking its maximum proves the lemma. When \(v\) is a leaf adjacent to \(p\), column \(v\) of \(A\) equals \(e_p\).

Now induct on the vertex count of a connected component whose right degrees are at most two. An isolated vertex is a one-variable linear function and satisfies \(D=bs\). If a right vertex \(v\) has degree one, query its neighbor \(p\). The pivot lemma bounds each branch by \(bs(q)-1\). The graph after deleting \(p\) still has all right degrees at most two; each of its components has fewer vertices, so by induction and disconnected additivity its quadratic restriction has \(D=bs\). Therefore
\[
D(q)\le1+\max_bD(q_b)
    =1+\max_bbs(q_b)\le bs(q).
\]
If there is no degree-one right vertex, remove any isolated vertices as separate components. Every right vertex in the remaining connected component then has degree exactly two. Merge right vertices with the same two left neighbors into groups \(R_e\); the distinct neighbor pairs form a connected simple skeleton graph on \(L\). The full incidence theorem proved above applies to this component and supplies \(D=bs\). This completes the induction, and \(C=bs\) follows by the universal inequalities.

The degree bound is a sufficient condition. When both color classes contain vertices of degree at least three, the unrestricted bipartite equality remains outside this argument.
