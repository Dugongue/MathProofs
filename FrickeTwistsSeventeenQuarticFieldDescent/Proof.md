# Descent over the quartic field of X_0(17): proofs

Status: written proof, not independently audited.

This note continues the package FrickeTwistsSeventeenHasseFailures (cited below as [FT]). There, a descent over
K = Q(√17) (Theorem 6 of [FT]) proved emptiness of 33 of the 57 locally soluble, pointless Fricke twists found by
Hexagon 2612.00656. Here the descent is refined to the quartic root field L of the quartic F. This gives a
complete hand proof that C_53 has no rational point, a general criterion, and (by machine evaluation of the
criterion) 15 of the 24 twists that [FT] left to 2612.00656.

## 0. Notation (as in [FT])

F(t) = t^4 + 2t^3 − 39t^2 − 176t − 212, F(x,z) = z^4 F(x/z), and for squarefree d the curve C_d : d y^2 = F(t).
K = Q(√17), ω = (1+√17)/2, ω^2 = ω + 4, O_K = Z[ω], class number 1, ε = 4 + √17 = 3 + 2ω, N(ε) = −1,
ε^{-1} = 2ω − 5. Real embeddings σ_1 (√17 > 0), σ_2 (√17 < 0). τ = 2 + ω and τ̄ = 3 − ω have norm 2;
2 = 𝔮_a 𝔮_b with 𝔮_a = (τ̄), 𝔮_b = (τ) = (ω − 2). The 2-adic embeddings ι_a, ι_b satisfy
ι_a(ω) ≡ 53 (mod 64), ι_b(ω) = 1 − ι_a(ω) ≡ 12 (mod 64), ι_a(√17) ≡ 105 (mod 128).
g(x,z) = (x + ωz)^2 + 4ε^{-1}z^2 and F(x,z) = g(x,z) ḡ(x,z) ([FT], Lemma 1). For coprime integers x, z we write
G = g(x,z). The "K-class" of G is the pair of square classes (ι_a G, ι_b G) ∈ (Q_2^*/Q_2^{*2})^2; [FT] Lemma 5 lists
the possible K-classes: T = {(1,1), (1,5), (5,1), (5,3), (5,5), (5,7), (6,5), (14,5)}.
For an odd prime p and a prime ideal 𝔓 of residue degree one, (α/𝔓) is the Legendre symbol of the residue of α.

## 1. The quartic field L

Put γ^2 = 5 − 2ω = 4 − √17 = −ε^{-1} and L = K(γ). Let θ = −ω + 2γ.

**Lemma 1.1.** (a) g(t,1) = (t + ω − 2γ)(t + ω + 2γ), so F(t) = N_{L/Q}(t − θ) and L = Q(θ) is the root field of F.
(b) L has signature (2,1): the two real places r_+, r_− lie over σ_2, with γ(r_±) = ±√(4+√17); σ_1 extends to the
complex place.
(c) Above 2: 𝔮_a ramifies, 𝔮_a O_L = 𝔓_a^2, and 𝔮_b is inert, 𝔮_b O_L = (τ). The completions are
L_a ≅ Q_2(√3) and L_b ≅ Q_2(√5). The discriminant of L is −2^2·17^2 = −1156.
(d) L has class number 1. Put ρ = (1+γ)/τ. Then ρ ∈ O_L and 𝔓_a = (ρ).
(e) γ and η := ρ^2/τ̄ are units, and the classes of −1, γ, η form a basis of O_L^*/O_L^{*2}. Modulo squares,
η ≡ τ̄ and ε ≡ −1.

*Proof.* (a) g(t,1) = (t+ω)^2 + 4ε^{-1} = (t+ω)^2 − 4γ^2.
(b) Under σ_2, γ^2 ↦ 4 + √17 > 0; under σ_1, γ^2 ↦ 4 − √17 < 0.
(c) γ^2 = −ε^{-1} is a unit, so L/K can ramify only above 2. ι_a(ε) ≡ 5 and ι_b(ε) ≡ 3 (mod 8), so
ι_a(−ε^{-1}) ≡ 3 and ι_b(−ε^{-1}) ≡ 5 (mod 8): Q_2(√3) is ramified with discriminant exponent 2, Q_2(√5) is
unramified. So d_{L/K} = 𝔮_a^2 and d_L = d_K^2 · N(𝔮_a^2) = 289 · 4, negative because r_2 = 1.
(d) The Minkowski bound is (4!/4^4)(4/π)√1156 < 4.06. A prime of norm at most 4 lies over 2 or 3; 3 is inert in
K, so its primes have norm at least 9. Above 2 the primes are 𝔓_a (norm 2) and (τ) (norm 4). Now
N_{L/K}(1 + γ) = 1 − γ^2 = 2ω − 4 = 2(ω − 2), and (ω − 2) = 𝔮_b, so N_{L/K}(1+γ) = 𝔮_a 𝔮_b^2. Since 𝔮_b is inert,
v_τ(1+γ) = 1, and v_{𝔓_a}(1+γ) = 1. Hence ρ = (1+γ)/τ is integral and generates 𝔓_a. All primes of norm ≤ 4 are
principal.
(e) N_{L/K}(γ) = −γ^2 = ε^{-1}, so γ is a unit. ρ^2 and τ̄ both generate 𝔮_a O_L, so η is a unit; η ∉ K because
ρ^2 = (1 + γ)^2/τ^2 ∉ K. The unit rank of L is 2. Signs at (r_+, r_−): −1 ↦ (−,−), γ ↦ (+,−), η ↦ (+,+)
(η = (1+γ)^2/(τ^2 τ̄), and τ, τ̄ > 0 under σ_2). A nontrivial product (−1)^a γ^b η^c can be a square only if it is
totally positive, which forces a = b = 0, c = 1; but η is a square iff τ̄ is a square in L, and the elements of K
that are squares in L are K^{*2} ∪ (−ε)K^{*2}, which do not contain τ̄ (odd valuation at 𝔮_a). So ⟨−1, γ, η⟩ maps
injectively to O_L^*/O_L^{*2}, which has order 2^{1+2} = 8. Finally η = ρ^2 τ̄^{-1} ≡ τ̄, and ε = −γ^{-2} ≡ −1. ∎

## 2. The descent class of a rational point

Let d be odd, squarefree, 17 ∤ d, and suppose C_d(Q) ≠ ∅. A rational point (not at infinity: those are not rational
for d ≠ 1) gives coprime integers x, z with d Y^2 = F(x,z). Put Λ = x − θz ∈ O_L. It is determined up to sign by the
point, and N_{L/Q}(Λ) = F(x,z), N_{L/K}(Λ) = G.

**Lemma 2.1 (valuations).** (a) If w is a prime of L above an odd prime p ∤ 17d, then v_w(Λ) is even.
(b) For p | d (odd), Λ has odd valuation at exactly one prime of L above p; it has residue degree one.
(c) Above 17, v_w(Λ) is even.
(d) v_{𝔓_a}(Λ) = v_{𝔮_a}(G) and v_τ(Λ) = v_{𝔮_b}(G)/2.

*Proof.* Any prime dividing both Λ and its L/K-conjugate Λ' = x + (ω + 2γ)z divides 4γz and Λ, hence divides
(4) (x, z coprime, γ a unit). Let p be odd, p ≠ 17, and w | p. If w has degree one over its K-prime 𝔭 and 𝔭 splits
in L, then v_𝔭(G) = v_w(Λ) + v_{w'}(Λ) with one term zero; and by [FT] Lemma 2, v_𝔭(G) = v_p(F(x,z)) or 0. If 𝔭 is
inert in L, then v_𝔭(G) = 2v_w(Λ) and coprimality forces v_w(Λ) = 0. Inert primes of K never divide G
([FT] Lemma 2). So v_w(Λ) ≡ v_p(F(x,z)) ≡ v_p(d) (mod 2) at the unique w with v_w(Λ) > 0, if any. This gives (a)
and (b) (for p | d the valuation is odd, so such a w exists and has degree one over Q). (c): 17 = (√17)^2 and (√17)
splits in L into 𝔩𝔩' (−ε ≡ −4 is a square mod √17); v_𝔩(Λ) + v_{𝔩'}(Λ) = v_{√17}(G) = v_17(F(x,z)), which is even
as 17 ∤ d, and one of the two terms is zero. (d): 𝔓_a is conjugation-stable, so v_{𝔓_a}(G) = 2v_{𝔓_a}(Λ) =
2v_{𝔮_a}(G); and (τ) is inert. ∎

By class number one and Lemma 1.1(e), for each odd p | d choose a generator ϖ_p of the prime of Lemma 2.1(b); then

  Λ = ± γ^b η^c τ^e ρ^f ∏_{p | d} ϖ_p · μ^2,  μ ∈ L^*, b, c, e, f ∈ {0, 1},

with f ≡ v_{𝔮_a}(G) and e ≡ v_{𝔮_b}(G)/2 (mod 2). Call δ = γ^b η^c τ^e ρ^f ∏ ϖ_p the descent class.

**Lemma 2.2 (local conditions at odd p | d).** Let 𝔓 be the prime above p with v_𝔓(Λ) odd, with residue θ_𝔓 of θ.
(a) For every other prime 𝔔 of L above p of degree one, (δ/𝔔)·((θ_𝔓 − θ_𝔔)/p) takes the same value.
(b) For a prime 𝔔 above p of degree two, χ_𝔔(δ) χ_𝔔(θ_𝔓 − θ) = 1, where χ_𝔔 is the quadratic character of
O_L/𝔔 ≅ F_{p^2}.
(c) The sign of N_{L/Q}(δ) is the sign of d.

*Proof.* v_p(F(x,z)) > 0 forces p ∤ z (else p | x), and x ≡ θ_𝔓 z (mod 𝔓). For 𝔔 ≠ 𝔓 above p, Λ ≡ z(θ_𝔓 − θ_𝔔)
(mod 𝔔), a unit since the roots of F are distinct mod p (p ∤ disc F = −2^8 17^4). As Λ = ±δμ^2 with δ, μ units at
𝔔: (δ/𝔔) = (±z/p)·((θ_𝔓 − θ_𝔔)/p), and ±z is the same for all 𝔔. In F_{p^2} every element of F_p is a square,
which gives (b). (c): N_{L/Q}(Λ) = F(x,z) = dY^2 and N(μ^2) > 0. ∎

## 3. The 2-adic invariant

Let κ = 1 + 2γ. Then N_{L/K}(κ) = 1 − 4γ^2 = 8ω − 19, with ι_a(8ω − 19) ≡ 405 and ι_b(8ω − 19) ≡ 77, both ≡ 5
(mod 8); N_{L/Q}(κ) = −47. For y ∈ (L ⊗ Q_2)^* define

  I_2(y) = (y, κ)_{L_a} · (y, κ)_{L_b}  (quadratic Hilbert symbols of the two completions above 2).

**Lemma 3.1.** (a) I_2 is a character of (L ⊗ Q_2)^* trivial on squares and on Q_2^*.
(b) For y ∈ L^*, I_2(y) = ∏_{w ∤ 2} (y, κ)_w. Explicitly, κ generates a prime 𝔓_47 of degree one, at which
ω ≡ 20, γ ≡ 23, θ ≡ 26 (mod 47); κ(r_+) > 0 > κ(r_−); and for y whose odd support is known,

  I_2(y) = [−1 if y(r_−) < 0] · (y/𝔓_47) · ∏_{w odd, w ≠ 𝔓_47} (κ/w)^{v_w(y)}

(when y is a 𝔓_47-unit). In particular I_2(−1) = I_2(γ) = I_2(ρ) = 1 and I_2(τ) = I_2(η) = −1.

*Proof.* (a) For r ∈ Q_2^*, (r, κ)_{L_w} = (r, N_{L_w/Q_2} κ)_{Q_2} = (r, 5)_2 for both w, so the product is 1.
(b) Hilbert reciprocity in L; the complex place contributes nothing, at r_+ the symbol is 1, at r_− it is −1 iff
y < 0; at an odd prime where κ is a unit, (y,κ)_w = (κ/w)^{v_w(y)}. Values: τ and τ̄ are positive under σ_2;
(τ/𝔓_47) = (22/47) = −1; (τ̄/𝔓_47) = (−17/47) = −1; γ(r_−) < 0 and (23/47) = −1; ρ = (1+γ)/τ: ρ(r_−) < 0 and
(ρ/𝔓_47) = (24·22/47) = −1. (Check: I_2(τ) computed directly 2-adically: τ is a unit at 𝔓_a with ι_a τ ≡ 7, and
ι_b τ = 2·7 with (14, 77)_2 = −1; total −1. Similarly I_2(τ̄) = (ι_a τ̄, 5)_2 = (2·odd, 5)_2 = −1.) ∎

**Lemma 3.2 (the 2-adic local points for d ≡ 5 mod 8).** Let (x,z) ∈ Z_2^2 be primitive with
F(x,z) ∈ 5·Q_2^{*2}, and Λ = x − θz ∈ L ⊗ Q_2. Then either the K-class of G is (5,1) and v_τ(Λ) = 2, or it is
(1,5) and v_τ(Λ) = 0; v_{𝔓_a}(Λ) is even; and I_2(Λ) = +1.

*Proof.* If z is even, G ≡ 1 (mod 8) at both places ([FT] Lemma 5), so F ∈ Q_2^{*2}; excluded. Scale to z = 1,
t = x ∈ Z_2. With c_a = ι_a(ε^{-1}) ≡ 101 and c_b ≡ 19 (mod 128):
ι_a G = (t + 53)^2 + 4c_a and ι_b G = (t + 12)^2 + 4c_b (modulo 64).
- t even: ι_a G ≡ 1 + 4·101 ≡ 5 (mod 8), a unit of class 5. ι_b G = 4(m^2 + 19), m = (t+12)/2. If m is even the
  b-class is 3 or 7 and the product class is not 5. If m is odd, ι_b G = 16·(m^2+19)/4 with (m^2+19)/4 ≡ 5, 7, 1, 3
  (mod 8) for m^2 ≡ 1, 9, 17, 25 (mod 32). Class 1 is needed: m ≡ ±7 (mod 16), i.e. t ≡ 2 or 6 (mod 32). Region R.
- t odd: ι_b G ≡ 1 + 76 ≡ 5 (mod 8), class 5. ι_a G = 4(n^2 + 101), n = (t+53)/2; n odd gives odd valuation
  (excluded, d odd); n ≡ 0 (mod 4) gives class 5 (product 1, excluded); n ≡ 2 (mod 4) gives class 1. So
  t ≡ 7 (mod 8). Region R'.
Valuations: on R, v(ι_a G) = 0 and v(ι_b G) = 4; on R', v(ι_a G) = 2 and v(ι_b G) = 0; Lemma 2.1(d) applies
verbatim to local points.
Constancy: on R, Λ is a unit in L_a and has valuation 2 in L_b ≅ Q_2(√5); if t ≡ t' (mod 32) then Λ(t')/Λ(t) ≡ 1
(mod 8) in both, hence a square. On R', Λ has 2-adic valuation 1 in L_a and is a unit in L_b; t ≡ t' (mod 16) again
gives a ratio ≡ 1 (mod 8). So I_2(Λ) is constant on the four classes t ≡ 2, 6 (mod 32), t ≡ 7, 15 (mod 16).
Evaluation at integer representatives by Lemma 3.1(b); in each case F(t) has a single odd prime factor q with odd
exponent, θ ≡ t at the prime w above q given, and no factor 17 or 47:

| t | F(t) | residues at w (ω, γ mod q) | (κ/w) | Λ mod 𝔓_47 | (Λ/𝔓_47) | Λ(r_−) | I_2 |
|---|---|---|---|---|---|---|---|
| 2 | −2^4·43 | 34, 18 | (37/43) = −1 | −24 | −1 | > 0 | +1 |
| 6 | −2^4·59 | 44, 25 | (51/59) = +1 | −20 | +1 | > 0 | +1 |
| 7 | −2^2·67 | 51, 29 | (59/67) = +1 | −19 | +1 | > 0 | +1 |
| −1 | −2^2·19 | 13, 6 | (13/19) = −1 | −27 | −1 | > 0 | +1 |

(Λ(r_−) = t − θ(r_−) with θ(r_−) = −σ_2(ω) − 2√(4+√17) ≈ −4.147. Each residue pair satisfies ω^2 = ω + 4,
γ^2 = 5 − 2ω and −ω + 2γ ≡ t mod q. As a further check, t = −30 ≡ 2 (mod 32) with F(−30) = 2^4·17^2·157 gives
(κ/w) = (93/157) = +1, (Λ/𝔓_47) = (−56/47) = −1, Λ(r_−) < 0: again +1.) ∎

**Theorem 3.3 (criterion).** Let d ≡ 5 (mod 8) be squarefree with 17 ∤ d and C_d everywhere locally soluble.
If C_d(Q) ≠ ∅, the descent class δ of a rational point satisfies Lemma 2.2, e = f = 0, the K-class of N_{L/K}(δ) is
(5,1) or (1,5), and I_2(δ) = +1. Consequently, if every δ = γ^b η^c ∏_{p | d} ϖ_p (over all choices of the
primes 𝔓_p and of b, c) violates one of these conditions, then C_d(Q) = ∅.

*Proof.* Lemma 2.1, Lemma 2.2 and Lemma 3.2 applied to the 2-adic image of the point; I_2(Λ) = I_2(δ) because
I_2 kills ±1 and squares. ∎

The criterion is a full 2-descent on C_d: it is the classical descent by the étale algebra Q[t]/F(t) = L, made
explicit by the arithmetic of L. Theorem 6 of [FT] is its image under N_{L/K}.

## 4. The twist d = 53

**Theorem 4.1.** C_53 : 53 y^2 = F(t) has no rational point. (It is everywhere locally soluble by [FT] Prop. 4.)

*Proof.* √17 ≡ ±21 (mod 53). The primes of K above 53 are π = 9 + 4ω (ω ≡ 11, √17 ≡ 21) and π̄ = 13 − 4ω
(ω ≡ 43); both are totally positive. γ^2 = 5 − 2ω is 36 resp. 25 modulo them, so 53 splits completely in L:

| prime | ω | γ | θ = −ω + 2γ |
|---|---|---|---|
| 𝔓_1 | 11 | 6 | 1 |
| 𝔓_2 | 11 | −6 | 30 |
| 𝔓_3 | 43 | 5 | 20 |
| 𝔓_4 | 43 | −5 | 0 |

(Check: F(0) = −4·53, F(1) = −8·53.) Legendre symbols mod 53 of the differences θ_i − θ_j:
(1−30) = (−29) = +1, (1−20) = (−19) = −1, (1−0) = +1, (30−20) = (10) = +1, (30−0) = (30) = −1, (20−0) = (20) = −1.

Generators. α = 5 − ω + γ, α' = 5 − ω − γ, β = 5 + ω + γ, β' = 5 + ω − γ have
N_{L/K}(α) = N_{L/K}(α') = 24 − 7ω and N_{L/K}(β) = N_{L/K}(β') = 24 + 13ω. Here N_K(24 − 7ω) = N_K(24 + 13ω) = 4·53;
24 − 7ω vanishes at ω ≡ 11 and 24 + 13ω at ω ≡ 43 (mod 53); ι_b(24 − 7ω) ≡ −60 and ι_b(24 + 13ω) ≡ 180 have
valuation 2 while the ι_a-values are odd. So v_τ = 1 for each of the four elements, and ϖ_1 = α/τ, ϖ_2 = α'/τ,
ϖ_3 = β/τ, ϖ_4 = β'/τ are integral generators of 𝔓_1, ..., 𝔓_4 (α vanishes at 𝔓_1: 5 − 11 + 6 = 0, etc.).
N_{L/K}(ϖ_1) = (24 − 7ω)/τ^2 = π·u with u a totally positive unit, i.e. a square in K (all of 24 − 7ω, π, τ are
positive at σ_1 and σ_2); likewise N_{L/K}(ϖ_3) ∈ π̄ K^{*2}. Hence N_{L/Q}(ϖ_i) = +53.

Residue symbols (mod squares ϖ_i ≡ (numerator)·τ):

| element | at 𝔓_1 | at 𝔓_2 | at 𝔓_3 | at 𝔓_4 |
|---|---|---|---|---|
| τ = 2+ω | 13: + | 13: + | 45: − | 45: − |
| η ≡ τ̄ = 3−ω | −8: − | −8: − | −40: + | −40: + |
| α | 0 | −12: − | −33: − | 10: + |
| α' | −12: − | 0 | 10: + | −33: − |
| β | 22: − | 10: + | 0 | 43: + |
| β' | 10: + | 22: − | 43: + | 0 |
| ϖ_1 | 0 | − | + | − |
| ϖ_2 | − | 0 | − | + |
| ϖ_3 | − | + | 0 | − |
| ϖ_4 | + | − | − | 0 |
| κ = 1 + 2γ | 13: + | −11: + | 11: + | −9: + |

(Values used: (2/53) = (3/53) = (5/53) = −1, (7/53) = (11/53) = (13/53) = +1, (19/53) = −1, (29/53) = +1,
(43/53) = +1, (−1/53) = +1.)

Descent. By Lemma 3.2, e = f = 0. By Lemma 2.2(c), N_{L/Q}(δ) > 0, and N_{L/Q}(γ) = −1, N_{L/Q}(η) = 1, so b = 0.
So δ = η^c ϖ_i. Lemma 2.2(a) with i the index of the odd-valuation prime:
- i = 1, c = 0: values at 𝔓_2, 𝔓_3, 𝔓_4: (−)(+), (+)(−), (−)(+) = −, −, −: passes. c = 1 multiplies by
  (−, +, +): fails.
- i = 2, c = 0: at 𝔓_1, 𝔓_3, 𝔓_4: (−)(+), (−)(+), (+)(−) = −, −, −: passes; c = 1 multiplies by (−, +, +): fails.
- i = 3, c = 0: at 𝔓_1, 𝔓_2, 𝔓_4: (−)(−), (+)(+), (−)(−) = +, +, +: passes; c = 1 multiplies by (−, −, +): fails.
- i = 4, c = 0: at 𝔓_1, 𝔓_2, 𝔓_3: (+)(+), (−)(−), (−)(−) = +, +, +: passes; c = 1 fails likewise.
So δ ∈ {ϖ_1, ϖ_2, ϖ_3, ϖ_4}.

2-adic invariant (Lemma 3.1(b)). Each ϖ_i is positive at r_− (σ_2(ω) ≈ −1.56, γ(r_−) ≈ −2.85: α ≈ 3.7, α' ≈ 9.4,
β ≈ 0.58, β' ≈ 6.3, τ ≈ 0.44). Its only odd prime is 𝔓_i, where (κ/𝔓_i) = +1 by the table. At 𝔓_47:
α ≡ 8, α' ≡ 9, β ≡ 1, β' ≡ 2 are squares mod 47 and τ ≡ 22 is not, so (ϖ_i/𝔓_47) = −1. Hence I_2(ϖ_i) = −1 for
all i, contradicting Theorem 3.3. ∎

So C_53 is a counterexample to the Hasse principle, proved by finitely many Legendre symbols, without modular
symbols or L-values.

## 5. Machine evaluation of the criterion (check, not proof)

A short C++ program (descent_check.cpp in this package) runs the descent of Sections 2 and 3 for odd or even
squarefree d (17, 47 ∤ d): it finds generators ϖ for the degree-one primes of L above each p | d by search, applies
Lemma 2.2 to every δ = γ^b η^c τ^e ρ^f ∏ ϖ_p, and compares (K-class of N_{L/K}δ, e, I_2(δ)) with the set realised by
primitive 2-adic points of C_d, obtained by sampling (x,z) and evaluating I_2 by Lemma 3.1(b). For d ≡ 5 (mod 8)
the sampled set is exactly the one of Lemma 3.2. For d ≡ 1 (mod 8) it is {((1,1), e = 0, +1), ((5,5), e = 0, +1)};
for d ≡ 3 (mod 4) both values of I_2 occur (the 2-adic test then only links I_2 with the parity of e).

Results for the 24 twists of 2612.00656 not covered by [FT]:

- Ruled out (C_D(Q) = ∅): D = 53, 149, 281, 509, 593, 613, 733, 797, 1237, 1381, 1453, 1709, 1733, 1753, 1777.
  For the eleven with D ≡ 5 (mod 8) this is an instance of Theorem 3.3 (Lemma 3.2 proved by hand); D = 53 is
  Theorem 4.1. For D = 281, 593, 1753, 1777 (≡ 1 mod 8) it also uses the sampled 2-adic set for d ≡ 1 (mod 8),
  whose analogue of Lemma 3.2 was checked by machine only.
- Not ruled out (every test passes for 4 classes): D = 268, 604, 716, 977, 1016, 1577, 1597, 1852, 1868.
- Consistency: of the 122 soluble twists in Table 2 of 2612.00656, all 117 with 17, 47 ∤ d survive the criterion
  (the program never rules out a curve that has a point). Every twist already ruled out in [FT] is also ruled out
  here.
- Prime twists d = q ≡ 5 (mod 8), q < 6000, C_q locally soluble: 49 primes, of which 24 are ruled out.

## 6. The first descent never decides a prime twist

**Proposition 6.1.** Let q ≡ 1 (mod 4) be prime with C_q everywhere locally soluble. Then the descent over K
([FT] Theorem 6) does not rule out C_q: the class δ = π (π totally positive, N(π) = q) passes (T2) and (Tq).

*Proof.* Here u = 1 and δ ∈ {π, π̄}. Local solubility gives (ε/π) = 1 ([FT] Prop. 4). Hilbert reciprocity for
(ε, π) in K: odd places give (ε/π) = 1 and 1, real places give 1 (π ≫ 0), so at 2,
(ι_a ε, X)_2 (ι_b ε, Y)_2 = (5, X)_2 (3, Y)_2 = (−1)^{(Y−1)/2} = 1 for the unit classes X = ι_a π, Y = ι_b π. Hence
Y ≡ 1 (mod 4); XY ≡ q ≡ 1 (mod 4) gives X ≡ 1 (mod 4). So (X, Y) ∈ {(1,1), (5,5)} if q ≡ 1 (mod 8) and
{(1,5), (5,1)} if q ≡ 5 (mod 8), all in T; the same holds for π̄ (pair swapped). (Tq) asks (−ε/π) = 1, true, and
(−√17 π̄/π) = 1. Write π = a + bω (gcd(a,b) = 1); π − π̄ = b√17, so π̄ ≡ −b√17 (mod π) and
(−√17 π̄/π) = (−1/π)(√17/π)(−b/π)(√17/π) = (b/π) = (b/q), using (−1/q) = 1 and b ∈ Z. If b is odd, (b/q) = (q/|b|) = (a^2/|b|) = 1.
If b = 2^k b' with b' odd: (b'/q) = 1 as before; k = 1 is impossible (it gives q ≡ 3 mod 4), k = 2 gives (2/q)^2 = 1,
and k ≥ 3 gives q ≡ a^2 ≡ 1 (mod 8), so (2/q) = 1. ∎

Thus every prime-discriminant failure with D > 0 needs at least the full descent; Theorem 3.3 is the first point
where such curves can be decided.

## 7. Remarks and open questions

1. For the nine twists in Section 5 that survive, the program finds everywhere locally soluble 2-coverings
   D → C_D. If, as 2612.00656 states, C_D(Q) = ∅, then [C_D] = 2[D] with [D] of order 4 in Sha(E^D), so Sha(E^D)
   contains (Z/4)^2 (Cassels' pairing is alternating). This is conditional on 2612.00656 and on the machine
   evaluation; an unconditional proof of emptiness for these nine needs a 4-descent or the Cassels–Tate pairing on
   Sha[4].
2. Infinitely many prime-discriminant failures. For q ≡ 5 (mod 8) the criterion reduces to Legendre symbols of
   generators of primes above q at the other primes above q (a "spin" in the sense of Friedlander–Iwaniec–Mazur–
   Rubin) together with 2-adic data. In the data, q = 149 and q = 293 have the same values of (ε/π)_4, (17/q)_4,
   (q/17)_4 and a, b mod 8, but 149 is ruled out and 293 is soluble (t = −1226/107), so the outcome is not a
   Frobenius condition in the obvious fields. An equidistribution theorem for these spins would give infinitely many
   (about half of the locally soluble q ≡ 5 mod 8 in the data). Open.
3. The 17-adic case 17 | d and the cases 47 | d are not covered by the program (they were all decided in [FT]).

## Credits

- Hexagon 2612.00656, "Exactly 57 Fricke twists of X_0(17) with |D| ≤ 2000 fail the Hasse principle"
  (AI-produced, unrefereed): the equation, the lists of failures and of soluble twists with rational points used as
  a consistency check.
- J. W. S. Cassels, "Second descents for elliptic curves" (J. reine angew. Math. 494, 1998) and the descent by the
  étale algebra of the quartic (Birch–Swinnerton-Dyer; Cassels, Lectures on Elliptic Curves) for the method.
- J. Friedlander, H. Iwaniec, B. Mazur, K. Rubin, "The spin of prime ideals" (Invent. Math. 193, 2013), for the
  notion in Remark 2.
