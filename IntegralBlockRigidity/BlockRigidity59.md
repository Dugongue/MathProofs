# Block rank rigidity with simultaneous integral extremizers

A rank threshold measured in units of whole sites can differ substantially from the threshold obtained by counting scalar dimensions. We determine the sharp discrepancy cost when the ranks of site restrictions come in equal increments. Symmetric integer examples attain the threshold over every field at once. They also attain the information limit for rank recovery without requiring that the field contain many distinct scalars.

## 1. Discrepancy and equality

Each row and column site has size $b$ and positive mass. The cost $w(N)$ of a matrix is the sum, over nonzero blocks, of the products of the endpoint masses. Call $L$ **divisible** if every restriction to a subset of row sites, and every restriction to a subset of column sites, has rank divisible by $b$. Only one side at a time is restricted in this definition. Suppose its rank is $kb$. Let $D,E$ be the least masses of sites whose removal lowers rank on the row and column sides respectively. Equivalently they are the minimum supports in the column and row spaces.

**Theorem 1.** For any field, any $1\le t\le k$ and any matrix $M$ of rank strictly below $tb$,
$$
 w(L-M)\ \ge\ DE\,\frac{2t-1}{t^2}.
$$
No divisibility is required of $M$. Below this cost the agreeing blocks contain a complete rectangle of rank at least $tb$ in $L$.

For $t\ge2$, equality forces $k=t$. If in addition $\operatorname{rank} M\le(t-1)b$, the following describes all equality cases, omitting zero sites.

* There are $n=2t-1$ corresponding groups of row and column sites, each row group of mass $D/t$ and each column group of mass $E/t$.
* There are block diagonal matrices $X,Y$ with one column block of width $b$ per group. Within a group each site block in that column is invertible. For a projection $P$ on $n$ blocks of size $b$,
$$
 L=XPY^{\mathsf T},\qquad M=X(P-I)Y^{\mathsf T}.
$$
The image of $P$ projects bijectively onto any $t$ blocks, and its kernel onto any $t-1$ blocks.

**Proof.** Divide both one-sided rank functions by $b$. They are matroid ranks by integrality, submodularity, monotonicity, zero value at the empty set and the singleton bound. Apply [Clean rectangles of prescribed rank, Theorem 2](../PrescribedRankRectangles/PartialMinor55.md) with both targets $t$, forbidding disagreement blocks. In a rank factorization a spanning selection on one side preserves the selected rank on the other side. A successful rectangle would therefore have rank at least $tb$ in $L$ and agree with $M$, impossible. This proves the bound and the rectangle assertion. The equality clause of that theorem gives $k=t$, paired parallel classes of the stated masses, uniform simplifications and disagreement exactly on paired products. Loop sites are zero in both matrices.

Suppose now that $\operatorname{rank} M\le(t-1)b$. Each paired group block of $N=L-M$ has rank at least $b$. Indeed choose $t$ row groups and $t$ column groups with that one common index. Their rectangle has rank $tb$ in $L$ and meets the support of $N$ in just the specified block. Thus
$$
 nb\le\operatorname{rank}N\le\operatorname{rank}L+\operatorname{rank}M\le nb.
$$
Every group block has rank exactly $b$. The column spaces of $L,M$ sum directly to that of $N$, and likewise for row spaces. Factoring the group blocks gives $N=XY^{\mathsf T}$ with full column rank factors. Their individual site blocks are invertible since each active site has rank $b$ in $L$. The inclusions give $L=XPY^{\mathsf T}$ for a square matrix $P$ of rank $tb$ with $I-P$ of rank $(t-1)b$. Their images sum directly to the ambient space, hence $P^2=P$.

Uniformity of both simplified matroids implies the stated coordinate property for the image of $P$ and also for its row space. A subspace projecting bijectively onto every $t$ blocks has orthogonal complement projecting bijectively onto every $n-t$ blocks. Indeed a vector in the complement vanishing there pairs to zero with every assignment on the remaining blocks, so vanishes everywhere. Dimension gives surjectivity. Apply this to the row space to obtain the kernel condition. Conversely the two coordinate properties and duality give uniform simplified matroids on both sides with the indicated thresholds, and $XY^{\mathsf T}$ has exactly the claimed support. $\square$

## 2. A common integer alphabet

**Lemma 2.** For every $N\ge2$ there exists a commutative ring free as an abelian group of rank
$$
 b_0=O\left(\frac{N\log N}{\log\log N}\right)
$$
with $N$ units whose pairwise differences are units. The bound is asymptotic.

**Proof.** Put $m=\lceil 8\log_2(N+2)\rceil$ for large $N$. For each prime $p\le m$ take the largest power $q_p$ of $p$ at most $m$. Their product is at least $2^m/(m+1)$. Indeed every binomial coefficient in row $m$ divides the product, since in its factorial valuation each prime power at most $m$ contributes at most one. The largest coefficient is at least the average.

Thus the product for primes $p\ge5$ exceeds $N$. Retain the ascending prefix of these primes just before the product first reaches $N$. Its product $u$ satisfies $N/m\le u<N$, and all primes from $5$ through $\sqrt m$ are retained for large $N$, since $m^{\sqrt m}<N$. Replace $q_3$ by the least power of three at least $N/u$, and $q_2$ by the least power of two at least $3m$. Then $q_2$ is largest, $u q_3\ge N$ and $u q_3 q_2\le18Nm$. Use the retained primes and $2,3$ below. Finitely many smaller $N$ can use a larger alphabet.

Take the tensor product over the integers of the rings
$$
 \mathbb Z[x_p]\big/\left(\sum_{a=0}^{p-1}x_p^{a q_p/p}\right).
$$
The relations are monic and imply $x_p^{q_p}=1$. The product basis gives rank $\prod_p q_p(1-1/p)$. The reciprocal of the product of the factors $1-1/p$ is at least $\sum_{j\le\sqrt m}1/j$ by expansion of the geometric series over the included primes. This proves the rank bound.

Choose $N$ different tuples of ordinary residue representatives $0\le e_p<q_p$ at the odd primes. Append $e_2$ equal to the negative sum of those representatives modulo $q_2$. Two resulting words differ in at least two positions since $q_2$ is largest. Use the labels $\prod_p x_p^{e_p}$. For a ratio $w$ of two different labels and each changed position $p$, there exists $h\ge0$ such that $w^h=x_p^{q_p/p}$. Indeed the exponent difference $d_p$ has $\gcd(d_p,q_p)$ dividing $q_p/p$, so solve $h d_p\equiv q_p/p$ modulo $q_p$ and impose $h=0$ modulo every other prime power by the Chinese remainder theorem. In the quotient by $(1-w)$ the defining relation therefore gives $p=0$. Two distinct primes vanish, so that quotient is the zero ring. Thus $1-w$ is a unit, proving the result. $\square$

## 3. Symmetric integer extremizers

**Theorem 3.** For each $t\ge2$ there are two symmetric integer matrices on $n=2t-1$ unit-mass sites of common size $b=O(t\log t/\log\log t)$ which, over **every field**, are divisible of ranks $tb,(t-1)b$ respectively. Their minimum supports on either side are $t,t+1$ respectively. They differ only on the $n$ diagonal blocks, each difference invertible. In particular they give equality in Theorem 1.

**Proof.** Use Lemma 2 with $N=n$. Let $W$ be the square Vandermonde matrix on the labels with columns of degrees $0$ through $n-1$. All differences are units so $W$ is invertible. In
$$
 P=W\operatorname{diag}(I_t,0_{t-1})W^{-1},
$$
the image is generated by the first $t$ columns of $W$ and the kernel by the last $t-1$. Each generator matrix restricts invertibly to any square selection of rows by Vandermonde and the unit labels.

Expand each ring entry by its integer multiplication matrix on the product basis. This preserves products, identities and inverses, even after passage to any field. Thus the expanded projection $A$ satisfies both coordinate conditions in Theorem 1 at size $b_0$. Its complementary projection satisfies the interchanged conditions. Their one-sided ranks on any $j$ sites are $b_0\min(j,t)$ and $b_0\min(j,t-1)$ by the coordinate properties and duality.

Use the two matrices
$$
 \begin{pmatrix}0&A\\A^{\mathsf T}&0\end{pmatrix},
 \qquad
 \begin{pmatrix}0&A-I\\(A-I)^{\mathsf T}&0\end{pmatrix}
$$
and group corresponding sites of the two halves, giving $b=2b_0$. The one-sided ranks double and each diagonal difference is a block exchange matrix. The support and rank claims follow. $\square$

## 4. Exact rank identification

Suppose admissible matrices are divisible with rank at most $rb$, $r\ge2$, and nonzero ones have support bounds $D,E$. For each explanation of an observation one may ignore arbitrary row and column sites of masses at most $p,q$ respectively, with $2p<D$, $2q<E$. On the remaining sites its total discrepancy cost must be at most $m$.

**Corollary 4.** All explanations have the same rank if
$$
 2m<(D-2p)(E-2q)\,\frac{2r-1}{r^2}.
$$
Even for symmetric integer examples without ignored sites the strict inequality is optimal simultaneously over every field.

**Proof.** Restrict two explanations to the common retained sites. Deleting less than either support bound preserves the corresponding full factor rank, so surviving one-sided ranks are unchanged on each subset and divisibility persists. The support bounds drop by at most $2p,2q$. If the ranks differ, apply Theorem 1 to the larger with $t$ its normalized rank, using that $(2t-1)/t^2$ decreases with $t$. Their distance is at most $2m$, a contradiction.

For sharpness take Theorem 3 with $t=r$ and duplicate every site twice with mass one half, copying both rows and columns. This preserves divisibility and supports. Within each differing group product take the first matrix on the two matched copy pairs and the second on the two crossed pairs. The resulting symmetric observation is at distance $n/2$ from both. This gives equality with $D=E=r$ and $p=q=0$. $\square$

The identification statement is informational. It imposes a rank increment condition on the admissible matrices, and makes no assertion about decoding time.
