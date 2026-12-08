# Proofs

ℓ(x) is binary length; all unknowns range over ℕ. A *system* is a finite list of polynomial equations; it is turned into one equation by summing squares, which does not change the set of solutions. "The README" means the README of ShortProofNPEqualsD (§2 powers, §3–4 logarithms and binomial coefficients, §5 inclusion, §6 machines); section numbers below refer to it when prefixed by R.

## 1. Separated systems

**Definition.** A system Φ(x; φ, π) with unknowns split into *frame* unknowns φ and *payload* unknowns π is *separated* for a nondeterministic machine N_0 if:

(S1) Φ = Fr(x, φ) ∧ Pay(x, φ, π), where Fr does not involve π;
(S2) for every x and every frame φ with Fr(x, φ) = 0 (a *valid frame*), the map π ↦ (computation encoded by π) is a bijection from {π : Pay(x, φ, π) = 0} onto the set of accepting computations of N_0 on x;
(S3) (domination) Fr contains an unknown Z with Z ≥ π_j + 1 for every payload unknown π_j and every π with Pay(x, φ, π) = 0; formally, Fr defines Z as a fixed polynomial in φ, and Pay implies π_j < Z.

**Lemma 1.1.** Let Φ be separated for N_0, with k unknowns, and let p be a polynomial. With #D defined using the bound 2^{p(ℓ(x))} on every unknown,

#D_Φ(x) = μ_p(x) · f(x), where f(x) = #accepting computations of N_0 on x and μ_p(x) = #{φ valid, all φ_i < 2^{p(ℓ(x))}}.

*Proof.* A solution is a pair (φ, π). Its frame part is a valid frame within the bound. Conversely, for a valid frame within the bound, every π with Pay = 0 satisfies π_j < Z < 2^{p(ℓ(x))} by (S3), so lies within the bound automatically. By (S2) there are exactly f(x) such π. Sum over frames. ∎

**Lemma 1.2.** If Φ = Fr ∧ Pay_{N_0} and Φ_1 = Fr ∧ Pay_{N_1} are separated for N_0 and N_1 with the *same* Fr, then #D_Φ(x) / #D_{Φ_1}(x) = f_0(x)/f_1(x), whenever μ_p(x) ≥ 1. With N_1 a deterministic machine that accepts every input, f_1 ≡ 1. ∎

So Result 1 reduces to: (i) for every polynomial-time N_0 there is a separated system whose frame part Fr depends only on the time bound, and (ii) μ_p(x) ≥ 1 for a suitable p. Section 3 builds it from the README construction.

## 2. Bookkeeping over ℕ with unique auxiliaries

Every non-equational condition in the README is rewritten so that its auxiliary unknowns are functions of the main unknowns:

- a ≤ b: one slack, b = a + z. Unique.
- a < b: b = a + z + 1. Unique. a ≠ 0: a = z + 1.
- a ≡ b (mod m) with m ≥ 1: a = q_1 m + r, b = q_2 m + r, r + 1 + z = m. Then (q_1, q_2, r, z) is unique.
- "c ≡ G (mod Q)" where c is meant as a residue: c < Q and c ≡ G as above. Then c itself is unique.
- |α − β| ≤ γ (cleared of denominators): two slacks, both unique.
- Disjunctions are never used. (The README treats x = 0 separately; we restrict to x ≥ 1, or apply everything to 2x + 1.)
- Products of wires by fixed powers (H^w, P^k, M^k, 2^{S+1}): the power is computed once in the frame as a residue mod Q or as an integer; payload terms only multiply by it.

With these conventions an unknown is called *determined* if, given the others in its gadget, it has exactly one value.

## 3. A separated system for an NP machine

Fix N_0 with time bound t(n) ≥ n, and put S = t(n) + n + 4, m = S² + 2S + 2 (word length after the shifts of R§6), I = 2^m − 1.

### 3.1 Frame

The frame consists of:

(a) n with 2^{n−1} ≤ x < 2^n (unique slacks), S, m and the powers 2^n, 2^S, 2^{S±1}, 2^m, 2^{m+S+2}, each with its power gadget (R§2) using the budget guard (i): V = x + κ.

(b) One copy of the inclusion frame of R§5 for word length m: U, M, w = 2U, k = w², Q = M^{2k}, T', P = T' + U (condition (A)); T, B, E = W_{U,B}(T) with the logarithm gadgets of R§3–4 (condition (B)); H with 2H ≡ P^w − 1 (mod Q), H < Q; the residues Hw ≡ H^w, Pk ≡ P^k, Mk ≡ M^k (mod Q); and the two frame sums Σ(1) = m and Σ(E) = 2^m − 1 of R§5 (C), (D), with their auxiliaries c, Y (residues) and slacks.

(c) The dominator Z := (Q + 1)·(2^{m+S+2} + 1)·(E + 1)·(M^k + 1)·(Hw + 1)·(Pk + 1)·(Mk + 1)·2^m, defined by an equation (Section 3.4 checks that it dominates).

Nothing in (a)–(c) depends on the machine N_0 except through t, hence S and m. The frame contains free choices: U, the set of rows (M), the bijection between rows and bit positions, T', T, B, the logarithm parameters (L, a in R Lemmas 4, 5), and the Pell indices of the power gadgets. Their number is μ_p(x). We never need to compute it.

### 3.2 Soundness of every valid frame

Let φ be a valid frame. Then, exactly as in R§5 (A)–(D) (the soundness arguments there use only frame conditions):
M is a product of distinct primes p ∈ (U, 2U), P ≡ p mod p^{2k} at each; E ≡ 2^{i_p} mod p^{2k} with 0 ≤ i_p < U; Σ(1) = m gives exactly m rows; Σ(E) = 2^m − 1 forces the labels 2^{i_p} to be 1, 2, …, 2^{m−1}, each once. Call i : rows → {0, …, m−1} the labelling; it is a bijection.

### 3.3 Inclusion payload: one gadget per inclusion, shared frame

For an inclusion a ⊆ b between payload words a, b < 2^m, the payload unknowns are s, s' (residues mod Q), the quotients in s² ≡ s, s s' ≡ s, and for each of the two sums Σ(sE) = a, Σ(s'E) = b the residue c, the unknown Y < M^k and the slacks.

**Lemma 3.1.** Fix a valid frame. For words a, b < 2^m: if a ⊄ b there is no payload; if a ⊆ b there is exactly one.

*Proof.* Idempotents mod Q = ∏ p^{2k}: s² ≡ s forces s ≡ 0 or 1 mod each p^{2k} (p^{2k} is a prime power, and s(s−1) ≡ 0 with s, s−1 coprime). So s is a residue determined by its row values s_p ∈ {0, 1}. By R Lemma 6 (whose proof uses only the frame structure of 3.2 and row values g_p = s_p 2^{i_p} < 2^U), Σ(sE) exists and equals Σ_p s_p 2^{i_p}. As i is a bijection onto {0, …, m − 1}, Σ(sE) = a holds iff s_p is the bit of a at position i_p, for every row p. So s is unique, and exists for every a < 2^m; likewise s'. Then s s' ≡ s (mod Q) holds iff, row by row, s_p s'_p = s_p, i.e. a ⊆ b. In Σ(G): c ≡ G·Hw (mod Q) with c < Q is unique; Y is unique by the proof of R Lemma 6 (Y·P^k ≡ c·M^k mod p^{2k} and P^k = p^k·(unit) determine Y mod p^k, hence mod M^k by CRT, and 0 ≤ Y < M^k); the remaining slacks are unique by Section 2. ∎

The point is that the frame does not depend on a, b, and the same frame serves every inclusion of the system.

### 3.4 Domination

Every payload unknown of 3.3 is bounded by a frame quantity: s, s', c < Q; Y < M^k; quotients of s² ≡ s and ss' ≡ s are < Q + 1; in c ≡ (sE)·Hw the quotient is ≤ sE·Hw/Q < E·Hw + 1; in Y·Pk ≡ c·Mk the quotients are < Pk + 1 and < Mk + 1; the slacks in (τ − 1)M^k < 2^w Y ≤ τM^k are ≤ τ M^k < 2^m M^k. The machine payload (3.5) consists of words < 2^{m+S+2} and slacks of linear relations among them. All are < Z. So (S3) holds.

### 3.5 Machine payload and the bijection with computations

Use the tableau of R§6 with this alphabet: # (left border), tape symbols a, and head symbols (a, q, τ) where q is a state and τ is a transition applicable in (q, a) if q is not halting, τ = stop if q is halting. Words X_σ ⊆ I, one per symbol, pairwise disjoint (inclusions u ⊆ I − v), adding up to I (an equation). The forbidden windows of R§6 are chosen so that, given row r, row r + 1 is determined in every cell except for the τ-component of the new head cell, which may be any transition applicable to its (q, a) (and must be stop when q is halting). Row 0 contains the input x as in R§6, with the head symbol in cell 1 carrying a free τ. Acceptance: X_acc ≥ 1, X_acc the sum of the words of accepting head symbols (one slack).

**Lemma 3.2.** The tableaux satisfying these conditions are in bijection with the accepting computations of N_0 on x.

*Proof.* A computation is the sequence of transitions it takes until it halts (within t(n) < S − 3 steps). Given a tableau, read off the τ in the head cell of each row until a halting state appears; the window rules make each row the successor configuration of the previous one under the recorded τ. After halting, τ = stop is forced and the window rules copy the row, so the tableau is determined by the computation. Conversely every accepting computation gives a tableau. Acceptance forces an accepting halting state to appear. ∎

The intermediate words of R§6 (z = u ∧ v, shifted words) are determined by their definitions (z ⊆ u, z ⊆ v, (u − z) ∧ (v − z) = 0 has the unique solution z = u ∧ v). Every inclusion is realised by 3.3 with the shared frame. So, given a valid frame, the payload solutions are in bijection with accepting computations: (S2) holds.

### 3.6 Existence of a frame (μ ≥ 1)

The completeness part of R§5 produces, for every n (here for word length m), a frame of Õ(m⁸) bits; the power gadgets with guard (i) produce frame unknowns of polynomial length for every polynomial witness budget. Choose p so that this frame, with its dominator Z, fits under 2^{p(ℓ(x))}; then μ_p(x) ≥ 1. (Choosing κ in the guard and p consistently is exactly as in R§2 (i).) ∎

**Proof of Result 1.** Let F = Fr ∧ Pay_{N_0} and F_1 = Fr ∧ Pay_{N_1} with N_1 deterministic, accepting every input, run with the same time bound t (it idles until time t; its tableau has the same shape). Both are separated with the same Fr (3.1–3.5). Lemma 1.1 with the same p gives #D_F = μ_p·f and #D_{F_1} = μ_p, and μ_p ≥ 1 by 3.6. ∎

## 4. Consequences (Results 2, 3)

- f = #D_F / #D_{F_1}: two oracle queries and a division. So #P ⊆ FP^{#D[2]}, and with Toda, PH ⊆ P^{#P} ⊆ P^{#D}.
- PP: L ∈ PP iff there are N_0 and a polynomial q with x ∈ L ⟺ f(x) > 2^{q(ℓ(x)) − 1} (machines with exactly 2^{q} computations). Multiply by μ_p(x) > 0: x ∈ L ⟺ #D_F(x) > 2^{q−1}·#D_{F_1}(x).
- Approximation: if A(x) ∈ [g/(1+ε), (1+ε) g] for g = #D_F and g = #D_{F_1}, the quotient approximates f within (1+ε)².
- Result 3: if f(x) ∈ {0, 1}, then #D_F(x) ∈ {0, μ_p(x)}.

## 5. Curves of genus ≥ 2 (Result 4)

Announced statement used: UniformMordellCountSharp.lean, clause `Count` = `UniformPoints (b ↦ ack 11 (b + 5))`: for every number field K and every smooth proper geometrically integral curve C/K of genus g ≥ 2, #C(K) ≤ ack(11, g + [K:Q] + 5). (L. Alpöge and coauthor, December 2026; full proof not yet public.) Here K = ℚ, so #C(ℚ) ≤ ack(11, g + 6).

Let F(x, y, z) be as in Result 4 and fix x. Let Γ be the reduced plane curve F(x, ·, ·) = 0, of degree ≤ δ. Count integer points (y, z) ∈ Γ (with or without the size bound; the bound only lowers the count).

(i) Points lying on an absolutely irreducible component that is not defined over ℚ: such a point is fixed by Galois, so it lies on two distinct conjugate components; by Bézout there are at most δ² such points.
(ii) Singular points of Γ: at most δ(δ − 1) (Bézout with a generic partial derivative, Γ reduced).
(iii) Nonsingular points on a component Γ_i defined over ℚ and absolutely irreducible: they map injectively to C_i(ℚ), where C_i is the smooth projective model of Γ_i, of genus g_i with 2 ≤ g_i ≤ (δ − 1)(δ − 2)/2 < δ². By `Count`, at most ack(11, g_i + 6) ≤ ack(11, δ² + 6) points (ack is monotone in its second argument). There are at most δ components.

Total: #D_F(x) ≤ δ·ack(11, δ² + 6) + δ² + δ(δ − 1) ≤ C(δ). ∎ (count bound)

Algorithm: the predicate "#D_F(x) ≥ j" is in NP for each fixed j ≤ C(δ) (guess j distinct pairs below the bound, verify). Binary search over j ∈ [0, C(δ)] uses ⌈log₂(C(δ) + 1)⌉ queries. So #D_F ∈ FP^{NP[O(1)]}.

Collapse: if #SAT ∈ FP^{#D_F} (polynomial-time Turing reduction), then #SAT ∈ FP^{FP^{NP}} = FP^{NP}, so P^{#P} ⊆ P^{NP}, and PH ⊆ P^{#P} (Toda) gives PH ⊆ P^{NP} = Δ₂^p. The same holds for any finite set of such families, and for quotients as in Result 1. ∎

Remark (what this says about Result 1). The polynomials F, F_1 of Result 1 have fibres of large dimension (many unknowns). Result 4 shows that this is necessary in the following sense: a two-unknown family whose fibres are curves of genus ≥ 2 has counts bounded by a constant, so it cannot play the role of F or F_1 unless PH collapses. The NP-hardness analogue (is RAT≥2 NP-hard?) remains open; for counting the announced uniform bound settles it.

## 6. Genus 0 (Result 5)

Pell: for x ≥ 2 the integer solutions of y² − (x² − 1)z² = 1 are ±(y_j, z_j) with y_j + z_j√(x²−1) = (x + √(x²−1))^j. Those with y < 2^{p(ℓ(x))}, y, z ≥ 0 have j < (p(ℓ(x)) + 1)/log₂ x + 1 and every such j occurs, so the count is ≍ p(ℓ(x))/log₂ x, unbounded in x. Lines y = z give 2^{p(ℓ(x))} solutions. So Result 4 fails in genus 0. (Genus 1 is not settled here: integral points on elliptic curves of growing rank can be numerous, and no polynomial or constant bound uniform in the curve is known or announced.)

## Self-check (adversarial)

- Could a valid frame admit payload for some accepting computations and not others? No: Lemma 3.1 applies to every a, b < 2^m and every valid frame, and the machine payload is a set of inclusions plus linear equations among words < 2^{m+S+2}.
- Could the witness bound cut off payload for some frames but not others? Excluded by the dominator (S3): any frame within the bound has Z within the bound, and all payload is < Z.
- Is the frame the same for F and F_1? Yes, Fr depends on x, t and κ only, and F_1 is run with the same t.
- Unknown count differs between F and F_1 (different alphabets): irrelevant, #D counts tuples of each system's own length; the bound p is common.
- The README's R§6 enlarges I for the shifted windows; we fixed m ≥ S² + 2S + 2 once, so all words share one frame.
- Weakest step: the window design of 3.5 (the README's device, here with τ = stop at halting states) and the claim that the README's soundness arguments for (A)–(D) use only frame conditions; both checked by hand against the README, not against the Lean files.
