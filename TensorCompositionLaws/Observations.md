# From local observations to global witnesses

Take a finite product of nonempty world sets. Each coordinate has a finite menu of binary questions of positive integer cost, depending only on that coordinate. A decision tree must keep its vector of total costs on each path in a finite nonempty downward closed set $B$ of nonnegative integer vectors. Trees may interleave coordinates. Impossible branches can be pruned. A Boolean output is an arbitrary bit at each leaf.

## Exact dimension for any budget shape

Use rational functions in the sense of **rational-valued tables** on worlds. In coordinate $i$ let $L_i(t)$ be the span of products of distinct reply bits of combined cost at most $t$, including the empty product for $t\ge0$. Set $L_i(-1)=0$ and $\delta_i(t)=\dim L_i(t)-\dim L_i(t-1)$. The span $P_B$ of Boolean outputs has dimension

$$
D=\sum_{t\in B}\prod_i\delta_i(t_i).
$$

A leaf indicator is a product of bits and their complements. Expand and use idempotence to remove repetitions. This puts every output in the sum over $t\in B$ of the tensor products of $L_i(t_i)$. Conversely every generating monomial is realized by a fixed scan followed by AND. Extend bases successively along each local filtration. Products of basis elements are independent by fixing all but one coordinate and applying local independence successively. Count them by their vector of first appearances. This proves the claim. Under a total cost limit, multiply the local generating polynomials of the increments and sum coefficients through the limit.

For example two coordinates each offering two identical copies of a unit bit taking both values have local polynomial $1+z$ each. At total cost two the dimension is four even though eleven subsets of the four question names are affordable.

## Infeasibility on a small set of worlds

Suppose a family of worlds can share one terminal decision precisely when it contains no forbidden subset of size at most $h$, where $h\ge1$. Empty families are allowed. The decision can be any object, even from an infinite space. If no budgeted tree works, some set of at most

$$
h\binom{D+h-1}{h}
$$

worlds already defeats all such trees. A sharper version replaces the binomial by the dimension of the span of the functions below restricted to forbidden tuples.

There are finitely many query tree shapes with labels from the menu because the depth is bounded. Pick a forbidden set in one failed leaf for each tree, take the union and shrink to a minimal infeasible finite set $S$. A tree working on a subset can be extended to the ambient product by stopping on any unused branch at the first missing reply. For each $x\in S$ choose a tree working on $S$ minus $x$.

Index columns by ordered $h$-tuples from $S$ whose underlying sets are forbidden, padding short sets by repetitions. For tree $T$ take the row

$$
K_T(w_1,\ldots,w_h)=\sum_{\ell\text{ leaf of }T}\prod_{j=1}^h 1_\ell(w_j).
$$

It equals one exactly when the tuple stays together. Every row for the chosen trees is nonzero. The row for $x$ can be nonzero only on tuples containing $x$. Consequently each column has at most $h$ nonzero entries. Choose a basis of columns. Their supports must cover all rows, giving $|S|\le h$ times the matrix rank. Each row is a sum of symmetric powers of elements of $P_B$. Expanding in a basis groups terms by multisets of $h$ indices, giving the stated bound.

For the [programmable tree](Trees.md), substitute $h=2b$. The world-to-tensor map can depend jointly on every coordinate. Independence is needed for the dimension formula only. On a restricted world domain the same upper bound follows by restricting ambient monomials and extending missing branches.

## Finite answer refinement

With $k\ge1$ possible answers and arbitrary sets of acceptable answers per world, one can instead use $1+(k-1)D$. There are finitely many labeled trees, so again take a finite minimal infeasible set. For each deletion retain the tree with its answer labels, choosing arbitrary answers on empty branches. Its error indicator on the set is the corresponding unit vector. If $f_a$ indicates invalidity of answer $a$, all error indicators lie in

$$
\operatorname{span}\{f_0\}+\sum_{a\ne0}(f_a-f_0)P_B
$$

by expanding according to the chosen answer. Counting dimensions proves the refinement. The tuple proof avoids having to enumerate the possible terminal designs.
