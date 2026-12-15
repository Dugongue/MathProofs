# One corrupted entry can force exponentially larger quantum storage

Put a register at a center and one at each of $N$ leaves. Encode a table $x$ of $N$ symbols by a pure state. Without the center, even all leaves together see a fixed density matrix. The center together with leaves $S$ sees precisely $x_S$. This means identical reduced states for equal restrictions and orthogonal supports for distinct ones. The center alone sees nothing.

Storage is the dimension of the central register. Reading cost is the number of leaves acquired, with the center free. A strategy has a hard budget and must be exact. Acquisitions are chosen classically with arbitrary quantum memory and finite-outcome instruments. Corruption changes the classical table before encoding. Requiring exact access to the recorded table is stronger than requiring just one function of it.

## 1. A sharp change in storage

Let $C\subseteq\mathbb F_q^N$ be a linear code of dimension $k\ge1$ with two disjoint sets of coordinates each determining the codeword. For the clean family $C$ the minimum central dimension is $q^k$. For tables within Hamming distance one of $C$ the minimum is

$$
\lceil\sqrt q\rceil^N .
$$

The latter conclusion holds around **any** nonempty code, even a single word, with any positive substitution budget. If a separate erasure symbol is also permitted at least once, replace $q$ in this last formula by $q+1$.

**Clean upper bound.** Use the state

$$
|C|^{-1/2}\sum_{r\in C}|r\rangle_{\rm center}\bigotimes_{j=1}^N|r_j+x_j\rangle_j .
$$

Without the center the distribution is uniform on $C$. Tracing out the complement of $S$ keeps the terms indexed by $r,r'$ with $r_{S^c}=r'_{S^c}$. Thus the result depends only on $x_S$. Its support lies in the span of basis vectors with leaf values minus the indicated central coordinates equal to $x_S$. These spans are orthogonal for different restrictions. Reading the center once in its basis and subtracting its entries allows all subsequent adaptive reads.

**Clean lower bound.** Enlarge the two determining sets to a partition $B,D$ of the leaves. Denote the center by $A$ and marginal ranks by $r$. They are fixed on $A,B,D$. For every word the rank on $AB$ equals $r_D$ by purity. The $|C|$ supports on $AB$ are orthogonal, each inside the tensor product of the fixed supports on $A,B$. Thus $|C|r_D\le r_A r_B$. Interchange $B,D$ and multiply to obtain $r_A\ge|C|$. This proof works for nonlinear codes with the same two determining sets.

**Corrupted case.** Take one codeword as the reference. Every change to a single leaf is possible, including replacement by the erasure flag when allowed. Apply [the compression theorem](ExactStorage.md) to the pairs formed by the center and a leaf. It needs only these alternatives, giving the entire product of ceilings. Independent pair states attain it and permit adaptive access by measuring just the completed pairs. Even for repetition of a single field element with one possible error, there are at most $q(1+N(q-1))$ worlds while the required dimension grows exponentially in $N$ for fixed $q$.

## 2. Simultaneously optimal access

For any encoding satisfying these view conditions, a classical policy reading the visited entries can simulate any such quantum strategy. A fixed branch probability is a linear functional of the reduced density matrix on the acquired sites, extending earlier operations by identities on future registers. Taking ratios at positive-probability prefixes determines the conditional probabilities from the visited entries. Sample these laws. Since there are finitely many worlds, exact success under a hard budget lets one fix one random seed working for all worlds. Conversely both optimal constructions above implement classical reads.

Take $N$ distinct points of $\mathbb F_q$ and all evaluation tables of polynomials of degree below $k$, with $N\ge\max(2k,k+2e+t)$ and $N\le q$. Any $k$ coordinates determine the word. Up to $e$ substitutions and $t$ marked erasures are allowed. For recovery of the clean polynomial the minimum number of leaf acquisitions, optimizing over encodings, is

$$
k+2e+t .
$$

Indeed any that many distinct readings suffice by the root bound. For necessity, erase the first $t$ distinct readings, then follow a common truthful transcript of length $k-1$ for two distinct polynomials, possible by counting. Spend $e$ more replies on each polynomial in turn. The path is legal for both by preselecting the corruptions on the visited coordinates. Repeated visits can be simulated from memory. A shorter tree can be padded. This proves the lower bound even for quantum protocols. When clean or when $e\ge1$, the stated storage and reading optima are attained together. We do not assert an optimal storage formula for erasures alone.

With $N=q=25$ and $k=3$, one substitution raises the optimal number of reads from three to five. The central dimension rises from $25^3$ to $5^{25}$. Every encoding attaining all minimum site dimensions in the corrupted case has a product of maximally entangled pairs, up to local coordinates, by Theorem 2 of [Exact storage](ExactStorage.md).

## 3. The same prices through field extensions

Assign leaf $j$ a distinct prime $p_j$. Use a permutation with $c_j$ cycles of length $p_j$ and $(p-1-c_j)p_j$ fixed letters in block $j$, for symbols numbered $0\le c_j<p$. The total size is independent of the table. Take its directed star multiplication tensor over any fixed finite ground field as in [Star observations](StarObservations.md). A query at extension degree $\prod_{i\ne j}p_i$ returns the isomorphism class. The power of the permutation retains exactly the $p_j$-cycles and fixes all remaining letters. Thus this answer and the recorded symbol are interchangeable.

With just these degrees allowed at unit cost, the same sharp decision prices hold, including the lower bounds. This prices the information returned by an isomorphism class, assuming no other access to the tensor. The field for the multiplication tensors need not be the field of the code. In [prescribed recovery prices](WitnessPrices.md) extensions also control which hidden witnesses exist.
