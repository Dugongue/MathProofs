# Hiding a stationary source on infinitely many sparse observations

Let $`B`$ be a positive integer-valued computable function with $`B(n)=o(n)`$. Use **all** sets $`S\subseteq\mathbb Z`$ satisfying

```math
|S\cap [a,a+n)|\le B(n)
\quad\text{for all integers }a\text{ and all }n\ge1.
\tag{1}
```

For example $`B(n)=\lceil 2\sqrt n\rceil`$ permits the squares of the positive integers and their translates. Taking the maximum with any fixed constant also permits all sets of up to that cardinality. No effective rate of convergence for $`B(n)/n`$ is required.

**Theorem.** There is one vertex-transitive graph $`H`$ on 64 vertices, independent of $`B`$, for which

```math
\{ D_H(\nu) : \nu\text{ computable stationary ergodic},\
h(\nu)=1,\ \nu|_S\text{ uniform product for every }S\text{ in (1)}\}
=\{\rho\in[0,1]:\rho\text{ lower semicomputable}\}.
```

Here $`D_H`$ is the least mutual information rate over stationary self-couplings that are confusable at every time. The ordinary capacity of $`H`$ is 16, so the unrestricted supremum of this functional is four bits. We will preserve the functional directly under a change of alphabet. The masks that make all the indicated observations independent have entropy rate zero and can be recovered from one binary track.

## Binary masks

For any fixed $`b\ge1`$ there is a computable stationary process

```math
Z_j=(U_j,M_j)\in\mathbb F_2\times\mathbb F_2^b
```

of entropy rate zero, uniform product on every set in (1), with $`M`$ determined by the whole track $`U`$. Moreover its independent product with a binary odometer, an irrational circle rotation and an independent fair bit shift is ergodic.

We prove this using nested blocks. Write $`f=b+1`$. The lengths $`n_k`$ are odd, with each next length a multiple of the previous one by an odd integer at least three. A level $`k`$ block is specified by a seed in $`\mathbb F_2^{d_k}`$, and its $`f n_k`$ bits are affine functions of the seed. We require the following.

1. The rows of the linear part on any set of at most $`B(n_k)`$ sites obeying the corresponding bounds in all aligned descendant blocks, including all $`f`$ bits at each selected site, are linearly independent.
2. At level one, any two placements of blocks with different starts overlapping by at least $`n_1/2`$ disagree somewhere on their overlap in the first track, for every pair of seeds. At the same start different seeds give different first tracks.
3. A block of level $`k+1`$ is a concatenation of level $`k`$ blocks. Its uniform seed induces independent uniform seeds on any two distinct children.
4. $`d_k/n_k\le 2^{-k}`$.

### Existence of the finite choices

For the first level take an odd $`n`$ sufficiently large and $`d=\lfloor n/100\rfloor`$. Choose all affine rows independently and uniformly. The number of tested site sets is $`2^{o(n)}`$, since $`\sum_{i\le B(n)}\binom ni=2^{o(n)}`$ by the binomial bound. A fixed set has probability at most $`2^{fB(n)-d}`$ of linear dependence by a union bound over relations. For a fixed pair of different seeds at the same start, agreement of the first tracks has probability $`2^{-n}`$. For different starts select a matching of at least $`n/6`$ disjoint pairs of template sites in the overlap. Indeed the pairs form a graph of maximum degree two, so a greedy choice takes at least a third. Agreement on those pairs has probability at most $`2^{-n/6}`$ for fixed seeds, by independence of the offsets. There are at most $`2n\,2^{2d}`$ shifted comparisons. All requirements therefore hold simultaneously for some choice.

Given level $`k`$, take a sufficiently large odd multiple $`n`$ of $`n_k`$ as above and $`d=\lfloor 2^{-k-1} n\rfloor`$. Test sets of at most $`B(n)`$ sites that also obey the corresponding bounds in **every aligned descendant block**. This suffices for (1). In the direct product of child seed spaces the corresponding output rows are independent by induction on the children.

Map the parent seed linearly to the direct product of child seeds by a uniform random binary matrix. For each tested set the probability of a dependence after restriction is at most $`2^{fB(n)-d}`$, since a fixed nonzero linear functional vanishes on all the random columns with probability $`2^{-d}`$. For each pair of children failure of surjectivity onto their two seed spaces has probability at most $`2^{2d_k-d}`$ by the same argument. There are subexponentially many tested sets and only quadratically many pairs, while $`d`$ grows linearly for fixed $`k`$. This proves existence. All choices can be made effectively by taking the first successful finite data in a fixed exhaustive ordering of candidate lengths and arrays. This is an existence and computability proof.

### A stationary law and its independence properties

Choose the compatible origins of the nested tilings uniformly, meaning a Haar-uniform point of the inverse limit of the cyclic groups of orders $`n_k`$. Time translation adds one to its coordinate. Conditional on the origins, at a high level $`l`$ put independent uniform seeds on all level $`l`$ blocks and read downwards.

For every $`k\le l`$ each individual level $`k`$ seed is uniform and any two distinct such seeds are independent. This follows by downward induction, separating two children in one parent from two children in distinct parents. Consequently on any interval of length at most $`n_k`$ the output law conditional on the origins has stabilized for all $`l\ge k`$. It is obtained from one or two independent level $`k`$ seeds and depends only on the origin modulo $`n_k`$. These consistent cylinder laws define the process, jointly with the origins. They are stationary by translation of the origins, and computable by the finite description. In the limit every aligned block still has its stated law, and any two distinct blocks of the same level have independent readings conditional on the origins. For the latter statement take a window containing both and then pass to the stabilized law.

For a finite selection from a set in (1), take $`k`$ large enough that its span fits in an interval of length $`n_k`$. Each of the at most two blocks it meets gives uniform independent symbols at the selected positions by the row condition, and the two blocks are independent. The law is the same for every origin. At each fixed level $`k`$, an interval of length $`N`$ is described by the origin modulo $`n_k`$ and at most $`N/n_k+2`$ seeds. Thus the entropy rate is at most $`d_k/n_k`$, tending to zero. The first track identifies the level one tiling, since in any two putative tilings with different origins every block of one overlaps some block of the other by at least half its length. The same-start condition then identifies all its seeds and hence the masks. Recovery is measurable, for example by compactness of the space of tiled sequences.

### Ergodicity with the extra factors

The product of the origin rotation, the binary odometer and the irrational rotation is ergodic. A character contributing integral frequency must have zero circle coefficient by irrationality. The other frequencies have odd and power-of-two denominators respectively, so both must be zero modulo one. Characters span by approximation on finite cyclic quotients and Fourier expansion on the circle. Adjoining the independent bit shift preserves ergodicity by mixing.

For clarity, condition on this entire product system as base. For two bounded functions each depending on a fixed finite window of mask-process symbols, with arbitrary bounded base factors, their correlation at a large shift differs by a quantity tending to zero from the correlation of their conditional means on the base. Indeed, fix $`k`$. Except for a set of origins of probability at most the sum of the two window lengths divided by $`n_k`$, each window lies in a single level $`k`$ block. For large shifts these blocks are distinct and conditionally independent, so only the exceptional origins can contribute to the difference. Let $`k`$ increase. Cesàro averages of the base correlations give products of integrals by base ergodicity. Linear combinations of the indicated functions are dense in square-integrable functions, proving ergodicity of the full product.

## Preserving all confusable joining entropies

Suppose a graph $`G`$ has alphabet $`\mathbb F_2^b`$ and every translation is an automorphism. Take $`H`$ to be the strong product of the edgeless two-vertex graph with $`G`$. Given any stationary law of $`X`$ on $`G`$, choose the above independent process and output

```math
Y_j=(U_j,X_j+M_j).
```

Conditional on the entire $`X`$, the readings on every set in (1) are uniform product. Computability of the input law implies computability of the output. The entropy rates are equal because adjoining $`Z`$ costs zero rate and $`X,Y`$ determine one another given $`Z`$.

In a confusable self-coupling of $`Y`$, both $`U`$ tracks must agree. The masks therefore agree. Recovering $`X`$ on both tracks gives a stationary confusable self-coupling on $`G`$ with the very same joint entropy rate, by adjoining the common zero-entropy mask. Conversely take any such input coupling and use a common independent $`Z`$ to obtain an output coupling of equal joint entropy rate. In particular

```math
D_H(\operatorname{law}(Y))=D_G(\operatorname{law}(X)).
```

The two directions concern every joining value, with no optimization loss.

Use the 32-vertex graph and input laws of [the phase construction](Phases.md). Label each square by two bits with opposite vertices differing by a fixed nonzero vector. All translations preserve confusability, so $`b=5`$ applies. The product ergodicity proved above applies to the hidden system of that construction. Thus every required value occurs. The converse is the upper semicomputability argument of [the degree construction](Degrees.md) together with the one-bit entropy bound. Finally the independent set and clique cover of size eight in the phase graph both double in $`H`$, proving the asserted ordinary capacity.
