# Uniform lower bounds for cyclic reduction densities: proofs

Status: written proof, not independently audited. Results marked "from ..." depend on statements announced by
L. Alpöge and coauthor, December 2026 (alpo.ge/statements_only.tar.gz); full proofs not yet public.

## 0. The announced statements used, exactly

**ExtendedRiemannHypothesis.lean, `Statement`.** For every number field F there is an entire function Z with
Z(s) = (s − 1)ζ_F(s) for Re s > 1 and with every zero of Z in Re s > 0 on the line Re s = 1/2. This is the Riemann
hypothesis for every Dedekind zeta function (the trivial zeros, in Re s ≤ 0, are not constrained). It is exactly the
hypothesis of the Lagarias–Odlyzko effective Chebotarev theorem for a Galois extension L/F, which needs the Riemann
hypothesis for ζ_L only.

**SerreUniformityQuestion.lean.** Three clauses are used.

* `SerreUniformityRatAbove (2^2^161)`: for every Weierstrass curve W over Q with Δ ≠ 0 and without complex
  multiplication (for every embedding and every period lattice with the given g₂, g₃, the multipliers of the
  lattice are rational integers), and every prime p > 2^(2^161), there is a basis e of the p-torsion such that every
  g ∈ GL₂(F_p) is realised by some σ ∈ Gal(Q̄/Q). That is: the mod-p image is all of GL₂(F_p).
* `LargeImageAbove (2^2^2^20)`: for every number field F, every non-CM elliptic curve W over F and every prime
  p > 2^(2^(2^20)) · [F:Q]⁴, the mod-p image contains SL₂(F_p) (`ContainsSpecialLinear`), and is GL₂(F_p) if p does
  not divide disc F.

We use only "image = GL₂(F_ℓ)" over Q for ℓ > L_Q := 2^(2^161), and "image ⊇ SL₂(F_ℓ)" over F of degree ≤ d for
ℓ > L_d := 2^(2^(2^20)) d⁴.

## 1. Setting and the density formula

Let F be a number field, E/F an elliptic curve without CM. For a prime ℓ let G(ℓ) = Gal(F(E[ℓ])/F) ⊂ GL₂(F_ℓ),
and for squarefree n let G(n) = Gal(F(E[n])/F), a subgroup of ∏_{ℓ|n} G(ℓ) (fibred product). Let
Ĝ = Gal(F(E[ℓ] : ℓ prime)/F) = lim G(n), with Haar probability measure μ, and write g_ℓ for the image of g in G(ℓ).

**Cyclicity criterion.** For 𝔭 of good reduction with residue characteristic p, E(k_𝔭) is cyclic iff there is no
prime ℓ with E[ℓ] ⊂ E(k_𝔭). For ℓ = p this never happens (E[p](k̄_𝔭) has order ≤ p). For ℓ ≠ p,
E[ℓ] ⊂ E(k_𝔭) iff 𝔭 splits completely in F(E[ℓ]), i.e. Frob_𝔭 has trivial image in G(ℓ).

**Good set.** Γ = {g ∈ Ĝ : g_ℓ ≠ 1 for every prime ℓ}. Put δ_E = μ(Γ).

**Lemma 1.1.** δ_E = Σ_{n ≥ 1} μ(n)/[F(E[n]):F], the series converging absolutely.

*Proof.* By Serre's open image theorem the index of G(n) in ∏_{ℓ|n} GL₂(F_ℓ) is bounded for squarefree n, so
[F(E[n]):F] ≫_E n⁴/ (bounded) and the series converges absolutely. For a finite set P of primes,
μ{g : g_ℓ ≠ 1 ∀ℓ ∈ P} = Σ_{n | ∏P} μ(n) μ{g_n = 1} = Σ_{n|∏P} μ(n)/[F(E[n]):F] by inclusion–exclusion; let P
increase to all primes (monotone convergence on the left, absolute convergence on the right). ∎

**Theorem 1 (density theorem).** Assume the Riemann hypothesis for ζ_{F(E[n])} for all squarefree n. Then
#{𝔭 : N𝔭 ≤ x, E(k_𝔭) cyclic} = δ_E · li(x) + o(x/log x).

Over Q this is Serre's 1977 theorem as written out by Murty (1983), with error term O_E(x^(5/6)(log x)^(2/3)) by
Cojocaru–Murty (2004); over number fields it is the theorem of Campagna–Stevenhagen (Haar-measure form). The only
analytic input is the Lagarias–Odlyzko theorem for the extensions F(E[n])/F, which needs the Riemann hypothesis for
ζ_{F(E[n])} alone. ExtendedRiemannHypothesis.lean asserts this for every number field. **Status: PROVED from
ExtendedRiemannHypothesis.lean (KNOWN-IMPLICATION).**

Everything below concerns the number δ_E = μ(Γ) and is pure group theory plus the announced open-image statements.

## 2. The entanglement lemma

**Lemma 2.1 (composition factors).** Let L ≥ 5 and M = ∏_{p ≤ L} p. Every nonabelian composition factor of a
subgroup H ⊂ ∏_{p≤L} GL₂(F_p), or of a quotient of such H, is isomorphic to A₅ or to PSL₂(F_p) for some prime
5 ≤ p ≤ L.

*Proof.* If H ⊂ A × B, then H ∩ (A × 1) is normal in H with quotient isomorphic to the projection of H to B; so the
composition factors of H are composition factors of subgroups of A or of B, and by induction of subgroups of the
factors GL₂(F_p). For H_p ⊂ GL₂(F_p): H_p ∩ (scalars) is cyclic, and the image in PGL₂(F_p) is, by Dickson's
classification, cyclic, dihedral, A₄, S₄, A₅, contained in a Borel subgroup (solvable), or contains PSL₂(F_p) with
index ≤ 2. Hence the nonabelian composition factors are A₅ or PSL₂(F_p) (p ≥ 5). Quotients have composition factors
among those of the group. ∎

**Lemma 2.2 (entanglement above the threshold).** Let L ≥ 5, M = ∏_{p≤L} p, and let ℓ > L be a prime with
G(ℓ) ⊇ SL₂(F_ℓ). Then F(E[ℓ]) ∩ F(E[M]) is an abelian extension of F of degree ≤ [G(ℓ) : SL₂(F_ℓ)] ≤ ℓ − 1, and
for every h ∈ G(M),

  μ(g_ℓ = 1 | g_M = h) ≤ (ℓ − 1)/|G(ℓ)| ≤ 1/(ℓ(ℓ + 1)).

If G(ℓ) = GL₂(F_ℓ) the bound improves to 1/(ℓ(ℓ² − 1)).

*Proof.* Q := Gal((F(E[ℓ]) ∩ F(E[M]))/F) is a quotient G(ℓ)/N and a quotient of G(M). Since ℓ > L ≥ 5,
PSL₂(F_ℓ) is simple and is not isomorphic to A₅ or to any PSL₂(F_p) with p ≤ L (|PSL₂(F_p)| = p(p² − 1)/2 is strictly
increasing in p, and PSL₂(F_ℓ) ≅ A₅ only for ℓ = 5 ≤ L). By Lemma 2.1, PSL₂(F_ℓ) is not a composition factor of Q.
Now N ∩ SL₂(F_ℓ) is normal in SL₂(F_ℓ), hence is 1, {±1} or SL₂(F_ℓ) (ℓ ≥ 5). In the first two cases
SL₂(F_ℓ)N/N ≅ SL₂(F_ℓ)/(N ∩ SL₂) is a normal subgroup of Q with composition factor PSL₂(F_ℓ), which is then a
composition factor of Q: impossible. So N ⊇ SL₂(F_ℓ) and |Q| ≤ [G(ℓ):SL₂(F_ℓ)] ≤ |F_ℓ^*| = ℓ − 1; Q is abelian since
G(ℓ)/SL₂ embeds in F_ℓ^* via det.

For the conditional probability: G(Mℓ) ⊂ G(M) × G(ℓ). If (h, 1) ∉ G(Mℓ) the probability is 0. Otherwise it equals
μ(g_{Mℓ} = (h,1))/μ(g_M = h) = |G(M)|/|G(Mℓ)| = 1/|Gal(F(E[Mℓ])/F(E[M]))| = 1/[F(E[ℓ]) : F(E[ℓ]) ∩ F(E[M])]
= |Q|/|G(ℓ)| ≤ (ℓ − 1)/|G(ℓ)|. With |G(ℓ)| ≥ |SL₂(F_ℓ)| = ℓ(ℓ² − 1) this is ≤ 1/(ℓ(ℓ + 1)); with
|G(ℓ)| = |GL₂(F_ℓ)| = ℓ(ℓ − 1)²(ℓ + 1) it is ≤ 1/(ℓ(ℓ² − 1)). ∎

**Lemma 2.3 (reduction to level M).** Under the hypotheses of Lemma 2.2 for every prime ℓ > L, let
Γ_M = {h ∈ G(M) : h_p ≠ 1 for every p ≤ L}. Then

  δ_E ≥ (|Γ_M|/|G(M)|) · (1 − Σ_{ℓ > L} β_ℓ),

where β_ℓ = 1/(ℓ(ℓ+1)) in general and β_ℓ = 1/(ℓ(ℓ²−1)) if all G(ℓ), ℓ > L, are GL₂. Moreover δ_E > 0 iff
Γ_M ≠ ∅, as soon as Σ_{ℓ>L} β_ℓ < 1.

*Proof.* Γ = {g : g_M ∈ Γ_M} minus {g : g_ℓ = 1 for some ℓ > L}. Conditioning on g_M = h ∈ Γ_M and using the union
bound with Lemma 2.2, μ(Γ | g_M = h) ≥ 1 − Σ_{ℓ>L} β_ℓ. Sum over h ∈ Γ_M with weights 1/|G(M)|. If Γ_M = ∅ then
Γ = ∅. ∎

Telescoping: Σ_{n > L} 1/(n(n+1)) = 1/(L+1) and Σ_{n > L} 1/(n³ − n) = 1/(2L(L+1)).

## 3. Over Q: the determinant argument (Theorem 2)

Let F = Q, E non-CM, L ≥ 5 with G(ℓ) = GL₂(F_ℓ) for all ℓ > L, M = ∏_{p≤L} p. The Weil pairing gives
det: G(M) → (Z/M)^* = ∏_{p≤L} F_p^*, which is surjective because Q(ζ_M) ⊂ Q(E[M]) and Gal(Q(ζ_M)/Q) = (Z/M)^*.
Let H = ker(det) ⊂ G(M) and G₂ = ker(G(M) → G(2)).

Let T = {c ∈ (Z/M)^* : c_p ≠ 1 for every odd p ≤ L}, so |T|/φ(M) = ∏_{3≤p≤L} (p − 2)/(p − 1). If det h ∈ T then
h_p ≠ 1 for every odd p ≤ L. So Γ_M ⊇ {h : det h ∈ T, h_2 ≠ 1}, and we bound the proportion of the latter.
The fibres det^(−1)(c) are cosets of H, each of size |H|.

*Case A: H ⊄ G₂.* The image H̄ of H in G(2) is nontrivial, so in every coset hH the proportion of elements with
h_2 = 1 is ≤ 1/|H̄| ≤ 1/2. Hence |Γ_M|/|G(M)| ≥ (1/2)|T|/φ(M).

*Case B: H ⊂ G₂.* Then reduction mod 2 factors through det: there is a homomorphism ψ: (Z/M)^* → G(2) with
h_2 = ψ(det h). The image of ψ is G(2), which is nontrivial (Q(E[2]) ≠ Q) and abelian, hence cyclic of order k = 2
or 3 (G(2) ⊂ GL₂(F₂) ≅ S₃). Write ψ(c) = ∏_p ψ_p(c_p) with characters ψ_p of F_p^* of order dividing k, and
P₀ = {p : ψ_p ≠ 1} ≠ ∅ (odd primes only, F₂^* being trivial). Choose c uniformly in T, i.e. c_p uniform in
F_p^* \ {1}, independently.

* k = 2. For p ∈ P₀ put X_p = ψ_p(c_p) ∈ {±1}. Then P(X_p = −1) = ((p−1)/2)/(p−2), so E[X_p] = −1/(p − 2): this is
  −1 for p = 3 and lies in [−1/3, 0) for p ≥ 5. P(ψ(c) ≠ 1) = (1 − ∏_{p∈P₀} E[X_p])/2. If P₀ = {3}, this is 1;
  otherwise |∏ E[X_p]| ≤ 1/3 and the probability is ≥ 1/3.
* k = 3. Every p ∈ P₀ has p ≡ 1 (mod 3), p ≥ 7. For a nontrivial character χ of μ₃,
  E[χ(ψ_p(c_p))] = [((p−1)/3 − 1) + ((p−1)/3)(ω + ω²)]/(p − 2) = −1/(p − 2), of absolute value ≤ 1/5. By Fourier
  analysis on μ₃, P(ψ(c) = 1) = (1/3)(1 + 2 Re ∏_{p∈P₀} E[χ(ψ_p(c_p))]) ≤ (1/3)(1 + 2/5) = 7/15, so
  P(ψ(c) ≠ 1) ≥ 8/15.

In all cases |Γ_M|/|G(M)| ≥ (1/3) |T|/φ(M). With Lemma 2.3 (GL₂ case):

**Theorem 2.** δ_E ≥ (1/3)(1 − 1/(2L(L+1))) ∏_{3≤p≤L} (p − 2)/(p − 1).

*Numerical form.* (p−2)/(p−1) = (1 − 1/p)(1 − 1/(p−1)²). The second factor has product over p ≥ 3 equal to the
twin-prime constant C₂ = 0.6601... (and every partial product is ≥ C₂). By Rosser–Schoenfeld,
∏_{p≤L}(1 − 1/p) > e^(−γ)/log L · (1 − 1/(2 log² L)) for L > 1, so ∏_{3≤p≤L}(1 − 1/p) > 1.1229 (1 − 1/(2log²L))/log L.
For L ≥ 37 this gives δ_E ≥ 0.24/log L. (For small L the exact product is larger.) **PROVED, unconditional as a
statement about the constant δ_E.**

**Remark 7 (Serre's criterion).** The argument shows Γ_M ≠ ∅ whenever Q(E[2]) ≠ Q (T ≠ ∅ and the proportions above
are positive), and Γ_M = ∅ trivially if G(2) = 1. With Lemma 2.3 this reproves δ_E > 0 ⟺ Q(E[2]) ≠ Q for non-CM E/Q.

**Corollary 3.** By `SerreUniformityRatAbove (2^2^161)` one may take L = 2^(2^161) for every non-CM E/Q. Then
log L = 2^161 log 2, and δ_E ≥ 0.24/(0.6932 · 2^161) > 0.34 · 2^(−161) > 2^(−163). With Theorem 1: for every non-CM
E/Q with Q(E[2]) ≠ Q, #{p ≤ x : E(F_p) cyclic} ≥ 2^(−164) x/log x for all x ≥ x₀(E). **PROVED from
ExtendedRiemannHypothesis.lean and SerreUniformityQuestion.lean.**

**Corollary 4.** If every non-CM E/Q has surjective mod-ℓ image for ℓ > 37 (Serre's question in its classical form,
not part of the announcement), take L = 37: ∏_{3≤p≤37}(p−2)/(p−1) = 0.19747..., so δ_E ≥ (1/3)(0.9996)(0.19747)
> 0.065.

## 4. Number fields (Theorem 5, Corollary 6)

Let [F:Q] ≤ d, E/F non-CM, L = L_d = 2^(2^(2^20)) d⁴, M = ∏_{p≤L} p. By `LargeImageAbove`, G(ℓ) ⊇ SL₂(F_ℓ) for every
prime ℓ > L. Lemma 2.3 with β_ℓ = 1/(ℓ(ℓ+1)) gives Σβ_ℓ ≤ 1/(L+1) and

  δ_{E/F} > 0 ⟺ Γ_M ≠ ∅, and then δ_{E/F} ≥ (1/|G(M)|)(L/(L+1)).

Since |G(M)| ≤ ∏_{p≤L} |GL₂(F_p)| < ∏_{p≤L} p⁴ = e^(4θ(L)) and θ(L) < 1.01624 L (Rosser–Schoenfeld),
δ_{E/F} ≥ (1/2) e^(−4.07 L) ≥ e^(−5L). This is Theorem 5 with c(d) = exp(−5 L_d). **PROVED from
ExtendedRiemannHypothesis.lean and SerreUniformityQuestion.lean.**

Corollary 6 is the equivalence δ_{E/F} > 0 ⟺ Γ_M ≠ ∅: a condition on the finite group G(M_d). Over a general F
the determinant is not onto (Z/M)^* (only onto Gal(F(ζ_M)/F)), which is why no closed-form criterion like Serre's
is available; Campagna–Stevenhagen exhibit vanishing for non-obvious entanglement reasons.

## 5. Adversarial self-check

* Quantifiers: c(d) depends on d only, not on F or E; the threshold in `LargeImageAbove` depends only on [F:Q]. The
  clause "Full if p ∤ disc F" is not needed: Lemma 2.2 uses only G(ℓ) ⊇ SL₂.
* The union bound in Lemma 2.3 is conditional on g_M = h only; the conditional probabilities for different ℓ need not
  be independent, and are not assumed to be.
* Lemma 2.2 requires ℓ > L ≥ 5 so that PSL₂(F_ℓ) is simple and different from A₅; this is why L ≥ 5 is imposed.
* The bound 1/|H̄| ≤ 1/2 in Case A is the proportion of a coset of H mapping to the identity of G(2): the coset maps
  onto a coset of H̄, which contains the identity at most once per |H̄| elements. Correct.
* CM curves are excluded: both announced clauses carry the non-CM hypothesis, and Lemma 2.2 genuinely fails for
  Cartan normalisers.
* Weakest step: the density theorem over number fields (Theorem 1 for F ≠ Q), cited from Campagna–Stevenhagen.
  Over Q the cited input is Murty's write-up of Serre's argument.

## References

F. Campagna, P. Stevenhagen, Cyclic reduction of elliptic curves (arXiv 2001.00028). A. C. Cojocaru, M. R. Murty,
Cyclicity of elliptic curves modulo p and elliptic curve analogues of Linnik's problem, Math. Ann. 330 (2004).
L. E. Dickson, Linear Groups (1901). N. Jones, Averages of elliptic curve constants, Math. Ann. 345 (2009).
N. Jones, S. M. Lee, On the acyclicity of reductions of elliptic curves modulo primes in arithmetic progressions
(arXiv 2206.00872). J. C. Lagarias, A. M. Odlyzko, Effective versions of the Chebotarev density theorem (1977).
M. R. Murty, On Artin's conjecture, J. Number Theory 16 (1983). J. B. Rosser, L. Schoenfeld, Approximate formulas
for some functions of prime numbers, Illinois J. Math. 6 (1962). J.-P. Serre, Résumé des cours 1977–78; Propriétés
galoisiennes des points d'ordre fini des courbes elliptiques, Invent. Math. 15 (1972).
L. Alpöge and coauthor, announced statements, December 2026 (alpo.ge/statements_only.tar.gz).
