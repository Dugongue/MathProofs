# Recognizing representatives without guessing an arbitrary transporter

**Status.** AI-assisted informal mathematical proofs. The equivalences below remove a witness-multiplicity issue for GI. They do not construct a representative selector for all graphs.

## Theorem 1

On labeled simple graphs the following conditions are equivalent.

1. A language in UP meets every graph isomorphism class in exactly one labeled graph.
2. There is a total unambiguous polynomial-time graph canonization function. It returns a labeled copy, constant on isomorphism classes.
3. There is such a function also returning a particular map to that copy and generators of the full source automorphism group in a fixed encoding.
4. A UP language meets each class in a positive polynomially bounded number of labeled copies, with this number computable in deterministic polynomial time given a graph and generators for its exact automorphism group.

A total unambiguous function here has one accepting computation on every input, including uniqueness of the work certificate. Every condition implies
$$
                   \mathrm{GI}\in\mathsf{UP}\cap\mathsf{coUP}.
$$
In particular, a **deterministic polynomial recognition test** accepting one representative per class would suffice, even without a test picking one transporter. A single direct guess of the transporter would have the wrong multiplicity.

### Comparisons with the groups supplied

Assume condition 4. Let $X$ be a graph with its full group $H$ given by generators. Compute the prescribed count. Guess exactly that many different recognized copies in increasing encoding order, each with its unique membership certificate and a map $\pi$ from $X$. For each such map require
$$
 \pi(i)=\min\{\pi(j):j\in H_{1,\ldots,i-1}i\}
$$
at every position. This is precisely the greedy test for the least member of $\pi H$, the coset of maps to this copy. Point orbits and stabilizer generators are polynomial by [Furst, Hopcroft and Luks](https://hdl.handle.net/1813/6282). Because the count is exact, one entire list survives. Its first graph is a canonical form. This works with arbitrary generators. Fix the encoding of each guess, including any padding.

Comparing the two first graphs now gives a unique answer certificate in either direction on the supplied-group promise. Knowledge of the count is important. An arbitrary nonempty sublist would not suffice.

### Removing the group input

We spell out the [two-pin argument](../GraphIsomorphismAndOrderBits/Certificates.md) because the order of the steps prevents circularity. Compute $G_i$, the group fixing the first $i$ vertices, from $G_n=1$ downwards. Given $G_i$, decide whether $i$ can go to $y>i$ while fixing the earlier vertices. Try $z>i$ for the preimage of $i$. On the two copies mark earlier vertices individually and add the ordered pins
$$
                         (i,z),\quad (y,i).
$$
Both graphs now pin $i$. Their full groups are the stabilizers of $z$ and $y$ in $G_i$. Give every vertex a positive integer color, including the unmarked class. Convert colors to ordinary graphs by attaching paths of lengths $1,2,3+j$ to every vertex of positive color $j$. Old vertices have degree at least three and each color-preserving map extends uniquely. Generators on the converted graphs therefore follow immediately.

All comparison queries have known groups. For a successful comparison recover a map by successive matched pins with the first feasible image, updating both groups by point stabilizers. Together with $G_i$, one map per attainable image generates $G_{i-1}$. Use the identity for $i$ itself. There are polynomially many queries. Run every comparison by the preceding list procedure, accepting just its unique completed computation whatever its answer. A first incorrect transcript step would be on a promised input and cannot survive.

Finally use the computed group to obtain the first recognized copy and its least transporter for the original graph. Encode the full group by the least element realizing each attainable image at each stabilizer row, in fixed order. This proves 4 implies 3. Forgetting outputs gives 2, and testing whether the output equals the input gives 1. Condition 1 implies 4 with count one. The empty graph is immediate. Two independent unique canonical computations give unique certificates for equality and inequality.

### Scope

An invariant output need not be accompanied by an equivariant choice of one permutation. The least map above depends on the input ordering. A single permutation changing equivariantly by right multiplication under every relabeling would contradict the presence of any nonidentity stabilizer. The full coset does transform equivariantly.

The proof uses recognizable representatives on **all** the required encodings, in particular on the graphs produced after pins. It establishes no converse from GI decision in UP and coUP to canonization. The analogous statement for an arbitrary target action needs a transporter normalization argument. The [algebra and tensor transfer](Seeds.md) provides one on specific graph images. A [separate reduction](Bases.md) uses orbits of rigidifying tuples.
