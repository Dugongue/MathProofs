# Exact subrank of graph tensors equals the matching number, W ⊕ W in every characteristic, and rank ≤ 4 over ℚ on the smooth stratum

## Headline

For every graph G and every field K, the exact subrank of the graph tensor is the matching number: Q_K(T_G) = ν(G). More generally Q_K(T) = ν(supp T) whenever every element of the support has a coordinate that no other element uses. This settles the exact-subrank form of Q15 for all factor-critical sums, including Q(W^{⊕k}) = k, and the exact form of the graph case of Q14. The border statement Q̲(W ⊕ W) = 2 now holds in every characteristic, characteristic 3 included, by a characteristic-free closed-orbit argument. For Q11, deciding rank_ℚ ≤ 4 on concise 3×3×3 tensors with a smooth determinant cubic is decidable if one can decide rational points on genus-one curves, which follows from finiteness of Ш.

## Results

| # | Statement obtained | Status |
|---|---|---|
| Q15a | Q_K(T) = ν(supp T) over every field whenever each support element has a private coordinate. Hence Q_K(T_G) = ν(G) for all graphs, exact additivity over factor-critical sums, and Q_K(W^{⊕k}) = k | PROVED |
| Q15b | Q̲(W ⊕ W) = 2 over every algebraically closed field, characteristic 3 included. Corollary 2 of the source note therefore holds in every characteristic | PROVED |
| Q15c | Q̲(W^{⊕k}) = k for k ≥ 3, and border additivity in general | OPEN. Reduction stated; the exact method cannot pass to the border case without new input (§3) |
| Q14a | The exact form of Conjecture TM holds for every support with private coordinates, tight or not. Graph tensors are such supports | PROVED |
| Q14b | The one-step deletion argument behind Q14a does not extend to general tight supports. Computer data give tight supports with ν = 3 for which it can only prove 4 | Negative observation (sanity-check data, not a theorem) |
| Q14c | Conjecture TM itself, exact or border, for general tight supports | OPEN |
| Q11a | On the smooth-cubic stratum, rank_ℚ ≤ 4 is decidable, assuming hypothesis (H): rational points on plane cubics over ℚ can be decided, and listed when there are finitely many. (H) follows from finiteness of Ш for the Jacobian | CONDITIONAL on (H) |
| Q11b | Singular strata (determinant cubic singular or identically zero) | OPEN. Partial remarks only |
| Q12 | Least r with rank_ℚ ≤ r undecidable | OPEN. By Q11a, the r = 4 barrier of the source note is Ш-conditional on the smooth stratum |

Conventions follow the repository notes UniversalEngineTopFiftyCrossingsII/HalfSliceSubrankBound.md and UniversalEngineTopTwentyOpenQuestions/BorderSubrankOfWPlusWAndRationalRankBarriers.md. Q_K is the subrank over K and Q̲ the border subrank over the algebraic closure. U_r = Σ_{i≤r} e_i⊗e_i⊗e_i. A matching of a support Φ ⊂ X×Y×Z is a set of elements that are pairwise distinct in all three coordinates, and ν(Φ) is the largest size of one. T_G is the graph tensor of a properly 3-coloured graph G. It has one entry 1 per edge uv: at the two endpoint indices in the two modes of their colours, and at an index private to that edge in the third mode.

---

## 1. Q15a / Q14a: exact subrank equals the matching number for private-coordinate supports (PROVED)

**Definition.** Let Φ ⊂ X×Y×Z be finite. An element φ ∈ Φ has a *private coordinate* in mode j if no other ψ ∈ Φ has ψ_j = φ_j. Φ is *privately coordinated* if every element has a private coordinate in some mode. Every subset of a privately coordinated support is privately coordinated.

**Theorem A.** Let K be any field, Φ privately coordinated, and T = Σ_{φ∈Φ} c_φ e_{φ₁}⊗e_{φ₂}⊗e_{φ₃} with all c_φ ∈ K^×. Then Q_K(T) = ν(Φ).

*Proof of Q_K(T) ≥ ν(Φ).* Let M be a maximum matching and M_j = {μ_j : μ ∈ M}. Restrict each mode j to the coordinates M_j by coordinate projection. The result is supported on Φ ∩ (M₁×M₂×M₃). Let ψ be in this intersection, with private mode j. Then ψ_j = μ_j for some μ ∈ M, and privacy forces ψ = μ. So the restriction is Σ_{μ∈M} c_μ e_μ with M a matching. Rescaling one mode turns it into U_{|M|}.

*Proof of Q_K(T) ≤ ν(Φ), by induction on |Φ|.* The case Φ = ∅ is trivial. Suppose (A, B, C)·T = U_r with r ≥ 1, and put x_a = A e_a, y_b = B e_b, z_c = C e_c ∈ K^r. Then

  Σ_φ c_φ x_{φ₁}⊗y_{φ₂}⊗z_{φ₃} = U_r.

* **A cell with three nonzero entries.** Compare the coefficient at (1,1,1): Σ_φ c_φ (x_{φ₁})₁(y_{φ₂})₁(z_{φ₃})₁ = 1. So some φ has (x_{φ₁})₁, (y_{φ₂})₁ and (z_{φ₃})₁ all nonzero. Relabel modes so that the private mode of φ is mode 3.
* **Kill two vectors.** Let σ₁ : K^r → K^r/⟨x_{φ₁}⟩ and σ₂ : K^r → K^r/⟨y_{φ₂}⟩ be the quotient maps, both onto spaces of dimension r − 1. Let π : K^r → K^{r−1} delete coordinate 1. Every term with ψ₁ = φ₁ or ψ₂ = φ₂ is killed. So (σ₁A, σ₂B, πC)·T = (σ₁A, σ₂B, πC)·T′, where T′ is T restricted to Φ′ = {ψ ∈ Φ : ψ₁ ≠ φ₁, ψ₂ ≠ φ₂}.
* **The unit side loses exactly one.** We have (σ₁, σ₂, π)·U_r = Σ_{l=2}^{r} σ₁e_l ⊗ σ₂e_l ⊗ e_l. If Σ_{l≥2} λ_l σ₁e_l = 0, then Σ_{l≥2} λ_l e_l ∈ ⟨x_{φ₁}⟩. But x_{φ₁} has nonzero first coordinate and the left side has zero first coordinate, so λ = 0. Hence (σ₁e_l)_{l≥2} is a basis of K^{r−1}, and likewise (σ₂e_l)_{l≥2}. After the inverse changes of basis in modes 1 and 2 the tensor is U_{r−1}. So U_{r−1} is a restriction of T′, and Q_K(T′) ≥ r − 1.
* **The matching side loses at least one.** If M′ ⊂ Φ′ is a matching, then M′ ∪ {φ} is a matching. Elements of Φ′ differ from φ in modes 1 and 2 by definition, and in mode 3 because φ₃ is private. So ν(Φ′) ≤ ν(Φ) − 1.

Φ′ is privately coordinated, so by induction r − 1 ≤ Q_K(T′) ≤ ν(Φ′) ≤ ν(Φ) − 1. ∎

**Corollary A1 (graph tensors).** For every 3-coloured graph G and every field K, Q_K(T_G) = ν(G). The private index of each edge is a private coordinate, and ν(supp T_G) = ν(G).

**Corollary A2 (exact additivity, Q15).** For factor-critical graphs K₁, …, K_s, Q_K(T_{K₁} ⊕ ⋯ ⊕ T_{K_s}) = Σ_i (|K_i| − 1)/2 over every field. In particular Q_K(W^{⊕k}) = k for every k. The case k = 2 is Theorem 3 of HalfSliceSubrankBound.md.

**Corollary A3.** Exact subrank of graph tensors is computable in polynomial time, by computing a maximum matching (Edmonds). By contrast, GR(T_G) = SR(T_G) = τ(G) is NP-hard (GeometricRankIsNPHard).

**Remarks.**

* Tightness plays no role in Theorem A. The parity cube {000, 011, 101, 110}, with Q = 2 > ν = 1, has no private coordinate, so it is consistent with the theorem.
* The proof is a certificate of the kind described in HalfSliceSubrankBound.md §0: a sequence of corank-one restrictions. It therefore says nothing about border subrank, where the vectors x_a may have poles and cancel.

## 2. Q15b: Q̲(W ⊕ W) = 2 in every characteristic (PROVED)

**Theorem B.** Let K be algebraically closed of any characteristic. Then U₃ is not in X = closure{Θ₁ + Θ₂}, and so Q̲(W ⊕ W) = 2.

Characteristic 2 is the hyperdeterminant bound quoted in HalfSliceSubrankBound.md §6. Assume char K ≠ 2 below. Put H = SL₃³ and G = GL₃³, acting on V = K³⊗K³⊗K³, and let T_H be the diagonal maximal torus of H. The space E₀, the tensor Z₀ = e₁₁₃+e₁₃₁+e₃₁₁+e₂₂₃+e₂₃₂+e₃₂₂, and the product m = u₁u₂u₃v₁v₂v₃ of the six coordinates of E₀ that carry Z₀ are as in the source note (BorderSubrankOfWPlusWAndRationalRankBarriers.md, Q15, Steps 1 and 2).

**Inputs, valid in every characteristic.**

* (I1) Haboush's theorem (H is geometrically reductive) and Nagata (*Invariants of a group in an affine ring*, 1964). K[V]^H is finitely generated. The quotient π : V → V//H is surjective and continuous, and disjoint closed H-stable subsets of V have disjoint images. See also Mumford–Fogarty–Kirwan, *Geometric Invariant Theory*, Thm 1.1 and Appendix 1A.
* (I2) Kempf, *Instability in invariant theory*, Ann. of Math. 108 (1978), Thm 3.4 and its corollaries. Suppose H·v is not closed and S is the closed orbit in its closure. Then there is an optimal class Λ_v of one-parameter subgroups λ with lim_{t→0} λ(t)·v ∈ S. All λ ∈ Λ_v have the same parabolic P_v, Λ_v is a single P_v-conjugacy class, and the stabiliser H_v ⊂ P_v. The same statement is packaged as "if S₀ ⊂ H_v is a torus, then H·v is closed iff C_H(S₀)·v is closed" in Bate–Martin–Röhrle–Tange, *Closed orbits and uniform S-instability in geometric invariant theory*, Trans. AMS 365 (2013).

**Lemma B1 (closed orbits by a stabilising torus).** Let v ∈ V, and let S₀ ⊂ H_v be a torus whose projection to each SL₃ factor is the whole diagonal torus. Suppose every μ = (diag α, diag β, diag γ) ∈ Y(T_H) for which lim μ(t)v exists fixes v. Then H·v is closed.

*Proof.* Suppose not, and take Λ_v and P_v as in (I2). S₀ lies in a maximal torus of P_v, hence in a Levi subgroup of P_v. Each Levi subgroup is C_H(μ) for some μ ∈ Λ_v, because Λ_v is one P_v-class and the Levi subgroups are P_v-conjugate. So μ commutes with S₀. The centraliser in SL₃ of the full diagonal torus is that torus, so μ ∈ Y(T_H). By hypothesis μ fixes v, so lim μ(t)v = v ∉ S. This contradicts the choice of μ. ∎

**Lemma B2.** H·U₃ and H·Z₀ are closed, and neither contains 0 in its closure.

*Proof.*

* **U₃.** S₀ = {(diag a, diag b, diag (ab)⁻¹) : Πa = Πb = 1} fixes U₃, and its projections are full diagonal tori. For μ ∈ Y(T_H), the weight of e_{iii} is α_i + β_i + γ_i. If the limit exists, all three weights are ≥ 0. Their sum is Σα + Σβ + Σγ = 0, so all are 0 and μ fixes U₃. Lemma B1 applies.
* **Z₀ is in the G-orbit of the permutation tensor.** Let P = Σ e_{ijk}, summed over the six permutations (i, j, k) of (1, 2, 3). Put f₁ = e₁ + ie₂ and f₂ = e₁ − ie₂, with i² = −1. Then f₁⊗f₂ + f₂⊗f₁ = 2(e₁⊗e₁ + e₂⊗e₂), so Z₀ = ½·P(f₁, f₂, e₃). Here P(f₁, f₂, e₃) means P written in the basis (f₁, f₂, e₃) in every mode, so Z₀ ∈ G·P. H is normal in G, so H·Z₀ is closed iff H·P is.
* **P.** S₀′ = {(diag c, diag c, diag c) : Πc = 1} fixes P, since c_ic_jc_k = Πc = 1 on permutations. Its projections are full diagonal tori. For μ ∈ Y(T_H), suppose α_i + β_j + γ_k ≥ 0 on the six permutations. Summing over them gives 2(Σα + Σβ + Σγ) = 0, so all six weights vanish and μ fixes P. Lemma B1 applies.
* **0 is not in the closures.** A closed orbit of a nonzero vector does not contain 0. ∎

*Proof of Theorem B.*

* **π(E₀) lies on a curve.** By the source note's Step 1, X = closure(G·E₀) = closure(H·E₀); scalars in each factor preserve E₀. The weight lemma (its Step 2) is a polynomial identity valid over any infinite field: every homogeneous H-invariant F of degree 3k satisfies F|_{E₀} = F(Z₀)·m^{k/2} for k even and F|_{E₀} = 0 for k odd. Let z ∈ E₀.
  * If m(z) = 0, every invariant of positive degree vanishes at z, so π(z) = π(0).
  * If m(z) ≠ 0, choose s with s⁶ = m(z). Then F(z) = F(sZ₀) for every homogeneous F, so π(z) = π(sZ₀).

  Hence π(E₀) ⊂ φ(𝔸¹), where φ(s) = π(sZ₀).
* **The curve is closed.** φ(𝔸¹) is closed: φ is constant, or K[s] is finite over the image of K[V]^H, and finite morphisms are closed.
* **U₃ would share invariants with a multiple of Z₀.** If U₃ ∈ X, then π(U₃) ∈ closure(π(H·E₀)) ⊂ φ(𝔸¹). So π(U₃) = π(sZ₀) for some s ∈ K. By Lemma B2 and (I1), π(U₃) ≠ π(0), so s ≠ 0.
* **So the orbits coincide.** H·U₃ and H·sZ₀ are closed (Lemma B2) and have the same image under π, so by (I1) they coincide. Thus Z₀ ∈ G·U₃.
* **Contradiction.** The mode-3 slice space of Z₀ contains no rank-one matrix, by the minor computation in the source note's Remark, which works in every characteristic. The slice space of every element of G·U₃ is spanned by rank-one matrices. ∎

**Remarks.**

* The proof makes the source note's characteristic-0 Kempf–Ness remark work in every characteristic. It needs no explicit invariant, so the vanishing I₆(U₃) ≡ J(U₃) ≡ 0 mod 3 is irrelevant.
* Corollary 2 of the source note (Q̲(T_G) = ν(G) when the nontrivial factor-critical part is one factor-critical graph or exactly two triangles, and τ(G[C]) = |C|/2) now holds over every algebraically closed field.

## 3. Q15c: W^{⊕k} for k ≥ 3, border (OPEN)

What carries over:

* Step 1 extends: Q̲(W^{⊕k}) ≥ k+1 ⟺ U_{k+1} ∈ closure(H·E₀^{(k)}), where E₀^{(k)} ⊂ (K^{k+1})^{⊗3} is the sum of the affine tangent spaces of the Segre variety at e_t⊗e_t⊗e_t, for t = 1, …, k.
* Lemma B1 shows H·U_{k+1} is closed in every characteristic, with the same proof.
* So Q̲(W^{⊕k}) = k ⟺ π(U_{k+1}) ∉ closure(π(E₀^{(k)})).

Where it stops:

* For k ≥ 3 the torus-invariant monomials on E₀^{(k)} are no longer a single monomial, so π(E₀^{(k)}) is not a curve.
* The exact argument of §1 does not transfer. In a degeneration S_ε ≡ U_{k+1} (mod ε), the cell with a nonzero (i,i,i)-contribution need not have reduced normalised vectors that are nonzero at i.

Precisely: the missing step is a proof that, for every z ∈ E₀^{(k)}, U_{k+1} ∉ closure(G·z), together with closedness of π(E₀^{(k)}).

## 4. Q14b: the deletion method does not prove TM for tight supports (negative observation)

Theorem A's induction applies to any support if one can always choose a pair of modes well. Precisely, it would prove Q ≤ ν(Φ) for a tight Φ if the following lemma held:

**Lemma L (for each φ ∈ Φ).** There are two modes j ≠ j′ with ν({ψ : ψ_j ≠ φ_j, ψ_{j′} ≠ φ_{j′}}) < ν(Φ).

More weakly, it would suffice that the recursion bound R(Φ) ≤ ν(Φ), where R(∅) = 0 and R(Φ) = 1 + max_φ min_{j≠j′} R(Φ minus the elements meeting φ in mode j or j′).

Both fail for tight supports. The programs `tm_lemma_random.cpp` and `tm_R_check.cpp` take subsets of {α+β+γ = 0} for injective integer weights, so the supports are tight by construction. They find supports in [5]³ where Lemma L fails. Examples with ν = 3 and R = 4 are

  {124, 442, 023, 213, 312, 410, 143, 401, 334, 204} and {354, 432, 511, 552, 115, 441, 340, 535, 050, 151}.

So corank-one deletion alone cannot prove exact TM for tight supports; some global input is needed. This is data from a program, not a hand-proved statement. For [3]³ the program found no failure among 68,148 tight supports.

## 5. Q11a: rank_ℚ ≤ 4 on the smooth stratum is decidable given (H) (CONDITIONAL)

**Hypothesis (H).** There is an algorithm that, given a smooth plane cubic C over ℚ, decides whether C(ℚ) = ∅. If C(ℚ) ≠ ∅, it also decides whether C(ℚ) is finite, and if so lists it.

(H) follows from finiteness of Ш(E/ℚ) for E = Jac C. Combining point search with p^m-descents and the Cassels–Tate pairing computes rank E(ℚ) and decides triviality of the class of C in H¹(ℚ, E). Torsion is computable unconditionally (Nagell–Lutz).

**Theorem C (CONDITIONAL on (H)).** There is an algorithm that decides, for a concise T ∈ ℚ³⊗ℚ³⊗ℚ³ whose mode-3 determinant cubic C is smooth, whether rank_ℚ T ≤ 4.

*Proof.* We use Lemmas A–D of the source note, BorderSubrankOfWPlusWAndRationalRankBarriers.md, Q11; they are stated there for an arbitrary smooth cubic. Group-law statements are read as divisor-class statements on C, so no rational flex is needed.

1. **No rational point.** If C(ℚ) = ∅, answer no. A ℚ-decomposition gives four pairwise non-proportional rational lines (Lemma A(i)), and their vertex v₁₂ is a rational point on C (Lemma A(iii)).
2. **The class N.** Otherwise compute N = F − H ∈ Pic⁰(C)(ℚ), where F is the class of the right-kernel map z ↦ ker T(z) on C. This is effective divisor arithmetic. If 2N ≠ 0 or N = 0, answer no; by Lemma B(a) even the ℚ̄-rank exceeds 4.
3. **Search for a configuration.** Now N is a nonzero rational 2-torsion class. For q₁, q₂ ∈ C(ℚ), define rational points:
   * p, the third intersection of the line q₁q₂ with C (tangent if q₁ = q₂);
   * r₁ and r₂, with r₁ − q₂ ∼ N and r₂ − q₁ ∼ N;
   * s, the third intersection of the line q₁r₁ with C.

   Call (q₁, q₂) *good* if the lines ℓ₁ = pq₁q₂, ℓ₂ = pr₁r₂, ℓ₃ = q₁r₁s and ℓ₄ = q₂r₂s are four distinct lines, no three concurrent. This is the configuration of Lemma B(b). Then:
   * **(⇐)** For good (q₁, q₂), no four of the six vertices are collinear: a fourth vertex on ℓ_i would make three lines concurrent. So Lemma C gives T′ over ℚ with det T′ = C, rank_ℚ T′ ≤ 4 and N(T′) = N. Lemma D gives T ≅ T′ over ℚ.
   * **(⇒)** Suppose T has a ℚ-decomposition. Its configuration has rational vertices on C and class N (Lemma B(a)). Put q₁ = v₁₃ and q₂ = v₁₄. The collinearities give p = v₁₂, r₁ − q₂ ∼ N, r₂ − q₁ ∼ N and s = v₃₄, so the decomposition is the configuration attached to (q₁, q₂). Lemma C does not have to be applied in this direction.

   So rank_ℚ T ≤ 4 ⟺ a decomposition exists ⟺ some configuration attached to (q₁, q₂) ∈ C(ℚ)² comes from a decomposition. A good pair suffices, and every decomposition gives such a pair.
4. **Decide existence of a good pair.**
   * Over ℚ̄, the good pairs form a nonempty Zariski-open subset of C×C. For generic q₁, q₂ the six points are distinct translates, the lines are distinct, and ℓ₁∩ℓ₂ = p does not lie on ℓ₃.
   * If C(ℚ) is infinite, C(ℚ)² is Zariski dense in C×C and contains a good pair: answer yes.
   * If C(ℚ) is finite, (H) lists it; answer yes iff some pair in C(ℚ)² is good. No further case arises: in a decomposition no three of the lines are concurrent. If ℓ₁, ℓ₂, ℓ₃ met at v, then v = v₁₂ = v₁₃ = v₂₃, and by Lemma A(iii) each of the three lines would meet C at v with multiplicity ≥ 2. So all three would be the tangent at the smooth point v. Hence the pair attached to any decomposition is good, and (⇒) lands in the good pairs.

Each step is effective given (H). ∎

**Consequences.**

* Theorem 3 of the source note (torsion ℤ/2) is the special case in which finiteness of C(ℚ) forces every decomposition to be degenerate.
* With (H) the r = 4 barrier on the smooth stratum is no worse than the Mordell–Weil problem. Undecidability at r = 4 would have to come from the singular strata, or would contradict finiteness of Ш.

## 6. Q11b and Q12 (OPEN)

**Singular strata (Q11b).** Two cases remain.

* **det T(z) ≡ 0.** By the classification of 3-dimensional spaces of 3×3 matrices of bounded rank 2 (Atkinson; Eisenbud–Harris), a concise such T has one of two kinds of slice space.
  * It is ℚ̄-equivalent to the skew-symmetric matrices. Then the ℚ̄-rank is 5 and rank_ℚ > 4.
  * It is a compression space {M : M(V₁) ⊂ W₁} with dim V₁ = 2 and dim W₁ = 1. V₁ and W₁ are unique, hence Galois-stable and rational. In ℚ-bases T = e₃⊗X + Y⊗e₃, with the e₃'s in modes 1 and 2. Deciding rank_ℚ ≤ 4 here is a question about rational Kronecker pencils. We did not finish it.
* **C singular but nonzero.** The generalised Jacobian is G_a, a split or nonsplit torus, or a degenerate case. Its rational smooth points are Zariski dense, so a density argument of the kind in step 4 should go through. The missing step is an analogue of Lemmas B–D (Beauville's classification and descent) for determinantal representations of singular cubics, whose cokernel sheaves need not be locally free.

**Q12.** No undecidable value of r is known below the source's r = ℓ+3 construction. Theorem C shows that, conditionally on (H), the smooth stratum at r = 4 is decidable. The undecidable side would need a Diophantine encoding inside a 3-dimensional slice space, which we do not have.

## What is new relative to the sources

1. Theorem A: Q_K(T) = ν(supp T) for privately coordinated supports over every field, hence Q(T_G) = ν(G) for all graphs and Q(W^{⊕k}) = k. The sources had only k = 2 (Theorem 3 of HalfSliceSubrankBound.md) and stated even the exact form of TM as open.
2. Theorem B: Q̲(W ⊕ W) = 2 in characteristic 3, so in every characteristic, by a characteristic-free closed-orbit argument (Lemma B1). The source needed characteristic ≠ 3.
3. Theorem C: conditional decidability of rank_ℚ ≤ 4 on the smooth stratum, extending the source's one-family reduction to a full decision procedure.
4. Negative observation on Lemma L: corank-one deletion cannot prove TM for general tight supports.

## Sanity checks

All are C++ (`g++ -O2 -std=c++17`), run in under two minutes, and are not part of any proof.

* `tm_recursion.cpp`: exhaustive over the 972 maximal tight sets in [3]³ (weights in [−5, 5]) and all 68,148 of their subsets. Lemma L and R ≤ ν hold in all of them.
* `tm_lemma_random.cpp`: random tight supports in [5]³ and [6]³. Lemma L fails in 6,546 of 199,993 and 3,757 of 100,000 cases respectively.
* `tm_R_check.cpp`: ν = 3 and R = 4 on the two supports quoted in §4, and on {011, 040, 403, 121, 301, 143, 422, 342, 024, 100, 112}.
* Theorem A on W, W ⊕ W and the parity cube: consistent with Theorem 3 of HalfSliceSubrankBound.md and with Q(parity cube) = 2.

## Questions that remain open

1. Is Q̲(W^{⊕k}) = k for k ≥ 3? Equivalently, is π(U_{k+1}) ∉ closure(π(E₀^{(k)})) for the SL_{k+1}³-quotient π? More generally, is Q̲(T_G) = ν(G) for all graphs? The exact version is now proved.
2. Exact TM: is Q_K(T) ≤ ν(supp T) for every tight support? Deletion alone fails by §4.
3. Is rank_ℚ ≤ 4 decidable on concise 3×3×3 tensors with singular or identically vanishing determinant cubic? The cases left are the compression-space pencils and the singular-cubic determinantal representations.
4. Is rank_ℚ ≤ 4 decidable on the smooth stratum without hypothesis (H)?
5. Least r with rank_ℚ ≤ r undecidable.

Authored by AI; not verified by humans.
