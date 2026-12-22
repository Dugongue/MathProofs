# One letter selects a list of integral catalecticants

## Statement

Fix a degree $D\ge4$ and a finite list of choices $t=1,\ldots,q$ with $q\ge2$. At each selected order $2\le k\le D/2$ prescribe a list of integer matrices $M_{k,t}$ of common shape $n_k\times m_k$ at that order. Assume positive dimensions and at least one selected order. Put $r=\sum_k n_k$ and let $K$ be the largest selected order.

Suppose a set $X$ of $D-1$ letters admits an intersecting antichain of $r$ distinct subsets, one of size $k$ per row at order $k$. This hypothesis holds whenever

$$
D\ge r+K.
$$

Indeed, use a common letter $c$, one separate marker per row, and the first $k-2$ letters from a shared list of $K-2$ fillers. Extra letters can remain unused in the addresses. At a single order, taking all $k$-subsets through $c$ allows up to $\binom{D-2}{k-1}$ rows.

**Theorem.** There are squarefree homogeneous polynomials over the integers

$$
F_t=G+z_t\prod_{x\in X}x
$$

with coefficients in $\{0,1\}$ on one fixed alphabet. The $z_t$ are distinct and outside $X$. They may occur in $G$. Every $F_t$ is concise and absolutely irreducible over every field. Write $C_j(F)$ for the coefficient matrix of the order-$j$ partial derivatives, with differentiation indices on the rows. For $0<j<D$ there are explicit integers $h_j$ independent of $t$ such that, up to integral invertible row and column operations and zero padding,

$$
 C_j(F_t)\ \sim_{\mathbb Z}\ I_{h_j}
 \ \oplus\ \bigoplus_{k=j} M_{k,t}
 \ \oplus\ \bigoplus_{D-k=j} M_{k,t}^{\mathsf T}.
$$

Both sums range over selected orders. In particular, at the middle of an even degree both blocks occur. The two end orders have rank one with a unit pivot. The alphabet, offsets and matrix dimensions can be fixed from the shapes, addresses, number of choices and entry bit bound alone. The identity block counts the **added** units. The prescribed matrices can contribute further units.

This is equivalence of rectangular homomorphisms. No congruence of symmetric forms is asserted. A precise count of all extra pivots is given below.

## 1. Encoding each list by binary matrices

Work first at one order and suppress $k$. Write $n=n_k$, $m=m_k$. Choose $b\ge1$ with all absolute entries below $2^b$, and put $L=b+2$. Each entry is a sum of distinct powers $(-2)^a$ for $0\le a<L$. Indeed the attainable interval starts at zero for zero digits. Adding a digit joins two adjacent translates of the previous interval of length $2^a$. The two highest powers have opposite signs and magnitudes at least $2^b$.

Make a set of $s=qn+2Lm$ internal indices. First come sources $(i,t)$ for each row and choice. Next come two indices per column and level $a$, in descending level order. We specify a unit upper triangular binary matrix $B$ and a binary $s\times m$ matrix $V$. All unspecified entries are zero.

* At level zero in column $l$, both rows of $V$ are the unit vector $e_l$.
* At any higher level put ones in each of the two rows of $B$ in both positions for the preceding level of the same column.
* In source row $(i,t)$ put a one in $B$ at the first copy of level $a$ for column $l$ precisely for the digits used in $(M_t)_{il}$.

Solving $BW=V$ from the bottom gives $(-2)^a e_l$ at each copy and $-(M_t)_{i,*}$ at source $(i,t)$. Let $U_t$ be the $n\times s$ matrix choosing source $(i,t)$ in row $i$. Then

$$
P_t=\begin{pmatrix}0&U_t\\ V&B\end{pmatrix}
\ \sim_{\mathbb Z}\ I_s\oplus M_t.
$$

Indeed on input $(x,y)$ substitute $(x,B^{-1}(y-Vx))$ and then subtract $U_tB^{-1}$ times the second output from the first. Both operations are integral automorphisms. The first output is $-U_tB^{-1}Vx=M_tx$. Only the top $n$ rows of $P_t$ change. Each such row has a single one.

## 2. Realizing all changing rows by one term

Use one address $A_i\subset X$ for each row, with row labels distinct across orders. Put

$$
R_{i,t}=\{z_t\}\cup (X\setminus A_i).
$$

A **terminal** is a set of letters representing one row or column of a binary matrix. For the top rows use $A_i$, and for the source columns use $R_{i,t}$. For every other row or column allocate a separate fresh set, disjoint from every other fresh set and all old letters. At order $k$ row sets have size $k$ and column sets have size $D-k$. All terminals have size at least two. No terminal properly contains another. For old letters this uses the antichain, pairwise intersection, and the presence of the selector in each $R_{i,t}$.

The fixed ones in the bottom rows of $P_t$ give supports by taking the union of their row and column terminals. Include the corresponding monomials in $G$. Each such union has a fresh row and contains exactly its two terminals, since the only possible old letters form at most one terminal. The unions are distinct. For later use also record every *potential* such union, including all source digit positions whether used or unused. For definiteness take exactly the fixed diagonal, level and level-zero positions specified in Section 1, together with all possible source digit positions. Use this same list when calculating the offsets. Do not add monomials for absent entries.

The only varying support is $X\cup\{z_t\}$. Consider a partition of it into two nonempty parts, each containing a terminal. Orient it with $z_t$ on the second side, so the first side $S\subseteq X$ contains some $A_i$. The second side cannot contain another address, since all addresses meet. It contains some $R_{l,t}$, whence $A_i\subseteq S\subseteq A_l$. Antichain forces $S=A_i=A_l$. Conversely every such split works. Thus these partitions realize exactly the top ones of every $P_t$ at once.

## 3. Removing all other partitions

Here is a finite family $\mathcal U$ of nonempty terminal-free sets of size less than $D$. The family is chosen once for the entire list. A set is terminal-free if it contains no terminal.

1. Include every singleton of the alphabet used so far, including every fresh row and column letter.
2. For each potential fixed union $E\cup H$ of two terminals, include $(E\setminus\{e\})\cup(H\setminus\{h\})$ for every $e\in E,h\in H$.
3. Include every maximal subset of $X$ containing no address. Also include every $R_{i,t}\setminus\{v\}$ for $v\in R_{i,t}$.

Discard duplicates. In item 2 no third terminal is present in the union. In item 3 no other terminal lies inside $R_{i,t}$. These observations prove terminal-freeness. Every undesired partition of a fixed union has a side missing at least one letter from each terminal, since otherwise the two sides contain the two whole terminals. For a varying support, orient as above. If $S$ has no address use the first half of item 3. Otherwise $S$ strictly contains some $A_i$ unless the partition is desired, so its opposite side is a proper subset of $R_{i,t}$. Consequently every undesired partition has a nonempty side in the downward closure of $\mathcal U$, and neither side of a desired partition is in that closure.

For the marker and filler construction, item 3 needs only linearly many maximal subsets of $X$. Their complements are minimal hitting sets. A hitting set containing $c$ reduces to $\{c\}$. Without a filler it must contain all markers if $c$ is absent. With earliest filler $p_a$ it suffices to take $p_a$ and the markers of rows with $k-2<a$. This list covers every minimal hitting set. Thus the number of terms and letters is polynomial in $D$, the list dimensions, $q$ and $b$ for this choice of addresses.

For each $U\in\mathcal U$ add to $G$ one monomial on $U\cup Q_U$, where $Q_U$ has $D-|U|$ entirely new letters private to that term. Stop here. These terms are distinct and different from all previous terms. Call the letters outside the private sets basic letters.

## 4. The exact count over the integers

Squarefree differentiation gives coefficient one for a supported partition and zero otherwise. Repeated differentiation indices and nonsquarefree output monomials only add zeros. Thus we may work with subsets of sizes $j,D-j$. An entry is one exactly when the two subsets are disjoint and their union is a support.

Let $d_a$ count distinct $a$-subsets contained in at least one $U\in\mathcal U$. Set

$$
u_j=d_j+d_{D-j}+
 \sum_{U\in\mathcal U}\left[
 \binom Dj-\binom{|U|}j-\binom{|U|}{D-j}\right].
$$

Binomial coefficients outside their range vanish. Here and below the downward closure is counted without multiplicities.

If a private set is split between the two sides, each side identifies its unique support and hence its unique opposite side. These entries form an isolated partial permutation. For each private set the count is the bracketed expression, by excluding the two ways all private letters can lie on one side.

Every remaining nonzero entry from a private term joins a nonempty basic subset $S\subseteq U$ to its complement in $U\cup Q_U$. That complement contains the entire private set and occurs nowhere else in its row or column direction. Choose one such private partner for each distinct basic subset on each side. These give $d_j+d_{D-j}$ pivots. Extra partners have duplicate unit rows or columns and can be cleared by subtraction. In particular there is no double counting at the middle order, where a basic subset has separate row and column copies.

After permutations, the remaining map, omitting zeros, has the shape

$$
(x,y,z)\longmapsto (Ax+y+B'z,\ x,\ Cx+Tz).
$$

Here $x$ indexes the covered basic columns, $y$ the private partners of covered basic rows, and $z$ the uncovered basic columns. Substituting $y-B'z$ for $y$ and subtracting $A$ and $C$ times the second output from the first and third leaves $(y,x,Tz)$. These are integral shears. Only the uncovered basic entries survive in $T$.

By Sections 2 and 3 the nonzero part left is precisely the direct sum of the required binary matrices and their transposes, with zero rows and columns retained or padded as needed. At the middle order, order the columns oppositely to the rows to separate the two blocks. Applying Section 1 finishes the theorem with

$$
h_j=u_j+\sum_k \bigl([j=k]+[j=D-k]\bigr)(qn_k+2Lm_k).
$$

One common $L$ suffices. This formula is exact even when all prescribed entries vanish. It does not require finding Smith forms of the large derivative matrices.

## 5. Conciseness and irreducibility

At order one every basic letter has a private partner by item 1. Private letters from packs of size at least two contribute split pivots, one per letter. A private singleton is opposite a distinct basic set of size $D-1$, contributing one pivot. Hence all first derivatives are independent over every field.

In any factorization over an extension field, degrees in each variable add. Multiaffinity therefore forces the variable sets of the two factors to be disjoint. Products of their support monomials cannot cancel. A private letter occurs in just one term, forcing the factor without that letter to be a monomial. But two different singleton masks have disjoint supports, so no nonconstant monomial divides the form. This proves absolute irreducibility.

## 6. What can be prescribed

**Torsion.** At each selected noncentral order and each choice prescribe any finite abelian group by using diagonal entries equal to its cyclic orders. Pad to common shape by ones. The torsion of the integral cokernel is exactly the prescribed group at that order and its complementary order. At the middle it is two copies. All unselected orders outside these pairs are torsion-free.

**Characteristic profiles.** For each choice and selected order specify a generic rank $g$ and drops $0\le e_p\le g$ at finitely many primes. Use $g$ diagonal slots with entry $\prod_{p:e_p\ge l}p$ in slot $1\le l\le g$, then zeros to a common positive size. The rank of this block is $g$ in characteristic zero and $g-e_p$ in characteristic $p$. The apolar Hilbert value equals the rank of the derivative map by the first isomorphism theorem. The same holds for ordinary derivatives in small characteristic here because every support is squarefree.

In particular every eventually constant **signed** difference profile between two choices is possible at each selected lower order, doubled in the middle, subject to the address sizes. For desired second-minus-first difference $\delta_p$ with $\delta_p=\delta_0$ for all but finitely many primes, where $\delta_0$ is the characteristic-zero difference, choose large nonnegative generic ranks with $g_2-g_1=\delta_0$. Take $e_{1,p}=\max(\delta_p-\delta_0,0)$ and $e_{2,p}=\max(\delta_0-\delta_p,0)$. Increase both generic ranks together until all drops fit. Complementary orders agree by transposition. Choose the degree and addresses to accommodate the resulting dimensions. This statement controls differences, not arbitrary absolute Hilbert functions.

**Example.** Take $D=6$, $X=\{c,a,b,p,u\}$, addresses $\{c,a\}$ and $\{c,b,p\}$. Use scalar lists $(2,0,5)$ at order two and $(-3,1,0)$ at order three. From the first to the second choice the degree-two value decreases by one except in characteristic two. The middle value increases by two only in characteristic three. From the second to the third choice the degree-two value increases by one except in characteristic five, and the middle value decreases by two in all characteristics. In both comparisons a single letter is replaced in a single term.

**Verification scope.** The companion Lean file proves the cut criterion and both integral changes of coordinates. The construction, counting argument and corollaries above are mathematical proofs in prose.

