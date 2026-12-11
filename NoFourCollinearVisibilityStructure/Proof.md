# Proofs

Throughout, P ⊂ ℝ² is finite with |P| = n and no 4 collinear points. G = V(P) is its visibility graph and H is the complement of G (the non-visible pairs). t₂ and t₃ are the numbers of ordinary and 3-rich lines of P.

## 1. Blocker injection (Result 1)

Let q be a non-neighbour of p. Some point of P lies in the open segment (p, q). The line pq has at most 3 points of P, so exactly one point r lies in (p, q), and pq ∩ P = {p, r, q}. Then r sees p, because nothing else lies on the line. Put β_p(q) = r ∈ N_G(p).

β_p is injective. If β_p(q) = β_p(q′) = r, then q and q′ both lie on the line pr, beyond r as seen from p. The line pr would contain p, r, q, q′, which forces q = q′.

So deg_H(p) ≤ deg_G(p), and since deg_G(p) + deg_H(p) = n − 1 we get deg_G(p) ≥ (n − 1)/2. Equality holds iff β_p is a bijection N_G(p) → N_H(p). That means every neighbour r of p has a point of P beyond it on the ray pr, i.e. every line through p is 3-rich with p at one end. ∎

## 2. Non-edges and 3-rich lines (Result 2)

By §1 every non-edge {p, q} lies on a 3-rich line with p and q as its ends. Conversely, a 3-rich line {a, m, b}, with m in the middle, has exactly one non-visible pair, {a, b}: the pairs {a, m} and {m, b} have nothing between them. So non-edges and 3-rich lines are in bijection.

Double counting pairs gives C(n, 2) = t₂ + 3t₃. So |E(H)| = t₃ ≤ C(n, 2)/3 and |E(G)| ≥ (2/3)·C(n, 2) = n(n − 1)/3.

For n ≥ 5, n(n − 1)/3 > n²/4, so G has a triangle by Mantel's theorem. For n = 4: if P is in general position, G = K₄. Otherwise P is a 3-rich line a, m, b plus a point d off it. The lines da, dm contain no third point, so a, m, d form a triangle. Three collinear points show that the threshold 4 is sharp. ∎

## 3. The counting barrier at K₄ (Result 3)

*Input (opened).* Green–Tao, arXiv 1208.4714:
- Theorem 1.3: for n ≥ n₀, every n-point set in the plane has at most ⌊n(n − 3)/6⌋ + 1 3-rich lines.
- Proposition 2.6: a subgroup E_n of order n of the nonsingular points of an irreducible cubic attains this, with exactly ⌊n(n − 3)/6⌋ + 1 3-rich lines. By Bézout no line meets E_n in more than 3 points, so E_n has no 4 collinear points.

By Result 2, min_P |E(V(P))| = C(n, 2) − ⌊n(n − 3)/6⌋ − 1 for n ≥ n₀. Evaluate it by residues mod 6:
- n ≡ 0 or 3 (mod 6): 6 | n(n − 3), and the value is n(n − 1)/2 − n(n − 3)/6 − 1 = n²/3 − 1 = ⌊n²/3⌋ − 1.
- n ≡ 1, 2, 4, 5 (mod 6): n(n − 3) ≡ 4 (mod 6), so ⌊n(n − 3)/6⌋ = (n² − 3n − 4)/6. The value is (3n² − 3n − n² + 3n + 4)/6 − 1 = (n² − 1)/3. Here n² ≡ 1 (mod 3), so this equals ⌊n²/3⌋.

Turán's theorem gives ex(n, K₄) = ⌊n²/3⌋. So the guaranteed edge count is never above ex(n, K₄). It equals it exactly when 3 ∤ n, and is one less when 3 | n. Every argument that uses only |E(V(P))| therefore fails to give K₄, by a margin of 0 or 1 edges. Result 2 shows that it does give K₃. (K₄ does exist for large n by Kára–Pór–Wood, so the extremal visibility graphs are K₄-containing graphs with at most ex(n, K₄) edges. They are far from Turán graphs.) ∎

Remark. Pór–Wood (arXiv 0912.1150, §1) record the barrier for k ≥ 5, using Burr–Grünbaum–Sloane and Füredi–Palásti sets with n²/6 − O(n) 3-rich lines. The exact orchard theorem places the barrier exactly at k = 4, which is the first case where it is not obvious.

## 4. Independent sets (Results 4, 4′)

Let S be independent in G, with |S| = s.

*S is in general position.* Suppose a, b, c ∈ S were collinear with b in the middle. That line has no other point of P, so a and b would be visible, contradicting independence.

*P \ S blocks S.* For a, b ∈ S, the point strictly between them (§1) sees both a and b, so it is not in S.

*Triangulation bound (Pór–Wood, §2).* Take a triangulation of S, which has 3s − 3 − t ≥ 2s − 3 edges, where t is the number of hull vertices. Two edges of the triangulation meet only at common endpoints, which lie in S. So no point outside S blocks two of them. Hence |P \ S| ≥ 2s − 3, i.e. n − s ≥ 2s − 3, and s ≤ (n + 3)/3.

*Dumitrescu–Pach–Tóth.* Pór–Wood (§2) report that every set of m points in general position needs at least (25/8 − o(1))m blockers. Then n − s ≥ (25/8 − o(1))s, so s ≤ (8/33 + o(1))n.

*Consequences.* χ(G) ≥ n/α(G) ≥ 33/8 − o(1), so χ ≥ 5 for large n. This is weaker than Hujter–Kisfaludi-Bak (χ ≥ 6 for n ≥ 2311) and is recorded only for the independence bound. If b(m) ≥ c·m log m (Pinchasi's conjecture, as quoted by Pór–Wood), the same computation gives n ≥ s + c·s log s, so s = O(n/log n) and χ(G) = Ω(log n). This is the ℓ = 4 instance of Pór–Wood's Proposition 9 (opened), made quantitative because colour classes are now in general position. ∎

## 5. Recognition reformulated (Result 5)

**Definition.** A *betweenness triple system* (BTS) on a finite set V is a set 𝒯 of triples (a, m, b), identified with (b, m, a), such that the underlying 3-sets are pairwise distinct and any two of them share at most one element. Its *outer-pair graph* O(𝒯) has the edges {a, b}. An *exact realisation* is an injective φ: V → ℝ² such that a 3-set is collinear iff it underlies a triple of 𝒯, and then φ(m) lies between φ(a) and φ(b).

**Lemma 5.1.** (a) If P has no 4 collinear points, its collinear triples with their middles form a BTS 𝒯(P), and P exactly realises it. (b) Every exact realisation of a BTS has no 4 collinear points. (c) In both cases V(φ(V)) is the complement of O(𝒯).

*Proof.* (a) Two collinear triples sharing two points lie on one line. With no 4 collinear points they are the same triple. (b) Four collinear points would give four collinear 3-subsets, and two of these share two points, contradicting the definition. (c) By §1–§2, p and q are non-visible iff there is r with {p, r, q} collinear and r between them, i.e. iff {p, q} ∈ O(𝒯). ∎

**Corollary 5.2.** A graph G is the visibility graph of a set with no 4 collinear points iff there is a BTS 𝒯 on V(G) with O(𝒯) equal to the complement of G that has an exact realisation. The recognition problem is in ∃ℝ: there is an existential formula of size O(n⁴) in the coordinates, made of collinearity equations, non-collinearity and betweenness inequalities, and the no-4-collinear conditions.

**Corollary 5.3 (middle forcing).** Call a BTS *middle-rigid* if it is the only BTS with its outer-pair graph. If exact realisability over ℝ is ∃ℝ-hard on middle-rigid BTS, then recognising visibility graphs of sets with no 4 collinear is ∃ℝ-hard. The map is 𝒯 ↦ complement of O(𝒯), and the proof is immediate from 5.2. This isolates the two missing ingredients: hardness of exact 3-point-line realisability, and middle forcing.

## 6. Line rigidity (Result 6)

PGL₂(ℝ) acts 3-transitively on ℝP¹. So for any two sets of at most 3 points on projective lines there is a projective map between the lines sending one to the other, in any prescribed bijection. Consequently, the only projective invariants of a realisation that depend on the points of a single line are constants.

Every von Staudt-type encoding that reads a number as the cross-ratio of 4 points on one line is therefore unavailable in sets with no 4 collinear points. Invariants exist only for configurations spanning the plane, for example the cross-ratio of the 4 lines joining a point p to 4 other points. Points may lie on arbitrarily many lines, so such pencils are allowed.

Under projective duality, a pencil of ≥ 4 lines through p becomes a line carrying ≥ 4 points, and an exact BTS realisation becomes an arrangement in which every intersection point lies on at most 3 lines, with no undeclared concurrences. So a pencil-based hardness proof on our side is the same thing as a line-based (von Staudt) hardness proof for exact arrangements of point-degree at most 3. That is the exact form of Thm B of DesarguesForcingAndTheConcurrenceWallAtThree, which is open. ∎

## 7. Why Thm A / Thm B give nothing here (Result 7)

The source package proves faithful realisability hard by turning every 4- and 5-point line of the degree-4 construction into a *virtual* line (its Cor. 1.3): an undeclared line that chained Desargues gadgets force to contain the declared points of that line. In every realisation of such an instance, the forced collinearity holds, so the realisation has 4 or more collinear points. These instances therefore have no realisation without 4 collinear points. Their visibility graphs, or any graph derived from their realisations, fall outside the class studied here. Dualising (Thm B) gives faithful arrangements in which ≥ 4 lines pass through virtual points, the same obstruction in dual form. So neither theorem implies any hardness for no-4-collinear visibility graphs, or for exact 3-point-line realisability. ∎
