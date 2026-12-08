# Obstructions for an absolute Frobenius-plus-derivation structure on Spec O_F: proofs

Setting. The reconstruction of the announced programme (index package AlpogeCommonProofReconstruction) posits one
structure on Spec O_F: Frobenius-type maps φ_m (Adams operations, "degree m") and a log-derivation N on a
self-product, with N φ_m = m φ_m N, a Hodge metric at infinity, and four interface axioms (A1 trace, A2
Riemann–Roch with height control, A3 Cartier with sup-norm control, A4 Kodaira–Spencer), plus an archimedean
log-derivative lemma (I4). Below are obstruction statements that any realisation of this structure must evade,
with proofs or exact citations. Tags: PROVED (complete written proof), KNOWN (cited), KNOWN-IMPLICATION,
KILLED (a candidate reading shown false).

Notation. θ = q d/dq on Z[q^{±1}]; F_m^* f(q) = f(q^m); ψ(x) = Σ_{n≤x} Λ(n); for K/Q Galois with group G and a
conjugacy class C, ψ_C(x) = Σ log p over prime powers p^k ≤ x with p unramified in K and Frob_p^k ∈ C.

---

## K1. Frobenius lifts on O_F at every prime force F = Q (PROVED)

**Proposition K1.** Let F be a number field. Suppose that for every prime p there is a ring endomorphism ψ_p of
O_F with ψ_p(x) ≡ x^p (mod pO_F) for all x ∈ O_F. Then F = Q. More precisely, if 𝔭 | p is ramified, no ring
endomorphism of O_F lifts Frobenius modulo p.

*Proof.* (a) Every ring endomorphism σ of O_F is an automorphism of F restricted to O_F: its kernel is a prime ideal
P; if P ≠ 0 then O_F/P is finite of characteristic ℓ, but σ(Z) = Z embeds Z in O_F/P, impossible. So σ is injective
and extends to a field embedding F → F, which is an automorphism since [F:Q] is finite.

(b) Let p be a prime with 𝔭 | p, e(𝔭|p) ≥ 2, and suppose σ = ψ_p lifts Frobenius mod p. By the Chinese remainder
theorem choose π ∈ O_F with π ∈ 𝔭 ∖ 𝔭² and π ∉ 𝔮 for every prime 𝔮 ≠ 𝔭 above p. Then π^p ∈ 𝔭^p ⊂ 𝔭² and
pO_F ⊂ 𝔭^e ⊂ 𝔭², so σ(π) ∈ π^p + pO_F ⊂ 𝔭². Put 𝔮 = σ^{-1}(𝔭), a prime above p. Then π ∈ σ^{-1}(𝔭²) = 𝔮². If
𝔮 = 𝔭 this contradicts π ∉ 𝔭²; if 𝔮 ≠ 𝔭 it contradicts π ∉ 𝔮. So no such σ exists.

(c) Under the hypothesis, every prime is unramified in F, so |d_F| = 1 and F = Q by Minkowski's theorem. ∎

**Consequences (constraints, not kills).**
- The maps φ_m of the reconstruction cannot be ring endomorphisms of O_F, nor of any ring retracting onto O_F
  compatibly with Frobenius at a ramified prime. They must live on an auxiliary object (a q-line, Habiro-type ring,
  prismatization) with O_F only as the leg Δ.
- At a ramified prime even the local Frobenius lift on O_F ⊗ Z_p fails (part (b) is local). The Habiro ring of a
  number field in Garoufalidis–Scholze–Wheeler–Zagier is, to our knowledge, defined after inverting the
  discriminant, which matches (b) (cited from memory; to be checked against the paper).
- The term log|d_F| in the target inequality (A4, I1) is therefore produced exactly at the places where the
  Frobenius half of the structure is absent. Any construction must explain the different as a leg / log pole at
  ramified primes, not as a Frobenius phenomenon.

## K2. No additive absolute derivation (PROVED, elementary)

**Proposition K2.** For every torsion-free O_F-module M, every additive map D: O_F → M with D(xy) = xD(y) + yD(x)
is zero.

*Proof.* D(1) = D(1·1) = 2D(1), so D(1) = 0, so D vanishes on Z by additivity. For x ∈ O_F with minimal polynomial
f ∈ Z[T], 0 = D(f(x)) = f'(x)D(x), and f'(x) ≠ 0 (F has characteristic 0, f separable). M torsion-free gives
D(x) = 0. ∎

Hence an absolute log-derivation is either non-additive (Buium's p-derivations δ_p(x) = (φ_p(x) − x^p)/p, one
prime at a time), or valued in a torsion module (Ω_{O_F/Z} ≅ O_F/𝔇 up to isomorphism class, of length log|d_F|; it
is 0 for F = Q), or lives on an auxiliary object. In particular for F = Q the whole degree of the would-be absolute
Ω(log S) must come from log poles at S and from infinity.

## K3. Product-formula neutrality of the Cartier relation (PROVED; KILLS the global reading of A3)

The reconstruction proposes (A3): θ^k ∘ F_m^* = m^k F_m^* ∘ θ^k "with sup-norm control", read as a size saving of
k log m per derivative replacing the characteristic-p identity d ∘ F^* = 0.

**Proposition K3.** Let f ∈ Z[q^{±1}] ∖ {0}, m ≥ 2, k ≥ 0. Then
(i) θ^k(F_m^* f) = m^k F_m^*(θ^k f);
(ii) for the archimedean sup norm on |q| = 1, ‖θ^k F_m^* f‖_∞ = m^k ‖θ^k f‖_∞;
(iii) for each prime p and the Gauss norm |·|_p on coefficients, |θ^k F_m^* f|_p = |m|_p^k |θ^k f|_p;
(iv) the projective (Weil) height of the coefficient vector is unchanged: h(θ^k F_m^* f) = h(θ^k f).

*Proof.* (i) θ(q^{mn}) = mn q^{mn} = m F_m^*(θ q^n); induct on k. (ii) F_m^* is the substitution q ↦ q^m, a
surjection of the unit circle onto itself, so ‖F_m^* g‖_∞ = ‖g‖_∞; then use (i). (iii) F_m^* permutes coefficients
into new positions without changing them, so the Gauss norm is unchanged; use (i). (iv) The coefficient vector of
θ^k F_m^* f is m^k times that of θ^k f padded by zeros; projective height ignores scalars and zero entries. ∎

**Kill.** Under any normalisation in which heights are sums of local contributions satisfying the product formula,
A3 yields no global saving: the p-adic gain Σ_{p|m} k log|m|_p^{-1} = k log m is exactly the archimedean loss. In
characteristic p the saving is infinite because m = 0. Hence the reading "A3 = Archimedean/non-archimedean size
saving k log m" is KILLED for the standard metrics. A Stepanov-type argument transported along this relation must
obtain its saving elsewhere: either from a non-standard archimedean metric supplied by the new definition (one in
which θ is not of norm ≈ degree), or from the evaluation step (F_m^* f = f at "fixed points"), not from the
derivative step. This is a precise requirement on the archimedean component of any candidate object.

Remark (where the integer-is-at-least-one principle enters). A nonzero algebraic integer value divisible by m^k
has archimedean size ≥ m^{k/[F:Q]} on average over embeddings (Liouville / product formula). This is the arithmetic
replacement for "a nonzero function has at most deg zeros". It is exactly what makes the m^k factors cost as much
as they save.

## K4. The genus in A2 must grow with the scale (PROVED from Littlewood)

**Proposition K4.** There is no constant B such that |ψ(x) − x| ≤ B x^{1/2} for all large x. Indeed (Littlewood
1914) ψ(x) − x = Ω_±(x^{1/2} log log log x).

Consequence. In Bombieri–Stepanov over F_q the output is |N − q − 1| ≤ (const·g) q^{1/2} with g fixed. Any transport
whose Riemann–Roch input (A2) has a genus-type constant independent of the scale x would output |ψ(x) − x| ≤ B x^{1/2}
(or a one-sided version; Littlewood's Ω_± is two-sided, so it kills both one-sided bounds), which is false. So the
"effective genus at scale x" must be unbounded, at least log log log x infinitely often; RH itself is equivalent to
ψ(x) − x = O(x^{1/2} log² x), so log² x is the ceiling the route must reach. The same holds class-by-class for
Chebotarev (Ω-results for ψ(x, χ) follow by the same Landau–Littlewood argument for each Artin L-function with a zero
on the line). KILLED: any A2 with a scale-independent genus constant.

## K5. Class-wise upper bounds give ERH: the twist step is automatic (PROVED; standard logic)

**Proposition K5.** Let K/Q be Galois with group G. Suppose there are B, x_0 such that for every conjugacy class C
and every x ≥ x_0,

    ψ_C(x) ≤ (|C|/|G|) x + B x^{1/2} log² x.                                   (U)

Then (a) the Riemann hypothesis holds for ζ; (b) every Artin L-function L(s, χ) of K has neither zeros nor poles in
0 < Re s < 1 off the line Re s = 1/2; (c) ERH holds for ζ_K and for ζ_L for every subfield L of K.

*Proof.* (a) Primes ramified in K contribute O_K(log x) to ψ, so summing (U) over the h(G) classes,
ψ(x) ≤ x + h(G)B x^{1/2} log² x + O(log x). Put g(x) = x − ψ(x) + B' x^{1/2} log² x ≥ 0 for x ≥ x_0 (B' large).
Its Mellin transform G(s) = ∫_{x_0}^∞ g(x) x^{−s−1} dx equals, for Re s > 1, ζ'(s)/(sζ(s)) + 1/(s − 1) + B'·A(s)
+ E(s), where A(s) = ∫ x^{−s−1/2} log² x dx is holomorphic on Re s > 1/2 and E is entire (the part on [1, x_0]).
Landau's theorem: a Mellin transform of a nonnegative function has a singularity at the real point of its abscissa
of convergence σ_c. On the real segment (1/2, 1] the function G is holomorphic: the pole of ζ'/ζ at 1 cancels
against 1/(s − 1) (residues −1 and +1), and ζ(σ) ≠ 0 for 0 < σ < 1 since (1 − 2^{1−σ})ζ(σ) = Σ (−1)^{n−1} n^{−σ} > 0.
Hence σ_c ≤ 1/2 and ζ'/ζ is holomorphic in Re s > 1/2: RH for ζ. By the standard explicit formula,
ψ(x) = x + O(x^{1/2} log² x).
(b) For each C, ψ_C = ψ − Σ_{C'≠C} ψ_{C'} − O(log x) ≥ (|C|/|G|)x − B'' x^{1/2} log² x by (a) and (U). So
ψ_C(x) = (|C|/|G|)x + O(x^{1/2} log² x) for every C. For an irreducible character χ, ψ(x, χ) := Σ χ(Frob) log p (over
unramified prime powers) = Σ_C χ(C) ψ_C(x) = ⟨χ, 1⟩ x + O(x^{1/2} log² x), using Σ_C |C|χ(C) = |G|⟨χ,1⟩. Ramified
Euler factors change −L'/L by a function holomorphic in Re s > 0. Hence −L'(s, χ)/L(s, χ) − ⟨χ,1⟩/(s − 1) is
holomorphic in Re s > 1/2. L(s, χ) is meromorphic (Brauer), so it has no zeros or poles in Re s > 1/2 other than
the pole at 1 for χ = 1. The completed Λ(s, χ) = W(χ)Λ(1 − s, χ̄) and the Gamma factors are holomorphic and
non-vanishing in 0 < Re s < 1, so the same holds in 0 < Re s < 1/2.
(c) ζ_L = Π_χ L(s, χ)^{⟨χ, Ind_H^G 1⟩} for L = K^H; it is entire except at s = 1, so by (b) its zeros in the strip
lie on Re s = 1/2. ∎

Reading. In Bombieri's proof over F_q the lower bound comes from upper bounds for twisted Frobenius; over Q the
same works provided the Stepanov upper bound is available for every class C (the twisted self-product
Δ·(σ ∘ F_x)^{-1}Δ for σ ∈ C), with ζ's lack of real zeros as the only extra input. With the identity class alone
one gets only "ERH except real zeros", i.e. the Siegel-zero problem (agreeing with the round-1 L-function analysis).
Qualitative ERH needs only B = B(K); no uniformity in d_K is required. Poles of Artin L-functions on the critical
line are not excluded by this argument; that is where a converse theorem must enter for Artin holomorphy.

## K6. Bounded error terms are impossible; Nevanlinna's error does not transport (KNOWN; KILLED reading)

**KNOWN** (Stewart–Tijdeman 1986; constant improved by van Frankenhuysen): there are infinitely many coprime
a + b = c with log c ≥ log rad(abc) + κ (log rad / log log rad)^{1/2} for an absolute κ > 0 (Stewart–Tijdeman
obtained κ = 4 − ε). For Szpiro's exponent 6, Masser (1990) shows log|Δ_min| ≥ 6 log N + κ'(log N)^{1/2}/log log N
infinitely often (cited from memory; check before relying on the exact shape).

**Kill.** In characteristic 0 function fields the Kodaira–Spencer argument gives ε-free inequalities
(Mason–Stothers: deg c ≤ N₀(abc) − 1; Szpiro: deg Δ ≤ 6(2g_B − 2 + s)). Any arithmetic transport whose slope-1
instance reads h(x) ≤ N^{(1)}(x) + R with R = o((N/ log N)^{1/2}) is false over Q. In particular:
- the arithmetic Arakelov inequality cannot be h ≤ a·χ(F,S) + C with C independent of χ (ε = 0) in the abc slope;
- the archimedean log-derivative lemma (I4) cannot be the verbatim Nevanlinna lemma: Nevanlinna's error term
  O(log T(r) + log r) would translate to R = O(log h), contradicting Stewart–Tijdeman. Vojta already noted that
  the Nevanlinna error term does not carry over literally; the statement here is the quantitative form.
So the structure must contain an archimedean (or global) source of error of size at least (h/ log h)^{1/2} in the
abc slope; the announced constant shape (an ε with an explicit C(ε)) is consistent with this.

## K7. Weil's criterion relocates the Hodge-index barrier into A2/A3 (KNOWN-IMPLICATION)

Weil's positivity criterion (KNOWN; Weil 1952, Bombieri's exposition 2000): RH for ζ (resp. ζ_K) is equivalent to
positivity of the Weil distribution W(f * f^*) ≥ 0 for test functions f. If a candidate self-product carries an
intersection pairing for which A1 holds exactly (Δ·Γ_{F_n} equals the explicit-formula prime terms with the
archimedean terms matching the Weil distribution), then RH is equivalent to the Hodge-index inequality for that
pairing on the span of Δ and the Frobenius correspondences. Consequently a Stepanov proof through A1–A3 would prove
that Hodge-index inequality as a corollary. The difficulty (Deninger; Connes–Consani: an arithmetic Hodge index
theorem is missing) is relocated into the Riemann–Roch-with-height bound A2 and the archimedean part of A3; it is
not evaded. Any claim that A2 is "formal" must therefore contain content equivalent to RH.

## K8. Degree-aspect uniformity is constrained by Siegel zeros (KNOWN)

Granville–Stark (2000): abc over number fields uniform in the form
h(x) ≤ (1 + ε)(N^{(1)}(x) + log|d_F|/[F:Q]) + O_ε(1), with O_ε(1) independent of F, implies there are no
Siegel zeros for L(s, χ_{−d}). Masser (2002, "On abc and discriminants"): the discriminant term cannot be removed
from uniform abc (cited from memory). Audit consequence: an interface lemma whose constant is C(ε, [F:Q]) (as in
I4) does not reach Granville–Stark; one with C(ε) independent of the degree would also exclude Siegel zeros, i.e.
the Diophantine half would then contain an unconditional "no Siegel zeros" statement and must be checked against
the analytic difficulty of that statement.

## K9. Buium's arithmetic Kodaira–Spencer class vanishes on CM curves at split primes (KNOWN)

Buium's δ-modular form f^1 (arithmetic Kodaira–Spencer class) of an elliptic curve over W(k̄) vanishes exactly on
Serre–Tate canonical lifts of ordinary curves. A CM elliptic curve over a number field, at a prime of good ordinary
reduction not dividing the conductor of the CM order, is the canonical lift of its reduction (Deuring; Serre–Tate).
So a realisation of the Kodaira–Spencer axiom A4 by primewise Buium classes receives no contribution from a set of
primes of density 1/2 for every CM curve: its non-vanishing and degree must come from inert, bad and infinite
places. This is consistent with A4 (CM curves have bounded Faltings height up to twist) but rules out any proof of
A4 that sums local Buium contributions uniformly over all primes.

---

## What this does and does not show

It does not refute the programme. It fixes five places where a correct construction must do something not done by
the known candidates: (1) the discriminant must come from legs where no Frobenius lift exists (K1); (2) the
archimedean metric must break the product-formula symmetry of the Cartier relation (K3); (3) Riemann–Roch must
have a genus growing with the scale (K4); (4) the archimedean lemma must lose at least (h/ log h)^{1/2} (K6);
(5) a Stepanov proof through an exact trace formula implies a Hodge-index inequality (K7). K5 is a positive
reduction: class-wise upper bounds suffice for ERH, so the "twist step" needs no separate interface.

References. Bombieri, Counting points on curves over finite fields (Sém. Bourbaki 1973); Bombieri, Remarks on Weil's
quadratic functional (2000); Borger, Λ-rings and the field with one element (2009); Buium, Arithmetic Differential
Equations (2005); Granville–Stark, abc implies no Siegel zeros (Invent. Math. 2000); Littlewood, Sur la
distribution des nombres premiers (1914); Masser, Note on a conjecture of Szpiro (Astérisque 1990); Masser, On abc
and discriminants (Proc. AMS 2002); Minkowski; Stewart–Tijdeman, On the Oesterlé–Masser conjecture (1986);
van Frankenhuysen, A lower bound in the abc conjecture (2000); Weil, Sur les formules explicites (1952);
Garoufalidis–Scholze–Wheeler–Zagier, The Habiro ring of a number field (2024). L. Alpöge and coauthor,
announcement and statements, December 2026, alpo.ge/statements_only.tar.gz (announced, statements only).
