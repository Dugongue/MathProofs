# Parity and characteristic dependence of derivative dimensions

Use sparse homogeneous multilinear forms of positive degree with coefficients zero and one. Write $h_j$ for the dimension of order-$j$ derivatives and $H$ for the dimension over all orders, including zero.

**Theorem.** In even degree, parity of the middle dimension and parity of $H$ are PSPACE-complete over every fixed field of characteristic other than two, on the same absolutely irreducible forms. In characteristic two these parities are constant zero. In odd degree, parity of either central dimension is PSPACE-complete over every field even with all derivative matrices totally unimodular.

In the even-degree reduction the middle and total dimensions each drop by exactly the acceptance bit from characteristic zero to characteristic two. No other characteristic changes either value. Off the middle every matrix is totally unimodular. All middle minors have absolute value at most two and all are bounded by one on rejection. Thus detecting a dimension change between the rational and binary fields is PSPACE-complete. Testing total unimodularity of the implicit middle matrix, or simultaneously at every order, is PSPACE-hard by complementation.

Use [Huang's machine encoding, §3](https://github.com/kolinhuang0427/open-math-results/blob/d1fa85ff4ff0facb5db49b76e52af41016f9d18d/targets/garcia-marco-1607.05494-partial-deriv-dim/PROOF.md) with the conventions of [RankBits](../GeometricIPSAndDerivativeBits/RankBits.md), abbreviated RB. Dimension tests are in polynomial space by RB §5. Complementary orders transpose, so total parity reduces to middle parity in even degree and vanishes in odd degree. The even-degree middle matrix is symmetric with zero diagonal, hence alternating of even rank in characteristic two.

## Complementary endpoints

Use RB §§1–2 with accepting cleanup leaving all ones. Inspect the cells in increasing order from the start $s$, flipping zero to one and back. Inspect them in increasing order **backwards** from the terminal control $t$, flipping one to zero and back. Thus the forward suffix processes cells in decreasing order. Both outer controls have phase zero. The designated configurations are connected exactly on acceptance by invariance of eventual arrival at the terminal sink across every edge.

Write $L$ for all tape literals and $B_b$ for all literals of value $b$. To the original rule sum $f$ with padding and without the extra path add $Z_s Z_t\prod_{a\in L}a$. Each term contains exactly two group variables from $Z,W$ combined. With both on one side, the index on that side specifies at most one monomial. These blocks are totally unimodular and pair by transposition at the middle.

With one group variable on each side the order-$j$ matrix in state-first order is
$$
\begin{pmatrix}B&M_j\\ M_{D-j}^{\mathsf T}&0\end{pmatrix},
$$
where $D=2m+2$ and $M_j$ is the old state-on-row and rule-on-column incidence block, totally unimodular by signing rows according to phase. The matching $B$ pairs $Z_s A$ with $Z_t(L\setminus A)$ and conversely, for literal subsets of size $j-1$. Identify each subset with its monomial.

In the bipartite support graph of $M_j$, start at $Z_s A$. At cells where $A$ contains exactly the zero literal the two flips follow doubleton columns, restoring the initial value. At the first other cell the path ends. If both literals are absent the forward column is a singleton since its residual monomial contains the read literal. If both are present or only the wrong one is present there is no forward column. These exhaust the edges since private sweep controls occur only in adjacent rules. Distinct failed subsets give disjoint components since each earlier flip is injective. The same applies in reverse from $t$ with ones prescribed.

Hence every endpoint except $Z_s B_0$ and $Z_t B_1$ has a private component containing no other endpoint. Complementation pairs the two exceptional endpoints only at the middle. They belong to the genuine configuration graph with no singleton and no exit to malformed rows by RB §3.

## Minors and the characteristic defect

Off the middle each matching edge joins two otherwise disjoint support components. This holds also at the middle on rejection since the row-side and column-side copies are separate before adding $B$. Joining totally unimodular blocks by one unit entry preserves total unimodularity. In each square minor the local row and column counts force use or avoidance of the entry in every contributing permutation. The determinant is zero or up to sign a product of minors. On acceptance the two exceptional components (one per copy) are joined by two entries. Both go from state rows in the first component to state columns in the second, so the local imbalance fixes how many are used. There are at most two choices. For each choice the remaining determinant factors as before. This proves the bound two.

At the middle write $M=M_{m+1}$. The displayed block matrix has rank
$$
2\operatorname{rank}M+\operatorname{rank}(B|_{\ker M^{\mathsf T}})
$$
with restriction on both arguments. Indeed a radical vector satisfies $M^{\mathsf T}x=0$, $My=-Bx$. Solvability for $y$ means precisely that $x$ lies in the radical of the restricted form, with freedom $\ker M$.

Each old incidence component supplies one signed constant coordinate of $\ker M^{\mathsf T}$ unless a singleton forces it to zero. Signs are determined by phase. Each nonexceptional pair therefore contributes zero or an independent rank-two plane, uniformly across fields. The exceptional components have no singleton. When disconnected they give a rank-two plane. When connected the endpoints have the same phase and the two symmetric entries give the one-by-one matrix $[2]$. This proves the parity formula and exact drop. The drop forces some maximal minor to be nonzero and even on acceptance. To ensure absolute irreducibility add a disjoint copy of $f$, whose middle rank is even by transpose pairing and whose matrices are totally unimodular. Interior matrices become direct sums up to zeros. RB §4 gives irreducibility.

## Odd degree

Return to RB §2 with blank endpoints and $m$ a power of two at least four. In both $f_1,f_2$ replace every $W$, including padding and path variables, by a product of two private tags, obtaining $p_1,p_2$. Use $p_2+p_1'$ on disjoint variables. Each order splits by number of tags on the row side. With both together one recovers the old blocks by identifying each pair with its rule variable. When split, each row tag forces its complementary column tag. For each rule there are two isomorphic blocks, hence even total rank. Splitting further by side containing the state variable, an index on that side specifies at most one term. This proves total unimodularity throughout.

At order $m+1$ the gain with both tags on the column side is the original middle gain with $W$ on the column side, $\binom{2m}{m+1}+2\binom{2m}m-\chi$ by RB §3. With both on the row side the original order is $m$ and the two blocks with $W$ on the row side gain $\binom{2m}{m-2}+2\binom{2m}{m-1}$. The unmultiplied binomials are even by $(1+X)^{2m}=1+X^{2m}$ modulo two. The disjoint copy turns differences into the desired parity. Transposition gives the other central order. All modifications use only logspace counters and repeated scans of the rule list.
