# Instance profiles of undecidable problems: proofs

Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. See "Audit (2026-12-07)" in README.md.

## 0. Conventions

EA is elementary arithmetic (IΔ0 + exp, also called EFA). A *theory* is a c.e. theory T that contains EA (or
interprets it in the usual way, as ZFC does) and is **sound**: every arithmetical theorem of T is true. |T| is the
length of a fixed program enumerating the axioms of T.

A *problem* is a pair (P, σ): a set P of instances (coded by natural numbers or binary strings) and a formula σ(x)
that defines P in the intended model. For an arithmetical problem σ is Σ1 (for Hilbert's tenth problem, "∃ y with
F_x(y) = 0"). For problems about function rings σ may be a formula of second-order arithmetic or set theory, and
then T is a theory in that language. All the notions below depend on σ, not only on P; §6 of the companion package
ProvableReductionsBetweenUndecidableProblems shows that this dependence is real.

K is the halting problem for a fixed programming system on empty input, with σ_K(e) := ∃s Halt(e, s), Halt
elementary.

**Definition 1 (instance profile).** For a theory T,

    Y_T(P, σ) := { x : T ⊢ σ(x̄) },   N_T(P, σ) := { x : T ⊢ ¬σ(x̄) },   I_T(P, σ) := (complement of P) \ N_T(P, σ).

N_T is the *refuted part*, I_T the *T-hard core* (true no-instances that T cannot refute). The *profile* of (P, σ) is
the map T ↦ N_T(P, σ).

**Definition 2 (halves of a reduction).** Let f be an elementary function with x ∈ K ⇔ f(x) ∈ P (a *true*
reduction). Its *forward half* in T is T ⊢ ∀x (σ_K(x) → σ(f(x))), its *backward half* T ⊢ ∀x (σ(f(x)) → σ_K(x)).
(P, σ) is *T-provably Σ1-hard* if some true reduction has T-provable backward half, and *T-provably Σ1-complete* if
some true reduction has both halves T-provable.

## 1. Basic structure

**Theorem 1.** Let (P, σ) be a problem with σ Σ1 and P creative, and T a theory.
(a) Y_T(P, σ) = P.
(b) N_T(P, σ) is c.e. and contained in the complement of P.
(c) I_T(P, σ) is productive. In particular it is not c.e., and it contains an infinite computable set, an index of
which is computable from an index of T.

*Proof.* (a) A true Σ1 sentence is provable in Robinson's Q ⊆ T; a provable σ(x̄) is true by soundness.
(b) Enumerate theorems. Soundness gives disjointness from P.
(c) The complement A of P is productive with a total computable productive function p. Let W = N_T, a c.e. subset of
A. Given an index e with W_e ⊆ A \ W, compute an index e' of W_e ∪ W; then W_{e'} ⊆ A, so p(e') ∈ A \ W_{e'} ⊆
(A \ W) \ W_e. Hence A \ W is productive with a productive function computable from the index of W, i.e. from T.
Every productive set contains an infinite c.e. set (iterate the productive function from ∅), hence an infinite
computable set; all steps are uniform. ∎

Part (c) is standard (Post; Rogers, *Theory of recursive functions*, §7); it is recorded for the uniformity.

## 2. Explicit T-independent instances need only a TRUE reduction

**Theorem 2 (self-referential instance).** Let (P, σ) have σ Σ1 and let f be a total computable function with
x ∈ K ⇔ f(x) ∈ P (no provability assumed). For a theory T let q = q_T be a program, obtained by the recursion
theorem, that enumerates the theorems of T and halts as soon as ¬σ(f(q)) appears. Then

    x_T := f(q_T)  is a no-instance of P, and T ⊬ ¬σ(x_T),

so x_T ∈ I_T(P, σ). The map T ↦ x_T is computable, and |x_T| ≤ L_f(|T| + c), where L_f bounds the output length of
f and c depends only on f and the programming system.

*Proof.* Suppose T ⊢ ¬σ(x_T). Then q halts, so q ∈ K, so x_T = f(q) ∈ P, so σ(x_T) is a true Σ1 sentence and T ⊢
σ(x_T) by Theorem 1(a). T would be inconsistent. Hence T ⊬ ¬σ(x_T), q never halts, q ∉ K and x_T ∉ P. The program q
consists of the enumerator of T plus a fixed wrapper (the recursion-theorem code and the code of f), so |q| ≤ |T| + c.
∎ (Audit note: only consistency of T and Σ1-completeness are used, not full soundness.)

So for every problem in the stock whose canonical definition is Σ1, a concrete independent no-instance exists for
every T **as soon as the undecidability proof is true**; T need not prove anything about the reduction. The
instance inherits exactly the conditional status of the reduction (for example, "cond. on Sun" for H_n with
n ≥ 99), and nothing more.

**Theorem 3 (consistency instance; one half suffices).** Let γ_T be the program that searches for a T-proof of
0 = 1 and halts if it finds one; EA ⊢ σ_K(γ_T) ↔ ¬Con(T). Let f be a true reduction K → P.
(a) If the forward half of f is provable in T (even only for the single instance γ_T), then T ⊬ ¬σ(f(γ_T)), and
f(γ_T) ∈ I_T(P, σ).
(b) If both halves are provable in a theory B ⊆ T, then B ⊢ ¬σ(f(γ_T)) ↔ Con(T): the instance is a no-instance
"of exactly one consistency step above T".

*Proof.* (a) If T ⊢ ¬σ(f(γ_T)), the forward half gives T ⊢ ¬σ_K(γ_T), i.e. T ⊢ Con(T), contradicting Gödel's
second incompleteness theorem (T is consistent, contains EA, and uses the standard provability predicate). Since T
is consistent, γ_T ∉ K, so f(γ_T) ∉ P. (b) Combine the two halves with EA ⊢ σ_K(γ_T) ↔ ¬Con(T). ∎

Theorem 3(a) applies to σ that are not Σ1 (function rings), where Theorem 1(a) fails: there one needs T to prove
that a witness exists when the source instance is a yes-instance, which is the *constructive* half of every
reduction in the stock. The deep half (that a solution of the target forces a solution of the source: Mostow
rigidity, Gromov's inequality, the Bhargava–Burungale definition of Z, Denef's description of Pell points) is never
needed for unrefutability, only for the truth of "no-instance".

### 2.1 The instances for our problems

In each line the instance is computable from T and lies in I_T; "unconditional" means that no hypothesis beyond the
cited published theorems is used.

| Problem | Instance (no solution, but T cannot prove that) | Status |
|---|---|---|
| H10(Z) | U(a_T, y) = 0, U a fixed universal polynomial, a_T from Thm 2 | PROVED, unconditional |
| H10(Q̄[z]) and H10(C[z]), coefficients in Z[z] | the Pell-torus system S_P of Lemma 4 below for P := U(a_T, ·), generic fibre a product of r copies of one Pell torus, r = number of unknowns of U | PROVED, unconditional |
| same, generic fibre dimension 11 | S_P with P an 11-unknown polynomial | CONDITIONAL on Z.-W. Sun's 11-unknown theorem (true reduction only) |
| H_n (n products), n ≥ n_U | straight-line form of U(a_T, y) = 0 | PROVED, unconditional; n_U is the product count of a fixed universal polynomial |
| H_n, n ≥ 99 | Sun's system (S) at the input x_T | CONDITIONAL on Sun (arXiv 2609.01594, §8), exactly as the undecidability |
| H10(Q) | Bhargava–Burungale translate of U(a_T, y) = 0 | CONDITIONAL, assuming Bhargava–Burungale (arXiv 2611.16130) |
| H10(O_K) | translate via a Diophantine definition of Z in O_K | PROVED given Koymans–Pagano / Alpöge–Bhargava–Ho–Shnidman |
| Nash, C^k, C^∞, continuous functions on a semialgebraic X, dim X ≥ 2 | the system Σ_w for a word w = w_T (Thm 2 applied to the Nash ring, whose definition is Σ1) | PROVED given the cited undecidability theorem; the same instance is unrefutable for every ring between Nash and continuous functions (Remark 5) |
| mapping degrees of closed oriented 8-manifolds | a pair (M_T, N_T) with D(M_T, N_T) = {0}; T cannot prove that no map M_T → N_T has degree 1 | CONDITIONAL on the uniformity (U) in Remark 6 |

**Lemma 4 (Denef's step, both halves in EA).** For P ∈ Z[n_1, …, n_r] let S_P be the system
a_i² − (z² − 1) b_i² = 1 (i ≤ r), (z − 1) h = P(b_1, …, b_r), over Q̄[z]. (a) EA proves: if P(n) = 0 with
n ∈ Z^r then S_P has a solution in Z[z]. (b) EA proves: if S_P has a solution in Q̄[z] then P has a zero in Z^r.

*Proof.* (a) Define a_0 = 1, b_0 = 0, a_{m+1} = z a_m + (z² − 1) b_m, b_{m+1} = a_m + z b_m, so a_m + w b_m =
(z + w)^m with w² = z² − 1. For |m| ≤ M the coefficient vectors have length ≤ M + 1 and entries of absolute value
≤ 4^M, so the whole sequence (a_m, b_m)_{m ≤ M} has a code bounded by 2^{p(M)} for a fixed polynomial p, and exists
in EA. The identities a_m² − (z² − 1) b_m² = 1, a_m(1) = 1, b_m(1) = m are Δ0 statements about this code (with an
exponential parameter) and follow by Δ0 induction on m, available in EA. Negative m: replace b_m by −b_m. Given
P(n) = 0, take (a_{n_i}, b_{n_i}); then Q := P(b_1, …, b_r) ∈ Z[z] has Q(1) = P(n) = 0, so z − 1 divides Q in
Z[z] (synthetic division, Δ0 in the code) and h := Q/(z − 1) completes the solution.
(b) Let (a, b) ∈ Q̄[z]² with a² − (z² − 1) b² = 1. If deg a ≥ 1, the leading terms force deg a = deg b + 1 and
lead(a) = ±lead(b); multiplying a + wb by (z − w)^{±1} (the sign chosen to cancel the leading term) gives a
solution with deg a smaller by one. After deg a steps one reaches (±1, 0). Hence (a, b) = ±(a_m, b_m) for some m with
|m| = deg a, and b(1) = ±m ∈ Z. This descent has length ≤ deg a, bounded by the input, and each step is an
elementary computation on codes of algebraic numbers, so the argument is a Δ0(exp) induction. Evaluating the last
equation at z = 1 gives P(b_1(1), …, b_r(1)) = 0. ∎

(The argument is Denef's, *Trans. AMS* 242 (1978); the package ProductsOfPellToriOverPolynomialRings uses it to
show undecidability in generic fibre dimension 11. The point here is only the base theory. Proposition 3 of the
companion package ProvableReductionsBetweenUndecidableProblems shows that (a) is **not** provable in IΔ0.)

**Remark 5 (one instance for a whole interval of rings).** Let R_N ⊆ R ⊆ R_C be rings of functions on X with R_N
the Nash functions and R_C the continuous ones, and σ_R(x) := "the system x has a solution in R". If T proves
R_N ⊆ R (true for every class in the stock: Nash functions are C^ω), then T ⊢ ¬σ_R(x) implies T ⊢ ¬σ_{R_N}(x).
The undecidability theorem for these rings (all rings containing global Nash functions, one computable family
Σ_w with "solvable iff w = 1 in a fixed finitely presented group") makes σ_{R_N} a Σ1 problem (Nash functions are
finitary objects) with a true reduction from K (via Novikov–Boone and the family Σ_w). Theorem 2 gives x_T with
x_T ∉ N_T(R_N); so x_T ∉ N_T(R) for every R in the interval. For R ≠ R_N the instance is a no-instance because the
cited theorem says the solvability is the same for all R in the interval. *Corrected:* this equality of solvability
across the interval is asserted by the cited theorem only for the systems Σ_w of the word-problem family, not for all
systems (for all systems it would make H10 over continuous functions equal to the c.e. set H10 over Nash functions,
which is open). The remark uses it only for x_T = Σ_{w_T}, so the conclusion stands.

**Remark 6 (degree sets).** "Some map M → N has degree d" is Σ1 (simplicial approximation: a simplicial map from
an iterated barycentric subdivision of a triangulation of M). The package SignSelectingDegreeSets shows: for every
c.e. A with 0 ∈ A ⊆ (1 + 3Z) ∪ 3Z and A ∩ 3Z = {0}, A = D(M, N) for closed oriented 8-manifolds. Apply Theorem 2
to A_q := {0} ∪ {1 : q halts}. This needs (U): the pair (M, N) is computable from an index of A. The construction
there is explicit, so (U) is very likely, but we have not written it out. Under (U): q_T yields (M_T, N_T) with
D(M_T, N_T) = {0}, and T does not prove "no map M_T → N_T has degree 1".

## 3. Size of the independent instances

Let instances be binary strings, with every string of length n an instance (for H10 with a universal polynomial:
the string is the parameter a in binary). Put m_P(T) := min { |x| : x ∈ I_T(P, σ) }.

**Theorem 7.** Let (P, σ) be Σ1 and creative.
(a) If f is a true reduction from K with |f(x)| ≤ |x| + c_f, then m_P(T) ≤ |T| + c for all T.
(b) For every n there is a theory T_n with |T_n| ≤ n + O(log n) and m_P(T_n) > n.
Hence max { m_P(T) : |T| ≤ ℓ } = ℓ ± O(log ℓ).

*Proof.* (a) Theorem 2. (b) Let k_n be the number of yes-instances of length ≤ n. T_n is EA plus the axioms ¬σ(x)
for every x of length ≤ n that is not among the first k_n yes-instances to appear in an enumeration of P. Its
enumerator needs n and k_n ≤ 2^{n+1}, i.e. n + O(log n) bits. Every added axiom is true, so T_n is sound, and it
refutes every no-instance of length ≤ n. The final sentence combines (a) and (b) (apply (b) with n = ℓ − O(log ℓ)).
∎

For H10 with Jones's universal polynomial, (a) holds with the parameter a as the instance (a is an index of the
program up to a linear-length recoding). This is the Diophantine form of Chaitin's observation that a theory of
description length ℓ settles only "ℓ bits" of a c.e. set; we do not claim it as new. What it says for tiers: the
growth of the hard core in T is the same, to within O(log ℓ), for every problem in the stock with a linear-size
reduction from K. Only the size distortion of the reduction can change it.

## 4. Collapse: the profile only sees the Π1 theorems of T

**Theorem 8.** Let (P, σ) and (P', σ') be Σ1 problems that are B-provably Σ1-complete for a theory B, and let
T, T' ⊇ B be theories.
(a) N_T(P, σ) ⊆ N_{T'}(P, σ) if and only if every Π1 theorem of T is a theorem of T'. In particular the profile of
(P, σ), restricted to extensions of B, is determined by T ↦ Th_Π1(T), and it is the same for P and P'.
(b) If f: K → P has B-provable backward half (true forward half suffices), then the disjoint pair
(P, N_T(P, σ)) is effectively inseparable.
(c) Consequently for any two such problems and any two theories T, T' ⊇ B there is a computable permutation π of N
with π(P) = P' and π(N_T(P, σ)) = N_{T'}(P', σ').

*Proof.* (a) ⇐: ¬σ(x) is Π1. ⇒: let ψ = ∀y θ(y) be a Π1 theorem of T, e_ψ the program searching for y with
¬θ(y); EA ⊢ ψ ↔ ¬σ_K(e_ψ). With f a B-provable reduction, B ⊢ ¬σ_K(e_ψ) ↔ ¬σ(f(e_ψ)). So f(e_ψ) ∈ N_T ⊆ N_{T'}
and T' ⊢ ψ.
(b) The pair (Thm_T, Ref_T) of theorems and refutable sentences of T is effectively inseparable for every
consistent c.e. T ⊇ Q (classical; Smullyan, *Theory of formal systems*, 1961). Map a sentence φ to the program g(φ)
that searches for a T-proof of φ or of ¬φ, halts if the first one found is a proof of φ, and enters a trivial loop
otherwise. If φ ∈ Thm_T then, T being consistent, no proof of ¬φ exists and g(φ) halts: g(φ) ∈ K. If φ ∈ Ref_T,
with a proof p_0 of ¬φ, then T proves the Δ0 facts "p_0 proves ¬φ" and "no p ≤ p_0 proves φ", hence that the search
ends in the loop, hence (Δ0 induction on the step count) that g(φ) never halts: g(φ) ∈ N_T(K, σ_K). The backward
half gives T ⊢ ¬σ_K(x) → ¬σ(f(x)), so f(g(φ)) ∈ N_T(P, σ), and f(g(φ)) ∈ P when φ ∈ Thm_T by the true forward half.
So (Thm_T, Ref_T) ≤_m (P, N_T(P, σ)) via f ∘ g. A pair of disjoint sets into which an effectively inseparable pair
m-reduces is effectively inseparable.
(c) Any two effectively inseparable pairs of c.e. sets are computably isomorphic (A. A. Muchnik 1958;
R. Smullyan 1961; this is the pair version of Myhill's isomorphism theorem). ∎

So the instance profile **collapses** as an invariant of problems: every B-provably complete problem has, for every
T, the same pair (P, N_T(P)) up to computable isomorphism, and the variation in T is exactly the variation of the Π1
theorems of T. It does **not** collapse as an invariant of definitions: §6 of the companion package exhibits a
definition σ' of the same set with N_T(P, σ') = ∅.

## 5. Instance-wise rank: Π1-Lindenbaum order and iterated consistency

**Definition 9.** For a base theory B and no-instances x, y put x ≼_B y if B + ¬σ(y) ⊢ ¬σ(x) ("refuting y is at
least as hard as refuting x").

**Theorem 10.** Let (P, σ) be B-provably complete via f.
(a) The map x ↦ [¬σ(x)] is a surjection from instances onto the Π1-Lindenbaum preorder of B (Π1 sentences
modulo B-provable equivalence, ordered by B-provable implication); it sends all yes-instances to the bottom class
[0 = 1] and is an isomorphism of preorders on instances. In particular the preorder (instances, ≼_B) is the same for
every B-provably complete problem, and it is dense: between two strictly ordered classes there is a third
(dual of the uniform density of Σ1 sentences, Shavrukov–Visser, *Notre Dame J. Formal Logic* 55 (2014)).
(b) If g: P → Q is a reduction whose two halves are B-provable, then x ≼_B y ⇔ g(x) ≼_B g(y). Without
provability this fails (Remark 11).

*Proof.* (a) For a Π1 ψ, ¬σ(f(e_ψ)) is B-equivalent to ψ (proof of Theorem 8(a)), so the map is onto. A yes-instance
x has B ⊢ σ(x). (b) B ⊢ ¬σ_P(x) ↔ ¬σ_Q(g(x)). ∎

**Remark 11.** With σ'(x) := σ(x) ∨ ¬Con(B) (same set, see the companion package), every ¬σ'(x) is B-equivalent to
¬σ(x) ∧ Con(B), so the image is the cone below [Con(B)], which has no element B-equivalent to a B-provable sentence.
The identity is a true reduction (P, σ) → (P, σ') that does not preserve the property "x ≡ top".

**Definition 12 (consistency rank).** Fix the natural elementary notation system for ε0 and the progression
EA_0 = EA, EA_α = EA + { Con(EA_β) : β < α } (defined by the fixed-point lemma in EA). For a no-instance x put
ρ(x) := min { α < ε0 : EA_α ⊢ ¬σ(x) }, and ρ(x) = ∞ if there is none.

**Theorem 13.** Let (P, σ) be EA-provably complete.
(a) ρ(x) < ε0 if and only if x ∈ N_PA(P, σ).
(b) The values of ρ on no-instances are exactly 0 and the successor ordinals below ε0, and ∞.
(c) ρ is preserved by every reduction whose two halves are EA-provable.

*Proof.* (a) uses the Schmerl–Beklemishev formula PA ≡_Π1 ∪_{α<ε0} EA_α (U. Schmerl 1979; L. Beklemishev,
*Proof-theoretic analysis by iterated reflection*, Arch. Math. Logic 42 (2003), with base EA): ¬σ(x) is Π1.
(b) Let x_α := f(γ_{EA_α}); by Theorem 3(b), EA ⊢ ¬σ(x_α) ↔ Con(EA_α). EA_{α+1} contains Con(EA_α), so
ρ(x_α) ≤ α + 1. For β ≤ α, EA_β ⊆ EA_α (EA-provably, by the monotonicity of the notation system) and
EA_α ⊬ Con(EA_α) by Gödel's second theorem (EA_α is sound), so ρ(x_α) = α + 1. A trivial no-instance has ρ = 0.
No limit λ occurs: a proof in EA_λ uses finitely many axioms Con(EA_{β_i}), β_i < λ, all provable in
EA_{max β_i + 1}, and max β_i + 1 < λ. Instances outside N_PA(P) have ρ = ∞ by (a).
(c) B = EA in Theorem 10(b). ∎

**Remark 14 (notation-free ranks collapse; KNOWN).** If ordinal notations are not fixed in advance, the rank
collapses: by Turing's completeness theorem for consistency progressions (A. M. Turing 1939; S. Feferman 1962 for
reflection progressions), every true Π1 sentence is provable in some T_a with |a| = ω + 1, a ∈ O. So the only rank
with content is one taken along a fixed natural notation system, as in Theorem 13.

## 5a. Prior statements (found in audit)

Theorem 8 is the instance-problem form of classical facts. (a) rests on the formalised MRDP theorem (Gaifman–Dimitracopoulos 1982): every Π1 sentence is EA-provably equivalent to the unsolvability of a specific Diophantine equation (stated informally already by Davis–Matiyasevich–Robinson 1976). (b) and (c) are Smullyan's effective inseparability of (theorems, refutables) and the theorem of Muchnik (1958) and Smullyan (1961) that effectively inseparable pairs of c.e. sets are computably isomorphic; the closest prior statement of the "proof-theoretic collapse" is Pour-El and Kripke, Deduction-preserving "recursive isomorphisms" between theories, Fund. Math. 61 (1967), which proves that suitable consistent c.e. theories are recursively isomorphic by maps preserving provability and refutability. We did not find the statement for pairs (yes-instances, T-refuted instances) of Diophantine problems; it is a short corollary and should be cited as such. (In Definition 9 the relation ≼_B is used for all instances; yes-instances go to the bottom class.)

## 6. What is proved, what is not

- Theorem 1: standard, stated for uniformity.
- Theorems 2, 3, 7, 8, 10, 13 and Lemma 4: proved here as stated, from the cited classical inputs (Gödel's second
  theorem; Smullyan and Muchnik on effective inseparability; Schmerl–Beklemishev; Shavrukov–Visser). The individual
  arguments are standard in recursion theory and proof theory; we know of no source that states them for these
  problems.
- The weakest step is Lemma 4(b): the claim that the descent on Pell points and the arithmetic of algebraic numbers
  go through in EA is argued, not written out in formal detail. Theorem 2 does not use it.
- Remark 6 depends on (U), which has not been checked against the construction.
