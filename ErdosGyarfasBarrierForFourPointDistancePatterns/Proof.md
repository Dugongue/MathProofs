# Proofs

## 0. Setting

Let K be a field with char K ≠ 2, and let Q be a binary quadratic form over K that is **anisotropic**: Q(v) = 0 only for v = 0. The two cases used are K = ℝ with Q(x) = x₁² + x₂², and K = F_q with q ≡ 3 (mod 4), Q(x) = x₁² + x₂². The second form is anisotropic because −1 is a nonsquare in F_q. The *distance* of p ≠ p′ is δ(p, p′) = Q(p − p′) ≠ 0. Over ℝ this is the squared Euclidean distance, which counts the same coincidences. A finite set A ⊂ K² is a **(4,5)-set** if every 4 distinct points of A determine at least 5 distinct values of δ among their 6 pairs.

Let χ be any colouring of the edges of the complete graph K_n. Call it a **(4,5)-colouring** if every 4 vertices see at least 5 colours on their 6 edges. Equivalently: in the multiset of the 6 colours, Σ(class size − 1) ≤ 1, so at most one pair of the 6 edges shares a colour. For a (4,5)-set A, the colouring χ(pp′) = δ(p, p′) of the complete graph on A is a (4,5)-colouring. Its number of colours is D(A), the number of distinct distances.

Circles and bisectors. For u ∈ K² and r ≠ 0, put C(u, r) = {x : Q(x − u) = r}. Over F_q (q ≡ 3 mod 4), |C(u, r)| = q + 1. Identify F_q² with F_{q²}, so that Q becomes the norm. The norm map F_{q²}^* → F_q^* is onto with kernel of order q + 1. For u ≠ w, the bisector B(u, w) = {x : Q(x − u) = Q(x − w)} is the line {x : 2B_Q(x, w − u) = Q(w) − Q(u)}, where B_Q is the polar bilinear form. It is a genuine line because w − u ≠ 0 and Q is non-degenerate.

**Lemma 0.1 (two curves).** Let C₁ ≠ C₂, each a circle C(u, r) with r ≠ 0 or a line. Then |C₁ ∩ C₂| ≤ 2.

*Proof.* Two distinct lines meet in at most one point. For a line x₀ + t·d and a circle C(u, r), the condition Q(x₀ − u + t·d) = r is a polynomial in t with leading coefficient Q(d) ≠ 0, so it has at most 2 roots. Two circles with the same centre and different radii are disjoint. Two circles with different centres u ≠ u′: subtracting their equations gives a linear equation 2B_Q(x, u′ − u) = const with nonzero normal, so the intersection lies on a line and has at most 2 points. ∎

**Lemma 0.2 (a circle has one centre).** If C(u, r) = C(u′, r′) with r, r′ ≠ 0 and |C(u, r)| ≥ 3, then u = u′ and r = r′.

*Proof.* If u ≠ u′, the circle lies in a line by the subtraction above, and then Lemma 0.1 gives at most 2 points. So u = u′, and then r = r′. ∎

**Lemma 0.3 (one bisector, one pair).** If B(u, w) = B(u, w′) for points u, w, w′ with w, w′ ≠ u, then w = w′.

*Proof.* Put d = w − u and d′ = w′ − u. The two lines coincide, so their normals and constants are proportional: d′ = λd, and Q(w′) − Q(u) = λ(Q(w) − Q(u)). Now Q(w) − Q(u) = 2B_Q(u, d) + Q(d) and Q(w′) − Q(u) = 2λB_Q(u, d) + λ²Q(d). Equating gives λ²Q(d) = λQ(d). Since λ ≠ 0 and Q(d) ≠ 0, λ = 1. ∎

**Reflections.** For a line ℓ = {x : B_Q(x, m) = k} with Q(m) ≠ 0, the map σ(x) = x − 2((B_Q(x, m) − k)/Q(m))·m is an isometry of Q. It fixes ℓ pointwise and is an involution. For ℓ = B(a, c) take m = c − a and k = (Q(c) − Q(a))/2. Then B_Q(a, m) − k = −Q(m)/2, so σ(a) = a + m = c.

## 1. Theorem 1: at least 5(n−1)/6 distances

This is the Erdős–Gyárfás argument for #136, applied to the distance colouring.

**Lemma 1.1.** Let χ be a (4,5)-colouring of K_n with n ≥ 4. Every colour class G_α is a vertex-disjoint union of single edges (K₂) and paths with 2 edges (cherries, P₃).

*Proof.* A vertex v with three α-edges va, vb, vc gives a 4-set {v, a, b, c} with three equal colours. An α-path a–b–c–d on 4 vertices gives three equal colours on {a, b, c, d}. An α-triangle abc together with any fourth vertex x gives three equal colours. So G_α has maximum degree ≤ 2 and contains no path with 3 edges and no triangle. A connected graph of maximum degree ≤ 2 is a path or a cycle. Cycles of length ≥ 4 and paths with ≥ 3 edges contain a 3-edge path, so every component is K₁, K₂ or P₃. ∎

**Lemma 1.2 (base lemma).** Let (b; a, c) be a cherry of colour α, so χ(ba) = χ(bc) = α, and put β = χ(ac). Then β ≠ α. In G_β the edge ac is a whole component, and b is an isolated vertex.

*Proof.* β = α would make abc a triangle in G_α. For any x ∉ {a, b, c}, the 4-set {a, b, c, x} already uses its one allowed coincidence, χ(ba) = χ(bc). So χ(xa), χ(xb), χ(xc), β and α are pairwise distinct. Hence the only β-edge at a or at c is ac. Also b has no β-edge: its edges to a and c have colour α ≠ β, and its edges to other x have colour ≠ β. ∎

**Lemma 1.3 (injectivity).** Different cherries have different bases.

*Proof.* Let (b; a, c) and (b′; a, c) be cherries with b ≠ b′. In {a, c, b, b′}, χ(ba) = χ(bc) and χ(b′a) = χ(b′c). These are two coincidences if the two colours differ, and four equal edges if they agree. Either way the colouring is not a (4,5)-colouring. ∎

**Proof of Theorem 1.** For each colour α let c_α, m_α, i_α be the numbers of cherries, single-edge components and isolated vertices of G_α. Then n = 3c_α + 2m_α + i_α, and G_α has 2c_α + m_α edges. Let D be the number of colours, and let C, M, I be the totals over all colours. Then

  Dn = 3C + 2M + I,  2C + M = E := n(n−1)/2.

By Lemmas 1.2 and 1.3, sending a cherry to its base is an injection from cherries into single-edge components, so M ≥ C. Hence C ≤ E − 2C, that is C ≤ E/3, and

  Dn ≥ 3C + 2M = 2(2C + M) − C = 2E − C ≥ 5E/3 = 5n(n−1)/6.

So D ≥ 5(n−1)/6. For a (4,5)-set, D is the number of distinct distances. ∎

*Comparison.* The pinned argument recalled in Tao's Remark 1.9 gives (n−1)/2: every distance occurs at most twice from a fixed point, by the 3-star pattern. Theorem 1 gains the factor 5/3.

## 2. Theorem 2: the colouring barrier

Let f(n) be the least number of colours of a (4,5)-colouring of K_n (Erdős #136). Bennett, Cushman, Dudek and Prałat proved f(n) = (5/6 + o(1))n; erdosproblems.com/136 records this, with the shorter proof by Joos and Mubayi. Now suppose an argument proves D ≥ g(n) for all (4,5)-sets, and uses only the (4,5)-colouring property of the distance colouring. Then the same argument applies to every (4,5)-colouring, so g(n) ≤ f(n) = (5/6 + o(1))n. Theorem 1 is therefore asymptotically the best such bound. Any superlinear bound has to use properties of distances that general (4,5)-colourings lack. ∎

## 3. Proposition 3: geometric axioms

Let A be a (4,5)-set in (K², Q), as in §0.

(i) **Weak Sidon.** Suppose a, b, c, d ∈ A are distinct and a + d = b + c. Then b − a = d − c and c − a = d − b, so δ(a, b) = δ(c, d) and δ(a, c) = δ(b, d). These are two coincidences on four distinct edges: a parallelogram, possibly degenerate and collinear. Contradiction.

(ii) **One point per bisector.** Let p ≠ p′ both lie in A ∩ B(a, c), with a, c ∈ A. Then p, p′ ∉ {a, c}, because δ(a, a) is not defined and Q(c − a) ≠ 0 puts a off B(a, c). The 4-set {a, c, p, p′} has δ(p, a) = δ(p, c) and δ(p′, a) = δ(p′, c): two coincidences, a kite. Contradiction.

(iii) **Distinct pairs, distinct bisectors.** Let {a, c} ≠ {a′, c′} be pairs in A with B(a, c) = B(a′, c′) = ℓ. If the pairs share a point, say a = a′, then Lemma 0.3 gives c = c′, a contradiction. If they are disjoint, the reflection σ in ℓ (§0) swaps a ↔ c and a′ ↔ c′. Hence δ(a, a′) = δ(c, c′) and δ(a, c′) = δ(c, a′): two coincidences, an isosceles trapezoid, possibly degenerate. Contradiction.

(iv) **Distance graphs.** Lemmas 1.1 and 1.2 hold for the distance colouring. Each distance graph is a disjoint union of edges and cherries, and the base ac of a cherry with apex b is an isolated edge of the distance graph of δ(a, c), in which b is isolated.

All four statements use only §0: characteristic ≠ 2 and Q anisotropic. ∎

## 4. Theorem 4: finite fields

Fix q ≡ 3 (mod 4). Distances take values in F_q^*, so D(A) ≤ q − 1 for every A ⊂ F_q².

**Upper bound.** If A is a (4,5)-set with n = |A| ≥ 4, Theorem 1 (which holds in this setting) gives 5(n−1)/6 ≤ D(A) ≤ q − 1. So n ≤ 6(q−1)/5 + 1.

**Counting bad 4-sets.** Call a 4-set of distinct points *bad* if it determines at most 4 distances. A 4-set is bad exactly when two distinct *equations* E₁ ≠ E₂ hold among its 6 edges. Here an equation is an unordered pair of distinct edges with equal δ. Either one value class has ≥ 3 edges, giving E₁ = {e₁, e₂} and E₂ = {e₁, e₃}, or two classes have ≥ 2 edges. Label the vertices 1, 2, 3, 4. There are 15 possible equations and at most 105 unordered pairs {E₁, E₂}.

**Lemma 4.1.** For a fixed pair {E₁, E₂}, the number of ordered 4-tuples (p₁, …, p₄) of distinct points of F_q² satisfying both equations is at most 4q⁶.

*Proof.* Let V(E) be the set of labels touched by the two edges of E, so |V(E)| ∈ {3, 4}. Since both V(E₁) and V(E₂) have at least 3 of the 4 labels, they share some label x. Fix the other three points: at most q⁶ ordered choices. For i = 1, 2, the equation E_i confines p_x to a curve C_i that depends only on the fixed points:
- If x lies on exactly one edge xu of E_i, and the other edge is e (not containing x), then p_x ∈ C(p_u, δ(e)), a circle of nonzero radius.
- If x lies on both edges, E_i = {xu, xw}, then p_x ∈ B(p_u, p_w), a line.

If C₁ ≠ C₂, Lemma 0.1 leaves at most 2 choices of p_x: at most 2q⁶ tuples in total.

Now suppose C₁ = C₂. Two lines B(p_u, p_w) = B(p_u′, p_w′) come from two distinct 2-subsets of the 3 fixed labels. Those subsets share a label, so Lemma 0.3 makes them equal, which is impossible. A line is never a circle (Lemma 0.1). So both C_i are circles. By Lemma 0.2 they have the same centre p_u and the same radius: E₁ = {xu, e₁} and E₂ = {xu, e₂} with e₁ ≠ e₂ and δ(e₁) = δ(e₂). Here e₁, e₂ are distinct edges among the three fixed labels, so they share a vertex v: δ(p_v, p_w) = δ(p_v, p_w′). The ordered fixed triples satisfying this number at most q⁴(q+1): choose p_v and p_w freely, then put p_w′ on a circle. Then p_x lies on a circle, giving q + 1 choices. That is at most q⁴(q+1)² ≤ 2q⁶ tuples, since q ≥ 3. ∎

So the number of bad unordered 4-sets is B(q) ≤ 105 · 4q⁶ / 24 < 18q⁶.

**Lower bound by deletion.** Choose S ⊂ F_q² by keeping each point independently with probability ρ. Then E|S| = ρq², and the expected number of bad 4-sets inside S is at most 18q⁶ρ⁴. Delete one point from each bad 4-set inside S. The resulting S′ is a (4,5)-set, because each of its 4-subsets is a 4-subset of S that is not bad. Its expected size is at least ρq² − 18q⁶ρ⁴. Take ρ = 36^{−1/3}q^{−4/3} ≤ 1. Then 18q⁶ρ⁴ = 18q⁶ρ·ρ³ = ρq²/2, so E|S′| ≥ ρq²/2 = ½·36^{−1/3}·q^{2/3} > 0.15·q^{2/3}. Some outcome has |S′| > 0.15·q^{2/3}. ∎

**Distances.** Such an S′ with n = |S′| ≥ 0.15·q^{2/3} has D(S′) ≤ q − 1 < (n/0.15)^{3/2} < 18·n^{3/2}.

## 5. Corollary 5 and Remark 6

*Cor 5.* Suppose a proof establishes D(A) ≥ g(n) for all (4,5)-sets, and every step of it holds in (F_q², Q) for q ≡ 3 mod 4. Apply it to the sets of Theorem 4: for each such q, and every n ≤ 0.15·q^{2/3}, some n-point subset of the set of Theorem 4 is a (4,5)-set (subsets inherit the property), so g(n) ≤ q − 1. Given large n, put x = (n/0.15)^{3/2} and take a prime q ≡ 3 (mod 4) in [x, 2x], which exists for large x (primes in arithmetic progressions, Bertrand-type form due to Breusch). Then g(n) ≤ 2x < 35·n^{3/2}. If moreover F(q) ≥ cq for infinitely many q, the same reasoning gives g(n) ≤ C·n along a sequence n → ∞. ∎

The steps that do transfer include all of §§1 and 3, and every argument built from Lemmas 0.1–0.3. The steps that do not transfer are those using order or topology over ℝ: polynomial partitioning with cell decompositions, Szemerédi–Trotter, and the Guth–Katz ruled-surface bound.


*Rem 6.* A weak Sidon set A ⊂ {0, …, N−1}² has all sums a + b over pairs a ≠ b distinct. If a + b = c + d with {a, b} ≠ {c, d}, either all four points are distinct, which Prop 3(i) forbids, or a = c, which forces b = d. So C(n, 2) ≤ (2N − 1)², and n ≤ 2√2·N + 1. The grid route bounds D(A) by the number of distances of the whole grid, which is ≍ N²/√log N (integers up to 2N² that are sums of two squares). With n = O(N) that bound is always ≥ c·n²/√log n. So the grid route cannot certify a power saving, and Tao's bound is the best it can give, up to the constant. Whether some (4,5)-set in ℝ² has D ≤ n^{2−δ} is, as far as we found, open.
