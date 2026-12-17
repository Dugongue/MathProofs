# Symbolic powers for complexes with arbitrary rank slack and two flags

## Statement

Let $Y,Z$ be independent generic matrices of sizes $m\times t,t\times n$. Choose $R_i,S_j$ as in [the block theorem](Block.md). Thus the increments are zero or one, the ranks start at zero and $r=R_m,s=S_n$ satisfy $r+s\le t$. Work over any field. In the polynomial ring $B=k[Y,Z]$ set

```math
 P=(YZ)+\sum_i I_{R_i+1}(Y_{\le i})+\sum_j I_{S_j+1}(Z_{\le j}).
```

Here $Y_{\le i}$ uses the first $i$ rows, $Z_{\le j}$ the first $j$ columns, and $I_d$ means the ideal of size $d$ minors, zero when the size is impossible.

**Proposed formula.** The ideal $P$ is prime. Its symbolic Rees algebra $\bigoplus_{f\ge0}P^{(f)}u^f$ is generated over $B$ by the following list:

* Every entry of $YZ$ multiplied by $u$.
* Every size $k>R_i$ minor of $Y_{\le i}$ multiplied by $u^{k-R_i}$.
* Every size $k>S_j$ minor of $Z_{\le j}$ multiplied by $u^{k-S_j}$.

Equivalently the $f$th symbolic power is the sum of products of these coefficient ideals with total indicated weight exactly $f$. Using total weight at least $f$ yields the same ideal. The list allows redundancy. There is no need to posit algebraic independence of any of the listed generators.

In particular choose $R_i=\min(i,r)$ and $S_j=\min(j,s)$ for arbitrary $r+s\le t$ (cap unattainable rank bounds by the outer dimensions). This gives the ordinary variety-of-complexes prime, including the nonexact case $r+s<t$. The result concerns one prime at a time. The [earlier simultaneous formula](../SymbolicPowersAndFibers/Complexes.md) for several complementary rank pairs is a different assertion.

## The invertible corner

Use the ambient matrix and prime $Q$ of [Block](Block.md). The determinant of $A$ does not belong to $Q$, as witnessed by $A=I$ and all other blocks zero. Invert it and replace the old upper-right block by $YA$ in new coordinates. Right multiplication by the invertible $A$ preserves every row-prefix minor ideal of fixed size by Cauchy–Binet in both directions. In the new coordinates

```math
 X=\begin{pmatrix}D&YA\\Z&A\end{pmatrix}
 \quad\sim\quad
 \begin{pmatrix}D-YZ&0\\0&I_t\end{pmatrix}
```

by invertible block operations. Therefore the ideal of $(t+1)$-minors becomes $(D-YZ)$ and $Q$ becomes

```math
 J=(D)+P
 \quad\text{in}\quad B[D,A,(\det A)^{-1}].
```

This proves primality of $P$ by contraction.

To see that the symbolic orders used below are legitimate, extension from $B$ to this chart sends every $g\in P^{(f)}$ into $J^{(f)}$. A multiplier outside $P$ witnessing ordinary membership after multiplication stays outside $J$. Moreover $J^{(f)}$ is the localization of $Q^{(f)}$ since only an element outside $Q$ was inverted. Neither claim requires that a specialization preserve symbolic powers.

## Return to the original variables

Now express such a $g$ using the localized products of [Block](Block.md) and **only then** evaluate $D=0$, $A=I$. The left side is still $g$. Terms with explicit $D$ factors disappear. The flag minors specialize to the required flag minors. By the block operations and Cauchy–Binet, every size $t+e$ minor of $X$ specializes into $(YZ)^e$: in the block diagonal matrix at least $e$ positions must be taken in the $-YZ$ block. Thus no residual mixed generator is necessary. All specialized terms have the required total weight, proving the upper containment.

In the other direction each flag minor has the stated lower order by pivoting at $P$ and entries of $YZ$ have order at least one. To reduce a weight $k-R_i$ to any smaller positive $d$, expand the determinant along $R_i+d$ rows, obtaining coefficients times size $R_i+d$ minors of that same prefix. Likewise for $Z$. Factors may be assigned weight zero as coefficients. This reduces any surplus to exact total weight, proving the formula.

## Scope

The proof uses the matrix Schubert antidiagonal theorem and the [chain lemma](Chains.md). It does not assume characteristic-zero representation theory or the previous complementary-rank proof. The identity of initial ideals asserted in [Block](Block.md) is on the enlarged matrix. Specializing the algebra generators does not by itself establish that identity in the smaller matrix coordinates.

[Pandey, Tarasova and Walther, Question 5.9](https://arxiv.org/pdf/2310.01816) asks about Noetherianity. [Hoang and Tam](https://arxiv.org/abs/2612.20514) report finite generation. The purpose here is the explicit weighted presentation by generators, the independent proof and the extension to flags. No assertion of first priority is intended.
