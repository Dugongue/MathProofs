# Sharp recovery of occurrence obstructions for connected graphs

## 1. Results

Let $V_\lambda$ be the complex Specht module of shape $\lambda\vdash k$. For a subgroup $H\le S_k$ write
$$
 O(H)=\{\lambda\vdash k:V_\lambda^H\ne0\}.
$$
By Frobenius reciprocity this is the support of the permutation module $\mathbb C[S_k/H]$. For a graph $G$ take $H=\operatorname{Aut}(G)$ in its vertex action and write $O(G)=O(H)$. The multiplicities refer to the same permutation module, which for graphs is the space on the labelled copies.

[Grochow and Urisman, Lemma 6.11(2) and the discussion following it](https://arxiv.org/pdf/2606.26244v2#page=37) ask about reversing the implication
$$
 O(H)=O(L)\quad\Longrightarrow\quad O(H\times S_t)=O(L\times S_t)
$$
for groups on disjoint blocks. We determine the exact range at every sufficiently large order, with connected graphs witnessing every failure.

**Theorem 1.** For every $k\ge58$ and integer $t\ge0$, the reverse implication holds universally for subgroups of $S_k$ exactly when $t=0$ or $t\ge k-2$. For each such $k$, a single pair of connected simple graphs $G,H$ on $k$ vertices has
$$
 O(H)=O(G)\sqcup\{(k-2,1,1)\}.
$$
For this pair, adjoining a disjoint $t$-clique gives equal occurrence sets exactly for $1\le t\le k-3$. The multiplicity lists remain different for every $t$.

The main point is sharpness using graphs, including at odd orders. We include the short general recovery argument. There is also a large separation between occurrences and multiplicities even when the former take every possible value simultaneously.

**Theorem 2.** At every sufficiently large order $n$ there are $2^{\Omega(\sqrt n)}$ connected simple graphs such that every irreducible occurs in every one of the orbit modules, yet all multiplicity lists are pairwise different.

## 2. Horizontal strips and recovery

By transitivity of induction and the Pieri rule, $O(H\times S_t)$ consists of the partitions $\nu\vdash k+t$ interlacing at least one $\lambda\in O(H)$, that is,
$$
 \nu_i\ge\lambda_i\ge\nu_{i+1}\qquad(i\ge1)
$$
with zero parts appended. Indeed the induced representation comes from $\mathbb C[S_k/H]$ tensored externally with the trivial representation of $S_t$. Equivalently $\nu/\lambda$ is a horizontal strip of size $t$.

If $\lambda_1\le t$, the single test $\nu=(t,\lambda_1,\lambda_2,\ldots)$ recovers whether $\lambda$ occurs. Every predecessor has each part at least the corresponding part of $\lambda$, forcing equality by size. For $t\ge k-2$ this handles all partitions except possibly the trivial one, which always occurs, and $(k-1,1)$ when $t=k-2$. In that case $(k-1,k-1)$ has unique predecessor $(k-1,1)$. The case $t=0$ is immediate.

Now suppose two supports differ just at $\lambda=(k-2,1,1)$ and both contain every other partition whose first row has length at least $k-3$. Then the padded sets agree whenever $1\le t\le k-3$. Indeed every successor $\nu$ of $\lambda$ has $\nu_1\ge k-2>t$. Allowed predecessor parts lie in the independently specified intervals $[\nu_{i+1},\nu_i]$, which ensure weak decrease automatically. The lower and upper endpoint sums are $k+t-\nu_1<k$ and $k+t>k$. There are at least two nondegenerate intervals. Otherwise $\nu$ would be rectangular and its predecessor would have all rows except possibly its last equal to $\nu_1$, impossible for this $\lambda$. Thus one can transfer a unit from a part of $\lambda$ above its lower endpoint to a different part below its upper endpoint. Indeed if no such distinct pair existed, both sets of indices would equal the same singleton and all other intervals would be degenerate. The changed predecessor has first part at least $k-3$ and occurs in both supports. This proves the claim.

## 3. Retaining all but a few shapes

Write $D_m$ for the dihedral group of order $2m$ acting on an $m$-cycle. For a partition of $m$ write $\lambda'$ for its transpose. Call a partition interior if
$$
 m-\lambda_1\ge3,\qquad m-\lambda'_1\ge3.
$$
Use the following notation for the other shapes and their transposes:
$$
 I_m=(m),\quad U_m=(m-1,1),\quad
 A_m=(m-2,2),\quad E_m=(m-2,1,1).
$$
We use the same letters for the modules. Here $U_m$ is the standard representation, $E_m=\bigwedge^2 U_m$, and the permutation module on unordered pairs is $I_m\oplus U_m\oplus A_m$. Transposition of shapes tensors with the sign character.

We use the trivial-character case of [Velmurugan, Theorem 1.1](https://arxiv.org/pdf/2512.14381#page=2). For $m\ge11$, all interior shapes occur for $D_m$, and the complete list of absent shapes, suppressing the subscript, is
$$
\begin{array}{c|l}
 m\bmod4 & \text{absent}\\ \hline
 0 & U,E,U',I'\\
 1 & U,E,U',E'\\
 2 & U,E,I'\\
 3 & U,E,A',U',I'
\end{array}
$$

**Extension lemma.** Suppose every interior shape occurs for $L\le S_m$. Let $F\le A_r^{\mathrm{alt}}$ be any group of even permutations on another $r\ge1$ points. If $n=m+r\ge16$ and $n>(r-1)^2$, then every interior shape occurs for $L\times F$.

Indeed $F$ admits invariants in both the trivial and sign modules. Thus every horizontal or vertical extension by $r$ boxes of any occurring shape occurs, by the two Pieri rules. Given an interior shape $\lambda$ of size $n$, orient it, transposing if necessary, so that width $w$ is at least height $h$. Then $w\ge\lceil\sqrt n\rceil\ge r$. Remove the bottom cell from each of the rightmost $r$ columns. Their heights remain weakly decreasing. At least three cells remain outside the first column, since
$$
 n-r-h\ge(n-1)/2-r\ge3
$$
using $w+h\le n+1$ and $r\le\lceil\sqrt n\rceil$. At least three remain outside the first row as well. If $w\ge r+3$, the first three columns are untouched and they already contain at least three cells below the first row. Otherwise $n-r-w\ge n-2r-2\ge3$ for $n\ge16$. The reduced shape is interior and reversing the removal, in the original orientation, proves the lemma.

## 4. Changing exactly the exterior square

For $k\ge58$ set $r=8$ when $k\equiv2\pmod4$ and $r=1$ otherwise. Set $m=k-r$, so $m\not\equiv1\pmod4$. Let $Q$ be the three-dimensional cube graph, and let $F$ be $Q$ when $r=8$ and the one-vertex graph otherwise. Define
$$
 G=\overline{C_m\sqcup F},\qquad
 H=\overline{C_{m-8}\sqcup F\sqcup\overline Q}.
$$
Both graphs are connected and noncomplete. The complement of $Q$ is connected since the distance-two edges connect each parity class and the antipodal edges join the classes. The displayed components before the outer complementation are pairwise nonisomorphic within each union. In particular $Q$ and $\overline Q$ have degrees three and four.

The cube group consists of bit translations and coordinate permutations. To see exhaustion, move the origin to itself, permute its three neighbors back into place, and observe that distances to these four fixed points determine every bit. All these actions are even since a bit flip is four transpositions and a coordinate swap is two. The action is transitive and each unordered pair admits an element exchanging its entries, by translation. These properties hold also for the complement.

Complementation preserves the automorphism group. Thus each group is a direct product of a dihedral action of degree $b=m$ or $m-8$ with one or two extra transitive actions by even permutations. By the extension lemma all interior shapes occur in each. For $H$ one first adds the eight points of $\overline Q$, reaching size $m\ge50$, and then adds $F$. We check the remaining shapes explicitly.

* Both groups have at least two orbits, so $I_k,U_k$ occur. Also $A_k$ occurs by extending $A_b$ along the first row. The same argument along the first column transfers the occurrence of $E_b'$ to $E_k'$, and that of $A_b'$ to $A_k'$ when $b\not\equiv3\pmod4$.
* The sign on the product is the nontrivial sign of the dihedral action alone. Thus $I_k'$ is absent. Restricting the vertex permutation space to the dihedral factor gives its vertex space plus trivial copies, so $U_k'$ can occur only if $U_b'$ occurs. In that case it does occur by first-column extension. When $b\equiv3\pmod4$, the permutation space on unordered pairs restricts to the corresponding pair space, vertex spaces and trivial copies. None contains this sign, so $A_k'$ is absent.
* On each individual orbit the standard space has no fixed vector and neither does its exterior square. For the latter, in the exterior square of the permutation space a fixed vector has zero coefficient on every pair since some element exchanges its entries. This applies to the cycle by reflections and to both eight-point actions. For $a$ orbits the full standard space is the direct sum of these standard spaces and $a-1$ trivial copies. Mixed tensor products from distinct orbits have no invariants because the factors act independently. Hence the multiplicity of $E_k$ is $\binom{a-1}{2}$, zero for $G$ and one for $H$.

This gives exactly the support difference asserted. Every other shape with first row at least $k-3$ occurs. Adjoining a clique to either graph gives the direct product of the corresponding group with $S_t$, since the original graph is connected and noncomplete. Section 2 proves the occurrence claims.

For multiplicities, recall the elementary argument behind [Grochow and Urisman, Theorem 6.5](https://arxiv.org/abs/2606.26244). The multiplicity list for a subgroup $L$ determines its index from the dimension, hence its order. By Frobenius reciprocity the entries are the averages of all irreducible characters over $L$, so invertibility of the character table recovers the numbers of elements of each cycle type. Package these counts in the polynomial $\sum_{g\in L}\prod_i x_i^{c_i(g)}$ where $c_i(g)$ counts cycles of length $i$. Disjoint products multiply these polynomials, so a common factor cancels. Distinct multiplicity lists therefore stay distinct under all paddings. This completes Theorem 1.

## 5. Many graphs with every constituent

For large $n$ choose $s$ among the four consecutive integers starting at $\lfloor\sqrt n/10\rfloor$ so that $s\equiv n-1\pmod4$. Put
$$
 r_i=4i+1\quad(1\le i\le s),\qquad
 m=n-\sum_{i=1}^s r_i=n-2s^2-3s.
$$
Thus $m\equiv1\pmod4$, $m>n/2$, and $r_s^2<m$ for large $n$. Take a cycle on $m$ vertices and for each $i$ independently choose a path or cycle on $r_i$ vertices. Take the complement of their disjoint union. These graphs are connected. Their groups are direct products because all sizes differ. Every factor acts by even permutations, including a path reversal which swaps $2i$ pairs.

All interior shapes occur by repeated application of the extension lemma starting at the large cycle. The trivial and standard shapes occur, and so does $E_n$ because there are at least three orbits. Also $A_n$ occurs by extending $A_m$ along the first row. Since the entire group acts by even permutations, every conjugate shape occurs as well. This proves full support.

To distinguish two choices, cancel the common polynomial factors as in Section 4. Let $i$ be the smallest index still present. For either choice the least possible number of moved points of a nonidentity permutation at this index is $r_i-1$. A path gives exactly one such permutation and a cycle gives $r_i$, the reflections. Larger indices cannot contribute at that support size. Thus the remaining cycle polynomials differ. This proves pairwise distinct multiplicity lists and Theorem 2.
