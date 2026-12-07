# Product × Pell: the reciprocity obstruction is Brauer–Manin, and a complete decision for a family

Informal written proofs, self-checked, not independently audited. No computation is used in any proof.

Status labels: PROVED-informal / OPEN / QUOTED.

## 0. Setting

H_3 asks whether a linear system over Z with three product constraints l·l' = l'' (integer affine forms) has an
integer solution. Folders ThreeProductSystemsStrata and ThreeProductGenusOneCurves reduce the open part of H_3 to
exact-rank-2 strata, among them the **product × Pell** stratum pq = L(r,t) + c, r² − dt² = up + vq + w with
congruence conditions. Folder ProductPellReciprocityObstruction showed that the instance

 I(a, m): p·q = r, r² − 2t² = 1, 4 | t, p ≡ a (mod m)    (8 | m, gcd(a,m) = 1, a ≡ ±3 mod 8)

is solvable modulo every integer and over R but has no integer solution, and left open (1) whether this is a
Brauer–Manin obstruction and (2) whether reciprocity, size and congruences are complete on the stratum.

Here: (1) yes, it is an integral Brauer–Manin obstruction given by three explicit quaternion algebras (Theorem A);
(2) for the whole family P(a, m, e) below we give the exact solvability criterion (Theorem B), which sharpens the
obstruction from mod 8 to mod 2^{e+2}; the mod-8 part is Brauer–Manin, the finer part is OPEN as to its Brauer–Manin
nature.

Notation. ε = 3 + 2√2, η = 1 + √2 (so ε = η², N(η) = −1, η' = 1 − √2 = −η^{-1}). The integer solutions of
r² − 2t² = 1 are (r, t) = ±(r_k, t_k), r_k + t_k√2 = ε^k, k ∈ Z (QUOTED, standard). Hilbert symbols (x, y)_v ∈ {±1};
inv_v of a quaternion algebra (x, y) at a point is 0 or 1/2 accordingly.

## 1. Theorem A: the obstruction is integral Brauer–Manin

Let S ⊂ A³ be the surface p²q² − 2t² = 1 over Q (eliminate r = pq). It is smooth (the gradient (2pq², 2p²q, −4t)
vanishes only where t = pq = 0, not on S) and irreducible (2t² = p²q² − 1 with p²q² − 1 not a square). Let 𝒳 be the
integral model with unknowns p_1, q, t_1, p = a + m p_1, t = 4t_1; 𝒳_Q ≅ S, and 𝒳(Z) is the set of solutions of
I(a, m). For a place v put 𝒳(Z_v) = {(p,q,t) ∈ Z_v³ on S : p ≡ a (m), 4 | t} (for v = ∞: S(R)).

Write r = pq. Define, in Br(Q(S)),

 α = (r + 1, p),  β = (−1, r + 1),  γ = (−2, p).

**Lemma A1.** α, β, γ lie in Br(S). **PROVED-informal.**

*Proof.* By purity on the smooth surface S it suffices that the residues along every prime divisor vanish. Only
divisors where p or r + 1 has nonzero valuation matter.

- D = {p = 0} = {p = 0, 2t² = −1}: irreducible, ≅ A¹ over Q(√−2) (coordinate q). Along D, ∂F/∂t = −4t ≠ 0, so p is a
  uniformizer. r + 1 = 1 on D. Residues along D: of α, (r+1)|_D = 1; of β, none (r + 1 is a unit); of γ, −2, which is a
  square in Q(√−2) ⊆ κ(D).
- E = {r + 1 = 0}: on S, r + 1 = 0 forces 2t² = r² − 1 = 0, so E = {pq = −1, t = 0} ≅ G_m, and p, q are units there.
  Near E, (q, t) are local coordinates (∂F/∂p = 2pq² ≠ 0) and t is a uniformizer. From (r+1)(r−1) = 2t² and r − 1 = −2
  on E, v_E(r + 1) = 2. Tame symbols: of α, p^{−2}|_E, a square; of β, (−1)^2 = 1; γ has no valuation along E.
No other divisor carries a zero or pole of p or r + 1. □

**Lemma A2 (local invariants).** Let x_v ∈ 𝒳(Z_v). Then:
(i) v = ℓ odd: inv_ℓ α(x) = inv_ℓ β(x) = inv_ℓ γ(x) = 0;
(ii) v = ∞, with E := [r < 0], P := [p < 0] (Iverson brackets, values in Z/2): 2·inv_∞ of α, β, γ equal EP, E, P;
(iii) v = 2, with F := [r ≡ −1 (mod 16)] and c := [a ≡ 5 (mod 8)] (so p ≡ 3 + 2c mod 8): 2·inv_2 of α, β, γ equal
 1 − Fc, F, c.
**PROVED-informal.**

*Proof.* Evaluation of an element of Br(S) is locally constant on S(Q_v), and 𝒳(Z_v) is open in S(Q_v). The points
with pqt ≠ 0 are dense in 𝒳(Z_v) (a regular function vanishing on a nonempty v-adic open subset of a smooth
irreducible variety vanishes identically). So we may assume pqt ≠ 0; then r ≠ 0, r² = 1 + 2t² > 1, r ≠ ±1, and all
three algebras are evaluated by Hilbert symbols of the displayed entries.

(i) ℓ odd. For y = ℓ^i y_0, z = ℓ^j z_0 (units y_0, z_0): (y, z)_ℓ = (−1)^{ij(ℓ−1)/2}(y_0/ℓ)^j(z_0/ℓ)^i.
- If ℓ | r + 1 then ℓ ∤ r − 1 (they differ by 2), so v_ℓ(r + 1) = v_ℓ(2t²) = 2v_ℓ(t) is even.
- α: if ℓ ∤ p, (r+1, p)_ℓ = (p/ℓ)^{v(r+1)} = 1 (even exponent). If ℓ | p, then ℓ | r, r + 1 ≡ 1 is a unit square mod ℓ,
  so (r+1, p)_ℓ = ((r+1)/ℓ)^{v(p)} = 1.
- β: (−1, r+1)_ℓ = (−1/ℓ)^{v(r+1)} = 1 (even exponent).
- γ: if ℓ | p then ℓ | r, so 2t² ≡ −1 and (2t)² ≡ −2 (mod ℓ): −2 is a square and (−2, p)_ℓ = 1; if ℓ ∤ p it is 1.
(ii) ∞: (y, z)_∞ = −1 iff y, z < 0; r + 1 < 0 iff r < 0 since |r| > 1.
(iii) v = 2: p ≡ a (mod 8) is an odd unit, so q = r/p and r are odd. 16 | t² gives r² ≡ 1 (mod 32), hence r ≡ ±1
(mod 16). If r ≡ 1 (16): r + 1 = 2u with u ≡ 1 (mod 8), a 2-adic square, so r + 1 ≡ 2 mod squares. If r ≡ −1 (16):
r − 1 = −2u', u' ≡ 1 (mod 8), and r + 1 = 2t²/(r − 1) ≡ −1 mod squares. Using (2, p)_2 = −1 for p ≡ ±3 (mod 8),
(−1, p)_2 = −1 iff p ≡ 3 (mod 4), (−1, 2)_2 = 1, (−1, −1)_2 = −1:
- α: F = 0 gives (2, p)_2 = −1; F = 1 gives (−1, p)_2, which is −1 iff p ≡ 3 (8), i.e. c = 0. So 2·inv = 1 − Fc.
- β: (−1, 2)_2 = 1 if F = 0, (−1, −1)_2 = −1 if F = 1. So 2·inv = F.
- γ: (−2, 3)_2 = (−1,3)_2(2,3)_2 = 1, (−2, 5)_2 = (−1,5)_2(2,5)_2 = −1. So 2·inv = c. □

**Theorem A.** Let 8 | m, gcd(a, m) = 1, a ≡ ±3 (mod 8). Then 𝒳(A_Z) := ∏_v 𝒳(Z_v) ≠ ∅, but no point of 𝒳(A_Z) is
orthogonal to the subgroup ⟨α, β, γ⟩ ⊆ Br(𝒳_Q): 𝒳(A_Z)^{Br} = ∅. So the failure of the integral Hasse principle for
I(a, m) is an integral Brauer–Manin obstruction in the sense of Colliot-Thélène–Xu. **PROVED-informal.**

*Proof.* Nonempty: at ℓ ∤ m take p = q = 1, t = 0; at ℓ | m (including 2) take p = a, q = a^{−1}, t = 0 (a is a unit
at every ℓ | m); at ∞ any real point. Orthogonality to ⟨α, β, γ⟩ means the three sums of invariants vanish. By Lemma
A2 these sums are (in Z/2): β: E + F = 0; γ: P + c = 0; α: EP + 1 − Fc = 0. Substituting E = F and P = c into the
third gives Fc + 1 − Fc = 1 ≠ 0. □

Remarks. (1) Neither γ nor β alone obstructs (the real place absorbs them); the obstruction needs α, which couples the
torus coordinate r + 1 with the factor p. β encodes the global link "sign of r ↔ r mod 16" (from |r| = 4a² + 1), γ
the local condition "p | r ⇒ −2 is a square". (2) α is the pull-back of the μ_2-descent on the Pell torus
(r + 1 = 2·square on integral points) paired with p; on the descended torsor r = 1 + z² = 2x² − 1 the algebra (2, p)
itself becomes unramified, which is the original reciprocity proof. (3) We did not decide whether α is algebraic
(split by Q̄) or transcendental; Theorem A does not need it.

## 2. Prime divisors of the Pell sequence by 2-adic level

**Lemma B1.** For k ≠ 0, v_2(t_k) = v_2(k) + 1. **PROVED-informal.**

*Proof.* t_{−k} = −t_k. From (r_k + t_k√2)(3 + 2√2): t_{k+1} = 2r_k + 3t_k with r_k odd, so for odd k, t_k ≡ 2 (mod 4)
(t_1 = 2, and t mod 4 alternates 2, 0). Doubling: t_{2k} = 2r_kt_k with r_k odd. Induct on v_2(k). □

**Lemma B2.** Let ℓ be an odd prime, ℓ | r_k, j := v_2(k). Then the order of η in (Z[√2]/λ)^* (λ a prime over ℓ) has
2-adic valuation exactly j + 3, and: if j ≥ 1 then ℓ ≡ 1 (mod 2^{j+3}); if j = 0 then ℓ ≡ 3 (mod 8) or
ℓ ≡ 1 (mod 8). Primes ℓ ≡ 5, 7 (mod 8) never divide any r_k. Conversely every prime ℓ ≡ 3 (mod 8) divides r_k for
some odd k. **PROVED-informal.**

*Proof.* 2r_k = ε^k + ε^{−k}, so ℓ | r_k gives ε^{2k} ≡ −1, i.e. η^{4k} ≡ −1 (mod λ). The residue ring is a field
(F_ℓ or F_{ℓ²}) and −1 is its only element of order 2, so ord(η) | 8k and ord(η) ∤ 4k: v_2(ord η) = j + 3.
Split ℓ (ℓ ≡ ±1 mod 8): ord | ℓ − 1, so 2^{j+3} | ℓ − 1; this excludes ℓ ≡ 7 and gives ℓ ≡ 1 (mod 2^{j+3}).
Inert ℓ (ℓ ≡ ±3 mod 8): Frobenius is conjugation, η^ℓ ≡ η' = −η^{−1}, so η^{ℓ+1} ≡ −1: ord | 2(ℓ+1), ord ∤ ℓ + 1,
hence v_2(ord) = v_2(2(ℓ+1)), which is 2 for ℓ ≡ 5 (impossible, need ≥ 3) and 3 for ℓ ≡ 3 (so j = 0).
Converse: for ℓ ≡ 3 (mod 8) the inert computation gives v_2(ord η) = 3; with k := ord/8 (odd), η^{4k} has order 2, so
η^{4k} = −1, ε^{2k} ≡ −1, and λ | ε^k + ε^{−k} = 2r_k, so ℓ | r_k. □

**Lemma B3 (Chebotarev).** Let m = 2^μ m' (m' odd), ν ≥ 3, and b an integer with gcd(b, m) = 1 and
b ≡ 1 (mod 2^{min(μ,ν)}). Then there are infinitely many primes ℓ ≡ b (mod m) with v_2(ord_ℓ η) = ν (ℓ split in
Q(√2), order taken in F_ℓ^*). **PROVED-informal**, using Chebotarev's density theorem and Capelli's irreducibility
criterion (QUOTED, standard).

*Proof.* Choose s: if b ≢ 1 (mod 2^μ), s := v_2(b − 1) (then s < μ, and s ≥ ν because b ≡ 1 mod 2^{min(μ,ν)} and
μ > s forces min(μ,ν) = ν); otherwise s := max(μ, ν). In both cases s ≥ ν, and the congruences ℓ ≡ b (mod m),
ℓ ≡ 1 + 2^s (mod 2^{s+1}) are compatible; let c mod M := lcm(m, 2^{s+1}) be their common solution. Any prime ℓ ≡ c
(mod M) has v_2(ℓ − 1) = s ≥ 3, so splits in Q(√2).

Put u := s − ν + 1 (1 ≤ u ≤ s − 2), K := Q(ζ_{2^s}), L := K(η^{1/2^u}), F := Q(ζ_M) ⊇ K.
- η is not a square in K: otherwise Q(√η) ⊆ K would be Galois over Q, but Q(√(1+√2)) is real and its conjugate
  √(1 − √2) is not. Since i ∈ K, −4K⁴ ⊆ K², so by Capelli x^{2^u} − η is irreducible and Gal(L/K) ≅ Z/2^u (Kummer;
  μ_{2^u} ⊆ K).
- L/Q is Galois: the other conjugate η' = −η^{−1} has 2^u-th roots ζ_{2^{u+1}}·η^{−1/2^u}·(roots of unity), all in L
  because ζ_{2^{u+1}} ∈ K (u + 1 ≤ s).
- L ∩ F = K: an intermediate field of the cyclic extension L/K strictly above K contains √η, which is not in any
  abelian extension of Q.
So Gal(LF/Q) = Gal(L/Q) ×_{Gal(K/Q)} Gal(F/Q). Let τ ∈ Gal(L/K) be the element of order 2 (η^{1/2^u} ↦ −η^{1/2^u}),
and σ_c ∈ Gal(F/Q) the element ζ_M ↦ ζ_M^c; σ_c is trivial on K (c ≡ 1 mod 2^s). Hence ρ := (τ, σ_c) ∈ Gal(LF/Q).
τ is the unique element of order 2 of the normal cyclic subgroup Gal(L/K), so the conjugacy class of ρ restricts to τ
on L. By Chebotarev there are infinitely many primes ℓ, unramified in LF, with Frobenius in the class of ρ. For such ℓ:
ℓ ≡ c (mod M), and for a prime 𝔏 of L over ℓ, y := η^{1/2^u} satisfies y^ℓ ≡ τ(y) = −y, so η^{(ℓ−1)/2^u} ≡ −1 in the
residue field F_ℓ of the prime λ = 𝔏 ∩ Z[√2]. In the cyclic group F_ℓ^* (order with v_2 = s), this says η is a
2^{u−1}-th power but not a 2^u-th power, i.e. η = g^i with v_2(i) = u − 1 = s − ν, so v_2(ord η) = s − (s − ν) = ν. □

## 3. Theorem B: complete decision for the family P(a, m, e)

For integers a, m ≥ 1 with gcd(a, m) = 1 and e ≥ 0, let P(a, m, e) be the H_3 instance (product × Pell stratum,
sub-case u = v = 0, L = r, c = 0, d = 2, w = 1)

 p·q = r, r² − 2t² = 1, p ≡ a (mod m), t ≡ 0 (mod 2^e).

(P(a, m, 2) = I(a, m).) Write m = 2^μ m'.

**Theorem B.** P(a, m, e) has an integer solution if and only if

 e ≤ 1, or a ≡ ±1 (mod gcd(m, 2^{e+2})).

It is always solvable modulo every integer and over R. **PROVED-informal.**

*Proof.* Local solvability: real point r = 1, t = 0, p = a, q = 1/a; ℓ-adic points p = a or 1, q = p^{−1}, r = 1, t = 0
(a is a unit at primes dividing m).

Necessity (e ≥ 2). Let (p, q, r, t) be a solution. If t = 0 then r = ±1 and p = ±1. Otherwise (r, t) = ±(r_k, t_k)
with k ≠ 0 and, by Lemma B1, j := v_2(k) = v_2(t) − 1 ≥ e − 1 ≥ 1. Every prime divisor of r is odd (r is odd) and by
Lemma B2 is ≡ 1 (mod 2^{j+3}), hence ≡ 1 (mod 2^{e+2}); p is ± a product of such primes, so p ≡ ±1 (mod 2^{e+2}).
With p ≡ a (mod m) this gives a ≡ ±1 (mod gcd(m, 2^{e+2})).

Sufficiency. In each case we find a prime ℓ and a sign σ with σℓ ≡ a (mod m) and ℓ | r_k for some k with
v_2(k) = max(e − 1, 0); then (p, q, r, t) = (σℓ, r_k/(σℓ), r_k, t_k) solves P(a, m, e) by Lemma B1.
- e ≥ 2: choose σ with b := σa ≡ 1 (mod 2^{min(μ, e+2)}) (possible by hypothesis). Lemma B3 with ν = e + 2 gives a
  prime ℓ ≡ b (mod m) with v_2(ord_ℓ η) = e + 2. Put k := ord_ℓ(η)/8, so v_2(k) = e − 1; η^{4k} has order 2, hence
  equals −1, so ε^{2k} ≡ −1 and ℓ | r_k (as in Lemma B2).
- e ≤ 1 (any k, take v_2(k) = 0): if μ ≤ 2, some σa ≡ 1 (mod 2^{min(μ,3)}) since a is odd when μ ≥ 1; if μ ≥ 3, then
  a ≡ ±1 or ±3 (mod 8). In the cases σa ≡ 1 (mod 2^{min(μ,3)}) apply Lemma B3 with ν = 3 and k := ord/8 (odd). In the
  case σa ≡ 3 (mod 8), Dirichlet gives a prime ℓ ≡ σa (mod m), ℓ ≡ 3 (mod 8), and Lemma B2 gives an odd k with
  ℓ | r_k. □

**Corollary B4.** (a) Prime divisors of r when r² − 2t² = 1 and 4 | t are ≡ 1 (mod 16), not only (mod 8): every
divisor of r is ≡ ±1 (mod 16). So I(a, m) fails the integral Hasse principle exactly when a ≢ ±1 (mod gcd(m, 16)),
e.g. I(7, 16) and I(9, 16), which are not covered by the mod-8 obstruction. (b) The family {P(a, m, e)} is a
decidable sub-stratum of the product × Pell stratum on which "local solvability + 2-adic reciprocity on prime divisors
of Pell terms" is complete: the only obstructions are the congruences p ≡ ±1 (mod 2^{e+2}) forced by Lemma B2.
**PROVED-informal.**

## 4. Brauer–Manin status of the finer obstructions

Theorem A explains, by quaternion algebras, exactly the mod-8 part of Theorem B (a ≡ ±3 mod 8, 8 | m; it applies to
every e ≥ 2 because the integral model with 2^e | t has fewer local points). For a ≡ ±1 (mod 8) but
a ≢ ±1 (mod gcd(m, 2^{e+2})) (first case: I(7, 16)) the subgroup ⟨α, β, γ⟩ does **not** obstruct: by Lemma A2 with
p ≡ 7 (mod 8), 2·inv_2 α = F and the three conditions are E + F = 0, P + 1 = 0, EP + F = 0, satisfied by E = F, P = 1;
for p ≡ 1 (mod 8) they read E + F = 0, P = 0, EP = 0, satisfied. Since every quaternion algebra sees p at 2 only through
Q_2^*/Q_2^{*2} (p mod 8), a Brauer–Manin explanation of I(7, 16) would need classes of order 4 (presumably from the
μ_4-descent on the Pell torus, cf. the cyclic quartic field Q(ζ_16)^+). **OPEN:** is 𝒳(A_Z)^{Br} = ∅ for I(7, 16)?
Is the obstruction of P(a, m, e) Brauer–Manin for all e?

## 5. Sources

- Repository folders ProductPellReciprocityObstruction (instance I(a, m), Lemmas 1–2, Theorem 3),
  ThreeProductSystemsStrata (§3 strata), ThreeProductGenusOneCurves (§3), re-read for the setting.
- J.-L. Colliot-Thélène, F. Xu, Brauer–Manin obstruction for integral points of homogeneous spaces and representation by
  integral quadratic forms, arXiv:0712.1957 (definition of the integral Brauer–Manin set; abstract read).
- A. Kresch, Yu. Tschinkel, Brauer–Manin obstructions to integral points, arXiv:0709.1154 (background).
- Chebotarev density theorem; Capelli's theorem on x^n − a; Kummer theory; Hilbert symbols at 2; units of Z[√2]:
  QUOTED, standard.
- Prior art: web searches did not find Theorem A for this Pell surface nor Theorem B as stated. Lemma B2 is of the
  classical Lucas-sequence type (2-adic structure of the rank of apparition; cf. Lagarias' density of primes dividing
  Lucas numbers, Pacific J. Math. 118 (1985), and Moree's work on divisors of second-order recurrences); it may well be
  known in this form. No priority is claimed for B1–B3.
