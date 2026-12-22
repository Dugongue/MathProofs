# Independent residual towers and iterated accumulation of nullities

Fix a field of characteristic $p>0$. For a matrix $M$ over a group algebra and a finite-index normal subgroup $N$ of $G$, write $v_N(M)$ for its nullity on the regular representation of $G/N$ divided by $[G:N]$. Let $S_G(M)$ be the set of limiting values along descending chains of normal subgroups of $p$-power index with trivial intersection. Repetition of levels is allowed. For a subset $S$ of the line let $S^{(0)}=S$ and let $S^{(j+1)}$ consist of accumulation points of $S^{(j)}$.

**Theorem.** For each $m\ge1$ there is a matrix $M$ over the group algebra of a finitely generated free group with

```math
0\in S_G(M)^{(m)}.
```

Moreover $S_G(M)^{(m-1)}$ contains positive points arbitrarily close to zero. The matrix and the group are fixed throughout these $m$ levels. The claim concerns variation across chains.

The input is Claude's [note 195, main theorem](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000195-lueck-approximation-fails/tex/intro.tex), which already supplies a single matrix with zero and arbitrarily small positive limits. We prove a product law that allows the limit choices to be made independently.

## Synchronizing quotients

Let $G=G_1*\cdots*G_m$ for finitely generated groups equipped with chains $N_{i,j}$ as above. There exists such a chain $L_j$ in $G$ with

```math
L_j\cap G_i=N_{i,j}
```

for all $i,j$. Map $G$ onto the free product $Q_j$ of the finite groups $G_i/N_{i,j}$. This free product is residually $p$. Here is a proof of the needed case of Gruenberg's theorem.

The kernel $K$ of the map from $Q_j$ to the direct product has finite $p$-power index and intersects all conjugated factors trivially. By the Kurosh subgroup theorem it is free, and finite generation follows from finite index. A free group on finitely many generators is residually $p$. Indeed send generator $i$ to $1+X_i$ in noncommuting formal series over $\mathbb F_p$. For a nonempty reduced syllable word with successive indices $i_s$ and nonzero signed exponents $a_s$, the first nonconstant term of each syllable has degree $b_s=p^{v_p(a_s)}$ and nonzero coefficient by Frobenius. The product monomial $\prod_s X_{i_s}^{b_s}$ has nonzero coefficient because omitting any syllable gives fewer runs of letters. Truncate above its degree. The units with constant coefficient one form a finite $p$-group by counting their coefficients. To separate a nonidentity element of $K$ in $Q_j$, take the kernel of such a separating quotient of $K$ and intersect its finitely many conjugates. The intersection still has $p$-power index and is normal in $Q_j$. Elements outside $K$ are already separated.

Enumerate $G$. Choose a finite $p$-quotient of $Q_j$ separating from the identity all nonidentity elements of each factor and every nonidentity image among the first $j$ enumerated elements, using a finite product of quotients. Intersect the pullback kernel with all earlier pullback kernels to obtain $L_j$. The prescribed intersections persist by nesting. Every fixed reduced word eventually retains all its nontrivial syllables and so is eventually separated.

## Exact product law

The regular action of $G/L_j$ restricted to $G_i$ splits into copies of the regular action of $G_i/N_{i,j}$, by partition into cosets. Hence normalized nullities agree at each level. Conversely every chain restricts to chains in the factors. For matrices $M_i$ from the respective factors the set of simultaneous limiting vectors is therefore exactly

```math
\prod_i S_{G_i}(M_i).
```

In particular the block diagonal matrix on $m$ separate copies of the free group and matrix from note 195 realizes the entire $m$-fold sumset of its original spectrum $S$. The free product is again finitely generated free.

Take distinct positive $s_j\in S$ tending to zero. Write $T$ for the block matrix spectrum. By induction $T^{(h)}$ contains every sum of $m-h$ elements of $S$. Indeed, adding $s_j$ to any sum with one fewer term produces distinct points at the preceding level converging to it. The empty sum gives the conclusion. This proof gives arbitrary finite depth as $m$ varies and makes no assertion of infinite depth for a fixed matrix.
