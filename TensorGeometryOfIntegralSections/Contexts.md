# Comparing multiplication tensors under composition

Let $A,B$ be central simple algebras over $\mathbb Q$, of degrees $a,b$ (square roots of dimensions). Write $\operatorname{ind}$ for the degree of the division algebra in the Brauer class. Every such algebra has an order, for example the elements whose left regular action preserves a chosen full lattice. All homogeneous tests below are independent of the order by clearing common denominators on each input side.

For any rational bilinear map $T$, call a number field $F$ visible when there are rational linear maps $X,Y,h$ from $F$ into its first input, second input and output with

$$
 T(Xx,Yy)=h(xy),\qquad h(1)\ne0.
$$

Write $\mathcal V(T)$ for these fields up to isomorphism. Write $A$ also for its multiplication tensor.

## Comparison theorem

The following conditions are equivalent.

1. Every homogeneous test passed by $A$ is passed by $B$. A test consists of integer linear equations on products of unknown left and right elements and one product required nonzero.
2. $\mathcal P(A)\subseteq\mathcal P(B)$ for the [noncommuting polynomial systems](Words.md).
3. There are rational linear maps $X,Y,h:A\to B$ with $X(x)Y(y)=h(xy)$ and $h(1)\ne0$.
4. The products of rational linear maps as in item 3 can converge coefficientwise to such a rational $h(xy)$, without requiring the maps themselves to converge.
5. There is an injective rational algebra map $A\to B$ allowed to send the identity to a proper idempotent.
6. $b\ge a\,\operatorname{ind}(B\otimes A^{\rm op})$.
7. For every nonzero rational bilinear map $C$, $\mathcal V(A\otimes C)\subseteq\mathcal V(B\otimes C)$.
8. The inclusion in 7 holds for the one choice $C=A^{\rm op}$.

Here products in 4 take values in $B$ itself. There is no variable output projection. In particular this is a restricted degeneration theorem and makes no claim for unrestricted tensor border rank.

## The single test and the module

Write $B=M_s(D)$ and $\delta=\deg D$, so $b=s\delta$. Choose a rational basis $e_i$ of $A$ starting with 1. In item 1 test the multiplication table by imposing $X_iY_j=\sum_k m_{ij}^k X_1Y_k$ and $X_1Y_1\ne0$, where $m$ denotes the structure constants. Clear denominators. The test holds in $A$ and yields item 3 in $B$. For item 2 instead use the unital presentation on the same basis with the multiplication table and $e_1=1$. A nonzero unital representation in a corner of $B$ is injective by simplicity. Conversely an embedding in 5 transfers all tests of item 1. It also transfers item 2 by restricting the embedded representation to the image of its identity idempotent on $D^s$, a nonzero right $D$-space. Here a corner of a matrix algebra is viewed as acting by zero on the complementary subspace.

Item 3 implies 4 by constant maps. To pass from 4 to 5 choose a matrix entry of $h(1)$ which survives. Let $H_{ij}$ be that entry of $h(e_i e_j)$, giving a matrix over $D$. It has right rank at most $s$. Indeed the approximating matrices factor through $D^s$ by selecting one row and column. Replacing every entry by its rational left regular matrix multiplies right rank by $\dim_{\mathbb Q}D$ (use row and column reduction over the division ring). Ordinary minors give a closed condition and the limit has rational coordinates. The proof also works for Laurent series with rational leading product limit and no pole in the products, by specialization of those minors.

Factor $H$ over $D$ to obtain a row $r(x)$ and column $c(y)$ of length $s$ depending rationally linearly on their arguments and satisfying $r(x)c(y)=\lambda(xy)$, with $\lambda(1)\ne0$ in $D$. On the right span of the columns, quotient by the subspace killed by all rows. This is nonzero. The action

$$
 z\colon\sum c(y_i)d_i\longmapsto\sum c(zy_i)d_i
$$

is well-defined on the quotient, since applying $r(x)$ on the right amounts to applying $r(xz)$ on the original sum. It is unital and multiplicative, hence faithful. Choosing a right basis embeds $A$ in a corner of $B$. This proof also works for a number field in place of $A$.

## Degree calculation

A nonzero left $A$-module on a right $D$-space is a module over $A\otimes D^{\rm op}$. A central simple algebra of degree $m$ and index $j$ has simple module dimension $mj$ over its center, immediately from its matrix form. Thus the least required right $D$-dimension is

$$
 \frac{a\delta\,\operatorname{ind}(A\otimes D^{\rm op})}{\delta^2}.
$$

It fits in $s$ exactly in item 6, since taking the opposite preserves index. This is the nonunital corner version of the classical module criterion for embeddings. Compare [Yu on semisimple embeddings](https://arxiv.org/abs/1105.2895) and [Shih, Yang and Yu on field embeddings](https://arxiv.org/abs/1108.0830).

Likewise a number field $F$ is visible in $B$ precisely when

$$
 [F : \mathbb Q]\operatorname{ind}(B\otimes F)\le b .
$$

Indeed use the preceding row and column argument and calculate the simple module dimension over $F$ for $F\otimes D^{\rm op}$, multiplying by $[F : \mathbb Q]$ to get rational dimension. Conversely the embedding itself gives all three maps.

## Why one context suffices

A corner embedding tensored with the identity on each space of $C$ preserves the product identity and is injective on outputs. This gives 7 and hence 8. Now $A\otimes A^{\rm op}$ is the split matrix algebra of degree $a^2$. It sees every field of degree at most $a^2$. By the [capacity calculation](Prices.md), $B\otimes A^{\rm op}$ sees all those fields only if

$$
 ab/\operatorname{ind}(B\otimes A^{\rm op})\ge a^2.
$$

This is item 6, completing the proof. At equal degrees even one-way contextual inclusion forces isomorphism. When inclusion fails, one multiplication table distinguishes the uncomposed homogeneous tests and one irreducible polynomial distinguishes the commutative tests after composition. The two tests need not resemble one another.