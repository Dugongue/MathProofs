# A block with two simple spectra

Work over an algebraic closure in any characteristic. Let $n\ge5$, $1\le k\le(n-1)/2$. Give $V$ basis $v_i$ for $i\in[n]$ and $W$ basis $w_J$ indexed by the $k$-subsets. For each $(k+1)$-subset $A$ take
$$
s_A=\sum_{i\in A}a_{i,A}v_i\otimes w_{A-i},\qquad S=\langle s_A\rangle.
$$
The coefficients are independent parameters. Write $M$ for wedge multiplication from $(V\otimes W)\otimes\Lambda^k V$ to $\Lambda^{k+1}V\otimes W$, wedging the first vector on the left. Write $M_S$ for its restriction to $S\otimes\Lambda^k V$.

We prove that $M_S$ is generically invertible. With inclusion understood put
$$
E=\operatorname{Tr}_{\Lambda^k V}(M_S^{-1}M),\qquad
F=(1\otimes{\rm transpose})(E)
\in\operatorname{End}(V\otimes W^*).
$$
Transpose acts on the second endomorphism factor only. For odd $d\ge3$ nonzero in the field, both
$$
U=\operatorname{Tr}_{W^*}(F^d),\qquad
H=(\operatorname{Tr}_V(F^d))^{\rm transpose}
$$
are diagonal with pairwise distinct entries within each matrix, generically. Each diagonal entry is nonconstant. Also $E(v_i\otimes w_{A-i})$ is generically a nonzero multiple of $s_A$ for every $i\in A$.

Indeed the diagonal torus with weights $e_i$ on $V$ and $\sum_{j\in J}e_j$ on $W$ preserves $S$. This gives diagonality and the asserted form of $E$ since its image lies in $S$. We use the full algebraic torus, including in small characteristic.

## Invertibility and a specialization

Decompose by multiset union of the column index $A$ with its wedge index. Let $R$ be the repeated set of size $k-r$ and $I$ the singles of size $2r+1$. Columns correspond to $(r+1)$-sets $D\subset I$ with $A=R\cup D$, and rows to $r$-sets in $I$ indexing the part of the output $W$ label outside $R$. Entries join $D$ to $D-i$ with coefficient $\pm a_{i,R\cup D}$. Each variable occurs only once within this block. The regular bipartite graph has a perfect matching by Hall's theorem, proving generic invertibility by the determinant expansion.

Take a core $C$ of size $k-1$ disjoint from $1,2,3,4$. On the five oriented edges $12,23,31,24,41$ set the coefficients at $i,j$ of $s_{Cij}$ to $1,-b_{ij}$ respectively, where juxtaposition denotes union and
$$
b_{12}=b_{23}=b_{24}=-1,\quad b_{31}=-1+z/X,\quad b_{41}=-1+z/Y.
$$
Keep $X,Y$ and every unspecialized coefficient independent. At $z=0$ the only singular blocks have $R=C$ and singles $123$ or $124$.

Here are details of the last assertion. Any matching whose chosen specialized edges support no alternating cycle consisting entirely of specialized entries gives a unique monomial in the independent variables. Indeed another occurrence would use exactly the same unspecialized entries. At $r=0$ the entry is nonzero. At $r=1$ the graph is a six-cycle. For both entries in each column to be specialized its two removal indices must be the two external indices of that column, forcing $R=C$ and one of the two indicated triangles.

For $r\ge3$ decompose the graph into $r+1$ perfect matchings by successive applications of Hall's theorem. There are at most ten specialized entries, hence some matching uses at most two. There is no four-cycle since distinct columns share at most one row. This argument also works for $r=2$ with at most eight specialized entries. Otherwise at least four of the five columns have both specialized removals present. Their common intersection forces $R\subset C$, and the singles must be $h,1,2,3,4$ with $C-R=\{h\}$. Use the matching
$$
h34\to h4,\quad h13\to h3,\quad h12\to h1,\quad
h24\to h2,\quad h23\to23,\quad h14\to14,
$$
$$
123\to12,\quad 124\to24,\quad 134\to13,\quad 234\to34.
$$
Its chosen specialized entries come from the edges $13,12,24$ forming a forest. A specialized alternating cycle would induce a cycle in that forest.

## Residues

For a cyclic triple $i,j,l$ on either chosen triangle, write
$$
u_{ijl}=((v_i\wedge v_l)\wedge v_C)\otimes w_{C+j}
$$
with $v_C$ the ordered exterior product. The column $s_{Cij}\otimes(v_l\wedge v_C)$ maps to $u_{ijl}+b_{ij}u_{lij}$. The three cyclic columns therefore have determinant $1+b_{ij}b_{li}b_{jl}$ in cyclic row order. Each inverse diagonal coefficient is its reciprocal. It equals $X/z$ or $Y/z$ respectively. Reversing the input pair reverses this residue since the other term in the same column has the opposite wedge order and $b_{ij}(0)=-1$.

In the partial trace a singular inverse output has wedge label $C+l$, so the input wedge must have that same label. Reaching the block then requires input $v_i\otimes w_{C+j}$ with $i,j,l$ distinct external indices of the triangle. Only the column with this wedge label contributes. Thus the coefficient of $z^{-1}$ in $E$ sends this input to
$$
c_{ij}(v_i\otimes w_{C+j}+v_j\otimes w_{C+i}
+\text{terms with first index in }C),
$$
where $c$ is alternating with
$$
c_{12}=X+Y,\quad c_{13}=-X,\quad c_{14}=-Y,\quad c_{23}=X,\quad c_{24}=Y
$$
and other upper entries zero. All other inputs have zero residue. This proves the nonvanishing for $E$ by relabeling.

After partial transpose, terms entering the core cannot occur in a closed walk because no residue source has first index there. On the external cells $(i,C+j)$ with $i\ne j$ the remaining residue is diagonal with value $c_{ij}$. On the diagonal cells it is the alternating matrix $N_{ji}=c_{ij}$. Its odd powers have zero diagonal even in characteristic two, since $(N^u)^t N N^u=(-1)^u N^{2u+1}$ is alternating.

Consequently the $z^{-d}$ coefficient at $U_{11}$ is
$$
(X+Y)^d-X^d-Y^d,
$$
and at $U_{33}$ it is zero. The polynomial is nonzero by its $X^{d-1}Y$ coefficient. Column traces at $C+1,C+3$ give the negatives of these coefficients, and columns not containing $C$ contribute zero. Products involving a regular term cannot affect this highest pole. For any two distinct $k$-sets choose a $(k-1)$-subset $C$ of the first. If the second contains $C$, label its extra index $3$ and the first extra index $1$. In the other case label the first extra index $1$ and fill the other three arbitrarily outside $C$. Relabeling likewise separates any two rows. This proves the claims, with nonconstant differences as well.
