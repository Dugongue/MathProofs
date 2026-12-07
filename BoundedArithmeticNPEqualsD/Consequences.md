# Consequences

> **Status.** Informal written proofs, self-checked, for review. Part of [Bounded arithmetic proves NP = D](README.md).

*Theorem A* below is Theorem 1 of the README: every Σᵇ₁ formula is Diophantine, provably in S¹₂. "From memory" marks facts that were not looked up.

## Summary

| | Result | Status |
|---|---|---|
| A1 | T ⊢ MRDP ⟺ T ⊢ NP = coNP ⟺ semiring embeddings between models of T are elementary for bounded formulas (T bounded, T ⊇ S¹₂) | proved; new content is Theorem A |
| A2 | Every semiring homomorphism between models of S¹₂ preserves all polynomial time functions | proved |
| A3 | **NP = coNP is true ⟺ S¹₂ + π ⊢ MRDP for some true ∀Σᵇ₁ sentence π. P = NP is true ⟺ the same with π a true ∀Πᵇ₁ sentence** | proved |
| B1 | S¹₂ ⊢ MRDP ⟺ S¹₂ ⊢ P = NP | proved |
| B2 | S¹₂ + true ∀Πᵇ₁ sentences + totality of X ⊢ MRDP ⟺ NP = coNP and TFNP ⊆ FP^X. So T¹₂ ⊢ MRDP implies NP = coNP and TFNP ⊆ FP^PLS | proved |
| B3 | Tⁱ₂ ⊢ MRDP ⟺ Tⁱ₂ ⊢ "Gᵢ is polynomially bounded" | proved from cited facts |
| C1 | S¹₂ proves MRDP for small numbers. It does not give NE ⊄ LINH | proved |
| C2 | IΔ₀+exp ⊢ MRDP (Gaifman–Dimitracopoulos) follows in three lines | proved |
| D1 | Tⁱ₂ = S¹₂ + IEᵢ and Sⁱ₂ = S¹₂ + LIND(Eᵢ), where Eᵢ has only bounded quantifiers in front of one polynomial equation or inequation | proved |
| D2 | IE₁+Ω₁ = T¹₂? Equivalent to IE₁+Ω₁ ⊢ S¹₂ | **open** |
| E1 | S¹₂ + totality of f: MRDP ⟺ NTIME = coNTIME for the matching time class. For Ω₂: quasipolynomial time | proved |

## 0. Conventions and standard facts

L_ar = {0, 1, +, ·, ≤}. L₂ is Buss's language. Variables range over the natural numbers of the model. A *bounded formula* is a Σᵇ_∞ formula of L₂. A theory T is *bounded* if its axioms are universal closures of bounded formulas. Sⁱ₂, Tⁱ₂, S₂ are bounded, and stay bounded after adding any Π₁ axioms ∀x φ with φ bounded.

A formula is *Diophantine in T* if T proves it equivalent to some ∃y p(x,y) = q(x,y), with y a tuple and p, q polynomials over N. **T ⊢ MRDP** means that every bounded formula is Diophantine in T. **T ⊢ NP = coNP** means that every Πᵇ₁ formula is T-equivalent to a Σᵇ₁ formula. Taut(τ) is the usual Πᵇ₁ formula, and Sat(τ,a) says that a satisfies τ. **T ⊢ P = NP** means that for some polynomial time f, T proves: Sat(τ,a) → Sat(τ,f(τ)).

Facts used (F2–F7 cited from memory; all are textbook material, Buss 1986, Krajíček 1995).

- **F1 (one equation).** Over S¹₂, Diophantine formulas are closed under ∧, ∨, ∃, and contain x ≤ y and x ≠ y. Proof: x ≤ y is ∃z x+z = y; x ≠ y is x+1 ≤ y or y+1 ≤ x. The conjunction of p=q and p′=q′ is p²+q²+p′²+q′² = 2pq+2p′q′. The disjunction is pp′+qq′ = pq′+qp′. These use only the axioms of discretely ordered rings. So every existential L_ar formula is Diophantine.
- **F2 (Parikh).** If T is bounded, φ bounded and T ⊢ ∀x∃y φ, then T ⊢ ∀x∃y≤t(x) φ for some monotone term t.
- **F3 (Buss).** If S¹₂ ⊢ ∀x∃y φ with φ ∈ Σᵇ₁, some polynomial time f has S¹₂ ⊢ φ(x,f(x)) (f added by its provable definition). This relativizes to S¹₂(h) for a new function h bounded by a term: then f is polynomial time with oracle h.
- **F4.** In S¹₂, polynomial time predicates are Δᵇ₁; every Σᵇ₁ formula is equivalent to ∃y≤t R with R polynomial time; and S¹₂ proves that Taut is complete: for each Πᵇ₁ formula φ there is a polynomial time g with S¹₂ ⊢ φ(x) ↔ Taut(g(x)).
- **F5.** Sⁱ⁺¹₂ is ∀Σᵇ_{i+1}-conservative over Tⁱ₂ (i ≥ 1).
- **F6.** The ∀Σᵇ₁ theorems of T¹₂ are witnessed by PLS problems (Buss–Krajíček). T²₂: coloured PLS (Krajíček–Skelley–Thapen). Tⁱ₂: the game induction classes GIᵢ (Skelley–Thapen).
- **F7 (Krajíček–Pudlák).** For i ≥ 1, Tⁱ₂ proves that quantifier-free formulas with a Gᵢ-proof are tautologies. If Tⁱ₂ proves the soundness of a proof system Q, then S¹₂ proves that Gᵢ simulates Q with polynomial size. The same holds for S¹₂ and EF.

**Lemma 0.** Let T ⊇ S¹₂ be bounded. If φ is Diophantine in T, via p, q, there is a term t with T ⊢ φ(x) ↔ ∃y≤t(x) p=q. In particular φ is T-equivalent to a Σᵇ₁ formula.

*Proof.* T ⊢ ∀x∃y (¬φ(x) ∨ p=q). Apply F2. The direction ← holds because T proves it for all y. ∎

**L₂ is superfluous.** Graphs of the symbols of L₂ are Δᵇ₁, so by Theorem A they are Diophantine in S¹₂. So every T ⊇ S¹₂ is a definitional extension of an L_ar theory, and below "model of T" may be read as "semiring that is a model of T".

## 1. MRDP, NP = coNP, models

**Theorem A1.** Let T ⊇ S¹₂ be a bounded theory. The following are equivalent.
1. T ⊢ MRDP.
2. Every formula ∀y≤z p(x,y) ≠ q(x,y), with p, q polynomials, is Diophantine in T.
3. T ⊢ NP = coNP.
4. There are a polynomial time Q and a term t such that T proves: ∀τ [∃a≤τ ¬Sat(τ,a) ∨ ∃w≤t(τ) Q(τ,w)] and Q(τ,w) → Taut(τ). (A polynomially bounded proof system, provably sound and complete.)
5. If M and N are models of T and h: M → N is an embedding of semirings, then h preserves and reflects all bounded formulas.
6. The same as 5, for M a subsemiring cofinal in N.

*Proof.* 1⇒2 is trivial.

2⇒3. Let φ(x) be Πᵇ₁. By Theorem A and Lemma 0, S¹₂ ⊢ ¬φ(x) ↔ ∃y≤t(x) p=q. So φ(x) ↔ ∃z [z = t(x) ∧ ∀y≤z p(x,y)≠q(x,y)]. The first conjunct is Δᵇ₁, so Diophantine by Theorem A. The second is Diophantine in T by 2. By F1, φ is Diophantine in T, hence Σᵇ₁ in T by Lemma 0.

3⇒1. By 3, T-equivalence to a Σᵇ₁ formula is preserved by negation. It is clearly preserved by ∧, ∨ and bounded ∃, hence also by bounded ∀. So every bounded formula is T-equivalent to a Σᵇ₁ formula, and Theorem A applies.

3⇔4. If 3 holds, Taut(τ) is T-equivalent to some ∃w≤t Q(τ,w) with Q polynomial time (F4); this is 4. Given 4, Taut(τ) ↔ ∃w≤t Q(τ,w) in T, and Taut is complete (F4).

1⇒5. By 1 and F1, every bounded formula and its negation are equivalent in T to positive existential L_ar formulas. Homomorphisms preserve these.

5⇒6 is trivial. 6⇒5: let M ⊆ N, and let N′ be the set of elements of N below some element of M. N′ is closed under # because M is: the function # agrees in M and N, its graph being Diophantine (Theorem A), and # is monotone. So N′ is an initial segment closed under the functions of L₂. Bounded formulas are absolute between N′ and N, and T is bounded; so N′ is a model of T. Apply 6 to M ⊆ N′.

5⇒3. By 5, a Πᵇ₁ formula φ is preserved upwards between models M ⊆ N of T (in L_ar). By the Łoś–Tarski theorem relative to T, φ is T-equivalent to an existential L_ar formula, so it is Diophantine in T (F1), so Σᵇ₁ in T (Lemma 0). ∎

**Which T?** Boundedness is used for Parikh's theorem. 3⇒1 holds for every T ⊇ S¹₂. 1⇒3 fails as a method when T proves exp. Adding Π₁ axioms is harmless. Applied to T = S₂ = IΔ₀+Ω₁: the Gaifman–Dimitracopoulos conjecture says exactly that IΔ₀+Ω₁ does not prove NP = coNP.

**Remark (what MRDP depends on).** By 4, T ⊢ MRDP holds iff S¹₂ plus the ∀Σᵇ₁ theorems of T proves MRDP: both sentences in 4 are ∀Σᵇ₁. And if T ⊢ MRDP, all bounded formulas are Σᵇ₁ in T, so T itself is axiomatized by ∀Σᵇ₁ sentences; Tⁱ₂ ⊢ MRDP with i ≥ 1 gives Tⁱ₂ = S₂. By F5, Sⁱ⁺¹₂ ⊢ MRDP ⟺ Tⁱ₂ ⊢ MRDP for i ≥ 1. By compactness (4 is one sentence), S₂ ⊢ MRDP iff some Tⁱ₂ does, and then S₂ = Tⁱ₂ is finitely axiomatizable.

**Remark (IΔ₀).** If IΔ₀ ⊢ MRDP, then IΔ₀+Ω₁ proves 2, hence IΔ₀+Ω₁ *proves* NP = coNP. Wilkie's remark gives its truth.

**Theorem A2.** Let h: M → N be a map between models of S¹₂ that preserves 0, 1, + and ·. Then h is injective and preserves and reflects every Δᵇ₁ formula. So it commutes with all polynomial time functions.

*Proof.* If h(x) = h(y) and x < y, then y = x+z+1 and h(z)+1 = 0, impossible. Let R be Δᵇ₁. By Theorem A, R and ¬R are Diophantine in S¹₂, and homomorphisms preserve Diophantine formulas. Apply this to graphs. ∎

**Proposition A2′ (one model).** For M ⊨ S¹₂ and τ ∈ M, the following are equivalent: (i) τ has no EF-proof in M; (ii) some semiring extension N ⊇ M with N ⊨ S¹₂ contains a falsifying assignment for τ.

*Proof.* (ii)⇒(i): an EF-proof in M is one in N (A2), and S¹₂ proves the soundness of EF. (i)⇒(ii): by the known theorem (Krajíček 1995, Cor. 15.3.10, seen only as quoted in Alam–Moniri; and its proof), M has an extension N₀ ⊨ PV₁ in the language PV with a falsifying assignment. PV₁ is the universal part of S¹₂(PV), so N₀ embeds in a model N of S¹₂(PV). ∎

**Theorem A3.**
(i) NP = coNP ⟺ some consistent bounded T ⊇ S¹₂ proves MRDP ⟺ S¹₂ + π ⊢ MRDP for some true ∀Σᵇ₁ sentence π.
(ii) P = NP ⟺ S¹₂ + π ⊢ MRDP for some true ∀Πᵇ₁ sentence π.

*Proof.* (i) If T is consistent, bounded and proves MRDP, then T ⊢ ∀τ(Taut(τ) ↔ σ(τ)) with σ ∈ Σᵇ₁, by A1. This is true in N: were it false at some n, the failure at n would be a true bounded sentence, which S¹₂ proves. So NP = coNP. Conversely, if NP = coNP, take a polynomially bounded sound proof system Q. The sentences of A1(4) are true and together form one ∀Σᵇ₁ sentence π. By A1, S¹₂+π ⊢ MRDP.

(ii) Let f solve SAT in polynomial time. Let π be ∀τ,a (Sat(τ,a) → Sat(τ,f(τ))), a true ∀Πᵇ₁ sentence. In S¹₂+π, Taut(τ) is equivalent to ¬Sat(¬τ, f(¬τ)), so NP = coNP holds and A1 applies. Conversely let π = ∀u α(u) be true, α ∈ Πᵇ₁, and S¹₂+π ⊢ MRDP. Take Q, t from A1(4). Then S¹₂ ⊢ ∃u ¬α(u) ∨ ∃a≤τ ¬Sat(τ,a) ∨ ∃w≤t(τ) Q(τ,w). By F2 the first quantifier can be bounded, so this is ∀Σᵇ₁. By F3, a polynomial time f finds from τ one of: u with ¬α(u); a falsifying assignment; w with Q(τ,w). As π is true, the first never happens. S¹₂+π is true, so Q is sound. So f decides Taut. ∎

So the truth of NP = coNP and of P = NP are both questions about which true universal sentences must be added to S¹₂ to obtain MRDP.

## 2. S¹₂, T¹₂ and the levels

**Theorem B1.** S¹₂ ⊢ MRDP ⟺ S¹₂ ⊢ P = NP ⟺ PV₁ ⊢ P = NP. In that case S₂ = S¹₂.

*Proof.* If S¹₂ ⊢ P = NP, then S¹₂ ⊢ NP = coNP, so MRDP by A1. Conversely, take Q, t from A1(4) for T = S¹₂. The first sentence there is ∀Σᵇ₁, so by F3 some polynomial time f satisfies, provably in S¹₂: ¬Sat(τ,f(τ)) or Q(τ,f(τ)). Soundness of Q gives Taut(τ) ↔ Q(τ,f(τ)) in S¹₂. So a falsifiable τ is falsified by f(τ): not Taut(τ), hence not Q(τ,f(τ)), hence ¬Sat(τ,f(τ)). Applied to negations, this is P = NP. The statement is ∀Πᵇ₁, and S¹₂ is ∀Σᵇ₁-conservative over PV₁. Finally, every bounded formula is then Δᵇ₁ in S¹₂, so S¹₂ has all bounded length induction, i.e. S₂. ∎

So **S¹₂ ⊬ MRDP if P ≠ NP.** More exactly, S¹₂ ⊬ MRDP iff S¹₂ + {"f does not solve SAT" : f polynomial time} is consistent. (If not, by compactness S¹₂ proves that one of f₁,…,f_k always works; then "run all, output a satisfying assignment found" provably works.) Whether this consistency can be proved outright is open as far as we know.

**Theorem B2.** Let X(x,y) be a total NP search problem: X is polynomial time, and y ≤ t(x) exists for every x ∈ N. Let T_X be S¹₂ + all true ∀Πᵇ₁ sentences + ∀x∃y≤t(x) X(x,y). Then T_X ⊢ MRDP ⟺ NP = coNP and TFNP ⊆ FP^X. (FP^X: polynomial time with queries to X, correct for every choice of answers.)

*Proof.* ⇒. NP = coNP by A3. Let Q, t′ be as in A1(4) for T_X, and let h be a new function symbol with h(x) ≤ t(x). Finitely many true ∀Πᵇ₁ sentences are used; write them as ∀u α(u). Then S¹₂(h) proves
∃x ¬X(x,h(x)) ∨ ∃u ¬α(u) ∨ ∃a≤τ ¬Sat(τ,a) ∨ ∃w≤t′(τ) Q(τ,w).
Use F2 and the relativized F3: some f^h finds one of these. If h answers X correctly, the first two are impossible. So finding a falsifying assignment or a Q-proof for τ is in FP^X. Now let Y(x,y) be any total NP search problem. From x form the formula τ_x that says "no y solves Y for x". Since Y is total, τ_x is falsifiable; T_X is true, so Q is sound and τ_x has no Q-proof. So f^h yields a falsifying assignment, hence y.

⇐. Let Q be a sound polynomially bounded proof system. "Falsify τ or find a Q-proof of τ of size at most t′" is total, so it is solved by some f in FP^X. The sentences "every run of f on τ in which all answers satisfy X ends with a falsifying assignment or a Q-proof" and "Q is sound" are true and ∀Πᵇ₁. S¹₂ + totality of X proves that a run with correct answers exists: by length induction on k for the Σᵇ₁ formula "there is a correct run of k steps". So T_X proves A1(4). ∎

Cases.
- X trivial: NP = coNP and TFNP = FP. This is P = NP, in agreement with A3(ii).
- X all of TFNP (finitely many at a time): NP = coNP, as in A3(i).
- **T¹₂.** By F6 and B2, T¹₂ + true ∀Πᵇ₁ ⊢ MRDP ⟺ NP = coNP and TFNP ⊆ FP^PLS (= PLS, as PLS is closed under Turing reductions; cited from memory, Buss–Johnson). So T¹₂ ⊬ MRDP, and S²₂ ⊬ MRDP, if **NP ≠ coNP or some NP search problem does not reduce to PLS** (for example one of PPAD, PPP).
- **Tⁱ₂.** The same with GIᵢ. T²₂: coloured PLS.

(The search for a witness of a ∀Σᵇ₁ theorem of Tⁱ₂ reduces to a problem whose totality Tⁱ₂ proves, so "X = GIᵢ" is legitimate on both sides.)

**Theorem B3.** For i ≥ 1: Tⁱ₂ ⊢ MRDP ⟺ for some term t, Tⁱ₂ proves that every tautology τ has a Gᵢ-proof of size at most t(τ). The same for S¹₂ and EF.

*Proof.* ⇐ is A1(4) with Q = Gᵢ, using F7. ⇒: take Q, t from A1(4). By F7, Gᵢ simulates Q, provably in S¹₂. ∎

So S₂ ⊢ MRDP iff for some i, S₂ proves that Gᵢ is polynomially bounded. (⇒: some Tⁱ₂ ⊢ MRDP. ⇐: soundness is in Tⁱ₂ ⊆ S₂.)

## 3. Small numbers

**Theorem C1.** For every Δ₀ formula φ(x) of L_ar there are p, q with S¹₂ ⊢ ∀x,z [2^x ≤ z → (φ(x) ↔ ∃y p(x,y) = q(x,y))]. So S¹₂, and IΔ₀+Ω₁, proves MRDP for small numbers in the sense of arXiv 2211.06121, Definition 5.3.

*Proof.* Let s be a monotone polynomial bounding all quantified variables in φ(x). S¹₂ ⊢ 2^x = z → s(x) ≤ |t(z)| for a suitable term t. Let φ♯(x,z) be φ with every quantifier Qv≤r replaced by Qv≤|t(z)| restricted to v≤r. It is sharply bounded, and S¹₂ ⊢ 2^x = z → (φ(x) ↔ φ♯(x,z)). The formula ∃z [2^x = z ∧ φ♯(x,z)] has a Δᵇ₁ matrix, so by Theorem A the matrix is ∃y p(x,z,y) = q(x,z,y) in S¹₂. If 2^x exists, then φ(x) ↔ ∃z,y p = q. For several variables use the sum of the powers. ∎

**What it gives.** It shows that their hypothesis becomes a theorem once Ω₁ is added. It does **not** give NE ⊄ LINH: their Theorem 5.4 needs a theory in which Parikh's bound is a polynomial, so that solutions at x = n have O(n) bits times a function of |φ|. With Ω₁ the bound is n^{f(|φ|)} bits; this puts p-Δ₀-Truth in nondeterministic time n^{f(k)}, which is trivial. Whether IΔ₀ proves MRDP for small numbers stays open, and none of their questions falls. The remaining gap is sharp: Δ₀ formulas at n must get solutions of f(φ)·n bits, while Theorem A gives a power of n that grows with φ.

**Corollary C2 (Gaifman–Dimitracopoulos).** IΔ₀+exp ⊢ MRDP. *Proof.* IΔ₀+exp contains S¹₂, and 2^x exists for all x. Use C1. ∎ This proof isolates the role of exp: it makes every quantifier sharply bounded.

## 4. Bounded existential induction

Eᵢ: formulas Q₁y₁≤t₁ … Qᵢyᵢ≤tᵢ θ, with alternating blocks starting with ∃, all tⱼ polynomials, and θ the equation p = q if the last block is ∃, and p ≠ q if it is ∀. So E₁ says "p = q has a solution in a box". IEᵢ is the scheme χ(0) ∧ ∀u<a (χ(u) → χ(u+1)) → χ(a), and LIND(Eᵢ) the same with a replaced by |a|; χ ∈ Eᵢ, with parameters.

**Theorem D1.** For i ≥ 1: Tⁱ₂ = S¹₂ + IEᵢ, and Sⁱ₂ = S¹₂ + LIND(Eᵢ).

So over S¹₂, sharply bounded quantifiers are eliminable: the hierarchies of Buss and of bounded quantifier alternations over polynomials coincide, level by level.

*Proof.* ⊇: in S¹₂ a block of quantifiers contracts to one, so Eᵢ formulas are Σᵇᵢ.

⊆. A *strict* Σᵇᵢ formula is ∃y₁≤t₁∀y₂≤t₂…Qyᵢ≤tᵢ ψ, with L₂-terms tⱼ and sharply bounded ψ; strict Πᵇᵢ is dual.

*Step 1: on each interval u ≤ a, a strict Σᵇᵢ formula χ(u) is an Eᵢ formula with parameters.* Choose z₀ above the values of all tⱼ for u ≤ a (monotone terms). For u ≤ a, χ(u) ↔ ∃y₁≤z₀∀y₂≤z₀…Qyᵢ≤z₀ ψ′, where ψ′ contains the conditions yⱼ ≤ tⱼ and is Δᵇ₁. If the last block is ∃, Theorem A and Lemma 0 give p, q, t with ψ′ ↔ ∃v p=q ↔ ∃v≤t p=q. Let z₁ be the value of t at the maximal arguments. For arguments in range, ψ′ ↔ ∃v≤z₁ p=q: from left to right by the bound and monotonicity; from right to left because *every* solution v is sound. Merge v into the last block. If the last block is ∀, apply this to ¬ψ′: ψ′ ↔ ∀v≤z₁ p≠q. The result is Eᵢ with parameters z₀, z₁, a. So S¹₂+IEᵢ proves induction for strict Σᵇᵢ formulas, and S¹₂+LIND(Eᵢ) proves length induction for them.

*Step 2: strictness costs nothing.* Claim: S¹₂ + length induction for strict Σᵇᵢ proves that Σᵇᵢ formulas are equivalent to strict ones. For i = 1 this is a theorem of S¹₂. Let i > 1. Strict Σᵇ_{i−1} formulas are strict Σᵇᵢ, so by induction on i our theory contains S^{i−1}₂, and Σᵇ_{i−1} and Πᵇ_{i−1} formulas are equivalent to strict ones. Strict Σᵇᵢ formulas are closed under ∧, ∨ and bounded ∃ by pairing. For sharply bounded ∀, let ψ(k,y) be strict Πᵇ_{i−1} and suppose ∀k<|a| ∃y≤t ψ(k,y), t not depending on k. Prove by length induction on l ≤ |a|: ∃w≤s(a) ∀k<l [(w)_k ≤ t ∧ ψ(k,(w)_k)]. Here ∀k<l[…] is Πᵇ_{i−1}, hence equivalent to a strict Πᵇ_{i−1} formula, so the induction formula is strict Σᵇᵢ. At l = |a| this gives the strict form of ∀k<|a|∃y≤t ψ. The claim follows by induction on the formula.

Induction implies length induction. So the two theories prove induction, respectively length induction, for all Σᵇᵢ formulas. ∎

**D2. Is IE₁+Ω₁ equal to T¹₂? Open.** By D1 it is equivalent to: IE₁+Ω₁ ⊢ S¹₂. (Ω₁ is stated here with # as a symbol.) What is known:
- Kaye, *Diophantine induction* (read only as a zbMATH review): parameter-free IE₁ plus an ∀∃ axiom E of exponential growth proves MRDP. With exponentiation, E₁ induction is therefore all of IΔ₀. D1 is the analogue below exp, but over S¹₂ instead of PA⁻.
- D'Aquino, *Pell equations and exponentiation in fragments of arithmetic* (abstract only): in the language with #, the graph of exponentiation is E₁, and the recursion laws are provable in the corresponding fragment.
- Pollett, *On the bounded version of Hilbert's tenth problem* (abstract only): I⁵E₁ proves neither D = NP nor MRDP. So some induction is needed.

What is missing is one E₁ formula C(l,w), for each E₁ formula A, with IE₁+Ω₁ ⊢ "C(0,w), and C(l+1,w) ↔ C(l,w) ∧ A(l,(w)_l)". A direct proof needs the infrastructure of our NP = D proof (binomial C(2U,U), the product M of primes in (U,2U), the labels E) without coded sequences. Once this infrastructure exists for a fixed U, inclusion itself is within reach: "there is an idempotent s mod Q with Σ(sE) = ⌊a/2^j⌋·2^j" is E₁ and grows by one row at a time. This is not carried out. **Weakest base theory:** nothing below S¹₂ is proved. Theorem A needs enough induction to exclude I⁵E₁.

## 5. Other growth axioms

Let λ: N → N be nondecreasing with λ(n) ≥ n², and suppose S¹₂ proves these properties for a polynomial time definition of the capped function (n,m) ↦ min(λ(n),m), with n, m in unary. Put f(x) = 2^{λ(|x|)}. Then min(f(x),z) is polynomial time, so "y = f(x)" is Δᵇ₁. Let S¹₂(f) be S¹₂ + ∀x∃y y = f(x). *Bounded(f)* formulas may use f-terms as bounds. Examples: Ω_k for each k ≥ 2 (up to closure), and λ(n) = 2ⁿ, which is exp.

Let NT_f be the sets of N defined by Σᵇ₁(f) formulas: nondeterministic time |τ(x)|^{O(1)}, τ an f-term. For Ω₁ this is NP; for Ω₂, nondeterministic quasipolynomial time 2^{(log n)^{O(1)}}; for Ω₃, 2^{2^{(log log n)^{O(1)}}}; and so on.

**Lemma E0.** S¹₂(f) proves length induction for Σᵇ₁(f) formulas, and every Σᵇ₁(f) formula is Diophantine in S¹₂(f).

*Proof.* Let φ(x) be Σᵇ₁(f), and τ a monotone f-term bounding all its quantified variables and subterms. For z ≥ τ(x), φ(x) ↔ φ^{[z]}(x), where all quantifiers Qv≤s become Qv≤z with v≤s (sharply bounded ones Qv≤|z| with v≤|s|), and f is replaced by min(f,z). The formula φ^{[z]} is Σᵇ₁ in L₂. For length induction up to |a| take z = τ(a). Also φ(x) ↔ ∃z [z = τ(x) ∧ φ^{[z]}(x)], and z = τ(x) is Δᵇ₁: evaluate τ with f capped at z+1 and compare. So the bracket is Σᵇ₁; apply Theorem A. ∎

**Theorem E1.** Let T ⊇ S¹₂(f) be axiomatized by universal closures of bounded(f) formulas. Then T ⊢ MRDP (for bounded(f) formulas, or only for ∀y≤z p≠q) ⟺ T proves that every Πᵇ₁(f) formula is equivalent to a Σᵇ₁(f) formula, i.e. T ⊢ NT_f = coNT_f.

*Proof.* As for A1 (1⇒2⇒3⇒1), with Lemma E0 for Theorem A, and Parikh's theorem for the language with f, whose terms are monotone. ∎

Consequences.
- IΔ₀+Ω_k ⊢ MRDP ⟺ IΔ₀+Ω_k ⊢ NT_{Ω_k} = coNT_{Ω_k}. For Ω₂: quasipolynomial nondeterministic time is closed under complement, provably.
- MRDP is inherited upwards. If IΔ₀+Ω₁ ⊢ MRDP, then IΔ₀+Ω_k ⊢ MRDP for all k (MRDP for ∀y≤z p≠q suffices). So "IΔ₀+Ω_k ⊬ MRDP" gets stronger with k.
- If some iterate of λ exceeds 2ⁿ, then f proves exp total, and MRDP holds by C2. So the question concerns exactly the growth rates all of whose iterates stay below 2ⁿ.
- **The second question of Gaifman–Dimitracopoulos,** totality of x^{log log x}, is *not* covered: that theory lacks #, and our solutions have polynomially, not quasilinearly, many bits.

The analogue of B1 (S¹₂(f) ⊢ MRDP ⟺ S¹₂(f) proves deterministic = nondeterministic time for the class) needs Buss's witnessing theorem for S¹₂(f). That is the standard proof with f as a basic function; *sketch*.

## 6. Earlier work

| Result | Earlier work |
|---|---|
| A1, 1⇒3 | Known. Wilkie 1980 for IΔ₀; the implication "IΔ₀+Ω₁ ⊢ MRDP ⇒ NP = coNP" occurs in the literature (search result); Pollett, arXiv 2508.13195, version 1 (since withdrawn), Lemma 10, has the same Parikh argument |
| A1, 3⇔5 | Known for embeddings that respect the full language: Fact 1.1 of Alam–Moniri, *Models of bounded arithmetic theories and some related complexity questions*, 2022. New: semiring embeddings suffice |
| A1, 3⇒1 | Found nowhere. It is Theorem A |
| A3(i) | Alam–Moniri, Lemma 2.6: NP = coNP iff some consistent bounded extension of S¹₂(PV) is bounded model complete. Ours replaces this by MRDP |
| A3(ii), B2 | Not found. The method is standard witnessing. "S¹₂ ⊢ NP = coNP implies P = NP" is folklore |
| B3 | Folklore apart from MRDP |
| C1, D1, E1 | Not found. C2 is a new proof of a known theorem |

Related: Pollett, *S_{k,exp} does not prove NP = co-NP uniformly* (abstract only), restricts the form of proofs, so it does not conflict with anything here.

## 7. Hypotheses that suffice

Each implies S₂ ⊬ MRDP:
- (i) NP ≠ coNP.
- (ii) S₂ is not finitely axiomatizable; equivalently (Buss, Zambella, cited) S₂ does not prove that PH collapses. *Proof:* if S₂ ⊢ NP = coNP, some T^i₂, i ≥ 1, does. In it every bounded formula is equivalent to a Σᵇ₁ formula, for which it has induction. So T^i₂ = S₂. ∎ This also gives: T^i₂ ≠ S₂ ⇒ T^i₂ ⊬ MRDP. For i = 1 in particular: T¹₂ ≠ S₂ suffices.
- (iii) For no i is the quantified propositional system G_i polynomially bounded on tautologies. *Proof:* T^i₂ ⊢ NP = coNP contains the soundness of the proof system given by the Σᵇ₁ definition of TAUT. A system whose soundness T^i₂ proves is p-simulated by G_i (Krajíček–Pudlák, cited). ∎
- (iv) Weaker than (iii): for no i does S₂ prove that G_i is complete with polynomially (term-) bounded proofs.

(iv) is also necessary: S₂ ⊢ MRDP ⟺ for some i, S₂ ⊢ "every tautology has a G_i-proof". (⇐: S₂ proves soundness of G_i for tautologies, so TAUT is Σᵇ₁ in S₂. ⇒: the simulation in (iii) is itself provable in S¹₂.)

None of (i)–(iv) is known. (iii) and (iv) follow from (i).

## 8. Where a bad pair of models can live

By A1, S₂ ⊬ MRDP would follow from a pair M ⊂ N of models of S₂ that is not elementary for bounded formulas. Such a pair:
- can be taken cofinal: replace N by {y : y ≤ some m ∈ M}, an initial segment closed under #, so a Δ₀-elementary substructure;
- is never an end extension (trivially Δ₀-elementary), so end-extension methods (Adamowicz, Wilkie–Paris) do not apply directly;
- does not satisfy exp: if M ⊨ exp then the cofinal N does too, both prove MRDP, and the pair is elementary;
- has its failure at a ∉ Log(M): for a in Log, quantifiers bounded by a polynomial in a are sharply bounded, so φ(a) is Σᵇ₁, hence Diophantine by Theorem A.

**Fixed exponents.** For every k some coNP set has no Diophantine definition with solutions of at most n^k bits: otherwise coNP ⊆ NTIME(n^{k+1}), so NP = coNP ⊆ NTIME(n^{k+1}), against the time hierarchy. So MRDP with a fixed exponent is false.
