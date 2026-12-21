# An infinite exact certificate-complexity formula for alternating singularity

**Status.** Self-contained informal proof, including a finite four-state matrix calculation. No Lean kernel audit. The scope is \(12\mid n\).

For an alternating \(n\times n\) matrix \(A\) over \(\mathbb F_2\), let \(f_n(A)=1\) iff \(A\) is singular. There are \(N=\binom n2\) input bits. For every positive multiple \(n\) of 12,
\[
C_1(f_n)=\binom n2-\binom{n/3}2.
\]

## Upper bound for every singular input

The kernel of a singular alternating matrix of even order has dimension at least two. Choose independent kernel vectors \(u,v\). Each coordinate contributes either zero or two to the sum of the support sizes of \(u,v,u+v\). One of these vectors therefore has support at most \(2n/3\). Fixing all matrix entries incident with its support preserves the kernel vector, while at least \(n/3\) vertices and their \(\binom{n/3}2\) mutual entries remain free. Thus \(C_1(f_n)\le N-\binom{n/3}2\).

## A corank-two witness

Write \(n=6h\) with even \(h\ge2\), and \(m=n/2=3h\). Index vertices by \(0,\ldots,n-1\). Let \(A\) have cycle edges \(\{i,i+1\}\) and antipodal edges \(\{i,i+m\}\), modulo \(n\). Its circulant symbol is \(z+z^{-1}+z^m\). Since \(z^n-1=(z^m-1)^2\), each common root with \(z^2+1+z^{m+1}\) satisfies \(z^m=1\), and hence \(z^2+z+1=0\). Both primitive cube roots occur because \(3\mid m\), and they are simple roots of the latter polynomial because its derivative is \(z^m=1\) there. The gcd is exactly \(z^2+z+1\), giving \(\operatorname{rank} A=n-2\). A kernel basis consists of the repeating words 110 and 101.

The coordinate labels from this basis are the three distinct nonzero vectors of \(\mathbb F_2^2\), according to vertex residue modulo three. At a corank-two alternating matrix, flipping one entry yields an invertible matrix iff its endpoint labels are independent. Indeed, if a nonzero kernel vector vanishes at both endpoints, it survives the flip. If the kernel projection to the two endpoint coordinates is an isomorphism, split the space into that kernel and the complement whose endpoint coordinates vanish. The original alternating form is nondegenerate on the complement, while the flip adds a nondegenerate two-dimensional alternating block on the kernel, with no cross terms. Thus a 1-certificate at \(A\) may leave free only edges within one residue class. Put \(t=2h\); there are \(3\binom t2\) such candidate free edges.

For \(g\in\{0,1,2\}\), \(s\in\mathbb Z/t\), and \(1\le d\le h\), set
\[
E(g,s,d)=\{g+3(s\bmod t),\,g+3((s+d)\bmod t)\}.
\]
For \(d<h\), the \(t\) translates are distinct. For \(d=h\), only \(h\) are distinct.

## An explicit triangle factor of the pair-conflict graph

For \(d<h\), put \(e=h-d\), and for \(d=h\), put \(e=h\). Choose phases \(b,c\) by the first applicable row:

| Case | Condition | \(b\) | \(c\) |
|---|---|---:|---:|
| A | \(d=h\) | 0 | 0 |
| B | \(d=1\) | 1 | \(h\) |
| C | \(d=h-1\) | \(h-1\) | \(2h-2\) |
| D | \(d=h-2\) | \(h-1\) | \(h-3\) |
| E | remaining odd \(d\) | \(d\) | \(d-2\) |
| F | remaining even \(d\), \(2d-h+2\le0\) | 0 | \(d\) |
| G | remaining even \(d\), \(2d-h+2>0\) | \(2d-h+2\) | \(d\) |

Case D requires \(h\ge4\). Take the triple
\[
\big(E(0,0,d),E(1,b,e),E(2,c,e)\big)
\]
and all its rotations by \(3s\) vertices, with \(0\le s<t\) for \(d<h\) and \(0\le s<h\) for \(d=h\). These triples partition all candidate free edges: within each residue class, the distance map is \(d\mapsto h-d\) on \(1,\ldots,h-1\), and fixes \(h\). The number of triples is \((h-1)t+h=\binom t2\).

Each triple is a clique in the pair-conflict graph: deleting the four endpoints of any two of its edges leaves an invertible principal submatrix of \(A\). Rotation preserves this property. Here is a uniform verification.

## Four-state transfer calculation

View the graph as \(m\) columns. Column \(j\) contains top vertex \(j\) and bottom vertex \(j+m\). Each column has a rung; consecutive columns have horizontal top and bottom edges; the wrap between columns \(m-1\) and 0 swaps top and bottom. The Pfaffian of an even principal adjacency matrix over \(\mathbb F_2\) is the parity of perfect matchings of its induced graph.

A state \(a\in\{0,1,2,3\}\) records the top/bottom vertices matched to the preceding column, using bits 1 and 2. For a column with present-vertex mask \(p\), define
\[
T_p[a,b]=1 \quad\Longleftrightarrow\quad
a,b\subseteq p,\quad a\cap b=\varnothing,\quad
p\setminus(a\cup b)\in\{\varnothing,\{\mathrm{top},\mathrm{bottom}\}\}.
\]
The final alternative matches the two remaining vertices by the rung. In state order 0,1,2,3, the full-column matrix is
\[
U=T_3=
\begin{pmatrix}1&0&0&1\\0&0&1&0\\0&1&0&0\\1&0&0&0\end{pmatrix},
\qquad U^6=I.
\]
If \(P=T_{p_0}\cdots T_{p_{m-1}}\), twisted-wrap matching parity is
\[
\mathcal P(P)=P[0,0]+P[1,2]+P[2,1]+P[3,3]\pmod2.
\]

For a direct symbolic check of the table, here are the marked columns of the three base edges. The notation \(j_T\) or \(j_B\) means the top or bottom vertex of column \(j\); \(m=3h\). The ranges and inequalities in the phase table ensure that the displayed column indices lie in \([0,m-1]\).

| Case | Edge 0 | Edge 1 | Edge 2 |
|---|---|---|---|
| A | \(0_T,0_B\) | \(1_T,1_B\) | \(2_T,2_B\) |
| B | \(0_T,3_T\) | \(4_T,1_B\) | \(2_B,(m-1)_B\) |
| C | \(0_T,(m-3)_T\) | \((m-2)_T,1_B\) | \((m-4)_B,(m-1)_B\) |
| D | \(0_T,(m-6)_T\) | \((m-2)_T,4_B\) | \((m-7)_T,(m-1)_T\) |
| E | \(0_T,(3d)_T\) | \((3d+1)_T,1_B\) | \((3d-4)_T,(m-4)_T\) |
| F | \(0_T,(3d)_T\) | \(1_T,(m-3d+1)_T\) | \((3d+2)_T,2_B\) |
| G | \(0_T,(3d)_T\) | \((6d-m+7)_T,(3d+7)_T\) | \((3d+2)_T,2_B\) |

In cases F and G, the inequalities \(2d-h+2\le0\) and \(>0\), respectively, fix the order of the marked columns. The other cases have the order visible from their ranges. Taking any two edge columns from a row, merging duplicate column indices, and reducing consecutive full-column gaps modulo 6 gives the signature table below.
The following table makes the remaining calculation finite. The code \((g_1,p_1)\cdots(g_k,p_k);g_*\) denotes \(U^{g_1}T_{p_1}\cdots U^{g_k}T_{p_k}U^{g_*}\). Each \(g\) is the number of full columns before the next marked column, reduced modulo 6; \(g_*\) counts the final full columns. Deleting a top vertex makes its mask 2, deleting a bottom vertex makes it 1, and deleting both makes it 0. Substitute the phase formulas into the four endpoint positions, sort their marked columns, and reduce the gaps modulo 6. Writing \(h=2q\) and \(d=2r\) or \(2r+1\), as appropriate, shows that every gap residue is constant within each case; the case inequalities fix the column ordering.

| Case | Pair 0,1 | Pair 0,2 | Pair 1,2 |
|---|---|---|---|
| A | (0,0)(0,0);4 | (0,0)(1,0);3 | (1,0)(0,0);3 |
| B,C | (0,2)(0,1)(1,2)(0,2);1 | (0,2)(1,1)(0,2)(1,1);0 | (1,1)(0,1)(1,2)(0,1);0 |
| D | (0,2)(3,1)(1,2)(3,2);1 | (0,2)(4,2)(0,2)(4,2);0 | (4,1)(0,2)(4,2)(0,2);0 |
| E | (0,2)(0,1)(1,2)(0,2);1 | (0,2)(4,2)(3,2)(4,2);3 | (1,1)(3,2)(4,2)(3,2);3 |
| F | (0,2)(0,2)(4,2)(0,2);4 | (0,2)(1,1)(3,2)(1,2);3 | (1,2)(0,1)(5,2)(4,2);4 |
| G | (0,2)(0,2)(4,2)(0,2);4 | (0,2)(1,1)(3,2)(1,2);3 | (2,1)(4,2)(0,2)(4,2);4 |

Multiplying these four-by-four matrices gives \(\mathcal P=1\) for all three products in every row. Hence each corresponding \((n-4)\)-vertex principal submatrix is invertible.

## Certificate lower bound

For any set \(F\) of free entries in a 1-certificate at \(A\), the multilinear polynomial \(\operatorname{Pf}(A+X_F)\) vanishes identically, since it vanishes on every Boolean assignment. The singleton coefficients exclude between-class entries. For two entries in one displayed triple, their endpoints are disjoint and their degree-two coefficient is the Pfaffian of the invertible principal submatrix obtained by deleting those endpoints. Thus \(F\) contains at most one entry per triple. The factor has \(\binom t2\) triples, so \(|F|\le\binom t2\), and every certificate at \(A\) fixes at least \(N-\binom t2\) entries. This matches the upper bound.

**Scope.** The phase construction proves the formula for \(12\mid n\). It does not settle other even orders. No external novelty claim is made.
