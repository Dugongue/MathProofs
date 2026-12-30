# A criterion using only the rational blocks touched by a constraint

## Theorem 4

In [Theorem 3](README.md) take binary strings, written as rational matrices of labels. A fixed integer encoding of the alphabet suffices. Use the local coset representatives to pull the target strings back onto the source domains. Write $X,Y$ for the resulting pair of matrices at one constraint. A possible pair of local source permutations must take $X$ to $Y$.

For each local group $H$ form the rational algebra spanned by its permutation matrices. It is transpose closed. Split it by primitive central projections $E_i$ and put
$$
             m_i^2=\dim_{\mathbb Q}(E_i\mathbb Q[H]_{\rm im})
                     /\dim_{\mathbb Q} Z(E_i\mathbb Q[H]_{\rm im}),
$$
where the subscript denotes the image in matrices. Use $F_j$ for the projections on the other domain. Call a pair active when $E_i X F_j$ or $E_i Y F_j$ is nonzero.

The hypotheses on the subgroups $B_i$ of Theorem 3 can be replaced by the following condition. For input length $N$, every projection occurring in any active pair has
$$
                       m_i=O(\log N/\log\log N)
$$
and likewise on the right. The number of active pairs and the ranks of the projections need no constant bounds.

### Proof

Generate each algebra by starting with the identity, multiplying basis matrices by generators and keeping linearly independent products. Only polynomially many permutation matrices are kept. The [rational splitting argument](../PrimeShiftCertificates/Blocks.md) applies to this transpose-closed algebra. In particular all the idempotents are symmetric, and the block embeds under any one embedding of its center into $M_{m_i}(\mathbb C)$.

The group commutes with these projections. Therefore transporting $X$ to $Y$ is equivalent to transporting all the active projected matrices separately with the same permutations. This uses the central projections summing to the identity on each domain. A zero block on just one side rules out transport.

On the left the distinct vectors $E_i e_x$ form a permutation domain of size at most the original degree. The induced group embeds into $\mathrm{GL}_{m_i}(\mathbb C)$ since the projected vectors span the summand and the group action there is the restriction of the matrix algebra. Similarly use $F_j e_y$ on the right. The entry at $(x,y)$ is
$$
                      (E_i e_x)^\top X (F_j e_y).
$$
Thus the projected comparison is a string on the product of those small domains. This construction uses exact rational labels and requires no explicit complex realization.

By [Collins's bound in Jordan's theorem](https://doi.org/10.1515/JGT.2007.032), a finite complex linear group of degree $m$ has a normal abelian subgroup of index at most $\exp(O(m\log(m+1)))$. This is polynomial in $N$ under the hypothesis. Its product of nonabelian composition factor orders is at most that index. Hence the projected group for any one comparison has polynomial $\mu_1$, even after earlier constraints restrict it to an arbitrary subgroup of the product of the two induced groups.

Apply [Lemma 2](Strings.md) and pull the answer back after each projected comparison as in Theorem 3. The order of the complete product of the local groups never enters the bound. Inactive blocks may be large. A single active block of large degree can still prevent this analysis from giving a polynomial bound.
