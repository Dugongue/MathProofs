# The dictionary, and where unconditional methods stop

> **Status.** Informal written proofs, self-checked once by a second reader, for review. Part of [Bounded arithmetic proves NP = D](README.md). Novelty was not checked by a literature search unless stated.

Labels: **proved** (complete proof here, from the cited facts), **proved given A** (also uses Theorem 1 of the README, called Theorem A here), **sketch**, **cited** (from memory unless "opened"). n = |x| (binary length; for tuples, 1 + Σ|xᵢ|). "T ⊢ MRDP": for every Δ₀ formula φ(x̄) of L_ar there are polynomials p, q over N with T ⊢ φ(x̄) ↔ ∃ȳ p(x̄,ȳ) = q(x̄,ȳ) (WithoutSmash.md convention).

## 0. Summary

| Theory (each with **all** true universal sentences of its language) | proves MRDP iff | status |
|---|---|---|
| AC⁰ functions with #, multiplication only as a relation M (T_M, §3) | never | **unconditional** (Thm 4) |
| same + "x·y exists when \|y\| ≤ (log n)^{O(1)}" | never | unconditional (automatic, §3.4) |
| same + "x·y exists when \|y\| ≤ n^{o(1)}" | never | sketch (§3.4) |
| same + "x·y exists when \|y\| ≤ n^ε" (some ε>0), or + totality of · | NP ⊆ TC⁰ | wall (Prop 5) |
| T_C, C bit-closed with # (Thm 2) | PH ⊆ C and NP = coNP (for C ⊆ FP: NP ⊆ C) | dictionary; given A for ⇐ |
| uniform TC⁰ = terms in +, ∸, ⌊/⌋, # (no induction) | NP = TC⁰ | the natural guess |
| **same + open induction** | **P = NP** | corrects the natural guess (Prop 3) |
| no #: growth n·λ(n)^{O(1)}, λ = n^{o(1)}; bits in NTISP(poly, n^{1−ε}) (Thm 6) | never | **unconditional**; covers x^{log log x} |
| no #: linear growth, bits in Δ₀ (contains IΔ₀) | Δ₀ ⊆ D_lin (bounded MRDP) | wall (Prop 7) |

So with # the unconditional region ends exactly where multiplication of an n-bit number by an n^ε-bit number becomes total. Without # it ends where the witnessing functions need about linear space. Past either edge the question is a known open problem (NP ⊄ TC⁰; P ≠ NP; "LinH ⊄ D_lin").

## 1. The dictionary

**Setting.** C is a set of functions N^k → N (all k) that contains the projections, 0, 1, +, ·, ∸ and is closed under composition. L_C has a symbol for every f ∈ C, and ≤. T_C is the set of all universal L_C-sentences true in N. C_dec is the set of relations whose characteristic function is in C. Write eq(a,b) = 1∸((a∸b)+(b∸a)) and le(a,b) = 1∸(a∸b); both are in C.

**Herbrand (cited, textbook).** If T is universal and T ⊢ ∀x̄∃ȳ θ with θ open, there are terms t̄₁,…,t̄ᵣ with T ⊢ ∀x̄ ⋁ⱼ θ(x̄,t̄ⱼ(x̄)).

**Case selection.** Given terms t̄ⱼ and 0/1-valued c₁,…,cᵣ ∈ C, the function Σⱼ t̄ⱼ·cⱼ·∏_{i<j}(1∸cᵢ) (componentwise) is in C and equals t̄ⱼ for the first j with cⱼ = 1.

**Theorem 1 (proved).** T_C ⊢ MRDP iff both:
(a) for every Δ₀ formula φ(x̄) there are p, q and ḡ ∈ C with, in N, φ(x̄) ↔ ∃ȳ p = q and φ(x̄) → p(x̄,ḡ(x̄)) = q(x̄,ḡ(x̄));
(b) for every Δ₀ formula θ(x̄,v) and L_ar term s there is m ∈ C with, in N, ∃v≤s θ(x̄,v) → m(x̄) ≤ s(x̄) ∧ θ(x̄,m(x̄)).

*Proof.* ⇒ (a). T_C ⊢ φ ↔ ∃ȳ p=q and ¬φ ↔ ∃ȳ′ p′=q′, so T_C ⊢ ∀x̄∃ȳȳ′(p=q ∨ p′=q′). Herbrand gives terms (ȳⱼ, ȳ′ⱼ). Let ḡ select the first ȳⱼ with eq(p(x̄,ȳⱼ),q(x̄,ȳⱼ)) = 1. In N, which satisfies T_C: if φ(x̄) then p′=q′ has no solution, so some ȳⱼ solves p=q, so ḡ(x̄) does.
⇒ (b). T_C ⊢ θ ↔ ∃ȳ p_θ=q_θ and ¬∃v≤sθ ↔ ∃z̄ p″=q″. So T_C ⊢ ∀x̄∃v ȳ z̄ [p″(x̄,z̄)=q″(x̄,z̄) ∨ (v ≤ s(x̄) ∧ p_θ(x̄,v,ȳ)=q_θ(x̄,v,ȳ))], an open matrix. Herbrand gives terms (vⱼ,ȳⱼ,z̄ⱼ); let m select the first vⱼ with le(vⱼ,s)·eq(p_θ(x̄,vⱼ,ȳⱼ),q_θ(…)) = 1. If ∃v≤sθ holds in N, the first disjunct fails for all z̄, so such j exists and θ(x̄,m(x̄)).
⇐. Fix for each Δ₀ formula ψ one triple (p_ψ,q_ψ,ḡ_ψ) by (a); D_ψ := ∃ȳ p_ψ = q_ψ. Claim: T_C ⊢ ψ ↔ D_ψ, by induction on ψ. All sentences quoted below are universal and true in N, hence in T_C.
- ψ atomic (s = t or s ≤ t, open): "ψ → p_ψ(x̄,ḡ_ψ(x̄)) = q_ψ(…)" and "p_ψ(x̄,ȳ) = q_ψ(x̄,ȳ) → ψ".
- ψ = ¬χ: "¬(p_χ(x̄,ȳ)=q_χ(x̄,ȳ) ∧ p_ψ(x̄,ȳ′)=q_ψ(x̄,ȳ′))" and "p_χ(x̄,ḡ_χ)=q_χ(x̄,ḡ_χ) ∨ p_ψ(x̄,ḡ_ψ)=q_ψ(x̄,ḡ_ψ)". So T_C ⊢ D_ψ ↔ ¬D_χ ↔ ¬χ.
- ψ = χ ∧ χ′: "p_ψ(x̄,ȳ)=q_ψ → p_χ(x̄,ḡ_χ)=q_χ(…) ∧ p_χ′(x̄,ḡ_χ′)=q_χ′(…)" and "p_χ(x̄,ȳ)=q_χ ∧ p_χ′(x̄,ȳ′)=q_χ′ → p_ψ(x̄,ḡ_ψ)=q_ψ(…)".
- ψ = ∃v≤s θ: with m from (b), "p_ψ(x̄,ȳ)=q_ψ → m ≤ s ∧ p_θ(x̄,m,ḡ_θ(x̄,m)) = q_θ(…)" and "v ≤ s ∧ p_θ(x̄,v,ȳ)=q_θ(x̄,v,ȳ) → p_ψ(x̄,ḡ_ψ)=q_ψ(…)", plus the induction hypothesis for θ (a universal statement in x̄, v). ∎

*Remark.* If T_C ⊢ MRDP then T_C proves every true ∀Δ₀ sentence ∀x̄φ: then ∀x̄∀ȳ′ p′≠q′ is true and universal.

**Bit-closure.** C has *polynomial growth* if |f(x̄)| ≤ n^{O(1)} for f ∈ C, and is *bit-closed* if every f with |f(x̄)| ≤ n^{O(1)} whose bit relation {(x̄,i,b) : bit i of f(x̄) is b} is in C_dec belongs to C. FP, FL, FNC, uniform FTC⁰, FPSPACE (with polynomial growth) are bit-closed by definition.

**Theorem 2 (⇒ proved; ⇐ proved given A).** Let C be as above, with polynomial growth, bit-closed, and containing x # y = 2^{|x||y|}. Then **T_C ⊢ MRDP ⟺ PH ⊆ C_dec and NP = coNP.** If moreover C ⊆ FP: T_C ⊢ MRDP ⟺ NP ⊆ C_dec ⟺ C_dec = P = NP.

*Proof.* ⇒. By Theorem 1(a) for φ and ¬φ, χ_φ(x̄) = eq(p(x̄,ḡ),q(x̄,ḡ)) ∈ C. So every Δ₀ set is in C_dec. Δ₀ sets are exactly LinH = ⋃ₖ ΣₖTIME(O(n)) (Bennett 1962, Wrathall 1978; cited). Let X ∈ Σₖᵖ, decided by a Σₖ machine in time n^c. Iterating # gives E(x) = 2^{N(x)} ∈ C with N(x) a polynomial in |x| that is ≥ n^c. Put pad(x) = E(x)·(2x+1) ∈ C. The set X′ = {y : y = 2^N(2x+1) with N = N(x) and x ∈ X} is in ΣₖTIME(O(|y|)) (N and x are read off y, N = N(x) is checked in linear time, then the Σₖ machine runs within N steps), so X′ ∈ Δ₀ and χ_X = χ_{X′}∘pad ∈ C. So PH ⊆ C_dec. Also, by Theorem 1(a), every Δ₀ set and its complement have Diophantine definitions whose witnesses ḡ(x̄) have polynomial length, so Δ₀ ⊆ NP; then X′ ∈ NP, hence X ∈ NP (x ∈ X ⟺ pad(x) ∈ X′, pad polynomial time). So PH ⊆ NP, i.e. NP = coNP.
⇐. Assume PH ⊆ C_dec and NP = coNP. Then P ⊆ C_dec, so FP (polynomial growth) ⊆ C by bit-closure; likewise every polynomially bounded function whose bit relation is in PH is in C. Check Theorem 1.
(a) Let φ be Δ₀. As PH = NP, φ is defined in N by a Σᵇ₁ formula σ(x̄) = ∃w≤t(x̄) R(x̄,w), R polynomial time. By Theorem A and Lemma 0 (Consequences.md), S¹₂ ⊢ σ(x̄) ↔ ∃ȳ≤t′ p=q, and S¹₂ ⊢ R(x̄,w) ∧ w ≤ t → ∃ȳ≤t′ p(x̄,ȳ)=q(x̄,ȳ), a Σᵇ₁ statement. Buss's witnessing (cited) gives a polynomial time h with R(x̄,w) ∧ w≤t → p(x̄,h(x̄,w)) = q(x̄,h(x̄,w)). N ⊨ S¹₂, so N ⊨ φ ↔ ∃ȳ p=q. Let W(x̄) be the lexicographically least w ≤ t with R(x̄,w) (0 if none). Its bit relation is in Δ₂ᵖ ⊆ PH, and the bit relation of ḡ := h(x̄,W(x̄)) is in PH (∃w [w = W(x̄) ∧ bit i of h(x̄,w) is b], the graph of W being in PH). So ḡ ∈ C and φ → p(x̄,ḡ)=q(x̄,ḡ).
(b) m(x̄) = least v ≤ s(x̄) with θ(x̄,v), else 0: polynomial length, bit relation in PH, so m ∈ C.
For C ⊆ FP: NP ⊆ C_dec ⊆ P gives P = NP = PH ⊆ C_dec and NP = coNP; conversely T_C ⊢ MRDP gives NP ⊆ PH ⊆ C_dec. ∎

*Remark.* The conjunct NP = coNP is needed only when C is larger than FP: Theorem A supplies short Diophantine witnesses for NP sets only, and Theorem 1(a) forces short witnesses.

**Which universal sentences are needed for ⇐.** Exactly the ones in the proof of Theorem 1 ⇐: for each subformula ψ of φ, the two implications between ψ and p_ψ = q_ψ with the witness term ḡ_ψ, the exclusion "not both p_ψ=q_ψ and p_{¬ψ}=q_{¬ψ}", and for each bounded ∃ the least-witness implication. All are "open → open" sentences about finitely many functions of C (NP-witness finders composed with the Buss witness h of Theorem A). Nothing else, in particular no induction.

**Corollaries (C ⊆ FP).**
- T_FP ⊢ MRDP ⟺ P = NP (now an instance of Theorem 2).
- T_FL ⊢ MRDP ⟺ NP ⊆ L; T_FNC ⟺ NP ⊆ NC; T_{FSC} ⟺ NP ⊆ SC.
- **T_{FTC⁰} ⊢ MRDP ⟺ NP ⊆ TC⁰** (uniform TC⁰; ⇐ given A). By BoundedIntegerOperations Theorem 2 (itself "given Yu"; read in the repository README), FTC⁰ is the set of compositions of +, ∸, ⌊/⌋, #, so T_{FTC⁰} = Th_∀(N; +, ∸, ⌊/⌋, #) up to definitions (· and ≤ are terms/term-equations there).
- Without C ⊆ FP: T_{FPSPACE} ⊢ MRDP ⟺ NP = coNP; likewise for FP^{#P} (Toda gives PH ⊆ P^{#P}). This agrees with what S₂ plus all true ∀Δ₀ sentences gives, as it should. (A first draft claimed T_{FPSPACE} ⊢ MRDP outright; that ignored that Theorem 1(a) forces polynomial-length witnesses.)

## 2. Open induction with # collapses to P

Let L be the language of FTC⁰ (or only FAC⁰ plus ·; only AC⁰ functions with # are used below), IOpen(L) the induction scheme for open L-formulas with parameters, and T_L := IOpen(L) + Th_∀(N;L).

**Lemma 3.1 (proved).** For every f ∈ FP there are an open L-formula Tab_f(x̄,u) and an L-term Out_f(x̄,u) with N ⊨ Tab_f(x̄,u) ↔ u = τ_f(x̄), Out_f(x̄,τ_f(x̄)) = f(x̄), and T_L ⊢ ∀x̄∃u Tab_f(x̄,u).

*Proof.* Let τ = τ_f(x̄) be the computation tableau of a fixed machine for f, as a string of N = N(x̄) bits (N a polynomial in n), listed row by row, written into u with position 0 as the most significant bit (bit N−1 of u). There is an AC⁰ predicate Loc(x̄,u,j): "position j of u has the value that the transition rule prescribes from x̄ and the positions of the previous row of u". τ is the unique u < 2^N with Loc at every j < N, and Loc(x̄,u,j) depends only on x̄ and positions ≤ j of u. Let e(x̄,u) = least j < N with ¬Loc(x̄,u,j), or N; e is an FAC⁰ function. Put

θ(x̄,u) :⟺ u < 2^N ∧ (e(x̄,u) = N ∨ position e(x̄,u) of u is 0).

Claim: N ⊨ θ(x̄,u) ↔ u ≤ τ. For u ≥ 2^N both sides fail. For u = τ both hold. Otherwise let j₀ be the first position where u and τ differ. For j < j₀, positions ≤ j of u agree with τ, so Loc(x̄,u,j). At j₀ the previous row agrees with τ, so the prescribed value is τ's, which u does not have: e(x̄,u) = j₀. And u < τ iff u has 0 at the first difference. ✓

θ is open (terms 2^{N(x̄)}, e, bit extraction are FAC⁰ functions, available with #). Th_∀ contains θ(x̄,0) and ¬θ(x̄,2^{N(x̄)}). IOpen(L) for θ gives ∃u (θ(x̄,u) ∧ ¬θ(x̄,u+1)). Let Tab_f := θ(x̄,u) ∧ ¬θ(x̄,u+1); in N it says u ≤ τ < u+1, i.e. u = τ. Out_f extracts the output from the tableau. ∎

**Proposition 3 (proved; ⇐ given A).** T_L proves exactly the L-sentences that T_FP proves. Hence **IOpen(L) + Th_∀(L) ⊢ MRDP ⟺ P = NP**, for L the language of uniform TC⁰ (equivalently +, ∸, ⌊/⌋, #), and already for AC⁰ functions with # and ·.

*Proof.* T_L ⊆ T_FP: each IOpen instance follows from its Skolem form θ(0) ∧ ¬θ(a) → b < a ∧ θ(b) ∧ ¬θ(b+1), b(x̄,a) found by binary search, which is a true universal L_FP sentence; and Th_∀(L) ⊆ T_FP. Conversely define in T_L each f ∈ FP by f(x̄) = y :⟺ ∃u (Tab_f(x̄,u) ∧ Out_f(x̄,u) = y); existence by Lemma 3.1, uniqueness by the true universal "Tab_f(x̄,u) ∧ Tab_f(x̄,u′) → u = u′". Let ∀x̄ ψ be a true universal L_FP sentence. Let H ∈ FP output the values of all subterms of ψ, with tableau extraction terms Out_{H,t}. True universal L-sentences: (i) Tab_H(x̄,u) → ψ* where ψ* replaces each maximal term t by Out_{H,t}(x̄,u); (ii) for each subterm t = f(t₁,…,t_k): Tab_H(x̄,u) ∧ Tab_f(Out_{H,t₁}(x̄,u),…,v) → Out_f(…,v) = Out_{H,t}(x̄,u). By induction on terms, the definitional extension proves Tab_H(x̄,u) → Out_{H,t}(x̄,u) = t(x̄); with ∃u Tab_H it proves ψ. So T_L ⊇ T_FP on L-sentences (definitional extension is conservative). MRDP is a set of L_ar ⊆ L sentences; apply Theorem 2 to C = FP. ∎

**Verdict on the natural guess.** "Open induction with #, plus all true universal sentences, proves MRDP exactly when NP = uniform TC⁰" is **wrong as stated**: the correct condition is P = NP. Breakpoint search for a single AC⁰ predicate is P-complete (Lemma 3.1), so value induction for open formulas already supplies every polynomial time function. The TC⁰ characterization holds for the universal theory alone, and survives the induction whose Skolem functions stay in TC⁰: length induction / minimization for sharply bounded L-formulas (the breakpoint is the first of polynomially many indices), and sharply bounded comprehension of polynomial length (bit-closure). That is the one-sorted shape of VTC⁰. The same Lemma shows: T⁰₂ with bit access (or with MSP / LeastBit) plus all true universal sentences proves MRDP iff P = NP, so Kołodziejczyk's T⁰₂+LeastBit ⊬ MRDP cannot be strengthened by adding true universal sentences without proving P ≠ NP.

## 3. Below the wall with #

### 3.1 The theory

FAC⁰: functions with |f(x̄)| ≤ n^{O(1)} whose bit relation is computed by (non-uniform suffices) polynomial-size constant-depth circuits. It is closed under composition and contains 0, 1, +, ∸, ≤ (as a 0/1 function), #, |x|, ⌊x/2^y⌋, bit, and x·y when |y| ≤ (log n)^{O(1)} (sum of polylog many numbers is in AC⁰; cited). L_M = {≤} ∪ {symbols for FAC⁰} ∪ {M}, M ternary, interpreted in N_M by x·y = z. **T_M := Th_∀(N_M).** MRDP is read with polynomials unfolded into M-atoms: "p = q" is ∃z̄ (chain of M-atoms and additions computing p and q, ∧ equality), an existential L_M formula; Δ₀ formulas are translated by any translation correct in N_M.

What T_M contains: all true universal facts about the graph of multiplication (functionality, commutativity, distributivity, monotonicity, bounds via #); every ∀∃ sentence with an AC⁰ Skolem function, in particular the universal (Skolemized) form of one-sorted V⁰-type axioms: length induction, length minimization and polynomial-length comprehension for sharply bounded M-free formulas. What it lacks: totality of ·. By Theorem 4 it cannot have it (a Herbrand term for x·y would put parity in AC⁰ via the convolution in §3.4).

### 3.2 Two lemmas

**Lemma F (proved).** Let f: {0,1}^m → Q be nonzero and vanish at all points of odd weight (or at all points of even weight). Then the multilinear degree of f is ≥ m/2.

*Proof.* χ_S(y) := ∏_{i∈S}(1−2yᵢ) form a basis of Q^{{0,1}^m}, and the multilinear degree of f is max{|S| : f̂(S) ≠ 0}, the change of basis from monomials being triangular in |S|. Let χ = χ_{[m]} = (−1)^{|y|}. If f vanishes on odd points, fχ = f; if on even points, fχ = −f. Since χ_S χ = χ_{[m]∖S} on the cube, f̂([m]∖S) = ±f̂(S). Take S with f̂(S) ≠ 0; then |S| and m−|S| are both in the support, so the degree is ≥ m/2. ∎

**Lemma P (proved).** Let E₁,…,E_r ∈ Q[y₁,…,y_m] have degree ≤ d, and suppose the parity of |y| is a function of the zero pattern Z(y) = {i : Eᵢ(y) = 0} on {0,1}^m. Then rd ≥ m/2.

*Proof.* Let 𝒵 = {Z(y) : y ∈ {0,1}^m} and A ∈ 𝒵 inclusion-minimal. Put P_A = ∏_{i∉A} Eᵢ. If P_A(y) ≠ 0 then Z(y) ⊆ A, hence Z(y) = A by minimality; and P_A ≠ 0 on {y : Z(y) = A} ≠ ∅. So P_A restricted to the cube is nonzero and supported on one cell of the zero pattern, on which parity is constant. Lemma F: m/2 ≤ deg P_A ≤ rd. ∎ (r = 0 is included: parity would be constant.)

### 3.3 The theorem

**Theorem 4 (proved, from the cited switching lemma).** Let Par(x) be any L_M formula defining in N_M the set of x with an odd number of 1-bits (for example the translation of a Δ₀ definition). There are no open L_M formulas ψ, ψ′ with T_M ⊢ Par(x) ↔ ∃w̄ψ and T_M ⊢ ¬Par(x) ↔ ∃w̄ψ′. In particular T_M ⊬ MRDP, and T_M ⊬ "parity is in NP ∩ coNP" in the weakest existential sense.

*Proof.* Suppose both. Then T_M ⊢ ∀x∃w̄(ψ ∨ ψ′); Herbrand gives FAC⁰ terms t̄ⱼ(x). N_M ⊨ T_M, so ψ(x,w̄) → Par(x) and ψ′(x,w̄) → ¬Par(x) in N_M, and therefore Par(x) ⟺ Φ(x) := ⋁ⱼ ψ(x,t̄ⱼ(x)) for all x. Φ is a fixed Boolean combination of r₀ atoms s ≤ s′ or s = s′ (s, s′ FAC⁰ functions of x; each atom an AC⁰ predicate) and r atoms M(s₁,s₂,s₃), i.e. Eᵢ(x) := s₁(x)s₂(x) − s₃(x) = 0.

Take inputs x = 2^{ℓ} + Σ_{i<ℓ} zᵢ2^i, z ∈ {0,1}^ℓ, ℓ = n−1; parity of x is 1 + Σzᵢ mod 2. Every output bit of every FAC⁰ function occurring, and every AC⁰ atom, is computed by a circuit of size ≤ n^c and depth ≤ d; there are ≤ n^{c+1} circuits.

*Switching (cited: Ajtai 1983, Furst–Saxe–Sipser 1984, Håstad 1986).* For fixed c, d there are k and β > 0 such that for large n some restriction ρ leaves m ≥ n^β variables free and turns each of these ≤ n^{c+1} circuits into a decision tree of depth ≤ k. (Proof outline: d rounds of a p = n^{−1/(2d)} random restriction; in each round a width-w DNF fails to become a depth-t tree with probability ≤ (5pw)^t; with t constant > 2d(c+2) the union bound over n^{c+1} gates works; Chernoff for the free variables.)

Under ρ: a depth-k tree computes a 0/1 function whose multilinear polynomial has degree ≤ k (sum over accepting leaves of the path monomials). So each sₗ(y) = Σ_a 2^a·(bit a of sₗ)(y) is an integer polynomial of degree ≤ k and Eᵢ(y) has degree ≤ 2k. For each AC⁰ atom, fix the ≤ k variables along one root-to-leaf path of its tree; it becomes constant, and all other trees stay of depth ≤ k. Now m′ ≥ n^β − r₀k variables are free, parity of y (up to a fixed complement) equals a fixed Boolean function of the r bits [Eᵢ(y) = 0], deg Eᵢ ≤ 2k. Lemma P: 2kr ≥ m′/2, false for large n. ∎

*Quantitative form.* The proof allows up to r ≤ n^β/(5k) product checks; so even AC⁰ with n^{β′} unnested product checks of AC⁰ values does not compute parity.

**Kill-first checks.**
- Trivial? No: with r = 0 it is exactly "parity ∉ AC⁰". It is a modest extension of Ajtai–FSS–Håstad: AC⁰ plus O(1) (indeed n^{β′}) exact-threshold gates with exponential weights of the special form s·t − u. Not found in the literature in this form; compare Beigel 1994 (few majority gates), Aspnes–Beigel–Furst–Rudich, Hansen–Podolskii (exact threshold circuits). Probably folklore-adjacent; no novelty claimed.
- Does M-partiality make it cheap? The statement is about T_M proving Par and ¬Par existential with witnesses that may be any terms; the obstacle is computational (Herbrand terms are AC⁰ and products only get checked, never computed). Partiality is exactly what is *removed* in Prop 5, and then the result becomes NP ⊄ TC⁰.

**The obvious route (random prime + probabilistic polynomials).** As stated it does not work, for two reasons. (1) Reducing mod a random prime q keeps "E ≠ 0" only if q ∤ E, which needs q of size n^{Ω(1)}; then the zero test mod q costs degree q−1. (2) With probabilistic (approximate) polynomials the degree argument needs a *robust* version of Lemma F, and the robust version is weaker: ∏_{k odd, |k−m/2| ≤ C√m}(Σyᵢ − k) has degree ~ C√m, vanishes on all but a small fraction of odd points and is nonzero on all even points. So at best a √m bound survives, and I did not prove even that. The exact route (restriction, then Lemma P) avoids both problems. The polynomial route is what would be needed for AC⁰[p] in place of AC⁰ (Razborov–Smolensky); open.

### 3.4 Where (b) meets the wall

**Proposition 5 (⇒ proved; ⇐ given A; the identification with FTC⁰ is a sketch).** Let Tot_ℓ say: ∀x,y,z (|y| ≤ ℓ(|z|) → ∃w M(x,y,w)).
- (i) ℓ = (log n)^{O(1)}: Tot_ℓ ⊆ T_M already (AC⁰ Skolem function). Theorem 4 applies.
- (ii) ℓ = n^{o(1)} (e.g. 2^{√log n}): T_M + Tot_ℓ ⊬ MRDP. *Sketch.* Skolemize Tot_ℓ; terms become constant-depth circuits of size 2^{n^{o(1)}} (multiplication by an ℓ-bit factor: column counts of ℓ bits by DNFs of size 2^{O(ℓ)}, then addition of O(log ℓ) numbers in AC⁰). Håstad's lemma for size S = 2^{n^{o(1)}}: a restriction with n^{1−o(1)} free variables makes all poly(n) output circuits trees of depth t = O(log S) = n^{o(1)} (failure ≤ S·2^{−t} each). Path-fixing as above costs r₀t variables. Lemma P: 2rt ≥ m′/2 fails.
- (iii) ℓ = n^ε for some ε > 0, or full totality: T_M + Tot_ℓ ≡ T_{FTC⁰} up to definitions, so **T_M + Tot_ℓ ⊢ MRDP ⟺ NP ⊆ TC⁰.**

*Proof of (iii).* Skolemizing gives T_M + Tot ⊆ T_{C*}, C* = closure of FAC⁰ ∪ {·} under composition. Conversely every true universal L_{C*} sentence becomes a true universal L_M sentence after naming each product by a universally quantified variable with an M-hypothesis; with Tot and functionality of M it gives back the original. So the two theories prove the same L_M-sentences. C* = FTC⁰: ⊆ as · ∈ FTC⁰. ⊇: counting via one multiplication: for bits b₁..b_N, A = Σ bᵢ2^{iL}, B = Σ_{j<N} 2^{jL}, L = |N|+1; block N of A·B is Σbᵢ, with no carries between blocks. A whole layer of majority gates is one product, blocks spaced 2NL apart. With factor length n^ε only: count in groups of n^ε (B short), then sum the counts in groups of n^ε, 1/ε levels. Bit-closure of FTC⁰ and Theorem 2 finish. ∎

*Uniformity (added on review).* FAC⁰ in §3.1 is non-uniform, so C* is non-uniform TC⁰, which is not inside FP. Theorem 2 then reads: T_M + Tot_ℓ ⊢ MRDP ⟺ NP = coNP and NP ⊆ TC⁰/poly. If FAC⁰ is taken uniform throughout, C* is uniform FTC⁰ ⊆ FP and the condition is NP ⊆ uniform TC⁰. Theorem 4 holds in both readings (the non-uniform one is stronger).

So for theories with #, AC⁰ functions, all true universal sentences: **unconditional as long as products can only be checked, or computed with factors of n^{o(1)} bits; equivalent to NP ⊆ TC⁰ once factors of n^ε bits multiply.** The open middle ground I see: AC⁰ with *polynomially many* unnested product checks (e.g. T_M plus sharply bounded quantification over M-atoms). Lemma P does not reach it; I do not know whether parity is computable there.

**Is T_M natural?** It is the one-sorted analogue of V⁰ with binary multiplication available as its graph, plus all true universal facts. V⁰ also does not prove that string multiplication is total; VTC⁰ does, and VTC⁰ is exactly where Prop 5(iii) puts the wall. So the dichotomy V⁰ / VTC⁰ is mirrored precisely: V⁰-side theories provably fail MRDP, VTC⁰-side theories prove it iff NP ⊆ TC⁰.

## 4. Without #

### 4.1 The extension of Theorem 7 of the README

λ: N → N is *admissible* if nondecreasing, λ ≥ 2, λ(n) = n^{o(1)}, and for each k there is k′ with λ(nλ(n)^k) ≤ λ(n)^{k′} for large n. Examples: (log n)^a, 2^{(log n)^{1/2}}. NTISP(t,s): nondeterministic multitape machines, read-only input, work space s, time t.

F_λ := functions with |f(x̄)| ≤ nλ(n)^{O(1)} whose bit relation {(x̄,j,b)} is in NTISP(n^{O(1)}, n^{1−ε}) for some ε > 0. (Since b ranges over both values, the complement is automatically in the same class.)

**Lemma 6.1 (proved).** F_λ is closed under composition and contains +, ∸, ·, ⌊/⌋, ⌊real roots⌋ of fixed-degree polynomials, all linear-growth logspace and NL functions, and for λ = log n the function x ↦ x^{⌊log log x⌋} (and its iterates).
*Proof.* For f(ḡ(x̄)): run f's verifier on input ḡ(x̄), of length N ≤ nλ^{k}; answer each query "bit i of gₗ(x̄)" by guessing b and running gₗ's verifier for (x̄,i,b) as a nondeterministic subroutine; only the correct b has an accepting run. Space N^{1−ε_f} + n^{1−ε_g} + O(log n) ≤ n^{1−ε′} (as N = n^{1+o(1)}); time polynomial; growth by admissibility. Membership: logspace (TC⁰) arithmetic (cited, Hesse–Allender–Barrington, Jeřábek); NL = coNL (Immerman–Szelepcsényi); x^{k}, k = ⌊log log x⌋ ≤ log n, is iterated multiplication, in L, of length ≤ n log n. ∎

**Lemma 6.2 (proved).** For ḡ₁,…,ḡᵣ ∈ F_λ and polynomials p, q, the set {x̄ : ⋁ⱼ p(x̄,ḡⱼ(x̄)) = q(x̄,ḡⱼ(x̄))} and its complement are in NTISP(n^{O(1)}, n^{1−ε}) for some ε > 0.
*Proof.* Compare p and q bitwise by a deterministic logspace procedure (products of a constant number of numbers are in L), answering bit queries to ḡⱼ as in 6.1. ∎

**Theorem 6 (proved, from cited classical theorems).** Let T be true in N, in a language containing L_ar, and assume (W_λ): whenever T ⊢ ∀x̄∃ȳ θ with θ an open L_ar formula, some finitely many ḡⱼ ∈ F_λ satisfy N ⊨ ∀x̄ ⋁ⱼ θ(x̄,ḡⱼ(x̄)). Then T ⊬ MRDP. In particular **T_{F_λ} ⊬ MRDP** (by Herbrand and 6.1, T_{F_λ} satisfies (W_λ)).

*Proof.* Suppose T ⊢ MRDP. Cited: (N1) Nepomnjaščij 1970: NTISP(n^{O(1)}, n^{1−ε}) ⊆ LinH = Δ₀. (N2) LinH = Δ₀ (Bennett, Wrathall). (N3) NTIME(n^a) ⊊ NTIME(n^b) for rationals 1 ≤ a < b (Seiferas–Fischer–Meyer, Žák). (N4) multiplication of N-bit numbers in time N^{1+o(1)} on multitape machines.
Step 1. Let X be Δ₀, φ its definition. As in Theorem 1 ⇒(a), T ⊢ ∀x̄∃ȳȳ′(p=q ∨ p′=q′) yields ḡⱼ ∈ F_λ with x̄ ∈ X ⟺ ⋁ⱼ p(x̄,ḡⱼ)=q(x̄,ḡⱼ). Hence X ∈ NTISP ∩ coNTISP(n^{O(1)}, n^{1−ε_X}) (6.2) and X ∈ NTIME(nλ(n)^{c_X}) (guess y of length nλ^{O(1)}, check by N4).
Step 2. A := {⟨M, x, 1^s⟩ : the 2-tape NTM M accepts x within ⌊s/|M|²⌋ steps} is in NTIME(O(n)) ⊆ Δ₀ (direct simulation, O(|M|) per step). By Step 1, A ∈ NTISP(n^{a}, n^{1−ε}) for fixed a, ε.
Step 3. Fix rational δ with 0 < δ < ε and, by N3, L ∈ NTIME(n^{1+δ}) ∖ NTIME(n^{1+δ/2}), accepted by a 2-tape M_L in time c·n^{1+δ} (two tapes suffice for nondeterministic time, Book–Greibach–Wegbreit; cited). Then x ∈ L ⟺ ⟨M_L, x, 1^{c n^{1+δ}|M_L|²}⟩ ∈ A, an instance of length O(n^{1+δ}) whose bits are logspace-computable from x. So L ∈ NTISP(n^{O(1)}, n^{(1+δ)(1−ε)+o(1)}), and (1+δ)(1−ε) < 1.
Step 4. By N1, L ∈ Δ₀; by Step 1, L ∈ NTIME(nλ^{c_L}) ⊆ NTIME(n^{1+δ/4}), contradicting Step 3. ∎

**What is new against Theorem 7 of the README (WithoutSmash.md).** Growth up to n·λ(n)^{O(1)} for any admissible λ = n^{o(1)} instead of linear; nondeterministic (and, automatically, co-nondeterministic) small space instead of deterministic; the abstract witnessing form, which applies to any sound theory whose ∀∃-open consequences are F_λ-witnessed, not only to universal theories. Constant alternation beyond Σ₁ is **not** included: composing bit-oracles in Σ₂TISP with small space would need to store guessed certificates (the P^{Σ₂∩Π₂} problem with a space bound); I could not close it.

### 4.2 What is covered

- **IOpen(L_ar)** with all true universal sentences of L_{F_λ} (breakpoints are next to floors of real roots, which are in F_λ; WithoutSmash.md).
- **Length induction and length minimization for sharply bounded L_{F_λ}-formulas**: a sharply bounded formula over F_λ is decided by a logspace loop with verified bit queries, and the least index i ≤ |a| is found the same way.
- **The growth of Gaifman–Dimitracopoulos's second question**: IOpen + "x^{log log x} is total" + all true universal sentences of L_{F_{log}} ⊬ MRDP. The *induction* of that question (IΔ₀) is not covered (Prop 7).
- **Pollett's TSC¹₁ and TLS** (linear growth, no #), *if* their witnessing theorems hold as stated (from memory; 2508.13195 is withdrawn): their provably total functions are in polylog-space polynomial time resp. logspace, inside F_λ. Same for any linear-growth theory with an L/NL/SC witnessing theorem.
- **Not covered**: Clote–Takeuti's TLS, TNC, TAC⁰ etc. *with #* (Theorem 2: with true universals they prove MRDP iff NP ⊆ L, NC, …); IE₁ (Skolem functions need NP search); IOpen(L_{F_λ}) for the full language (§4.3); IΔ₀.

### 4.3 Where the method stops without #

**Growth edge.** A composition-closed family containing one function with |f(x)| ≥ |x|^{1+γ} contains all polynomial growth (iterate f), and Theorem 2 applies: e.g. polylog-space polynomial-time functions with polynomial growth give T ⊢ MRDP ⟺ NP ⊆ SC, open. So "small space" helps only together with growth n^{1+o(1)}.

**Space edge.** The proof needs NTIME(n^{1+δ}) to land in sublinear space after padding. Two natural enlargements cross linear space:
- IOpen for the full language L_{F_λ}: by the construction of Lemma 3.1 with u of length O(n), it proves totality of every sequence defined bitwise by τⱼ = g(x̄, τ_{<j}), g ∈ F_λ, |τ| = O(n), e.g. the value of any linear-size circuit described by an F_λ function. Putting these in space n^{1−ε} would put DTIME(n/log n) in space n^{1−ε} (Pippenger–Fischer), far beyond Hopcroft–Paul–Valiant's t/log t. I do not claim this theory proves MRDP; the method just cannot handle it.
- Functions with bits in Δ₀ (linear space): see Prop 7.

**Proposition 7 (proved; the ⇐ direction needs no Theorem A).** Let C_Δ₀ be the linear-growth functions whose bit relation is Δ₀. Then IΔ₀ ⊆ T_{C_Δ₀} (after Skolemization), and

IΔ₀ + Th_∀(L_{C_Δ₀}) ⊢ MRDP ⟺ T_{C_Δ₀} ⊢ MRDP ⟺ **Δ₀ ⊆ D_lin**,

where D_lin = {X : x ∈ X ⟺ ∃ȳ (ȳ ≤ x^c+c ∧ p(x,ȳ)=q(x,ȳ))}, Diophantine with polynomially bounded *values* (linear-length witnesses).
*Proof.* C_Δ₀ is closed under composition (the graph of g is Δ₀ with values ≤ polynomial in x̄). Each Δ₀ formula is T_{C_Δ₀}-equivalent to "χ = 1" (char functions and least-witness functions have Δ₀ bits and linear growth; the induction of Theorem 1 ⇐). A Δ₀-induction instance has the Skolem function "least u < a with θ(u) ∧ ¬θ(u+1)", of length ≤ |a| with Δ₀ bits; so IΔ₀ ⊆ T_{C_Δ₀}. ⇒: Theorem 1(a) gives witnesses of linear length. ⇐: given D_lin representations, the least witness ȳ ≤ x^c+c has Δ₀ bits and linear growth, so Theorem 1(a),(b) hold. ∎

So, with true universal sentences added, Gaifman–Dimitracopoulos's first question is *exactly* the bounded-MRDP question "is every Δ₀ set Diophantine with polynomially bounded solutions?" (the ⇒ direction for IΔ₀ alone is Parikh, folklore). Δ₀ ⊆ D_lin implies LinH ⊆ NTIME(n^{1+o(1)}) ∩ coNTIME(n^{1+o(1)}); refuting even that unconditionally is open. Unlike the # case, this wall is fine-grained (linear-time alternation vs nondeterministic quasi-linear time), not P vs NP.

## 5. The exact location, in one paragraph

Unconditional methods give T ⊬ MRDP precisely when the theory's witnessing (after adding all true universal sentences) stays in a class with a *proved* separation from what MRDP forces: (with #) Herbrand terms in AC⁰, products only checked or computed with n^{o(1)}-bit factors, versus parity (Ajtai–Håstad + Lemma P); (without #) growth n^{1+o(1)} and nondeterministic space n^{1−ε}, versus the nondeterministic time hierarchy (Nepomnjaščij). The first step past each edge is a theorem-for-theorem equivalence with an open problem: NP ⊆ TC⁰ (totality of n^ε-bit multiplication, i.e. VTC⁰-strength), P = NP (value induction for open formulas with #), Δ₀ ⊆ D_lin (IΔ₀, linear-space witnessing).

## Open
- Proposition 5(ii) (n^{o(1)}-bit factors): sketch only.
- Theorem 6 with constant alternation beyond Σ₁: not proved.
- AC⁰ with polynomially many unnested product checks; AC⁰[p] in place of AC⁰ (needs a robust Lemma F).
- Novelty: Theorem 4 and Prop 3, 7 are short and plausibly folklore-adjacent; nothing found, light search not done this round.
