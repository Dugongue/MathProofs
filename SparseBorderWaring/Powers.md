# Exact border rank, a single sign and arbitrary tensor powers

We use the forms in [Border](Border.md) and the smoothings proved in [Grid](Grid.md). We give three consequences for different input models. Throughout, powers of tensors group corresponding factors.

## A single sign can change the answer to a polynomial-space question

Over the complex numbers, deciding equality of the symmetric border ranks of two sparse forms is PSPACE-hard even if they are absolutely irreducible, have identical monomial support and differ only by the sign of one coefficient. The same is true of nonsymmetric border rank in symmetric coordinates. The ranks differ by either zero or two and coincide with their respective middle flattening ranks, so the problem on this promise is PSPACE-complete.

Use one machine in Grid. Change the coefficient of $Z_s$ in the closing generator $(Z_s+Z_r)X_0$ to $c\ne0$. When the endpoints are in different trees the two closing vectors are independent modulo the forest for every such $c$. When the endpoints are in the same tree, they have the same sign modulo the forest. On the two coordinates of that component and $r$ the closing vectors are $(c,1)$ and $(1,1)$. The rank is two except at $c=1$, where it is one. No proper full subset of this tape monomial exists. Thus all $c\ne0,1$ give length $K$, and $c=1$ gives $K-\chi$.

The smoothing proof still works. Use precisely the retained weighted directions at the full ordinary node. Their independence follows from independence of the full basis, and all proper subsets have all state directions. The remainder of the proof uses no weights on these vectors. The factorial rescaling in Border uses only exponent patterns and is identical for both inputs. Choosing $c=-1$ versus $1$ changes exactly one coefficient in the ordinary forms. The final ranks are $2K+1$ and $2(K-\chi)+1$. Use complementation for equality. The argument for comparing $c$ to one in dual coordinates works over every algebraically closed field for any $c\ne0,1$.

## A bounded local degree at every site

For the idealized inverse system $F$ in Border before adding a pure power, all coordinate exponents are at most two. Let there be $n$ coordinates. In the Segre–Veronese embedding of $(\mathbb P^1)^n$ of multidegree $(4,\ldots,4)$ put its coefficients at the corresponding multi-indices, padding the zero exponent at each site. Concretely, dual index $\alpha$ means the coordinate for $\prod_i u_i^{4-\alpha_i}v_i^{\alpha_i}$. All other coordinates are zero. This is again a sparse list.

The partially symmetric border rank and the ordinary border rank after expanding each site into four binary factors both equal $h=\dim A$, where $A$ is the idealization of Border. Indeed for each site use two copies on either side of a flattening. Each side maps words to products of the elements $1,t_i$ and spans $A$ because $t_i^3=0$. The pairing is perfect, so the flattening has rank $h$. The same smoothing supplies the upper bound, by using the character values at each site. This works in the coordinate convention stated above in every characteristic. In particular the decision with binary threshold is PSPACE-hard with local degree four. The number of sites grows. Ordinary multihomogeneous polynomial coefficients in characteristic zero are obtained by multiplying by products of binomial coefficients. These have polynomial bit length. The ordinary tensor entry list after expansion can have exponential size.

## No loss under tensor powers

Let $T$ be any of the expanded tensors here or in Border with flattening rank equal to ordinary border rank $r$. This includes the irreducible examples after adjoining the pure power. For all $s\ge1$ flattening gives the lower bound $r^s$ on the ordinary border rank of the grouped power, and tensoring the degenerations gives the matching upper bound. Thus every such power has border rank exactly $r^s$.

Even the asymptotic **ordinary** rank equals $r$. Here is a direct argument over an algebraically closed field. Fix the ambient tensor space of dimension $N$. For each $s$, the span of $Y^{\otimes s}$ over tensors $Y$ of rank at most $r$ contains $T^{\otimes s}$ by closedness of linear spaces and polynomiality of the power map. Its dimension is at most $\binom{N+s-1}{s}$ by counting monomials in the coordinates of $Y$. Choose a basis among these powers. Subadditivity after grouping yields
$$
 r^s\le R(T^{\otimes s})\le \binom{N+s-1}{s}r^s.
$$
The binomial factor grows polynomially for fixed $T$. Taking $s$-th roots proves the assertion. In particular the same reductions give PSPACE-hardness of asymptotic rank thresholds in the sparse symmetric encoding. On the given equality promise the flattening algorithm still gives the upper bound. This does not compute the ordinary rank at the first power.
