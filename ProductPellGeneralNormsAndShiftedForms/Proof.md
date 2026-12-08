# Proofs

Informal written proofs, not independently audited. Notation follows the repository package
ProductPellNonLucasBranches (cited as [NL]; its Lemmas 1–4 and Theorems A–D), ProductPellNonLucasBadPrimes ([BP]) and
ProductPellArtinHypothesisFromAnnouncedERH ([ERH-H]; its Lemma 1.2 and Lemma 2.1). K = Q(√d), ε > 1 is the
fundamental solution of r² − dt² = 1, g = β + α√d, ' is the Galois conjugation σ of K, and G_ℓ is the cyclic norm-one
residue group of order ℓ − χ_D(ℓ).

"ERH" means the announced statement ExtendedRiemannHypothesis.lean: for every number field F, every zero of
(s − 1)ζ_F(s) with Re s > 0 lies on Re s = 1/2. Only this is used: GRH for ζ_L for finitely many explicit Galois
fields L, in the form required by Lagarias–Odlyzko.

## 1. General Pell norm (Theorem 1)

The integer solutions of r² − dt² = w (w ≠ 0) form finitely many computable orbits r + t√d = ±γᵢεᵏ, with
γᵢ ∈ Z[√d] of norm w (standard). On orbit i, with 2r = γᵢεᵏ + γᵢ′ε^{−k} and 2√d·t = γᵢεᵏ − γᵢ′ε^{−k}, one gets

  2√d·(αr + βt) = gγᵢ εᵏ − (gγᵢ)′ ε^{−k} = gγᵢ ε^{−k}(ε^{2k} − ωᵢ),  ωᵢ := (gγᵢ)′/(gγᵢ),  N(ωᵢ) = 1.

This is identity (0.1) of [NL] with g replaced by gᵢ := gγᵢ ∈ Z[√d]. Every step of [NL] uses g only through this
identity, through N(g) (which defines the good primes) and through the S-unit group for S = primes of N(g) (which
defines the saturation index I). So with good primes ℓ ∤ 2d·N(g)·w and (Sat) for 2dN(g)w, Lemma 1 and Theorems A, B,
C hold orbitwise, and so does Theorem D under (H) (with Remark 6 below), provided (NL) holds for gᵢ. The instance is
solvable iff some orbit (and some sign) is. If every orbit is non-Lucas, each is decided by the criterion, and (H)
holds under ERH by [ERH-H]. Removing (Sat) works verbatim as in [BP]: its λ-adic analysis uses only the shape
gε^{2k} − g′. ∎

Example: d = 2, w = −1, γ = 1 + √2, g = 3 + √2: gγ = 5 + 4√2 with N = −7, and (gγ) ≠ (gγ)′ since 7 splits, so the
orbit is non-Lucas.

## 2. Shifted forms c ≠ 0

Put n_k := αr + βt + c on orbit i, and write gᵢ = gγᵢ. Then 2√d·n_k·εᵏ = gᵢX² + 2c√d·X − gᵢ′ with X = εᵏ.

**Lemma 2.1.** Let Δ := dc² + gᵢgᵢ′ = dc² + wN(g), and let ρ± := (−c√d ± √Δ)/gᵢ ∈ L := K(√Δ). Then
gᵢX² + 2c√dX − gᵢ′ = gᵢ(X − ρ₊)(X − ρ₋). Call ℓ good if ℓ ∤ 2d·w·N(g)·Δ. For such ℓ and any prime λ | ℓ of L,
ℓ | n_k iff εᵏ ≡ ρ₊ or εᵏ ≡ ρ₋ (mod λ).

*Proof.* The sum of the roots is −2c√d/gᵢ, and the product is (dc² − Δ)/gᵢ² = −gᵢgᵢ′/gᵢ² = −gᵢ′/gᵢ. Then 2√d, εᵏ
and gᵢ are λ-units, n_k ∈ Z, and O_L/λ is a field. ∎

**Theorem 2.** Suppose Δ = e² with e ∈ Z (e = 0 allowed). Then ρ± ∈ K and ρ±·ρ±′ = (e² − dc²)/N(gᵢ) = 1. Assume
(NL2): neither ρ₊ nor ρ₋ is a unit. Define C±(k) exactly as C(k) in [NL], with δ_k := ω ε^{−2k} replaced by
δ_k^± := ρ± ε^{−k}. Then:
(a) solvable ⇒ some admissible k has a ∈ ±⟨C₊(k) ∪ C₋(k)⟩ (PROVED);
(b) C±(k) depends only on k mod 2^{e₀}, and is computable (PROVED);
(c) under (H), and hence under ERH, condition (a) is sufficient (CONDITIONAL).

*Proof.* (a) As in [NL] Theorem A: every prime ℓ | p divides n_k, so by Lemma 2.1 δ_k^s = 1 in G_ℓ for some sign
s, and in particular its 2-component is trivial.
(b) [NL] Lemma 2 holds for any norm-one δ. Lemma 3 needs only that ε and ρ± are multiplicatively independent, which
(NL2) gives (a non-unit power is never ±εᵇ). The cocycle now reads κ_δ = κ_ρ − kκ_ε, so the periodicity is in k
rather than 2k. The rest of Theorem B is unchanged.
(c) [NL] Theorem D with target ρ_{sᵢ} at ℓᵢ. Lemma 4 is applied to W = ⟨ε, ρ₊, ρ₋⟩ (rank ≤ 3). Its Kummer step is
written for a basis of the q-saturation of any finite rank, and the 2-parts are fixed by membership in C_{sᵢ}(k*).
At odd q ∉ Q′ where ε generates the q-Sylow subgroup, (ρ_{sᵢ})_q ∈ ⟨ε_q⟩ gives a class of k modulo q^{v}. The Chinese
remainder step is unchanged. ∎

Example with (NL2): d = 2, g = 19 + 11√2 (N(g) = 119 = 7·17), c = −1, w = 1. Then Δ = 2 + 119 = 121, and
ρ₊ = (11 + √2)/g, ρ₋ = −(11 − √2)/g. The ideal (11 − √2) = (3 + √2)(5 − 2√2) is associate neither to g = (3 + √2)(5 + 2√2)
nor to g′, so neither root is a unit. If a root is a unit then ρ = ±εʲ (or a Lucas-type unit): a root ±εʲ means some
Pell point has αr + βt + c = 0, which is excluded since pq ≠ 0. Other unit roots, e.g. ρ₋ = −1 for
pq = r + 3t + 1, d = 2, are the Lucas-type case and are not treated here.

**Theorem 3 (unconditional).** If Δ ≠ 0 is not a rational square, every good prime ℓ dividing some n_k splits in
F := Q(√Δ). Hence, if (Sat) holds for 2dwN(g)Δ, solvability implies a ∈ ±⟨classes mod m of primes split in F⟩, and
likewise for b. If m is divisible by the conductor of F, this is a residue-character condition on a and b.

*Proof.* First let F ≠ K, so L is biquadratic, with σ fixing √Δ and negating √d, and τ fixing √d and negating √Δ.
Then σ(ρ₊)·ρ₊ = 1 is the identity above, and τ(ρ₊) = ρ₋. Let λ | ℓ in L, with ℓ inert in F.

(i) ℓ split in K. The Frobenius is τ, and εᵏ lies in the τ-fixed residue field F_ℓ. From εᵏ ≡ ρ₊ we get ρ₊ ≡ ρ₋,
i.e. 2√Δ/gᵢ ≡ 0, so ℓ | 4Δ. This contradicts goodness. The same holds for ρ₋.

(ii) ℓ inert in K. The Frobenius is στ, and the residue field is F_{ℓ²}. Since εᵏ has norm one, εᵏ ≡ ρ₊ forces
ρ₊·στ(ρ₊) = ρ₊σ(ρ₋) ≡ 1. Now ρ₊σ(ρ₋) = −(√Δ − c√d)²/N(gᵢ). Expanding with Δ = dc² + N(gᵢ), the congruence becomes
c√(dΔ) ≡ Δ. Squaring gives Δ(dc² − Δ) = −ΔN(gᵢ) ≡ 0, so ℓ | ΔN(gᵢ). This contradicts goodness. ρ₋ is symmetric.

If F = K (Δ = de²), let ℓ be inert in K. Then ρ₊^{ℓ+1} = ρ₊σ(ρ₊) = −d(e − c)²/N(gᵢ) = −(e − c)/(e + c), using
N(gᵢ) = d(e² − c²). This is ≡ 1 only if ℓ | 2e, i.e. ℓ | Δ. ∎

Example. Take d = 2, g = 1, c = 1, w = 1, so pq = t + 1 and Δ = 3. The bad primes are 2 and 3. Every good prime
dividing t_k + 1 satisfies (3/ℓ) = 1, i.e. ℓ ≡ ±1 (mod 12); for instance 13, 71 = t₃ + 1, 409, 11 | t₋₂ + 1 and
23 | t₋₃ + 1. Consider (p, q, r, t) ≡ (5, 5, 1, 0) mod 12. It is congruence-consistent: (1, 0) is a Pell point and
pq ≡ 1 ≡ t + 1. But p must be ± a product of primes ≡ ±1 mod 12, so p ≡ ±1 ≢ 5. Hence the instance is unsolvable.

## 3. Explicit (H) under ERH (Theorem 4)

Setting of (H) and [ERH-H]: M ⊇ K is finite Galois over Q, C ⊂ Gal(M/Q) is a conjugacy-stable set, and Q′ contains
every odd prime that divides [M:Q], ramifies in M, or is a prime q for which ε is a q-th power in K. Further notation:
- n_M = [M:Q], δ = |C|/n_M;
- M^ab is the maximal abelian subfield of M, with conductor f, and C̄ is the image of C in Gal(M^ab/Q);
- κ := |C̄|·n_M/(|C|·[M^ab:Q]) ≤ [M:M^ab];
- R := rad(d_M) (d | d_M since K ⊆ M).

Call ℓ admissible if it is good, unramified in M, has Frob_ℓ ∈ C, and for every odd prime q ∉ Q′ with q | |G_ℓ|,
ε is not a q-th power in G_ℓ.

**Theorem 4.** Assume ERH. There is an absolute constant C such that an admissible ℓ exists with
log ℓ ≤ C(κ·log(3 + n_M + log R + log ε) + log f).

*Proof.* Count primes ℓ ∈ (x/2, x]. Write T(x) for the number with Frob ∈ C, and B for the number of those that fail
admissibility. Every prime q with q | |G_ℓ| has q ≤ x + 1.

Inputs:
- [ERH-H] Lemma 1.2: for good ℓ ≠ q, unramified, the bad event at q ∉ Q′ is Frob_ℓ ∈ {1, c_q} in
  K_q := K(ζ_q, ε^{1/q}).
- [ERH-H] Lemma 2.1: K_q is linearly disjoint from M over K, and [K_q:K] = q(q − 1). So the bad set
  B_q ⊂ Gal(MK_q/Q) has |B_q| ≤ 2|C| and density ≤ 2δ/(q(q − 1)).
- Lagarias–Odlyzko under GRH for ζ_L: |π_D(x) − (|D|/n_L) li x| ≤ c₁((|D|/n_L)x^{1/2} log(d_L x^{n_L}) + log d_L).
- Serre's bound log d_L ≤ n_L log(n_L·rad d_L).

Together these give an error ≤ 2c₁|D| x^{1/2} Λ, where Λ := log x + log(n_L·rad d_L).

Main term. Since li x − li(x/2) ≥ x/(2 log x), we have T(x) ≥ 0.99·δx/(2 log x) once x^{1/2} ≥ 400c₁·n_M·Λ·log x.

Range (a), q ≤ y. Apply Lagarias–Odlyzko in MK_q, of degree n_M·q(q − 1) and radical ≤ Rq:
Σ_q π_{B_q} ≤ (Σ_{q≥3} 2/(q(q − 1)))·1.01·δx/(2 log x) + 4c₁|C| x^{1/2}·2Λ·y.
The first coefficient is ≤ 0.64 (terms q = 3, 5, 7, 11, 13 explicitly, tail ≤ 2/16). The second term is
≤ 0.05·δx/(2 log x) for y := x^{1/2}/(640c₁·n_M·Λ·log x).

Range (b), y < q ≤ z. Here use only the abelian layer. Frob_ℓ ∈ C forces ℓ into
|C̄|·φ(f)/[M^ab:Q] classes modulo f, and χ_D(ℓ) is fixed by the class since K ⊆ M^ab. Then q | |G_ℓ| is one further
class modulo q, and (q, f) = 1. By Montgomery–Vaughan, with fz ≤ x^{3/4}, the count is
≤ Σ_q 2|C̄|x/([M^ab:Q](q − 1)·(log x)/4) = 8κδ(x/log x)·Σ_q 1/(q − 1).
By Mertens with y ≥ x^{1/3}, this is ≤ 8κδ(x/log x)·4 log(z/y)/log x. It is ≤ 0.05·δx/(2 log x) once
log x ≥ 1280κ·log(z/y).

Range (c), q > z. Here ord(ε mod λ) ≤ |G_ℓ|/q < J := 2x/z, so ℓ divides N(εʲ − 1) ≠ 0 for some j < J. Since
|N(εʲ − 1)| ≤ 2εʲ, the count is ≤ Σ_{j<J} log(2εʲ)/log(x/2) ≤ 1.1·J² log ε/log x. This is ≤ 0.05·δx/(2 log x) for
z := x^{1/2}(176·n_M·log ε/|C|)^{1/2}.

Excluded primes (bad, ramified, ℓ = q) number O(log(d_M·N(g)))/log x, which is ≤ 0.05·δx/(2 log x).

Total. Admissible primes number ≥ (0.99 − 0.64·1.01 − 0.2)·δx/(2 log x) > 0.

All conditions hold when log x ≥ C(κ log(3 + n_M + log R + log ε) + log f), since
log(z/y) = O(log n_M + log log ε + log Λ + log log x). ∎

Remarks.
- For M = Q(√d), C = {τ} and bounded κ, this gives ℓ ≤ (log ε)^{O(1)}·d^{O(1)}. Since log ε ≪ √d·log d, the bound
  is polynomial in d.
- Only range (a) uses ERH, applied to the non-abelian fields MK_q. The Lean-verified Dirichlet GRH would control
  only the abelian classes of range (b), where unconditional Brun–Titchmarsh already suffices.

**Corollary 5.** Assume ERH. Run the sufficiency construction of [NL] Theorem D, with the following change. At step i,
instead of adjoining Kummer roots for the odd primes q dividing the earlier orders R_j, impose the abelian condition
ℓᵢ ≢ χ_D(ℓᵢ) (mod q) for all q in the closure W_i of those primes under q ↦ odd prime factors of q − 1. Here:
- each such q is unramified in the field M′ of Lemma 4, so Q(ζ_q) ∩ M′ = Q and the condition is compatible;
- κ is unchanged;
- n_{M_i} ≤ n_{M′}·W_i, with log W_i ≤ (Σ_{j<i} log ℓ_j)²/log 2 (a Pratt-tree bound);
- the R_i are automatically pairwise coprime outside Q₁.

Theorem 4 then gives Lᵢ := log ℓᵢ ≤ A + Bκ′(Σ_{j<i} Lⱼ)². So S_h := Σ Lⱼ satisfies log S_h ≤ 2^h·log(5Bκ′A).
The constructed index satisfies log|k| ≤ log P + 2S_h, and the solution has log log height ≤ log P + 2S_h + log log ε
+ O(1). This bound is explicit. Here h ≤ λ(m) is the number of prime factors of p used. ∎ (crude)

## 4. Remark 6 (bookkeeping correction)

In [NL] Theorem D, M′ is obtained by adjoining q-power roots of unity for q ∈ Q^{(i)} ∪ Q₂. This makes the odd primes
of q − 1 divide [M′:Q]. They need not lie in Q′, which (H) requires (they are needed for the disjointness of K_r from
M′). Fix: replace Q₂ by its closure under q ↦ odd prime factors of q − 1. This set is finite, because the primes
strictly decrease. Lemma 4 treats the added primes like the rest of Q₂. The theorem and its ERH-conditional status
are unchanged; only the finite set grows.

## 5. Observation 7 (where GRH does not enter)

- One-index Pell-exponential equations P(n, X_n, Y_n) = 0 reduce, on residue classes of n, to Laurent polynomials in
  εⁿ. Their finitely many roots are checked directly.
- Linear recurrences with all roots in a rank-one group are decided the same way. Skolem's exponential local-global
  principle in rank one is unconditional (Bartolome–Bilu–Luca 2013).
- The thresholds ν_exp and μ of PellExponentialLinksOverPolynomialRings come from definability or undecidability
  reductions. No GRH-type statement changes them.

The project's only GRH-sensitive Pell questions are prime-divisor distributions in Frobenius classes: (H), Theorems
2(c), 4 and 5, and the open sufficiency question in the Theorem 3 case.
