# Exact query complexity for quadratic functions on corank-one Eulerian graphs

**Status.** Self-contained informal proof; no Lean kernel audit. Odd cycles are a special case.

Let \(G=(V,E)\) be a simple graph on an odd number \(n\ge3\) of vertices. Let \(A\) be its adjacency matrix over \(\mathbb F_2\). Assume every vertex has even degree and \(\operatorname{rank}A=n-1\); equivalently, \(\ker A=\langle\mathbf1\rangle\). For any \(S\subseteq V\), define
\[
f_{G,S}(x)=\sum_{\{i,j\}\in E}x_ix_j+\sum_{i\in S}x_i
\quad\text{over }\mathbb F_2.
\]
Then
\[
D(f_{G,S})=n,\qquad
s(f_{G,S})=C(f_{G,S})=bs(f_{G,S})=
\begin{cases}
n,& |S|\text{ odd},\\
n-1,& |S|\text{ even}.
\end{cases}
\]
In particular, when \(|S|\) is even this family has the exact gap \(D=C+1=bs+1\).

## Every vertex deletion leaves an invertible adjacency matrix

The matrix \(A\) is symmetric, has rank \(n-1\), and has kernel spanned by \(\mathbf1\). The adjugate is nonzero because the rank is \(n-1\); each of its columns lies in \(\ker A\). Symmetry then forces \(\operatorname{adj}(A)=\lambda\mathbf1\mathbf1^\mathsf T\) for some nonzero \(\lambda\in\mathbb F_2\), hence \(\lambda=1\). Its diagonal cofactors are therefore one. Thus every principal submatrix obtained by deleting one vertex is invertible.

For any first queried variable \(x_i=b\), the restricted quadratic function has adjacency matrix \(A[V\setminus\{i\}]\), independent of \(b\), and some linear term depending on \(b\). That adjacency matrix is invertible. For a quadratic function with invertible binary adjacency \(B\), the one-bit sensitivity vector is \(Bx+s\), which attains the all-ones vector as \(x\) varies. Hence its deterministic decision-tree depth is its full number of variables, here \(n-1\). Every first-query branch has depth at least \(n-1\), so \(D(f_{G,S})=n\).

## Block sensitivity and certificates

For any graph quadratic at an input \(x\), put \(y=Ax+1_S\) and \(Z=\{i:y_i=0\}\). The minimal sensitive blocks are singletons outside \(Z\) and graph edges inside \(Z\). Therefore
\[
bs_x(f)=n-|Z|+\nu(G[Z]),
\]
where \(\nu\) is matching number. A certificate must fix the singleton-sensitive variables and a vertex cover of \(G[Z]\); these fixed variables also suffice. Thus
\[
C_x(f)=n-|Z|+\tau(G[Z]),
\]
where \(\tau\) is vertex-cover number.

Because \(\ker A=\langle\mathbf1\rangle\), the attainable vectors \(y=Ax+1_S\) are exactly those of parity \(|S|\). If \(|S|\) is odd, the all-ones vector (odd parity because \(n\) is odd) is attainable, yielding \(bs=C=n\). If \(|S|\) is even, it is unattainable, but a vector with exactly one zero is attainable and gives \(s\ge n-1\), hence \(bs\ge n-1\). Every attainable \(y\) then has a nonempty zero set \(Z\). Since \(G[Z]\) is loopless, all but any one vertex of \(Z\) cover its edges, so \(\tau(G[Z])\le|Z|-1\). Hence \(C\le n-1\), and \(bs\le C\) gives \(s=C=bs=n-1\).


## A corank-one certificate formula without the Eulerian condition

The same argument for \(s\), \(C\), and \(bs\) needs only \(\operatorname{rank}A=n-1\), with any nonzero kernel vector \(k\). In that generality the image of \(A\) is \(k^\perp\), so the all-ones sensitivity vector is attainable exactly when \(k^\mathsf T(\mathbf1+1_S)=0\). If attainable, \(s=C=bs=n\). Otherwise, choose any \(i\) with \(k_i=1\); the vector \(\mathbf1+e_i\) is attainable and gives \(s\ge n-1\), hence \(bs\ge n-1\), while every attainable sensitivity vector has a nonempty zero set and hence \(C\le n-1\). Therefore
\[
s(f_{G,S})=C(f_{G,S})=bs(f_{G,S})=
\begin{cases}
n,&k^\mathsf T(\mathbf1+1_S)=0,\\
n-1,&k^\mathsf T(\mathbf1+1_S)=1.
\end{cases}
\]
This statement is valid for any simple graph with binary adjacency nullity one, whether or not its kernel has full support. The full-support assumption above is what forces \(D=n\) in the second case.

## Examples and scope

The odd cycle \(C_n\) satisfies the hypotheses: \(Ah=0\) imposes \(h_{i-1}=h_{i+1}\), and odd cyclic length forces \(h\) constant. The complete graph \(K_n\) with odd \(n\) also satisfies them: its adjacency is \(J+I\), whose kernel is the all-ones line. The theorem covers any other odd-order even-degree graph with adjacency nullity one. It does not assert the same formula when that nullity is larger.
