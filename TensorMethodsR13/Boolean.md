# A parsimonious Boolean encoding in binary rank-two completion

**Theorem.** Given a Boolean formula in 3-CNF, one can construct in linear size a partial rectangular matrix with prescribed entries in $\{0,1\}$ and a prescribed identity minor of size two. Over **every integral domain of characteristic different from two**, its completions of rank at most two are in bijection with the satisfying assignments. Rank is taken over the fraction field. All resulting entries are images of integers between $-3$ and $3$. This proves #P-hardness of counting completions on this finite-solution family. Counting integer completions with entries restricted to $[-2,2]$ is #P-complete via a simplified construction.

## Coordinates and spins

Fix the top left identity block. Each row vector is its two entries in the anchor columns, and each column vector its two entries in the anchor rows. Rank two forces every matrix entry to be their dot product by eliminating the identity block. Conversely arbitrary vector pairs with the specified dot products give such a completion. This normalization removes all basis-change freedom. Rotating the right vectors by a quarter turn gives equivalent determinant prescriptions.

Use fixed row $(1,1)$ and column $(1,1)$ via anchor entries. A column with first coordinate one and dot product zero with the fixed row equals $(1,-1)$. No negative prescription is used.

For each Boolean variable create a row $(x,1)$ and a column $(a,0)$ with dot product one. Then $xa=1$. A fresh row with dot product one against $(a,0)$ and zero against $(1,1)$ equals $(x,-x)$. A fresh column $(1,b)$ with dot product one against both $(x,1)$ and $(x,-x)$ forces

$$b=1-x,\qquad x(1-b)=1,\qquad x^2=1.$$

Thus $x=\pm1$ and $a=x$. All auxiliary coordinates are unique. Create $(x,x)$ as a row by dot products one against $(a,0)$ and zero against $(1,-1)$. Columns with first coordinate zero and dot product one against $(x,x)$ and $(x,-x)$ respectively give $(0,x)$ and $(0,-x)$. A row with dot product one against $(0,x)$ and zero against $(1,1)$ gives $(-x,x)$. Dot product one against this row determines a column $(-x,0)$ with second coordinate zero. These axis columns now force either signed spin in either component of any new row by specifying one. Fixed spins are supplied by pinning the first coordinate of a designated variable to one and using either sign.

## A unique not-all-equal witness

On signed spins $x,y,z$, use three rows $(x,z),(-y,-y),(-z,-y)$ and a fresh column having dot product one with all three. When $x=y=z$ the first two rows are opposite, impossible in the stipulated characteristic. If $z=-y$, the last two rows determine the column $(0,-y)$, which also satisfies the first. Otherwise $z=y$ and $x=-y$, so the first two rows determine $(-y,0)$ and the third agrees. Every satisfying triple gives exactly one column.

Use truth $+1$, falsehood $-1$. To encode the clause $a\lor b\lor c$, introduce a fresh spin $w$ and the four not-all-equal constraints

$$
(a,b,w),\quad(a,w,+1),\quad(b,w,+1),\quad(-w,c,-1).
$$

The first three force $w=\neg(a\lor b)$ uniquely. The last tests the clause. Each satisfying assignment therefore determines every row and column coordinate uniquely. A different assignment changes at least one entry in an anchor column.

**Entry bound.** Row coordinates are in $\{0,\pm1\}$. Column coordinates have the same bound except for $(1,b)$ with $b=2$ when $x=-1$. Over the integers omit $(1,b)$ and its two checks, since $xa=1$ already forces an integer unit. Thus all completed integer entries then lie in $[-2,2]$, and membership in #P for that bounded problem follows by guessing the missing entries once and testing rank exactly.

**Context.** [The motivating integer problem](https://hexagonmath.org/pdf/2612.00860v1#page=177) asks about inner dimension two. See the [general NP bound](../TensorMethodsR11/Branches.md) and [counting theorem](Branches.md) for the integer case. [Counting reductions from Boolean satisfiability](https://arxiv.org/abs/cs/9809017) provide the complexity background. Priority is unverified.
