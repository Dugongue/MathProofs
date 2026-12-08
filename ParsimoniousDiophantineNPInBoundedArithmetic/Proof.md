# The parsimonious NP = D construction in bounded arithmetic: proofs

Status: written proof, not independently audited.

ParsimoniousDiophantineRepresentationsOfNP (cited below as **[Pars]**; itself unaudited and repaired once) proves that every nondeterministic polynomial-time machine has a polynomial-height Diophantine representation over N whose witnesses in the height box are in polynomial-time bijection with its accepting computations, so D₁ = UP and box counts are exactly #P. This note (1) re-derives the gadgets of [Pars] that carry the uniqueness and removes its one non-obvious analytic input, the Gauss–Legendre monotonicity of Padé approximants; (2) asks which theory of bounded arithmetic proves the construction; (3) records what the witnessing theorems give, and where an unconditional independence result would have to come from.

## 1. Re-derivation, and removal of the monotonicity lemma

### 1.1 What was checked

We re-derived from the text of [Pars], line by line: (F1) the basic functional relations (each auxiliary determined: z in a + z = b, the quotient and remainder, the sign-split quotient q⁺q⁻ = 0); (F2) inverses in [0, d) are unique; (F3) the Pell index argument (j₀ ≤ ℓ(t₀) < V − 2 < c − 2 and j₀ ≡ e mod c − 2 force j₀ = e); (F4) the gcd fix of the Padé multiplier L (solutions are exactly L = td with d the least common denominator; gcd(L, q, q') = 1 forces t = 1; d ≤ lcm(1..ν) ≤ 4^ν keeps L = d admissible); (R1) the characterisation of M = ∏_{U<p<2U} p through C(2U, U), gcd(M, U!) = 1 and R | (U!)^{ℓ(2U)} (Kummer's bound ν_r(C(2U,U)) ≤ log_r(2U)); (R4) the order-preserving labelling by block comparison of Z₁ and Z₂ and the residue argument for Δ. We found no error. We did not re-derive the source's soundness of the plain construction (ShortProofNPEqualsD), which [Pars] uses as a black box, nor the Padé error estimate below.

### 1.2 The one analytic input of [Pars], and how to avoid it

In (F6) [Pars] fixes the odd number a by the crossing condition λ₂(a) ≤ θ + δ < λ₂(a − 2), and uniqueness of a uses that λ₂(a) = κ_ν/π_ν is strictly decreasing in a, which [Pars] proves by identifying the Padé approximant with a Gauss–Legendre quadrature with positive weights (F5). We replace this by the error estimate that the source already needs for soundness.

**(E) (source, Lemma 4, as used in [Pars] F6).** For a > 2^{7ν}b, with b a power of two > 2ν and a odd, |λ(a, b) − log(1 + b/a)| ≤ (b/a)^{2ν+1}, where λ(a, b) is the value of the Padé gadget with parameter ν.

**Lemma 1 (discrete monotonicity from (E)).** In (F6) take the parameter of both copies of the λ₂-gadget to be ν₂ := U + 5 (instead of U + 1), and keep b = 2^{(U+3)ℓ(B)}, B ≥ (2^{16}T)^{U+2}, U ≥ 20. Then for every odd a with (a − 2)² ≥ b²B,
  λ₂(a − 2) > λ₂(a).

*Proof.* Put r = b/(a − 2) ≤ B^{−1/2}. Since a ≥ b√B ≥ 4: a ≤ 2(a − 2) and a + b ≤ 2a. The logarithmic step is
  D := log(1 + b/(a−2)) − log(1 + b/a) = log(1 + x), x = 2b/((a − 2)(a + b)) ≤ 1,
so D ≥ x/2 = b/((a − 2)(a + b)) ≥ b/(4(a − 2)²) = r²/(4b). By (E) the two errors are at most r^{2ν₂+1} each (b/a < r). So λ₂(a − 2) − λ₂(a) ≥ r²/(4b) − 2r^{2ν₂+1}, which is positive iff 8b·r^{2ν₂−1} < 1. Now b ≤ (2B)^{U+3} and r^{2ν₂−1} ≤ B^{−(U+4.5)}, so 8b·r^{2ν₂−1} ≤ 2^{U+6}B^{−3/2} < 1 because B ≥ 2^{16(U+2)}. The hypothesis of (E), a > 2^{7ν₂}b, holds because a ≥ b√B ≥ b·2^{8(U+2)} > b·2^{7(U+5)} for U ≥ 20. ∎

**Lemma 2 (the rest of F6 survives).** With ν₂ = U + 5:
(a) existence of a crossing: at the bottom of the range λ₂(a − 2) ≈ B^{−1/2} > θ + δ, and λ₂ → 0, as in [Pars] (independent of ν₂);
(b) at the crossing, |λ₂(a) − θ| ≤ δ: the step is at most 2b/(a − 2)² + 2r^{2ν₂+1}, which is smaller than [Pars]'s bound with ν = U + 1, hence < δ;
(c) soundness of the binomial gadget (source, Lemma 5) uses only |λ₂ − log(1 + b/a)| ≤ (b/a)^{2U+3}, which (E) gives a fortiori for ν₂ ≥ U + 1;
(d) uniqueness of all Padé auxiliaries for fixed (a, b, ν₂) is (F4), which holds for every ν;
(e) the box budget grows by a constant factor (the gadget's numbers are digits of the ν₂-th power).
So the parsimonious construction holds with ν₂ = U + 5, and by Lemma 1 the crossing a is unique. ∎

**Consequence.** Theorem 1 of [Pars] (parsimonious NP = D in the box, over N) needs no analytic input beyond the source's own Lemma 4. The Gauss–Legendre identification (F5) can be dropped.

## 2. Which theory proves the construction

Formalisation. For a nondeterministic one-tape machine 𝔐 with polynomial clock, let Acc_𝔐(x, c) say that c is an accepting tableau (a Σᵇ₀ / AC⁰ property of c). The parsimonious theorem for 𝔐 is the pair of universal statements, for the representation F_𝔐 and witness maps φ, ψ:
- (P1) ∀x ∀c [Acc_𝔐(x, c) → φ(x, c) ∈ Box(x) ∧ F_𝔐(x, φ(x, c)) = 0 ∧ ψ(x, φ(x, c)) = c];
- (P2) ∀x ∀w [w ∈ Box(x) ∧ F_𝔐(x, w) = 0 → Acc_𝔐(x, ψ(x, w)) ∧ φ(x, ψ(x, w)) = w].
(P1) is completeness with the canonical witness, (P2) is soundness plus uniqueness. Together they say "witnesses of F_𝔐 are in definable bijection with accepting computations", the first-order content of D₁ = UP and of "box counts are #P".

**Proposition 3 (complexity of the witness maps).** ψ is a projection-like AC⁰ map (the tableau bits are read from the idempotents s of the inclusion gadgets). φ is polynomial-time. Every auxiliary of φ except one is computable in uniform TC⁰: Pell numbers u_j(C) with j polynomial (powering in Z[√(C² − 4)] by the binomial theorem, an iterated sum of polynomially many TC⁰ terms); binomial coefficients C(T, U) with U polynomial (iterated product and division, Hesse–Allender–Barrington 2002); digits of ((R + a)(R + a + b))^ν; U!, C(2U, U) and M; CRT representatives and inverses modulo p^{2k} for primes p < 2U (inverse modulo p by table, then the geometric series Σ e^i for the lift, an iterated sum of powers); the order wires of R4. The exception is the coprimality certificate in (F4): an inverse modulo gcd(q, q')/g, which needs a general modular inverse (extended Euclid), not known to be in NC.

**Theorem 4 (provability).**
(a) If S¹₂ proves the soundness of the plain construction of the source (the statement "every box solution of the source's system yields an accepting tableau"), then S¹₂ proves (P1) and (P2) for every 𝔐, with the construction of §1.
(b) If VTC⁰ proves that soundness statement and the coprimality certificate in (F4) is replaced by a TC⁰-computable canonical choice of the Padé multiplier, then VTC⁰ proves (P1) and (P2).

*Proof.* (a) φ and ψ are polynomial-time, hence PV-definable, and S¹₂ is conservative over PV for these universal statements. For (P1), each gadget's canonical auxiliary satisfies its defining equations by a polynomial identity or a computation whose correctness is proved by length induction on the computation (Euclid's algorithm for the inverses, the Pell recursion for |t| steps, the binomial theorem for polynomially many terms). For (P2), the soundness part is the assumed statement; the uniqueness part consists of: the Pell index argument (a congruence and a size bound); uniqueness of quotient, remainder and inverses in a range (a divisibility argument); the Padé gcd argument (if L = td then t divides gcd(L, q, q')); Lemma 1 (a comparison of explicit rationals, using (E), which is part of the assumed soundness); the M characterisation (Kummer's bound and the fact that every prime in (U, 2U) divides C(2U, U) once, statements about numbers below 2U, proved by bounded counting); and the block comparisons in R4 and R5 (CRT uniqueness modulo Q, and digit comparison in base 2^K). Each is provable in S¹₂ by sharply bounded or length induction on open PV formulas. (b) The same list, with Jeřábek's theorem that VTC⁰ proves the totality and basic properties of iterated multiplication (Arch. Math. Logic 61, 2022); the only step outside TC⁰ is the general inverse, excluded by hypothesis. ∎

**Status of the hypotheses.** BoundedArithmeticNPEqualsD (this project; unaudited) states that S¹₂ proves NP = D (its Theorem A) and that VTC⁰ proves the bounded form, including the Padé sequences, Pell by index size and a gcd-free treatment of M. If those statements hold for the source's construction, Theorem 4(a) is unconditional and 4(b) is reduced to replacing one gcd certificate. We did not audit them.

**Counting theories.** In VTC⁰ the count of an exponentially large box set is not a term, so "c_F = #accepting paths" is not expressible as an equation of numbers; (P1)–(P2) are its first-order content. In any extension with a counting function for polynomial-time definable sets that proves invariance of counts under definable bijections (the basic axiom of every such counting theory), (P1)–(P2) give the count equality at once, and with it the characterisations of ⊕P, C₌P, PP, GapP and SPP of [Pars], Corollary 2.

## 3. What the witnessing theorems give

**Proposition 5.** Let F, G be polynomial-height representations, and let φ_FG(x) be the Σᵇ₁ sentence ∀x [∃w ∈ Box(x) F(x, w) = 0 ∨ ∃w ∈ Box(x) G(x, w) = 0].
(a) If S¹₂ ⊢ φ_FG and F, G have no common x (true), then S_F ∈ P, and a witness for whichever side holds is found in polynomial time.
(b) If T¹₂ ⊢ φ_FG, then the search problem "find a witness for F or for G" is in PLS.
(c) If F and G are single-fold (D₁ representations, available for every UP ∩ coUP set by [Pars]), the same holds with "S_F ∈ P" replaced by "the unique witness is found in polynomial time".

*Proof.* Buss's witnessing theorem for S¹₂ (Σᵇ₁-definable functions are polynomial-time) and Buss–Krajíček for T¹₂ (Σᵇ₁ search problems are in PLS). The disjointness makes the witness decide membership. ∎

**Examples.** (i) The set {(n, k) : n has a prime factor ≤ k} is in UP ∩ coUP, so it has complementary single-fold representations by [Pars]. If S¹₂ proved their complementarity, factoring would be in FP. (ii) Lagrange's theorem as the Σᵇ₁ statement ∀n ∃a, b, c, d ≤ n (a² + b² + c² + d² = n): if S¹₂ proved it, a deterministic polynomial-time algorithm for four squares would follow; only randomized ones are known (Rabin–Shallit 1986; Pollack–Treviño 2018 unconditionally). It is provable in IΔ₀ + weak pigeonhole (Berarducci–Intrigila 1991). These are instances of a known pattern; we record them because they tie the search classes of TotalDiophantineSearchProblems to provability.

## 4. Unconditional independence above "multiplication as a relation"

The project's unconditional result (BoundedArithmeticNPEqualsD, Theorem 4 there): the true universal theory of AC⁰ functions with # and multiplication only as a relation does not prove MRDP, not even parity ∈ ∃ ∩ ∀. The next levels are: (α) the same with polynomially many unnested product checks (the counting lemma there needs rd < m/2 for r checks of degree d, which fails for r polynomial); (β) AC⁰[p] with multiplication as a relation; (γ) multiplication as a function, where MRDP becomes equivalent to NP ⊆ TC⁰ (conditional). The parsimonious version adds nothing at level (α): the gadgets above need multiplication of long numbers as a function (iterated multiplication), which already puts the witness maps at level (γ). So an unconditional independence result for the parsimonious statement would have to be proved at level (α) or (β), with the same lower-bound difficulty as for MRDP itself. **OPEN.** We did not find a proof at either level.

## 5. Results

| # | Statement | Status |
|---|---|---|
| 1 | Gadgets of [Pars] that carry uniqueness: re-derived, no error found | CHECKED |
| 2 | With ν₂ = U + 5 the Padé approximant is strictly decreasing on the relevant odd a, from the source's error estimate; Gauss–Legendre monotonicity is not needed | PROVED (given the source's Lemma 4) |
| 3 | Witness maps: ψ in AC⁰; φ polynomial-time, and in uniform TC⁰ except one gcd certificate | PROVED |
| 4 | S¹₂ proves the bijection form (P1)–(P2) of D₁ = UP and #P = box counts | CONDITIONAL on S¹₂-provable soundness of the plain construction (stated, unaudited, in BoundedArithmeticNPEqualsD) |
| 5 | VTC⁰ proves the same | CONDITIONAL as in 4 for VTC⁰, and on a TC⁰ canonical choice of the Padé multiplier |
| 6 | S¹₂-provable complementarity of two polynomial-height representations puts the set in P (T¹₂: PLS) | KNOWN pattern (Buss; Buss–Krajíček) |
| 7 | Unconditional independence one level above multiplication-as-relation | OPEN |

## 6. Weakest step

Lemma 1 depends on the exact form of the source's error estimate (E), quoted from [Pars] and not re-derived here. Theorem 4 is conditional on the formalisation of the plain construction.
