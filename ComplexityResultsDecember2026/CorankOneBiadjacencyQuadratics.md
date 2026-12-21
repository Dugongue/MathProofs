# Exact bipartite quadratic query depth for square biadjacency of corank one

**Status.** Self-contained informal theorem; no Lean kernel audit. It handles the double-defect cases outside the one-sided saturation condition.

Let \(G=(L\sqcup R,E)\) be a bipartite graph with \(|L|=|R|=m\), and let its binary \(m\times m\) biadjacency matrix \(B\) have rank \(m-1\). Let nonzero \(u,v\in\mathbb F_2^m\) span \(\ker B^\mathsf T\) and \(\ker B\), respectively. For
\[
f(x_L,x_R)=x_L^\mathsf T Bx_R+s_L^\mathsf T x_L+s_R^\mathsf T x_R
\]
define the two defect bits
\[
\delta_L=u^\mathsf T(\mathbf1_L+s_L),\qquad
\delta_R=v^\mathsf T(\mathbf1_R+s_R).
\]
Let \(U=\{i\in L:u_i=1\}\), \(V=\{j\in R:v_j=1\}\). Then \(D(f)=C(f)=bs(f)\), with the following exact value:

| Defects | Condition | Common value |
|---|---|---:|
| \((0,0)\) | any \(G\) | \(2m\) |
| exactly one is 1 | any \(G\) | \(2m-1\) |
| \((1,1)\) | at least one edge joins \(U\) and \(V\) | \(2m-1\) |
| \((1,1)\) | no edge joins \(U\) and \(V\) | \(2m-2\) |

## Local certificate and block formulas

At input \(x\), the vector of sensitive singletons is \(y=(s_L+Bx_R,s_R+B^\mathsf T x_L)\). Put \(Z=\{i:y_i=0\}\). The minimal sensitive blocks are the singletons outside \(Z\) and the edges of \(G[Z]\). Consequently \(bs_x=2m-|Z|+\nu(G[Z])\), where \(\nu\) is matching number. A certificate must fix all vertices outside \(Z\) and a vertex cover of \(G[Z]\), and this suffices; hence \(C_x=2m-|Z|+\tau(G[Z])\). Since \(G[Z]\) is bipartite, König's theorem gives \(C_x=bs_x\) at every input.

The two sensitivity halves vary independently with \(x_R\) and \(x_L\). Since \(B\) has corank one, \(y_L\) ranges over exactly the vectors satisfying \(u^\mathsf T(y_L+s_L)=0\); analogously \(y_R\) satisfies \(v^\mathsf T(y_R+s_R)=0\). If \(\delta_L=0\), \(y_L=\mathbf1_L\) is attainable; if \(\delta_L=1\), each \(y_L=\mathbf1_L+e_i\) with \(i\in U\) is attainable, but the all-ones vector is not. The same statements hold on \(R\).

## Zero or one defect

With no defects, both sensitivity halves can be all ones simultaneously, giving \(bs=2m\), and querying every variable is optimal. With one defect, choose one zero in its side and all ones in the other, giving \(bs\ge2m-1\). Every sensitivity vector has at least one zero, so \(C\le2m-1\). Query the nondefective side first. The residual function is linear on the defective side; its coefficient vector cannot be all ones, so this algorithm uses at most \(m+(m-1)=2m-1\) queries. Hence equality.

## Two defects with a support edge

If \(ij\in E\) with \(i\in U,j\in V\), choose sensitivity vector with zeros only at \(i,j\). Those two zero vertices form a sensitive two-bit block. The other \(2m-2\) variables are sensitive singletons, so \(bs\ge2m-1\). At least one zero is unavoidable, giving \(C\le2m-1\). Query either entire side first; the other side's residual coefficient vector cannot be all ones, so \(D\le2m-1\). Hence equality.

## Two defects without a support edge

Every attainable sensitivity vector has at least one zero in \(U\) and one in \(V\). If it has exactly two zeros, they are nonadjacent, so \(bs_x=2m-2\). If it has at least three zeros, \(\nu(G[Z])\le\lfloor |Z|/2\rfloor\), also giving \(bs_x\le2m-2\). Choosing exactly one zero in each support attains \(bs=2m-2\), hence \(C=2m-2\) by the local bipartite equality.

For the matching decision tree, first query every vertex outside \(U\cup V\). No edge joins \(U\) to \(V\), and there are no edges within either color class, so the remaining function on \(U\cup V\) is linear. Its coefficient on \(U\) is already determined because no unqueried vertex of \(V\) is adjacent to \(U\); likewise the coefficient on \(V\) is determined. The defect parity \(u^\mathsf T(\mathbf1_L+y_L)=1\) guarantees at least one zero coefficient in \(U\), and \(v^\mathsf T(\mathbf1_R+y_R)=1\) guarantees at least one in \(V\). Query all remaining variables with nonzero coefficients and omit those two. The depth is at most \(2m-2\), proving equality.

The result allows arbitrary connected or disconnected bipartite graphs with this biadjacency rank, including graphs with multiple cycles. It does not claim the same for biadjacency corank at least two.
