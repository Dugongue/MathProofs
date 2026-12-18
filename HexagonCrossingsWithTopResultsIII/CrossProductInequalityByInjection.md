# Shift injections for linear extensions and the cross-product inequality

## Headline

The switch of Ho's injection for Stanley's inequality (Hexagon 2612.03961) works with any set S of initial marks, and with d blanks instead of one. This gives an explicit injection, with an image recognisable in polynomial time, for a new family of quadratic inequalities, N(σ,α)·N(τ,β) ≤ N(σ,α+d)·N(τ,β−d) whenever α+d ≤ β (Theorem 2). As a corollary, the Brightwell–Felsner–Trotter cross-product conjecture (1995) holds whenever x is comparable with every other element, and so does the Chan–Pak–Panova generalized cross-product inequality in every sign pattern (Corollary 3). In general the generalized inequality is false, and the cross-product inequality is not a consequence of the Alexandrov–Fenchel or Favard inequalities. In this case the defect is in #P and equality is in coNP.

The full cross-product conjecture, the Kahn–Saks defect (Ho's open question 2) and the one-fixed-element case of the generalized Stanley inequality (Ho's open question 1) all remain open. Remark 5 explains why a uniform-shift switch cannot reach them.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Switch Lemma with an arbitrary initial set S of marks: if p_S(e) ≤ q_S(e) for all e ∈ S, the switch is well defined, keeps S ∪ (forced letters) in place, is an involution and obeys the column bounds | PROVED |
| 2 | Shift injection: for every poset P, S ⊆ P, order types σ, τ of S, vectors α, β and d ≥ 1 with α + d ≤ β, there is an explicit injection E(σ,α)×E(τ,β) → E(σ,α+d)×E(τ,β−d) whose image is recognisable in polynomial time. Hence N(σ,α)N(τ,β) ≤ N(σ,α+d)N(τ,β−d), and the defect is in #P | PROVED |
| 3 | If x is comparable with every other element of P (for instance x is the least element), then F(i,j)F(k,ℓ) ≤ F(i,ℓ)F(k,j) for all nonzero i ≤ k and j ≤ ℓ. In particular the cross-product conjecture holds for (x,y,z), and dually when z is comparable with every element. The defect is in #P | PROVED |
| 4 | Missed pairs are those whose final mark set meets the first d letters of U or the last d letters of V. Equality in Theorem 2 and in Corollary 3 is decidable in coNP | PROVED |
| 5 | Limits: Φ_d preserves every difference L(s)−L(s') for s, s' ∈ S in each row, so no switch of this form reaches Kahn–Saks or the one-fixed-element Stanley inequality. The planar mixed-area analogue of the cross-product inequality fails, by a factor of π/2 | PROVED |
| 6 | Kahn–Saks defect in #P; one-fixed-element Stanley defect in #P; cross-product conjecture for general x; polynomial-time equality for Corollary 3 | OPEN |

Throughout, P is a finite poset with n elements, and a linear extension is written as a word in which every element occurs once and smaller elements come first. For the switch we use the vocabulary of Ho's paper. A *row* is a word in all letters of a finite poset Q, and it is *legal* if it is a linear extension. A(v) is the column of v in the row A. Given a set M of *marks*, the *trial exchange* τ_M(A,B) = (A_M, B_M) keeps each marked letter in its column in each row. It fills the free columns of A, from left to right, with the unmarked subword of B, and the free columns of B with the unmarked subword of A (Ho, Definition 2.1). The *coordinate* p_M(v) is the number of unmarked letters to the left of v in A, plus 1/2 if v is unmarked, and q_M(v) is the same in B (Ho, Definition 3.1).

---

### 1. The Switch Lemma with several initial marks (PROVED)

**Definition.** Let Q be a finite poset, (A,B) a pair of legal rows, and S ⊆ Q a set. We say (A,B) is *S-admissible* if
 (I_S)  p_S(e) ≤ q_S(e) for every e ∈ S.
The *switch with initial set S* is Ho's procedure (Ho, Definition 2.3) with step 1 replaced by "put M = S": compute τ_M(A,B); if both rows are legal, stop, with output (A',B') = τ_M(A,B) and final set C = M; otherwise choose a violated relation u < v, add its unique unmarked letter to M, and repeat. Reachable sets and forced letters are defined as in Ho.

**Theorem 1.** Let (A,B) be S-admissible. Then:
(a) the final set C, and hence the output, do not depend on the choices;
(b) S ⊆ C, every e ∈ C has A'(e) = A(e) and B'(e) = B(e), and (A',B') is S-admissible;
(c) the switch with initial set S applied to (A',B') has output (A,B) and final set C;
(d) for every z ∉ C, A'(z) ≥ B(z) and B'(z) ≤ A(z).

*Proof.* The following statements of Ho's paper are about an arbitrary set M of marks and do not mention the initial mark x, and their proofs apply word for word:
- Lemma 2.2: in a trial exchange of legal rows, a violated relation has exactly one marked endpoint.
- Lemma 3.2: coordinates are monotone along a row, and the trial exchange keeps the coordinates of marked letters and swaps the two coordinates of unmarked letters.
- Lemma 3.3 (crossing criterion): if M satisfies p_M(e) ≤ q_M(e) for e ∈ M and u < v has exactly one marked endpoint, then the relation is violated iff p_M(v) ≤ q_M(u), and then p_M(u) < p_M(v) ≤ q_M(u) < q_M(v).
- Lemma 3.4 (persistence): if f is unmarked and p_M(f) ≤ q_M(f), then p_M(u) ≤ q_M(v) implies p_{M∪f}(u) ≤ q_{M∪f}(v).

The initial mark enters Ho's argument only in the base case of Proposition 3.5 and in the admissibility of the output used in Proposition 3.7. We redo those steps.

*Forced marks stay forced* (Ho, Proposition 3.5, generalised). Let M be reachable from S. (i) The invariant p_M(e) ≤ q_M(e) holds for e ∈ M. (ii) If f is forced at M, then p_M(f) < q_M(f). (iii) If f ≠ g are both forced at M, then f is forced at M ∪ {g}.
For M = S, (i) is (I_S). Suppose (i) holds for M and f is forced by a violated u < v. Lemma 3.3 gives p_M(u) < p_M(v) ≤ q_M(u) < q_M(v). Since f ∈ {u,v}, the chain contains p_M(f) < q_M(f), which is (ii). Lemma 3.4, applied to each comparison p(e) ≤ q(e) with e ∈ M ∪ {f}, gives (i) for M ∪ {f}, and induction gives (i) and (ii) for all reachable M. For (iii), let u < v force f, so that p_M(v) ≤ q_M(u). Since p_M(g) < q_M(g) by (ii), Lemma 3.4 with new mark g gives p_{M∪g}(v) ≤ q_{M∪g}(u). The set M ∪ {g} is reachable, so (i) holds for it. Since g ∉ {u,v}, the relation still has exactly one marked endpoint, f. By Lemma 3.3 it is still violated, so f is still forced.

*Uniqueness* (Ho, Proposition 3.6). We use induction on the number of unmarked letters: all runs through a reachable M end in the same set. If f ≠ g are forced at M, then by (iii) both M∪{f} → M∪{f,g} and M∪{g} → M∪{f,g} are legal steps, so the final sets through M∪{f} and M∪{g} coincide with the final set through M∪{f,g}. This proves (a).

(b) The output is τ_C(A,B), which fixes the columns of C ⊇ S. The coordinate p_S(e) of e ∈ S depends only on the columns of e and of the letters of S. These are unchanged, so (I_S) holds for (A',B').

*Reversal* (Ho, Proposition 3.7). By (b), (A',B') is S-admissible and legal. For M ⊆ C and v ∈ C we have p'_M(v) = p_M(v) and q'_M(v) = q_M(v), because these depend only on the columns of letters of C. Let S = M_0 ⊂ M_1 ⊂ … ⊂ M_h = C be a run on (A,B), where f_j is forced at M_{j−1} by u_j < v_j, with both endpoints in C. Suppose a run on (A',B') has reached M_{j−1}. Then M_{j−1} satisfies the invariant for (A',B') by (i). The inequality p_{M_{j−1}}(v_j) ≤ q_{M_{j−1}}(u_j) transfers to the primed coordinates, so by Lemma 3.3 the relation u_j < v_j is violated in τ_{M_{j−1}}(A',B'), and f_j is forced. At C the trial gives τ_C(A',B') = (A,B), which is legal. By (a) every run on (A',B') ends with C and output (A,B). This proves (c).

*Column bounds* (Ho, Proposition 3.8). Write p = p_C and q = q_C. The m-th free column of the top row is m + |{e ∈ C : p(e) < m}|, and that of the bottom row is m + |{e ∈ C : q(e) < m}|. Since p(e) ≤ q(e) on C by (i), the m-th free top column is not left of the m-th free bottom column. If z ∉ C is the m-th unmarked letter of B, it sits in the m-th free bottom column in B and in the m-th free top column in A', so A'(z) ≥ B(z). The other bound is symmetric. This proves (d). ∎

Ho's Switch Lemma (Theorem 2.5) is the case S = {x}, where (I_S) reads A(x) ≤ B(x).

### 2. The shift injection (PROVED)

**Definitions.** Let S ⊆ P with |S| = r ≥ 1. For a linear extension L of P let σ_L be the word L restricted to S (the *order type*). For s ∈ S let α_L(s) = #{u ∈ P∖S : u precedes s in L}. Put E(σ,α) = {L : σ_L = σ, α_L = α} and N(σ,α) = |E(σ,α)|. A pair (σ,α) determines the position of every s ∈ S: L(s) = α(s) + (rank of s in σ). For an integer d, α + d means α(s) + d for every s.

**Theorem 2.** Let σ, τ be order types of S, let α, β ∈ Z^S and d ≥ 1 with α(s) + d ≤ β(s) for all s ∈ S. There is an explicit injection
 Φ_d : E(σ,α) × E(τ,β) → E(σ,α+d) × E(τ,β−d)
computable in time O(n³). Membership of a pair in the image, and its preimage, can be decided and computed in time O(n³). Consequently
 N(σ,α)·N(τ,β) ≤ N(σ,α+d)·N(τ,β−d),
and the defect N(σ,α+d)N(τ,β−d) − N(σ,α)N(τ,β), as a function of (P,S,σ,τ,α,β,d) with d ≤ n, is in #P.

*Construction.* Let Q = P ⊔ {□_1,…,□_d}, where the □_t are new letters incomparable with everything. For G ∈ E(σ,α) and H ∈ E(τ,β) put A = □_1⋯□_d G and B = H □_1⋯□_d. Apply the switch with initial set S. The proof below shows that the output has the form (U □_1⋯□_d, □_1⋯□_d V). Put Φ_d(G,H) = (U,V).

*Proof.* For s ∈ S, which is marked, p_S(s) is the number of letters not in S to the left of s in A. That number is d + α_G(s), counting the d blanks. Likewise q_S(s) = α_H(s), since the blanks of B lie to the right. So (I_S) is exactly α + d ≤ β, and Theorem 1 applies.

A letter becomes marked only as an endpoint of a violated relation, and the blanks have no relations. Since S ⊆ P, no blank is ever marked. By Theorem 1(d), B'(□_t) ≤ A(□_t) = t for each t. So by induction on t, □_t is in column t of B' (columns 1,…,t−1 are taken by □_1,…,□_{t−1}). In the same way A'(□_t) ≥ B(□_t) = n + t, and by downward induction □_t is in column n + t of A'. Hence A' = U□_1⋯□_d and B' = □_1⋯□_d V. These rows are legal and the blanks are free, so U and V are linear extensions of P.

By Theorem 1(b), every s ∈ S keeps its column. So U(s) = G(s) + d and V(s) = H(s) − d, which gives σ_U = σ, σ_V = τ, α_U = α + d and α_V = β − d. Thus Φ_d maps into the stated target. It is injective because the switch is an involution (Theorem 1(c)).

*Image test.* Let (U,V) ∈ E(σ,α+d) × E(τ,β−d). The pair (U□^d, □^dV) has p_S = α + d and q_S = d + (β − d) = β, so it is S-admissible and the switch applies. If (U,V) = Φ_d(G,H), then by Theorem 1(c) the switch returns (□^dG, H□^d). Conversely, suppose the output has the form (□^dG, H□^d). Then G and H are linear extensions, S kept its columns, so G ∈ E(σ,α) and H ∈ E(τ,β), and by Theorem 1(c) Φ_d(G,H) = (U,V). So (U,V) is in the image iff the output has blanks in columns 1..d at the top and n+1..n+d at the bottom.

*Running time and #P.* Each round adds a letter of P∖S, so there are at most n trials. Each trial costs O(n + #relations) = O(n²). The verifier for the defect takes a certificate (U,V), checks that U ∈ E(σ,α+d) and V ∈ E(τ,β−d), runs the switch with any fixed rule for choosing a violation (by Theorem 1(a) the rule does not matter), and accepts iff the pair is not in the image. The accepted certificates number exactly |target| − |domain|. ∎

**Remarks.**
1. S = {x}, d = 1, α = k−2, β = k: here E(σ,α) = E_{k−1} and E(τ,β) = E_{k+1}, and Φ_1 is exactly Ho's injection (Ho, Definition 4.1 and Theorem 1.3).
2. The order types σ and τ may differ. Only the counts of non-S letters before each s are compared.
3. Summing over σ and τ gives the order-free form M(α)M(β) ≤ M(α+d)M(β−d) for α + d ≤ β. Here M(α) counts linear extensions in which exactly α(s) elements of P∖S precede s, for each s ∈ S.

### 3. Cross-product inequalities for a comparable element (PROVED)

For distinct x, y, z ∈ P and nonzero integers i, j let
 F(i,j) = #{L : L(y) − L(x) = i, L(z) − L(y) = j}.
The *cross-product conjecture* of Brightwell, Felsner and Trotter (Order 12, 1995, Conj. 3.1) asserts F(k,ℓ)F(k+1,ℓ+1) ≤ F(k+1,ℓ)F(k,ℓ+1) for k, ℓ ≥ 1. Known cases, as listed in the survey of Chan and Pak (Linear extensions of finite posets, arXiv 2311.02743, section "Cross-product conjecture"), are: k = ℓ = 1 (BFT); width two (Chan–Pak–Panova, arXiv 2104.09009); and a vanishing case (Chan–Pak–Panova, arXiv 2306.09240, Theorem 1.2). Chan–Pak–Panova proved a version with constant 1/2 + ε (arXiv 2306.09240, Theorem 1.2), and the survey states their belief that the conjecture fails for width three. The *generalized* form F(i,j)F(k,ℓ) ≤ F(i,ℓ)F(k,j) for i ≤ k, j ≤ ℓ (arXiv 2306.09240, Conjecture 1.5), and its extension to negative indices ("even more generalized" form, arXiv 2104.09009, §3.2), are false in general (arXiv 2306.09240, Theorem 1.6).

**Corollary 3.** Suppose x is comparable with every other element of P. Then for all nonzero integers i ≤ k and j ≤ ℓ,
 F(i,j)·F(k,ℓ) ≤ F(i,ℓ)·F(k,j),
by an explicit injection whose image is recognisable in polynomial time. The defect is in #P (on inputs satisfying the hypothesis, which is checkable in polynomial time). In particular the cross-product conjecture, and both generalized forms with all sign patterns, hold for every triple (x,y,z) with x comparable with all elements, and in particular when x is the least element. By duality (reverse the order and swap x with z) the same holds when z is comparable with every element.

*Proof.* Every element below x precedes x and every element above x follows it, so L(x) = c := 1 + #{v < x} for all L. Hence F(i,j) = #{L : L(y) = c+i, L(z) = c+i+j}. Take S = {y,z}. A linear extension with L(y) = c+i and L(z) = c+i+j has order type σ_j = yz if j > 0 and zy if j < 0. Its α-vector is
 α(i,j) = ( c+i−1−[j<0] , c+i+j−1−[j>0] )  (coordinates y, z),
because exactly one S-letter is subtracted when it precedes. Conversely (σ_j, α(i,j)) determines both positions. So the set counted by F(i,j) is E(σ_j, α(i,j)), and α(i,j) + d = α(i+d, j).

If k = i the claim is an identity. Otherwise put d = k − i ≥ 1, (σ,α) = (σ_j, α(i,j)) and (τ,β) = (σ_ℓ, α(k,ℓ)). Then α + d = α(k,j), and we check α(k,j) ≤ α(k,ℓ) coordinatewise:
- y-coordinate: −[j<0] ≤ −[ℓ<0], true because j ≤ ℓ (ℓ < 0 forces j < 0).
- z-coordinate: j − [j>0] ≤ ℓ − [ℓ>0]. This holds when j, ℓ have the same sign, since j ≤ ℓ. If j < 0 < ℓ, it reads j ≤ ℓ − 1.

Theorem 2 gives F(i,j)F(k,ℓ) = N(σ,α)N(τ,β) ≤ N(σ,α+d)N(τ,β−d) = F(k,j)F(i,ℓ), with the stated injection and #P defect. The cross-product conjecture is the case (i,j) = (k,ℓ), (k,ℓ) replaced by (k+1,ℓ+1), with k, ℓ ≥ 1. ∎

### 4. Missed pairs and equality (PROVED)

**Proposition 4.** Let (U,V) ∈ E(σ,α+d) × E(τ,β−d), and let C be the final set of the switch with initial set S on (U□^d, □^dV). Then (U,V) is missed by Φ_d iff C contains one of the first d letters of U or one of the last d letters of V. Hence:
(a) N(σ,α)N(τ,β) = N(σ,α+d)N(τ,β−d) iff no pair has this property;
(b) the equality problem for Theorem 2, and in particular for the cross-product inequality of Corollary 3, is in coNP (a missed pair is a polynomial-time checkable witness of strict inequality).

*Proof.* The output top row is τ_C(U□^d, □^dV). Its free columns are the columns of letters not in C, and they receive the unmarked subword of □^dV, which begins □_1⋯□_d. So □_t lands in the t-th free column. All blanks are in columns 1..d iff those columns are free, that is, iff none of the first d letters of U is in C. The bottom row is symmetric. Now apply the image test of Theorem 2. ∎

*Comparison.* For the generalized Stanley inequality with m ≥ 2 further fixed elements, equality is not in the polynomial hierarchy unless it collapses (Chan–Pak, Forum Math. Pi 2024, Theorem 1.3), and its defect is not in #P under the same hypothesis (Corollary 1.5 there). Proposition 4(b) therefore shows that the family of Theorem 2 does not encode those inequalities, consistent with Remark 5. For m = 0, Ho reproves the Shenfeld–van Handel equality theorem from the analogue of Proposition 4. We did not obtain a polynomial-time equality criterion for Corollary 3 (see Open questions). The "complete equality" flatness property of Ma–Shenfeld does not transfer to Theorem 2 as stated. When α + d = β in some coordinates but not in others, equality can hold with N(σ,α) ≠ N(σ,α+d), and enumeration finds such cases; they are not classified here.

### 5. Limits of the method, and why Corollary 3 is not formal geometry (PROVED)

(a) In Φ_d every s ∈ S keeps its column, and the blanks sit at the two ends before and after. So for s, s' ∈ S the difference of positions L(s) − L(s') is the same in G and U, and in H and V. Both the Kahn–Saks inequality (the difference L(y) − L(x) must change by ±1 in each row) and the generalized Stanley inequality with one further fixed element (x moves while z stays put) need a non-uniform shift of the fixed letters. Leaving one of the two letters unmarked gives no control of its output position, as Ho's example in §8.1 shows. So neither open question of Ho (§8.4) follows from Theorems 1–2. The reduction of Kahn–Saks to the cross-product conjecture (Chan–Pak–Panova, arXiv 2104.09009, §3.1) adds a free element and needs CPC for an arbitrary x, which Corollary 3 does not cover.

(b) By Chan–Pak–Panova (arXiv 2306.09240, Lemma "CPC-Fkl-mixed-volume", after Stanley), F(k,ℓ) = (n−2)!·V(K_1^{k−1}, K_2^{ℓ−1}, K_3^{n−k−ℓ}) for three slices K_1, K_2, K_3 of the order polytope. The cross-product inequality then reads V(Q,K_1,K_2)V(Q,K_3,K_3) ≤ V(Q,K_1,K_3)V(Q,K_2,K_3). For general convex bodies this fails already in the plane with Q empty. Take A, B orthogonal unit segments and C the unit disc. Then V(A,B) = 1/2, V(C,C) = π, and V(A,C) = V(B,C) = 1 (Steiner: area(sA + tC) = πt² + 2st). So V(A,B)V(C,C) = π/2 > 1 = V(A,C)V(B,C). Favard's inequality gives only the factor 2, which is the source of the 1/2 in Chan–Pak–Panova. So Corollary 3 uses the structure of linear extensions, not just Alexandrov–Fenchel type inequalities. It is a new inequality, not only a new injection for a known one.

---

## What is new relative to the sources

- Theorem 1: Ho proves the Switch Lemma for one initial mark. The extension to any admissible initial set is new here (the proof is Ho's, with the base case and reversal redone).
- Theorem 2: new inequality family and injection; Ho has the case r = 1, d = 1 (and a rank-inequality variant with one blank). Several blanks and several marks are new.
- Corollary 3: the cross-product conjecture, and the generalized and sign-extended cross-product inequalities, for triples with x (or z) comparable with every element. This is not among the known cases in the Chan–Pak survey or in Chan–Pak–Panova 2306.09240, and the generalized forms are false without the hypothesis. The #P membership of the defect is new in this case.
- Proposition 4: the coNP equality bound for these cases is new. The missed-pair criterion generalizes Ho, Proposition 4.5.
- Remark 5(a) explains why the switch, in this uniform-shift form, cannot address Ho's two open questions. 5(b) is an elementary illustration, standard in spirit.

## Enumeration-only data

Programs are in this folder (C++, `g++ -O2 -std=c++17`, each run under two minutes). Posets are all naturally labelled posets on the stated number of elements.

- `multishift.cpp ineq n r`: checks Theorem 2's inequality for all S of size r, all (σ,α), (τ,β), d ≥ 1 with α + d ≤ β. No failures: n = 4 (r = 2), n = 5 (r = 2, 3), n = 6 (r = 2: 2,121,270 checks; r = 3: 5,335,910; r = 4: 4,648,200).
- `multishift.cpp switch n r d [stride]`: runs the switch on every domain pair and checks independence of the choice rule, the output shape, legality, the involution, injectivity, the predicted (σ,α) of the image, and that the image test agrees with the actual image on every target pair. No discrepancies: n = 4 and 5 for (r,d) = (2,1), (2,2), (3,1), (1,2), all posets; n = 6 for (2,2) on all posets (11,705,336 pairs), and for (2,1) on every 4th poset and (3,1) on every 6th poset (10,327,186 and 3,854,173 pairs).
- `cpc_least.cpp m`: P = Q + least element x, all Q on m ≤ 6 elements (|P| ≤ 7). CPC: 5,209,920 checks at |P| = 7. Generalized inequality in all sign patterns: 237,051,360 checks at |P| = 7. No failures.
- `cpc_comparable.cpp m`: P = A ⊕ {x} ⊕ B, all A, B, |P| ≤ 7. 3,496,358,250 checks of the all-sign inequality, no failures.
- `cpc_any.cpp n` (contrast, x arbitrary): the all-sign generalized inequality fails 204,320 times on 5-element posets and 12,612,612 times on 6-element posets (79,532 and 4,917,356 of them with i > 0). There are no failures with all of i, j, k, ℓ > 0 and no CPC failures up to 6 elements. So the hypothesis of Corollary 3 is what makes the sign-extended form true. The checker does detect failures.
- `shift.cpp`: an earlier, slower version of the same checks (same-order-type case only), n ≤ 5.

## Open questions

1. (Ho, Open question 2; Chan–Pak–Panova) Is the defect F(k)² − F(k−1)F(k+1) of the Kahn–Saks inequality in #P? Equivalently for our purposes: is there a switch in which two marked letters change their distance by ±1?
2. (Ho, Open question 1) With one further element z fixed in position ℓ, is N_k² − N_{k−1}N_{k+1} in #P?
3. Does the cross-product conjecture hold when x is merely minimal, or comparable with every element of some down-set containing y and z? Our method needs L(x) to be constant.
4. Is equality in Corollary 3 decidable in polynomial time, as for Stanley's inequality (Shenfeld–van Handel) and its one-fixed-element extension (Chan–Pak, Forum Math. Pi 2024, Theorem 1.4)? Proposition 4 gives coNP.
5. Is there a description of the missed pairs of Φ_d without running the switch, extending Ho's Theorem 1.5 (the sets L_{uv}, R_{uv}) to several marks and d blanks?
