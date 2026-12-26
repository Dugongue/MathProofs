# Monoid programs: an audit of Theorem M, a gap in its linear-case remark, and MP[n/2 + 2] = P/poly

**Status:** informal and written for review. This package audits [MPLB] in this repository, which follows up on paper 02 of jet-complexity/ai-complexity-notes. Sections 2 and 3 are unconditional and elementary. Section 1 checks a proof that is conditional on paper 02 and adds no new conditional claim.

## Sources

- **[MPLB]** is [JetComplexity_MonoidProgramLowerBound_20261225](../JetComplexity_MonoidProgramLowerBound_20261225/README.md) in this repository. It contains Theorem M, Lemma 1, Corollaries C1–C3, Proposition B and the remark "Linear compressions are unconditional". Its notation is used below: MP[D(n)], the bracketing β_{g,T}, and the class 𝒢_ℓ(m, H).
- **[EFC]** is paper 02 of [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes), Hexagon 2612.07895. It is AI-generated and unverified.
- **[JMV]** H. Jahanjou, E. Miles and E. Viola, *Local reductions*, ICALP 2015, Theorem 1.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Lemma 1 of [MPLB], and its claim that soundness in Theorem M uses no associativity, are correct as stated. Two points of bookkeeping are made explicit. | audit; confirms [MPLB] |
| 2 | **Gap.** The remark in [MPLB] that the linear case follows unconditionally "by Williams' argument" does not work as written. After the [JMV] substitution, the linear form becomes a degree-O(1) polynomial mod M, and the dynamic program it cites no longer applies. | audit finding |
| 3 | **Proposition L.** The conclusion of that remark is still true, and much more strongly, for a trivial reason. If M < 2^{n/2} (resp. D < n/2), then no function C(Σ c_i x_i mod M) (resp. C(Ax + b) over F_2^D) computes inner product IP_n, for any function C at all. So these classes miss an explicit function in AC⁰[⊕], and no algorithmic method is needed. | proved, unconditional |
| 4 | **Proposition T.** MP[⌈n/2⌉ + 2] = P/poly, using associative programs of length 2. So proving Theorem M at encoding length n/2 + 2 is the same as proving NEXP ⊄ P/poly. | proved, unconditional |
| 5 | Open question: does P/poly ⊆ MP[n^{1−δ}] hold for some δ > 0? A yes answer, combined with Theorem M, would turn [EFC]'s stated wide-gate theorem into NEXP ⊄ P/poly. | open |

## 1. Audit of Lemma 1 and Theorem M

**Lemma 1 (product tree with junta leaves).** The gate at each node is *defined* by its truth table: the left-to-right ∘-product of its children's D-bit values, or, at the root, out of that product. So induction on height shows that every node computes its bracketed value β^∘ for an arbitrary operation ∘, associative or not. Fan-in bounds:
- an interior node has c_v ≤ g = ⌊m/D⌋ children, so c_v·D ≤ m inputs;
- the root has ⌈T/g^{H−1}⌉ ≤ g children;
- a level-1 gate reads at most 2^h literals.

The balanced tree can have leaves at different depths when T is not a power of g. Level is measured as longest path, so the bound H + 1 on the height still holds. **Verdict: correct.**

**Soundness without associativity.** The three copies in V share one guessed (∘, out, a_1, …, a_T) and one bracketing β_{g,T}. Here g is computed from D′ = 3D + 3, and β is applied to D′-bit componentwise products. Bracketing a componentwise operation brackets each component the same way, so copy t computes f_P(q_t(r)) for a *single* function f_P : {0,1}^v → {0,1}. The fourth component uses the left-zero operation, so every bracketing returns layer 1's value (pos_1, pos_2, pos_3)(r). If the count is zero, then a := f_P satisfies every clause of φ_x. This uses nothing about the guessed circuits. **Verdict: correct.**

**Completeness.** This direction needs the true program for A to be associative, since then β^∘ equals the left-to-right product. The definition of MP guarantees that. **Verdict: correct.**

**Two bookkeeping points, neither a gap.**
1. Layer 1 of the fourth component has three coordinates. Each is a single pos_t bit, so 2^h literals per gate suffice, as stated.
2. Input lengths. A is fixed at input length n₀ = N + v ≤ 2ℓ, so D ≤ n₀^{1−δ} and D′ ≤ ℓ^{1−δ/2} for large ℓ. The o(1) in [EFC]'s running time may depend on the fixed height H + 1 = O(k/δ). That is allowed, because [EFC]'s statement is for every fixed H.

## 2. The linear-case remark: a gap, and a trivial repair

[MPLB] says that for the linear monoids (F_2^D under XOR, and Z_M under + with literal coordinate bits), counting "by dynamic programming over the variables" in time poly(n)·M lets "Williams' argument" give NEXP ⊄ {C(Σ c_i x_i mod M)} unconditionally.

**The gap.** Williams' argument does not count satisfying assignments of the class itself. It counts those of the composed verifier V(r), in which y = q_t(r) has been substituted. By [JMV], each bit of q_t(r) is a depth-h decision tree in r, which is a 2^h-junta and in general not affine. So Σ_j c_j·q_{t,j}(r) mod M is a polynomial of degree up to 2^h over Z_M in the ℓ Boolean variables r. A dynamic program over the variables computes value distributions of *linear* forms. It does not compute the joint distribution of three degree-O(1) polynomials mod M with M as large as 2^{ℓ^{1−δ}} in time 2^ℓ/ℓ^{ω(1)}. We know of no such algorithm. The route therefore stays conditional, exactly like Theorem M: Lemma 1 plus [EFC] does handle the composed circuit.

**Proposition L (the conclusion holds trivially).** Let G be any abelian group, g_1, …, g_n : {0,1} → G any maps, and C : G → {0,1} any function. Put f(x) = C(Σ_i g_i(x_i)). Then for every partition [n] = A ⊔ B, the restriction of f obtained by fixing x_A depends on x_A only through s_A = Σ_{i∈A} g_i(x_i) ∈ G. Hence f has at most |G| distinct subfunctions on x_B.

For IP_n(x) = Σ_{i≤n/2} x_i x_{n/2+i} mod 2, with A = the first half, the 2^{n/2} assignments of x_A give pairwise distinct subfunctions x_B ↦ ⟨x_A, x_B⟩. Therefore:
- IP_n ≠ C(Σ c_i x_i mod M) for every C and every M < 2^{n/2};
- IP_n ≠ C(Ax + b) for every C and every F_2-linear map A : F_2^n → F_2^D with D < n/2.

*Proof.* Write Σ_i g_i(x_i) = s_A + s_B. If two assignments of x_A give the same s_A, the two restrictions agree pointwise. ∎

So the linear classes miss an explicit function in AC⁰[⊕], a much stronger fact than missing NEXP. The conditional content of [MPLB] is exactly the non-commutative case, as [MPLB] itself says. Proposition L cannot extend to general monoid programs: NC¹ ⊆ MP[O(1)] by Barrington's theorem, and IP_n ∈ NC¹. In a non-commutative product, layers read variables from both sides of any partition.

## 3. Proposition T: MP[⌈n/2⌉ + 2] = P/poly

MP ⊆ P/poly holds by evaluation. For the converse, let f ∈ P/poly be computed by a circuit family C_n of size n^k. Take n even, and pad odd n with a dummy variable. Put D = n/2 + 2 and write an element of {0,1}^D as (τ, d) with tag τ ∈ {00, 01, 10, 11} and data d ∈ {0,1}^{n/2}. Define

- (01, d) ∘ (10, d′) = (11, C_n(d, d′), 0, …, 0);
- every other product = (00, 0^{n/2}), the canonical zero;
- out(τ, d) = [τ = 11 and d_1 = 1].

Use two layers: a_1(x) = (01, x_1, …, x_{n/2}) and a_2(x) = (10, x_{n/2+1}, …, x_n). Every coordinate is a constant or a literal. The product is a_1 ∘ a_2 = (11, f(x), 0, …), and out returns f(x). The circuits for ∘ and out have size O(n^k).

*Associativity.* A product X ∘ Y is non-zero only when X has tag 01 and Y has tag 10, and then it has tag 11. Consider (X ∘ Y) ∘ Z. Either X ∘ Y is canonical zero, or it has tag 11. In both cases the left factor does not have tag 01, so the result is canonical zero. Now consider X ∘ (Y ∘ Z). Either Y ∘ Z is canonical zero, or it has tag 11. In both cases the right factor does not have tag 10, so the result is canonical zero. Both sides equal (00, 0^{n/2}) for every X, Y, Z ∈ {0,1}^D, junk elements included. ∎

**Consequences.**
1. Theorem M at D = n/2 + 2 is equivalent to NEXP ⊄ P/poly. This explains why the [EFC] route stops below n: in Lemma 1, g = ⌊m/D⌋ ≥ 2 needs m ≥ 2D ≈ n, and [EFC]'s fan-in is m = n^{1−o(1)}.
2. The construction uses a nilpotent semigroup, in which every product of three factors is zero, together with an information bottleneck at length 2. Two layers read at most 2D literals in total, so length-2 programs need D ≥ n/2 for any f that depends on all its variables. For longer programs this bottleneck disappears, because layers may re-read variables. That is why the next question is open.

## Open questions

1. **Is P/poly ⊆ MP[n^{1−δ}] for some δ > 0?** It is not even known whether P/poly ⊆ MP[cn] for a constant c < 1/2. A positive answer, together with Theorem M of [MPLB], would turn the stated wide-gate theorem of [EFC] into NEXP ⊄ P/poly. A negative answer for an explicit function would be a lower bound against a class that contains NC¹ (Barrington) and the big-ring arithmetic formulas of [MPLB] C3.
2. **Unconditional linear-type bounds against NEXP through Williams' route.** Is there a #SAT algorithm faster than 2^ℓ/ℓ^{ω(1)} for C(P_1(r), P_2(r), P_3(r)), where the P_t are degree-O(1) polynomials over Z_M and log M ≤ ℓ^{1−δ}? Section 2 shows that this, and not linear counting, is what the remark in [MPLB] needs. Its conclusion is already implied trivially by Proposition L.
3. Leads not attempted before work stopped: program-specific encodings for nondeterministic BPs of width between n^{1/2} and n^{1−ε}, and NQP or NE versions.

## Credits

Theorem M, Lemma 1 and the remark audited here are from [MPLB] in this repository. The monoid-program model and the wide-gate theorem are from the AI-generated manuscript [EFC]. The local reduction is due to Jahanjou, Miles and Viola. The algorithm-to-lower-bound method is due to Williams, and the NC¹ simulation to Barrington. The subfunction-counting argument in Proposition L is standard, in the style of Nechiporuk. Proposition T and the gap analysis are written for this package.

Authored by AI; not verified by humans.
