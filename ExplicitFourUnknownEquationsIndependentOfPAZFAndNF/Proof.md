# Proof: explicit Diophantine equations with few unknowns that PA, ZF and NF cannot settle

## 0. Conventions

**Theories.** T ranges over consistent theories with a computably enumerable axiom set that interpret Robinson's Q, with the arithmetic sentences of this note read through that interpretation. Examples: PA, EFA, PRA, ZF, ZFC, NBG, NF, Mac, Z₂. Two standard facts are used.

- (Σ1) T proves every true Σ⁰₁ sentence (Q is Σ⁰₁-complete, and an interpretation transports proofs).
- (Sound) T is *Σ⁰₁-sound* if every Σ⁰₁ sentence it proves is true. This is the hypothesis used by the bbchallenge wiki for the "does not halt" side, and it is implied by arithmetic soundness. It is not implied by consistency.

**Equations.** For R ∈ {ℕ, ℤ, ℚ} and P ∈ ℤ[x₁, …, x_ν], Solv_R(P) is the Σ⁰₁ sentence "P has a zero in R^ν" (for ℚ, quantify over numerator and denominator codes). The *unknown count* of P is ν. Parameters are substituted numerals and are not counted. This matches the convention of the undecidability table of the ℤℚ Diophantine Project ("existential unknowns only").

**Explicit.** A polynomial is *explicit* if a fixed algorithm, with no input, prints its coefficient list, and the correctness proof shows that this particular list has the stated property. A polynomial is only *ineffectively given* if the proof shows that some member of a computable list works without saying which. An ineffective constant in a correctness proof is harmless for explicitness as long as the construction does not use its value.

**T-independent.** P is T-independent over R if T proves neither Solv_R(P) nor ¬Solv_R(P).

## 1. Named inputs

- **[SX]** Z.-W. Sun and J. Xie, *On Hilbert's tenth problem with 4 or 5 unknowns*, Hexagon 2612.00568. Theorem 1.1: for every c.e. A ⊆ ℕ there are P_A ∈ ℤ[a, w, x, y, z] and Q_A ∈ ℤ[a, w, x, y, z, t] with, for every a ∈ ℕ,
  a ∈ A ⇔ ∃ (w, x, y, z) ∈ ℕ⁴ P_A(a, ·) = 0 ⇔ ∃ (w, x, y, z, t) ∈ ℤ⁵ Q_A(a, ·) = 0.
  Proposition 9.3: from any fixed F ∈ ℤ[a, Z₁, …, Z_m] one *effectively constructs* P_F and Q_F with these properties for A = {a : ∃ Z ∈ ℕ^m F(a, Z) = 0}. We read §9.5: the constants B₀, T, K, M, A_seed are chosen in a stated order as "sufficiently large" for divisibility and size conditions that are checked by finite computation on the fixed layout, and the paper states that every cutoff is effective. No constant of unknown value enters the polynomial.
- **[J]** J. P. Jones, *Universal Diophantine equation*, J. Symbolic Logic 47 (1982). Explicit universal polynomials over ℕ with (unknowns, degree) = (9, 1.6·10⁴⁵) and (58, 4).
- **[CM]** M. Carl and B. Z. Moroz, *On a Diophantine representation of the predicate of provability*, MPI preprint 2006/129, Zap. Nauchn. Sem. POMI 407 (2012). Theorem 1: an explicit F(v, z) with L(z) = 4,384,552 integer unknowns representing the theorems of the pure predicate calculus with one binary letter, hence (via the finite axiomatisation of NBG) an explicit equation whose insolubility in ℤ is equivalent to Con(NBG).
- **[S27]** Z.-W. Sun, *27 unknowns for Hilbert's tenth problem over the rationals*, arXiv:2610.20691v5, used through the statements (S1)–(S5) and Remark 3.3 of our package HilbertTenthOverQIsManyOneCompleteWithTwentySevenUnknowns (sha 2ad3df2): a computable query map (a, N) ↦ q(a, N) ∈ ℤ[x₁, …, x₂₇]; completeness (a ∈ A ⇒ q(a, N) solvable over ℚ for every N ≥ 1); soundness above an ineffective cutoff τ(a) ≤ c·S_Q(a); and monotonicity (q(a, N′) solvable ⇒ q(a, N) solvable for N ≤ N′). [S27] uses Bhargava–Burungale (arXiv:2611.16130) and further preprint inputs listed there.
- **[T87]** Theorem 2.1 of our package ManyOneHilbertTenthOverQWithEightyThreeUnknowns (sha 8236f45): if ℤ is Diophantine in a formally real field K with k unknowns, then for every c.e. A there is G_A ∈ ℤ[a, u₁, …, u_{4k+7}] with a ∈ A ⇔ ∃ u ∈ K^{4k+7} G_A(a, u) = 0, and G_A is obtained from P_A and the defining polynomial by an explicit substitution.
- **[B21]** The specified 21-variable literal definition of ℤ in ℚ (input included, so k = 20 existential unknowns) recorded in the J. Brox improvements repository of the ℤℚ Diophantine Project, README of 11 December 2026, under its retained arithmetic inputs.

## 2. The diagonal construction needs only the truth of the representation theorem

**Lemma 2.1 (Davis diagonal, uniform form).** Let R ∈ {ℕ, ℤ, ℚ} and let D(a, x) ∈ ℤ[a, x₁, …, x_ν] satisfy, for a fixed c.e. set U ⊆ ℕ and all a ∈ ℕ,

a ∈ U ⇔ ∃ x ∈ R^ν D(a, x) = 0,   (∗)

where U = {⟨e, n⟩ : n ∈ W_e} is the universal c.e. set (⟨·,·⟩ the Cantor pairing). For a consistent c.e. T interpreting Q put

B_T = {n ∈ ℕ : T ⊢ ¬Solv_R(D(⟨n, n⟩, ·))},

let b be a c.e. index of B_T, computed from an index of the axioms of T, and put P_T(x) = D(⟨b, b⟩, x) ∈ ℤ[x₁, …, x_ν]. Then:

1. Solv_R(P_T) ⇔ T is inconsistent.
2. T ⊬ ¬Solv_R(P_T).
3. If T is Σ⁰₁-sound, T ⊬ Solv_R(P_T). So P_T is T-independent over R.
4. If D is explicit, so is P_T.

T is *not* required to prove (∗).

*Proof.* B_T is c.e. because the axioms of T are, so b exists and is computable from an index of T by the s-m-n theorem. By (∗) and the definition of U,

Solv_R(P_T) ⇔ ⟨b, b⟩ ∈ U ⇔ b ∈ W_b = B_T ⇔ T ⊢ ¬Solv_R(P_T).   (†)

(1) If T is inconsistent, T proves every sentence, so b ∈ B_T and P_T is solvable by (†). If P_T is solvable, then T ⊢ ¬Solv_R(P_T) by (†), while Solv_R(P_T) is a true Σ⁰₁ sentence, so T proves it by (Σ1). Hence T is inconsistent.
(2) If T ⊢ ¬Solv_R(P_T), then by (†) P_T is solvable, and by (1) T is inconsistent.
(3) T is consistent, so P_T is unsolvable by (1) and Solv_R(P_T) is a false Σ⁰₁ sentence. A Σ⁰₁-sound T does not prove it.
(4) b is a numeral computed by a fixed algorithm from an index of T, and P_T is D with the numeral ⟨b, b⟩ substituted. ∎

**Remark 2.2.** This is the argument of M. Davis (Amer. Math. Monthly 80 (1973), §8, "corresponding to any given consistent axiomatization … one can effectively find a Diophantine equation …"). We use it in uniform form so that the unknown count is exactly that of D. The point for the record question is clause "T is not required to prove (∗)": the independence of P_T needs only that the representation theorem behind D is *true*. Proving the theorem inside T matters only for the stronger statement T ⊢ (Con(T) ↔ ¬Solv_R(P_T)), treated in §4.

## 3. Unknown counts over ℕ and ℤ

**Theorem 3.1.** For every consistent c.e. T interpreting Q there are explicit P_T ∈ ℤ[w, x, y, z] and Q_T ∈ ℤ[w, x, y, z, t] such that

- P_T has a zero in ℕ⁴ ⇔ Q_T has a zero in ℤ⁵ ⇔ T is inconsistent;
- T proves neither "P_T has no zero in ℕ⁴" nor "Q_T has no zero in ℤ⁵";
- if T is Σ⁰₁-sound, T does not prove that they have zeros either.

In particular this holds for T = PA, ZF (equivalently ZFC, NBG) and NF, with Σ⁰₁-soundness of PA and ZF standard, and Con(NF) by Holmes–Wilshaw for the "unsolvable" side.

*Proof.* Fix an explicit F_U(a, Z) with U = {a : ∃ Z ∈ ℕ^m F_U(a, Z) = 0} (Jones [J] gives one with m = 9). Proposition 9.3 of [SX] constructs, by a fixed algorithm, P_{F_U} with (∗) over ℕ with ν = 4 and Q_{F_U} with (∗) over ℤ with ν = 5. Apply Lemma 2.1 with D = P_{F_U}, R = ℕ and with D = Q_{F_U}, R = ℤ. (The two diagonal indices b may differ; both are computed from T.) ∎

**Corollary 3.2 (mixed domain).** The same holds with three integer and one natural unknown, (h, x, ξ, t) ∈ ℤ³ × ℕ, from the first form of [SX] Proposition 9.3.

**Comparison.** The explicit Con(NBG)-equation of Carl–Moroz [CM] has 4,384,552 integer unknowns. The Matiyasevich–Jones universal polynomial gives 9 natural unknowns (and 2·9 + 2 = 20, or Sun's 11, over ℤ). Theorem 3.1 gives 4 over ℕ and 5 over ℤ, on the named input [SX].

## 4. Provable equivalence with Con(T)

**Proposition 4.1.** Let T ⊇ EFA (in the sense of interpretation) prove the instance of (∗) at a = ⟨b, b⟩ for D = P_{F_U}, in both directions. Then T ⊢ Con(T) ↔ ¬Solv_ℕ(P_T).

*Proof.* Inside T: by (∗), Solv(P_T) ↔ ⟨b, b⟩ ∈ U ↔ Prov_T(¬Solv(P_T)). If Solv(P_T), formalised Σ⁰₁-completeness (provable in EFA) gives Prov_T(Solv(P_T)), so ¬Con(T). If ¬Con(T), then Prov_T of everything, so Solv(P_T). ∎

ZF proves [SX] (the paper is ordinary mathematics, including the strong-approximation theorem of Cao–Huang it uses; the statement is arithmetic, so ZFC and ZF agree by Shoenfield absoluteness). So for T = ZF, ZFC, NBG the 4- and 5-unknown equations are ZF-provably equivalent to ¬Con(ZF). Whether PA, or NF through its Frege arithmetic, proves [SX] is open; [SX] §8 uses arithmetic purity of strong approximation for semisimple groups, whose formalisation in PA has not been written. For PA the provably-equivalent count therefore stays at the Matiyasevich–Jones 9, *if* one accepts that their elementary Lucas-sequence proof formalises in PA (expected, not written out here). Theorem 3.1 does not need any of this.

## 5. Over ℚ

**Theorem 5.1 (an explicit sequence that is eventually independent, 27 unknowns).** For every consistent c.e. T interpreting Q there is an explicit computable sequence G₁, G₂, … ∈ ℤ[x₁, …, x₂₇] and a number N* ≥ 1 such that

1. G_N has a rational zero for N < N*, and T proves this;
2. G_N has no rational zero for N ≥ N*, and T does not prove this for any N;
3. if T is Σ⁰₁-sound, every G_N with N ≥ N* is T-independent over ℚ;
4. if T is inconsistent, every G_N has a rational zero, so for N ≥ N*, Solv_ℚ(G_N) ⇔ ¬Con(T).

N* is finite but is not computed: it is bounded by the ineffective constant of [S27].

*Proof.* Let q be the [S27] query map for the universal set U (with Q the Sun–Xie ℤ⁵ polynomial of U, fixed once). Put B_T = {n : ∃ N ≥ 1, T ⊢ ¬Solv_ℚ(q(⟨n, n⟩, N))}, c.e., with index b, and G_N = q(⟨b, b⟩, N). G_N is computable from (T, N) and the construction of q does not use the ineffective constant ((S1) of the 27-unknown package).

Suppose T ⊢ ¬Solv_ℚ(G_N) for some N. Then b ∈ B_T, so ⟨b, b⟩ ∈ U, and by completeness G_N is solvable. Then T proves Solv_ℚ(G_N) by (Σ1) and is inconsistent. So for consistent T no G_N is provably unsolvable, b ∉ B_T and ⟨b, b⟩ ∉ U. By soundness G_N is unsolvable for N ≥ τ(⟨b, b⟩). By monotonicity the set of N with G_N solvable is an initial segment [1, N*), with N* ≤ τ(⟨b, b⟩). Each solvable G_N is provably solvable by (Σ1). This gives (1)–(2), and (3) follows from Σ⁰₁-soundness. For (4), an inconsistent T proves everything, so B_T = ℕ and completeness makes every G_N solvable. ∎

**Corollary 5.2 (ineffective existence, 27 unknowns).** For every consistent Σ⁰₁-sound c.e. T interpreting Q there is a T-independent G ∈ ℤ[x₁, …, x₂₇] over ℚ. (Take G = G_{N*}. It also follows from Turing undecidability of HTP_27(ℚ) alone: {G : T ⊢ ¬Solv_ℚ(G)} is c.e. and contained in the unsolvable instances, so it cannot exhaust them.)

**Theorem 5.3 (fully explicit over ℚ).** Let k be the number of existential unknowns of an explicit Diophantine definition of ℤ in ℚ. Then for every consistent c.e. T interpreting Q there is an explicit G_T ∈ ℤ[u₁, …, u_{4k+7}] with Solv_ℚ(G_T) ⇔ ¬Con(T) and T ⊬ ¬Solv_ℚ(G_T) (and T ⊬ Solv_ℚ(G_T) if T is Σ⁰₁-sound). With the specified definition [B21], k = 20 and 4k + 7 = 87.

*Proof.* [T87] applied to the explicit ℕ⁴-type source P_{F_U} gives an explicit D = G_U with (∗) over ℚ and ν = 4k + 7. Apply Lemma 2.1. ∎

Any *uniform* explicit transfer from a c.e. source with n rational unknowns gives n here by the same argument. The specified undecidability rows of the J. Brox table (49 with a computable fixed anchor, 50 with specified independent poles) would give 49 if those transfers are uniform in the source instance. We did not check uniformity, so we record 87 as the count we verified and 49 as conditional on that check.

## 6. Lower bounds: where independence cannot occur

**Proposition 6.1 (one unknown).** For every P ∈ ℤ[x], EFA decides Solv_R(P) for R = ℕ, ℤ, ℚ. So no one-unknown equation is T-independent for any T ⊇ EFA.

*Proof.* If P = 0 or P(0) = 0, then 0 is a zero in every R. Otherwise write P = Σ_{i=0}^{d} a_i x^i with a_0 ≠ 0 ≠ a_d. A rational zero r/s in lowest terms satisfies r | a_0 and s | a_d (rational root theorem, provable in EFA), and integer zeros are the case s = 1. EFA checks the finitely many candidates by explicit computation, and the divisibility argument proves that there are no others. ∎

**Proposition 6.2 (degree two).** Let T prove the decidability theorem for single quadratic equations over ℤ (C. L. Siegel; F. Grunewald and D. Segal, *How to solve a quadratic equation in integers*, Math. Proc. Cambridge Philos. Soc. 89 (1981)) in the form "the algorithm halts on every input and answers correctly". Then T decides Solv_ℤ(P) for every P of degree ≤ 2. The same holds over ℚ with the Hasse–Minkowski theorem. ZF proves both theorems, so no equation of degree ≤ 2 over ℤ or ℚ is ZF-independent.

*Proof.* Run the algorithm on P. It halts with answer α after s steps. The halting computation is a true Σ⁰₁ fact, so T proves it, and T proves the correctness theorem, so T proves Solv(P) or ¬Solv(P) according to α. ∎

**Summary of the frontier.** Write ν_R(T) for the least number of unknowns of a T-independent equation over R, and δ_R(T) for the least degree.

| R | ν_R(ZF) | explicit witness | δ_R(ZF) |
|---|---|---|---|
| ℕ | 2 ≤ ν ≤ 4 | 4 (Thm 3.1) | ≤ 4: degree 4 with 58 unknowns via [J] and Lemma 2.1; degrees 2 and 3 over ℕ not settled here |
| ℤ | 2 ≤ ν ≤ 5 | 5 (Thm 3.1) | ≥ 3 (Prop 6.2); 4 attained by Skolem's reduction; 3 open |
| ℚ | 2 ≤ ν ≤ 27 | 87 (Thm 5.3); eventually explicit 27 (Thm 5.1) | ≥ 3 (Prop 6.2); 4 attained by any uniform quartic transfer (the ℤℚ table lists 540 for a specified quartic) |

Two unknowns over ℤ or ℚ is a statement about integral or rational points on plane curves. Independence with two unknowns would require, for each T, a curve family on which T cannot settle point existence. This is open in both directions. Effective Mordell over ℚ would give ν_ℚ(ZF) ≥ 3 if ZF proves it.

## 7. Diophantine Busy Beaver and the bbchallenge thresholds

Define, for ν ≥ 1 and height H (sum of absolute values of coefficients plus total degree),

Σ_ν(H) = max over P ∈ ℤ[x₁, …, x_ν] of height ≤ H that have a zero in ℕ^ν, of the least max-norm of such a zero.

Σ_ν is the Diophantine analogue of BB. Let H_ν(T) be the least H such that T does not prove "Σ_ν(H) ≤ s" for any numeral s.

**Proposition 7.1.** If T is consistent, H_4(T) ≤ height(P_T) for the explicit P_T of Theorem 3.1.

*Proof.* Let H = height(P_T) and suppose T ⊢ Σ_4(H) ≤ s. P_T is unsolvable by Theorem 3.1. So T proves, by finitely many true Δ⁰₀ computations, that P_T has no zero of max-norm ≤ s. With the assumed bound, T proves ¬Solv_ℕ(P_T), contradicting Theorem 3.1(2). ∎

The same holds with ℤ, 5 unknowns and Q_T. Proposition 7.1 is the Diophantine counterpart of the bbchallenge statement "T cannot prove BB(k) ≤ b". It needs only consistency of T, not Σ⁰₁-soundness, and only the truth of [SX]. A size comparison with the 132/141/159-state machines would need the coefficient size of the [SX] polynomial, which nobody has evaluated, so no numerical comparison is claimed.

**Proposition 7.2 (from machines to equations).** If M is a k-state machine with EFA ⊢ (M halts ↔ ¬Con(T)) (for example the PA141, ZF159 or NF132 machine of the busy-beaver repository, under the hypotheses stated there), then [SX] applied to the c.e. set {0 : M halts} gives an explicit P_M ∈ ℤ[w, x, y, z] with Solv_ℕ(P_M) ⇔ ¬Con(T). If T proves [SX] at this instance, then T ⊢ Con(T) ↔ ¬Solv_ℕ(P_M), and P_M is T-independent by Gödel's second theorem.

*Proof.* Immediate from [SX] Theorem 1.1 and Proposition 4.1's argument. ∎

So the machines transfer to four-unknown equations, but provable equivalence costs a formalisation of [SX] in T. Lemma 2.1 avoids that cost for plain independence. This is the exact trade-off between the two routes.
