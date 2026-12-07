# Fine-grained undecidability in algebra and logic. Part I: the Collapse Theorem

Status: written synthesis with proofs or exact pointers; not independently audited. Informal mathematics.

## Abstract

Hilbert's tenth problem and its relatives over Z, rings of integers, Q, function fields, function rings, product-system fragments and mapping-degree sets have been sorted into decidable and undecidable. We ask whether the undecidable ones split further, and prove that for the standard notions of "how undecidable" the answer is no on the creative problems. Seven candidate tier notions (degree, encoding-dependent generic and coarse behaviour, hard cores, randomness of solvability probabilities, information content of answer sequences, instance profiles relative to a theory, and the proof-theoretic strength needed for completeness) are shown to collapse, and we identify exactly which input each collapse uses. Three of them follow from one mechanism, computable isomorphism of cylinders (Myhill's theorem with padding). Two hold for every c.e. problem and so are not about completeness at all. One needs the pair form of Myhill's theorem (effective inseparability) together with a provability hypothesis that we state precisely; without it the collapse fails. The last is not a property of the yes-set but of its definition. For each collapse we state what survives it. Part II (package FineGrainedUndecidabilityIIGenuinePartitions) treats the partitions that do survive.

## 1. Introduction

A natural program after the negative solution of Hilbert's tenth problem (Davis, Putnam, Robinson, Matiyasevich) and its extensions to other rings (surveys: Poonen; Shlapentokh; Koenigsmann; Gasarch for fixed degree and number of unknowns) is to rank undecidable problems. Twelve earlier packages of this repository tested candidate rankings one at a time. This paper puts their results into one statement with exact scope, checks them against each other (Section 9 lists the corrections found), and isolates the mechanisms.

The guiding observation is that "a problem" is three things: a yes-set, a numbering of its instances, and a defining formula. A candidate tier is an invariant of one of these layers. Invariants of the yes-set up to computable isomorphism collapse on creative sets by Myhill's theorem. Invariants of the numbering collapse because the numbering can be changed by any computable bijection. Invariants of the definition do not collapse, but then they rank definitions, not problems. What survives is attached to extra structure that a computable bijection does not respect: the coefficient geometry of a fixed shape, the syntax of templates, algebra-respecting reductions, and quantifier alternation above Σ₁.

## 2. Common definitions

**D1 (problem).** A *problem* is a quadruple (I, ν, P, σ): a decidable infinite instance set I, a computable bijection ν : N → I (the standard numbering), the yes-set P ⊆ I, and a formula σ(x) of arithmetic, second-order arithmetic or set theory that defines P in the intended model. An invariant is *extensional* if it depends only on ν⁻¹(P) up to computable permutation, *numbering-dependent* if it depends on ν⁻¹(P) itself, and *intensional* if it depends on σ.

**D2 (encoding).** An encoding is a computable bijection ε : N → I; the encoded problem is ε⁻¹(P). Encoded problems are exactly the sets computably isomorphic to ν⁻¹(P).

**D3 (shape).** A *shape* is a finite list of coefficient slots, so that the instances are the integer points Z^N of a coefficient space A^N, ordered by height |c|_∞. Shape-preserving re-encodings are those induced by integral affine substitutions of the unknowns and by scaling.

**D4 (fragment, grading).** For a computable grading g : I → Λ (Λ = N or N^k), the fragment at λ is P ∩ g⁻¹(↓λ). Thresholds θ (least undecidable grade), θ₁ (least Σ₁-hard grade), θ_T (least grade carrying a Σ₁-hard template) are as in UndecidabilityThresholdsOfFragmentFamilies.

**D5 (template, uniformity).** A template is a fixed system f(a; x) with integer parameters a substituted into coefficients. H10(S) is *uniformly undecidable* if some template has undecidable parameter set, *universally uniform* if some template has Σ₁-hard parameter set, *non-uniform* if undecidable while every template is decidable (GaloisSourcesOfUndecidability, Def. 0.3).

**D6 (Diophantine model, linked).** A Diophantine model of a structure M in a ring S is a positive-existential interpretation, possibly with parameters (DiophantineInterpretabilityBetweenRings, Def. 0.1). In characteristic 0 a model of Z is *linked* if the relation {(n·1_S, y) : y represents n} is Diophantine.

**D7 (padding, cylinder, creative).** A padding function for P is a computable injection h(x, n) with h(x, n) ∈ P ⇔ x ∈ P. A set A is a cylinder if A ≡₁ A × N; a c.e. set is creative iff it is 1-complete (Myhill).

**D8 (instance profile).** For a sound c.e. theory T ⊇ EA, N_T(P, σ) = {x : T ⊢ ¬σ(x̄)} is the refuted part (InstanceProfilesOfUndecidableProblems, Def. 1).

**D9 (provable completeness).** (P, σ) is T-provably Σ₁-hard if some true reduction K ≤_m P has T-provable backward half ∀x (σ(f(x)) → σ_K(x)), and T-provably Σ₁-complete if both halves are T-provable (ProvableReductionsBetweenUndecidableProblems, Def. 1).

**D10 (solvability probability, information profile).** For a computable-measure prefix code of instances, Ω(P) = Σ_{x∈P} 2^{−|code(x)|}. The information profile of P is the set of functions n ↦ C(B↾n) for B ≤_m P (SolvabilityProbabilitiesAreNotRandom, §2).

## 3. The stock and its hypotheses

Throughout, the *Σ₁-complete stock* 𝒮 is the following list. Every entry has a proved c.e. upper bound and a computable m-reduction from the halting set K, under the hypothesis in the last column (MyhillCollapseForDiophantineProblems, §2).

| Problem | Hardness input | Hypothesis |
|---|---|---|
| H10(Z) | DPRM | none |
| H10(O_K), every number field | Z Diophantine in O_K (Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman) | none beyond the cited theorems |
| H10(Q), H10(Z[S⁻¹]) for c.e. S | Z Diophantine in Q | assuming Bhargava–Burungale (arXiv 2611.16130) |
| global function fields with a named transcendental; F_q[t] | Pheidas, Videla, Shlapentokh, Eisenträger, Demeyer | none |
| C[z], C(t₁,t₂), R(t) with named variables | Denef; Kim–Roush; Pell tori | none |
| Q((t)), Q(t)^h, Hahn and Puiseux series over Q; every computably presentable field between Q and Q((t)) | residue cores (Anscombe–Fehm) and Z in Q | assuming Bhargava–Burungale |
| product fragments H_n (n ≥ 99), quadratic fragments Q_k (k ≥ 51) | Sun's universal system (arXiv 2609.01594) | conditional on that system |
| d ∈ D(M, N) (uniform in M, N, d) | c.e. degree-set realisation (package SymmetricComputablyEnumerableDegreeSets) | none |
| PL recognition of S^n, n ≥ 5 | Novikov | none |
| H10(C^ω(M)), Nash rings, M compact Nash of dimension ≥ 2 | word problem | upper bound uses the Coste–Ruiz–Shiota approximation in the C¹ topology |

Outside 𝒮 (no Σ₁ upper bound known): H10 over C⁰ and C^k rings of compact semialgebraic sets of dimension ≥ 2, over C⁰ and C^k germs at 0 ∈ R^n for n ≥ 3, and over entire functions O(C). For these only Σ¹₁ is known (MyhillCollapseForDiophantineProblems, Prop. 4.1, Open problems 4.3–4.4). We return to them in Section 8.

## 4. The Collapse Theorem

**Theorem A (Collapse Theorem).** Let (I, ν, P, σ) be a problem with P c.e. and K ≤_m P (equivalently, P creative). In particular this applies to every member of 𝒮 under its hypothesis.

(A1) *Degree.* P is computably isomorphic to K. Every extensional invariant takes on P the value it takes on K; no refinement of "undecidable" by 1-, m-, tt-, wtt- or T-degree, by arithmetical level, or by computable isomorphism type separates two members of 𝒮.

(A2) *Generic and coarse behaviour.* For every c.e. X there is an encoding ε with ε⁻¹(P) ∖ R = r(X), where R is the set of squares and r enumerates its complement. Hence, for every invariant ι that is stable under spreading over R (densities, generic computability and its bound α, coarse and γ-coarse computability, absolute generic undecidability), the values of ι over all encodings of P are exactly {ι(X) : X c.e.}. Conversely a c.e. problem with this property for X = K is creative.

(A3) *Hard cores.* No infinite c.e. family of instances is a hard core: every one contains an infinite decidable subfamily on which P is constant. (Corrected: this is a statement about c.e. families only. Every undecidable c.e. problem has an infinite non-c.e. set of no-instances on which every correct partial algorithm halts only finitely often, so "hard cores do not exist" is false without the restriction.)

(A4) *Randomness.* For every encoding by a prefix code of computable measure, Ω(P) is left-c.e., P ≤_wtt Ω(P), Ω(P) ≡_T P, and Ω(P) is not Martin-Löf random. (Corrected: an earlier version claimed Ω(P) ≡_wtt P. The argument gives approximations of Ω(P) with bounded use, not its binary digits, so Ω(P) ≤_wtt P is not proved; nothing here uses more than ≡_T. The hypothesis that the code has computable measure is essential and is what separates Ω(P) from Chaitin's Ω: there are decidable prefix codes whose measure is random. The non-randomness statement is known in substance: Bienvenu–Downey, STACS 2009.)

The encodings in (A2) are constructed ones (a computable isomorphism with K followed by spreading over the squares). (A2) says nothing about the standard coefficient-list encodings of polynomials; statements about those are the fixed-shape results of Part II.

(A5) *Information.* The information profile of P has supremum exactly 2 log n: every member is ≤ 2 log n + O(1), and some member is ≥ 2 log n − O(1) infinitely often.

(A6) *Instance profiles.* Let T be a sound c.e. theory containing EA. If some true reduction K ≤_m P has T-provable backward half, the pair (P, N_T(P, σ)) is effectively inseparable, hence computably isomorphic (as a pair) to (K, N_T(K, σ_K)) and to the corresponding pair of every other such problem and theory. If moreover the reductions are B-provable for some B ⊆ T, T′, then N_T ⊆ N_{T′} iff every Π₁ theorem of T is a theorem of T′. Without the provability hypothesis the conclusion fails: the same set P has a Σ₁ definition σ′ with N_T(P, σ′) = ∅.

(A7) *Provable completeness.* The least theory proving Σ₁-completeness is not an invariant of P: for every T₀ the set P has a Σ₁ definition whose completeness is S-provable iff S ⊢ Con(T₀). For a fixed arithmetical definition the available tiers are governed by Π₂-consequences only (RCA₀ and WKL₀ add nothing beyond PRA = IΣ₁ for the Π₂ halves, ACA₀ nothing beyond PA).

(A8) *Set-theoretic independence.* For the function rings of 𝒮 and beyond, "H10 over R is decidable" and "H10 over R is Σ₁-complete" are absolute between V, its forcing extensions and L (Mostowski absoluteness); so no tier is created by forcing.

(A9) *Diophantine reducibility among listable rings.* Every listable ring with a Diophantine model of Z (parameters named) is Diophantine-equivalent to Z (Pasten); the top ≡_D-class of listable rings is one class.

Parts (A1)–(A5) and (A9) are collapses of the yes-set; (A6)–(A8) are collapses of tiers defined through a theory.

## 5. Proofs, grouped by mechanism

### 5.1 Mechanism M1: computable isomorphism of cylinders

**Lemma 5.1 (padding; MyhillCollapseForDiophantineProblems, Lemma 1.2).** A c.e. P with K ≤_m P and a padding function is a cylinder, 1-complete, and computably isomorphic to K. Every member of 𝒮 has padding: fresh unknowns y_i = 0 (this changes neither the number of products nor any other fragment parameter); barycentric subdivision for degree-set and PL inputs; w ↦ w(aa⁻¹)ⁿ for words. H10 over every integral domain is a cylinder and closed under positive Boolean combinations (HilbertTenthDegreesOfComputableFields, Lemma 1.1).

*Proof of (A1).* A c.e. set P with K ≤_m P is creative, hence 1-complete (Myhill 1955), hence computably isomorphic to K by Myhill's isomorphism theorem. (Corrected: padding is not needed for this; Lemma 5.1 matters only for the non-creative cylinders, such as H10 over fields of intermediate degree, to which the cylinder spectrum of (A2) also applies.) ∎

*Proof of (A2).* EncodingSpectraOfCylinders, Theorem 1: for a cylinder A the spectrum of any spreading-stable ι over all encodings is {ι(X) : X ≤_m A}; for creative A this is {ι(X) : X c.e.}. The converse is Corollary 2 there. Specific realisations (a generically computable encoding, an absolutely generically undecidable but coarsely computable encoding, a non-coarsely-computable encoding) are in EncodingSpectraOfUndecidableProblems, Corollary 4. ∎

*Proof of (A5).* The profile is defined through ≤_m, so it is an m-degree invariant. Upper bound: Barzdin (a c.e. B has B↾n computable from n and |B ∩ [0, n)|). Lower bound: Kummer's c.e. set with C(B↾n) ≥ 2 log n − O(1) infinitely often is ≤_m K ≤_m P (SolvabilityProbabilitiesAreNotRandom, Theorem 5 (T2)). ∎

So M1 alone gives (A1), (A2) and (A5). The general form is: *every invariant that is a function of the m-degree, or of the family of encodings, is constant on 𝒮.*

### 5.2 Collapses that hold for every c.e. problem

*Proof of (A3).* An infinite c.e. family contains an infinite decidable subfamily; intersect with P or with its complement (EncodingSpectraOfUndecidableProblems, Prop. 7). Only "P c.e." is used. ∎

*Proof of (A4).* Ω(P) is the measure of a c.e. subset of a prefix code of computable measure. Left-c.e.ness, P ≤_wtt Ω(P) and Ω(P) ≤_T P are direct; non-randomness uses the Kučera–Slaman theorem and a boosting argument (SolvabilityProbabilitiesAreNotRandom, Theorems 1–2). Only "P c.e." is used. ∎

(A3) and (A4) therefore do not distinguish creative problems from c.e. problems of intermediate degree, such as H10 over the computable fields of HilbertTenthDegreesOfComputableFields. They are collapses of the whole c.e. class, not consequences of completeness.

### 5.3 Mechanism M2: effective inseparability and provability

*Proof of (A6).* With a T-provable backward half, the classical effectively inseparable pair (Thm_T, Ref_T) m-reduces to (P, N_T(P, σ)), so the latter is effectively inseparable; any two effectively inseparable pairs of c.e. sets are computably isomorphic (Muchnik; Smullyan). The Π₁-characterisation is Theorem 8(a) of InstanceProfilesOfUndecidableProblems. The counterexample σ′ is σ ∨ ¬Con(T), for which T ⊢ ¬σ′(x) would give T ⊢ Con(T) (ProvableReductionsBetweenUndecidableProblems, Theorem 3). ∎

**Proposition 5.2 (exact provability hypothesis for the stock).** The hypothesis of (A6) holds for T ⊇ EA in the following cases: H10(Z), H10(Q̄[z]) and H10(C[z]) via Pell tori, H_n for n at least the product count of a fixed universal polynomial (EA proves both halves). For H10(Q) it holds for every T that proves the Π₁ sentence "every rational satisfying the Bhargava–Burungale formula is an integer"; for H10(O_K) every T that proves the corresponding Π₁ half of a Diophantine definition of Z in O_K; for H_n with n ≥ 99 every T that proves the backward half of Sun's reduction.

*Proof.* The backward half of a translation through a Diophantine definition D of Z states: if the translated system has a solution in R, the original has one in Z. A solution of the translated system has all coordinates in D(R); if T proves D(R) ⊆ Z (a Π₁ statement, quantifying over the countably many elements of R in a computable presentation), the same tuple is an integer solution, and T proves this. The other cases are ProvableReductionsBetweenUndecidableProblems, §5. ∎

So "the instance profile collapses across all problems and all theories", as stated in the summary of the earlier run, is correct with the scope of Proposition 5.2, not unconditionally (Correction C5 below).

**Truth alone gives instances, not structure.** For every true reduction (no provability) and every T there is an explicit no-instance that T cannot refute, computable from T, of size |T| + O(1) for linear-size reductions (InstanceProfilesOfUndecidableProblems, Theorems 2 and 7). This is a statement about single instances and survives without M2.

### 5.4 Mechanism M3: conservativity and definitional dependence

*Proof of (A7).* The definitional dependence is ProvableReductionsBetweenUndecidableProblems, Theorem 3 and Corollary 4. The Π₂ collapse: "f is a reduction K → P" is a pair of Π₂ sentences; WKL₀ is Π⁰₂-conservative over PRA, IΣ₁ is Π₂-conservative over PRA, ACA₀ is conservative over PA (ibid., Theorem 9). ∎

M3 is not a collapse of the yes-set. It says the tier "weakest theory proving completeness" belongs to (P, σ), and that among natural definitions only Π₂-strength matters. The natural example where two natural definitions of one set differ is H10 versus H10_T = "T proves solvable": the reduction from the first to the second needs at least Con(T) and at most uniform Σ₁-reflection for T (ibid., Theorem 5).

### 5.5 Absoluteness and listable collapse

*Proof of (A8).* LogicalFormOfDecidabilityQuestions, Lemma 5 and Theorem 6: solvability over each function ring is Σ¹₁ via codes by reals; decidability and completeness are number-quantified Boolean combinations of Σ¹₁ and Π¹₁ formulas without real parameters. ∎

*Proof of (A9).* Pasten (arXiv 2012.14054, Theorem 3.13): a structure is positive-existentially interpretable in N iff it is listable. Hence a listable S with Z ≤_D S satisfies S ≤_D Z ≤_D S (DiophantineInterpretabilityBetweenRings, Corollary 1.2). ∎

## 6. One mechanism or several: the exact accounting

**Theorem B (mechanism accounting).**
(a) (A1), (A2), (A5) are consequences of M1 alone: each invariant is a function of the 1-degree (equivalently, on cylinders, of the m-degree) or of the set of encodings, which for a cylinder is determined by its m-degree (EncodingSpectraOfCylinders, Theorem 1 and Corollary 4).
(b) (A3), (A4) need only that P is c.e.; they hold equally for undecidable c.e. problems of intermediate degree.
(c) (A6) needs the pair form of M1 (Muchnik–Smullyan) and in addition a provability hypothesis; it is false for some definitions of each creative set.
(d) (A7) is about definitions; it uses Gödel's second incompleteness theorem and conservation theorems, and nothing about the yes-set beyond its Σ₁-ness.
(e) (A8) uses only the descriptive complexity (Σ¹₁) of solvability over function rings.
(f) (A9) uses Pasten's characterisation of listable structures.

*Proof.* (a)–(f) are read off the proofs in Section 5; the statement in (c) that provability cannot be dropped is the σ′ counterexample. ∎

**Corollary 6.1 (what happens at intermediate degrees).** Let P = H10(K) for a computable field K with H10 of intermediate c.e. degree (these exist in every characteristic; HilbertTenthDegreesOfComputableFields, Theorem 3.1). Then (A1) fails (P is not ≡_T K); (A3), (A4) hold; (A2) holds in the form "the encoding spectrum is {ι(X) : X ≤_ptt A}" with A any c.e. set ptt-equivalent to H10(K), and contains a generically computable and a non-generically-computable encoding (EncodingSpectraOfCylinders, Corollary 3); the information profile lies strictly above log n + O(1) and at most 2 log n, and is ≤ log n + g(n) for every unbounded computable g if the degree is array computable.

*Proof.* (A1): degrees. (A3), (A4): Theorem B(b). (A2): Theorem 1 of the cylinder package with the identity {X : X ≤_m H10(K)} = {X : X ≤_ptt A} (HilbertTenthDegreesOfComputableFields, Lemma 1.1 and Theorem 2.2). Information: Chaitin's characterisation of computable sets by C(B↾n) ≤ log n + O(1), Barzdin's bound, and Kummer's gap theorem for array computable c.e. degrees (SolvabilityProbabilitiesAreNotRandom, Theorem 5). ∎

Whether every array noncomputable c.e. degree is realised by an H10 whose profile reaches 2 log n is open (the Kummer set of the degree need not be ptt-below the given H10).

## 7. What survives each collapse

| Collapse | What it kills | What survives | Where |
|---|---|---|---|
| (A1) degree | degree tiers among Σ₁-complete problems | degrees below 0′ for H10 over computable fields (every c.e. degree); levels above Σ₁; unknown upper bounds (Σ¹₁) | Part II, §§2–3 |
| (A2) encodings | generic/coarse tiers over arbitrary encodings | generic decidability at a fixed shape (height boxes); the undecidability locus UL, a cone invariant under the integral affine group | GenericDecidabilityAtFixedShape; Part II, §5 |
| (A3) hard cores | immunity-type cores | the undecidability locus as the minimal Zariski-closed sufficient set | GenericDecidabilityAtFixedShape, Theorem 3 |
| (A4) Ω | randomness of the solvability probability | Turing degree of Ω (equal to that of H10); randomness only via non-computable-measure codes | SolvabilityProbabilitiesAreNotRandom |
| (A5) information | information tiers among Σ₁-complete problems | the four-level ladder log n / log n + o(log n) / 2 log n / n − O(log n), the last for Σ₂- and Π₂-hard variants | SolvabilityProbabilitiesAreNotRandom |
| (A6) instance profile | profiles as invariants of problems | the ε₀ consistency rank of single instances (invariant under EA-provable reductions, the same for every EA-provably complete problem) | InstanceProfilesOfUndecidableProblems, Theorem 13 |
| (A7) provable completeness | tiers of the yes-set | tiers of definitions: H10 vs H10_T (Con(T) ≤ cost ≤ RFN_Σ₁(T)); Denef's Pell-torus reduction provable in EA, not in IΔ₀ | ProvableReductionsBetweenUndecidableProblems |
| (A8) absoluteness | forcing independence | arithmetical-type independence only | LogicalFormOfDecidabilityQuestions |
| (A9) listable ≡_D | Diophantine tiers among listable rings with a model of Z | bi-interpretability (DPRM) versus mutual interpretability; uncountable rings; algebra-respecting versus arbitrary reductions | Part II, §4 |

A common reason for survival: each surviving invariant is attached to structure that a computable bijection need not respect (coefficient geometry, syntax of templates, provability in a fixed base theory, positive-existential definability).

## 8. Scope boundary

(a) *Problems without a Σ₁ bound.* For C⁰ and C^k function rings of dimension ≥ 2, C⁰/C^k germs at 0 ∈ R^n (n ≥ 3), and entire functions, Theorem A is not available: (A1) needs a c.e. upper bound. Under the semialgebraic section principle SSP_k these rings become Σ₁ and join 𝒮 (MyhillCollapseForDiophantineProblems, Prop. 4.2). If some such problem is Σ¹₁-complete, it is not even arithmetical, and every collapse in Theorem A fails for it.

(b) *Problems above Σ₁.* Counting, inclusion, finiteness and index-set questions are Σ₂, Π₂, Σ₃, Σ₄; there the analogue of (A1) holds level by level for complete problems (Myhill relativises), and the content is the level itself (Part II, §2).

(c) *Non-c.e. H10.* For pseudo-finite F_X with X not c.e., H10(F_X) ≡_T X is not c.e.; (A3) and (A4) are not available in the stated form, while (A2) still holds in the cylinder form (H10 over any domain is a cylinder).

## 9. Corrections and consistency checks

Every statement quoted in two packages was compared. Findings:

**C1 (overstatement; repaired).** GaloisSourcesOfUndecidability, Corollary 2.6 and the table of §5, say H10(Z) is universally uniform with "variables 11, degree 4". No single fragment with at most 11 unknowns and degree at most 4 is known to be Σ₁-hard. Correct statement: the fragment with 11 unknowns (and the large degree of Sun's universal polynomial) and the fragment with degree 4 (and n₀ unknowns, from Jones's degree-4 universal equation via the reduction in GenericDecidabilityAtFixedShape, §1) are each Σ₁-hard, each by a single template. The conclusion (universal uniformity) is unaffected.

**C2 (overstatement; partly repaired).** GaloisSourcesOfUndecidability, Proposition 4.1, concludes that residue inheritance "is redundant as a tier: the source is determined by the residue field". Its proof covers henselian fields with residue field Q (assuming Bhargava–Burungale, a parameter-free linked model of Z) and F_X((t)). For the non-henselian fields L with Q ⊆ L ⊆ Q((t)), H10(L) is Σ₁-hard assuming Bhargava–Burungale (HilbertTenthResidueCores, item 8), but the hardness proof is a sandwich of sentences (H10(Q) ⊆ H10(L) ⊆ H10(Q((t))) and the residue-core formula), not an interpretation, and no Diophantine model of Z in L is known (DiophantineInterpretabilityBetweenRings, Remark 3.3, Q2). Correct statement: residue inheritance composes with the source of the residue field whenever the valuation ring is existentially definable in L; for the remaining fields between Q and Q((t)) the mechanism is undetermined. This is Open problem P7 of Part II.

**C3 (overstatement; repaired).** LogicalFormOfDecidabilityQuestions, Corollary 2, calls decidability of integer points on affine plane curves "equivalent to the generic-fibre-dimension-2 stratum over C[z]". The source package (ProductsOfPellToriOverPolynomialRings, Corollary 3 and Proposition 4) proves only that the two-torus stratum is at least as hard as the plane-curve problem, and reduces it conversely to two-sided exponential-polynomial conditions, not to plane curves. The quantifier count (Σ₃) holds for each question separately, so the table entry stands with "at least as hard as" in place of "equivalent". UndecidabilityThresholdsOfFragmentFamilies, Question 4.3, states it correctly.

**C4 (missing hypothesis; repaired).** UndecidabilityThresholdsOfFragmentFamilies, Law 6, gives a Σ₁-hard bounded fragment from a linked model of Z, without mentioning parameters. If the model uses parameters ā, the conclusion is about the existential theory Th∃(S, ā). For parameter-free H10(S) one needs ā algebraic over the prime field, where DiophantineInterpretabilityBetweenRings, Theorem 2.2, eliminates them at the cost of one fixed formula (bounded shape), exactly as in GaloisSourcesOfUndecidability, Theorem 1.1. With transcendental parameters the conclusion can fail for parameter-free H10: R(t) has a model of Z with the parameter t and decidable parameter-free H10 (DiophantineInterpretabilityBetweenRings, Prop. 2.4).

**C5 (scope; repaired).** The summary "instance-profile pairs are computably isomorphic across problems and theories" requires, for each problem and theory, a reduction from K with T-provable backward half. Proposition 5.2 lists when this holds. For H10(Q) it requires T to prove the Π₁ half of the Bhargava–Burungale definition, not only that this half is true.

**C6 (clarification).** InstanceProfilesOfUndecidableProblems, Remark 5, says solvability "is the same for all rings in the interval" between Nash and continuous functions. This is true for the instances of the word-problem family Σ_w only, not for all systems; otherwise H10 over continuous functions would equal the c.e. set H10 over Nash functions, contradicting nothing proved but asserting an open problem (MyhillCollapseForDiophantineProblems, Open problem 4.3). Read with this restriction, the remark is correct and is all its proof uses.

**C7 (unverified dependency, flagged).** Several Σ₂-to-Σ₄ placements for mapping-degree sets (ArithmeticalLevelsAboveHilbertTenth, Corollary 3.2; SolvabilityProbabilitiesAreNotRandom, Theorem 6(e); InstanceProfilesOfUndecidableProblems, Remark 6) depend on the uniformity hypothesis (U) for the degree-set realisation. Every occurrence is marked conditional; no package uses it as proved. Consistent.

**C8 (unverified dependency, flagged).** The 1-completeness of H10 over C^ω(M) and Nash rings uses the Coste–Ruiz–Shiota approximation in a C¹ topology (MyhillCollapseForDiophantineProblems, Prop. 3.5, "Reliance"). Every downstream use (InstanceProfiles Remark 5, the table of Section 3) inherits this reliance; none states it as unconditional beyond that.

Checks passed (statements quoted twice with matching hypotheses): the Bhargava–Burungale assumption is named at every use of H10(Q) and Q((t)); Sun's product system is marked conditional at every use (Myhill, Thresholds, Encoding, Generic, Instance, Logical form); the Σ₃/Σ₄ completeness of "H10 decidable / Turing complete" over computable fields is used only with the family K_{f(a)} of HilbertTenthDegreesOfComputableFields, Theorem 2.2, which is uniform as required; the c.e.-degree realisation theorem is quoted consistently in four packages (Degrees, Interpretability Cor. 2.3, Galois sources Remark (a), AlgebraicFieldsHilbertTenthSpectrum Result 4); the threshold θ = 3 for C⁰ germs is quoted identically (Myhill table, Thresholds Law 2).

## 9a. Audit of 2026-12-07

The packages this part rests on were audited by adversarial re-derivation (each statement was first attacked, then its proof re-derived, with cited theorems read at the source where possible). This is an internal audit, not human review. Each audited package carries its own verdict table. Over the whole collection: about 208 statements, of which 112 re-derived in full, 53 verified modulo a cited theorem (23 with the source read), 31 gaps repaired, 4 gaps left open, 8 statements false as written and corrected.

Changes to this part: (A1) proof (padding redundant), (A3) scope, (A4) wtt-equivalence weakened to Turing equivalence, and the remark on constructed encodings after (A4). Findings on the collapse side:

- All generic-case, coarse and density results concern constructed encodings. The constant-term lines use a natural numbering, but the polynomial comes from the DPRM theorem (Putnam 1960).
- The nearest prior statement of the proof-theoretic collapse (A6) is Pour-El and Kripke (1967), on recursive isomorphisms of theories preserving provability and refutability, resting on Smullyan and Muchnik. The form for pairs (yes-instances, refuted instances) of Diophantine problems was not found; it is a short corollary.
- A consequence stated in LogicalFormOfDecidabilityQuestions, "every open question in the table is Σ₃ or Π₃", was false (the fragment dichotomy is Π₄); corrected there to questions about a single problem.
- The Myhill table: each row is exactly as strong as its Σ₁ upper bound plus its reduction from the halting set; hardness of H10 over C[z] is Denef's theorem and is unconditional.

## 9b. How far the collapse goes: later packages

Four later packages test the collapse under resource bounds and stronger reducibilities, and three more bear on its scope. They are written proofs, not audited.

- **Resource-bounded isomorphism (A1).** Fixed-shape single-equation H10(Z) with binary coefficients is complete for the c.e. sets under projections, and so are systems over any ring with a Diophantine interpretation of (N, +, ·). By Agrawal's isomorphism theorem for uniform AC⁰ (cited, not re-derived) all of these are first-order isomorphic to the halting set, so the Myhill collapse survives down to the weakest standard resource bound. It stops at the length convention: a length-determined bijection preserves census, and the fixed-shape problem with unary coefficients is 1-complete but polynomially sparse, hence computably and not polynomial-time isomorphic to the halting set. Isomorphisms of depth 2 are open (ResourceBoundedIsomorphismOfDiophantineProblems).
- **Solvability probabilities (A4).** The audit weakened Ω(P) ≡_wtt P to P ≤_wtt Ω(P), Ω(P) ≡_T P. The exact statement: Ω(A) ≡_wtt A for every wtt-complete A, so the equivalence holds on the whole Σ₁-complete stock; in general it fails, by a finite-injury construction of a c.e. set X in a complete code of computable measure with Ω(X) ≰_wtt X and X ≰_tt Ω(X). Whether H10 ≤_tt Ω(H10) is open (SolvabilityProbabilitiesAndStrongReducibilities).
- **Provability (A6, open problem 3).** A faithful reduction from H10 to "T proves solvable" (one for which the base theory knows that T sees the forward implication instance by instance; every reduction met so far is of this kind) costs exactly uniform Σ₁-reflection for T. For unfaithful reductions the cost is open between Con(T) and reflection. The encoding layer is provable in IΔ₀ and MRDP in elementary arithmetic; the height of the rank hierarchy is the Π₁-ordinal under a Π₁-conservation hypothesis, known for PA, ACA₀ and IΣ_n, open for ZFC (ReflectionCostOfProvabilityReductions).
- **Uniform reducibility.** On discrete problems Weihrauch reducibility coincides with one-query truth-table reducibility, so it adds no tier among the Σ₁-complete problems; Myhill's theorem is provable in RCA₀ (WeihrauchAndReverseMathematicsOfDiophantineProblems).
- **Standard encodings (A2).** The generic-case statements of this part concern constructed encodings. For the standard coefficient-box encoding at fixed shape, generic decidability holds unconditionally when n > (d − 1)2^d and is equivalent to a 100% integral Hasse principle in general (GenericDecidabilityOfStandardEncodings).
- **Scope (Section 8, open problem 5).** The stock 𝒮 now contains every infinite finitely generated commutative ring, with coefficients (HilbertTenthCompleteForFinitelyGeneratedRings). Outside Σ₁, the level of H10 over entire functions of two variables runs from Σ⁰₂ (growth-bounded rings) through Σ⁰₃ (computable witnesses) to Σ¹₁ (all witnesses), and no ring presented at level Σ¹_n exceeds Σ¹_n (Part II, §14).

## 10. Relation to the literature

Myhill's isomorphism theorem and the Muchnik–Smullyan theorem on effectively inseparable pairs are classical. Generic-case complexity was introduced by Kapovich, Miasnikov, Schupp and Shpilrain; its computability-theoretic form (generic, coarse, densities) by Jockusch and Schupp, with Downey, Hirschfeldt, McNicholl and Astor; the encoding dependence is stressed by Jockusch–Schupp and by Astor, who introduced intrinsic (permutation-invariant) notions. Rybalov studied generic undecidability of Diophantine problems in several representations (polynomial trees, Skolem form, parametric families), finding families that are generically decidable and families that are generically undecidable; (A2) and Theorem 1 of EncodingSpectraOfCylinders explain why both must occur and identify all possible behaviours. Information content of c.e. sets is due to Barzdin and Kummer, the non-randomness of measures of c.e. subsets of computable-measure codes rests on Kučera–Slaman. Pasten's work on listable structures gives (A9). The provability side uses Gödel, Smullyan, Schmerl, Beklemishev, Shavrukov–Visser and the conservation theorems of Friedman, Sieg, Parsons, Harrington. A fuller positioning with respect to the surveys of Poonen, Shlapentokh, Gasarch and the work of Eisenträger–Miller–Park–Shlapentokh is in Part II, §9. As far as our search found, no source states the collapses together, with the mechanism accounting of Theorem B.

## 11. Open problems on the collapse side

1. Does every undecidable c.e. cylinder (in particular H10 over computable fields of intermediate degree) have an absolutely generically undecidable encoding? (EncodingSpectraOfCylinders, Question 1.)
2. Information profiles at intermediate degrees: for which c.e. degrees does some H10 over a computable field reach 2 log n?
3. Is Con(T) or uniform Σ₁-reflection the exact cost of a reduction from H10 to H10_T (ProvableReductionsBetweenUndecidableProblems, Question 6)?
4. Conjecture (Friedman-type): every member of 𝒮 is EA-provably Σ₁-complete under its canonical definition (ibid., Conjecture 11).
5. Do the function rings outside 𝒮 (C⁰ germs at 0 ∈ R³, C^k rings, O(C)) have a Σ₁ upper bound? If not, the Collapse Theorem fails for them and they form a genuine tier above Σ₁.

## References

Classical: J. Myhill, Creative sets (1955); A. A. Muchnik (1958) and R. Smullyan, Theory of Formal Systems (1961) on effectively inseparable pairs; H. Rogers, Theory of Recursive Functions; R. Soare, Recursively Enumerable Sets and Degrees; M. Davis, H. Putnam, J. Robinson, Yu. Matiyasevich (DPRM); J. P. Jones (universal equations); Ya. Barzdin; M. Kummer; A. Kučera, T. Slaman; G. Chaitin; K. Gödel; U. Schmerl; L. Beklemishev; V. Shavrukov, A. Visser; H. Friedman; W. Sieg; C. Parsons; L. Harrington; A. Mostowski; J. Shoenfield.
Generic complexity: I. Kapovich, A. Miasnikov, P. Schupp, V. Shpilrain (2003); C. G. Jockusch Jr., P. E. Schupp (2012, 2017 survey); R. Downey, C. Jockusch, P. Schupp; D. Hirschfeldt, C. Jockusch, T. McNicholl, P. Schupp; E. P. Astor; A. N. Rybalov.
Diophantine: B. Poonen; A. Shlapentokh; J. Koenigsmann; W. Gasarch, Hilbert's tenth problem: refinements and variants (arXiv 2104.07220); H. Pasten, Notes on the DPRM property for listable structures (arXiv 2012.14054); J. Denef; K. H. Kim, F. Roush; T. Pheidas; C. Videla; K. Eisenträger; J. Demeyer; P. Koymans, C. Pagano; L. Alpöge, M. Bhargava, W. Ho, A. Shnidman; M. Bhargava, A. Burungale (arXiv 2611.16130); Z.-W. Sun (arXiv 2609.01594 and Sci. China Math. 2021); S. Anscombe, A. Fehm; M. Coste, J. Ruiz, M. Shiota; P. Novikov; W. Boone.
Repository packages named in the text, in particular the twelve packages of the earlier tiers study and EncodingSpectraOfCylinders.
