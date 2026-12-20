# A capacity bound for external simple terms

Suppose an integral block diagonal sum has diagonal ranks of total $R$ and $b$ of the blocks individually need more simple generators of a containing integral lattice than their respective ranks. Any $R+h$ simple generators of a containing lattice obey $3h\ge2b$. This lower bound suffices for exponential excess in [the powers application](Powers.md).

## A connected span inequality

In a list of nonzero rank-one matrices over a field, choose a basis and join the indices occurring together in each expansion of another list member. The components have independent spans. On a component of dimension $d$ the collective left and right dimensions sum to at most $d+1$. Compare [Lovitz and Petrov's splitting theorem](https://arxiv.org/abs/2103.15633).

Indeed start with one basis matrix and grow by supports meeting the current indices. If an expansion brings $l$ new indices, the new matrices and the expanded matrix have a linear combination with all coefficients nonzero giving a nonzero matrix supported on the old left and right spaces. If their $l+1$ right vectors span dimension $v$, project this relation modulo the old left space. The zero product rank inequality gives left increment at most $l+1-v$. The right increment is at most $v-1$ since the nonzero old matrix has its row space in the intersection. The sum grows by at most $l$. This proves the inequality.

## Separating the demands

Omit zero terms and empty blocks. Call terms inside a diagonal block pure and the others mixed. For $n$ blocks the rational off-diagonal span has dimension $j\le h$ because at least $R$ independent combinations are diagonal.

Compress each block $(a,b)$ to $u_a^t M_{ab}v_b$ with all vector entries independent indeterminates. This is injective on rational matrices by coefficients of monomials. Over the rational function field, the mixed terms compress to rank-one matrices. Adjoin the $n$ diagonal units. The augmented span has dimension at most $n+j$, by projecting off the diagonal. If all diagonal units lie in one component, the connected inequality forces dimension at least $2n-1$, hence $h\ge n-1$.

Otherwise group the blocks according to the components containing their units. For any rational combination of mixed terms giving a diagonal result, compression expresses that result in the adjoined units. Split the relation into its components. By injectivity on rational matrices the mixed terms assigned to each group reproduce that group's diagonal result separately with the original coefficients. Components without units contribute zero. Include pure terms in their own groups and restrict. This gives disjoint allocations of the original list to smaller groups, preserving the integral representations and with total excess at most $h$.

Induct on $n$. One failure costs at least one. In the unsplit case $n\ge3$ gives $h\ge n-1\ge2b/3$. For two failures in two blocks apply the [one-direction proof](Powers.md). The other unsplit cases are immediate. In the split case add the inductive bounds.
