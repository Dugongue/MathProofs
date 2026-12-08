# Brauer's compositum problem and the announced analytic statements: proofs

Status: written proof, not independently audited. Results marked "from ..." depend on statements announced by
L. Alpöge and coauthor, December 2026 (alpo.ge/statements_only.tar.gz); full proofs not yet public.

## 0. The announced statements, exactly

* **ExtendedRiemannHypothesis.lean, `Statement`.** For every number field F there is an entire Z with
  Z(s) = (s − 1)ζ_F(s) on Re s > 1 and every zero of Z in Re s > 0 on Re s = 1/2. Equivalently: ζ_F(s) ≠ 0 for
  Re s > 0, Re s ≠ 1/2 (Z(1) = Res_{s=1} ζ_F ≠ 0 is automatic). Nothing is asserted about Re s ≤ 0.
* **ArtinHolomorphy.lean, `Statement` (= `ArtinConjecture`).** For every Galois extension L/K of number fields and
  every finite-dimensional complex representation ρ of Gal(L/K) that is nonzero, irreducible (only trivial invariant
  subspaces) and nontrivial (some ρ(g) ≠ 1): Euler factors exist at every finite place v (det(1 − z·ρ(Frob_v)) on the
  inertia invariants), and for every choice of them the finite Euler product ∏_v P_v(Nv^(−s))^(−1) on Re s > 1 has an
  entire continuation. This is Artin's conjecture for the finite part of L(s, ρ), over an arbitrary base K. (The
  Lean `IsFrobeniusAt` condition forces σQ = Q: if x ∈ Q then σx ∈ Q + x^q ⊂ Q, so σQ ⊆ Q and both are maximal.)
* **DedekindConjecture.lean, `Statement` = `Quotient ∧ Compositum`.** `Quotient`: for number fields k, K with an
  algebra map k → K, some entire g has g·ζ_k = ζ_K on Re s > 1. `Compositum`: for number fields K, M inside Q̄,
  some entire g has g·ζ_K·ζ_M = ζ_{K⊔M}·ζ_{K⊓M} on Re s > 1.

Orientation check for `Compositum`: K, M distinct quadratic fields, KM biquadratic with characters χ_K, χ_M, χ_Kχ_M:
ζ_{KM}ζ_Q/(ζ_Kζ_M) = L(s, χ_Kχ_M), entire. This is the orientation of Brauer's theorem (Brauer: true when K and M are
normal over K ⊓ M); the general case is "Brauer's problem" (Sato 1985).

## 1. The lemma

**Lemma 1.** Let G be a finite group, H₁, H₂ ≤ G, J = H₁ ∩ H₂, H = ⟨H₁, H₂⟩, and
θ = Ind_J^G 1 + Ind_H^G 1 − Ind_{H₁}^G 1 − Ind_{H₂}^G 1. For an irreducible complex representation V of G,

  ⟨θ, χ_V⟩ = dim V^J − dim(V^{H₁} + V^{H₂}) ≥ 0,

and ⟨θ, 1⟩ = 0. Hence θ is a character (of a genuine representation) not containing the trivial character.

*Proof.* Frobenius reciprocity: ⟨Ind_U^G 1, χ_V⟩ = ⟨1, Res_U χ_V⟩_U = dim V^U. A vector is fixed by H iff it is fixed
by H₁ and H₂, so V^H = V^{H₁} ∩ V^{H₂}. Hence
⟨θ, χ_V⟩ = dim V^J + dim(V^{H₁} ∩ V^{H₂}) − dim V^{H₁} − dim V^{H₂} = dim V^J − dim(V^{H₁} + V^{H₂}),
and V^{H₁} + V^{H₂} ⊆ V^J since J ⊆ H₁, H₂. For V trivial: 1 + 1 − 1 − 1 = 0. ∎

The quotient analogue (classical): for U ⊆ U' ≤ G, Ind_U 1 − Ind_{U'} 1 has multiplicities dim V^U − dim V^{U'} ≥ 0
and trivial multiplicity 0.

## 2. Galois set-up

Let K, M ⊂ Q̄ be number fields, k = K ⊓ M, N the Galois closure of KM over k, G = Gal(N/k), H_K = Gal(N/K),
H_M = Gal(N/M). Then Gal(N/KM) = H_K ∩ H_M, and the fixed field of ⟨H_K, H_M⟩ is K ∩ M = k, so ⟨H_K, H_M⟩ = G.
By the Artin formalism (induction invariance, including the Euler factors at ramified primes),
ζ_F(s) = L(s, Ind_{Gal(N/F)}^G 1, N/k) for k ⊆ F ⊆ N. Therefore, on Re s > 1,

  ζ_{KM} ζ_k / (ζ_K ζ_M) = L(s, θ, N/k) = ∏_{χ ≠ 1 irreducible} L(s, χ, N/k)^{m_χ},  m_χ = ⟨θ, χ⟩ ≥ 0,

with θ as in Lemma 1 for H₁ = H_K, H₂ = H_M (and H = G, so Ind_H 1 = 1).

## 3. Theorem 2: Artin ⇒ Dedekind

Assume ArtinHolomorphy. Each L(s, χ, N/k), χ ≠ 1 irreducible, is entire (apply the Lean statement to the Galois
extension N/k, base k, which the statement allows). The finite product of nonnegative powers is entire and equals the
quotient on Re s > 1: this is `Compositum`. For `Quotient`, take N the Galois closure of K over (the image of) k and
the character Ind_{Gal(N/K)} 1 − 1, which is genuine without trivial constituent. ∎ **PROVED** (the Quotient half is
classical).

## 4. Theorem 3: unconditional cases of Brauer's problem

A finite group is an M-group if every irreducible character is induced from a linear character of a subgroup;
supersolvable groups (hence nilpotent groups) are M-groups (Huppert).

**Theorem 3.** If G = Gal(N/k) (N the Galois closure of KM over k = K ⊓ M) is an M-group, then
ζ_{KM}ζ_k/(ζ_Kζ_M) is entire. More generally it is entire whenever every irreducible χ with m_χ > 0 satisfies Artin's
conjecture.

*Proof.* Let χ ≠ 1 be irreducible, χ = Ind_U^G ψ with ψ linear on U. If ψ = 1 then χ = Ind_U 1 contains the trivial
character, so χ = 1: excluded. So ψ ≠ 1 and L(s, χ, N/k) = L(s, ψ, N/N^U), which by class field theory is the Hecke
L-function of a nontrivial finite-order character, hence entire (Hecke). Apply §2. ∎ **PROVED, unconditional.**

Examples: whenever [N : k] is a prime power, or G is abelian, dihedral, or any supersolvable group. Sato's method also
rests on Uchida's results for supersolvable groups; we did not check case by case that his Theorem 1 is contained in
Theorem 3. Not covered: closures whose group has a
non-monomial irreducible constituent in θ, e.g. groups involving SL₂(F₃), S₄, A₅.

## 5. Theorem 4: ERH controls Artin L-functions off the critical line (Heilbronn)

Let L/K be Galois with group G, and s₀ with Re s₀ > 0, Re s₀ ≠ 1/2. For irreducible χ put n_χ = ord_{s₀} L(s, χ, L/K)
(L(s, χ) is meromorphic by Brauer's induction theorem), and θ₀ = Σ_χ n_χ χ (Heilbronn character). For any character
φ, ord_{s₀} L(s, φ) = ⟨φ, θ₀⟩.

Case s₀ = 1: classical (L(1, χ) is finite and nonzero for χ ≠ 1). Assume s₀ ≠ 1. Let C ≤ G be cyclic and ψ a
character of C. Then L(s, Ind_C ψ, L/K) = L(s, ψ, L/L^C) is a Hecke L-function, entire if ψ ≠ 1, equal to ζ_{L^C}
if ψ = 1. Moreover ζ_{L^{ker ψ}} = ∏_{ψ'} L(s, ψ', L/L^C) over the characters ψ' of C trivial on ker ψ (abelian
case of the formalism). At s₀ every factor is holomorphic (s₀ ≠ 1), and the product is nonzero by ERH applied to the
number field L^{ker ψ}. So L(s₀, ψ, L/L^C) ≠ 0, ∞, i.e.

  0 = ord_{s₀} L(s, Ind_C ψ) = ⟨Ind_C ψ, θ₀⟩_G = ⟨ψ, Res_C θ₀⟩_C   for every ψ ∈ Ĉ.

Hence Res_C θ₀ = 0 for every cyclic C; every g ∈ G lies in the cyclic group ⟨g⟩, so θ₀ = 0 as a class function, and
by linear independence of irreducible characters every n_χ = 0. ∎ **PROVED from ExtendedRiemannHypothesis.lean**
(the argument is Heilbronn's; Foote–Murty).

## 6. Corollaries 5 and 6

**Re s ≤ 0.** For irreducible χ ≠ 1 the functional equation L(s, χ) = W(χ) A_χ^(1/2 − s) γ_χ̄(1 − s)/γ_χ(s) ·
L(1 − s, χ̄), with γ a product of Γ_R(s) and Γ_R(s+1) factors, shows L(s, χ) holomorphic on Re s ≤ 0: 1/γ_χ(s) is
entire, γ_χ̄(1−s) has poles only at s ∈ {1, 2, 3, ...}, and L(1−s, χ̄) is holomorphic and nonzero on Re(1−s) ≥ 1.
On Re s ≥ 1 holomorphy is classical. Combining with Theorem 4:

**Corollary 5.** Assume ERH. Then (a) every irreducible nontrivial Artin L-function is holomorphic on
C \ {Re s = 1/2} and has no zeros in {Re s > 0, Re s ≠ 1/2}; (b) ArtinHolomorphy ⟺ every such L(s, χ) is holomorphic
on the line Re s = 1/2; (c) each instance of `Quotient` and of `Compositum` holds off the line (they are finite
products of nonnegative powers of such L(s, χ)) and is equivalent to holomorphy on the line. **PROVED from
ExtendedRiemannHypothesis.lean.**

So, given ERH, the whole content of the announced ArtinHolomorphy and DedekindConjecture statements lives on the
critical line: a pole of L(s, χ) at 1/2 + it would require a zero of some other L(s, χ') at the same point with
Σ_χ n_χ χ(1) = 0 (from ζ_L = ∏ L(s, χ)^{χ(1)} and holomorphy of ζ_L away from s = 1).

**Corollary 6.** ERH + ArtinHolomorphy ⇒ each L(s, χ), χ ≠ 1 irreducible, is entire with all zeros in Re s > 0 on the
critical line. **PROVED from the two announced statements.**

## 7. Table 7: coverage audit of classical GRH-conditional theorems

"Covered by ERH" means the cited proof uses the Riemann hypothesis only for Dedekind zeta functions of number fields
(or for Dirichlet/Hecke L-functions of finite order, which divide such zeta functions with entire cofactors, so their
zeros off the line are zeros of a Dedekind zeta function).

| Theorem (original hypothesis) | Fields whose zeta function is needed | Status |
|---|---|---|
| Hooley: Artin's primitive root conjecture with density | Q(ζ_n, a^(1/n)) | covered by ERH (also used by earlier packages in this series) |
| Weinberger 1973: O_K with unit rank ≥ 1 is Euclidean iff it is a PID | K(ζ_m, ε₁^(1/m₁), ...) Kummer fields | covered by ERH |
| Lenstra 1977: Artin-type theorems for number fields; O_S Euclidean iff PID when O_S^* infinite | Kummer fields over K | covered by ERH |
| Weinberger 1973: Euler's 65 idoneal numbers are all; class groups of exponent ≤ 2 listed | Q(√−D) | covered by ERH |
| Boyd–Kisilevsky; Elsenhans–Klüners–Nicolae: exponent bounds and complete lists for exponents ≤ 5 and 8 | Q(√−D) and auxiliary fields | covered by ERH |
| Ankeny, Bach: least quadratic non-residue < 2 log² p; Miller's test deterministic with bases < 2 log² n | Q(ζ_n) | covered by ERH |
| Bach: Cl(K) generated by primes of norm ≤ 12 log² \|d_K\| | Hilbert class field of K | covered by ERH |
| Lagarias–Odlyzko, Bach–Sorenson: effective Chebotarev and least prime in a Frobenius class | the Galois field L (and abelian subfields) | covered by ERH |
| Littlewood: L(1, χ_D) bounds, effective class number lower bound h(−D) ≫ √D / log log D | Q(√−D) | covered by ERH |
| Serre 1981: surjectivity of mod-ℓ images for ℓ ≫ log N (log log N)³; isogeny test | division fields Q(E[ℓ]) | covered by ERH |
| Serre, Murty: cyclic reduction density | Q(E[n]) | covered by ERH (see CyclicReductionDensitiesUniformLowerBound) |
| Murty–Murty–Saradha: Chebotarev error O(\|C\|^(1/2) x^(1/2) log(M x)); Lang–Trotter count ≪ x^(4/5)/(log x)^(1/5) | Artin L-functions, holomorphy required | covered by ERH + ArtinHolomorphy (Cor 6) |
| Ono–Soundararajan: x² + y² + 10z² represents every odd n > 2719 | L-functions of weight-2 newforms (twists) | NOT covered |
| Mestre: rank E(Q) ≪ log N / log log N | L(E, s) | NOT covered (but see EllipticCurvesOfFixedConductorUnderAnnouncedClassGroupBounds for a different route) |

## 8. Self-check

* The Lean `Compositum` quantifies over all pairs K, M ⊂ Q̄ with no normality hypothesis: exactly Brauer's problem.
  Theorem 2 needs Artin over the base k = K ⊓ M; the Lean Artin statement quantifies over all number-field bases, so
  no reduction to base Q is needed (it would also be available by induction invariance).
* Lemma 1 uses only Frobenius reciprocity; the identity V^⟨H₁,H₂⟩ = V^{H₁} ∩ V^{H₂} is immediate.
* Theorem 4 is applied with ERH for the number fields L^{ker ψ}, all of which are covered by the Lean statement.
* Weakest step: the coverage table relies on reading which L-functions each cited proof uses; Weinberger's and
  Lenstra's proofs were checked through secondary accounts, not line by line.

## References

H. Aramata, Über die Teilbarkeit der Dedekindschen Zetafunktionen, Proc. Imp. Acad. Tokyo 9 (1933). R. Brauer, On
the zeta-functions of algebraic number fields, Amer. J. Math. 69 (1947) and 72 (1950). K. Sato, On a problem of R.
Brauer, Proc. Japan Acad. 61 (1985). K. Uchida, On Artin L-functions, Tohoku Math. J. 27 (1975). R. W. van der Waall,
On a conjecture of Dedekind on zeta-functions, Indag. Math. 37 (1975). H. Heilbronn, On real zeros of Dedekind
ζ-functions, Canad. J. Math. 25 (1973). R. Foote, V. K. Murty, Zeros and poles of Artin L-series, Math. Proc.
Cambridge Philos. Soc. 105 (1989). B. Huppert, Endliche Gruppen I (1967). C. Hooley, On Artin's conjecture, J. Reine
Angew. Math. 225 (1967). P. J. Weinberger, On Euclidean rings of algebraic integers, Proc. Sympos. Pure Math. 24
(1973); Exponents of the class groups of complex quadratic fields, Acta Arith. 22 (1973). H. W. Lenstra Jr., On
Artin's conjecture and Euclid's algorithm in global fields, Invent. Math. 42 (1977). E. Bach, Explicit bounds for
primality testing and related problems, Math. Comp. 55 (1990). J. C. Lagarias, A. M. Odlyzko (1977). E. Bach,
J. Sorenson, Math. Comp. 65 (1996). J.-P. Serre, Quelques applications du théorème de densité de Chebotarev, Publ.
Math. IHÉS 54 (1981). M. R. Murty, V. K. Murty, N. Saradha, Modular forms and the Chebotarev density theorem, Amer. J.
Math. 110 (1988). K. Ono, K. Soundararajan, Ramanujan's ternary quadratic form, Invent. Math. 130 (1997). D. W. Boyd,
H. Kisilevsky, Proc. Amer. Math. Soc. 31 (1972). A.-S. Elsenhans, J. Klüners, F. Nicolae, Imaginary quadratic number
fields with class groups of small exponent, Acta Arith. 193 (2020). L. Alpöge and coauthor, announced statements,
December 2026 (alpo.ge/statements_only.tar.gz).
