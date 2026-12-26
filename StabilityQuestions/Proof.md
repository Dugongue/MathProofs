# Nineteen directions force finite witnesses for quantum coloring of complex spheres

For every $n\ge3$ the graph
$$
 L_n=G_{19}\vee K_{n-3}
$$
of [Lalonde, *Quantum Colorings of Spheres*, §1.2 and §4.2](https://arxiv.org/abs/2606.10872) has quantum chromatic number $n+1$. Here $G_{19}$ denotes the nineteen-vertex starting graph and $\vee$ denotes the graph join.

This proves the conjecture following Lalonde's Theorem 1.5 and gives the requested finite witnesses for his complex sphere theorem. He proved the rank-one case. We exclude $n$ colors by projections on **any** nonzero Hilbert space, without a rank bound or a trace. For the real sphere we also give a finite extension test at the ambient number of colors.

## 1. Graph and results

An operator $n$-coloring assigns to each vertex a partition of identity by $n$ orthogonal projections on a common nonzero complex Hilbert space $\mathcal H$. Projections of the same color at adjacent vertices must multiply to zero. Equivalently one can use projections in any nonzero unital $C^*$-algebra by faithful representation. Finite-dimensional operator colorability is quantum colorability. In particular ruling out operator colorings also rules out perfect commuting strategies for the finite coloring game by the tracial characterization. See [Ortiz and Paulsen](https://arxiv.org/abs/1505.00483) for the operator algebra formulation.

Use the orthogonality graph of the following directions in $\mathbb C^3$, in the order displayed. These are Lalonde's directions in normal form with positive phase choices.
$$
\begin{array}{c|l}
 1,2,3 & e_1,e_2,e_3\\
 4,5,6,7,8,9 & e_1\pm e_2,\quad e_1\pm e_3,\quad e_2\pm e_3\\
 10,11,12,13 & (1,1,1),\ (1,1,-1),\ (1,-1,1),\ (1,-1,-1)\\
 14,15,16 & (1,0,i),\ (0,1,i),\ (1,-i,0)\\
 17,18,19 & (1,1,-i),\ (1,i,-i),\ (1,i,1).
\end{array}
$$
Each pair lists plus first. To form $L_n$ add the other $n-3$ axes perpendicular to these directions and to one another.

**Theorem 1.** The least number of colors of $L_n$ in the operator, quantum and classical models is $n+1$. In particular $n+16$ vertices of the complex unit sphere suffice to rule out $n$ colors, while the complex orthogonal rank of the graph is $n$.

Indeed the axes force orthogonal rank at least $n$ and the directions after normalization realize it. An upper coloring on the first nineteen vertices is Lalonde's
$$
 (1,2,3,2,1,3,1,3,2,3,2,4,1,1,2,1,3,2,3)
$$
as one checks on the listed directions. Use fresh colors on the other axes. It remains to exclude an operator $n$-coloring. Fewer colors would allow one by padding with zeros.

**Theorem 2.** On the real unit sphere in $\mathbb R^n$, $n\ge3$, take the $n$ axes, both pair diagonals for each unordered pair, and all four sign directions on each coordinate triple containing axis one. Take one unit representative for each direction, with edges for orthogonality. Every operator $n$-coloring of this finite graph extends to one of the entire real sphere on the same space. In finite dimension this preserves a common rank if prescribed. The graph has $n+2\binom n2+4\binom{n-1}2$ vertices.

## 2. Rigidity from summing over colors

In any operator $n$-coloring, on an $n$-clique each color sums to identity. Indeed all column sums are projections bounded by identity and their sum is $nI$. Fix a triple of coordinate axes for which we have the thirteen directions in the first three rows above, that is, axes, pair diagonals and signs. These are the [Yu–Oh directions](https://arxiv.org/abs/1109.4396). Suppose we have the full $n$-clique of axes and all thirteen directions are adjacent to the outside axes.

Fix a color and work on the sum of the three corresponding axis spaces, with identity $L$. Every projection of this color in the triple is supported there. The two diagonal projections for each pair split that pair by the clique observation. Let $R_k$ be their difference, positive diagonal minus negative diagonal, for the pair omitting axis $k$. It is a reflection there, zero on axis $k$. Write $E_k$ for the axis projections and $\pi_k=L-E_k$. Index the sign directions by signs $s$ of product one, taking the representative of that product. Let $B_s$ be their projections. Then
$$
 R_k B_s=s_k\pi_k B_s .                                        \tag{1}
$$
Indeed $s_k$ is the product of the other two signs, so the opposite pair diagonal is perpendicular to this direction.

Consider two operators on the external direct sum of the four ranges of $B_s$,
$$
 S(b)=\sum_s b_s,\qquad T(b)=\sum_s\sum_k s_k E_k b_s .
$$
We claim
$$
 3S^*S+T^*T=4I .
$$
The diagonal blocks give four times identity. For distinct $s,t$ let $k$ be their unique agreeing index. For each of the other indices $j$, (1) gives $B_s\pi_j B_t=0$. Hence $B_sE_jB_t=B_sB_t$ for those two indices, while $B_sE_kB_t=-B_sB_t$. The signed sum in the off-diagonal block of $T^*T$ is therefore $-3B_sB_t$.

Consequently $\sum_s B_s=SS^*\le(4/3)L$. Summing over all colors gives equality, since the left sides sum to $4I$ and the right sides to $(4/3)3I$. Thus equality holds for each color. The displayed identity now gives $TS^*=0$ by multiplying on the left by $S$ and on the right by $S^*$.

Put $A_k=\sum_s s_k B_s$. We have $E_k A_k=0$ by $TS^*=0$, and (1) gives $\pi_k A_k=(4/3)R_k$. Inverting the four sign sums yields
$$
 B_s=\tfrac13\left(L+\sum_k s_kR_k\right).
$$
Comparing sign coefficients in $B_s^2=B_s$ gives
$$
 R_iR_j+R_jR_i=R_k\qquad(\{i,j,k\}=\{1,2,3\}).
$$
Compress to either axis $i$ or $j$ to see that $R_k$ has zero diagonal blocks. Its off-diagonal blocks are mutually adjoint unitaries between these axes because $R_k^2=\pi_k$. Taking the $(i,j)$ block in the same equation shows that the identifications through the third axis equal the direct ones. Thus after identifying the three axes with one Hilbert space, the pair diagonals are $(u,\pm u)$ and the sign spaces are $(s_1u,s_2u,s_3u)$ by the formula for $B_s$. The conclusion includes the case of the zero space for a color.

## 3. Moving between axis spaces

For the triple in Theorem 1 let $M_c$ be the first axis space of color $c$, and $M=\bigoplus_c M_c$. Let $U_i:M\to\mathcal H$ send each summand to the corresponding $i$th axis of that color using the identifications above. Each $U_i$ is unitary by the partition at vertex $i$. The positive pair diagonal likewise gives the unitary $(U_i+U_j)/\sqrt2$. Hence for $i\ne j$
$$
 T_{ij}=U_i^*U_j=-U_j^*U_i
$$
is a skew-adjoint unitary with zero diagonal blocks by color, since within a color the axes are orthogonal. In particular $T_{12},T_{13},T_{23}$ anticommute pairwise, as follows from $T_{ij}T_{jk}=T_{ik}$ and $T_{ij}^*=-T_{ij}$.

This already proves Theorem 2. Use all triples through axis one to identify the $n$ axes coherently for each color. Every pair involving one has a fixed positive diagonal, and every other pair uses the identification through one. Obtain $U_1,\ldots,U_n$ as above. For a real unit vector $x$ the operator $U(x)=\sum_i x_i U_i$ is unitary, since both $U_i^*U_j+U_j^*U_i$ and $U_iU_j^*+U_jU_i^*$ vanish for distinct indices. Use the projections onto $U(x)M_c$. For orthogonal $x,y$ the diagonal blocks of $U(x)^*U(y)$ vanish by the dot product and the zero diagonal blocks of $T_{ij}$. These projections agree with all the original ones by Section 2. This proves the extension assertion.

### A complementary subspace identity

Return to three axes. For an orthonormal pair $x,y\in\mathbb R^3$ write
$$
 F=(U(x),U(y)):M\oplus M\to\mathcal H,\qquad
 K(T)=\begin{pmatrix}0&T\\-T&0\end{pmatrix},
 \qquad T=U(x)^*U(y).
$$
Then $F^*F=I+K(T)$, $FF^*=2I$, and $K=K(T)$ is a self-adjoint unitary with zero diagonal blocks for the decomposition into $M_c\oplus M_c$.

Suppose a vertex has its color spaces contained, for each $c$, in the two-axis space $U(x)M_c\oplus U(y)M_c$. Let $P$ project onto the direct sum of these spaces of the vertex in the pair coordinates. Thus $P$ is block diagonal by color. The restriction of $F$ to $\operatorname{ran}P$ is unitary onto $\mathcal H$, by the partition at that vertex. In particular $PKP=0$ and $FPF^*=I$. Therefore
$$
 P+KPK\le I,\qquad (I+K)P(I+K)=I+K.
$$
Taking the color diagonal blocks of the second identity shows that the positive difference $I-P-KPK$ has zero diagonal blocks. It vanishes, since its positive square root kills each summand. Consequently
$$
 K(\operatorname{ran} P)=(\operatorname{ran}P)^\perp.           \tag{2}
$$
No dimension comparison is used.

Two elementary observations will be useful.

* If $K(T)$ exchanges a closed subspace $A$ and its orthogonal complement then so does it for $D^{-1} A$, where $D$ is any invertible real two-by-two scalar matrix acting on the pair. Indeed $K(T)D^{-1}=(\det D)^{-1}D^{\mathsf T}K(T)$.
* If $C\subseteq W$ and self-adjoint unitaries $K_C,K_W$ exchange the respective spaces with their orthogonal complements, then
$$
 C\subseteq W\subseteq K_W K_C C .
$$
If $K_W K_C$ has finite order, iteration gives equality. This applies whenever one of the two unitaries is $K(T_{ij})$ and the other is a normalized signed sum of it and one of the other two pair matrices. Indeed the two pair matrices anticommute and square to identity. Their product squares to minus identity, so the product with the normalized sum has eighth power identity.

## 4. Six directions and a contradiction

Write $A,B,C$ for the subspaces in $M\oplus M$ read from vertices 14, 15, 16 on ordered axis pairs $13,23,12$, respectively. These pairs are forced by their edges to the omitted axes. Each space is exchanged with its orthogonal complement by the associated $K(T_{ij})$ by (2).

For vertices 17, 18, 19 their edges to 5, 8, 7 respectively give the forms below in the triple coordinates. The parameters $u,v$ in the table stand for vectors in each $M_c$. The table also lists the other required perpendicularities and the matrix $T$ in (2) for the indicated orthonormal parametrization.

| Vertex | Triple coordinates | Pair-coordinate conditions | $T$ |
|---|---|---|---|
| 17 | $(u/\sqrt2,u/\sqrt2,v)$ | $(u/\sqrt2,v)\in A^\perp\cap B^\perp$ | $(T_{13}+T_{23})/\sqrt2$ |
| 18 | $(u,v/\sqrt2,-v/\sqrt2)$ | $(u,-v/\sqrt2)\in A^\perp$, $(u,v/\sqrt2)\in C^\perp$ | $(T_{12}-T_{13})/\sqrt2$ |
| 19 | $(u/\sqrt2,v,u/\sqrt2)$ | $(v,u/\sqrt2)\in B^\perp$, $(u/\sqrt2,v)\in C^\perp$ | $(T_{12}-T_{23})/\sqrt2$ |

Indeed within each color the three axes are orthogonal, so one simply drops the unused coordinate when testing against a pair vertex. Each row gives two inclusions of the actual subspace of parameters $(u,v)$ into inverse images of orthogonal complements under invertible real two-by-two scalar matrices. Both inclusions are equalities. The parameter subspace satisfies (2) with the listed $T$, and the two containing subspaces satisfy (2) with the respective pair matrices by the first observation. The second observation now applies to each inclusion.

Consequently, writing $D_0(u,v)=(u,-v)$ and $S_0(u,v)=(v,u)$, we obtain
$$
 A=B,\qquad C=D_0 A,\qquad C=S_0 B.
$$
In particular $A$ is invariant under $D_0 S_0$. Both $D_0$ and $S_0$ anticommute with every $K(T)$. Thus the exchanges for $B,C$ imply that **all three** $K(T_{ij})$ exchange $A$ with $A^\perp$. Since
$$
 K(T_{ij})=(D_0 S_0)\operatorname{diag}(T_{ij},T_{ij}),
$$
each of the three block diagonal unitaries must also exchange $A$ with its complement. This is impossible. The product for pairs $12$ and $23$ preserves $A$ but equals the one for $13$, which exchanges it with $A^\perp$. The ambient space is nonzero. This proves Theorem 1.

For fixed $n$ the obstruction also yields a positive operator-norm error threshold independent of Hilbert space. If partitions at the vertices had all same-color edge products tending to zero in operator norm along a sequence of spaces, their classes in the product of the bounded-operator algebras modulo norm-null sequences would give a coloring over a nonzero unital $C^*$-algebra. This contradicts Theorem 1. The argument does not give a numerical threshold.
