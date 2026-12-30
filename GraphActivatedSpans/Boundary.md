# Deciding at the rank boundary

Let $W$ be the span of active columns and $r=\dim W$ as in the [theorem](README.md).

## One more GI comparison at equality

Under $r=k$, the two tests

$$
b\in W,\qquad \dim(W+\langle b\rangle)\ge k+1
$$

are complementary. Each has a positive GI implementation, the latter by inserting one unconditional column into the [rank construction](Construction.md). Thus on this boundary both polarities of every required span bit are available.

For each edge of the further pair of graphs use the given logarithmic-depth circuit and its negation. Push negations down to the leaves, substitute the paired tests and compile each monotone expression into GI. At $r=k$ these are paired graph representations of the two adjacency matrices. Apply [Torán, Definition 3.1 and Lemma 3.2](https://www.uni-ulm.de/fileadmin/website_uni_ulm/iui.inst.190/Mitarbeiter/toran/reductions.pdf#page=7) to obtain a GI comparison $J$. The construction is a total circuit even on encodings outside its promise. Comparisons of different prescribed graph sizes are constant false.

Finally compile

$$
[r\ge k+1]\ \lor\ \big([r\ge k]\land J\big).
$$

Thus no correctness of $J$ is needed away from the boundary. This proves the third assertion. If GI has a uniform UP verifier, then under the exact rank promise either answer to any span question has an unambiguous proof via the appropriate one of the two initial tests. Even a polynomial number of adaptive such questions about this same span can be certified by the unique correct transcript.

## When an exact rank suffices without a GI assumption

Here is a separate unconditional promise result. Suppose the active indices form a flat of the represented matroid, so that

$$
i\text{ is active}\quad\Longleftrightarrow\quad v_i\in W.
$$

Supply the exact rank $k$ and suppose each active index has exactly one positive proof and each inactive index has none. For graph comparisons this last condition holds, for example, with exact source groups supplied, by [coset normalization](../GraphIsomorphismAndOrderBits/Certificates.md).

Guess an increasing list of $k$ independent columns with their positive proofs. Let $U$ be their span. Require the list to be exactly the greedy basis obtained by scanning all columns in index order, taking each column in $U$ that increases the rank. All accepted lists have $U=W$ by the rank promise. Flatness makes every column used by the greedy basis active, so the unique list exists and has unique proofs. This gives the entire active set and a unique computation for either outcome of any deterministic polynomial-time postprocessing. The zero rank case uses the empty list. Without flatness an inactive earlier column in the span can prevent this greedy basis from having proofs.

## A concrete rank for graph automorphisms

For $X$ on vertices $1,\ldots,n$, put $G_i=\operatorname{Aut}(X)_{1,\ldots,i}$, including $G_0=\operatorname{Aut}(X)$. For every $0\le i<n$ and $u<v$ use the column $e_u-e_v$ in a separate coordinate block for $i$. Activate it when $u,v$ are in the same $G_i$ orbit. These are pinned GI tests. The active columns in a block span exactly the vectors with sum zero on each orbit, over every field. This follows by subtracting one fixed coordinate vector per orbit from each of the others. Hence the active set is a flat and its rank is

$$
R(X)=\sum_{i=0}^{n-1}\big(n-\#\text{orbits of }G_i\big).
$$

Supplying **just this one integer** suffices for a unique proof of the full group, without supplied generators for the comparisons. Guess a [canonical subgroup table](../OrbitHitTranscripts/Transcripts.md) for $H\le G_0$ and check the rank formula with $H_i$ in place of $G_i$. Every summand is a lower bound. Equality forces the orbit partitions to coincide in every row because each $H_i$ partition refines the corresponding $G_i$ partition. In particular the orbit sizes of $i+1$ agree at every step. Multiplying gives $|H|=|G_0|$, so the table is full and unique.

This also characterizes the missing uniform information. GI belongs to UP and coUP jointly if and only if there is a polynomial-time verifier with exactly one accepting pair $(s,w)$ of polynomial length on every graph, with $s=R(X)$. For sufficiency use the table check on the disjoint union of two connected rooted encodings and read whether a generator exchanges the roots. For necessity use the unique positive and negative proofs of all the pinned comparisons and recompute the rank. The integer lies between zero and $n^2$, but depends on the graph. The rank construction verifies a lower threshold by a GI reduction. It does not supply this uniquely certified integer.
