# One host per size

A graph used as an ambient host may carry weights or lists in a problem even when its own language has no labels. We specify that distinction in each result.

**Host lemma.** Any finite bipartite graph $`R`$ without isolated vertices embeds as an induced graph into a vertex-transitive triangle-free graph of diameter two, chromatic number four and 3-extension on an elementary abelian group of order $`O((1+|R|)^8)`$, where $`|R|`$ counts vertices. Indeed apply the two-space label and matrix formula in [Theorem 1](Cayley.md) directly to $`R`$, raising the minimum dimensions to three. Use index $`\delta(b_i)`$ for each vertex. Put the left vertices on one side with bit zero, the right vertices on the other with bit one. Cross adjacency says exactly that the label sum is in $`D`$, and within a part there are no mates. The support lemma requires only the line bounds. We do not use the decoding of $`U,V,W`$ here.

### Theorem 14. Weighted universality of one transitive host

For each $`s\ge2`$ there is a fixed such host $`Z_s`$ of order $`O(s^{16})`$ whose multivariate independence polynomial projects to that of **every** graph on at most $`s`$ vertices, over every commutative ring. The allowed constants are $`0,1,-1`$. Consequently the same host handles every weighted CNF whose initial graph in [Theorem 11](Polynomials.md) has at most $`s`$ vertices.

**Proof.** Replace all edges of the complete graph on $`s`$ points by internally disjoint paths of length four. Add a disjoint edge. This bipartite graph has order $`O(s^2)`$. Use the host lemma and set activities off this induced copy to zero. For a desired graph retain its original vertices with their weights and give weight $`-1`$ to all three interiors on each desired edge. Set all remaining activities to zero, except for the disjoint edge. The path identity in Theorem 11 produces a sign per retained edge. If the number is odd give both vertices of the disjoint edge weight $`-1`$, contributing $`1-1-1=-1`$. Otherwise give both weight zero. This proves the identities. $`\square`$

### Theorem 15. Simultaneous homomorphism profiles on a fixed host

For each $`n\ge1`$ one host $`Y_n`$ of order $`O(n^{16})`$ suffices for all simple targets $`X`$ of order $`n`$. Every simple pattern $`P`$ has a bipartite pattern $`P^*`$ of order $`3|V(P)|+|E(P)|`$ with four list colors such that
```math
\operatorname{hom}(P,X)=\operatorname{listHom}(P^*,Y_n).
```
Only **one** of the four allowed lists depends on $`X`$, identically for all patterns. The correspondence also preserves and reflects injectivity. Thus for any collection of patterns the ordinary density profile equals the list profile normalized entrywise by $`n^{|V(P)|}`$. This includes simultaneous logarithmic limits wherever defined.

**Proof.** Use the host lemma on the bipartite graph having $`A_i,B_i`$ on one side and $`I_i,E_{ij}`$ on the other, for $`1\le i,j\le n`$. Join $`I_i`$ just to $`A_i,B_i`$, and $`E_{ij}`$ just to $`A_i,B_j`$. The lists are all vertices of each of the four indicated kinds in the copy, restricting the last kind to ordered edges of $`X`$.

For each pattern vertex create an $`A,I,B`$ path in that order. Orient each pattern edge arbitrarily and insert an $`E`$ vertex between the source's $`A`$ and target's $`B`$. Its list enforces the required edge, while each $`I`$ enforces equality. Every homomorphism has one and only one extension. Distinct vertex images force distinct images of the $`I`$ vertices and distinct ordered pairs for distinct edges by simplicity. This gives the injective assertion as well. Division by the original normalization gives exact equality before passage to limits. $`\square`$

**Weighted consequence.** The same construction with weights on individual list entries represents every finite sum of products of unary and binary factors on a common finite domain. Keep all $`E_{ij}`$ available and give the occurrence for a factor $`f`$ weight $`f(i,j)`$ there. Use one occurrence per factor, including repetitions or loops, and place unary weights on the $`A`$ copies. The unique extension proof works over any commutative semiring. In particular with addition replaced by minimum and multiplication by ordinary addition, the path with factors $`a(i,k),b(k,j)`$ and fixed endpoint indices returns exactly the $`(i,j)`$ entry of the distance product. This identity gives no improved running time.

The profile normalization and the list requirement matter in comparing [Noel's tropical homomorphism densities](https://hexagonmath.org/2612.01868v1). The independence sum in Theorem 14 concerns signed activities, a different operation from the maximum in [Werby's study of claw-free graphs](https://hexagonmath.org/2612.01854v2). For the distance-product motivation see [Alman and Vassilevska Williams](https://arxiv.org/abs/2610.06783).

### Theorem 16. Exact query and span transfer

On the indexed family $`L(X)`$ every Boolean property of $`X`$ has exactly its original deterministic and bounded-error randomized adjacency query complexity. It has exactly its original multilinear degree over any field, minimizing degree among polynomials correct on the promise, and its original minimum number of rows in a literal span program with free rows allowed. In particular a single five-name graph sentence needs $`\binom n2`$ deterministic queries on the indexed family of order $`580n`$ and $`\Omega(n^2)`$ randomized queries even when labels may be permuted.

**Proof.** Every output adjacency is a constant, one input coordinate or its complement, and each input coordinate occurs literally as an output adjacency by the root bits. Replace probes in either direction, reversing answers when required. This preserves randomization. The same substitutions preserve polynomial degree after multilinearization. In a span program acceptance means that a target vector belongs to the span of the free rows and the rows whose literal labels hold. Substitute the same literals, dropping false rows and making true ones free. This preserves size in both directions. This argument allows both signs of literals.

Use the sentence asserting completeness of the decoded graph. On a complete input every pair must be tested since any untested pair may be absent. For error at most $`1/3`$, coupling the random coins on the complete input and each one-edge deletion forces probability at least $`1/3`$ of probing that bit on the complete input. Sum over bits. Allowing all relabelings includes the original hard instances. The sentence still makes sense on these graphs by the parameter-free decoding. At width four every sentence is constant. $`\square`$

The deterministic transfer also carries over any sharper bounds for a given property in the indexed model, such as those studied by [Ganz for homomorphism-increasing properties](https://hexagonmath.org/2612.05897v1). No general evasiveness result is needed for the example.
