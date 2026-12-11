# Proofs: empty hexagons in point sets with collinear triples

Status: informal, not independently audited.

## 0. Conventions

All sets are finite subsets of ℝ². A set X is in *strictly convex position* if no point of X lies in the convex hull of the others. A *k-hole* of P is a k-subset X ⊆ P in strictly convex position with conv(X) ∩ P = X (closed emptiness; this is the definition of Abel et al., arXiv 0904.0262, §1.1, and Barát et al., arXiv 1207.3633, §1). A *collinear triple* of P is an unordered triple of distinct collinear points of P. An *ordinary line* of P is a line containing exactly two points of P.

Two elementary facts are used repeatedly.

**Fact 0.1 (holes pass to supersets through convex windows).** Let K be a convex set and Q = P ∩ K. Every k-hole X of Q is a k-hole of P.
*Proof.* conv(X) ⊆ K, so conv(X) ∩ P = conv(X) ∩ Q = X. ∎

**Fact 0.2 (deleting an extreme point keeps hole-freeness).** If p is an extreme point of conv(P) and X is a k-hole of P ∖ {p}, then X is a k-hole of P.
*Proof.* An extreme point of conv(P) is not in the convex hull of other points of P, so p ∉ conv(X). ∎

## 1. Holes on conics and cubics

Let F ∈ ℝ[x, y] be absolutely irreducible of degree d ∈ {2, 3} and let Γ = {F = 0} ⊂ ℝ² be its real zero set.

### 1.1 Lines meet Γ in few points, with multiplicity

**Lemma 1.1.** Let ℓ = {p + tv} be a line. Then g(t) = F(p + tv) is a polynomial of degree ≤ d that is not identically zero. Consequently ℓ ∩ Γ has at most d points, and the sum over them of the multiplicities of the roots of g is at most d. If t₀ is a simple root, then ∇F(p + t₀v) · v ≠ 0, so p + t₀v is a nonsingular point of Γ at which ℓ is transverse to Γ.
*Proof.* If g ≡ 0 then F vanishes on ℓ, so the linear form defining ℓ divides F, contradicting irreducibility with d ≥ 2. The rest is g′(t₀) = ∇F · v. ∎

### 1.2 Decomposition into convex graph arcs

Put H = F_xx F_y² − 2 F_xy F_x F_y + F_yy F_x². On an arc where F_y ≠ 0, Γ is locally a graph y = f(x) with f′ = −F_x/F_y and f″ = −H/F_y³.

F does not divide F_x or F_y (they have lower degree and are not identically zero: F_y ≡ 0 would make F a polynomial in x alone, which is not absolutely irreducible of degree ≥ 2; similarly F_x). F does not divide H: otherwise every smooth point of the complex curve F = 0 would be a flex, and a plane curve in characteristic 0 all of whose smooth points are flexes is a line (classical). By Bézout's theorem,

Σ := Γ ∩ {F_x F_y H = 0}

has at most d(deg F_x + deg F_y + deg H) ≤ 3(2 + 2 + 5) = 27 points (deg H ≤ 3d − 4). Σ contains every singular real point of Γ.

**Lemma 1.2 (arcs).** Every connected component γ of Γ ∖ Σ is the graph of a real-analytic function f on an open interval I_γ, with f′ and f″ of constant nonzero sign on I_γ. There are at most 93 such components.
*Proof.* Γ ∖ Σ is a smooth embedded 1-manifold (at each of its points F_y ≠ 0, so it is locally a graph, and the subspace topology is the manifold topology). A component γ is homeomorphic to a circle or to an open interval. Along γ the tangent is never vertical, so x is strictly monotone along γ; a circle would have a point of maximal x, where the tangent is vertical, so γ is an open arc and the graph of a function f on an open interval I_γ. On I_γ, f′ = −F_x/F_y and f″ = −H/F_y³ never vanish, so by continuity they have constant sign.

Counting. Let a(x) be the leading coefficient of F as a polynomial in y (F has positive degree in y because F_y ≢ 0); a has at most 3 real roots. Let E be the set of x-coordinates of points of Σ together with the real roots of a; |E| ≤ 30. Let α be a finite endpoint of I_γ. Since f is monotone, f(x) has a limit in [−∞, ∞] as x → α inside I_γ. If the limit is finite, the limit point lies in Γ (closed) and has x-coordinate α ∉ I_γ, so it is not in γ; it is not in another component either, because components of Γ ∖ Σ are open in Γ ∖ Σ and points of γ accumulate at it; hence it lies in Σ, so α ∈ E. If the limit is infinite, then a(α) = 0 (if a(α) ≠ 0, the roots in y of F(x, ·) stay bounded for x near α), so α ∈ E. Hence the endpoints of every I_γ lie in E ∪ {±∞}. The at most 30 points of E cut ℝ into at most 31 open elementary intervals, and each I_γ contains at least one of them. For a point c of an elementary interval, the vertical line x = c meets Γ in at most 3 points (Lemma 1.1), and distinct components over c give distinct points; so each elementary interval lies in at most 3 of the intervals I_γ. Hence there are at most 3 · 31 = 93 components. ∎

On each arc γ, f is strictly convex or strictly concave, so every finite subset of γ is in strictly convex position.

### 1.3 Caps

Fix an arc γ, the graph of f on I_γ, say f strictly convex (the concave case is symmetric). Let p₁, …, p_m be points of γ ordered by increasing x. For a block R = {p_a, …, p_b} of consecutive points (b − a + 1 ≥ 3) let J = [x(p_a), x(p_b)] and L the affine function whose graph is the chord line p_a p_b. Define the *cap*

D(R) = {(x, y) : x ∈ J, f(x) ≤ y ≤ L(x)}.

D(R) is compact and convex (it is the intersection of the epigraph of a convex function, a half-plane and a strip), it contains R, hence conv(R) ⊆ D(R). Its boundary is the closed chord segment [p_a, p_b] together with the graph of f over J, which is a sub-arc of γ. On the open interval int J the graph lies strictly below the chord, so the points of the open chord are at positive distance from the graph.

**Lemma 1.3.** Let R be a block of consecutive points of {p_i} as above, and let γ′ ≠ γ be another component of Γ ∖ Σ. If γ′ ∩ D(R) ≠ ∅ then Σ ∩ D(R) ≠ ∅.
*Proof.* Parametrize γ′ by a homeomorphism φ : (0, 1) → γ′.

First a general remark (∗): if t_n → 1 (or t_n → 0) and φ(t_n) → z, then z ∈ Σ. Indeed z ∈ Γ. If z ∈ Γ ∖ Σ, then z has a neighbourhood U in Γ ∖ Σ contained in one component; if that component is not γ′ then φ(t_n) ∉ U, contradiction; if it is γ′, z = φ(t*) and φ(t_n) → φ(t*) forces t_n → t* ∈ (0, 1), contradiction.

The boundary of D(R) consists of the sub-arc of γ (disjoint from γ′) and the chord, whose endpoints lie on γ. So γ′ ∩ ∂D(R) is contained in the open chord, hence in ℓ ∩ Γ ∖ {p_a, p_b}, where ℓ is the chord line. By Lemma 1.1, g(t) = F restricted to ℓ has roots at p_a and p_b and, counting multiplicities, at most d − 2 ≤ 1 further root. So γ′ ∩ ∂D(R) is empty or a single point r that is a simple root; then ℓ is transverse to Γ at r.

Case 1: γ′ ∩ ∂D(R) = ∅. Since γ′ is connected and meets D(R), γ′ ⊂ int D(R). Take t_n → 1; by compactness of D(R) a subsequence of φ(t_n) converges to some z ∈ D(R), and z ∈ Σ by (∗).

Case 2: γ′ ∩ ∂D(R) = {r}, r = φ(t_r). Because r is an interior point of the chord at positive distance from the graph, a small half-disc around r on the graph side of ℓ lies in D(R). Since γ′ crosses ℓ transversally at r, one of the two sub-arcs φ((0, t_r)), φ((t_r, 1)) enters this half-disc, hence meets int D(R); as it does not meet ∂D(R) again and is connected, it lies entirely in int D(R). Its free end (t → 0 or t → 1) accumulates, by compactness, at some z ∈ D(R), and z ∈ Σ by (∗). ∎

### 1.4 The theorem

**Theorem 1 (holes on a conic or cubic).** Let F be absolutely irreducible of degree 2 or 3, Γ = {F = 0} ⊂ ℝ², P finite, A = P ∩ Γ and S = P ∖ Γ. If k ≥ 3 and

|A| ≥ 93 k (|S| + 28) + 27,

then P contains a k-hole, all of whose points lie on one arc of Γ.
*Proof.* At most 27 points of A lie in Σ, so by Lemma 1.2 some arc γ contains m ≥ (|A| − 27)/93 ≥ k(|S| + 28) points of P, say p₁, …, p_m in order of x. Split the first k⌊m/k⌋ of them into q = ⌊m/k⌋ ≥ |S| + 28 disjoint blocks R₁, …, R_q of k consecutive points. Their x-intervals J_j are pairwise disjoint closed intervals, so the caps D(R_j) are pairwise disjoint.

Call R_j bad if P ∩ D(R_j) ≠ R_j. Let z ∈ (P ∩ D(R_j)) ∖ R_j. Then z ∉ γ, because the points of γ ∩ D(R_j) are the graph points over J_j, and the points of P among them are exactly R_j. So either z ∈ S, or z ∈ Σ, or z lies on another arc γ′, in which case Σ ∩ D(R_j) ≠ ∅ by Lemma 1.3. Since the caps are disjoint, each point of S ∪ Σ lies in at most one cap. Hence at most |S| + |Σ| ≤ |S| + 27 blocks are bad, and some block R_j is good. Then R_j is in strictly convex position (it lies on a strictly convex graph) and conv(R_j) ∩ P ⊆ D(R_j) ∩ P = R_j. ∎

No hypothesis on collinearities is needed in Theorem 1; S may be arbitrary.

**Theorem 2 (curves of degree at most 3, bounded collinearity).** Let ℓ ≥ 3, k ≥ 3, and let P be a set of n points with no ℓ collinear, all but s of which lie on the real zero set of a nonzero real polynomial G of degree ≤ 3. If

n ≥ s + ℓ − 1 + 93 k (s + ℓ + 27) + 27,

then P contains a k-hole.
*Proof.* Factor G over ℝ. A real-irreducible factor is either absolutely irreducible (a real line, an absolutely irreducible conic, or an absolutely irreducible cubic), or a product of two complex-conjugate lines, whose real zero set has at most one point. Each real line contains at most ℓ − 1 points of P. If G has no absolutely irreducible factor of degree 2 or 3, then n ≤ s + 3(ℓ − 1) + 1, which contradicts the hypothesis. Otherwise exactly one such factor F exists (degrees add up to at most 3), and the remaining factor has degree ≤ 1. Put A = P ∩ {F = 0}; then |P ∖ {F = 0}| ≤ s + ℓ − 1, and |A| ≥ n − s − ℓ + 1 ≥ 93k((s + ℓ − 1) + 28) + 27. Apply Theorem 1. ∎

## 2. Few ordinary lines

**Corollary 3.** For every ℓ ≥ 3 and K ≥ 1 there are c = c(K, ℓ) > 0 and n₀(K, ℓ) such that every set of n ≥ n₀ points with no ℓ collinear and at most Kn ordinary lines contains a k-hole for some k ≥ c n.
*Proof.* By Green–Tao, *On sets defining few ordinary lines* (arXiv 1208.4714), Theorem 1.4, if n ≥ exp exp(C K^C) then all but s = O(K^{O(1)}) points of P lie on a real algebraic curve of degree at most 3. Apply Theorem 2 with k = ⌊(n − s − ℓ − 26)/(93(s + ℓ + 27))⌋, which is ≥ c n for n large. ∎

**Corollary 4.** For every ℓ ≥ 3 and every k there is n₁(k, ℓ) such that every set of n ≥ n₁ points with no ℓ collinear and at most n (log log n)^c ordinary lines (c the absolute constant of Green–Tao, Corollary 1.6) contains a k-hole.
*Proof.* Green–Tao Corollary 1.6: after a projective transformation, P differs by o(n) points (added or deleted) from a set of type (i), (ii) or (iii) of their Theorem 1.5; each of these lies on a projective curve of degree ≤ 3 (a line; the unit circle together with the line at infinity; a cubic). Undoing the projective transformation (it maps curves of degree ≤ 3 to curves of degree ≤ 3) shows that all but s = o(n) points of P lie on a real algebraic curve of degree ≤ 3 in the affine plane. Theorem 2 then gives a k-hole once n − s − ℓ + 1 ≥ 93k(s + ℓ + 27) + 27, which holds for large n because s = o(n). ∎

Since a k-hole consists of k pairwise visible points (the segment between two vertices lies in conv(X) and contains no other point of X by strict convexity), Corollary 3 recovers the linear-clique conclusion of Sarkar (arXiv 2605.00918, Theorem 1.3) in the form "linear hole"; Sarkar's clique-cover statement is stronger in a different direction.

**Corollary 5 (where a counterexample must live).** If there are arbitrarily large sets with no 4 collinear points and no 6-hole, then such sets of size n have more than n (log log n)^c ordinary lines, hence fewer than (n(n−1)/2 − n (log log n)^c)/3 collinear triples, for all large n. (For no 4 collinear, every pair spans an ordinary line or lies on exactly one 3-point line, so #ordinary lines + 3·#triples = n(n−1)/2.)

## 3. Few collinear triples

**Theorem 6.** Every set P of n ≥ 30 points with fewer than ⌊n/30⌋ collinear triples contains a 6-hole. Every set of n ≥ 10 points with fewer than ⌊n/10⌋ collinear triples contains a 5-hole.
*Proof.* Rotate so that the x-coordinates are distinct and list the points by increasing x. Cut the list into ⌊n/30⌋ blocks B_i of 30 consecutive points and put K_i = {x(first point of B_i) ≤ x ≤ x(last point of B_i)}, a closed vertical slab, so P ∩ K_i = B_i. A collinear triple lies inside at most one block. Hence some block contains no collinear triple, i.e. is in general position; by Heule–Scheucher (arXiv 2403.00737, Theorem 1: h(6) = 30) it contains a 6-hole, which is a 6-hole of P by Fact 0.1. The second statement is the same with Harborth's h(5) = 10 (Harborth 1978, as recorded in Abel et al. §1.3 and Heule–Scheucher §1). ∎

The finiteness part only needs h(6) < ∞ (Gerken; Nicolás); the constant 30 is from the computer-assisted Theorem 1 of Heule–Scheucher, which has also been formally verified (arXiv 2403.17370).

## 4. Clustered collinearities never destroy holes

**Theorem 7 (blow-up stability).** Let H be a finite set, Y ⊆ H a k-hole of H, and for each h ∈ H let Q_h ⊂ ℝ² be a finite set. For ε > 0 put P_ε = ⋃_{h ∈ H} (h + εQ_h). Then for all sufficiently small ε, P_ε contains a k-hole with exactly one point in each cluster h + εQ_h, h ∈ Y.

No condition is put on the clusters: they may contain collinear triples, 4-point lines, anything.
*Proof.* Write Y = {y₁, …, y_k} in cyclic order around conv(Y). At y = y_i let K_y be the closed cone at the origin spanned by y_{i−1} − y and y_{i+1} − y; since Y is strictly convex, K_y is pointed with opening angle < π, so there is a linear functional ψ with ψ > 0 on K_y ∖ {0}, and the set of such ψ is open. Choose such a ψ_y for which the maximum of ψ_y over Q_y is attained at a unique point q_y (this excludes finitely many directions). Put x_y = y + ε q_y and X = {x_y : y ∈ Y}.

(a) For small ε, X is in strictly convex position, because strict convex position of k points in cyclic order is an open condition (all consecutive orientations nonzero of one sign and the polygon simple) and X → Y as ε → 0.

(b) A point h ∈ H ∖ Y is not in conv(Y), which is closed, so it has positive distance from conv(Y); since conv(X) → conv(Y) in Hausdorff distance and the cluster of h shrinks to h, no point of that cluster lies in conv(X) for small ε.

(c) Let y ∈ Y and q ∈ Q_y ∖ {q_y}; put c = y + εq. The polygon conv(X) lies in the angle x_y + K_y^ε, where K_y^ε is the cone spanned by x_{y_{i−1}} − x_y and x_{y_{i+1}} − x_y. The direction u = (q − q_y)/|q − q_y| of c − x_y does not depend on ε, and ψ_y(u) < 0, so u ∉ K_y, at positive angular distance from it. As ε → 0, K_y^ε → K_y, so for small ε, u ∉ K_y^ε and c ∉ conv(X).

By (a)–(c), X is a k-hole of P_ε. ∎

**Corollary 8.** If H has at least 30 points in general position (or more generally contains a 6-hole), every sufficiently fine cluster blow-up of H contains a 6-hole. In particular a set with no 4 collinear points and no 6-hole cannot arise by replacing the points of a general-position set of ≥ 30 points by small clusters (collinear triples or otherwise): its collinear triples cannot all live at a scale small compared with the coarse configuration.

## 5. The problem is semi-decidable

**Proposition 9.** For fixed ℓ and k, the statement "there is N such that every set of at least N points with no ℓ collinear contains a k-hole" is equivalent to "for some n there is no n-point set with no ℓ collinear and no k-hole", and for each n this is decided by one sentence of the existential theory of the reals of size polynomial in n. Hence the statement, if true, has a finite certificate, and the set of n admitting counterexamples is an initial segment of ℕ.
*Proof.* By Fact 0.2, deleting an extreme point from a set with no ℓ collinear and no k-hole gives a smaller such set (collinearity can only decrease). So the sizes of counterexamples form an initial segment. For fixed n, existence of a counterexample is the sentence: there are coordinates of n points such that every ℓ-subset is not collinear and every k-subset X is not a hole, where "X is not a hole" is a disjunction of polynomial sign conditions on the coordinates (some point of X lies in the convex hull of three others or on a segment of two others, or some point of P lies in conv(X)). The sentence has n^{O(k+ℓ)} atoms. ∎

This is the only point at which the existential theory of the reals enters: it measures the cost of certifying a single size, not the truth of the Ramsey statement.
