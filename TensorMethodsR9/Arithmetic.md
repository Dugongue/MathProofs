# Binary symmetric minimum rank with only the diagonal free

**Theorem.** Given a simple graph with adjacency matrix $A$ and a threshold $r$, deciding whether

$$
\operatorname{rank}_{\mathbb F_2}(A+\operatorname{diag} x)\le r
$$

for some binary $x$ is NP-complete. Counting such $x$ is #P-complete under parsimonious reductions. On the constructed instances every diagonal has rank at least $r$. Equivalently, this is general-radius decoding for the full regular multiplication code of the split algebra $\mathbb F_2^n$, with a symmetric observation. Its minimum distance is one, so this says nothing adverse about unique decoding.

The proof first allows missing off-diagonal entries. A three-vertex path then implements each missing bit with free diagonal choices alone. The crucial point is to exclude spurious solutions from singular path blocks.

## Rank four encodes circuit assignments

Start with a symmetric partial binary matrix, diagonal entirely free. Use eight anchor indices divided into two groups of four. Within a group prescribe off-diagonal zeros, and between groups prescribe the identity. This anchor submatrix has rank at least four for every diagonal.

At rank four the first four rows are a basis. Their products with the first four columns give a diagonal matrix that must be invertible, because those columns are independent and all row restrictions are spanned by these four. Hence its diagonal is all ones. Eliminating this identity block shows the whole matrix is a Gram matrix of vectors in $\mathbb F_2^4$, with both anchor groups the standard basis. These vectors are unique, read against the anchors. Prescribing either copy of a coordinate fixes it. Whenever a coordinate is free leave its entries with both copies unspecified.

Compile a Boolean formula to an acyclic NAND circuit with one wire per input or gate result and require its output to be one. Every input assignment extends uniquely to gate values. For each wire $x$ include a vector $W_x=(0,0,x,1)$. Fix the output bit by its anchor entries.

For a gate $z=\operatorname{NAND}(x,y)$ include vectors

$$
R=(x,z,0,1),\qquad S=(y,1,0,1).
$$

To enforce that a free coordinate $i=1,2$ in one of these vectors equals wire $v$, add a fresh vector $T=e_i+e_3+b e_4$ with free bit $b$. Prescribe zero dot products with $W_v$ and the gate vector. These force $b=v$ and the selected coordinate to equal $b$. Finally prescribe $R\cdot S=0$. Since $R\cdot S=xy+z+1$, this gives the NAND equation.

Leave all remaining pairs unspecified. Thus completions of rank four are in bijection with satisfying assignments. Every pair left unspecified has at least one endpoint outside the eight anchors.

## Replace a missing pair by a path

For each of the $h$ missing pairs $i,j$ set its original entry to zero and add three vertices, a center and two leaves. Join each of these vertices to both $i$ and $j$. Inside the triple use a path with the indicated center, and between distinct triples use no edges. The resulting graph has no missing off-diagonal entries. Set the rank threshold $r=2h+4$.

Let $v=e_i+e_j$, $u=(1,1,1)^\top$. The cross block is $uv^\top$. The path block is

$$
M=\begin{pmatrix}a&1&1\\1&b&0\\1&0&c\end{pmatrix}.
$$

It has rank at least two. Its determinant is $abc+b+c$. All rank-two cases are as follows.

| $abc$ as three bits | $Mz=u$ | $u^\top z$ |
|---|---|---|
| 000 | $z=(1,0,1)$ | 0 |
| 100 | $z=(1,0,0)$ | 1 |
| 011 | inconsistent | — |

If consistent, eliminating the cross block by congruence adds $(u^\top z)vv^\top$ to the original matrix. This toggles the desired pair by exactly the selected bit, with diagonal offsets that can be undone uniquely. Each of the two bits has one legal rank-two realization.

## Why singular defects cannot help

Every rank-three block contributes three pivots. For a rank-two block split off its radical (the kernel) by congruence and eliminate the nonsingular two-dimensional part. In case 011 the residual radical coordinate couples to $v$, since $u$ does not annihilate that kernel. All other residual radical coordinates are isolated. All corrections to the original matrix are multiples of $vv^\top$. Since no missing pair joins two anchors, the prescribed off-diagonal anchor entries are unchanged.

Let $a_3$ count rank-three path blocks. Write $D$ for the span of the defect vectors $v$ from case 011 and $s=\dim D$. Apart from the $2h+a_3$ pivots and isolated zeros the remaining matrix has form

$$
\begin{pmatrix}H&V\\V^\top&0\end{pmatrix},\qquad \operatorname{im} V=D.
$$

Its rank is $2s+\operatorname{rank}(H|_{D^\perp})$, where restriction is of the bilinear form on both arguments. Indeed reduce $V$ to an identity block of size $s$ and zeros by basis changes, then eliminate the $s$ paired rows and columns.

Every defect vector touches at most one anchor. Its projection onto the anchor coordinates is zero or one standard basis vector. Therefore the number of distinct touched anchors is at most $s$, since their individual basis vectors lie in the projection of $D$. The untouched anchor axes belong to $D^\perp$. The cross-identity between the two anchor groups retains at least $4-s$ matched rows and columns on these axes. Hence

$$
\operatorname{rank}(\text{completed matrix})\ \ge\
2h+a_3+2s+4-s=r+a_3+s.
$$

At threshold every path is therefore one of the two consistent rank-two choices. The missing bits are determined uniquely by these choices and conversely. The original diagonal is recovered by undoing the known offsets. Thus the reduction from [counting satisfying assignments](https://hardness.mit.edu/drafts/2022-08-25.pdf#page=288) is parsimonious. Circuit construction and graph expansion have polynomial size. Verification by binary elimination gives membership in NP and #P.

## Checks and prior work

The checker exhausts every diagonal for two pairs of anchors and a fifth vertex, with holes joining it to the first one, two, three or four anchors and all other incident edges zero. It finds respectively 1, 1, 2 and 4 completions at threshold. It also constructs the 127-vertex graph for one NAND gate with two distinct inputs and output fixed to one, and tests the eight proposed completions corresponding to three wire bits. The latter is a witness check, not exhaustive enumeration.

The [binary graph minimum rank parameter](https://orbilu.uni.lu/bitstream/10993/44126/1/proceedings_ALGOS2020.pdf#page=77) is established. Nearby hardness results concern [low-rank matrix completion](https://drops.dagstuhl.de/storage/00lipics/lipics-vol345-mfcs2025/html/LIPIcs.MFCS.2025.37/LIPIcs.MFCS.2025.37.html) and [real positive semidefinite plus diagonal decomposition](https://arxiv.org/abs/2209.05678). The proposed result fixes every off-diagonal binary entry, allows only diagonal choices, and preserves the number of witnesses. No priority claim is made.
