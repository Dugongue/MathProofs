# Exact query measures for bouquets of complete bipartite petals

**Status.** Self-contained informal universal theorem; no Lean kernel audit. It includes bouquets of four-cycles and single complete bipartite cores.

Fix \(k\ge1\) and positive integers \(m_1,\ldots,m_k\). Form a bipartite graph \(G\) with left side \(L=\{p,u_1,\ldots,u_k\}\) and disjoint right groups \(R_i\) of sizes \(m_i\). Join every vertex of \(R_i\) to exactly \(p\) and \(u_i\). Thus each petal is \(K_{2,m_i}\), and the petals share only the center \(p\). Put \(n=1+k+\sum_i m_i\). For any linear coefficients \(s_v\in\mathbb F_2\), define
\[
f_s(x)=\sum_{vw\in E(G)}x_vx_w+\sum_{v\in V(G)}s_vx_v.
\]
Let \(c_i=|\{w\in R_i:s_w=1\}|\), \(d_i=\min(c_i,m_i-c_i)\), and
\[
d=\sum_{i=1}^k d_i,\qquad
\ell=\left[s_p+\sum_{i=1}^k s_{u_i}\ne(k+1\bmod2)\right]\in\{0,1\}.
\]
Then
\[
D(f_s)=C(f_s)=bs(f_s)=n-\max(d,\ell).
\]

## Two decision-tree upper bounds

Query every variable in \(L\) first. The residual function on \(R_i\) is linear, with coefficient vector \(s|_{R_i}+(x_p+x_{u_i})\mathbf1_{R_i}\). Its number of nonzero coefficients is either \(c_i\) or \(m_i-c_i\), and hence at most \(m_i-d_i\). Querying only these coefficients gives
\[
D(f_s)\le(k+1)+\sum_i(m_i-d_i)=n-d.
\]

Query every variable in \(R=\bigsqcup_iR_i\) first. Put \(t_i=\sum_{w\in R_i}x_w\). The residual coefficient vector on \(L\) is
\[
y_L=(s_p+\textstyle\sum_i t_i,\ s_{u_1}+t_1,\ldots,s_{u_k}+t_k).
\]
Its parity is \(\sigma=s_p+\sum_i s_{u_i}\), independent of the answers. The all-ones vector on \(L\) has parity \(k+1\bmod2\). When \(\ell=1\), at least one coefficient of this residual linear form is zero. Therefore
\[
D(f_s)\le\Big(\sum_i m_i\Big)+(k+1-\ell)=n-\ell,
\]
and the two query orders give \(D(f_s)\le n-\max(d,\ell)\).

## Matching block-sensitivity witnesses

The group sums \(t_i\) vary independently because every \(R_i\) is nonempty. Therefore \(y_L\) ranges over all \((k+1)\)-bit vectors of parity \(\sigma\). On \(R_i\), the vector of sensitive singletons is
\[
y_{R_i}=s|_{R_i}+(x_p+x_{u_i})\mathbf1_{R_i}.
\]
The toggles \(x_p+x_{u_i}\) vary independently, so choose each group with exactly \(d_i\) zero sensitivity coefficients. The entire \(R\) side then has exactly \(d\) zeros. Since \(y_L\) depends only on \(x_R\) and \(y_R\) only on \(x_L\), these choices are simultaneous.

If \(\ell=0\), choose \(y_L=\mathbf1_L\). There are \(n-d\) sensitive singleton blocks, so \(bs(f_s)\ge n-d=n-\max(d,0)\).

If \(\ell=1\), choose \(y_L\) with its only zero at \(p\), which has the required parity. When \(d=0\), the other \(n-1\) variables are sensitive singletons, giving \(bs(f_s)\ge n-1=n-\max(0,1)\). When \(d\ge1\), pick one zero-sensitivity right vertex \(w\). It is adjacent to \(p\), so the two-bit flip \(\{p,w\}\) is sensitive: both singleton derivatives vanish and the edge interaction contributes one. Together with the other \(n-d-1\) sensitive singleton blocks, this gives \(bs(f_s)\ge n-d=n-\max(d,1)\). The blocks are disjoint.

The universal inequalities \(bs\le C\le D\) complete the proof. For \(k=1\), the graph is \(K_{2,m_1}\). For every \(m_i=2\), the graph is a bouquet of \(k\) four-cycles, including \(C_4\) at \(k=1\) and the two-square figure-eight at \(k=2\). The attached-tree extension is proved below.



## Ordinary sensitivity and its gap

The same independent sensitivity halves give the exact ordinary sensitivity
\[
s(f_s)=n-d-\ell.
\]
Indeed the maximum number of nonzero coefficients on \(L\) is \(k+1-\ell\), while the maximum on \(R\) is \(\sum_i(m_i-d_i)\), and these two maxima are attained independently. Comparing with \(bs(f_s)=n-\max(d,\ell)\), one has \(bs(f_s)=s(f_s)+1\) exactly when \(d\ge1\) and \(\ell=1\); otherwise \(bs(f_s)=s(f_s)\). This formula concerns the bare bouquet; attached trees can change it.

## Attached-tree and disconnected extension

The equality \(D=C=bs\) also holds for every graph whose connected components are forests or are obtained from one of the bouquets above by attaching arbitrary finite rooted trees at its core vertices. The explicit formula \(n-\max(d,\ell)\) applies to a bare bouquet; attachments can change the common value.

Here is a complete induction. For any graph quadratic \(q(x)=\sum_{ij\in E}x_ix_j+\sum_i s_ix_i\), put \(y=Ax+s\) and \(Z=\{i:y_i=0\}\) at an input \(x\). A singleton is sensitive iff its index lies outside \(Z\). Any minimal sensitive block avoiding these singletons consists of one graph edge inside \(Z\): for a block \(B\subseteq Z\), its value change is \(|E(G[B])|\bmod2\), so a sensitive block contains an edge, and that two-vertex edge is itself sensitive. Therefore
\[
bs_x(q)=|V\setminus Z|+\nu(G[Z]),
\]
with \(\nu\) maximum matching size. This formula is additive over disconnected components, and maxima over their independent inputs remain additive. Sequentially evaluating components gives \(D(q)\le\sum D(q_i)\); hence componentwise \(D=bs\) implies global \(D=bs\), and \(bs\le C\le D\) gives all three equal.

We use the following leaf-pivot lemma. If \(p\) has \(e_p\in\operatorname{col}(A)\), then for either restriction \(q_b=q|_{x_p=b}\),
\[
bs(q_b)\le bs(q)-1.
\]
Fix any input of a branch and extend it by \(x_p=b\). Let \(y,Z\) be its full sensitivity vector and zero set. The branch block sensitivity is the singleton count and matching number after deleting \(p\). If \(y_p=1\), the full input has one additional sensitive singleton. If \(y_p=0\) and deleting \(p\) lowers the matching number of \(G[Z]\), the full input has at least one additional matching block. In the remaining case the matching number is unchanged. Since \(e_p\in\operatorname{col}(A)\), another full input has sensitivity vector \(y+e_p\); its zero set is \(Z\setminus\{p\}\), and its singleton count is one larger than the branch's while its matching number equals the branch's. In every case \(bs(q)\ge bs_x(q_b)+1\); maximizing proves the lemma. If \(v\) is a leaf with neighbor \(p\), then column \(v\) of \(A\) is \(e_p\), so the lemma applies.

Induct on the number of vertices of a connected component. For an edgeless component, the function is linear parity and \(D=bs\) equals the number of nonzero linear coefficients. Every nontrivial forest has a leaf \(v\); query its neighbor \(p\), apply the pivot lemma, and use induction on the forest components of \(G-p\). A bare bouquet has \(D=bs\) by the full proof above. A bouquet with at least one attached-tree vertex has a leaf \(v\) in an attachment. Query its neighbor \(p\). Every component of \(G-p\) is a forest or a smaller bouquet with attached trees: deleting a noncore vertex only cuts attachment trees; deleting the common center turns each petal into a star; deleting a petal vertex \(u_i\) turns its right group into leaves at the center; deleting a right vertex shrinks its petal, or removes it when its group had size one. Deleting attached trees never creates cycles. Thus each branch \(q_b\) has \(D(q_b)=bs(q_b)\) by induction, and
\[
D(q)\le1+\max_bD(q_b)
   =1+\max_bbs(q_b)\le bs(q).
\]
The reverse universal bound \(bs(q)\le D(q)\) closes the induction.
