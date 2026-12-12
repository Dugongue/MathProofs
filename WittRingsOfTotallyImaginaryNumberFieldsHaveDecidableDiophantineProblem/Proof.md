# Witt rings of totally imaginary number fields have decidable Diophantine problem: proofs

Status: written proof, not independently audited.

## 0. Setting

K is a totally imaginary number field. W = W(K) is its Witt ring, I ⊂ W the fundamental ideal (even-dimensional classes), ⟨⟨a⟩⟩ := ⟨1, −a⟩ and ⟨⟨a, b⟩⟩ := ⟨⟨a⟩⟩⟨⟨b⟩⟩. G := K^×/K^{×2}, written multiplicatively; Br_2 := Br_2(K); (a, b) ∈ Br_2 is the quaternion class. For a place v, (a, b)_v ∈ F_2 is the Hilbert symbol (additively). D(W) is the set of finite systems of polynomial equations with constants from W (constants given as diagonal forms) that have a solution in W.

Standard facts used (Lam, *Introduction to Quadratic Forms over Fields*, Ch. II, V, VI; Milnor–Husemoller, *Symmetric Bilinear Forms*, Ch. III–IV; O'Meara, *Introduction to Quadratic Forms*, §§63–66):
- (W1) I³ = 0. For a number field, the total signature I³ → ⊕_{v real} ℤ is injective (I³ is torsion-free); K has no real place.
- (W2) e_0: W/I ≅ F_2; e_1: I/I² ≅ G (signed discriminant, e_1(⟨⟨a⟩⟩) = a); e_2: I² = I²/I³ ≅ Br_2 (Clifford invariant, e_2(⟨⟨a, b⟩⟩) = (a, b)), and every element of Br_2 is a quaternion class.
- (W3) Br_2 ↪ ⊕_{v finite} F_2 via local invariants (Hasse), with image the vectors of even weight; complex places contribute nothing.
- (W4) ⟨⟨a⟩⟩ + ⟨⟨b⟩⟩ = ⟨⟨ab⟩⟩ + ⟨⟨a, b⟩⟩ in W, and 1 + 1 = ⟨1, 1⟩ = ⟨⟨−1⟩⟩.
- (W5) Hilbert reciprocity: Σ_v (a, b)_v = 0. For an odd place v and a, b with valuations α, β: (a, b)_v = Legendre symbol of (−1)^{αβ} a^β b^{−α} mod v.

## 1. Coordinates on W

**Lemma 1.1.** Every x ∈ W is uniquely x = ε·1 + ⟨⟨a⟩⟩ + ι with ε ∈ {0, 1}, a ∈ G, ι ∈ I². Write x = (ε, a, ι), with ι identified with e_2(ι) ∈ Br_2. Then

(ε, a, ι) + (ε′, a′, ι′) = (ε ⊕ ε′, (−1)^{εε′} a a′, ι + ι′ + (a, a′) + εε′(aa′, −1)),
(ε, a, ι) · (ε′, a′, ι′) = (εε′, a^{ε′} a′^{ε}, ε ι′ + ε′ ι + (1 + εε′)(a, a′)).

*Proof.* ε = e_0(x); then x − ε ∈ I and a = e_1(x − ε); then x − ε − ⟨⟨a⟩⟩ ∈ ker e_1 = I². Uniqueness from the same invariants. Sum: by (W4), ⟨⟨a⟩⟩ + ⟨⟨a′⟩⟩ = ⟨⟨aa′⟩⟩ + (a, a′); if ε = ε′ = 1, 2 = ⟨⟨−1⟩⟩ and ⟨⟨aa′⟩⟩ + ⟨⟨−1⟩⟩ = ⟨⟨−aa′⟩⟩ + (aa′, −1). Product: expand; every product of two elements of I with one in I², and every product of three elements of I, lies in I³ = 0 (W1); ⟨⟨a⟩⟩⟨⟨a′⟩⟩ = (a, a′); and εA′ + ε′A equals ⟨⟨a^{ε′}a′^{ε}⟩⟩ + εε′(a, a′) by (W4). ∎

The coordinates of a constant given as a diagonal form are computable (dimension parity, signed discriminant, Clifford invariant via Hilbert symbols).

**Lemma 1.2 (normal form of polynomial values).** Let P(x_1, …, x_n) be a polynomial with constants from W. Fix ε̄ ∈ {0, 1}^n. There are computable data, depending on P and ε̄, such that for every x_k = (ε_k, a_k, ι_k) with these ε_k:
- the ε-coordinate of P(x̄) is a fixed element of {0, 1};
- the G-coordinate is g_0 · Π_k a_k^{m_k} with g_0 ∈ G and m_k ∈ {0, 1};
- the Br_2-coordinate is Σ_k ℓ_k ι_k + Σ_{k<l} β_{kl}(a_k, a_l) + Σ_k (a_k, d_k) + e_0, with ℓ_k, β_{kl} ∈ F_2, d_k ∈ G, e_0 ∈ Br_2.

*Proof.* Induction on P using Lemma 1.1. The forms are closed under the two operations: G-coordinates multiply, Br_2-coordinates add, and the new symbol terms (a, a′), (aa′, −1) are bilinear in monomials in the a_k and constants, so they expand into terms of the stated shape, using (a_k, a_k) = (a_k, −1). ∎

## 2. Reduction to symbol systems

A **symbol system** over K consists of m unknowns z_1, …, z_m ∈ G and R equations

Q_r(z) := Σ_{i<j} b^r_{ij}(z_i, z_j) + Σ_i (z_i, d^r_i) = e^r (r = 1, …, R),

with b^r_{ij} ∈ F_2, d^r_i ∈ G, e^r ∈ Br_2 given explicitly. Put b^r_{ji} = b^r_{ij} and b^r_{ii} = 0.

**Lemma 2.1.** There is an algorithm that turns a system of polynomial equations over W into finitely many symbol systems such that the system is solvable in W iff at least one of them is solvable.

*Proof.* Given a system P_1 = 0, …, P_N = 0, branch over ε̄ ∈ {0,1}^n. In each branch, Lemma 1.2 turns each equation into: (i) an ε-condition (true or false); (ii) a G-equation Π_k a_k^{m_k} = g_0^{-1}, i.e. an F_2-linear equation on G^n with a constant; (iii) a Br_2-equation, linear in the ι's with F_2 coefficients.
- The ι_k range over all of Br_2 (W2). Gaussian elimination over F_2 on the ι's: the system in (iii) is solvable in ῑ iff, for each λ ∈ F_2^N in a computable basis of the left kernel of the ι-coefficient matrix, the λ-combination of the ι-free parts is 0. This leaves equations of the shape Σ β_{kl}(a_k, a_l) + Σ(a_k, d_k) = e.
- The G-equations (ii) form an F_2-linear system over the F_2-vector space G whose constants span a finite-dimensional, computable subspace (squareness in K is decidable). It is solvable iff it is solvable inside that subspace, and then its solutions are a* + N z with a* computable, N an F_2-matrix, and z ∈ G^m free.
- Substituting a = a* + Nz (multiplicatively) into the symbol equations and expanding bilinearly yields a symbol system in z. ∎

## 3. Arithmetic set-up

Fix a symbol system. Choose a finite set S of finite places of K containing all dyadic places, every place where some constant d^r_i, −1 or (a representative of) some e^r is ramified or has odd valuation, and enough further places that Cl_S(K) := Cl(O_S) has odd order h. S is computable. Set
- A := ⊕_{v∈S} K_v^×/K_v^{×2} (finite, F_2-space), with the nondegenerate pairing ⟨x, y⟩ = Σ_{v∈S}(x_v, y_v)_v;
- Λ := image of O_S^× in A; G_S := O_S^× K^{×2}/K^{×2} ⊂ G.

**Lemma 3.1.** (a) Every z ∈ G is z = s·Π_{q∈P} α_q^{σ_q} with s ∈ G_S, P a finite set of places outside S, σ_q ∈ {0, 1}, and α_q a generator of the O_S-ideal q^h.
(b) G_S → Λ is an isomorphism and Λ is maximal isotropic in A: Λ^⊥ = Λ.
(c) For every prime q ∉ S, the generators of q^h have local classes at S forming one coset φ(q) + Λ ⊂ A; for u ∈ O_S^×, the Legendre symbol (u / q) equals ⟨u, α⟩ for any generator α of q^h.
(d) (Chebotarev) Let y_1, …, y_t ∈ K^× have odd valuations at distinct primes outside S and even valuations at all other primes outside S. For every a ∈ A and every (ε_1, …, ε_t) ∈ F_2^t there are infinitely many primes q ∉ S with φ(q) = a + Λ and (y_k / q) = ε_k for all k.

*Proof.* (a) Let P be the primes outside S where z has odd valuation, and α_q as stated (q^h is principal in O_S, h odd). Then z/Πα_q has even valuation outside S; its O_S-ideal is 𝔠², and 𝔠^h = (γ), so (z/Πα_q)^h = uγ² with u ∈ O_S^×; as h is odd, z/Πα_q ≡ u mod squares.
(b) Injectivity: an S-unit that is a square at every v ∈ S (dyadic places included) gives a quadratic extension unramified everywhere and split at S, which cannot exist because Cl_S has odd order (class field theory). Isotropy: for u, u′ ∈ O_S^×, (u, u′)_v = 0 for v ∉ S (odd, both units), so reciprocity gives ⟨u, u′⟩ = 0. Dimensions: dim A = Σ_{v∈S}(2 + [K_v : ℚ_2]·[v dyadic]) = 2|S| + [K:ℚ], and dim O_S^×/2 = (|S| + r_2 − 1) + 1 = |S| + r_2 = (2|S| + [K:ℚ])/2 since K is totally imaginary. So Λ is half-dimensional and isotropic, hence Λ^⊥ = Λ.
(c) Two generators differ by an S-unit. For u ∈ O_S^×, reciprocity applied to (u, α) gives Σ_{v∈S}(u, α)_v + (u, α)_q = 0 (other places: both units, odd), and (u, α)_q = (u / q)^{v_q(α)} = (u / q) as v_q(α) = h is odd.
(d) By (c) and (b), φ(q) + Λ is determined by, and determines, the character u ↦ (u/q) of O_S^×/2, i.e. the Frobenius of q in K(√O_S^×), and every character occurs (A/Λ ≅ Λ^∨ by (b)). The extensions K(√O_S^×) and K(√y_1, …, √y_t) are linearly disjoint and the second has group F_2^t (Kummer: ⟨O_S^×, y_1, …, y_t⟩ has F_2-rank (rank of O_S^×/2) + t, because the y_k have independent odd valuations outside S). Chebotarev in the compositum gives the primes. ∎

## 4. The finite criterion

**Data of a configuration.** A *configuration* is: s ∈ G_S^m; a finite set P (abstract vertices) with a *label* (σ_q, τ_q) ∈ (F_2^m ∖ {0}) × A for each q ∈ P; and the *bits* f_{q′q} ∈ F_2 for ordered pairs q ≠ q′ of P. Write ξ_i := s_i·Π_{q∈P} τ_q^{σ_{q,i}} ∈ A. Define

B(σ, σ′) := Σ_{i≠j} b_{ij} σ_i σ′_j ∈ F_2^R (b_{ij} := (b^r_{ij})_r), symmetric with B(σ, σ) = 0,
λ(τ, τ′) := ⟨τ, τ′⟩ ∈ F_2,
κ(σ, τ, s) := (Σ_{i<j} b^r_{ij}σ_iσ_j ⟨−1, τ⟩ + Σ_i σ_i⟨d^r_i, τ⟩ + Σ_j (Σ_{i≠j} b^r_{ij}σ_i)⟨s_j, τ⟩)_r ∈ F_2^R.

The configuration is **admissible** if:
- (L) for every v ∈ S and every r, Q_{r,v}(ξ) = e^r_v, where Q_{r,v} is Q_r evaluated with local Hilbert symbols at v on the classes ξ_{i,v};
- (Rc) f_{qq′} + f_{q′q} = λ(τ_q, τ_{q′}) for all q ≠ q′;
- (E) for every q ∈ P: Σ_{q′≠q} B(σ_q, σ_{q′}) f_{q′q} = κ(σ_q, τ_q, s) in F_2^R.

**Theorem 4.1.** The symbol system is solvable in G^m iff an admissible configuration exists.

*Proof.* (⇒) Let z be a solution. Write z_i = s_i Π_{q∈P} α_q^{σ_{q,i}} by Lemma 3.1(a) with a common finite P (σ_q ≠ 0 for q ∈ P), and τ_q the local class of α_q in A; put f_{q′q} = (α_{q′}/q). Then ξ is the S-localisation of z, and (L) holds because Q_r(z) = e^r in Br_2. (Rc) is reciprocity for (α_q, α_{q′}): the places where it can be nonzero are S, q, q′, and (α_q, α_{q′})_q = (α_{q′}/q) since v_q(α_q) = h is odd. For (E): at q ∈ P, write z_i = α_q^{σ_{q,i}} w_i with w_i a q-unit, w_j ≡ s_j Π_{q′≠q} α_{q′}^{σ_{q′,j}}. By (W5) and bilinearity,

(z_i, z_j)_q = σ_iσ_j(−1/q) + σ_i(w_j/q) + σ_j(w_i/q), (z_i, d)_q = σ_i(d/q),

so Q_{r,q}(z) = Σ_{i<j} b^r_{ij}σ_iσ_j(−1/q) + Σ_i σ_i(d^r_i/q) + Σ_j(Σ_{i≠j} b^r_{ij}σ_i)(w_j/q). By Lemma 3.1(c), (u/q) = ⟨u, τ_q⟩ for u ∈ {−1, d^r_i, s_j} ⊂ G_S (the constants have support in S and so lie in G_S by Lemma 3.1(a)), and (w_j/q) = ⟨s_j, τ_q⟩ + Σ_{q′≠q}σ_{q′,j}f_{q′q}. Since e^r_q = 0 for q ∉ S, Q_{r,q}(z) = 0 is exactly (E).

(⇐) Given an admissible configuration, order P as q_1, …, q_N and choose actual primes inductively: q_k ∉ S distinct from earlier ones, with φ(q_k) = τ_{q_k} + Λ and (α_{q_l}/q_k) = f_{q_l q_k} for l < k (Lemma 3.1(d), with y_l = α_{q_l}); then choose the generator α_{q_k} with local class exactly τ_{q_k} (Lemma 3.1(c)). By reciprocity (as in (⇒)), (α_{q_k}/q_l) = f_{q_l q_k} + λ = f_{q_k q_l} by (Rc). Put z_i := s_i Π_k α_{q_k}^{σ_{k,i}}. Then: at v ∈ S, the localisation is ξ and (L) gives Q_{r,v}(z) = e^r_v; at each q_k, the computation of (⇒) read backwards and (E) give Q_{r,q_k}(z) = 0 = e^r_{q_k}; at every other finite v, all z_i, constants and −1 are units at an odd place, so Q_{r,v}(z) = 0 = e^r_v; complex places are trivial. By (W3), Q_r(z) = e^r. ∎

**Lemma 4.2 (pumping).** If an admissible configuration has three vertices q_1, q_2, q_3 with the same label (σ, τ), then deleting q_1 and q_2 (and replacing f on the edges at q_3 by f′_{pq_3} = f_{pq_3} + f_{pq_1} + f_{pq_2}, f′_{q_3p} = f_{q_3p} + f_{q_1p} + f_{q_2p}) gives an admissible configuration.

*Proof.* ξ is unchanged because τ^{2σ_i} = 1. (L) is unchanged. (Rc) at {q_3, p}: f′_{q_3p} + f′_{pq_3} = 3λ(τ, τ_p) = λ(τ, τ_p). (E) at p ≠ q_3: the new left side is the old one, because the deleted terms B(σ_p, σ)(f_{q_1p} + f_{q_2p}) are moved onto the edge q_3p, which has the same coefficient B(σ_p, σ). (E) at q_3: the new left side is Σ_p B(σ, σ_p)(f_{pq_3} + f_{pq_1} + f_{pq_2}) over p ∉ {q_1, q_2, q_3}; it equals the sum of the old left sides at q_3, q_1, q_2 minus the terms on edges among q_1, q_2, q_3, which carry the coefficient B(σ, σ) = 0. So it equals 3κ(σ, τ, s) = κ(σ, τ, s). ∎

**Theorem 4.3.** Solvability of symbol systems over K is decidable, uniformly in the system.

*Proof.* By Theorem 4.1 and Lemma 4.2, a solution exists iff an admissible configuration exists in which every label occurs at most twice. Such configurations range over a finite, computable set: s ∈ G_S^m (G_S is finite and computable from the S-unit group), labels in the finite set (F_2^m ∖ {0}) × A with multiplicities ≤ 2, bits in F_2. For each, (L) is a finite computation of local Hilbert symbols, and (Rc), (E) are checked directly (or, for fixed labels, by F_2-linear algebra over the bits). ∎

**Theorem 4.4.** For every totally imaginary number field K, D(W(K)) is decidable.

*Proof.* Lemma 2.1 and Theorem 4.3. ∎

## 5. The flip

**Corollary 5.1.** For a number field K, D(W(K)) is decidable iff K is totally imaginary; otherwise it is Σ⁰₁-complete.

*Proof.* If K has a real place, GroupAlgebrasEnvelopingAlgebrasAndWeylAlgebrasOverEveryNumberFieldHaveUndecidableEquations proves D(W(K)) Σ⁰₁-complete (signature retraction onto ℤ, no (★) needed). Otherwise Theorem 4.4. ∎

So the Witt ring is the first natural ring attached to a number field in this series whose equational problem is decidable for some number fields and undecidable for others; the dividing line is the existence of an ordering, not (★).

## 6. Remarks and open questions

1. The criterion is effective but not efficient: the number of labels is (2^m − 1)·|A|, and |A| = 2^{2|S| + [K:ℚ]}.
2. The existential theory with inequations: G-inequations and Br_2-inequations add conditions of the form "some local invariant, possibly at a new prime, differs". The configuration method should extend (a Br_2-inequation can be witnessed at a vertex or at S), but this is not written here. OPEN.
3. Full first-order theory of W(K), K totally imaginary: OPEN. (It interprets G with the Hilbert-symbol pairing; whether it interprets arithmetic is not settled here.)
4. The same method applies verbatim to the bilinear "Hilbert-symbol Manin problem": for the symmetric F_2-bilinear map G × G → Br_2 of a totally imaginary K, quadratic systems with constants are decidable. This is a decidable instance of the bilinear (Manin-type) equation problem with infinite-dimensional source, in contrast to the integral bilinear problems of the Manin programme.

## References

L. Alpöge et al. (Dec 2026, confirmed) and M. Bhargava, A. Burungale (arXiv 2611.16130, 2612.08971) are not needed for Theorem 4.4; they enter Corollary 5.1 only through the companion package where relevant. T. Y. Lam, *Introduction to Quadratic Forms over Fields* (2005). J. Milnor, D. Husemoller, *Symmetric Bilinear Forms* (1973). O. T. O'Meara, *Introduction to Quadratic Forms* (1963). J. Neukirch, *Algebraic Number Theory*, Ch. V–VI (Hilbert reciprocity, Chebotarev, class field theory). Companion package: GroupAlgebrasEnvelopingAlgebrasAndWeylAlgebrasOverEveryNumberFieldHaveUndecidableEquations.
