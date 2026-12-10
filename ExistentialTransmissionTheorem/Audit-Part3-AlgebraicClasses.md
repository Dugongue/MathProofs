# Audit of Section 5 (algebraic classes): Theorems 5.1, 5.2, 5.3

Scope: Theorems 5.1, 5.2 and 5.3 of the Existential Transmission Theorem package, the remark after Theorem 5.2, open question Q1 of the README, and the part of the outside summary that concerns semigroups. The cited results were checked against the sources where possible.

Conventions used below. D(A) means the Diophantine problem of A **with constants from A**: decide whether a finite conjunction of equations with coefficients in A has a solution. For finitely generated A, coefficients from a fixed finite generating set are enough. "e-interpretation" means an interpretation in which every defining formula is the projection of the solution set of a finite system of equations, with constants allowed. This is Definitions 2.4–2.5 of Garreta–Miasnikov–Ovchinnikov (GMO, arXiv 1805.02573). An e-interpretation is a disjunction-free pe-interpretation.

Sources read at the source: GMO 1805.02573 (Theorems 1.1, 1.3, 2.14, 2.17, Definitions 2.4–2.5, Lemma 2.12, Lemma 4.1, Theorems 4.2, 4.3, 4.6, Lemma 4.4, and the Appendix proof of Theorem 2.17). Koymans–Pagano 2412.01768 (Theorems 1.1 and 1.2). Garreta–Miasnikov–Ovchinnikov, *Diophantine problems in solvable groups*, arXiv 1805.04085 (Lemma 4.1, Theorems 4.6, 4.7, 4.13, Corollary 4.14). Demeyer, arXiv 0807.1970 (introduction).

Not read at the source: Eisenträger's thesis (Theorem 7.1); it was not retrievable, so only GMO's restatement (their Theorem 2.14) and GMO's own proof of the stronger Theorem 2.17 were checked. Also not read: Demeyer, Invent. Math. 170 (2007), known only through the author's own summary in 0807.1970. Rédei's theorem, Eilenberg–Schützenberger (J. Algebra 13, 1969), Taĭclin, Ershov, Shlapentokh and Kharlampovich–López–Miasnikov are known only as cited.

## Verdict table

| # | Statement | Verdict | One-line reason |
|---|---|---|---|
| 1 | Thm 5.1 (1) ⇔ (2): D(A) undecidable ⇔ A² infinite | VERIFIED | GMO Thm 1.1 / 4.3 read at source. The decidability half was re-derived. The undecidability half is GMO plus Koymans–Pagano Thm 1.2. |
| 2 | Thm 5.1 (2) ⇒ (4): A pe-interprets (Z, +, ×) | VERIFIED, can be strengthened | The interpretation is in fact an e-interpretation (disjunction-free), so D(Z) ≤_m D(A) and D(A) is Σ⁰₁-complete. |
| 3 | Thm 5.1 (3) ⇒ (1) via Theorem 1(b) | GAP-REPAIRED | Theorem 1(b) reduces to Th_∃+(A), not to D(A). Repair: Th_∃+(A) ≤_dtt D(A) holds in every structure. |
| 4 | Thm 5.1 (4) ⇔ (5), (4) ⇒ (3) | VERIFIED-MODULO | Rests on Theorem 2, which is audited separately. (4) ⇒ (3) is trivial. |
| 5 | Implicit convention for D(A) | OVERCLAIM (wording) | D(A) is undefined in the package. Without constants, every system over a ring has the zero solution and D(A) is trivial. "With constants" must be stated. |
| 6 | GMO e-interpretations are disjunction-free | VERIFIED-AT-SOURCE | GMO Defs 2.4–2.5 use finite conjunctions of equations only. |
| 7 | The dividing line is "A² infinite" | VERIFIED-AT-SOURCE | GMO §2.3 defines A² as the additive span of all products. For rings that are finitely generated as abelian groups this is equivalent to there being infinitely many products (§1.4). |
| 8 | Thm 5.2 as worded: "D(A) undecidable ⇔ A² infinite ⇔ A pe-interprets an infinite finitely generated ring" | FALSE (wording) | A = (Z, +, zero multiplication) is a finitely generated commutative ring. It pe-interprets itself, an infinite finitely generated ring, yet D(A) is decidable. Corrected form: "…an infinite finitely generated **commutative unital** ring". |
| 9 | Thm 5.2: A² infinite ⇒ D(A) undecidable | VERIFIED | GMO Thm 1.3 (= 4.6) for the non-unital case and Thm 2.17 for the unital case, read at source, together with Koymans–Pagano Thm 1.1. |
| 10 | Thm 5.2: A² finite ⇒ D(A) decidable | VERIFIED | A = ΣZgᵢ + A² is a finitely generated abelian group, and GMO Thm 1.1 applies. Re-derived. |
| 11 | Attribution "Eisenträger's theorem as restated in GMO Theorem 2.17" | OVERCLAIM (attribution) | GMO 2.17 is GMO's own *strengthening*, proved in their Appendix. Eisenträger's Thm 7.1 (GMO 2.14) gives only a reduction, not an e-interpretation. Cite GMO 2.17 for the interpretation. |
| 12 | Remark after Thm 5.2 and README Q1: the (Z, +, ×) form needs a positive answer to "does F_p[t] pe-interpret (Z, +, ×)?" | GAP-REPAIRED (Q1 is answered) | Yes. By Demeyer (Invent. Math. 2007) every r.e. subset of F_q[t]^k is Diophantine, so F_p[t] e-interprets (N, +, ×). The (Z, +, ×) form of Thm 5.2 holds for **every** finitely generated commutative ring (Theorem A below). |
| 13 | Thm 5.3: f.g. commutative monoids have a decidable theory and fail the keys | VERIFIED-MODULO; PRIOR ART | Rédei plus Eilenberg–Schützenberger give interpretability in (N, +). This is folklore, usually credited to Taĭclin. The conclusion "interprets no infinite ring whose theory is undecidable" is weaker than what holds (§1.6). |
| 14 | Extension of Thm 5.3 to f.g. commutative **semigroups** | VERIFIED (new, routine) | Adjoin an identity. The congruence extends to N^k (§1.6). |
| 15 | Outside summary: f.g. commutative semigroups are an "exact tame class" where "undecidable ⇔ interprets an infinite f.g. ring" holds | OVERCLAIM | True only vacuously: in that class both sides are always false. The non-vacuous exact classes are the ring classes of Thms 5.1–5.2, and f.g. nilpotent groups (Theorem B). |
| 16 | Novelty of Thms 5.1 and 5.2 | PRIOR ART | (1) ⇔ (2) is GMO Thm 1.1 / 1.3 / 2.17 made unconditional by Koymans–Pagano. The unital case of 5.2 is Koymans–Pagano Thm 1.1 verbatim. What is new is only the addition of the equivalents (4) and (5) through Theorem 2. |

Counts: VERIFIED 6 (rows 1, 2, 6, 7, 9, 10; rows 6 and 7 at source); VERIFIED-MODULO 2 (rows 4, 13); GAP-REPAIRED 2 (rows 3, 12); FALSE (wording) 1 (row 8); OVERCLAIM 3 (rows 5, 11, 15); new extension 1 (row 14); PRIOR ART flags 2 (rows 13, 16).

## 1. Arguments for the non-VERIFIED items

### 1.1 (Row 3) Theorem 5.1, (3) ⇒ (1): from Th_∃+ to D(A)

Theorem 1(b) gives H10(R) ≤_m Th_∃+(A, ā) when A pe-interprets R. The defining formulas of a pe-interpretation may contain ∨. A translated system therefore becomes a pe sentence, which is a finite disjunction of systems, not a single system. So Theorem 1(b) does not by itself give a reduction to D(A).

Repair. In every structure, put a pe sentence in disjunctive normal form ⋁ᵢ ∃x̄ θᵢ, with each θᵢ a conjunction of atoms. It is true iff some θᵢ is solvable. Hence Th_∃+(A, ā) ≤_dtt D(A), a disjunctive truth-table reduction. Conversely D(A) ≤_m Th_∃+(A, ā) (with ā among the constants), because a system is a pe sentence. So D(A) and Th_∃+(A) are always Turing-equivalent, and (3) ⇒ (1) follows: if D(A) were decidable, Th_∃+(A, ā) would be decidable, contradicting Theorem 1(b).

Only the m-degree statement is lost on this route. It is recovered through (1) ⇒ (2) ⇒ (4), where the interpretation of (Z, +, ×) is an e-interpretation. GMO Lemma 2.12 then gives H10(Z) ≤_m D(A), so D(A) is m-complete for Σ⁰₁. (A is computable, so D(A) is c.e.)

This also settles the general question of where pe-interpretations are used to reduce disjunction-free problems in Section 5. Every such use is either an e-interpretation (GMO, Koymans–Pagano, Demeyer, all disjunction-free) or is covered by the dtt reduction above.

### 1.2 (Row 5) The convention for D(A)

The package never defines D(A). Without constants, every finite system of ring equations has the all-zero solution, so D(A) would be trivially decidable and (1) would fail for A = Z. GMO fix the convention explicitly: coefficients range over the whole structure (§2.1.2), and e-interpretations may use any constants (§1). The package's "parameters allowed throughout" must therefore also apply to D(A). For finitely generated A, constants from a finite generating set are equivalent. Every element is then a closed term, which can be introduced as a new variable defined by an equation.

### 1.3 (Row 8) Theorem 5.2 as worded is false

Counterexample. Let A = (Z, +, ·₀) with x ·₀ y = 0. It is associative and commutative. It is finitely generated as a ring, by 1, since a non-unital subring is closed under + and −. Here A² = 0 is finite, and D(A) consists of systems of linear equations over Z, which is decidable via Smith normal form. But A pe-interprets an infinite finitely generated ring, namely itself.

Corrected statement. For a finitely generated associative commutative ring A, unital or not, the following are equivalent: D(A) is undecidable; A² is infinite; A pe-interprets an infinite finitely generated **commutative unital** ring. The proof in the package is correct for this statement. The O it produces is a commutative unital ring, and Theorem 1(b) (through Koymans–Pagano) needs commutativity. Theorem A below gives the sharper form.

### 1.4 (Row 11) Attribution to Eisenträger

GMO's Theorem 2.14 restates Eisenträger's Thm 7.1. It is a statement about undecidability of D(R) and, in characteristic 0 and Krull dimension 1, it is conditional on rings of algebraic integers. GMO state explicitly that their Theorem 2.17 is a "slightly stronger" variant giving an e-interpretation of O in R, and they prove it themselves in the Appendix. The Appendix proof was read: reduction to a domain by the minimal primes of the nilradical; reduction from char 0 and infinite rank to R/pR; reduction to Krull dimension 1; Noether normalisation; and Shlapentokh's Dioph-generation, converted to 1-dimensional e-definitions in GMO Lemma 5.6. No error was found. The package should cite GMO Theorem 2.17 for the interpretation and Eisenträger for the reduction. (A 2020 GMO preprint on finitely generated commutative rings, arXiv 2012.09787, was withdrawn by its authors because Eisenträger's Thm 7.1 already contained the main result. This confirms that the priority for the reduction is Eisenträger's.)

### 1.5 (Row 12) Question Q1 is answered: F_p[t] e-interprets (Z, +, ×)

Demeyer (*Recursively enumerable sets of polynomials over a finite field are Diophantine*, Invent. Math. 170 (2007) 655–670) proved that every r.e. subset of F_q[t]^k is Diophantine over F_q[t], with coefficients in F_q[t]. This was checked through the author's own summary in arXiv 0807.1970, §1: "In characteristic p, it is known for F_q[Z]".

Construction. The sets P = {tⁿ : n ∈ N}, Add = {(tᵃ, tᵇ, t^{a+b})} and Mul = {(tᵃ, tᵇ, t^{ab})} are recursive subsets of F_p[t], F_p[t]³ and F_p[t]³. By Demeyer each is Diophantine, that is, the projection of the solution set of a single polynomial equation. So (P, Add, Mul, =) is an e-interpretation of (N, +, ×) in F_p[t] with constant t. Then (Z, +, ×) is e-interpreted in (N, +, ×) on pairs (a, b) modulo a + b' = a' + b, all by equations. By transitivity (GMO Prop. 2.10), F_p[t] e-interprets (Z, +, ×).

The README's statement "We did not find this question settled in the literature" should be withdrawn.

### 1.6 (Rows 13–15) Theorem 5.3, semigroups, and the outside summary

Re-derivation for monoids. By Rédei's theorem a finitely generated commutative monoid is N^k/≡ with ≡ a finitely generated congruence. By Eilenberg–Schützenberger (1969), every congruence on N^k is a rational, hence semilinear, subset of N^{2k}. A semilinear set is a finite union of sets b + Np₁ + … + Np_r, so it is defined by an existential Presburger formula. Then N^k with ≡ and coordinatewise addition is an interpretation of the monoid in (N, +), so its theory is decidable (Presburger) for each fixed monoid. Uniformity in the presentation is not claimed by the package and is not checked here. The two cited theorems were not re-read (VERIFIED-MODULO). The conclusion that f.g. commutative semigroups have decidable elementary theories is classical and is usually credited to Taĭclin, so it is PRIOR ART.

Extension to semigroups (Row 14). Let S be a finitely generated commutative semigroup with generators g₁, …, g_k. Then S ≅ (N^k ∖ {0})/≡ for a congruence ≡ of the free commutative semigroup. The relation ≡ ∪ {(0, 0)} is a congruence on the monoid N^k: if a ≡ b with a, b ≠ 0, then a + c ≡ b + c for every c, and the pair (0, 0) is trivially compatible. Hence it is semilinear, and S is interpreted in (N, +) on the Presburger-definable domain N^k ∖ {0}. So Theorem 5.3 holds verbatim for finitely generated commutative semigroups.

Stronger conclusion. A structure interpretable in (N, +) is NIP, because Presburger arithmetic is dp-minimal. By Theorem 5.4 it therefore interprets no (Z, +, ×). Every infinite finitely generated commutative unital ring first-order interprets (Z, +, ×), by Theorem A below, since e-interpretations are interpretations. So a finitely generated commutative semigroup interprets **no** infinite finitely generated commutative unital ring at all, not merely "none with undecidable theory". It can interpret infinite rings with zero multiplication, for example Z with ·₀ inside the group Z².

The outside summary (Row 15). In finitely generated commutative semigroups, Th_∃+ is always decidable and no infinite finitely generated commutative unital ring is ever interpreted. So "undecidable ⇔ interprets such a ring" holds there only because both sides are always false. Calling this an "exact tame class where the converse holds" is an overclaim. The classes in which the equivalence is non-vacuous and proved are those of Theorems 5.1 and 5.2 (corrected), and finitely generated nilpotent groups (Theorem B). The NIP part of the summary is outside this section.

## 2. New results

**Theorem A (finitely generated commutative rings, (Z, +, ×) form, every characteristic).** Let A be a finitely generated associative commutative ring, unital or not. The following are equivalent:
1. D(A) is undecidable;
2. D(A) is Σ⁰₁-complete under many-one reductions;
3. Th_∃+(A, ā) is undecidable for some parameters ā;
4. A² is infinite (for unital A: A is infinite);
5. A e-interprets (Z, +, ×), by systems of equations with constants;
6. A pe-interprets an infinite finitely generated commutative unital ring;
7. A satisfies the two keys.

*Proof.* (4) ⇒ (5). If A is unital, GMO Thm 2.17 gives either a ring of algebraic integers O (item 3) or F_p[t] (items 1 and 2), e-interpreted in A. If A is non-unital, GMO Thm 1.3 (= Thm 4.6) gives a ring of integers O of a number field or a global function field, e-interpreted in A. In the function-field case, apply GMO Prop. 5.2 to R = O: O contains F_p[t] and its fraction field is a global function field, so F_p[t] is e-interpretable in O. In the number-field case, Z is Diophantine in O by Koymans–Pagano Thm 1.2, and restricting the ring operations to Z gives an e-interpretation of (Z, +, ×). In the F_p[t] case use §1.5. Then compose (GMO Prop. 2.10).
(5) ⇒ (2). Use MRDP and GMO Lemma 2.12 (e-interpretations give many-one reductions of D). D(A) is c.e. because A is computable: it is a quotient of a polynomial ring over Z, plus a free part in the non-unital case, by an ideal with decidable membership.
(2) ⇒ (1) is trivial. (1) ⇒ (4) is the A² finite case of Theorem 5.2, which was verified.
(1) ⇔ (3) by §1.1.
(5) ⇒ (6), since (Z, +, ×) is such a ring. (6) ⇒ (3) is Theorem 1(b).
(5) ⇔ (7) is Theorem 2, which is audited separately. ∎

This removes the hedge in the remark after Theorem 5.2 and answers README Q1. It also shows that for this class the answer to the Rice question is positive in its strongest form: Σ⁰₁-hardness, undecidability and the two keys all coincide.

**Theorem B (finitely generated nilpotent groups).** Let G be a finitely generated nilpotent group and let D(G) be the problem of deciding systems of group equations with constants. The following are equivalent: D(G) is undecidable; D(G) is Σ⁰₁-complete; G is not virtually abelian; G e-interprets (Z, +, ×); G pe-interprets an infinite finitely generated commutative unital ring; G (with the group operation) satisfies the two keys. The last equivalence uses Theorem 2, which is audited separately.

*Proof.* If G is virtually abelian, its first-order theory with constants is decidable (Ershov; GMO 1805.04085, Lemma 4.1, read at source). So D(G) is decidable and G interprets no (Z, +, ×). If G is not virtually abelian, GMO 1805.04085 Thm 4.6 (read at source) gives a ring of algebraic integers O that is e-interpretable in G. Koymans–Pagano Thm 1.2 makes Z Diophantine in O, so G e-interprets (Z, +, ×), and D(G) is Σ⁰₁-hard by MRDP. It is c.e. because f.g. nilpotent groups have decidable word problem. The remaining implications go through Theorem 1(b) and the dtt argument of §1.1 transposed to groups. ∎

Before Koymans–Pagano this was a conditional dichotomy, stated as such by GMO. For a self-contained instance, the Heisenberg group H = ⟨a, b⟩ with c = [a, b] central needs no number theory. Here C(a) = {x : [x, a] = 1} = ⟨a, c⟩, C(b) = ⟨b, c⟩ and Z(H) = C(a) ∩ C(b) = ⟨c⟩, all e-definable. On ⟨c⟩, group multiplication is addition, and

 w = c^{mn} for u = c^m, v = c^n ⇔ ∃x ∈ C(a) ∃y ∈ C(b) ([x, b] = u ∧ [a, y] = v ∧ [x, y] = w).

Indeed x = aᵖcʳ and [x, b] = cᵖ force p = m, likewise y = b^q c^s with q = n, and [aᵐ, bⁿ] = c^{mn} because H has class 2. This is the classical Mal'cev interpretation in equational form, so it is prior art (Mal'cev; Duchin–Liang–Shapiro; GMO 1805.04085 Thm 4.7).

**Extension.** The same argument gives the forward direction (non-virtually-abelian nilpotent quotient ⇒ G e-interprets (Z, +, ×), D(G) Σ⁰₁-hard) for every finitely generated group G in which some γ_i(G) is e-definable and G/γ_i(G) is not virtually abelian. This is GMO 1805.04085 Thm 4.13 combined with Koymans–Pagano. It includes all f.g. metabelian, polycyclic and solvable minimax groups satisfying that condition (Cor. 4.14 there). It does **not** give a dichotomy for these classes. BS(1, n) and A ≀ Z, with A finitely generated abelian, are non-virtually-abelian metabelian groups with decidable D (Kharlampovich–López–Miasnikov, as cited in GMO 1805.04085). They interpret arithmetic first-order (Noskov) but cannot have the two keys. This is consistent with Theorem 2, and it shows that in metabelian groups "pe" and "first-order" interpretability of arithmetic genuinely separate.

**Proposition C (general bookkeeping).** In every structure M with constants, Th_∃+(M) ≡_T D(M). More precisely, D(M) ≤_m Th_∃+(M) ≤_dtt D(M). If M e-interprets (Z, +, ×), D(M) is m-complete for Σ⁰₁ whenever it is c.e. (§1.1.) This is folklore, but it is needed to make Theorems 5.1 and 5.2 correct as stated, about D rather than Th_∃+.

## 3. Corrected statements

- **Theorem 5.1:** correct as stated once D(A) is defined with constants. Item (4) may be strengthened to "A e-interprets (Z, +, ×)". It may also be added that D(A) is then Σ⁰₁-complete.
- **Theorem 5.2:** replace "an infinite finitely generated ring" by "an infinite finitely generated commutative unital ring". Better, replace the theorem and the following remark by Theorem A.
- **Remark after Theorem 5.2 and README Q1:** Q1 is answered positively by Demeyer (2007); delete it from the open questions.
- **Theorem 5.3:** extend it to finitely generated commutative semigroups. Replace "interprets no infinite ring whose theory is undecidable" by "interprets no infinite finitely generated commutative unital ring, and no (Z, +, ×)". Credit it as classical (Rédei; Eilenberg–Schützenberger; Taĭclin).
- **Credits:** cite GMO Thm 2.17 (not Eisenträger) for the e-interpretation in the unital case. State that Theorems 5.1 and 5.2 at the level of D(A) are GMO combined with Koymans–Pagano, and that only the "two keys" equivalents are new.

## 4. Open

- **Metabelian and abelian-by-cyclic groups.** Is "D(G) undecidable ⇔ G pe-interprets an infinite f.g. commutative ring" true for all finitely generated metabelian groups? For example, Z² ⋊_M Z with M hyperbolic has all nilpotent quotients virtually abelian, so GMO Thm 4.13 does not apply. To our knowledge D is open there.
- **Polycyclic groups** not covered by GMO 1805.04085 Cor. 4.14 or Thm 4.31: the same question.
- **Uniformity.** Is the decision procedure for Th of a f.g. commutative semigroup uniform in a finite presentation? That would need an effective semilinear description of the congruence. This is expected to be classical but was not checked.
- **Non-commutative rings that are not finitely generated as abelian groups.** GMO Thm 1.5 and Romankov give the forward direction for left-normed-generated algebras, including free associative and free Lie rings. No converse ("D decidable ⇒ no two keys" is automatic, but "undecidable ⇒ two keys") is known for general f.g. non-commutative rings. Finitely presented rings with undecidable word problem import undecidability in the sense of Section 4, so the converse fails for f.g. rings in general.
- **Sources not read:** Eisenträger's Thm 7.1 in her own wording; Demeyer (2007) in the original; Rédei; Eilenberg–Schützenberger; Taĭclin.
