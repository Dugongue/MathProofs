# Product × Pell, Lucas branches: general d, every congruence, complete decision

Informal written proofs, self-checked, not independently audited. No computation is used in any proof.

Status labels: PROVED-informal / OPEN / QUOTED.

## 0. Setting and the two branches

H_3 asks whether a linear system over Z with three product constraints l·l' = l'' has an integer solution. The
folders ThreeProductSystemsStrata, ThreeProductGenusOneCurves, ProductPellReciprocityObstruction and
ProductPellBrauerManinAndDivisorClasses reduce the open part of H_3 to exact-rank-2 strata, one of which is the
**product × Pell** stratum

 pq = L(r, t) + c,  r² − d t² = u p + v q + w,  (p, q, r, t) in a fixed residue class,

with d > 1 not a square. The last of those folders decided the family pq = r, r² − 2t² = 1, p ≡ a (mod m),
2^e | t (Theorem B there), with a 2-adic obstruction. Here we treat the sub-stratum u = v = 0, c = 0, w = 1 with
L ∈ {r, t}, for **every** d and **every** residue class (with p, q units modulo the modulus):

 I_t(d; m; a, b, r_0, t_0):  pq = t,  r² − dt² = 1,  (p, q, r, t) ≡ (a, b, r_0, t_0) (mod m),
 I_r(d; m; a, b, r_0, t_0):  pq = r,  r² − dt² = 1,  (p, q, r, t) ≡ (a, b, r_0, t_0) (mod m),

always with gcd(ab, m) = 1. (A residue class of the unknown vector with four independent arguments is a residue
class of (p, q, r, t) modulo one common m, so this is the general congruence condition on this sub-stratum.)

Results: on the t-branch there is **no obstruction at all** beyond the Pell torus itself (Theorem C); on the r-branch
the obstruction is an explicit 2-adic Kummer condition, odd primes never obstruct, and the branch is decidable
(Theorems D and E). Theorem B of ProductPellBrauerManinAndDivisorClasses is the case d = 2 of Theorem D.

**Notation.** ε = r_1 + t_1√d > 1 is the fundamental solution of r² − dt² = 1; the integer solutions are
σ(r_k, t_k), σ = ±1, k ∈ Z, with r_k + t_k√d = ε^k (QUOTED, standard). K = Q(√d), D its discriminant,
χ_D the Kronecker character (χ_D(−1) = +1 since K is real). ε_0 > 1 generates the norm-1 units of O_K modulo ±1;
then ε = ε_0^f with f ∈ {1, 3} (the index of Z[√d]^* in O_K^* divides 3, QUOTED, standard), and ε_0 is not a q-th
power in K for any odd prime q (if y^q = ε_0 then N(y)^q = 1, so N(y) = 1 and y = ±ε_0^h with qh = 1).

For a prime ℓ ∤ 2d let λ be a prime of O_K over ℓ and put G_ℓ := F_ℓ^* if χ_D(ℓ) = 1, and G_ℓ := the kernel of the norm
F_{ℓ²}^* → F_ℓ^* if χ_D(ℓ) = −1. In both cases ε, ε_0 ∈ G_ℓ (in the inert case Frobenius is conjugation, so
ε^{ℓ+1} = εε' = 1), G_ℓ is cyclic of order ℓ − χ_D(ℓ), and o(ℓ) denotes the order of ε in G_ℓ (independent of λ,
since ε' = ε^{−1}). Write A(ℓ) := v_2(ℓ − χ_D(ℓ)) and ν(ℓ) := v_2(o(ℓ)) ≤ A(ℓ).

## 1. Divisibility

**Lemma 1.** Let ℓ ∤ 2d be prime and k ∈ Z. Then
(a) ℓ | t_k iff o(ℓ) | 2k;
(b) ℓ | r_k iff ν(ℓ) = v_2(k) + 2 and the odd part of o(ℓ) divides k (for k = 0 read v_2(0) = ∞: never).
Primes ℓ | d, ℓ odd, never divide r_k. **PROVED-informal.**

*Proof.* 2√d·t_k = ε^k − ε^{−k} and 2r_k = ε^k + ε^{−k}, and 2√d is a unit at λ. So ℓ | t_k iff ε^{2k} = 1 in G_ℓ,
and ℓ | r_k iff ε^{2k} = −1, i.e. o ∤ 2k and o | 4k, i.e. v_2(o) = v_2(k) + 2 and odd(o) | k. If ℓ | d then
ε ≡ r_1 (mod λ) with r_1² ≡ 1, so r_k ≡ r_1^k ≢ 0. □

Write ρ(ℓ) := o(ℓ)/gcd(o(ℓ), 2); then ℓ | t_k iff ρ(ℓ) | k, and the odd parts of ρ(ℓ) and o(ℓ) agree. (This is the
rank of apparition of ℓ in the Lucas sequence t_k/t_1; the criterion in (b) is the classical one, cf. Moree's
criterion for divisors of Lucas numbers.)

## 2. Odd primes never obstruct

**Lemma 2.** Let E = Q(ζ_M, √d, ε^{1/2^s}) for some M ≥ 1, s ≥ 0, let 𝒞 ⊆ Gal(E/Q) be a nonempty union of conjugacy
classes, and let n be odd. Then there are infinitely many primes ℓ ∤ 2dn, unramified in E, with Frobenius in 𝒞 and
gcd(o(ℓ), n) = 1. **PROVED-informal**, using Chebotarev's density theorem and Capelli's criterion (QUOTED, standard).

*Proof.* Replacing M by Mn and 𝒞 by its preimage we may assume n | M. Note [E : Q(ζ_M, √d)] is a power of 2.
Fix τ_0 ∈ 𝒞 and write χ_0 = ±1 for its action on √d.

*Cyclotomic step.* For each prime q | n let v_q = v_q(M) ≥ 1. The restriction of τ_0 to Q(ζ_M) is ζ_M ↦ ζ_M^{c_0}.
If c_0 ≢ χ_0 (mod q^{v_q}) put A_q := v_q(c_0 − χ_0) < v_q. Otherwise put A_q := v_q. Let E_1 := E(ζ_{M'}) with
M' := ∏_{q|n} q·M. Since [E : Q(ζ_M)] is a power of 2 and [Q(ζ_{M'}) : Q(ζ_M)] is odd, E ∩ Q(ζ_{M'}) = Q(ζ_M), so
τ_0 lifts to τ_1 ∈ Gal(E_1/Q) acting on ζ_{q^{v_q+1}} by any exponent c ≡ c_0 (mod q^{v_q}); in the second case
choose c ≢ χ_0 (mod q^{v_q+1}). Every prime with Frobenius τ_1 on E_1 then has v_q(ℓ − χ_D(ℓ)) = A_q.

*Kummer step.* Put n_0 := ∏ q^{A_q} and E_2 := E_1(ε_0^{1/n_0}). We claim ε_0 is not a q-th power in E_1 for q | n.
E_1 has 2-power degree over F_1 := Q(ζ_{M'}, √d); if ε_0 = y^q with y ∈ E_1, taking the norm to F_1 shows ε_0^{2^h}
is a q-th power in F_1, hence so is ε_0. Then L := K(ζ_q, α), α^q = ε_0, lies in the abelian field F_1. But L/Q is
not abelian: α ∉ K(ζ_q) (that field has degree prime to q over K, and ε_0 is not a q-th power in K), so there is
σ ∈ Gal(L/K(ζ_q)) with σ(α) = ζ_qα; and K ∩ Q(ζ_q) ⊆ Q(√q*) with K real, Q(√−3) imaginary, so there is τ ∈ Gal(L/K)
with τ(ζ_q) = ζ_q^g, g ≢ 1 (mod q). Since τ fixes ε_0, τ^{−1}(α) = ζ_q^hα for some h, and τστ^{−1}(α) = ζ_q^gα, so
τστ^{−1} = σ^g ≠ σ. Contradiction. By Capelli (q odd) x^{n_0} − ε_0 is irreducible over E_1 and
Gal(E_2/E_1) ≅ Z/n_0 acts by α ↦ ξα, ξ ∈ μ_{n_0} ⊆ E_1, where α := ε_0^{1/n_0}.

*Choice of Frobenius.* Let τ̃ ∈ Gal(E_2/Q) lift τ_1. If χ_0 = 1, then τ̃(α) = ξα for some ξ; composing with the
element α ↦ ξ^{−1}α of Gal(E_2/E_1) gives τ_2 with τ_2(α) = α. If χ_0 = −1, then τ̃(α) = ξα^{−1}; composing with
α ↦ ξα gives τ_2 with τ_2(α) = α^{−1}, hence τ_2²(α) = α. By Chebotarev infinitely many ℓ ∤ 2dn have Frobenius τ_2
at some prime 𝔏 of E_2. For them: Frobenius on E lies in 𝒞; v_q(|G_ℓ|) = A_q; and the residue of α lies in G_ℓ (split:
it is fixed by Frobenius, so lies in F_ℓ^*; inert: α^ℓ ≡ τ_2(α) = α^{−1}, so α^{ℓ+1} ≡ 1). Hence ε_0, and so ε = ε_0^f,
is an n_0-th power in the cyclic group G_ℓ whose q-part has order q^{A_q}; so q ∤ o(ℓ) for every q | n. □

## 3. The t-branch: no obstruction

**Lemma 3 (easy classes generate).** Fix s ≥ 0 and m. Call b ∈ (Z/m)^* *easy* if some prime ℓ ≡ b (mod m) has
A(ℓ) ≤ s + 1. The easy classes generate (Z/m)^*. **PROVED-informal.**

*Proof.* Let N := lcm(m, 2^{s+2}, |D|) and π : (Z/N)^* → (Z/m)^* the reduction. By Dirichlet every class of (Z/N)^*
contains primes, and χ_D(ℓ) depends only on ℓ mod N. The map φ(c) := χ_D(c)·c mod 2^{s+2} is a homomorphism
(Z/N)^* → (Z/2^{s+2})^*, and c is "hard" (A ≥ s + 2) iff c ∈ ker φ. A class b ∈ (Z/m)^* is not easy iff
π^{−1}(b) ⊆ ker φ; if any such b exists then ker π ⊆ ker φ and the non-easy classes form the subgroup π(ker φ). It is
proper: otherwise ker φ = (Z/N)^*, but φ(−1) = χ_D(−1)·(−1) = −1 ≢ 1 (mod 4). The complement of a proper subgroup H
generates the group: pick x ∉ H; for h ∈ H both x and xh lie outside H, so h = x^{−1}(xh) is generated, and then
everything is. So the easy classes generate. □

**Theorem C.** I_t(d; m; a, b, r_0, t_0) with gcd(ab, m) = 1 has an integer solution iff
 t_0 ≡ ab (mod m) and some solution of r² − dt² = 1 is ≡ (r_0, t_0) (mod m).
Both conditions are checked on one period of ε^k modulo m, so this sub-stratum is decidable, and the product
constraint adds no obstruction beyond the residue compatibility t_0 ≡ ab. **PROVED-informal.**

*Proof.* Necessity is clear. Conversely, let P be the order of ε in (Z[√d]/m)^*. The set of k with σ(r_k, t_k) ≡
(r_0, t_0) for some σ is a union of classes mod P; pick one class j (with its sign σ). Put s := v_2(j) if
v_2(j) < v_2(P), and s := v_2(P) otherwise. By Lemma 3, a = b_1 ⋯ b_h with b_i easy (a finite group is generated as a
monoid by any generating set). For each i choose, by Lemma 2 applied to E = Q(ζ_N), 𝒞 = {ℓ ≡ c_i mod N} with c_i a
lift of b_i having A ≤ s + 1, and n = the odd part of P, a prime ℓ_i ≡ b_i (mod m) with A(ℓ_i) ≤ s + 1 and
gcd(o(ℓ_i), P) a power of 2; take the ℓ_i distinct and prime to 2dm. Then v_2(ρ(ℓ_i)) ≤ max(ν(ℓ_i) − 1, 0) ≤ s, so
gcd(ρ(ℓ_i), P) divides 2^s, which divides j (by the choice of s, as j ≡ 0 mod 2^{v_2 P} in the second case).
Let R := lcm ρ(ℓ_i). Since gcd(R, P) = lcm gcd(ρ(ℓ_i), P) divides j, there is k ≡ j (mod P) with R | k. By Lemma 1(a)
every ℓ_i divides t_k, so p := ∏ ℓ_i divides t := σt_k; put r := σr_k, q := t/p. Then (r, t) ≡ (r_0, t_0), p ≡ a,
and q ≡ t_0a^{−1} ≡ b (mod m). □

Example. d = 3, k odd (t odd), p ≡ 13 (mod 24): no prime ℓ ≡ 13 (mod 24) divides any t_k with k odd (such ℓ split
with A = 2 and ε a non-square mod ℓ, since √ε = (√2 + √6)/2), yet t_9 = 40545 = 3²·5·17·53 has the divisor
85 ≡ 13 (mod 24). Composite divisors are what remove the obstruction.

## 4. The r-branch: exact criterion

Assume now 2 | m (so p is odd). Let P be as above and 𝒦 the set of k (mod P) for which some σ gives σ(r_k, t_k) ≡
(r_0, t_0). For a class j mod P put
 N(j) := {v_2(j) + 2} if v_2(j) < v_2(P),  N(j) := {ν : ν ≥ v_2(P) + 2} otherwise.
For ν ≥ 1 let C_ν ⊆ (Z/m)^* be the set of classes containing a prime ℓ ∤ 2d with ν(ℓ) = ν.

**Theorem D.** I_r(d; m; a, b, r_0, t_0) (2 | m, gcd(ab, m) = 1) has an integer solution iff r_0 ≡ ab (mod m) and
there are j ∈ 𝒦 and ν ∈ N(j) with a ∈ ±⟨C_ν⟩ (subgroup generated; ⟨∅⟩ = {1}). **PROVED-informal.**

*Proof.* Necessity. Let (p, q, r, t) = (p, q, σr_k, σt_k) be a solution, k in class j. If k = 0 then p = ±1 and
a ∈ ±⟨C_ν⟩ for every ν. Otherwise every prime ℓ | p is odd (p is a unit mod the even m) and prime to d (Lemma 1), so
by Lemma 1(b) ν(ℓ) = v_2(k) + 2 =: ν, and ν ∈ N(j) (if v_2(j) < v_2(P) then v_2(k) = v_2(j); otherwise
v_2(k) ≥ v_2(P)). So a ≡ p ∈ ±⟨C_ν⟩.

Sufficiency. Write a = ±b_1 ⋯ b_h with b_i ∈ C_ν. Let ℓ_i^0 be a witness for b_i, A_i := A(ℓ_i^0), and
E := Q(ζ_{M}, √d, ε^{1/2^{s}}) with M := lcm(m, 2^{A+1}, |D|), s := A + 1, A := max A_i. For a prime ℓ unramified in E,
the class ℓ mod m, χ_D(ℓ), A(ℓ) and, for i ≤ A(ℓ), whether ε ∈ G_ℓ^{2^i} (iff some root β of x^{2^i} = ε satisfies
Frob(β) = β^{χ_D(ℓ)}, a conjugation-invariant condition; roots are distinct mod 𝔏) are functions of the Frobenius
class in Gal(E/Q). Since ν(ℓ) = A(ℓ) − max{i ≤ A(ℓ) : ε ∈ G_ℓ^{2^i}}, the primes sharing the Frobenius class of
ℓ_i^0 have ν = ν and class b_i. By Lemma 2 (n = odd part of P) choose distinct such ℓ_i, prime to 2dm, with
gcd(o(ℓ_i), P) a power of 2. Let R be the lcm of the odd parts of o(ℓ_i), so gcd(R, P) = 1. Choose
k := 2^{ν−2}Rx with x odd and k ≡ j (mod P): modulo the odd part of P this fixes x; modulo 2^{v_2 P} it needs
2^{ν−2}Rx ≡ j, solvable with x odd because either ν − 2 = v_2(j) < v_2(P) or both sides vanish
(ν − 2 ≥ v_2(P), v_2(j) ≥ v_2(P)). By Lemma 1(b) each ℓ_i divides r_k; let p := ±∏ℓ_i ≡ a, r := σr_k, t := σt_k,
q := r/p ≡ r_0a^{−1} ≡ b. □

So on this sub-stratum, size plays no role and congruences plus one family of 2-adic Kummer conditions (the sets C_ν)
are complete. The odd part of the index progression never restricts anything (Lemma 2).

## 5. The sets C_ν are computable and stabilise

Fix a compatible system β_n of 2^n-th roots of ε (β_0 = ε, β_{n+1}² = β_n) and ζ_{2^n}. For τ ∈ Gal(Q̄/Q) with
τ(√d) = χ_τ√d we have τ(ε) = ε^{χ_τ}, and there is κ(τ) ∈ Z_2 with τ(β_n) = ζ_{2^n}^{κ(τ)}β_n^{χ_τ} for all n; let
c(τ) ∈ Z_2^* be the 2-adic cyclotomic character.

**Lemma 4.** If ℓ ∤ 2d is unramified with Frobenius τ, then A(ℓ) = v_2(c(τ) − χ_τ) and, for i ≤ A(ℓ),
ε ∈ G_ℓ^{2^i} iff 2^i | κ(τ). Hence ν(ℓ) = A(ℓ) − min(v_2κ(τ), A(ℓ)). **PROVED-informal.**

*Proof.* ℓ ≡ c(τ) mod every 2^n and χ_D(ℓ) = χ_τ. The roots of x^{2^i} = ε are ζ_{2^i}^hβ_i, and
τ(ζ_{2^i}^hβ_i) = ζ_{2^i}^{ch+κ}β_i^{χ}; this equals (ζ_{2^i}^hβ_i)^{χ} iff (c − χ)h + κ ≡ 0 (mod 2^i), i.e. iff
2^i | κ since 2^{A} | c − χ. Use the criterion of the proof of Theorem D. □

**Lemma 5 (bounded entanglement).** Let 2^e be the largest power with β_e ∈ Q^{ab}. Then e ≤ 2, and κ restricted to
Gal(Q̄/Q^{ab}) has image 2^eZ_2. **PROVED-informal**, using Schinzel's theorem on abelian binomials (QUOTED).

*Proof.* If β_n ∈ Q^{ab} then K(ζ_{2^n}, β_n) is abelian over K, and by Schinzel (A. Schinzel, Acta Arith. 32 (1977):
x^N − a has abelian splitting field over K iff a^{w} = b^N, b ∈ K, w the number of N-th roots of unity in K; here
w = 2) ε² = b^{2^n} with b ∈ K, so ε = b^{2^{n−1}} (ε > 0). With η the fundamental unit, ε = ε_0^f = η^{fg}, g ∈ {1, 2},
f ∈ {1, 3}, and b = ±η^h gives 2^{n−1}h = fg, so n ≤ 2. On Gal(Q̄/Q^{ab}) we have c = χ = 1, so κ is a continuous
homomorphism (κ(hτ) = κ(τ) + χ_τκ(h) in general). Its image is a closed subgroup of Z_2, contained in 2^nZ_2 iff
β_n ∈ Q^{ab}; since β_3 ∉ Q^{ab} the image is 2^eZ_2. □

Consequently κ(τ) mod 2^e depends only on the action of τ on the abelian field Q(√d, ζ_8, β_e), i.e. only on ℓ modulo
its conductor F (we take 8|D| | F); write κ ≡ φ(ℓ mod F) (mod 2^e). And κ can be changed by any element of 2^eZ_2
without changing τ on Q^{ab} (compose with Gal(Q̄/Q^{ab}), using κ(hτ) = κ(τ) + χ_τκ(h)).

**Theorem E.** Let μ := v_2(m), w := v_2(F), ν* := max(μ, w, 3), and v(x) ∈ {0, …, e} the 2-adic valuation of
x ∈ Z/2^e (v(0) := e). Then:
(a) b ∈ C_ν iff there are χ ∈ {±1}, A with ν ≤ A ≤ max(ν*, ν + e), and a class c modulo lcm(m, F, |D|)·2^{A+1} with
c ≡ b (mod m), χ_D(c) = χ, v_2(c − χ) = A, and either A − ν < e and v(φ(c)) = A − ν, or A − ν ≥ e and φ(c) ≡ 0
(mod 2^e). This is a finite check.
(b) For ν ≥ ν*, C_ν = C_∞ := {b : some prime ℓ ≡ b (mod m) has ℓ ≡ χ_D(ℓ) (mod 2^{ν*})}.
(c) Hence the r-branch I_r is decidable: in Theorem D only the finitely many subgroups ⟨C_ν⟩, ν < ν*, and ⟨C_∞⟩ occur.
**PROVED-informal.**

*Proof.* (a) By Lemma 4 and Chebotarev, b ∈ C_ν iff some τ with τ|Q(ζ_m) = b has v_2κ(τ) = v_2(c(τ) − χ_τ) − ν.
Fix the restriction of τ to Q(ζ_{lcm(m,F,|D|)·2^{A+1}}) (a class c as in (a)); then κ ranges over φ(c) + 2^eZ_2
(Lemma 5), which contains an element of valuation A − ν iff the stated alternative holds. If some A > max(ν*, ν + e)
works, we are in the second alternative with c ≡ χ (mod 2^{ν*}); replacing the 2-part of c by one with
v_2(c' − χ) = A' := max(ν*, ν + e) changes neither c mod m, nor χ_D(c) (the 2-part of D divides 8 | 2^{ν*}), nor
φ(c) (it depends on c mod 2^w), so A' works too.
(b) "⊆": ν(ℓ) = ν ≥ ν* forces A(ℓ) ≥ ν*. "⊇": given such ℓ_1 with χ = χ_D(ℓ_1), take c := ℓ_1 modulo the odd part of
lcm(m, F, |D|) and with 2-part satisfying v_2(c − χ) = A := ν + v(φ_0), φ_0 := φ(ℓ_1) (A ≥ ν ≥ ν*, so c agrees with ℓ_1
modulo 2^{ν*}, hence modulo m, F and |D|, and φ(c) = φ_0). Then (a) applies with A − ν = v(φ_0).
(c) N(j) is finite unless v_2(j) ≥ v_2(P), and then ⋃_{ν∈N(j)} ⟨C_ν⟩ involves only ν < ν* and C_∞. □

Check against d = 2 (Theorem B of ProductPellBrauerManinAndDivisorClasses, with the 2^e | t condition as the index
progression): D = 8, and ℓ ≡ −1 (mod 16) forces χ_8(ℓ) = 1, so C_∞ = {b ≡ 1 (mod 2^μ)} and ±⟨C_∞⟩ = {±1 mod 2^μ},
the obstruction found there.

## 6. What remains open on the product × Pell stratum

- **Non-Lucas linear forms.** For L = αr + βt in general, n_k := L(r_k, t_k) = Tr(θε^k) and ℓ | n_k iff
  −γ ∈ ⟨ε²⟩ in G_ℓ for a fixed norm-one γ = θ'/θ. When γ is multiplicatively independent of ε, the existence of
  primes in a class dividing some n_k is an Artin-type problem (cf. Moree–Stevenhagen on the Lagarias sequence, whose
  density is known only under GRH), and the joint condition for several primes no longer separates as in Lemma 1.
  **OPEN.** (When γ is ±ε^h the sequence is a shifted multiple of r_k or t_k and the methods above apply; the fixed
  multiplier needs bookkeeping we did not write out.)
- **c ≠ 0, general w (several orbits), u, v ≠ 0**: not divisibility sequences; the fibres can be infinite
  (ThreeProductSystemsStrata Proposition 7). **OPEN.**
- **Non-unit classes** (gcd(a, m) > 1): primes dividing m enter p with valuations tied to v_ℓ(k); not treated.
- Brauer–Manin nature of the C_ν obstruction for ν ≥ 4 (order-2^{ν−2} classes on the descended torsors): **OPEN**.

## 7. Sources

- Repository folders ThreeProductSystemsStrata (§3–4), ProductPellReciprocityObstruction,
  ProductPellBrauerManinAndDivisorClasses (Theorem B, Lemmas B1–B3) re-read for the setting.
- A. Schinzel, Abelian binomials, power residues and exponential congruences, Acta Arith. 32 (1977) 245–274 (QUOTED).
- J. C. Lagarias, The set of primes dividing the Lucas numbers has density 2/3, Pacific J. Math. 118 (1985).
- P. Moree, On the divisors of a^k + b^k, Acta Arith. 80 (1997), and Counting divisors of Lucas numbers, Pacific
  J. Math. 186 (1998) (criterion for odd divisors of Lucas numbers via 2-adic valuations of ranks; Lemma 1(b) is of
  this type).
- P. Moree, P. Stevenhagen, Prime divisors of the Lagarias sequence, J. Théor. Nombres Bordeaux 13 (2001).
- Chebotarev density theorem, Capelli's theorem, Kummer theory, Dirichlet's theorem: QUOTED, standard.
- Prior art: web search (rank of apparition, Lucas divisors in progressions) found density results for prime divisors
  and the 2-adic criterion above, but no statement of Theorems C–E. Lemma 1 is classical; Lemma 2 is a standard
  Kummer–Chebotarev argument. No priority is claimed for Lemmas 1, 2, 4, 5.
