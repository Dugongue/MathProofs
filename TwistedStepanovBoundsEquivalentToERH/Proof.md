# Proofs

Notation. L/Q is a finite Galois extension with group G, discriminant d_L, degree n_L. For a conjugacy class C of G,

  ψ(x;C) = Σ_{p^k ≤ x, p ∤ d_L, Frob_p^k ∈ C} log p,

the sum over prime powers (Frob_p^k means the k-th power of a Frobenius element, whose class is well defined).
ψ(x) = Σ_{n ≤ x} Λ(n). For a character χ of G, ψ(x,χ) = Σ_C χ(C) ψ(x;C). For a number field K, ψ_K(x) =
Σ_{N𝔞 ≤ x} Λ_K(𝔞). Throughout, "O" constants may depend on L, θ, k but never on x.

## 0. Tools

(T1) Landau's theorem. Let G: [x_0,∞) → [0,∞) be locally integrable, and suppose F(s) = ∫_{x_0}^∞ G(x) x^{-s-1} dx
converges for some real s. Let σ_c be its abscissa of convergence. Then F is holomorphic on Re s > σ_c and F cannot
be continued holomorphically to any neighbourhood of the real point s = σ_c. (Landau; see Ingham, The Distribution
of Prime Numbers, or Montgomery–Vaughan, Multiplicative Number Theory I, Lemma 15.1.)

(T2) ζ(σ) < 0 for 0 < σ < 1. Indeed (1 − 2^{1−σ}) ζ(σ) = η(σ) = Σ_{n≥1} (−1)^{n−1} n^{−σ}, an alternating series with
terms decreasing to 0, so η(σ) > 0, while 1 − 2^{1−σ} < 0. In particular ζ has no real zero in (0,1).

(T3) Brauer. For every irreducible χ of G, the Artin L-function L(s,χ) is meromorphic on C; it is holomorphic and
non-vanishing on Re s ≥ 1 except for the pole of ζ at s = 1 when χ = 1. Artin formalism:
ζ_L(s) = Π_χ L(s,χ)^{χ(1)}, and for a subfield K = L^H, ζ_K(s) = L(s, Ind_H^G 1) = Π_χ L(s,χ)^{m_χ}, m_χ = dim V_χ^H ≥ 0,
with m_1 = 1.

(T4) For χ irreducible, −L'/L(s,χ) = Σ_{p ∤ d_L} Σ_k χ(Frob_p^k) log p · p^{−ks} + R_χ(s), where R_χ is the finite
sum over ramified p of −(d/ds) log det(1 − Frob_p p^{−s} | V^{I_p})^{−1}; each such determinant is a polynomial in
p^{−s} with roots on Re s = 0, so R_χ is holomorphic on Re s > 0. By partial summation, for Re s > 1,
Σ_{p∤d_L,k} χ(Frob_p^k) log p · p^{−ks} = s ∫_1^∞ ψ(x,χ) x^{−s−1} dx.

(T5) Zero-free half-plane ⇒ error term. If ζ(s) ≠ 0 on Re s > θ (θ ∈ [1/2,1)), then ψ(x) = x + O(x^θ log^2 x). (Truncated
explicit formula with N(T+1) − N(T) ≪ log T; Ingham, Ch. IV.)

## 1. Theorem A (upper-bound version)

Hypothesis (U): there are A, k, x_0 with ψ(x;C) ≤ (|C|/|G|) x + A x^θ log^k x for every class C and x ≥ x_0.

Step 1 (ψ upper bound). Σ_C ψ(x;C) = ψ(x) − ψ_ram(x), where ψ_ram(x) = Σ_{p | d_L} Σ_{p^k ≤ x} log p ≤ ω(d_L) log x.
Summing (U) over the h classes: ψ(x) ≤ x + hA x^θ log^k x + ω(d_L) log x.

Step 2 (ζ zero-free on Re s > θ). Put G(x) = x + hA x^θ log^k x + ω(d_L) log x − ψ(x) ≥ 0 for x ≥ x_0. For Re s > 1,

  F(s) = ∫_{x_0}^∞ G(x) x^{−s−1} dx = 1/(s−1) + hA M_k(s) + ω(d_L)/s^2 + ζ'(s)/(s ζ(s)) − E(s),

where M_k(s) = ∫_1^∞ x^{θ−s−1} log^k x dx = k!/(s−θ)^{k+1}, and E(s) = ∫_1^{x_0} (x + hA x^θ log^k x + ω(d_L) log x −
ψ(x)) x^{−s−1} dx is entire. (Here we used −ζ'/ζ(s) = s ∫_1^∞ ψ(x) x^{−s−1} dx.) Since ζ'/ζ(s) = −1/(s−1) + (holomorphic
near 1), ζ'(s)/(sζ(s)) = −1/(s−1) + (holomorphic near 1), so the right side is meromorphic on C with poles only at
s = θ, s = 0, and at zeros of ζ (where ζ'/ζ has simple poles). By (T2) there is no zero of ζ in (θ,1), none on
[1,∞) (Euler product and non-vanishing on Re s = 1), so the right side is holomorphic on a neighbourhood of the real
half-line (θ,∞). F converges for real s > 1, so by (T1) its abscissa σ_c is a point where F has no holomorphic
continuation; since F equals the right side on Re s > max(σ_c,1) and the right side is holomorphic near every real
point > θ, we get σ_c ≤ θ. Hence F is holomorphic on Re s > θ, so ζ'/ζ is holomorphic on Re s > θ (the other terms are),
so ζ(s) ≠ 0 there.

Step 3 (two-sided for ψ). By (T5), ψ(x) = x + O(x^θ log^2 x).

Step 4 (lower bound for each class). For a fixed class C,
ψ(x;C) = ψ(x) − ψ_ram(x) − Σ_{C' ≠ C} ψ(x;C') ≥ x − O(x^θ log^2 x) − Σ_{C'≠C} ((|C'|/|G|)x + A x^θ log^k x)
= (|C|/|G|) x − O(x^θ log^{max(k,2)} x). With (U): |ψ(x;C) − (|C|/|G|)x| = O(x^θ log^{k'} x), k' = max(k,2).

Step 5 (Artin L-functions). For χ irreducible nontrivial, ψ(x,χ) = Σ_C χ(C)(|C|/|G|) x + O(x^θ log^{k'} x) =
⟨χ,1⟩ x + O(...) = O(x^θ log^{k'} x). Hence s ∫_1^∞ ψ(x,χ) x^{−s−1} dx converges absolutely and locally uniformly on
Re s > θ and is holomorphic there. By (T4), −L'/L(s,χ) is holomorphic on Re s > θ. By (T3) L(s,χ) is meromorphic; a
zero or pole of order m ≠ 0 at s_0 would give L'/L a simple pole with residue m. So L(s,χ) is holomorphic and
non-vanishing on Re s > θ.

Step 6 (ζ_L and subfields). ζ_L = ζ Π_{χ≠1} L(s,χ)^{χ(1)} and ζ_K = ζ Π_{χ≠1} L(s,χ)^{m_χ} for every K ⊂ L are
non-vanishing on Re s > θ. Every number field lies in some Galois L/Q. ∎

## 2. Theorem A (lower-bound version)

Hypothesis (L): ψ(x;C) ≥ (|C|/|G|)x − A x^θ log^k x for all C, x ≥ x_0. Summing: ψ(x) ≥ x − hA x^θ log^k x − O(log x)
(the ramified part is non-negative, so in fact ψ(x) ≥ Σ_C ψ(x;C)). Put G(x) = ψ(x) − x + hA x^θ log^k x ≥ 0. Its Mellin
transform is −ζ'(s)/(sζ(s)) − 1/(s−1) + hA M_k(s) + (entire), again holomorphic near every real point > θ by (T2). Landau
gives ζ ≠ 0 on Re s > θ, (T5) gives two-sided ψ, and the upper bound per class follows as in Step 4 with the roles of
the inequalities exchanged: ψ(x;C) = ψ(x) − ψ_ram(x) − Σ_{C'≠C} ψ(x;C') ≤ x + O(x^θ log^2 x) − Σ_{C'≠C}((|C'|/|G|)x −
A x^θ log^k x). Steps 5–6 apply verbatim. ∎

## 3. A' (converse, KNOWN-IMPLICATION)

Suppose ζ_L(s) ≠ 0 on Re s > θ. Fix C and g ∈ C, let H = ⟨g⟩ and E = L^H. Deuring's reduction expresses ψ(x;C), up to
an error O(n_L x^{1/2} + log d_L · log x) coming from primes of E of degree ≥ 2 and ramified primes, as
(|C| |H| / |G|) · ψ_E(x; g), where ψ_E(x;g) counts prime powers of E unramified in L with Frobenius g in the cyclic
group H. By orthogonality ψ_E(x;g) = |H|^{−1} Σ_{λ ∈ Ĥ} λ̄(g) ψ_E(x,λ), and each ψ_E(x,λ) is controlled by the zeros of
the Hecke L-function L(s,λ) of E. Since ζ_L = Π_λ L(s,λ) and each L(s,λ), λ ≠ 1, is entire, every zero of every L(s,λ)
is a zero of ζ_L. So all L(s,λ) are zero-free on Re s > θ, and the truncated explicit formula gives ψ_E(x,λ) =
δ_{λ=1} x + O(x^θ log^2 x). (Lagarias–Odlyzko, "Effective versions of the Chebotarev density theorem", 1977, with
θ = 1/2; the argument is the same for any θ.) This gives two-sided bounds, in particular both (U) and (L). ∎

So for each L: (U) ⇔ (L) ⇔ two-sided ⇔ [ζ_L ≠ 0 on Re s > θ] ⇔ [ζ_L ≠ 0 and all L(s,χ), χ ∈ Irr(G) nontrivial, holomorphic
on Re s > θ]. This contains D: zero-freeness of ζ_L alone already forces holomorphy of all Artin L-functions of L/Q on
Re s > θ. For θ = 1/2, the functional equation of L(s,χ) (Artin, via Brauer) maps 0 < Re s < 1/2 to 1/2 < Re s < 1 with
χ replaced by χ̄, and for Re s ≤ 0 the reflected value lies in Re ≥ 1 where (T3) applies and the gamma factors have no
zeros; so L(s,χ) has no pole off Re s = 1/2. Artin's conjecture is thereby reduced (under ERH) to the absence of poles
ON the critical line. (This is folklore; we include the argument.)

## 4. Theorem B (untwisted bounds see everything except real zeros)

Precise statement B. (B1) If ψ_L(x) ≤ x + A x^θ log^k x for x ≥ x_0, then ζ_L has no zero with real part
> max(θ, β_L), where β_L is the largest real zero of ζ_L in (θ,1) (β_L := θ if there is none); in particular, if ζ_L has
no real zero in (θ,1), then ζ_L ≠ 0 on Re s > θ. (B2) Conversely, if every zero of ζ_L with real part > θ is real, then
ψ_L(x) ≤ x + O(x^{θ+ε}) for every ε > 0.

Proof of B1. The Landau argument of §1 Step 2 applied to G = x + A x^θ log^k x − ψ_L(x) ≥ 0: the continuation
1/(s−1) + A M_k(s) + ζ_L'(s)/(sζ_L(s)) is holomorphic near every real point of (max(θ,β_L), ∞) (zeros of ζ_L in
[θ+δ,1] are finitely many for each δ > 0, so β_L is well defined), hence σ_c ≤ max(θ,β_L), and ζ_L'/ζ_L is holomorphic
on Re s > max(θ,β_L). Note that real zeros are genuinely not excluded: ζ_L'/(sζ_L) has residue +m/β > 0 at a real zero β
of order m, consistent with positivity.

Proof of B2. The finitely many real zeros β_1,…,β_r in [θ+δ,1) contribute −Σ_j m_j x^{β_j}/β_j to the explicit formula
for ψ_L(x) − x, and every remaining zero has real part ≤ θ + δ, so ψ_L(x) = x − Σ_j m_j x^{β_j}/β_j + O(x^{θ+δ} log^2 x).
Each subtracted term is positive, so ψ_L(x) ≤ x + O(x^{θ+δ} log^2 x).

Consequently untwisted upper bounds for every number field follow from "ERH except for real zeros", so they can never
exclude Siegel zeros, while (B1) shows they give everything else as soon as real zeros are excluded. A Siegel zero β of
L(s,χ_d) is a real zero of ζ_{Q(√d)} and of ζ_L for every L ⊃ Q(√d), and it is compatible with all untwisted upper
bounds. By contrast, for L = Q(√d), G = {1,σ}: ψ(x;{σ}) = (ψ(x) − ψ(x,χ_d))/2 + O(log x), and heuristically ψ(x,χ_d) ≈ −x^β/β, so ψ(x;{σ}) ≈ x/2 + x^β/(2β).
Rigorously: an upper bound ψ(x;{σ}) ≤ x/2 + O(x^θ log^k x) together with ψ(x) = x + O(x^θ log^2 x) (which follows,
as in §1 Steps 1–3, once the identity class also satisfies its upper bound) gives ψ(x,χ_d) ≥ −O(x^θ log^k' x), and the sign lemma C (L(s,χ_d)
is entire) then forbids a real zero in (θ,1). So the upper bound for the non-identity class fails at every exponent
θ < β. The twisted class is where the exceptional zero is seen.

## 5. Sign lemma C

Let χ ≠ 1 irreducible. If ψ(x,χ) ≥ −A x^θ log^k x for x ≥ x_0, put G = ψ(x,χ) + A x^θ log^k x ≥ 0 (absorbing the
ramified part, which is O(log x)). Its Mellin transform is −L'(s,χ)/(sL(s,χ)) + A M_k(s) + (holomorphic on Re s > 0).
At a real zero β ∈ (θ,1) of order m, −L'/(sL) has residue −m/β < 0. If σ_c > θ, then σ_c must be a real singularity in
(θ,1), i.e. a real zero or real pole of L(s,χ). At the largest such point s_1 = σ_c the function F(s) is, for real
s ↓ s_1, a Mellin transform of a non-negative function, hence positive and increasing as s decreases; near a simple
pole with residue r it behaves like r/(s − s_1), so r > 0. At a zero r = −m/s_1 < 0: contradiction. So σ_c is not a
real zero; real zeros are excluded right of any real pole, and if L(s,χ) has no real poles in (θ,1) then σ_c ≤ θ and
L(s,χ) is holomorphic and non-vanishing on Re s > θ. Symmetrically an upper bound gives G = A x^θ log^k x − ψ(x,χ) ≥ 0,
residue +m/β at a zero (allowed) and −m/β at a pole of order m (excluded). ∎

## 6. Calibration E

If an argument yields (U) with error A x^{1−α} log^k x for all classes of all Galois L/Q, Theorem A with θ = 1 − α
gives ζ_K(s) ≠ 0 on Re s > 1 − α for every number field K. For K = Q and any α > 0 this is a zero-free half-plane, which
is unknown (the best known region is Vinogradov–Korobov, σ > 1 − c (log |t|)^{−2/3}(log log |t|)^{−1/3}). So partial
Stepanov machinery yields new results about zeros only if it saves a power of x; a saving of size exp((log x)^a) does
not feed the half-plane argument, and turning it into a zero-free region would need a one-sided oscillation theorem
of Pintz type, which we have not checked.

In Stepanov–Bombieri over F_q the saving is the multiplicity √q at each fixed point, which gives the error q^{1/2}.
Translated (heuristic here; made precise as a "Stepanov datum", with a proof, in the companion package
ArithmeticStepanovInterfacesQLine, Corollary 4): the multiplicity mechanism must yield vanishing to order ≍ x^α at every prime of norm ≤ x (in the given
class), with α = 1/2 for ERH; any α > 0 already gives a new theorem.

## 7. The parity remark F (KNOWN, recalled)

For L = Q(μ_q), (U) says ψ(x;q,a) ≤ x/φ(q) + O_q(x^θ log^k x) for every a coprime to q. Sieve methods give
Brun–Titchmarsh ψ(x;q,a) ≤ (2 + o(1)) x/φ(q) for q ≤ x^{1−ε} (Montgomery–Vaughan with constant 2), and Selberg's parity
examples show sieve weights alone cannot lower the constant 2. It is known that lowering 2 to 2 − δ uniformly in a range
q ≤ x^c would exclude exceptional zeros (Motohashi; see Iwaniec, "Conversations on the exceptional character"). Bound
(U) has constant 1 for fixed q. Consistently with Theorem B/C, the auxiliary-function argument must therefore carry
information that sieve weights do not: in Stepanov's method this is the multiplicity at Frobenius-fixed points.
(Fixed q, x → ∞ differs from the uniform range of the parity statement, so this is a heuristic barrier, not a theorem.)
