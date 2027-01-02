# Graph isomorphism with the same Smith data on every cut

We give a linear-site reduction retaining **every graph isomorphism as a distinct site permutation**, with no extra site permutations. It also survives a common symmetric amplification, centered modular reduction, all equal powers and arbitrary returned tensors. The input description is a list of triples and explicit parameters. The associated arrays can have exponentially many entries.

Compare the earlier [four-group design construction](../GHZ-Tensor-Rigidity/Designs.md), which also fixes several notions of tensor rank. Here we retain the exact set of site permutations and use the [shared-label cancellation and measurement results](../SharedLabelsAndArithmetic/README.md).

## 1. A rigid choice of coordinates for each pair

For a simple graph $G$ on $n\ge4$ vertices, add three symbols $b,c,d$. Replace each symbol, including each graph vertex, by two sites indexed by a bit. There are $k=2(n+3)$ sites. Use the following base triples, with $i,j,l$ distinct graph vertices.

| Unordered triple | Required parity |
|---|---|
| $\{i,j,l\}$ | zero |
| $\{i,j,b\}$ | adjacency bit of $i,j$ |
| $\{i,j,c\}$ | zero |
| $\{i,b,c\}$ | zero |
| $\{i,c,d\}$ | zero |

Over each base triple use the four site triples whose bits sum to the required parity modulo two. Call this simple hypergraph $R(G)$ and put one shared bit on every triple to obtain $H(G)$. Edge registers are separate. All vertex counts, triples and bit values are combinatorial, independent of any tensor field.

**Lemma.** Site bijections $R(G)\to R(G')$ preserving triples in both directions are exactly the graph isomorphisms extended by fixing the three extra symbols and retaining every bit.

Put $N=\binom n2$. The site degrees for an ordinary vertex and for $b,c,d$ respectively are twice

$$
 N+n+1,\qquad N+n,\qquad N+2n,\qquad n.
$$

They are distinct for $n\ge4$. Two distinct ordinary sites have codegree zero exactly if they came from the same vertex. Indeed every two ordinary vertices occur together in a base triple, and any pair of bits extends in exactly one way per base triple. Thus every site bijection induces a permutation of the ordinary vertices and possible flips inside the recovered pairs. Let the flip bits be $f_i,f_b,f_c,f_d$. All ordinary triples give $f_i+f_j+f_l=0$. Comparing triples forces all $f_i$ equal, hence zero. The triples with two ordinary vertices and $c$ force $f_c=0$. Those with one ordinary vertex force $f_b=f_d=0$. The remaining equations say exactly that adjacency is preserved. The reverse direction follows from the definition.

In particular the site automorphism group is the original graph group. The count here concerns permutations of sites, with no counting of local changes of basis.

## 2. Integral data and a common amplification

Here and below a cut is a nonempty proper subset against its complement, and logarithms are to base two.

At fixed $n$ the full labelled cut profile of $H(G)$ is independent of $G$. A split triple contributes two crossing pairs, and an unsplit triple contributes none. Thus its total log cut rank is half the sum of pair codegrees across the cut, independent of the parities. Moreover every cut matrix is integrally equivalent to an identity block of that rank with zero padding. Each crossing shared bit contributes a rank-two coordinate matching between the two sides, and a noncrossing bit contributes a primitive column or row. Use unimodular changes on each and tensor them together. The shapes are fixed by the site degrees.

Here is a polynomial-description choice allowing reduction modulo a power of two while $n$ grows. Let $M$ be the number of site triples, $h=(M+k+2)^2$, $a=h^2$ and $v_j=2^{hj}$ for $0\le j<h$. Set

$$
 D=v^{\otimes k},\qquad
 X_G=H(G)\boxtimes D,\qquad Y_G=R_a X_G ,
$$

where $R_a$ denotes least absolute residues modulo $2^a$. Both $D$ and $R_aD$ are symmetric under all site permutations. Reduction retains precisely the coordinates with index sum less than $h$, and $Y_G=H(G)\boxtimes R_aD$ since $H(G)$ has entries zero and one. The parameters and the vector have polynomial total bit length.

In fact $0<\|Y_G\|_F<2^{a-1}$. The squared norm is at most $2^M h^k 2^{2a-2h}$. For $u=M+k+2$ use $2\log_2 u\le u$ for $u\ge4$. Then $M+k\log_2 h\le M+ku<2u^2-2$. Each cut of $R_aD$ has rank exactly $h$. Up to nonzero diagonal scaling the entries are the indicator of index sum below $h$. There are at most $h$ nonzero row types by row sum of indices, and fixing all but one index on each side to zero gives an invertible antitriangular matrix. Hence **every cut rank increases by the factor $h$** from $X_G$ to $Y_G$.

On either side of this amplification the integral flattenings are equivalent to a fixed number of copies of the corresponding common factor's flattening, plus zero padding. Every labelled cut therefore has graph-independent Smith factors at each stage. This gives identical [aggregate adelic measurements](../SharedLabelsAndArithmetic/Smith.md) and identical [Gaussian integrals of the log cut ranks](../SharedLabelsAndArithmetic/Prices.md) within each stage. No formula for general spectral prices of $Y_G$ is required.

## 3. An exact comparison language

Use any one of $T_G=H(G),X_G,Y_G$, consistently on both sides. Work over the complex numbers. A permutation first relabels the sites of the source. After this relabelling take a common positive grouped power $m$ and adjoin any common nonzero finite tensor $C$ in the target site order. Allow arbitrary local GL degeneration, mixing auxiliary registers with system registers. Local dimensions must agree.

**Theorem.** The admissible permutations are exactly the extensions in the lemma, for every $m$ and $C$. Thus the answer is the same whether $m,C$ are fixed, existentially quantified or universally quantified.

The dimensions enforce the degree types, because each local dimension before taking powers is $2^{\deg}$ times a common factor. For a permutation $\pi$ with matching formats, absorb the symmetric factor to power $m$ into $C$. Apply [cancellation at a shared-label target](../SharedLabelsAndArithmetic/Catalysts.md) to the underlying comparison of $(\pi H(G))^{\boxtimes m}$ and $H(G')^{\boxtimes m}$. Both are balanced, so degeneration forces local unitary equivalence by uniqueness of the minimum of the moment norm. For any triple of sites the dimension of the intersection of the three spaces of single-site actions is $2^m$ when the triple is an edge and one otherwise. Indeed this intersection factors over the labels, and a single triple contributes the diagonal span on its own three sites and just the tensor line when a tested site is absent. Thus $\pi$ preserves all triples. Conversely any hypergraph isomorphism reindexes the local edge registers, giving exact isomorphism at every stage. Now use the lemma.

Consequently the comparison in this list representation is GI-complete, even within one integral cut profile at each size. To make the domain total one may require the displayed named layout, check the four extensions over each base triple and the forced parities, and read off the graph. The comparison itself allows all permutations. Small inputs and unequal sizes are decided directly, with fixed positive and negative examples for reductions. Alternatively for general triple lists the hypergraph test reduces to isomorphism of the two-colored incidence graphs. The main reduction is bijective on site witnesses for $n\ge4$.

The [restricted counting placements](Targets.md) apply as well. In particular the prime-exponent Mersenne verifier can use the graph subgroup score $\lfloor\log_2|\operatorname{Aut}(G)|\rfloor$, now also the score of the site group surviving all amplifications. This does not say that the order of that group must be Mersenne.
