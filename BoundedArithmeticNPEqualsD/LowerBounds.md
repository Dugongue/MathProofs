# Consistency of Diophantine lower bounds with bounded arithmetic

> **Status.** Informal written proofs, self-checked once by a second reader, for review. Part of [Bounded arithmetic proves NP = D](README.md). Novelty was not checked by a literature search unless stated.

Labels: **proved** (complete proof here), **cited** (known result, from memory unless "opened"), **sketch**, **open**.

Papers opened: Krajíček–Oliveira arXiv 1605.00263 [KO], Bydžovský–Krajíček–Oliveira 1905.12935 [BKO], Atserias–Buss–Müller 2303.01016 (introduction) [ABM], Chen–Li–Oliveira 2404.11841 [CLO] (LMCS 2025). The only 2024–2026 work of this type that I found handling nondeterminism is [CLO]. It works in *intuitionistic* IS¹₂ and shows IS¹₂ ⊬ NP ⊆ coNSIZE[n^k] (its Thm 4.5; opened). For classical theories I found nothing on nondeterministic upper bounds. That search was light (three web searches; the arXiv API returned nothing).

## 0. Summary

| theory T | class 𝒞 with T ⊬ "𝒞 ⊆ NSIZE[n^k]" | status | where |
|---|---|---|---|
| Th₂ ⊇ T¹₂ (+ all true ∀Σᵇ₁ sentences) | P^NP; and coNP itself unless P^NP ⊄ NSIZE[n^k] is actually true | proved | Thm 1 |
| Th₂ | P^NP, hard on **every** large length (i.o. upper bounds unprovable) | proved | Thm 2 |
| Th_{i+1} ⊇ T^i₂ | Δ^p_{i+1} against Σ^p_i-circuits | proved (same proof) | Rem 1.4 |
| S²₂ | Σ^p₂ ∪ Π^p₂ | proved from a cited witnessing theorem | Thm 3 |
| Th₂ | NP ∪ coNP: **impossible by relativizing proofs** (there is an oracle A with Th₂^A ⊢ NP^A ∪ coNP^A ⊆ SIZE^A[n²]) | proved | Thm 4 |
| Th₀ = PV + all true universal PV sentences | P against NSIZE: **impossible by relativizing proofs** (an oracle gives P^A ⊆ NTIME^A(n) with FP^A witnesses, provably in Th₀^A) | proved | Thm 5 |
| any T ⊇ Th₂ | NP = coNP with the exponent free: unprovability is *equivalent* to NP ≠ coNP | proved | Prop 6 |

NSIZE is meant in a generic sense that includes D[n^k] (§1.1). So every line holds verbatim for "every L ∈ 𝒞 has, at each length, a Diophantine definition with n^k-bit coefficients and solutions".

What is new compared with [KO], [BKO], [CLO]. (i) The nondeterministic versions, in classical theories. (ii) A proof of the KO-type theorem that eliminates the KPT rounds *in the standard model*. It is shorter than [KO]. It gives an explicit dichotomy: either the lower bound is true, or a fixed explicit coNP language is a counterexample. [KO] calls its own language non-constructive. (iii) Two oracle barriers that pin the class exactly: P^NP for Th₂, and nothing at P for Th₀. Thm 2 for deterministic SIZE is [BKO] Thm 1.1(a), proved there differently through a PH collapse [CK07]. Thm 3 is the nondeterministic analogue of [BKO]'s remark that their (a) extends to S²₂.

## 1. Setting and the main theorem

### 1.1 Definitions

*Evaluators.* An evaluator is a polynomial-time (oracle) Turing machine Ev(C,x,w) with output in {0,1}, running in time (|C|+|x|+|w|)^e for a constant e. A language L is in **NSIZE_Ev[s]** if for all large n there is C with |C| ≤ s(n) such that for all x ∈ {0,1}^n: x ∈ L ⇔ ∃w (|w| ≤ s(n) ∧ Ev(C,x,w)=1).
- Ev = "C is a Boolean circuit with extra inputs w" gives NSIZE.
- Ev_D(E,x,y) = "E codes a polynomial (list of monomials, integer coefficients, exponents in unary), y codes a tuple of naturals, and E(x,y) = 0" gives **D[n^k] = NSIZE_{Ev_D}[n^k]**. That is: coefficients and solutions of at most n^k bits.

All theorems below hold for every evaluator. Write UB for "upper bound".

*Sentences.* For a language L given by a bounded formula (L ∈ P^NP is given by a PV₂ symbol, see 1.2), and constants k, c:

UB_{k,c}(L): ∀N ∃C [ |C| ≤ c|N|^k ∧ ∀x (|x| = |N| → (L(x) ↔ ∃w ≤ 2^{c|N|^k} Ev(C,x,w)=1)) ],

UBio_{k,c}(L): ∀N ∃M ∃C [ |M| ≥ |N| ∧ |C| ≤ c|M|^k ∧ ∀x (|x| = |M| → (L(x) ↔ ∃w … Ev(C,x,w)=1)) ].

UB_{k,c} is the a.e. statement of [KO]; UBio is the i.o. statement of [BKO]. T proves "𝒞 ⊆ NSIZE_Ev[n^k]" if for every L ∈ 𝒞 there is c with T ⊢ UB_{k,c}(L). UB_{k,c} implies UBio_{k,c} in S¹₂, so unprovability of UBio is the stronger result.

### 1.2 The theory Th₂

L(PV₂) has a function symbol for every FP^NP function (polynomial-time machine with an NP oracle). **Th₂** is the set of *all universal L(PV₂)-sentences true in N*. Its basic properties:

(a) *Σᵇ₁ formulas are open over Th₂.* For φ(x) = ∃w ≤ t ψ, with ψ polynomial time, let χ be its characteristic function and W the lexicographically-first-witness function, both FP^NP. The sentences ∀x (χ(x)=1 → W(x) ≤ t ∧ ψ(x,W(x))) and ∀x,w (w ≤ t ∧ ψ(x,w) → χ(x)=1) are true and universal. So Th₂ ⊢ φ ↔ χ=1. Hence every Boolean combination of Σᵇ₁ formulas is Th₂-equivalent to an open formula, and UB_{k,c}(L) is Th₂-equivalent to a sentence ∀N ∃C ∀x θ with θ open. The same holds for UBio, with ∃M,C in place of ∃C.

(b) *Th₂ contains T¹₂, and all true ∀Σᵇ₁(PV) sentences.* A Σᵇ₁-IND instance becomes, by (a), induction for an open formula χ(x)=1 of PV₂. That instance is implied by the true universal sentence "χ(0)=1 ∧ χ(a)≠1 → (B(a) < a ∧ χ(B(a))=1 ∧ χ(B(a)+1) ≠ 1)", where B is binary search, an FP^NP function. A true ∀x ∃y ≤ t ψ is implied by ∀x ψ(x, W(x)). Both are in Th₂. Hence Th₂ ⊇ T¹₂(PV) + True₁, the theory of [BKO] Thm 1.1(a). Th₂ does not obviously contain S²₂: Σᵇ₂ formulas are not open in PV₂.

(c) **KPT theorem** (cited; stated and used in [KO] Thm 4.1, opened). If T is a universal theory and T ⊢ ∀u ∃v ∀z θ(u,v,z), θ open, then there are r and terms t₁,…,t_r with
T ⊢ θ(u, t₁(u), z₁) ∨ θ(u, t₂(u,z₁), z₂) ∨ … ∨ θ(u, t_r(u,z₁,…,z_{r−1}), z_r).
For T = Th₂ the terms are FP^NP functions and the disjunction is true in N for all u, z₁, …, z_r.

### 1.3 The hard language

Fix k ≥ 1 and the evaluator's exponent e. Put b := 4e(k+1). Let **H = H_{k,e}** be the set of strings x, of length n, of the form x = ⟨M⟩·u·1·0^j, where ⟨M⟩ is a self-delimiting code of a nondeterministic (oracle) TM, such that M does **not** accept x within n^b steps. H ∈ coNTIME(n^{b+1}) ⊆ coNP.

*Property (★).* For every machine M, string u and n ≥ |⟨M⟩|+|u|+1, the padded string x = pad_n(M,u) has length n, and x ∈ H ⇔ M does not accept x within n^b steps.

### 1.4 Theorem 1 (proved)

**Theorem 1.** Let k ≥ 1 and an evaluator Ev be given. At least one of the following holds:
(a) some L ∈ P^NP is not in NSIZE_Ev[c n^k] for any c (the lower bound is **true**);
(b) for no c does Th₂ prove UB_{k,c}(H), where H ∈ coNP is the explicit language of 1.3.
In particular, for every k there is L ∈ P^NP with Th₂ ⊬ UB_{k,c}(L) for all c. So T¹₂ ⊬ "P^NP ⊆ NSIZE[n^k]" and T¹₂ ⊬ "P^NP ⊆ D[n^k]".

*Proof.* Assume (a) fails: every B ∈ P^NP has a constant c_B with B ∈ NSIZE_Ev[c_B n^k]. Suppose Th₂ ⊢ UB_{k,c}(H). By 1.2(a) and (c) there are r and FP^NP functions f₁,…,f_r such that, for all N and all x₁,…,x_r ∈ {0,1}^n with n = |N|, at least one disjunct holds:

(D_j) C_j := f_j(N, x₁, …, x_{j−1}) satisfies |C_j| ≤ c n^k and H(x_j) = [∃w Ev(C_j, x_j, w)=1].

(KPT counterexamples outside {0,1}^n make the inner implication vacuous, so we may restrict all x_j to length n.) Let every f_j run in time n^a on these arguments. We construct, for each large n, a fixed N_n := 2^{n−1} and strings x₁,…,x_r ∈ {0,1}^n that falsify every disjunct. This contradicts KPT.

*Parameters.* Put η := 1/(4e k^r). For j = 1..r we define strings y_j and a language B_j by recursion. The inputs of B_j are tuples z = ⟨Bin(n), Y, i, β⟩, where Y = (y₁,…,y_{j−1}), i is a bit position and β ∈ {0,1}. Each tuple is padded with a final block 1·0^t to an exact length m_j(n), fixed below. Let x_h := pad_n(M_h, y_h). Then:

z ∈ B_j :⇔ |z| = m_j(n), m_j(n) ≥ n^η, and the i-th bit of the self-delimiting code of f_j(N_n, x₁, …, x_{j−1}) is β.

(B_j decodes x_h from Y, so B_j depends on M_h and y_h only through the recursion.) The condition m_j ≥ n^η makes B_j ∈ P^NP: computing f_j costs n^a ≤ |z|^{a/η}. By assumption B_j ∈ NSIZE_Ev[c_j m^k]. Let D_j (n) be a description of size ≤ c_j m_j(n)^k that is correct for B_j at length m_j(n).

Put y_j := (y₁, …, y_{j−1}, D_j). The block lengths are fixed in advance by the bounds |D_h| ≤ c_h m_h^k, with each field padded self-delimitingly, so m_j(n) depends on n alone:
m₁ = Θ(n^η), |D₁| = O(n^{ηk}), m₂ = Θ(n^{ηk}), …, m_j = Θ(n^{ηk^{j−1}}), |D_j| = O(n^{ηk^j}) ≤ O(n^{1/(4e)}).
In particular |y_j| = o(n), so x_j = pad_n(M_j, y_j) is defined for large n.

*The machine M_j.* On input x of length n it reads Bin(n) (computable from n), y₁, …, y_{j−1} and D_j from x. It then:
1. guesses a string C of the length allowed for codes of size ≤ c n^k (at most 2cn^k + 2 bits);
2. for every position i, guesses w_i with |w_i| ≤ c_j m_j^k and checks Ev(D_j, z_i, w_i) = 1, where z_i = ⟨Bin n, Y, i, C[i]⟩ is padded to m_j;
3. guesses w with |w| ≤ c n^k and accepts iff Ev(C, x, w) = 1.

Since D_j is correct, ∃w_i Ev(D_j, z_i, w_i) = 1 holds iff C[i] is the true bit. So steps 1–2 succeed on exactly one guess, C = C_j := f_j(N_n, x₁, …, x_{j−1}). Hence **M_j accepts x_j iff ∃w Ev(C_j, x_j, w) = 1.**

*Running time.* Step 2: O(n^k) calls, each O((3c_j m_j^k)^e) = O(n^{e k^j η}) ≤ O(n^{1/4}). Step 3: O(n^{ek}). With polynomial (at most quadratic) simulation overhead the total is O(n^{2e(k+1)}) < n^b for large n.

*Contradiction.* By (★), x_j ∈ H ⇔ M_j does not accept x_j ⇔ ¬∃w Ev(C_j, x_j, w). So C_j disagrees with H at x_j, and (D_j) fails; if |C_j| > c n^k, (D_j) fails anyway. This holds for every j ≤ r, for all large n, against KPT. ∎

*The order of choices.* k, e, b and H are fixed first. r, a and the f_j come from the (hypothetical) proof. Then η, the B_j, the constants c_j (from the assumption) and the M_j follow. Nothing is circular: the M_j are fixed machines, and only their advice part y_j depends on n.

**Remark 1.1 (only soundness is used).** The proof never reasons inside the theory beyond the KPT disjunction. The descriptions D_j come from the *truth* of B_j ∈ NSIZE, not from proofs. This makes it shorter than [KO], which eliminates disjuncts by further Herbrand steps inside PV.

**Remark 1.2 (i = 0 is [KO]).** Replace FP^NP by FP, nondeterministic machines by deterministic ones and NSIZE by SIZE (M_j computes the bits of C_j by evaluating D_j). The result: either P ⊄ SIZE[n^k], or PV + True₀ ⊬ UB_{k,c}(H) for the explicit H ∈ DTIME(n^{b+1}). This is [KO]'s theorem with an explicit dichotomy.

**Remark 1.3 (model form).** UB_{k,c} implies UB_{k,c+1}. So Th₂ + {¬UB_{k,c}(L) : c ∈ N} is consistent, and it has a model in which L ∈ P^NP has no nondeterministic circuits (Diophantine definitions) of size O(n^k) on some arbitrarily large lengths. Unless P^NP ⊄ NSIZE[n^k] is true outright, L can be taken to be the coNP language H.

**Remark 1.4 (higher levels).** With Th_{i+1} (all true universal sentences over FP^{Σ^p_i}; it contains T^i₂ by the argument of 1.2(b)), with Σ^p_i-circuits (Ev a Σ^p_i predicate), and with H defined by Σ^p_i-machines (H ∈ Π^p_i-TIME), the same proof gives: Th_{i+1} ⊬ "Δ^p_{i+1} ⊆ Σ^p_i-SIZE[n^k]", explicitly unless the lower bound is true. For i = 1 this is Theorem 1. For i = 2: T²₂ ⊬ Δ^p₃ ⊆ NSIZE[n^k] (and ⊬ Δ^p₃ ⊆ Σ₂-SIZE[n^k]). Unconditionally one knows only Σ^p₃ ∩ Π^p₃ ⊄ NSIZE[n^k] (Kannan-type, see Thm 3). So these consistency statements are not implied by known lower bounds.

## 2. Theorem 2: hardness on every large length (proved)

**Theorem 2.** For every k and Ev there is L ∈ P^NP with Th₂ ⊬ UBio_{k,c}(L) for all c. So it is consistent with T¹₂ + True₁ that some P^NP language needs nondeterministic circuits (Diophantine definitions) of size n^k on **all** large lengths.

*Proof.* Suppose every B ∈ P^NP has c_B with Th₂ ⊢ UBio_{k,c_B}(B). Use H from 1.3, now with b := 4e(k+1) as before.

**Lemma 2.1.** Let g ∈ FP^NP map N to a pair (M, C) with |N| ≤ |M| ≤ |N|^{O(1)} and |C| ≤ c_H |M|^k. Then there are u, x ∈ FP^NP such that for all N′: u(N′) = N with |N| ≥ |N′|, and x(N′) is a string of length |M| with H(x(N′)) ≠ [∃w Ev(C, x(N′), w)], where (M, C) = g(N).

*Proof.* Fix η > 0 with e k η ≤ 1/4. For a length L put n(L) := ⌈L^{1/η}⌉ and N_L := 2^{n(L)−1}. Let B_g be the set of strings z of length L of the form z = ⟨i, β⟩ padded, such that β is the i-th bit of the code of C, where (M, C) = g(N_L). Computing g(N_L) takes time poly(n(L)) = poly(L), so B_g ∈ P^NP. By hypothesis Th₂ ⊢ UBio(B_g):
(i) Th₂ ⊢ ∀L′ ∃L ≥ L′ ∃D [ |D| ≤ c_B L^k ∧ D is correct for B_g on all z of length L ].
Let Z_L be the polynomial-size list of tuples ⟨i, β⟩ with i < 2c_H|M|^k + 2 and β ∈ {0,1}. Let "D agrees on Z_L" be the P^NP predicate that D accepts exactly the true tuples of Z_L. Let x_D := pad_{|M|}(M_g, (L, D)), where M_g is the machine of §1.4 with B_g in place of B_j. The following universal sentence is true for L ≥ L₀ (L₀ a standard constant), by the computation of §1.4 (M_g accepts x_D iff C does, and its running time is below |M|^b):
(ii) ∀L ≥ L₀ ∀D [ |D| ≤ c_B L^k ∧ D agrees on Z_L → H(x_D) ≠ C(x_D) ].
By 1.2(a), "agrees", H(·) and C(·) are open in PV₂, so (ii) ∈ Th₂. Combining, Th₂ ⊢ ∀L′ ∃L ∃D [L ≥ L′ ∧ H(x_D) ≠ C(x_D)], with open matrix. Herbrand's theorem for the universal theory Th₂ gives finitely many FP^NP terms, one of which always works; choosing the first one that works is again FP^NP. This gives v(L′) = (L, D). Put u(N′) := N_L and x(N′) := x_D, with (L, D) = v(|N′|). Then |N| = n(L) ≥ L ≥ |N′|. ∎

*Elimination.* By KPT for Th₂ ⊢ UBio_{k,c_H}(H) there are r and FP^NP functions f_j(N, x₁, …, x_{j−1}) = (M_j, C_j) such that for all N, x₁, …, x_r the following disjunction is **true**:
∨_j [ |M_j| ≥ |N| ∧ |C_j| ≤ c_H |M_j|^k ∧ (|x_j| = |M_j| → H(x_j) = C_j(x_j)) ].
(We may truncate the f_j so that the size conditions always hold: a disjunct with a false size condition is false anyway, and truncation only removes such cases. |M_j| ≤ poly(|N|) because the f_j are FP functions.)

Claim: no r admits such a true disjunction. Induction on r. Apply Lemma 2.1 to g := f₁(·) and get u, x. Put f′_j(N′, x₂, …, x_{j−1}) := f_j(u(N′), x(N′), x₂, …, x_{j−1}) for j = 2..r. At N = u(N′) and x₁ = x(N′) the first disjunct is false. Hence the (r−1)-disjunction with the f′_j is true for all N′, x₂, …, x_r, and |M′_j| ≥ |u(N′)| ≥ |N′|. This contradicts the induction hypothesis. For r = 1, the disjunction says f₁(N) is always correct, and Lemma 2.1 refutes that. ∎

The f′_j are in FP^NP. Lemma 2.1 is applied r times, each time to an FP^NP function, and so uses the hypothesis for r languages B_g ∈ P^NP. As in [BKO](c), only truth is carried through the induction, not provability.

## 3. Theorem 3: S²₂ and Σ^p₂ ∪ Π^p₂ (proved, modulo a cited theorem)

**Cited** (Krajíček 1993, *Fragments of bounded arithmetic and bounded query classes*; from memory): if S^i₂ ⊢ ∀x ∃y A(x,y) with A ∈ Σᵇ_{i+1}, then a multivalued function in FP^{Σ^p_i}[wit, O(log n)] witnesses y. That is, a polynomial-time machine makes O(log n) queries to a Σ^p_i oracle, and each "yes" answer comes with a witness, which may be any witness. For i = 1 this is the S¹₂ case used in [BKO](b).

**Theorem 3.** For every k and Ev there is L ∈ Σ^p₂ ∪ Π^p₂ with S²₂ ⊬ UB_{k,c}(L) for all c.

*Proof.* Case 1: S²₂ ⊬ UB_{k,c}(TAUT) for every c. Then take L = TAUT ∈ Π^p₁.

Case 2: S²₂ ⊢ UB_{k,c}(TAUT). The sentence is ∀N ∃C θ with θ ∈ Πᵇ₂ ⊆ Σᵇ₃. By the cited theorem a machine Q ∈ FP^{Σ₂}[wit, O(log n)] outputs, on 1^n, a description C_n correct for TAUT at length n (by soundness of S²₂).

(i) *PH ⊆ P^{Σ^p₂[O(log n)]}.* Let L ∈ Σ^p_m. Eliminate quantifier blocks from the inside, using correct descriptions for TAUT at constantly many polynomial lengths: a ∀-block becomes "∃w Ev(C, τ, w)", and ¬∃ becomes ∀w ¬Ev. This gives an NP predicate R with x ∈ L ⇔ R(x, C⃗) whenever C⃗ are correct. For a run of Q (on all needed lengths) with answer string b ∈ {0,1}^{O(log n)}, call b **attainable** if there are witnesses for its yes-answers such that the run with answers b and these witnesses is consistent. Attainability is Σ^p₂. Let b* be the lexicographically largest attainable string. If some realisation of b* had a 0-answer to a true query, answering it 1 (with a witness) and setting all later answers to 0 would be attainable and lexicographically larger. So every realisation of b* is a genuine run, and it outputs correct C⃗. Binary search finds b* with O(log n) Σ^p₂ queries. A final query "∃ a realisation of b* with output C⃗ such that R(x, C⃗)" decides L.

(ii) *Kannan.* Let ℓ := ⌈(k+4) log n⌉. Let L*(x) := t*(x₁…x_ℓ), where t* is the lexicographically first truth table on ℓ bits such that no description of size ≤ n^{k+3} computes x ↦ t*(x₁…x_ℓ) on {0,1}^n. It exists, since 2^{2^ℓ} ≥ 2^{n^{k+4}} exceeds the number of descriptions. "C computes t on {0,1}^n" is ∀x ∃w-type over polynomial-size objects, so L* ∈ PH, and L* ∉ NSIZE_Ev[n^{k+3}] at **every** large length.

(iii) *Lemma.* If Σ^p₂ ∪ Π^p₂ ⊆ NSIZE_Ev[O(n^k)], then P^{Σ^p₂[n]} ⊆ NSIZE_Ev[O(n^{k+2})]. *Proof.* Let L be decided by N with ≤ n queries to K ∈ Σ^p₂. Put J₁ := {(a, b, j) : the j-th query of N on a under answers b is in K} ∈ Σ^p₂, J₀ its complement in Π^p₂, and J₂ := {(a, b) : N accepts a under b} ∈ P, all on padded inputs of length O(n). A description for L guesses b and, for each j, witnesses for J_{b_j}, followed by a witness for J₂. Exactly the correct b passes. Size O(n · n^k). ∎ (For Ev = circuits this is immediate. For a general Ev it needs Ev to be closed under this composition up to a polynomial, which holds for circuits and for Ev_D, the latter by Theorem A or directly.)

By (i), L* ∈ P^{Σ₂[O(log n)]} ⊆ P^{Σ₂[n]}. If Σ^p₂ ∪ Π^p₂ ⊆ NSIZE[O(n^k)], then (iii) contradicts (ii). So some L ∈ Σ^p₂ ∪ Π^p₂ lies outside NSIZE[O(n^k)], UB_{k,c}(L) is false for every c, and S²₂ does not prove it. ∎

The hard L is not explicit in case 2. For S¹₂ this gives nothing better: S¹₂'s Σᵇ₃ witnessing is also of the form FP^{Σ₂}[wit, log].

## 4. Theorem 4: NP ∪ coNP cannot replace P^NP relativizingly (proved)

**Theorem 4.** There is an oracle A and an FP^{NP^A} function P such that for every nondeterministic oracle machine M_e there is n_e with: for all n ≥ n_e and x ∈ {0,1}^n, x ∈ L(M_e^A) ⇔ ⟨n, P(1^n), e, x⟩ ∈ A, where |P(1^n)| = O(n²). Hence NP^A ∪ coNP^A ⊆ SIZE^A[O(n²)], uniformly by an FP^{NP^A} function, and Th₂^A ⊢ UB_{2,c}(L) for every L ∈ NP^A ∪ coNP^A and suitable c, even for deterministic oracle circuits. Explicitly, the true universal sentence ∀N ∀x (|x| = |N| ≥ n_e → (χ_L(x)=1 ↔ ⟨|N|, P(N), e, x⟩ ∈ A)) lies in Th₂^A; for small n the table is hard-wired.

Theorems 1 and 2 relativize: their proofs use KPT, the generic evaluator (now with oracle) and simulation of machines. So in Theorems 1 and 2 the class P^NP cannot be lowered to NP ∪ coNP by a relativizing argument, nor to P^{NP[n^d]} for a fixed d (by Lemma 3(iii) at level 1, which says NP ∪ coNP ⊆ SIZE[n^k] ⇒ P^{NP[n^d]} ⊆ SIZE[n^{O(dk)}], cf. [BKO] Lemma 3.1).

*Construction.* *Requirements* at level n are the pairs (e, x) with |x| = n, e ≤ n/(2 log n), and M_e clocked at n^e + e < 2^n steps. There are R_n ≤ 2^{2n} of them. *Level-n strings*: markers κ_n(s, ρ) and table entries a_n(s, ρ, e, x), with s ∈ {0,1}^{n²+2n} and ρ ∈ {0,1}^{3n+3}, coded injectively, so different levels are disjoint. For an oracle X, the top marker p_n(X) is the lexicographically largest (s, ρ) with κ_n(s, ρ) ∈ X (none at the start). Put table_n(X) := {(e, x) : a_n(p_n(X), e, x) ∈ X} and Acc_n(X) := {(e, x) : M_e^X accepts x}.

Start with A₀ = ∅ and repeat: if some level is inconsistent (table_n(A_t) ≠ Acc_n(A_t)), take the least such n. For each requirement of level ≤ n in Acc(A_t), fix one accepting path and let Z be the set of all strings queried on these paths, so |Z| ≤ Σ_{m≤n} 2^{2m} · 2^m < 2^{3n+3}. Let s := (top counter at level n) + 1 and choose ρ such that no string κ_n(s, ρ), a_n(s, ρ, ·, ·) lies in Z. This is possible because each string determines ρ, so at most |Z| values of ρ are excluded. Put A_{t+1} := A_t ∪ {κ_n(s, ρ)} ∪ {a_n(s, ρ, e, x) : (e, x) ∈ Acc_n(A_t)}.

*Properties.* (1) A_t only grows, and the added strings avoid Z and are new. So all fixed accepting paths survive: Acc_m(A_{t+1}) ⊇ Acc_m(A_t) for m ≤ n. Levels < n keep their tables. (2) Let E_n be the number of events at level n. Between two consecutive level-n events with no event below n, events at higher levels keep Acc_n nondecreasing and table_n fixed. After a level-n event table_n equals the old Acc_n, so the next level-n event needs Acc_n to have grown strictly. Hence a level-n event happens at most R_n + 1 times per period, and periods are separated by lower events: E_n ≤ (R_n + 1)(1 + Σ_{m<n} E_m). With Q_n := 1 + Σ_{m≤n} E_m we get Q_n ≤ (R_n + 2) Q_{n−1} ≤ 2^{2n+1} Q_{n−1}, so Q_n ≤ 2^{n²+2n}, and the counter s fits in n²+2n bits. (3) Each level has finitely many events. After the last event at levels ≤ n, these levels stay consistent, because events always occur at the least inconsistent level. Level-n computations query strings of length ≤ 2^n, on which the monotone A_t stabilise. So the limit A = ∪ A_t satisfies table_n(A) = Acc_n(A) for every n.

*Uniformity.* P(1^n) := p_n(A) is found by prefix search with NP^A queries "∃ extension with κ_n(…) ∈ A". Then x ∈ L(M_e^A) ⇔ a_n(P(1^n), e, x) ∈ A for n ≥ n_e. For coNP^A negate. ∎

## 5. Theorem 5: P against NSIZE is blocked already for Th₀ (proved)

**Theorem 5.** There is an oracle A such that for every deterministic polynomial-time oracle machine M_e there are FP^A functions F_e and a linear-time predicate V_e with, for large n: M_e^A(x) = 1 ⇔ ∃w ∈ {0,1}^{4n} V_e^A(x, w), and M_e^A(x) = 1 → V_e^A(x, F_e(x)). So Th₀^A (PV^A plus all true universal PV^A sentences) proves "P^A ⊆ NSIZE^A[O(n)]", via the two true universal sentences above. Hence Remark 1.2 (P, SIZE) does **not** extend to nondeterministic circuits by any relativizing argument, in any true theory ⊇ Th₀.

*Construction.* Requirements: (e, x), |x| = n, e ≤ log log n, T := n^e + e. Strings: certificates c(e, x, w), |w| = 4n, of length O(n), and finders f(e, x, i, 1^{T+1}) of length > T. In A: c(e, x, w_{e,x}) iff M_e^A(x) accepts, and f(e, x, i, ·) iff bit i of w_{e,x} is 1. Requirements are *processed* in order of n (ties arbitrary), and processing (e, x) means running M_e on the current partial oracle:
- a query to a finder of (e′, x′) has length > T′, so T′ < T. If (e′, x′) is unprocessed it is processed first, recursively. The recursion is well founded, since T strictly decreases. As n′ > n, also e′ < e, so the depth is ≤ e;
- a query to a certificate of an unprocessed requirement is answered "out" and frozen;
- all other strings are out.

When the run ends, its answers are frozen. If it accepted, choose w ∈ {0,1}^{4n} with c(e, x, w) not frozen, and put in c(e, x, w) and the finder bits. Finder strings of (e, x) cannot have been queried earlier without forcing the processing of (e, x). *Counting:* everything processed before (e*, x*) (length n*) lies in recursion trees of top-level requirements of length ≤ n*. A tree has ≤ T^e ≤ 2^{(log n*)(log log n*)²} nodes, each querying ≤ T strings. So fewer than 2^{2n*} · 2^{o(n*)} < 2^{4n*} certificates are frozen, and a free w exists. Frozen answers never change, so every run is final. Exactly one certificate exists if M_e accepts, and none otherwise. Complements of P^A sets are P^A sets, so this covers both polarities. ∎

**Where this leaves the middle.** Unprovability of "NP ∪ coNP ⊆ NSIZE[n^k]" is blocked (relativizingly) for Th₂ and open for Th₀, PV and S¹₂. In the KPT game for PV ⊢ UB(H), H ∈ coNP, the teacher's "unsoundness" moves are NP witnesses with no canonical choice, and canonical choice costs P^NP. Sketch, not claimed: with one such move followed by no further move (r = 2, pattern "unsoundness, then done"), coNP ⊆ NP/n^{o(1)} follows, and the argument of §1.4 then closes. The mixed pattern ("unsoundness, then an n-bit incompleteness counterexample") is where I could not proceed. [CLO] avoids the issue by intuitionistic witnessing (no rounds).

## 6. Can this reach NP = coNP with the exponent free? (proved; this is exactly what breaks)

**Proposition 6.** (i) Th₂ ⊢ "NP = coNP" iff NP = coNP. (ii) If NP = coNP, then Th₂ proves, for every L ∈ PH, a UB-sentence with *some* exponent, even uniform: L ∈ NTIME(n^{k_L}). (iii) Hence any argument that works for all true universal theories (all KO-type arguments, including §§1–2) cannot show T ⊬ "PH ⊆ NSIZE[poly]" or T ⊬ MRDP for T ⊆ Th₂ without proving NP ≠ coNP.

*Proof.* (i) ⇒ by soundness. ⇐: if TAUT(x) ↔ ψ(x) with ψ ∈ Σᵇ₁, both sides are open over Th₂ (1.2(a)), so the equivalence is a true universal sentence. (ii) PH = NP, and each such equivalence is again a true universal sentence. (iii) follows. ∎

*Where the proof of Theorem 1 breaks in concrete terms.* The diagonal input x_j must contain the description D_j of B_j at length m_j ≈ n^{ηk^{j−1}}. This needs |D_j| = m_j^{k_{B_j}} = o(n). That works only if the exponent k_{B_j} = k is **fixed in advance**, independent of B_j. With a free exponent, B_j (which runs in time m^{a/η}) may need descriptions of size m^{a/η}, longer than n: the compression step, padding down with 1^{n^η}, fails. This is not a weakness of the write-up: by Prop 6(ii) the free-exponent statement is provable from true universal axioms whenever NP = coNP. In MRDP terms (Theorem A): "MRDP with n^k-bit nonuniform witnesses" for P^NP (respectively Σ₂ ∪ Π₂) is unprovable in T¹₂ (respectively S²₂), but MRDP itself is T ⊢ NP = coNP, on which this method is provably silent for every T ⊆ Th₂. The uniform fixed-k statement is plainly false (see "Fixed exponents" at the end of Consequences.md). Only the nonuniform fixed-k statement carries content, and that is the one proved consistent here.

*What would be needed.* A method that distinguishes a weak theory from the set of its true universal consequences: induction strength, not witnessing complexity. Examples: [ABM]-style circuit-induction arguments (they handle V⁰₂ and NEXP ⊄ P/poly, but need an exponential object and do not reach first-order bounded formulas, [ABM]), or intuitionistic logic as in [CLO].

## Open
- PV / S¹₂ / Th₀ ⊬ NP ∪ coNP ⊆ NSIZE[n^k] (classical analogue of [CLO] Thm 4.5). The obstacle is the mixed KPT pattern of §5.
- T¹₂ with 𝒞 = NP ∪ coNP, *without* the extra true axioms: Thm 4 does not block it, because the barrier uses true universal axioms.
- S²₂ with 𝒞 = P^NP (the poly-round witnessing ruins the exponents k^r).
