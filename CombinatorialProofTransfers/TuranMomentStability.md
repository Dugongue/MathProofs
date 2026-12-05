# Sharp-order stability from the first three Turán moments

Let \(G\) be a simple graph on \(n\) vertices, \(T=T(n,k)\), and \(a=\lfloor n/k\rfloor\), where \(1\le k\le n\). Write \(d_{\rm edit}(G,T)\) for the minimum number of unordered-pair toggles to reach a graph isomorphic to \(T\). For either \(M=D+A\) or \(M=D-A\), suppose the first two trace moments equal those of \(T\). Then
\[
d_{\rm edit}(G,T)\le \frac{237}{a}|\operatorname{tr}M(G)^3-\operatorname{tr}M(T)^3|.
\]
The factor \(a^{-1}\) has the correct order. There is no forbidden-subgraph hypothesis.

More generally, put \(H=\bar G\), let \(P\) count its induced three-vertex paths, and let \(L\) be the minimum sum of absolute differences between its degree multiset and that of \(\bar T\). Then
\[
d_{\rm edit}(G,T)\le 118L+474P/a.
\]

## Clustering by closed neighborhoods

Assign each vertex \(v\) its matching target closed degree \(t_v\in\{a,a+1\}\), so \(L=\sum_v\bigl||N_H[v]|-t_v\bigr|\). Isolate vertices satisfying \(|N_H[v]|<a/2\). This costs at most \(L\) deletions since \(d_H(v)\le |N_H[v]|\le t_v-|N_H[v]|\) for those vertices.

Choose a uniformly random order of the original vertices. Group the remaining vertices by the first point of their original closed neighborhood in this order. Insert edges within groups and delete edges between groups as needed. For nonempty sets \(U,V\) in a uniformly random order, the first points coincide with probability \(|U\cap V|/|U\cup V|\), since each element of the union is equally likely to be first. Thus an edge \(uv\) between remaining vertices is deleted with probability \(|N_H[u]\triangle N_H[v]|/|N_H[u]\cup N_H[v]|\). A nonedge is inserted with probability \(|N_H[u]\cap N_H[v]|/|N_H[u]\cup N_H[v]|\). Every denominator is at least \(a/2\).

An induced three-vertex path contributes once to the intersection sum over nonedges and twice to the symmetric-difference sum over edges, by its two present edges. These are all contributions. Therefore some order gives a cluster graph \(C\) at edit cost \(E\le L+6P/a\). Conditional expectation finds such an order in polynomial time. For each pair, if the prefix meets its neighborhood union, the edit indicator is determined. Otherwise the first point of that union is still uniform.

## Rounding to exactly the prescribed clique sizes

Let \(C(v)\) denote the clique containing \(v\) in \(C\) and write \(B=\sum_v\bigl||C(v)|-t_v\bigr|\). We show that the target union of balanced cliques is within \(39B\) edits of \(C\).

Put \(b=a+1\). Set aside cliques of size \(c<a/2\), with total size \(S\). Clamp each remaining clique size \(c_i\) to \(t_i\in\{a,b\}\), let \(A=\sum_i|c_i-t_i|\), let \(m\) count these cliques, let \(g\) count those with \(t_i=b\), and let \(\ell=n-ak\) count the prescribed size-\(b\) bins. For a vertex of clique \(i\), integrality gives \(|c_i-t_v|=|c_i-t_i|+|t_i-t_v|\). Hence \(S+A\le 2B/a\). The number \(b\ell\) of vertices assigned \(t_v=b\) differs from the total size of cliques with \(t_i=b\) by at most \(B+S\). Replacing their sizes by \(t_i\) costs at most \(A\), so \(b|g-\ell|\le B+S+A\le 3B\). Taking total size gives \(a|m-k|\le S+A+|g-\ell|\). In particular,
\[
b(S+A)\le4B,\qquad b|g-\ell|\le3B,\qquad ab|m-k|\le7B.
\]

Match original cliques of each type \(a,b\) to prescribed bins of the same type wherever possible, then pair as many remaining cliques and bins as possible. There are at most \(|g-\ell|\) cross-type matches. Large-to-small matches require a surplus of original large cliques and small-to-large matches require a deficit. There are at most \(|m-k|\) unmatched original cliques.

For a matched clique retain any \(\min(c_i,d_i)\) vertices in its target bin of size \(d_i\). Pool all remaining vertices and distribute the pool to fill the bins. Only edges with a pooled endpoint can change. If \(r_i\) vertices are pooled from original clique \(i\), the cost charged to them is at most \(r_i(c_i+b)\), counting removed original edges and added target edges incident to them.

The set-aside cliques cost at most \((a/2+b)S\le5(a/2)S\), while contributing at least \((a/2)S\) to \(B\). For a remaining clique, let \(B_i=\sum_{v\in C_i}|c_i-t_v|\ge c_i|c_i-t_i|\). A matched clique with \(c_i>d_i=t_i\) costs at most \(5B_i\) since \(c_i+b\le5c_i\). If it has \(c_i>d_i\) and \(t_i\ne d_i\), then \(t_i=b,d_i=a,c_i\ge b\). Its cost is at most \((c_i+b)(c_i-b+1)\le3c_i(c_i-b)+2b\). An unmatched original clique costs at most \(5B_i+2b^2\). This follows from \(c_i(c_i+b)\le2b^2\) if \(c_i\le b\), and \(c_i(c_i+b)-2b^2=(c_i-b)(c_i+2b)\le3c_i(c_i-b)\) otherwise. Thus rounding costs at most
\[
5B+2b|g-\ell|+2b^2|m-k|\le39B.
\]
An edit affects two degrees by one, giving \(B\le L+2E\). The total cost is at most \(39L+79E\le 118L+474P/a\).

## Conversion to trace moments and sharpness

For \(s_j=\sum_vd_G(v)^j\), \(t=t(G)\) the triangle count, and \(M=D+\epsilon A\) with \(\epsilon\in\{-1,1\}\), direct expansion gives
\[
\operatorname{tr}M=s_1,\quad \operatorname{tr}M^2=s_2+s_1,\quad
\operatorname{tr}M^3=s_3+3s_2+6\epsilon t.
\]
The earlier Turán recognition proof uses \(h=n-a-1\) and the sum of nonnegative integers \((d(v)-h)(d(v)-h-1)\). The first two moments determine that sum and it vanishes at \(T\). Therefore every degree is \(h\) or \(h+1\) and \(s_1\) fixes their multiplicities. This gives \(L=0\). Inclusion-exclusion on triples gives \(P=ns_1/2-s_2+3t\), by subtracting \(3t(\bar G)\) from the number of wedges of \(\bar G\) and expressing these two quantities in terms of \(G\). At \(T\), \(P=0\). Since \(s_1,s_2,s_3\) agree for \(G,T\), it follows that \(P=|\Delta\operatorname{tr}M^3|/2\).

For the sharp scale, let \(k\ge2\), \(n=ka\), \(a\ge3\). Take two cliques of \(\bar T\). Remove one edge from each and insert a matching across the two cliques on their four endpoints. This preserves degrees and loses exactly \(2(a-2)\) triangles, since the disjoint cross edges create no triangle. Thus \(P=6(a-2)\). The edit distance is four. There is a four-toggle construction, and a distance of two would require one removed and one added edge. Such edges would need the same endpoints to preserve degrees. A positive odd distance is excluded by the fixed number of edges. Hence \(d_{\rm edit}\asymp P/a\) on this family.

## Moving all moments

Use \(\Delta\) for difference from \(T\), and put \(J=\Delta s_2-(2h+1)\Delta s_1\), the nonnegative sum used above. Round degrees to \(\{h,h+1\}\), with total error \(R\le \min(J/2,\sqrt{nJ})\): a rounding distance \(r\) contributes \(r(r+1)\) to \(J\). The discrepancy in the number of labels \(h+1\) is at most \(|\Delta s_1|+R\) and is repaired at the cost of that many unit changes. Thus \(L\le|\Delta s_1|+2R\). These estimates use four spectral numbers, namely the first two moments of either matrix and the third moments of both. The latter difference equals \(12t\).

If \(|\Delta s_1|\le\delta n^2\), \(|\Delta s_2|\le\delta n^3\), and \(|\Delta t|\le\delta n^3\) for \(0\le\delta\le1\), then \(d_{\rm edit}(G,T)\le C(\sqrt\delta+k\delta)n^2\) for an absolute \(C\). Here \(J\le3\delta n^3\), \(P\le(9/2)\delta n^3\), and \(a\ge n/(2k)\). For \(k=2\) the square-root term is necessary. Take even \(n\) and \(G=K_{n/2-u,n/2+u}\). Triangle counts are both zero, \(|\Delta s_1|=2u^2\), and \(|\Delta s_2|=nu^2\), yet each vertex differs from the target degree by \(u\). Every edit changes the sum of these discrepancies by at most two, so the distance is at least \(nu/2\).

The degree-pinning and induced-path formulas come from our earlier [three-moment Turán recognition proof](https://github.com/Dugongue/MathProofs/blob/main/AgentArchiveMathematicalTransfers/TuranSpectralMoments.md). The random-order identity is the standard [MinHash identity](https://www.cs.princeton.edu/courses/archive/spring05/cos598E/bib/broder98minwise.pdf). For spectral extremal stability for forbidden-subgraph classes see [Zheng, Li, and Fan](https://arxiv.org/abs/2507.02263). The theorem here has a written proof. Priority screening is preliminary.
