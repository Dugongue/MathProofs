# Proofs: charge transport into a fixed orbit

Status: informal, not independently audited.

Varieties are over an algebraically closed field k (char 0 or p), with all data defined over a subfield F (F = F_q, or a number field); "algebraic" means a morphism of varieties defined over F. Notation as in NormalSubgroupOrbitLaw: G acts, N ⊴ G, A = G/N abelian, π : G → A, and the charge of y = g₀x is c(x, y) = π(g₀)π(Stab x).

## 1. The transport theorem

**Setting.** G is a connected linear algebraic group acting on X = A^d (more generally a factorial affine variety with O(X)^× = k^×). U ⊆ X is a nonempty G-stable open subset. G′ is a linear algebraic group acting on X′, N′ ⊴ G′ is closed with A′ = G′/N′ diagonalisable, π′ : G′ → A′. ρ : G → G′ is a homomorphism of algebraic groups, and Φ : U → X′ is a morphism with Φ(gx) = ρ(g)Φ(x) and Φ(U) ⊆ O* := G′·x* (a single orbit). Put H = Stab_{G′}(x*) and B = A′/π′(H). B is diagonalisable, because π′(H) is closed, being the image of an algebraic group.

For x ∈ U write Φ(x) = h·x* and set c(x) := π′(h)π′(H) ∈ B. This is the fixed-orbit charge of Φ(x) relative to x*, and it is well defined by Lemma 1 of NormalSubgroupOrbitLaw.

**Theorem 1.**
(a) c(gx) = π′(ρ(g))·c(x) for g ∈ G, x ∈ U.
(b) For every character χ of B there are e ≥ 0 (e = 0 in characteristic 0), λ ∈ k^×, semi-invariant polynomials f_1, …, f_r on X with characters ψ_1, …, ψ_r of G, and integers e_i such that

χ(c(x))^{p^e} = λ·∏_i f_i(x)^{e_i} for all x ∈ U.

(c) c(U) is contained in a single coset of the identity component B°.
(d) Consequently, for x ∈ U and x′ = g₀x, the transported relative charge c(x′)c(x)^{-1} ∈ B° is determined by the values ψ(g₀), where ψ runs over the algebraic characters ψ_χ := χ ∘ π′ ∘ ρ of G. Every such ψ_χ is trivial on the kernel of the action of G on X.

*Proof.* (a) If Φ(x) = hx*, then Φ(gx) = ρ(g)hx*, and π′ is a homomorphism.

(b) The orbit map G′/H → O* is a bijective morphism of homogeneous varieties. It is an isomorphism in characteristic 0, and purely inseparable of some degree p^e in characteristic p. The map G′/H → B, hH ↦ π′(h)π′(H), is a morphism, so χ composed with it is an invertible regular function on G′/H. Its p^e-th power lies in the function field of O*. It is integral over O(O*), and O* is smooth, hence normal, so this power is an invertible regular function on O*. Composing with Φ gives u := (χ∘c)^{p^e} ∈ O(U)^×.

O(X) is a UFD with units k^×. Write u = a/b with coprime a, b ∈ O(X). The zeros and poles of u lie in X ∖ U, so a and b are products of the irreducible equations f_1, …, f_r of the divisorial components of X ∖ U, up to units. Hence u = λ∏f_i^{e_i}.

G is connected and permutes the finitely many divisorial components of the G-stable closed set X ∖ U, so it fixes each one. Hence g·f_i is a scalar multiple of f_i, and g ↦ that scalar is a character ψ_i. So each f_i is a semi-invariant.

(c) U is irreducible, so c(U) (closure taken in B) is irreducible and lies in one connected component of B.

(d) By (a), c(x′)c(x)^{-1} = π′(ρ(g₀)) modulo π′(H). By (c) this lies in B°, a torus (it is a connected diagonalisable group). An element of a torus is determined by the values of the algebraic characters of B°. Each of these extends to a character of B, because characters of diagonalisable groups extend from closed subgroups.

For F-points the same holds with F-characters. If B° is split over F, every character of B°(F) ≅ (F^×)^r is ω∘(algebraic character) for a character ω of F^×. B is a quotient of the split group A′, so it is split whenever A′ is, as in all our applications.

If k₀ lies in the kernel of the action on X, then Φ(k₀x) = Φ(x) = ρ(k₀)Φ(x). So ρ(k₀) ∈ Stab(Φ(x)), which is conjugate to H, and π′(ρ(k₀)) ∈ π′(H) since A′ is abelian. Hence ψ_χ(k₀) = 1. ∎

**Reading.** Through an algebraic equivariant map into a fixed orbit, a pair (x, g₀x) delivers exactly the algebraic characters of g₀, and nothing else. Moreover, the transport map is a ratio of semi-invariant polynomials, character by character. Component-group data of the charge (finite quotients that are not detected by algebraic characters) are never transported.

## 2. Corollaries

**Corollary 2 (TI_SL over F_q: Kummer is never transported).** Let G = GL_n³ act on n×n×n tensors and let T be strongly rigid over F_q with charge group Q = (F_q^×)³/{(a^n, b^n, c^n) : abc = 1} ≅ F_q^× × (Z/γ)², where γ = gcd(n, q − 1).

(a) Every algebraic character of G that is trivial on the kernel {(a, b, c) : abc = 1} has the form (d_1d_2d_3)^e. So any algebraic fixed-orbit transport (Theorem 1) sees only the geometric part π(g₀) = d_1d_2d_3, and possibly only a power of it.

(b) If γ > 1, no algebraic fixed-orbit transport, composed with any procedure on the fixed orbit, decides TI_SL on any strongly rigid orbit.

(c) If γ = 1, a fixed orbit that is universal for the rigid core exists algebraically. Take f a semi-invariant of weight π^d with gcd(d, q − 1) = 1, nonvanishing at T; such f exists for every n ≥ 3 by CoprimeInvariantDegreesOfCubeTensors. Take Φ = f into the orbit k^× of the 1×1×1 tensor 1, with ρ(g) = (π(g)^d, 1, 1). Any universal fixed orbit reached algebraically gives such an f by Theorem 1(b). So **algebraic fixed-orbit universality for OQ 1.9 (γ = 1) is the same thing as evaluating a semi-invariant ratio f(T′)/f(T)**. If this is done oracle-free in polynomial time, it breaks the pseudorandom-action assumption of Ji–Qiao–Song–Yun (GeometricChargeInvariantsOfThreeTensors, Theorem 7). With a TI oracle it is exactly the open cell recorded by CoprimeInvariantDegreesOfCubeTensors.

*Proof.* (a) ψ = d_1^{e_1}d_2^{e_2}d_3^{e_3} is trivial on (a, b, c) with abc = 1 iff a^{ne_1}b^{ne_2}c^{ne_3} = 1 for all such triples over k. Taking (a, a^{-1}, 1) gives e_1 = e_2, and similarly e_2 = e_3.

(b) By Theorem 1(d) and (a), the transported data are a function of the image of the charge in the geometric quotient Q → F_q^×, (d_1, d_2, d_3) ↦ d_1d_2d_3. Its kernel (Z/γ)² is nontrivial. The charge is uniform over Q on the rigid core (RigidTensorSpecialLinearCharge), so there are pairs with the same geometric part and different TI_SL answers.

(c) Theorem 1(b) applied to the coordinate of the 1-dimensional target. ∎

This is a fixed-orbit form of Kummer conservation (RigidChargeSplittingAndKummerConservation, Theorem 2), which covers constructions with varying target orbits. The new points are that the target may be any single orbit of any group, and that the transport map is itself forced to be a semi-invariant ratio.

**Corollary 3 (alternating forms and class-2 groups).** Let GL(V) × GL(W) act on alternating bilinear maps V × V → W, with dim V = n and dim W = m. The kernel of the action is {(λ, λ²)} (scalars). An algebraic character det_V^a det_W^b is trivial on it iff na + 2mb = 0. Algebraic fixed-orbit transport sees only these characters of the transporter. These characters are the powers of d_V^{2m/g}d_W^{−n/g} with g = gcd(n, 2m). The rest of the SL(V) × SL(W)-charge is not transported: on a rigid orbit that is the kernel of this character on the charge group, a finite group, which is the analogue of the Kummer part. *Proof:* Theorem 1(d). ∎

**Corollary 4 (when transport is cheap).** For GL_n acting on n×n matrices by left multiplication, with N = SL_n, Φ = det is an algebraic transport into the orbit k^× and is polynomial-time computable. So the special-linear refinement is trivially reducible. In the language of NormalSubgroupOrbitLaw, this is the coordinate-reading channel in its purest form. Theorem 1 says this is the only shape algebraic fixed-orbit universality can take.

## 3. Fixed object with marks

In the fixed-object universality of the Manin programme (FixedObjectUniversalityForDecisionProblems), the object is fixed and only markings vary. The analogue for orbit problems is as follows.

**Proposition 5.** Let T* be fixed and let G act on a set M of marks (vectors, pins, further tensors). Then (T*, m) and (T*, m′) are G-equivalent iff m′ ∈ Aut(T*)·m. They are N-equivalent iff m′ ∈ (Aut(T*) ∩ N)·m. So the fixed-object slice of an N-versus-G question at T* is the N-versus-G question for the pair Aut(T*) ⊵ Aut(T*) ∩ N acting on M, and the normal-subgroup orbit law applies to that pair.

*Proof.* g(T*, m) = (T*, m′) iff g ∈ Aut(T*) and gm = m′. ∎

**Corollary 6 (the slice is governed by Aut(T*)).** For 3-tensors over F_q:
(a) T* strongly rigid: Aut(T*) is the scalar kernel, which acts on M through a torus of explicit scalars. The slice is a torus orbit problem with explicit characters. No universality.
(b) T* = ⟨n⟩ = Σ e_i ⊗ e_i ⊗ e_i (the unit tensor): Aut(⟨n⟩) = {(D_1P, D_2P, D_3P) : D_i diagonal, D_1D_2D_3 = I, P a permutation matrix}. It acts faithfully on the 3n(q − 1) vectors λe_i^{(k)}. So for q ≤ poly(n), Theorem 2 of NormalSubgroupOrbitLaw gives special ≤ ordinary on this slice (pins compiled as there).
(c) T* = 0: Aut = G, and the slice is the whole of OQ 1.9 (a tautology: the marks carry the tensor).

*Proof of the description in (b).* View ⟨n⟩ as the matrix space D_n of diagonal matrices, in the slicing along the third mode. (A, B, C) is an automorphism iff A·D_n·B^T = D_n as subspaces, with C determined by the induced map. Since I ∈ D_n, AB^T =: D_0 is diagonal and invertible. Then A D_n A^{-1} = A D_n B^T D_0^{-1} = D_n.

So A normalises the algebra D_n. It permutes its primitive idempotents E_kk (conjugation preserves idempotence, rank and primitivity), hence A is monomial. Then B^T = A^{-1}D_0, which is monomial with the same permutation. The induced map on the third mode sends E_kk to A E_kk B^T, a multiple of E_{σ(k)σ(k)}, so C is monomial with the same permutation. The scalar condition is D_1D_2D_3 = I. Conversely all such triples fix ⟨n⟩. ∎

(The same description, with det Aut(⟨n⟩) and an oracle-free algorithm for TI_SL on concise rank-n cubes, is edge M of SpecialLinearTensorIsomorphismReductionTree, written in the same round. The new point here is the marked slice: (⟨n⟩, marks) under Aut(⟨n⟩), which is a different problem.)

So no single T* is universal in a nontrivial way. Each slice's difficulty is the normal-subgroup orbit law for Aut(T*). It runs from trivial (rigid T*), through markable with index n (unit tensor), to the full question (T* = 0). For T* = the matrix multiplication tensor ⟨k, k, k⟩ (n = k²), the automorphism group contains the image of GL_k³ (a classical fact, de Groote 1978; not reopened). The mark index is then q^{Θ(k)} = q^{Θ(√n)}, and Theorem 2 of the companion package gives a q^{O(√n)}-query reduction on that slice. We record this only as a remark.

## 4. Why Murphy-type fixed-object universality does not transfer

FixedObjectUniversalityForDecisionProblems, Theorem C (affine ceiling): when markings enter an interface affinely, the answer sets are cosets or semilinear, and no universality arises. Universality needs a bilinear interface in which both arguments are unknown.

For an abelian-quotient refinement, the special-linear condition enters through the homomorphism π, as the test π(g₀) ∈ π(Stab x). This is affine in exactly that sense: the charge of a composite is the product of charges, and Lemma 1 makes the answer set a coset of π(Stab x). Theorem 1 adds that every algebraic way of moving the charge to a fixed object factors through characters, which are again affine.

So the fixed-object route can only relocate the difficulty, into Aut(T*) (Proposition 5) or into the evaluation of a semi-invariant (Corollary 2(c)). It cannot concentrate the difficulty. This is a structural explanation, not a theorem about all possible reductions. Non-algebraic transports, such as finite-group semi-invariants, can carry the Kummer part (RigidChargeSplittingAndKummerConservation, Proposition 4) and are not constrained by Theorem 1.
