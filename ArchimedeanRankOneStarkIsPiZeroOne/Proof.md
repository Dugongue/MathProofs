# The archimedean rank-one Stark conjecture over totally real fields is Π⁰₁: proofs

Status: written proof, not independently audited.

## 0. The conjecture

We use Tate's formulation (J. Tate, *Les conjectures de Stark sur les fonctions L d'Artin en s = 0*, 1984, Ch. IV). Data: a number field F, a finite abelian extension H/F with G = Gal(H/F), a finite set S of places of F with |S| ≥ 2 containing S_∞ and the ramified primes, and a place v ∈ S splitting completely in H; fix w | v. Let e = |μ(H)|. Put

  U^{(v)} = { ε ∈ H^× : |ε|_{w′} = 1 for every place w′ of H not above v }        if |S| ≥ 3,
  U^{(v)} = { ε ∈ O_{H,S}^× : |ε|_{w′} = |ε|_{w″} for all w′, w″ above the other place of S }   if |S| = 2.

**St(H/F, S, v).** There is ε ∈ U^{(v)} with log|ε^σ|_w = −e·ζ′_S(σ, 0) for all σ ∈ G, and H(ε^{1/e})/F abelian.

Here ζ_S(σ, s) = Σ N𝔞^{−s} over integral 𝔞 prime to S with Artin symbol σ. We call the instance *archimedean* when v is real, and write **St_arch(F)** for the conjunction of all archimedean instances over F, and **St_arch** for the conjunction over all totally real F. The non-archimedean instances (v finite, H CM) are the Brumer–Stark conjecture in Tate's formulation, now a theorem (Dasgupta–Kakde, arXiv 2010.00657; Dasgupta–Kakde–Silliman–Wang, arXiv 2310.16399). St_arch(ℚ) holds (Stark; Tate Ch. III–IV, via cyclotomic units). St_arch is open for every totally real F ≠ ℚ.

## 1. Reduction to ray class instances

For a modulus 𝔫 and a real place v of a totally real F of degree n ≥ 2, let F(𝔫)_v be the ray class field of modulus 𝔫·∏_{v′ ≠ v} v′ (the largest subfield of the narrow ray class field F(𝔫) in which v splits completely), and S_𝔫 = S_∞ ∪ {𝔩 | 𝔫}.

**Proposition 1.** For totally real F of degree n ≥ 2, St_arch(F) holds if and only if St(F(𝔫)_v / F, S_𝔫, v) holds for every 𝔫 and every real place v.

*Proof.* "Only if" is trivial. Conversely let (H, S, v) be an archimedean instance, 𝔣 the finite part of the conductor of H. Then H ⊂ F(𝔣)_v (v splits completely in H, so v is not in the conductor), and the finite primes ramified in F(𝔣)_v and in H are both exactly those dividing 𝔣; so S_𝔣 = S_∞ ∪ S_ram(H) serves for both. Tate, Ch. IV Prop. 3.5 (functoriality under quotients): if ε satisfies St(F(𝔣)_v/F, S_𝔣, v) then the norm N_{F(𝔣)_v / H}(ε), corrected by the ratio of the numbers of roots of unity as in loc. cit., satisfies St(H/F, S_𝔣, v). Tate, Ch. IV §3 (enlarging S): if ε satisfies St(H/F, S′, v) and 𝔩 ∉ S′ is a finite prime, then ε^{1 − Frob_𝔩^{-1}} satisfies St(H/F, S′ ∪ {𝔩}, v), because ζ_{S′∪{𝔩}}(σ, s) = ζ_{S′}(σ, s) − N𝔩^{−s} ζ_{S′}(σ Frob_𝔩^{-1}, s) and ζ_{S′}(·, 0) contributes nothing to the derivative relation once multiplied out (the term N𝔩^{−s} differentiates to −log N𝔩·ζ_{S′}(σFrob_𝔩^{-1}, 0), and ζ_{S′}(τ, 0) = 0 for all τ since v ∈ S′ splits completely and |S′| ≥ 2). Applying the second step to pass from S_𝔣 to S ⊇ S_𝔣 gives St(H/F, S, v). If S contains a second place splitting completely in H, all ζ′_S(σ, 0) vanish and ε = 1 works. ∎

(Proposition 1 is a direct assembly of Tate's functoriality statements; we record it because the Π⁰₁ statement below quantifies over this countable family.)

## 2. Each instance is Π⁰₁, uniformly

**Theorem D.** There is an algorithm which, given an archimedean instance I = (F, H, S, v) (fields by defining polynomials, places by explicit data), outputs a finite list C(I) of elements of H and a computable sequence of rationals approximating the vector ℓ(I) = (−e ζ′_S(σ,0))_σ, such that

  St(I) holds  ⟺  ∃ ε ∈ C(I) with H(ε^{1/e})/F abelian and ∀k ≥ 1: ‖λ(ε) − ℓ(I)‖_∞ ≤ 2^{−k},

where λ(ε) = (log|ε^σ|_w)_σ. Consequently St(I) is a Π⁰₁ predicate of I, St_arch(F) is a Π⁰₁ sentence for each F, and St_arch is a single Π⁰₁ sentence.

*Proof.* (a) ℓ(I) is computable. ζ_S(σ, s) = |G|^{-1} Σ_χ χ̄(σ) L_S(χ, s) and L_S(χ, s) = L(χ*, s)·∏_{𝔩 ∈ S_f, 𝔩 ∤ 𝔣_χ}(1 − χ*(𝔩)N𝔩^{−s}). The values and derivatives at s = 0 of Hecke L-functions of finite-order characters are computable reals with rigorous error bounds from the functional equation and rapidly convergent incomplete-Gamma series (T. Dokchitser, "Computing special values of motivic L-functions", arXiv math/0207280; H. Cohen, *Advanced Topics in Computational Number Theory*, Ch. 10). The characters, conductors and Euler factors are computable from H (computable class field theory).

(b) U^{(v)} is computable exactly. We may assume no place of S other than v splits completely in H (otherwise all ζ′_S(σ,0) vanish and ε = 1 works, which the algorithm detects). Then every real place v′ ≠ v of F has complex places above it in H, and since H/F is abelian the complex conjugation at any place above v′ is a well-defined element c_{v′} ∈ G. For |S| ≥ 3, an element with |ε|_{w′} = 1 at every place not above v has valuation 0 at all finite places, so U^{(v)} = { ε ∈ O_H^× : ε^{1 + c_{v′}} = 1 for all real v′ ≠ v }, because |ε^τ|^2 = ε^{τ(1+c)} at a complex embedding τ. For |S| = 2 (so S = {v, v′}, n = 2), U^{(v)} = { ε ∈ O_H^× : ε^{(1 + c_{v′})(σ − 1)} = 1 for all σ ∈ G }. A basis of O_H^× and its torsion are computable, the Galois action on it is computable, and these kernels are computed by integer linear algebra in the finitely generated group O_H^×.

(c) λ is injective modulo μ(H) on U^{(v)}: if λ(ε) = 0 then |ε^σ|_w = 1 for all σ; combined with the definition of U^{(v)} (and, when |S| = 2, with the product formula) every absolute value of ε is 1, so ε is a root of unity (Kronecker). Hence Λ = λ(U^{(v)}) is a lattice, with an explicitly computable basis to any precision, and its minimum is bounded below explicitly: for ε ∉ μ(H), [H:ℚ]h(ε) ≤ ‖λ(ε)‖_1 (all absolute values off v are 1 or, if |S| = 2, controlled by those at v through the product formula, giving [H:ℚ]h(ε) ≤ 2‖λ(ε)‖_1 in that case), and h(ε) ≥ c([H:ℚ]) > 0 by Voutier's explicit form of Dobrowolski's theorem.

(d) Compute a rational vector ℓ̃ with ‖ℓ̃ − ℓ(I)‖ ≤ 1 and enumerate (Fincke–Pohst) all lattice points of Λ in the ball of radius 2 around ℓ̃; for each, take the preimage ε (unique up to μ(H)) and all its μ(H)-multiples. This finite list is C(I). If St(I) holds with ε, then λ(ε) = ℓ(I), and ε (up to the μ(H)-multiples) lies in C(I) — note the abelian condition is part of St(I), and it is tested for each element of C(I). Abelianness of H(ε^{1/e})/F is decidable (compute the normal closure and its Galois group, or use Kummer theory over F(μ_e)). Conversely the displayed condition says λ(ε) = ℓ(I) for some ε ∈ C(I) ⊂ U^{(v)} with the abelian condition, which is St(I).

(e) Since C(I) is finite, "∃ε ∈ C(I) ∀k" is equivalent to "∀k ∃ε ∈ C(I)" (pigeonhole over the finite list: if for every k some ε_k works, one ε works for infinitely many k, hence for all k by monotonicity). The matrix "∃ε ∈ C(I): abelian(ε) ∧ ‖λ(ε) − ℓ_k‖ ≤ 2^{−k} + (error of the k-th approximations)" is decidable. So St(I) is Π⁰₁ uniformly in I. Archimedean instances over all totally real F are effectively enumerable (totally real fields by their defining polynomials, abelian extensions via ray class fields, real places, finite sets S), so St_arch = ∀I St(I) is Π⁰₁. ∎

## 3. Consequences

**Corollary D1 (finite refutability).** If St_arch is false, there is a finite certificate of falsity: an instance I and a precision k at which no ε ∈ C(I) is within 2^{−k} of ℓ(I). In particular, if St_arch is independent of ZFC (or of any sound c.e. theory containing PA), it is true.

**Corollary D2 (Diophantine form).** There is an explicit polynomial P ∈ ℤ[x_1, …, x_m] such that St_arch holds iff P = 0 has no solution in ℤ^m (Matiyasevich–Robinson–Davis–Putnam). Using Bhargava–Burungale's theorem that ℤ is Diophantine in ℚ (arXiv 2611.16130), there is also an explicit Q ∈ ℤ[y_1, …, y_r] such that St_arch holds iff Q = 0 has no solution in ℚ^r.

**Corollary D3 (where the archimedean gap sits).** By Proposition 1, Theorem D, and the Brumer–Stark theorem: for totally real F, the rank-one abelian Stark conjecture at a finite split place is a theorem, and the remaining archimedean case is equivalent to the countable family of Π⁰₁ statements St(F(𝔫)_v/F, S_𝔫, v). For each such instance, the analytic input reduces to finitely many real-number identities λ(ε) = ℓ, between logs of conjugates of an explicitly computable finite set of S-units and derivatives of partial zeta functions at 0.

**Remark (what is not claimed).** We do not prove any new case of St_arch. The Π⁰₁ classification does not make the conjecture easier; it locates it in the arithmetical hierarchy at the same level as Goldbach's conjecture and RH, and shows a counterexample, if any, is finitely checkable.
