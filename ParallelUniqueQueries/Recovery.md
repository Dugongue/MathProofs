# Promoting collisions and recovering the list

For a fixed input let $W$ be its set of at most $k=n^{O(1)}$ valid witnesses. Pad all encodings uniquely to polynomial length. We give one random choice depending only on length and bounds, then fix it as advice.

## Families of subsets

Start with $\mathcal F_0(W)=\{\{w\}:w\in W\}$. At level $i$ assign each set $R$ the key $(|R|,h_i(R))$. Form $\mathcal F_{i+1}(W)$ from the unions of **distinct** members with equal keys. Keep each union only once. Its size strictly exceeds that of either child. Hash the sorted set encoding, independently at each level.

For large $n$ put $L=\lceil n/\log_2 n\rceil$, $t=\lceil\sqrt{2L}\rceil$. Use $t$ hash functions with range of size $B=2^{\lceil C\log_2 n\rceil}$ and $(L+1)$-wise independence, where $C$ is a sufficiently large constant depending only on polynomial bounds. For instance use polynomials of degree at most $L$ over a binary extension field large enough for the injective encodings and project to the indicated number of bits. [Uniform field arithmetic and interpolation](../OrbitHitTranscripts/Hashing.md) take polynomial time and advice.

Call a pair $(i,R)$ active if $R$ occurs as an endpoint of a collision at level $i<t$. We first show that with high probability the total number of active pairs is less than $L$ on **each** input simultaneously.

## Counting evidence of many collisions

If the bound fails for fixed $W$, process collision edges by increasing level and stop at the first edge bringing the number of distinct endpoints, counted with levels, to at least $L$. The number $s$ is $L$ or $L+1$. Record the following information.

* Number the $s$ vertices and record their levels. At level zero specify an index in the fixed sorted $W$. At a higher level specify two numbered vertices of the preceding level whose union produced this vertex. Such vertices occur in the record since all earlier edges were processed.
* At every level record a spanning forest of the processed collision graph on its active vertices. It has no isolated vertices, so the total number of forest edges is at least $s/2$ and at most $s$.

There are at most $(k+s+t+2)^{O(s)}$ records. Before inspecting any hash values a record determines all its sets. Discard invalid descriptions including repeated vertices within a level and any forest failing the stated structural conditions. It suffices to charge just the equalities on the forest, ignoring any further requirements from the generating pairs.

Within a level the hash evaluations on these distinct inputs are independent because there are at most $L+1$ vertices. Each forest edge costs one equality, as is seen by exposing roots then children. The probability for a fixed record is at most $B^{-s/2}$. A union bound over records, the two possible $s$ and $2^n$ inputs is at most $2^{-n}$ for sufficiently large $C$, since $L\log_2 n\ge n$. This also works for any family of at most $2^n$ fixed sets $W$, regardless of how they are defined.

## Why the top level is empty

Assume the bound on active pairs. If a set at level $t$ exists, choose a generating pair recursively for it and for every required lower set, sharing repeated nodes. At each level $i<t$ let $r_i$ count its distinct required sets. All are active. Every node above that layer in this derivation is a union of some of these $r_i$ sets. There is a strictly increasing chain by inclusion from layer $i$ to $t$ with $t-i+1$ nonempty terms.

A chain of nonempty unions of $r_i$ fixed sets has at most $r_i$ terms. Associate to each union the indices of **all** generating sets contained in it. Their union reconstructs the term, so strict inclusion of terms gives strict inclusion of nonempty index sets. Hence

$$
L>\sum_{i<t}r_i\ge\sum_{i<t}(t-i+1)=t(t+3)/2,
$$

a contradiction. Thus $\mathcal F_t(W)$ is empty.

## Recovery using only smart queries

Each family has size at most $k+L^2$, since each positive-level set comes from two active endpoints. For $T\subseteq W$ one has

$$
\mathcal F_i(T)=\{R\in\mathcal F_i(W):R\subseteq T\}.
$$

Induct on levels using the fact that a union is inside $T$ exactly when both children are. Consequently, on a proposed sorted list $T$ of valid witnesses one can generate the families up to any requested level by pairwise unions, with duplicates removed. Reject overflow beyond $k+L^2$ to keep a polynomial clock even for bad advice. There is no overflow on good advice. In particular testing $T\in\mathcal F_i(T)$ needs no guessed derivation.

Descend from $i=t-1$ to zero with the full next family in hand, initially empty. For every $U\in\mathcal F_{i+1}(W)$ generate $\mathcal F_i(U)$ directly. Their union $K_i$ is a known part of $\mathcal F_i(W)$ containing every collision endpoint at this level. Indeed each colliding pair is contained in its promoted union. This step can include additional sets harmlessly.

For each key ask whether some $T$ of that key is a valid, strictly sorted list with $T\in\mathcal F_i(T)$ and $T\notin K_i$. In the same batch for every bit position ask the same test with that bit required to equal one. The sole witness string is the padded list itself. Two distinct feasible lists of one key would both have been removed. Every query is therefore smart. The existence and bit answers recover exactly the missing part of the family. This proves the descending invariant and recovers all singletons in $t$ batches. Finite small lengths can be handled by a fixed finite table.
