# Lower oriented general position: every fixed value is NP-complete on connected graphs, counting is #P-complete, and 3/2 is an approximation barrier

## 1. Definitions

All graphs are finite and simple. An orientation D of G assigns a direction to every edge. d(x,y) is the directed distance in D (∞ if y is not reachable from x). A *geodesic* is a shortest directed path.

A set S ⊆ V(D) is in *general position* if no vertex of S lies internally on a geodesic between two other vertices of S. Equivalently, no triple of S has an ordering (x,y,z) with d(x,z) = d(x,y) + d(y,z) < ∞. gp(D) is the largest size of such a set; subsets of general position sets are in general position. Following Chandran, Di Stefano, Erskine, Haritha, Thomas and Tuite (arXiv 2604.15909, Def. 4.1),

  gp→(G) = min { gp(D) : D an orientation of G }.

A vertex is *extreme* in D if its in-degree or out-degree is 0. An extreme vertex is never internal on a directed path, so:

**Lemma 1.1** (cf. Lemma 2.7 of 2604.15909). The set of extreme vertices of D is in general position. In particular gp(D) ≥ number of leaves of G, for every orientation D of G.

**Lemma 1.2.** If D^rev is D with every arc reversed, then gp(D^rev) = gp(D). (Geodesics of D^rev are the reversed geodesics of D.)

**Lemma 1.3.** gp→(G ⊔ H) = gp→(G) + gp→(H). (No geodesic joins different components, so for any orientation the general position sets of the union are exactly the unions of general position sets of the parts.)

## 2. The gadget

Let G be a graph on at least 3 vertices with exactly two leaves a and b. Let u be the unique neighbour of a. For m ≥ 1 let G_m be G with m new vertices ℓ_1,…,ℓ_m each joined only to a. The leaves of G_m are ℓ_1,…,ℓ_m and b, so m+1 leaves; a has degree m+1. G_1 is G with the end a extended by one edge, which has the same Hamilton paths up to the obvious bijection.

Write L' = {ℓ_1,…,ℓ_m}. A *Hamilton path of G* necessarily has endpoints a and b; hp(G) denotes the number of (unordered) Hamilton paths.

**Theorem 2.1.** For every m ≥ 1:
(i) gp→(G_m) ≥ m+1 always;
(ii) gp→(G_m) = m+1 if and only if G has a Hamilton path;
(iii) the number of orientations D of G_m with gp(D) = m+1 is exactly 2(2^m − 1)·hp(G).

### 2.1 Upper bound and the list of optimal orientations

Let P = (a = v_0, v_1, …, v_{n−1} = b) be a Hamilton path of G and let σ : L' → {source, sink} be any assignment with at least one source. Define D = D(P,σ):
- path arcs v_i → v_{i+1};
- every other edge v_i v_j of G (j > i+1) oriented v_j → v_i (backwards);
- ℓ → a if σ(ℓ) = source, a → ℓ if σ(ℓ) = sink.

Every arc inside G raises the index by at most 1, and leaves are not internal on paths, so d(v_i, v_j) = j − i for i ≤ j, and for a source leaf ℓ, d(ℓ, v_j) = j + 1. No vertex of G reaches a (the only arcs into a come from source leaves, since a → v_1 and a's other G-edges do not exist). Hence no vertex of G reaches a sink leaf.

**Claim.** gp(D(P,σ)) = m+1.

Let S be in general position, S_G = S ∩ V(G).
- |S_G| ≤ 2: three vertices v_i, v_j, v_k (i<j<k) have v_j on the geodesic v_i…v_k of length k − i.
- If S contains a source leaf ℓ, then |S_G| ≤ 1: for v_i, v_j ∈ S_G with i < j, the walk ℓ, a, v_1, …, v_j is a path of length j+1 = d(ℓ,v_j) through v_i (if i = 0, v_i = a is internal as well).
- If S contains no source leaf, then |S| ≤ |sinks of σ| + |S_G| ≤ (m−1) + 2.
- If S contains a source leaf, then |S| ≤ m + 1.
Hence gp ≤ m+1; Lemma 1.1 gives equality. ∎

Reversing gives D(P,σ)^rev with gp = m+1 as well (Lemma 1.2). These 2(2^m−1)·hp(G) orientations are pairwise distinct: in D(P,σ), b is a sink and in its reversal b is a source; within one family, P is recovered as the unique Hamilton path oriented as a directed path from a, being the path ordered by d(a,·) (distinct values 0,…,n−1), and σ is read off the leaf arcs.

### 2.2 Lower bound: an optimal orientation forces a Hamilton path

Let D be an orientation of G_m with gp(D) = m+1. By Lemma 1.2 we may assume b is a sink (b is a leaf, hence extreme). Let L be the set of all m+1 leaves, L_s ⊆ L' the source leaves and T = L' \ L_s the sink leaves among L'.

**Step 1 (covering).** Let v ∈ V(G) \ {a, b}. L ∪ {v} has m+2 elements so is not in general position; triples inside L are fine (Lemma 1.1), and leaves are never internal, so v is internal on a geodesic from a source leaf to a sink leaf. A geodesic between two leaves of L' has length 2 and its only internal vertex is a (their unique common neighbour; there is no arc between them). Since v ≠ a, the geodesic runs from some ℓ ∈ L_s to b. It has the form ℓ, a, u, …, b with all vertices after ℓ in G (leaves are not internal). Consequences:
(a) L_s ≠ ∅ (V(G) \ {a,b} ≠ ∅ since |V(G)| ≥ 3);
(b) the edge au is oriented a → u;
(c) every vertex of G lies on a shortest a → b path; with f(v) = d(a,v) and D_0 = d(a,b) we have f(v) + d(v,b) = D_0, all finite.

From (b), the in-neighbours of a are exactly the source leaves. So **no vertex of G \ {a} reaches a**, hence none reaches a sink leaf in T.

Also f(v) = D_0 forces d(v,b) = 0, i.e. v = b; and f(v) = 0 forces v = a.

**Step 2 (levels are distinct).** Suppose x ≠ y in V(G) with f(x) = f(y). Then x, y ∉ {a, b}. Put S = L_s ∪ T ∪ {x, y} = L' ∪ {x,y}, of size m+2. We check every triple; a leaf is never the middle vertex.
- Three leaves: fine.
- Two leaves and x (or y): x would be internal on a geodesic between leaves of L'; the only such internal vertex is a ≠ x.
- A source leaf ℓ with x, y: d(ℓ, w) = 1 + f(w) for w ∈ V(G) (every path from ℓ starts ℓ → a). If x were internal on a geodesic ℓ … y then f(y) = f(x) + d(x,y) > f(x), contradiction; symmetrically for y. A geodesic from x or y to ℓ does not exist (ℓ is a source).
- A sink leaf t ∈ T with x, y: t is not reachable from x or y, and t reaches nothing.
So S is in general position and gp(D) ≥ m+2, a contradiction. Hence f is injective on V(G).

**Step 3 (the Hamilton path).** Take a shortest a → b path Q in D; it lies in G and its vertices have f-values exactly 0, 1, …, D_0. Every vertex of G has f-value in [0, D_0] (Step 1(c)) and f is injective, so |V(G)| ≤ D_0 + 1 = |V(Q)|. Thus Q is a Hamilton path of G. This proves (ii).

**Step 4 (the orientation is one of the list).** Write Q = (v_0,…,v_{n−1}), f(v_i) = i. Path arcs point forward. A chord v_i v_j (j > i+1) oriented v_i → v_j would give f(v_j) ≤ i+1 < j; so every chord points backward. The leaf arcs are a σ with L_s ≠ ∅. Hence D = D(Q,σ). Undoing the normalisation of Step 1 gives exactly the 2(2^m−1)·hp(G) orientations of §2.1. This proves (iii). ∎

## 3. Complexity consequences

**Source problem.** Hamiltonian Path is NP-complete on planar bipartite graphs with exactly two vertices of degree 1 and all others of degree 3 (A. Munaro, *The VC-dimension of graphs with respect to k-connected subgraphs*, Theorem 23). This is the source problem used for the k = 2 case in the solved-conjectures entry lower-oriented-general-position-np-hardness.

**Theorem 3.1 (every fixed value).** For every fixed integer k ≥ 2, each of the problems
 (A) given G, is gp→(G) ≤ k?   (B) given G, is gp→(G) = k?
is NP-complete, even restricted to connected planar bipartite graphs with exactly k leaves, one vertex of degree k and all other vertices of degree 3.

*Proof.* Membership: guess D; gp(D) ≤ k iff no (k+1)-subset is in general position, checked over the O(n^{k+1}) subsets after computing all distances by BFS. For (B) also check one k-subset in general position. Hardness: given G from Munaro's class, output G_{k−1}. Adding pendant vertices keeps the graph connected, planar and bipartite; a gets degree k. By Theorem 2.1, gp→(G_{k−1}) ≥ k always and = k iff G is traceable, so (A) and (B) both have answer "yes" exactly when G has a Hamilton path. ∎

The case k = 2 is the collection entry (Conjecture 5.3 of 2604.15909); for k ≥ 3 the connected statement is new here. (For disconnected inputs, k ≥ 3 also follows from k = 2 and Lemma 1.3 by adding k − 2 isolated vertices; Theorem 3.1 removes the isolated vertices.)

**Corollary 3.2 (approximation barrier).** Unless P = NP, no polynomial-time algorithm approximates gp→ within a factor smaller than 3/2, even on connected planar bipartite subcubic graphs.

*Proof.* On G_1 for G in Munaro's class, gp→ = 2 if G is traceable and ≥ 3 otherwise (Theorem 2.1(i),(ii) with m = 1). An algorithm returning a value in [gp→, ρ·gp→] with ρ < 3/2 returns 2 exactly in the first case. G_1 is subcubic (a has degree 2). ∎

**Theorem 3.3 (counting).** For every fixed k ≥ 2, the function G ↦ #{orientations D of G : gp(D) = k} is #P-complete, already on connected graphs with exactly k leaves.

*Proof.* Membership in #P: the witness is D, checkable in polynomial time as above. Hardness: counting Hamiltonian cycles in undirected graphs is #P-complete (e.g. M. Liśkiewicz, M. Ogihara, S. Toda, Theoret. Comput. Sci. 304 (2003) 129–156, for grid graphs). Given H with n ≥ 3 vertices, pick a vertex v and form H': delete v, add two non-adjacent vertices v', v'' each joined to all of N_H(v), then add a leaf a at v' and a leaf b at v''. A Hamilton path of H' runs a, v', x, …, y, v'', b with x ≠ y (it has n+3 ≥ 6 vertices), and corresponds to the Hamilton cycle v, x, …, y, v of H; each Hamilton cycle of H arises from exactly two such paths (choose which of its two v-neighbours follows v'). So hp(H') = 2·hc(H). By Theorem 2.1(iii) with m = k − 1 applied to H' (which has exactly two leaves and ≥ 3 vertices),
  #{D : gp(D) = k on H'_{k−1}} = 2(2^{k−1} − 1)·2·hc(H),
a polynomial-time computable nonzero multiple of hc(H); since gp(D) ≥ k always on H'_{k−1}, the left side counts the orientations with gp(D) ≤ k as well. ∎

For k = 2 the count on two-leaf graphs is 2·hp(G), the "bijection with ordered Hamilton paths" observed in the collection entry; Theorem 2.1(iii) is its extension to every m.

**Proposition 3.4 (the uniform problem).** The problem "given G and k, is gp→(G) ≤ k?" lies in Σ₂^p: there exists D such that every (k+1)-set fails, each failure witnessed by a polynomial check of its triples. It is NP-hard (Theorem 3.1). Whether it is Σ₂^p-complete is open; note that for a *fixed* orientation the inner problem "gp(D) ≥ k" is NP-complete (Theorem 2.18 of 2604.15909), so the quantifier alternation is genuine at the level of the definition.

## 4. Remarks on scope

- Theorem 2.1 needs only that G has exactly two leaves and at least three vertices; no planarity or degree condition is used.
- Graphs without leaves: the hardness of deciding gp→(G) = 2 for 2-connected graphs (or minimum degree ≥ 2) is not settled by this argument, which uses leaves to manufacture extreme vertices.
