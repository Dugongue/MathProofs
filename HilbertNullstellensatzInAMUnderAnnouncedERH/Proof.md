# Hilbert's Nullstellensatz in AM: exactly which Riemann hypothesis is used

Notation. HN: given s polynomials f_1, ..., f_s ∈ Z[x_1, ..., x_n] (sparse encoding, degrees ≤ d, coefficients of bit size ≤ L), decide whether they have a common zero in C (equivalently in Q̄). R_S is the set of primes p such that the system S is solvable in F_p. For a number field K, ζ_K is its Dedekind zeta function.

Two inputs, never conflated:

- **(D)** GRH for Dirichlet L-functions and RH, Lean-verified (L. Alpöge with Claude, Nov 2026): for every Dirichlet character χ, every zero of L(s, χ) with 0 < Re s < 1 has Re s = 1/2. Not human-checked.
- **(E)** The announced statement ExtendedRiemannHypothesis (L. Alpöge and coauthor, Dec 2026, statement released without proof): for every number field F there is an entire Z with Z(s) = (s − 1)ζ_F(s) for Re s > 1, and every zero of Z with Re s > 0 has Re s = 1/2.

Fidelity of (E). (E) asserts entire continuation of (s − 1)ζ_F and the location of all zeros in Re s > 0. Removing the factor s − 1 only removes the pole; s = 1 is not a zero of Z (the residue is positive), so every zero of ζ_F in 0 < Re s < 1 is a zero of Z, hence on Re s = 1/2. The functional equation and Hadamard factorisation of the completed zeta function, which the explicit formula also needs, are classical (Hecke) and are not part of (E). (E) says nothing about Artin, Hecke, elliptic or automorphic L-functions as such. Nothing below needs them.

---

## 1. Koiran's theorem uses ζ_K for one non-Galois field K

**Theorem 1.1 (Koiran 1996; KNOWN, restated).** Assume GRH for ζ_K for every number field K. Then HN ∈ AM, and in fact HN ∈ RP^NP ⊆ Σ₂^p ∩ Π₂^p.

**Where the hypothesis enters (checked against the paper).** The proof has two sides.

- *Unsatisfiable side (unconditional).* By the effective Nullstellensatz (Kollár; Krick–Pardo), a = Σ g_i f_i with 0 ≠ a ∈ Z of bit size d^{O(n)} s (log s + L). So R_S ⊆ {p : p | a}, and |R_S| ≤ d^{O(n)} s (log s + L) =: A (Koiran, Thm 5).
- *Satisfiable side (the only use of GRH).* Some solution has coordinates in a field K = Q(r), where the primitive element r has an irreducible minimal polynomial R ∈ Z[X] of degree ≤ 2^{(n log d)^{c}} and coefficients of bit size ≤ L·2^{(n log d)^{c}} (Koiran, Thms 4 and 7). If R has a root mod p and p does not divide a fixed denominator, then S is solvable mod p (Lemma 3). The count needed is Koiran's Corollary 1:

  π_R(x) ≥ (1/deg R)·[π(x) − log|Δ_R| − c·x^{1/2} log(x^{deg R} |Δ_R|)],

  where π_R(x) counts primes p ≤ x at which R has a root, and Δ_R = disc(R). This comes from Theorem 9 there (Adleman–Odlyzko, Weinberger): Σ'_{p ≤ x}(1 − W(p)) = O(x^{1/2} log(x^{deg R} |Δ_R|)), where W(p) is the number of roots of R mod p. For p ∤ Δ_R, W(p) equals the number of degree-one prime ideals of O_K above p, since the index [O_K : Z[r]] divides the square root of Δ_R. So Σ'_{p ≤ x} W(p) is the degree-one part of the prime ideal counting function π_K(x), up to O(deg R·x^{1/2}) prime ideals of higher degree and O(log|Δ_R|) ramified ones. The estimate is therefore exactly the effective prime ideal theorem for the single field K = Q[X]/(R), which needs GRH for ζ_K only (Lagarias–Odlyzko 1977, the case of the trivial class with L = K). Neither the Galois closure of K nor any Artin L-function is involved.

The two sides combine: x_0 = L²·2^{(n log d)^{c}} has polynomially many bits, and π_S(x_0) ≥ B ≥ 8A(log A + 3) in the satisfiable case against π_S(x_0) ≤ A otherwise. Goldwasser–Sipser / Stockmeyer approximate counting of the NP set {p ≤ x_0 prime : S solvable mod p} then gives the AM protocol and the RP^NP algorithm.

**Corollary 1.2 (KNOWN-IMPLICATION; CONDITIONAL on (E)).** HN ∈ AM ∩ RP^NP is now conditional only on the announced ExtendedRiemannHypothesis, and only through its instances F = Q[X]/(R) of degree ≤ 2^{(n log d)^{O(1)}}. Artin holomorphy is not used.

*Proof.* (E) for F = K, together with the fidelity remark above, gives GRH for ζ_K. Nothing else in Koiran's proof is conditional. ∎

**Corollary 1.3 (KNOWN-IMPLICATION; CONDITIONAL on (E)).** The following are, by their published proofs, conditional on GRH only through Koiran's HN ∈ AM, or through its parametric form, and hence only on (E).

1. DIM, deciding dim V(S) ≥ k, is in AM (Koiran 1997, via a randomized reduction to HN).
2. HNP, the parametric Nullstellensatz with coefficients in Q(y), is in AM (Ait El Manssour–Balaji–Nosan–Shirmohammadi–Worrell 2024, via a randomized reduction to HN).
3. Tensor rank over C, the question rank ≤ r, is in AM ⊆ Π₂^p. It is an HN instance; the consequence of Koiran's theorem is noted by Schaefer–Štefankovič.
4. Vanishing of Schubert coefficients, {c^w_{u,v} = 0}, is in coAM (Pak–Robichaux, arXiv:2412.02064, via HNP). The companion AM membership (Pak–Robichaux, arXiv:2504.03004) also assumes GRH; we did not check its route. If its route is through HN/HNP, as the lifted formulations suggest, it transfers too, and the problem is in AM ∩ coAM under (E).

**Corollary 1.4 (KNOWN-IMPLICATION; CONDITIONAL on (E)).**
(a) HN ∈ AM ⊆ Π₂^p.
(b) If HN is coNP-hard then PH = AM. Indeed coNP ⊆ AM then follows, and Boppana–Håstad–Zachos apply.
(c) HN ∉ coAM unless PH collapses, because HN is NP-hard (3-colourability reduces to it).
(d) Under a derandomization hypothesis (Klivans–van Melkebeek; Miltersen–Vinodchandran: NE ∩ coNE needs nondeterministic circuits of size 2^{εn}), AM = NP. HN is then NP-complete.
The unconditional baseline is HN ∈ CH (Andrews–Garg–Schost, arXiv:2602.17904, 2026), improving PSPACE. No unconditional placement of HN in PH is known.

---

## 2. What the Lean-verified Dirichlet statement alone gives

(D) gives ERH for ζ_K exactly when this follows from Dirichlet L-functions. That holds for abelian K, since ζ_K = ∏_{χ ∈ X(K)} L(s, χ*), the product over the primitive Dirichlet characters attached to K (conductor–discriminant formula). Koiran's fields K = Q(r) are in general S_m-extensions, so (D) does not cover them. The satisfiable side, however, needs ERH only for the one field that carries the chosen solution. This gives a promise version.

**Definition.** ABELIAN-HN₀ is the promise problem with:
- *YES:* S has finitely many solutions in C, and at least one of them has all coordinates in Q^ab.
- *NO:* S has no solution in C.

**Theorem 2.1 (CONDITIONAL on (D), Lean-verified Dirichlet GRH only).** ABELIAN-HN₀ ∈ promise-AM (indeed promise-RP^NP), and ABELIAN-HN₀ is NP-hard.

*Proof.*

*NO side.* Unchanged and unconditional: |R_S| ≤ A.

*YES side.* Let z ∈ (Q^ab)^n be a solution. Because the solution set is finite, Koiran's Lemma 2 applies to every solution, not just to some solution. Each coordinate z_i is a root of one of the polynomials P_{ij} from quantifier elimination, with degree ≤ 2^{(n log d)^{c_1}} and height ≤ L·2^{(n log d)^{c_2}}. Koiran's Theorem 4 (primitive element with small integer multipliers, Mignotte bounds on factors) gives r = Σ λ_i z_i, with an irreducible R ∈ Z[X] and polynomials Q_i, a, of the same size class. Here Q(r) = Q(z_1, ..., z_n) ⊆ Q^ab, so K = Q(r) is abelian.

By the conductor–discriminant formula, ζ_K(s) = ∏_χ L(s, χ*), with χ* running over the primitive characters of conductor dividing the conductor of K. By (D), applied to the primitive χ* and to the trivial character (RH), every zero of ζ_K in 0 < Re s < 1 lies on Re s = 1/2. That is GRH for ζ_K. Koiran's Corollary 1 and Theorem 8 then hold verbatim for this K, with the same x_0, A and B, since they depend only on deg R, log|Δ_R| and log|a|. So π_S(x_0) ≥ B.

The protocol is Koiran's, unchanged. On the promise, the gap A versus B holds, so the protocol is correct.

*NP-hardness.* A graph G maps to the system {x_v³ = 1 for v ∈ V; x_u² + x_u x_v + x_v² = 0 for uv ∈ E}. The solutions are exactly the proper 3-colourings by cube roots of unity, so there are finitely many and all lie in Q(ζ_3) ⊆ Q^ab. A 3-colourable G gives a YES instance and a non-3-colourable G a NO instance. ∎

*Weakest step.* Uniformity of Koiran's Lemma 2 over all solutions of a zero-dimensional system: it bounds every element of every projection S_i, not just some element. We checked this in the source; it is immediate from the quantifier-free description of a finite projection. The effective constant in the GRH prime ideal theorem must also be explicit. It is (Lagarias–Odlyzko, Oesterlé); Koiran needs only some absolute constant c fixed in advance.

**Remark 2.2 (what is not claimed).**
- We do not claim ABELIAN-HN₀ ∈ NP. An abelian solution may need conductor up to |Δ_R|, which has exponentially many bits.
- Unconditional prime counting in progressions to such moduli (Siegel–Walfisz range) needs x ≥ exp(q^{ε}). That is far beyond polynomially many bits, so (D) is genuinely used.
- Extending to positive-dimensional S with an isolated abelian solution would need height bounds for isolated points (arithmetic Bézout, Krick–Pardo–Sombra). We expect this to go through but have not checked it.
- Dropping "abelian" needs ERH for ζ_K with non-abelian K, that is (E). No reduction of the general case to abelian fields exists inside this argument: x³ − 2 has no root in Q^ab, so V(Q^ab) can be empty while V(C) is not.

**Remark 2.3 (graded form).** For any class 𝒢 of finite groups, if GRH is known for ζ_K whenever Gal(K̃/Q) ∈ 𝒢, the same proof puts the promise problem "finitely many solutions, one of them generating a field with Galois closure in 𝒢" versus "no solution" in promise-AM. With (D), 𝒢 = abelian. With (E), 𝒢 = all groups, and the promise disappears (Corollary 1.2).

---

## 3. Status summary

| Statement | Status |
|---|---|
| Koiran's HN ∈ AM uses GRH only for ζ_{Q[X]/(R)}, one non-Galois field per instance | KNOWN (checked in the source) |
| HN, DIM, HNP, tensor rank over C ∈ AM; Schubert vanishing ∈ coAM | KNOWN-IMPLICATION, CONDITIONAL on (E) only |
| HN coNP-hard ⇒ PH = AM; HN ∉ coAM unless PH collapses | KNOWN-IMPLICATION, CONDITIONAL on (E) |
| ABELIAN-HN₀ is NP-hard and in promise-AM | PROVED here, CONDITIONAL on (D) (Lean-verified Dirichlet GRH) |
| HN ∈ AM from (D) alone | OPEN; this argument cannot give it (non-abelian K) |
| HN ∈ PH unconditionally | OPEN (unconditional bound: CH) |
