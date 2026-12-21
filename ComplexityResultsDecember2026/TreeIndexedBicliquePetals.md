# Exact query measures for tree-indexed biclique petals

**Status.** Self-contained informal universal theorem; no Lean kernel audit. This extends the star-shaped biclique bouquet to any tree skeleton and allows arbitrarily many overlapping even cycles.

Let \(T=(L,F)\) be a finite tree with \(h=|L|\ge1\). For each edge \(e=\{u,v\}\in F\), choose a nonempty disjoint set \(R_e\) of \(m_e\) new vertices. Form a bipartite graph \(G_T\) with left side \(L\), right side \(R=\bigsqcup_eR_e\), and join each \(w\in R_e\) to exactly \(u,v\). Put \(n=h+\sum_e m_e\). For arbitrary linear coefficients \(s_i\in\mathbb F_2\), define
\[
f_s(x)=\sum_{ij\in E(G_T)}x_ix_j+\sum_i s_ix_i.
\]
Let \(c_e=|\{w\in R_e:s_w=1\}|\), \(d_e=\min(c_e,m_e-c_e)\), and
\[
d=\sum_{e\in F}d_e,\qquad
\ell=\left[\sum_{u\in L}s_u\ne(h\bmod2)\right]\in\{0,1\}.
\]
Then
\[
D(f_s)=C(f_s)=bs(f_s)=n-\max(d,\ell).
\]
The formula includes an isolated left vertex when \(h=1\). A star \(T\) gives the biclique bouquet; a path \(T\) gives a chain of biclique petals.

## Tree-incidence facts

Let \(M\in\mathbb F_2^{L\times F}\) be the vertex-edge incidence matrix of \(T\), with one 1 at each endpoint of an edge. Its columns are independent: a nonempty set of tree edges has a leaf vertex of odd degree in that edge set, so its column sum is nonzero. Thus \(\operatorname{rank}M=h-1\). Every column has even parity, and the even-parity subspace of \(\mathbb F_2^L\) also has dimension \(h-1\), so \(\operatorname{im}M\) is exactly that subspace. Equivalently, \(M^\mathsf T : \mathbb F_2^L\to\mathbb F_2^F\) is surjective.

For \(e\in F\), put \(t_e=\sum_{w\in R_e}x_w\). The \(t_e\) vary independently because the groups are nonempty. The sensitive-singleton vectors are
\[
y_L=s_L+Mt,\qquad
y_{R_e}=s|_{R_e}+(x_u+x_v)\mathbf1_{R_e}\quad(e=\{u,v\}).
\]
By the incidence facts, \(y_L\) ranges over all left vectors of parity \(\sum_{u\in L}s_u\), and the edge toggles \(x_u+x_v\) can be chosen independently. The left and right sensitivity halves depend on disjoint input halves and can therefore be chosen independently.

## Two decision-tree upper bounds

Query all \(h\) left variables first. The residual on each \(R_e\) is a linear parity whose coefficient vector is \(s|_{R_e}\) or its complement, and hence has at most \(m_e-d_e\) nonzero entries. Querying only those entries gives
\[
D(f_s)\le h+\sum_e(m_e-d_e)=n-d.
\]

Query all right variables first. The residual function on \(L\) is linear with coefficient vector \(y_L=s_L+Mt\). If \(\ell=1\), its fixed parity differs from the parity of the all-ones vector, so at least one coefficient is zero. Therefore
\[
D(f_s)\le\sum_e m_e+h-\ell=n-\ell.
\]
Together these orders give \(D(f_s)\le n-\max(d,\ell)\).

## Matching block-sensitivity witnesses

Choose the independent right-group toggles so that \(y_{R_e}\) has exactly \(d_e\) zeros in every group. Then \(y_R\) has exactly \(d\) zeros. If \(\ell=0\), independently choose \(y_L=\mathbf1_L\). The other \(n-d\) variables are sensitive singletons, so \(bs(f_s)\ge n-d=n-\max(d,0)\).

If \(\ell=1\), choose \(y_L\) with exactly one zero, at a vertex specified below. Such a vector has the required parity and is attainable. When \(d=0\), choose any left vertex as the zero; the other \(n-1\) variables are sensitive singletons, giving \(bs(f_s)\ge n-1\).

When \(d\ge1\), take a right vertex \(w\) among the \(d\) zeros; it belongs to some group \(R_e\), where \(e=\{u,v\}\). Choose the sole zero of \(y_L\) at either endpoint \(u\) of \(e\). Then \(uw\) is a graph edge, and the two-bit flip \(\{u,w\}\) is sensitive: its singleton derivatives both vanish, while its quadratic edge term contributes one. It is disjoint from all other \(n-d-1\) sensitive singleton blocks, giving \(bs(f_s)\ge n-d=n-\max(d,1)\).

The universal inequalities \(bs\le C\le D\) match the upper bounds and prove the formula. No attached-tree extension beyond the stated tree-indexed construction is claimed.
