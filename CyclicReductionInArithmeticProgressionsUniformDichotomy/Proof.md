# Cyclic reduction in arithmetic progressions: a uniform dichotomy. Proofs

Status: written proof, not independently audited. Results marked "from ..." depend on statements announced by
L. Alpöge and coauthor, December 2026 (alpo.ge/statements_only.tar.gz); full proofs not yet public.

Announced statements used (exact forms quoted in CyclicReductionDensitiesUniformLowerBound, §0):
ExtendedRiemannHypothesis.lean `Statement` (RH for every Dedekind zeta function); SerreUniformityQuestion.lean
`SerreUniformityRatAbove (2^2^161)` (non-CM E/Q: mod-ℓ image GL₂(F_ℓ) for ℓ > 2^(2^161)) and `LargeImageAbove
(2^2^2^20)` (non-CM E/F: mod-ℓ image ⊇ SL₂(F_ℓ) for ℓ > 2^(2^(2^20)) [F:Q]⁴).

## 1. Set-up

Let E/Q be non-CM, n ≥ 1, gcd(a, n) = 1. For m ≥ 1 let G(m) = Gal(Q(E[m])/Q) ⊂ GL₂(Z/m), with det = cyclotomic
character mod m (Weil pairing); Q(ζ_n) ⊂ Q(E[n]). Let Ĝ = Gal(Q(E[m] : m ≥ 1)/Q) with Haar probability μ, and

  A = {g ∈ Ĝ : det g ≡ a (mod n), g mod ℓ ≠ 1 for every prime ℓ}.

For p ∤ nN_E: p ≡ a (mod n) iff det Frob_p ≡ a (mod n), and E(F_p) is cyclic iff Frob_p mod ℓ ≠ 1 for every ℓ ≠ p
(cyclicity criterion; E[p] ⊄ E(F_p) always). Put C_{E,a,n} = μ(A); expanding by inclusion–exclusion gives
Akbal–Güloğlu's series Σ_d μ(d) γ_{a,n}(Q(E[d]))/[Q(E[d])Q(ζ_n) : Q] (absolutely convergent by Serre's open image
theorem), exactly as in Lemma 1.1 of CyclicReductionDensitiesUniformLowerBound.

**Theorem 1.** Under RH for ζ_{Q(E[d])Q(ζ_n)} (d squarefree), #{p ≤ x : p ≡ a (n), E(F_p) cyclic} =
C_{E,a,n} li(x) + o(x/log x) (Akbal–Güloğlu, Theorems 3 and 6). The announced ERH asserts RH for all these fields.
**PROVED from ExtendedRiemannHypothesis.lean (KNOWN-IMPLICATION).**

## 2. Entanglement at prime-power levels

**Lemma 1.** Let L ≥ 5, M = lcm(n, ∏_{p≤L} p), and ℓ ∤ M a prime (so ℓ > L) with G(ℓ) ⊇ SL₂(F_ℓ). Then for every
h ∈ G(M), μ(g mod ℓ = 1 | g mod M = h) ≤ (ℓ − 1)/|G(ℓ)|; this is ≤ 1/(ℓ(ℓ+1)) in general and ≤ 1/(ℓ³ − ℓ) if
G(ℓ) = GL₂(F_ℓ).

*Proof.* As Lemma 2.2 of CyclicReductionDensitiesUniformLowerBound, with one change: G(M) is a subgroup of
∏_{p | M} GL₂(Z/p^(e_p)). The kernel of GL₂(Z/p^e) → GL₂(F_p) is a p-group, so the composition factors of subgroups
of GL₂(Z/p^e) are cyclic groups and composition factors of subgroups of GL₂(F_p), i.e. (Dickson) cyclic, A₅ or
PSL₂(F_p). Since ℓ ∤ M and ℓ > L ≥ 5, PSL₂(F_ℓ) is not among the composition factors of G(M) or of its quotients.
Hence the common quotient of G(ℓ) and G(M) (the Galois group of Q(E[ℓ]) ∩ Q(E[M])) is a quotient of G(ℓ)/SL₂(F_ℓ),
of order ≤ ℓ − 1, and μ(g_ℓ = 1 | g_M = h) ∈ {0, |common quotient|/|G(ℓ)|}. ∎

## 3. Theorem 2

Let L ≥ 5 with G(ℓ) = GL₂(F_ℓ) for every ℓ > L, M = lcm(n, ∏_{p≤L} p), and

  A_M = {h ∈ G(M) : det h ≡ a (mod n), h mod ℓ ≠ 1 for every prime ℓ | M}.

Then A = {g : g_M ∈ A_M} \ ∪_{ℓ ∤ M} {g : g_ℓ = 1}, and by Lemma 1 and the union bound, conditionally on g_M = h ∈ A_M,
μ(A | g_M = h) ≥ 1 − Σ_{ℓ > L} 1/(ℓ³ − ℓ) ≥ 1 − 1/(2L(L+1)). Hence

  C_{E,a,n} ≥ (|A_M|/|G(M)|)(1 − 1/(2L(L+1))),

so C_{E,a,n} > 0 iff A_M ≠ ∅, and then C_{E,a,n} ≥ (1 − 1/(2L(L+1)))/|G(M)|. Since M = n · ∏_{p ≤ L, p ∤ n} p with
coprime factors, |G(M)| ≤ |GL₂(Z/n)| ∏_{p≤L, p∤n} |GL₂(F_p)|.

Zero case: if A_M = ∅ and p ≡ a (mod n) is prime with p ∤ M N_E, then h = Frob_p mod M has det h ≡ p ≡ a (mod n), so
h ∉ A_M forces h mod ℓ = 1 for some prime ℓ | M; ℓ ≠ p because p ∤ M; thus E[ℓ] ⊂ E(F_p) and E(F_p) is not cyclic.
**PROVED** (unconditional statement about C_{E,a,n} and about the primes p; only the density interpretation needs
Theorem 1).

## 4. Corollary 3

Take L = 2^(2^161) (valid for every non-CM E/Q by `SerreUniformityRatAbove`). Then |G(M)| ≤ |GL₂(Z/n)| ∏_{p ≤ L} p⁴
and c(n) = (2 |GL₂(Z/n)| ∏_{p≤L} p⁴)^(−1) works for every non-CM E/Q and every a. In the zero case the exceptional
primes divide M N_E, i.e. are ≤ L or divide n N_E. **PROVED from ExtendedRiemannHypothesis.lean and
SerreUniformityQuestion.lean.**

## 5. Theorem 4 (number fields)

Let [F:Q] ≤ d, E/F non-CM, n ≥ 1, and Φ a union of conjugacy classes (here: an element, the group being abelian) of
Gal(F(ζ_n)/F). Let L = L_d = 2^(2^(2^20)) d⁴ and M = lcm(n, ∏_{p≤L} p). The good set A_M = {h ∈ G(M) : h|_{F(ζ_n)} ∈
Φ, h mod ℓ ≠ 1 ∀ℓ | M} and Lemma 1 (the SL₂ version, since `LargeImageAbove` gives G(ℓ) ⊇ SL₂(F_ℓ) for ℓ > L) give:
the density of primes 𝔭 with Frobenius in Φ and E(k_𝔭) cyclic is either 0, and then every such 𝔭 with residue
characteristic not dividing M N_E has non-cyclic reduction, or ≥ (1 − 1/(L+1))/|G(M)| ≥ (2|GL₂(Z/n)| ∏_{p≤L} p⁴)^(−1).
The density interpretation needs RH for ζ_{F(E[d])F(ζ_n)} (covered by ERH) and the Campagna–Stevenhagen argument
with the additional Chebotarev condition in F(ζ_n)/F; this is the weakest step. **PROVED from
ExtendedRiemannHypothesis.lean and SerreUniformityQuestion.lean (density statement: sketch).**

## 6. Self-check

* The conditional bound in Lemma 1 is applied only to primes ℓ ∤ M; primes dividing n but larger than L are inside
  M and handled exactly by A_M (the conditions "h mod ℓ ≠ 1" for all ℓ | M are part of A_M). Correct.
* Composition factors at prime-power level: GL₂(Z/p^e) → GL₂(F_p) is surjective with kernel 1 + pM₂(Z/p^(e)), of order
  p^(4(e−1)): a p-group. Correct.
* In the zero case, p ∤ M guarantees ℓ ≠ p, and p ∤ N_E guarantees good reduction. Correct.
* The constant depends only on n (and d over number fields), not on a, E, or the conductor.

## References

Y. Akbal, A. M. Güloğlu, Cyclicity of elliptic curves modulo primes in arithmetic progressions (arXiv 1904.08296),
Canad. J. Math. N. Jones, S. M. Lee, On the acyclicity of reductions of elliptic curves modulo primes in arithmetic
progressions (arXiv 2206.00872). F. Campagna, P. Stevenhagen, Cyclic reduction of elliptic curves (arXiv 2001.00028).
J.-P. Serre, Invent. Math. 15 (1972). L. E. Dickson, Linear Groups (1901). L. Alpöge and coauthor, announced
statements, December 2026 (alpo.ge/statements_only.tar.gz).
