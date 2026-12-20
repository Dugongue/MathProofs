# Rigidity of the largest minimizing subspaces

This note completes the maximum-rank case of the [order-one-half sign measurement theorem](SignEntropyRank.md). We keep its measurements and conventions. There is no restriction on local dimensions.

Let $r$ be the number of qutrit sites. Separate the product into the qutrit subsystem $Q$ and the remaining subsystem $R$. A signed plane in $\mathbb C^3$ is

$$
 P_s=\{z:s_1z_1+s_2z_2+s_3z_3=0\},
 \qquad s\in\{-1,1\}^3.
$$

## Theorem

The minimizing density operators of maximum rank $2^r$ for $H_{1/2}(Y)-H_{1/2}(X)$ are exactly

$$
 \rho_Q\otimes |\phi\rangle\langle\phi|,
 \qquad \operatorname{supp}\rho_Q=\bigotimes_{i=1}^r P_{s_i},
$$

where $\phi$ is a real unit vector minimizing the same entropy difference on $R$. Empty subsystems have dimension one. Thus every largest subspace on which all states minimize is of the form

$$
 \left(\bigotimes_i P_{s_i}\right)\otimes\mathbb C\phi .
$$

In particular, on a product entirely of qutrits there are exactly $4^r$ such subspaces. The statement imposes no product condition on the state inside the tensor product of planes.

## Proof

Use Gram vectors $v_{q,b}$ indexed by symbols $q$ on $Q$ and $b$ on $R$. We use three facts proved in the companion note.

1. In any order of processing the axes, every list processed along the next axis attains the one-coordinate inequality.
2. For fixed $q$ the vectors $v_{q,b}$ as $b$ varies span a real space of dimension at most one. Their nonzero support, if nonempty, is connected by changes in one coordinate.
3. Keeping any two symbols on each qutrit axis preserves the entire span.

Since the complex dimension of the span is $2^r$, in any such two-symbol grid all $2^r$ real lines in item 2 must be nonzero and their generators must be complex linearly independent. Every $q$ occurs in some grid, and every two distinct $q,q'$ occur together in some grid. Thus vectors at distinct qutrit strings, whenever nonzero, are independent in pairs.

Fix $b$. A qutrit line there is either entirely zero or has three nonzero vectors with a signed relation. Indeed a single nonzero vector cannot be an equality triple, and two nonzero vectors with the third zero would be collinear by the equality classification. Propagating along the qutrit axes shows that the support is a Cartesian product of the full qutrit grid with a common nonempty connected set $B$ of strings on $R$. On each qutrit line over $B$ the relation is unique up to overall sign because any two entries are independent.

### Consistency of the relations

Fix a qutrit axis $i$. We claim its relation class $[s]$, modulo overall sign, is independent of all other coordinates. For three vectors with relation $s$, taking their signed sum with signs $u$ gives zero exactly when $[u]=[s]$. Otherwise it gives a nonzero signed multiple of one vector, at the unique coordinate where $u$ and $s$ differ after an overall sign adjustment. The four sign classes form a group under componentwise multiplication. For fixed $[u]$, the three other relation classes therefore select three different coordinates.

First vary a second qutrit axis $j$, holding the other coordinates fixed. If the three parallel $i$-lines have different relation classes, process $i$ first and choose the output sign equal to one of these classes. The resulting $j$-line has at least one zero and at least one nonzero entry. If there are two nonzero entries, they are multiples of original vectors at distinct qutrit strings and so are independent. Neither this case nor a single nonzero entry is compatible with equality on processing $j$ next. Thus the classes agree.

Next take adjacent $b,b'$ in $B$ differing on a nonqutrit axis $j$. If the classes differed, choose an output class $[u]$ different from both. Processing $i$ at $[u]$ would then select different $i$-coordinates at $b$ and $b'$. The resulting two vectors in one $j$-line would be independent, contradicting the collinearity required on processing a nonqutrit axis next. Connectivity of $B$ and of the qutrit grid proves the claim. Denote the common relation class on axis $i$ by $[s_i]$.

### Factorization and converse

Choose $b_0\in B$. For each $q$ write $v_{q,b}=c_q(b)v_{q,b_0}$ with real $c_q(b)$. On a fixed qutrit line the signed relation at $b$ and that at $b_0$ use the same signs. The space of relations among the three vectors at $b_0$ is one-dimensional, so the three coefficients $c_q(b)$ must coincide. It follows over the grid that $c_q(b)=c(b)$. This includes zeros outside $B$.

The Gram identity now factors the density operator as in the theorem, with $\phi=c/\|c\|$. The relations on every qutrit line put the support on $Q$ inside $\bigotimes_i P_{s_i}$, since the local orthogonal projections onto these planes commute. Equality of dimensions gives the full support stated. These arguments also work when the qutrit grid has a single empty string.

Every state on the tensor product of signed planes attains the qutrit minimum by the signed relations, which persist under the other sign transformations. Both measurement laws of a product state are products, so the two entropy differences add. The minimum itself is additive by the companion theorem. Hence $\phi$ must attain the minimum on $R$, and conversely any state of the displayed form attains the full minimum.

Finally apply the characterization to the maximally mixed state on a largest minimizing subspace. Conversely all states supported on any displayed subspace are minimizing. For qutrits alone there are four choices of each plane, and the individual planes can be recovered as the supports of the one-site reductions of the maximally mixed state. This proves the count.
