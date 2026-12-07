# Hasse principle failures for Fricke twists of X_0(17): proofs

Status: written proof, not independently audited.

## 0. Setting and notation

Let

  F(t) = t^4 + 2t^3 − 39t^2 − 176t − 212,  F(x,z) = z^4 F(x/z),

and for a squarefree integer d ≠ 1 let C_d be the smooth projective genus-one curve d y^2 = F(t). By Theorem 1.1 of
hexagon 2612.00656 the curve y^2 = F(t) is a model of X_0(17) on which the Fricke involution is y ↦ −y, so C_d is the
Fricke twist of X_0(17) by Q(√d) (the paper writes D y^2 = F(t) with D the fundamental discriminant; D and d differ by a
square). Nothing below depends on the modular interpretation: every statement is about the explicit quartic.

K = Q(√17), ω = (1+√17)/2, ω^2 = ω + 4, O_K = Z[ω]. K has class number 1, fundamental unit ε = 4 + √17 = 3 + 2ω,
N(ε) = −1, ε^{-1} = √17 − 4. The two real embeddings are σ_1 (√17 > 0) and σ_2 (√17 < 0). Conjugation is α ↦ ᾱ.
The primes 2 and every p with (p/17) = 1 split in K; 17 = (√17)^2 ramifies; the other odd primes are inert.

Put 2 = 𝔮_a 𝔮_b. Let ι_a, ι_b : K → Q_2 be the two embeddings, labelled so that ι_a(√17) ≡ 9 (mod 32); then
ι_a(√17) ≡ 41 (mod 64), ι_a(ω) ≡ 21 (mod 32), ι_b(ω) = 1 − ι_a(ω) ≡ 12 (mod 32). In particular

  ι_a(a + bω) ≡ a + 5b,  ι_b(a + bω) ≡ a + 4b  (mod 8).

τ = 2 + ω has norm 2 and is totally positive; τ̄ = 3 − ω generates 𝔮_a (ι_a(τ̄) = 3 − ι_a(ω) has valuation 1).
Square classes of Q_2^* are written as numbers: 1, 3, 5, 7 for units, and 6 = 2·3, 14 = 2·7 etc.

For an odd prime p that splits in K and a prime element π of norm ±p, (α/π) denotes the Legendre symbol of α modulo
the prime ideal (π), i.e. the Legendre symbol mod p of the image of α in O_K/(π) ≅ F_p. For a quadratic residue a
mod 17, (a/17)_4 = a^4 mod 17 ∈ {±1} is the quartic symbol; (−1/17)_4 = 1, (2/17)_4 = −1.

## 1. The factorisation

**Lemma 1.** Let g(x,z) = x^2 + 2ω xz + (9ω − 16) z^2 ∈ O_K[x,z]. Then

  (a) g(x,z) = (x + ωz)^2 + 4ε^{-1} z^2;
  (b) F(x,z) = g(x,z) ḡ(x,z) = N_{K/Q}(g(x,z)) for x, z ∈ Q;
  (c) Res(g, ḡ) = 17^2, disc g = −16 ε^{-1}, disc ḡ = 16 ε, disc F = −2^8 · 17^4.

*Proof.* (a) (x+ωz)^2 = x^2 + 2ωxz + (ω+4)z^2 and 4ε^{-1} = 4(2ω − 5) = 8ω − 20; the z^2 coefficients add to 9ω − 16.
(b) Multiply out with ω + ω̄ = 1, ωω̄ = −4: the x^3 coefficient is 2; x^2z^2: (9ω−16)+(9ω̄−16)+4ωω̄ = 9 − 32 − 16 = −39;
xz^3: 2ω(9ω̄−16)+2ω̄(9ω−16) = 36ωω̄ − 32 = −176; z^4: 81ωω̄ − 144 + 256 = −212.
(c) For monic quadratics f = t^2+at+b, h = t^2+ct+e, Res(f,h) = (c−a)^2 b − (c−a)(e−b) a + (e−b)^2. With a = 2ω,
b = 9ω−16, c − a = −2√17, e − b = −9√17 this is 68(9ω−16) − 612ω + 1377 = 289. disc g = 4ω^2 − 4(9ω−16) = 80 − 32ω =
16(4 − √17) = −16ε^{-1}; conjugating, disc ḡ = 16ε. Finally disc F = disc g · disc ḡ · Res^2 = −256 · 17^4. ∎

**Lemma 2 (coprimality).** Let x, z be coprime integers, G = g(x,z) ∈ O_K. Then G and Ḡ have no common prime factor
other than (√17). Consequently every prime p ≠ 17 dividing F(x,z) splits in K, i.e. p = 2 or (p/17) = 1; and for a
split p = 𝔭𝔭̄ at most one of 𝔭, 𝔭̄ divides G.

*Proof.* For binary forms of degrees 2 and 2 with resultant R there are forms A, B, A', B' with
A g + B ḡ = R x^3 and A' g + B' ḡ = R z^3. A prime ideal dividing G and Ḡ divides R x^3 and R z^3, hence R = 17^2 = (√17)^4.
If an inert p divided GḠ it would divide G or Ḡ, hence both (pO_K is conjugation-stable). If 𝔭 and 𝔭̄ both divided G,
then 𝔭 would divide G and Ḡ. ∎

**Lemma 3 (17-adic).** Let x, z be coprime integers with v := v_17(F(x,z)) odd. Then 17 ∤ z, v ∈ {1, 3}, and with
π_17 = √17,

  G / π_17^v ≡ 8 z^2  (mod π_17),  hence  F(x,z) / 17^v ≡ 4 z^4  (mod 17).

*Proof.* If 17 | z then G ≡ x^2 is a unit. So z is a unit; modulo π_17 we have ω ≡ 9 and ε^{-1} ≡ −4, so
G ≡ (x + 9z)^2 − 16z^2 = (x + 5z)(x + 13z), and v > 0 forces x ≡ −5z or x ≡ 4z (mod 17). Write ν = x + ωz and use
G = (ν − 4z)(ν + 4z) + 4π_17 z^2, and ω − 9 = π_17(1 − π_17)/2.

Case x ≡ −5z. Then ν − 4z = (x + 5z) + (ω − 9)z = π_17 μ with μ ≡ z/2 (mod π_17), and
G = π_17[ μ(8z + π_17 μ) + 4z^2 ] with bracket ≡ 4z^2 + 4z^2 = 8z^2 (mod π_17). So v = 1 and G/π_17 ≡ 8z^2.

Case x ≡ 4z. Then ν + 4z = (x + 13z) + (ω − 9)z = π_17 μ' with μ' = z/2 + π_17 h, h = (x + 13z)/17 − z/2 ∈ Z[1/2].
Then G = π_17^2 [ z^2/4 − 8zh + π_17 zh + 17h^2 ]. If z/4 ≢ 8h (mod 17) the bracket is a unit and v = 2 (even).
If z/4 − 8h = 17j, the bracket equals π_17[ zh + π_17(zj + h) ] and zh ≡ z^2/32 ≡ 8z^2 (mod 17) is a unit, so v = 3
and G/π_17^3 ≡ 8z^2.

In both odd cases N(π_17)^v = −17^v and N(γ) ≡ γ^2 for γ = G/π_17^v (conjugation is trivial on O_K/π_17), so
F/17^v = −N(γ) ≡ −64 z^4 ≡ 4z^4 (mod 17). ∎

(Check: F(−5) = 68 = 4·17 and F(−13) = 19652 = 4·17^3.)

## 2. Local solubility in closed form

**Proposition 4.** Let d be squarefree, d ≠ 1. C_d is everywhere locally soluble iff all of the following hold:

  (i) d odd, or d/2 ≡ 3 (mod 4);
  (ii) the prime-to-17 part of d is a square mod 17;
  (iii) every odd prime p | d with p ≠ 17 satisfies (p/17) = 1, and, writing p = N(π) with π ∈ O_K,
        (−ε/π) = 1 or (ε/π) = 1.
  For p ≡ 3 (mod 4) the second half of (iii) holds automatically; for p ≡ 1 (mod 4) it says that ε is a square mod π.

*Proof of the parts used below.* At an odd prime p | d, p ≠ 17, a local point with t ∈ Z_p needs F(t) ≡ 0 (mod p), and
conversely a root mod p is simple (p ∤ disc F) and Hensel's lemma with t = ρ + pc, c chosen so that F'(ρ)c/(d/p) is a
square, gives a point; points with v_p(t) < 0 force p | 1. By Lemma 2, p must split. Then F ≡ g ḡ mod p, read in
O_K/(π) ≅ F_p; g has a root mod π iff disc g = −16ε^{-1} is a square mod π, i.e. (−ε/π) = 1, and ḡ has a root mod π
iff disc ḡ = 16ε is a square mod π, i.e. (ε/π) = 1. The product of the two discriminants is −256, so if p ≡ 3 (mod 4)
exactly one is a square, and if p ≡ 1 (mod 4) both or neither are. At 17, at 2 and at the real place the conditions are those of
Lemma 7.1 of 2612.00656; for (ii) when 17 | d use Lemma 3 (F/17^v ≡ 4z^4, a nonzero square), for 17 ∤ d note that the
unit values of F at 17 are squares (F ≡ ((x−4z)(x+5z))^2) and z = 0 gives value x^4. At 2, Lemma 5 below lists every
2-adic square class of F(x,z) (products of the pairs in T): all odd classes, and 2·{3, 7}·5 = {6·5, 14·5} ~ {2·7, 2·3},
which is (i). At p ∤ 2·17·d the model has good reduction and the reduction (genus one) has an F_p-point that lifts.
Over R, F takes both signs. ∎

(Machine check, not used in proofs: for all 1218 nontrivial fundamental discriminants with |D| ≤ 2000, Proposition 4
selects exactly the 179 = 122 + 57 twists that 2612.00656 lists as everywhere locally soluble.)

## 3. The descent over Q(√17)

**Lemma 5 (2-adic image).** For coprime x, z ∈ Z_2 the pair of square classes (ι_a g(x,z), ι_b g(x,z)) lies in

  T = {(1,1), (1,5), (5,1), (5,3), (5,5), (5,7), (6,5), (14,5)}.

*Proof.* Put r = ι_a(√17) ≡ 41 (mod 64). By Lemma 1(a), with c = ι_a(2ω − 5) = r − 4 ≡ 37 (mod 64) and
c' = ι_b(2ω − 5) = −r − 4 ≡ 19 (mod 64): ι_a g(t,1) = s^2 + 4c, ι_b g(t,1) = s'^2 + 4c' with s = t + ι_a(ω), s' = s − r.
If z is even (x odd), g(x,z) = (x + 2ωz')^2 + 16ε^{-1}z'^2 ≡ 1 (mod 8) at both places: (1,1). If z is odd, scale to z = 1:
 - s odd: s^2 + 4c ≡ 1 + 20 ≡ 5 (mod 8), class 5 at a. Then s' = 2m. If m is odd, m^2 + c' ≡ m^2 − 45 ≡ 4 (mod 8) and
   (m^2 − 45)/4 runs through 5, 7, 1, 3 (mod 8) as m^2 ≡ 1, 9, 17, 25 (mod 32): class at b ∈ {1,3,5,7}. If m is even,
   m^2 + c' ≡ 3 (mod 8) for 4 | m and ≡ 7 for m ≡ 2 (mod 4). Pairs (5,1), (5,3), (5,5), (5,7).
 - s = 2m even: s' odd gives class 5 at b (s'^2 + 4c' ≡ 1 + 12 ≡ 5). At a: m odd gives m^2 + c ≡ 6 (mod 8), so
   ι_a g = 8·w with w = (m^2 + c)/2 ≡ 3 or 7 (mod 8) (both occur): classes 6, 14; 4 | m gives class 5; m ≡ 2 (mod 4)
   gives m^2 + c ≡ 1 (mod 8), class 1. Pairs (6,5), (14,5), (5,5), (1,5). ∎

(A brute-force evaluation over |x|, |z| ≤ 300 returns exactly T.)

**Theorem 6 (descent).** Let d be squarefree with C_d everywhere locally soluble. Let P be the set of odd primes
p | d with p ≠ 17. For p ∈ P fix π_p ∈ O_K totally positive with N(π_p) = p. Put u = 1 if sign(d)·(−1)^{[17 | d]} = 1
and u = ε otherwise, and for S ⊆ P

  δ_S = u · (√17 if 17 | d) · (τ̄ if 2 | d) · ∏_{p∈S} π_p · ∏_{p∈P∖S} π̄_p .

If C_d(Q) ≠ ∅ then there are S and coprime integers x, z with g(x,z) ∈ δ_S K^{*2}, and for this S:

  (T2) (ι_a δ_S, ι_b δ_S) ∈ T (square classes);
  (T17) if 17 | d: δ_S/√17 is a nonzero square modulo √17;
  (Tp) for every p ∈ P, with 𝔭 = π_p if p ∈ S and 𝔭 = π̄_p if p ∉ S:  (−ε/𝔭) = 1 and (−√17 · δ̄_S / 𝔭) = 1.

Hence: if for every S ⊆ P one of (T2), (T17), (Tp) fails, then C_d(Q) = ∅ and C_d violates the Hasse principle.

*Proof.* Existence of π_p: p splits (Prop. 4), the prime above p is principal; multiply by ε if the norm is −p and by
−1 if σ_1 < 0; norm p > 0 then forces σ_2 > 0 too.

A rational point has t = x/z with x, z coprime integers (the points at infinity are rational only if d is a square) and
d Y^2 = F(x,z) with Y ∈ Z (d squarefree, F(x,z) ∈ Z). Let G = g(x,z). By Lemma 2: inert primes do not divide G; for
split p ∉ {2} ∪ P, v_𝔭(G) + v_𝔭̄(G) = v_p(F) is even with one term zero; for p ∈ P the sum is odd and exactly one of
π_p, π̄_p divides G to an odd power (this defines S); v_{√17}(G) = v_17(F) ≡ [17 | d] (mod 2) (conjugation fixes (√17));
at 2, v_{𝔮_a}(G) + v_{𝔮_b}(G) = v_2(F) ≡ [2 | d] with one term zero, and Lemma 5 shows ι_b g(x,z) always has even
valuation, so the odd one (when 2 | d) is at 𝔮_a = (τ̄). Class number one gives G = η δ'_S β^2 with η a unit, β ∈ K,
δ'_S = δ_S/u. Units modulo squares are ±1, ±ε. Norms: N(G) = dY^2, N(δ'_S) = (−1)^{[17|d]}·|d| (N√17 = −17,
N τ̄ = 2, N π_p = p), so N(η) = sign(d)(−1)^{[17|d]}. σ_1(G) > 0 because g is positive definite under σ_1
(Lemma 1(a): (x + σ_1(ω)z)^2 + 4σ_1(ε^{-1})z^2 with σ_1(ε^{-1}) > 0), and σ_1(δ'_S) > 0 (√17, τ̄, π_p, π̄_p are
positive under σ_1), so σ_1(η) > 0, which leaves η ∈ {1, ε}; the norm decides, η = u.

(T2): ι_a, ι_b of g(x,z) = δ_S β^2 lie in T by Lemma 5.
(T17): if 17 | d, v_17(F) is odd; by Lemma 3, G/√17^v ≡ 8z^2, a nonzero square mod √17, and
G/√17^v = (δ_S/√17)·(β/√17^{(v−1)/2})^2.
(Tp): let ι be the embedding K → Q_p at 𝔭. v_𝔭(G) is odd, so p ∤ z and ρ := x/z mod p is a root of ι(g) mod p;
hence disc g = −16ε^{-1} is a square mod 𝔭, i.e. (−ε/𝔭) = 1. Write ι(g)(t) = (t + w)^2 + 4ε_1^{-1}
(w = ι(ω), ε_1 = ι(ε), r_1 = ι(√17) = 2w − 1) and ρ + w = 2λ with λ^2 = −ε_1^{-1} = 4 − r_1. Since
ḡ(t) = (t + 1 − ω)^2 − 4ε (conj(ε^{-1}) = −ε),

  ι(ḡ)(ρ) = (2λ − r_1)^2 − 4(4 + r_1) = r_1(r_1 − 8 − 4λ) = −r_1(λ + 2)^2,

using r_1^2 = 17 and r_1 = 4 − λ^2; it is nonzero mod p by Lemma 2. On the other hand ι(Ḡ)/z^2 ≡ ι(ḡ)(ρ) (mod p) and
Ḡ = δ̄_S β̄^2 with δ̄_S a 𝔭-unit. So (δ̄_S/𝔭) = (−√17/𝔭). ∎

## 4. Consequences

**Theorem 7 (17-adic family; Reichardt-type).** Let d = 17m with m squarefree, 17 ∤ m, and suppose C_d is everywhere
locally soluble. If ∏_{p | m} (p/17)_4 = −1 (product over the primes p dividing m, 2 included), then C_d(Q) = ∅.

*Proof (over Q).* A rational point gives coprime x, z and Y ∈ Z with 17m Y^2 = F(x,z). v := v_17(F) = 1 + 2v_17(Y) is
odd, so by Lemma 3, F/17^v ≡ 4z^4 with 17 ∤ z. Write Y = 17^k Y'; then F/17^v = m Y'^2, so m Y'^2 ≡ 4z^4 (mod 17).
Every prime factor of Y' divides F(x,z) and is ≠ 17, so by Lemma 2 it is 2 or a quadratic residue mod 17; 2 and −1 are
residues mod 17. Hence Y' ≡ s^2 and m ≡ 4(z/s)^4 (mod 17), so (m/17)_4 = (4/17)_4 = 1. Every prime p | m is a residue
(same reason, p | F), and (m/17)_4 = (±1/17)_4 ∏ (p/17)_4 = ∏ (p/17)_4. ∎

**Corollary 8.** For every prime q ≡ 3 (mod 4) with q ≡ 2, 8, 9 or 15 (mod 17), both C_{17q} and C_{−17q} are
everywhere locally soluble and have no rational point. Dirichlet's theorem gives infinitely many such q
(q = 19, 43, 59, 83, 127, 151, ...). The same holds for C_{17q} when q ≡ 1 (mod 4), q ≡ 2, 8, 9, 15 (mod 17) and ε is a
square mod a prime above q (e.g. q = 53); and for C_{−34}.

*Proof.* {2, 8, 9, 15} are the quadratic residues mod 17 that are not fourth powers, so (q/17)_4 = −1. Local solubility
by Proposition 4: d is odd; ±q is a square mod 17; (q/17) = 1 and q ≡ 3 (mod 4). Apply Theorem 7. For −34:
−17 ≡ 3 (mod 4) and (2/17)_4 = −1. ∎

In the range of 2612.00656 this proves the seven failures D = −136, −323, −731, −1003, −1411, 901, 1292; the last two
have rank-one Jacobians, where 2612.00656 used Gross–Zagier, Kolyvagin and doubling-coset computations.

**Corollary 9 (prime twists, 2-adic).** Let q be a prime with (q/17) = 1 and let π = a + bω be totally positive with
N(π) = q. Put A = a + 5b mod 8 (well defined: other choices are π̄ ε^{2k} or π ε^{2k}, giving qA or A, and
ι_a(ε^2) ≡ 1 mod 8).

  (a) If q ≡ 3 (mod 4) and A ≡ 1 or q (mod 8), then C_q is everywhere locally soluble and C_q(Q) = ∅.
  (b) If q ≡ 1 (mod 4), ε is a square mod π, and A ≢ 1, q (mod 8), then C_{−q} is everywhere locally soluble and
      C_{−q}(Q) = ∅.

*Proof.* (a) Local solubility: Proposition 4. In Theorem 6, P = {q}, u = 1, δ ∈ {π, π̄}, X := ι_a(δ) ∈ {A, qA} = {1, q}
(mod 8, as q^2 ≡ 1), and ι_b(δ) = q/ι_a(δ) ≡ qX. Since q ≡ 3 (mod 4), X and qX are different mod 4, so (X, qX) ∈ T forces
X = 5. But 5 ∉ {1, q}. (b) Now u = ε, ι_a(ε) = 3 + 2ι_a(ω) ≡ 5 (mod 8), X ∈ {5A, 5qA}, ι_b(δ) ≡ −qX, and −q ≡ 3 (mod 4),
so again X = 5 is needed, i.e. A ∈ {1, q}. ∎

Examples. (a): q = 43 (π = 11 + 6ω, A = 1), 47 (7 + 2ω, A = 1), 59 (35 + 22ω, A = 1), 83 (9 + 2ω, A = 3 = q mod 8):
D = 172, 188, 236, 332 of 2612.00656. Not obstructed: q = 19 (A = 7), 103 (A = 3), 127, 251, 263, all soluble in the
paper's Table 2. (b): q = 409 (π = 77 + 48ω, A = 5), 353 (21 + 8ω, A = 5), 281 (101 + 64ω, A = 5): D = −1636, −1412, −1124,
the three remaining rank-one failures of 2612.00656. Also d = −17 (D = −68): Theorem 6 with P = ∅, u = 1, δ = √17,
(ι_a√17, ι_b√17) = (1, 7) ∉ T.

**Corollary 10 (infinitely many prime twists).** There are infinitely many primes q for which Corollary 9(a) applies.

*Proof.* Let 𝔪 = 𝔮_a^3 𝔮_b^2 ∞_1 ∞_2 and choose c ∈ O_K with c ≡ 1 (mod 𝔮_a^3), c ≡ 3 (mod 𝔮_b^2), c totally positive
(CRT, then add a large multiple of 32). By the generalized Dirichlet theorem (Hecke; e.g. Neukirch, *Algebraic Number
Theory*, VII.13), the ray class of (c) mod 𝔪 contains infinitely many prime ideals of degree one. Each is (π) with
π ≡ c mod 𝔪, π ≫ 0; then q = N(π) is a prime, ι_a(π) ≡ 1 (mod 8), ι_b(π) ≡ 3 (mod 4), so q ≡ 3 (mod 4), (q/17) = 1 and A = 1.
Each q arises from at most two prime ideals. ∎

## 5. Comparison with 2612.00656 (machine check)

Theorem 6's tests were evaluated for every twist with |D| ≤ 2000 (finitely many Legendre symbols and 2-adic classes per
twist). Results: the descent proves C_d(Q) = ∅ for exactly 33 twists, all among the paper's 57 failures; none of the
paper's 122 soluble twists is ruled out (an independent consistency check of both works):

−1636, −1412, −1411, −1124, −1003, −731, −323, −136, −68, 152, 172, 188, 236, 332, 376, 536, 764, 817, 892, 893, 901, 956,
1084, 1121, 1228, 1292, 1324, 1432, 1436, 1528, 1784, 1912, 1957.

Of these, −136, −323, −731, −1003, −1411, 901, 1292 (Corollary 8), −68, 172, 188, 236, 332, −1636, −1412, −1124
(Corollary 9 and the d = −17 example) were also checked by hand. The remaining 24 failures of 2612.00656,

53, 149, 268, 281, 509, 593, 604, 613, 716, 733, 797, 977, 1016, 1237, 1381, 1453, 1577, 1597, 1709, 1733, 1753, 1777, 1852, 1868,

pass all tests of Theorem 6; their emptiness rests on 2612.00656 alone. Among them are all prime fundamental
discriminants of the list, i.e. the prime twists in Clark's sense.
