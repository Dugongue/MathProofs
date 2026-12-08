# Two commutative modes remove the torus coset search

Status: informal written proofs, for review. Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135) remains open.

## 0. Setting

Let F = F_q be a fixed finite field of characteristic p. A tensor is a linear map A : V → Hom_F(X, Y). A transporter A → B is a triple (f, g, h) of invertible maps with

  B(f x) g = h A(x)  for all x ∈ V,

so that f, g, h carry source structure to target structure (ker B(fx) = g ker A(x), im B(fx) = h im A(x)). Its determinant triple is δ(f, g, h) = (det f, det g, det h) ∈ (F^*)^3. The transporters A → B form a coset of Aut(A); write D_A = δ(Aut A). A prescribed triple d is attained by some transporter iff d ∈ δ(g_0) D_A for one transporter g_0. In the usual covariant convention two legs carry inverse transposes; determinant-one transport is the same notion.

Throughout, V-mode conciseness is assumed: A is injective as a map V → Hom(X, Y). (If not, V = ker A ⊕ V′, every transporter preserves ker A, and its determinant on ker A is unconstrained; split off that factor.)

Earlier work. The geometric rank-frame theorem (package TensorDeterminantSpecialization) gives a deterministic polynomial-time Turing reduction of prescribed-determinant transport to ordinary TI over F when complete geometric rank-point data in the label mode are available and the pointwise-fixing algebra L has q^{dim L} ≤ N^C. The package TorusKernelTensorDeterminants extends this to semisimple L with many small simple factors (its Theorem A), computes the kernel determinant image for commutative L of any degree (Theorem B), and isolates the remaining step for large commutative factors as a cyclic torus coset search (CTS), solved in a spectral case and shown to need many queries for algorithms that use the module only through monomial coset queries. Both packages use one label mode.

This note uses commutative structure in two modes at once. Then the coset search becomes linear algebra followed by one multiplicative system over finite fields, which is decided deterministically by the generator-free algorithm of the package GeneratorFreeDeterminantSystemsOverFiniteFields (Result 1 there).

## 1. Covariant point data in two modes

Let Z_X(A) be a finite set of geometric points of P(X ⊗ F̄) or of P(X^* ⊗ F̄), and Z_Y(A) a finite set of geometric points of P(Y ⊗ F̄) or P(Y^* ⊗ F̄), defined by a rule that is covariant: for every transporter (f, g, h) : A → B, g maps Z_X(A) bijectively onto Z_X(B) (acting by g or by g^{-T}) and h maps Z_Y(A) onto Z_Y(B). Rank-threshold loci of the X- and Y-flattenings are examples, and so are eigenline sets of the centroid algebra (Section 5). Complete lists of closed points with residue fields are assumed supplied or computed, of polynomial total size.

Put

  L_X(A) = {b ∈ End_F(X) : b preserves every line of Z_X(A)}, L_Y(A) likewise.

These are F-subalgebras. **Hypothesis (H):** L_X(A) and L_Y(A) are commutative semisimple, i.e. finite étale F-algebras, with no bound on the number or degrees of their field factors.

For an étale algebra Λ write det_M(λ) for the determinant of λ ∈ Λ acting on a Λ-module M; if Λ = ∏ E_a and M = ⊕ M_a then det_M(λ) = ∏_a N_{E_a/F}(λ_a)^{dim_{E_a} M_a}.

## 2. Linearisation of the transporters respecting a matching

Fix a bijection (a matching) Z_X(A) → Z_X(B), Z_Y(A) → Z_Y(B), commuting with Frobenius.

**Step 1 (base maps).** The maps g ∈ End_F(X) sending each source point of Z_X(A) into its matched target point form an F-subspace W_X, cut out by homogeneous linear equations written in the residue-field bases. If some transporter (f, g_1, h_1) respects the matching, then W_X = g_1 L_X(A), a free right L_X(A)-module of rank one. Compute the primitive idempotents ε_a of L_X(A) (splitting an étale algebra; deterministic in fixed characteristic by Berlekamp's algorithm), pick a nonzero w_a ∈ W_X ε_a for each a, and put g_0 = Σ w_a. Then g_0 = g_1 Σ λ_a with λ_a a nonzero element of the field factor, so g_0 is invertible. If some W_X ε_a is zero, or g_0 is singular, no transporter respects the matching. Do the same for h_0 ∈ End(Y).

**Step 2 (reduction to the torus).** Every transporter respecting the matching has g = g_0 b, h = h_0 c with b ∈ L_X(A)^*, c ∈ L_Y(A)^*. Put B′(y) = h_0^{-1} B(y) g_0. The transport equation becomes

  B′(f x) = c A(x) b^{-1}.

Let Ω = L_Y(A) ⊗_F L_X(A), an étale algebra acting on Hom(X, Y) by (c ⊗ b) · M = c M b. Put 𝒜 = A(V) and 𝒜′ = B′(V), subspaces of Hom(X, Y) of the same dimension. By V-conciseness, (f, g_0 b, h_0 c) is a transporter iff the element τ = c ⊗ b^{-1} ∈ Ω^* satisfies τ𝒜 = 𝒜′, and then f = B′^{-1} ∘ (τ ·) ∘ A is determined.

**Step 3 (the multiplier module).** Put

  B_𝒜 = {ω ∈ Ω : ω𝒜 ⊆ 𝒜},  H = {ω ∈ Ω : ω𝒜 ⊆ 𝒜′}.

Both are computed by linear equations over F. B_𝒜 is a unital subalgebra of an étale algebra, hence étale; H is a B_𝒜-module.

**Lemma 1.** If some unit τ ∈ Ω^* satisfies τ𝒜 = 𝒜′, then H = τ B_𝒜. With primitive idempotents e_j of B_𝒜 (field factors B_j), each e_j H is one-dimensional over B_j, and τ_* = Σ_j h_j with any nonzero h_j ∈ e_j H is a unit of Ω with τ_* B_𝒜 = H and τ_*𝒜 = 𝒜′.

*Proof.* For ω ∈ H, τ^{-1}ω𝒜 ⊆ τ^{-1}𝒜′ = 𝒜, so ω ∈ τB_𝒜; the converse is clear. Then e_j H = τ B_j. Each h_j = τβ_j with β_j ∈ B_j nonzero, so τ_* = τ Σβ_j with Σβ_j ∈ B_𝒜^*. ∎

If the dimension test fails or τ_* is not a unit or τ_*𝒜 ≠ 𝒜′, there is no unit τ with τ𝒜 = 𝒜′, hence no transporter for this matching.

**Step 4 (the residual multiplicative system).** The transporters respecting the matching correspond exactly to triples (b, c, β) ∈ L_X(A)^* × L_Y(A)^* × B_𝒜^* with

  c ⊗ b^{-1} = τ_* β  in Ω^*.          (★)

Their determinants are

  det g = det g_0 · det_X(b),  det h = det h_0 · det_Y(c),  det f = κ_1 · det_𝒜(β),

where κ_1 = det(B′^{-1} ∘ (τ_* ·) ∘ A) (a determinant of an explicit map V → V) and det_𝒜(β) is the determinant of β on the B_𝒜-module 𝒜, transported to V by A. Indeed f = (B′^{-1} τ_* A)(A^{-1} β A) and the second factor is β acting on 𝒜.

Decompose Ω = ∏_γ Ω_γ into fields. Each Ω_γ is a field factor of E ⊗ E′ for field factors E of L_Y(A) and E′ of L_X(A), and receives explicit F-embeddings from E, E′ and from one field factor B_j. So (★) is a list of equations "ι(c_E) · ι′(b_{E′})^{-1} · ι″(β_j)^{-1} = (τ_*)_γ" in the fields Ω_γ. Together with the three determinant equations, which are products of norms and powers equal to prescribed elements of F^*, this is a system of multiplicative equations over explicitly presented extensions of F, formed by embeddings, norms and integer powers, with polynomially bounded degrees and dense data.

**Lemma 2.** For each prescribed d ∈ (F^*)^3, whether some transporter respecting the matching has δ = d is decided in deterministic polynomial time.

*Proof.* Insert d into the three determinant equations and apply the deterministic decision procedure for mixed-field multiplicative systems (GeneratorFreeDeterminantSystemsOverFiniteFields, Result 1: each ℓ-part of a unit group lives in an explicit subfield; Lenstra's deterministic field isomorphisms move all equations of one part into one cyclic group of known order; Smith normal form and the power test y^s = a ⇔ a^{M/gcd(s,M)} = 1 decide, with no generator and no discrete logarithm). Field splitting and isomorphisms are deterministic in fixed characteristic. ∎

**Where Kummer classes enter.** The system (★) can force a ratio of target data to be an ℓ-th power. Example: L_X, L_Y both split of dimension 2, B_𝒜 with blocks {(1,1),(2,2)} and {(1,2),(2,1)} in the 2×2 grid of geometric coordinates. Multiplying the four coordinate equations of (★) in two ways gives (β_1/β_2)^2 = τ_{12}τ_{21}/(τ_{11}τ_{22}), so a realiser exists only if this element of F^* is a square. In general the obstruction classes are the images of the target data in H^1(F, π_0(K)), where K is the diagonalisable kernel group of the torus homomorphism (b, c, β) ↦ c ⊗ b^{-1} β^{-1} (Lang's theorem kills the identity component). This is the descent obstruction in its Kummer form, and the power test is exactly the evaluation of these classes. The orders of these classes can be large, which is why the generator-free procedure is used rather than enumeration.

## 3. The theorem

**Theorem C.** Fix F = F_q. Let A, B : V → Hom(X, Y) be V-concise, with covariant point data Z_X, Z_Y in the X- and Y-modes satisfying Hypothesis (H) for A. Then prescribed-determinant transport A → B, and the full coset δ(Iso(A, B)) ⊆ (F^*)^3, have a deterministic polynomial-time Turing reduction to ordinary three-tensor isomorphism over F. No bound is imposed on dim L_X, dim L_Y or on the degrees of their field factors, and the V-mode is arbitrary.

*Proof.* (i) Matching. As in the geometric rank-frame theorem, a list of point marks (a source geometric point of Z_X or Z_Y sent to a target geometric point of the same residue degree) compiles with A and B into one ordinary TI instance over F whose answer is "some transporter respects all marks" (fixed-signature compiler, CGQTZ Theorem 4.1; marks in the X- and Y-modes are handled exactly as label marks, since the compiler is symmetric in the three roles). Pin the points of Z_X(A) ⊔ Z_Y(A) one at a time, trying every target point of the same degree; at most #Z candidates per step. If the unmarked query is negative, reject. This yields a complete matching that some transporter respects.

(ii) Point action of Aut(A). Let P ≤ Sym(Z_X(A)) × Sym(Z_Y(A)) be the image of Aut(A). Run the same marked queries with B = A along a pointwise stabiliser chain: at level i, with the first i − 1 points fixed, test every possible image of the i-th point and complete each affirmative answer greedily to a full matching. The resulting full matchings π_s are permutations in P, and by the Schreier argument they generate P. Polynomially many queries, since #Z is polynomial.

(iii) Kernel. The kernel of Aut(A) → P is K_A = {(f, b, c) : b ∈ L_X(A)^*, c ∈ L_Y(A)^*} ∩ Aut(A). It is the case B = A, identity matching, g_0 = 1, h_0 = 1, τ_* = 1 of Section 2. By Lemma 2, applied to each of the (q − 1)^3 triples, δ(K_A) is computed.

(iv) Generators. For each π_s apply Section 2 with B = A and matching π_s; Lemma 2 returns the set δ(realisers of π_s), a coset of δ(K_A); keep one element d_s. Since Aut(A) is generated by K_A and lifts of generators of P, D_A = ⟨δ(K_A), d_s⟩.

(v) The pair. For the matching found in (i), Lemma 2 gives the coset Δ_0 = δ(transporters respecting it) = d_0 δ(K_A). Then δ(Iso(A, B)) = d_0 D_A, and a prescribed d is attainable iff d ∈ d_0 D_A. All group computations are in (F^*)^3, of constant size. ∎

**Remarks.** (a) Mode symmetry: any two of the three modes may carry the commutative data; the third is identified with a subspace of Hom between the other two (as here) or with a quotient of their tensor product, and the same argument applies. (b) The theorem never solves a torus coset search: no element of the coset (★) is constructed, and none is needed. Only the B_𝒜-module generator τ_*, found by linear algebra, and a decision of a multiplicative system. Constructing an actual transporter would require roots of possibly large order in the residue fields. (c) Growing q. The matching stage and linear algebra are polynomial for growing q as well; the splitting of étale algebras and Lemma 2 need univariate factoring over F_p, so the reduction stays deterministic polynomial whenever the characteristic is polynomially bounded (Berlekamp), as in Result 3a of the generator-free package.

**On the naturality barrier.** Any reduction whose queries are invariant under GL-changes of coordinates of B fails, because B and its twists by determinant-nontrivial coordinate changes have the same ordinary class and different special-linear classes. Here the oracle queries are marked queries; their answers only produce a matching of covariant points. The orientation-sensitive information is read outside the oracle from the coordinates of B: det g_0, det h_0 and κ_1 are determinants of maps computed from B's raw entries, and the multiplicative system compares them with the norm characters of the kernel torus. The reduction is Turing, not many-one, and its non-natural part is this post-processing.

## 4. Relation to the one-mode framework

With commutative data in only one mode (the label mode, say), fixing the matching leaves t ∈ L^* with B(t ·) ≅ A as modules in the other two modes. That condition is a module isomorphism, not a monomial condition on t, and the set of feasible t is a coset of an unknown diagonalisable subgroup. This is the CTS of the torus-kernel package. A second commutative mode makes the other side of the transport equation diagonal too. The feasibility condition becomes "the pure tensor c ⊗ b^{-1} lies in the explicit coset τ_* B_𝒜^*". The multiplier algebra B_𝒜 is the linear-algebra shadow of the unknown subgroup, and computing it is what the one-mode setting cannot do.

## 5. A family: Galois-twisted code tensors

Let R be a finite étale F-algebra of degree N and V ⊂ R an F-subspace. Define T_{R,V} : V → Hom(R, R), T(v) = multiplication by v, presented in arbitrary bases of V, X = R, Y = R. For a geometric point γ : R → F̄ write c_γ = γ|_V ∈ (V ⊗ F̄)^*.

**Condition (C).** Every c_γ is nonzero, and c_γ, c_{γ′} are not proportional for γ ≠ γ′. (For split R = F^N, V is a projective linear code of length N: no zero coordinate and no two proportional coordinates.)

**Proposition 3.** Assume (C).
1. The centroid D_T = {(g, h) ∈ End X × End Y : T(v) g = h T(v) for all v} equals {(r, r) : r ∈ R} (multiplications). It is computed from raw input by linear equations and is covariant: a transporter (f, g, h) conjugates D_T onto D_{T′}.
2. Z_X = eigenlines of D_T on X ⊗ F̄ and Z_Y = eigenlines of the transpose action on Y^* ⊗ F̄ are covariant finite point sets, equal to the coordinate lines of R ⊗ F̄ ≅ F̄^N (one closed point per field factor of R). They coincide with the rank-one loci of the X- and Y-flattenings. L_X = L_Y = R, so Hypothesis (H) holds with no degree bound.
3. T_{R,V} ≅ T_{R′,V′} iff there are an F-algebra isomorphism φ : R → R′ and r ∈ R′^* with r φ(V) = V′. The transporters are (f, g, h) = (rφ|_V, b·φ, rb·φ) with b ∈ R′^*. For split R this is monomial equivalence of projective codes. So ordinary TI on the family contains monomial code equivalence, for which no polynomial-time algorithm is known.
4. Theorem C applies: special-linear (and any prescribed-determinant) isomorphism on this family reduces to ordinary TI in deterministic polynomial time over each fixed F_q.

*Proof.* 1. In split coordinates T(v) = diag(c_γ(v)). The equation T(v)g = hT(v) reads c_γ(v) g_{γγ′} = h_{γγ′} c_{γ′}(v) for all v. For γ ≠ γ′, non-proportionality forces g_{γγ′} = h_{γγ′} = 0; on the diagonal c_γ ≠ 0 forces g_{γγ} = h_{γγ}. The F-rational diagonal pairs are multiplications by R. If B(fv)g = hA(v) and (g′, h′) ∈ D_A, then B(fv)(g g′ g^{-1}) = h h′ A(v) g^{-1} = (h h′ h^{-1}) B(fv), so (g, h) conjugates D_A onto D_B.
2. D_T acts on X ⊗ F̄ through the N distinct characters γ, so its eigenlines are the coordinate lines; covariance follows from 1. The X-slice at u is v ↦ vu, of rank dim span{c_γ : u_γ ≠ 0}, which is 1 exactly on coordinate lines by (C); the Y-mode is the same computation. Endomorphisms preserving every coordinate line are diagonal, and the F-rational ones are R.
3. Conjugation by a transporter gives an algebra isomorphism φ with g r g^{-1} = φ(r) on X and the same φ on Y, because D_{T′} consists of equal pairs. Hence g(u) = φ(u) g(1), i.e. g = b·φ with b = g(1), and h = c·φ. Then f(v) φ(u) b = c φ(v) φ(u) for all u, so f(v) = (c/b) φ(v) and V′ = rφ(V) with r = c/b. The converse is a direct check. For R = F^N an algebra isomorphism is a coordinate permutation, so this is monomial equivalence.
4. Immediate. ∎

In this family the residual system is explicit. For a fixed φ, H_φ = {r ∈ R′ : r φ(V) ⊆ V′} = r_0 B_{V′}, where B_{V′} = {s ∈ R′ : sV′ ⊆ V′} is the multiplier algebra of V′ (functions constant on the connected components of the matroid of V′, in the split case). With field factors B_j of B_{V′}, k_j = dim_{B_j} e_j V′ and n_j = [e_j R′ : B_j], the determinant coset of the transporters over φ is

  κ · {(∏_j x_j^{k_j}, s, s ∏_j x_j^{n_j}) : x_j, s ∈ F^*}

(norms from finite fields are surjective), with κ computed from det φ, det(r_0 φ|_V) and N(r_0).

**Position relative to the one-mode theorems.** Take R with a field factor E of degree d > C log N. Using X (or Y) as label mode, Theorem A of the torus-kernel package does not apply (factor too large); Theorem B gives the kernel; the base transporter is a CTS instance on E. Its spectral criterion (Proposition 6) uses the pencil u ↦ (v ↦ v(x_0 − z x_1)) for Frobenius-conjugate idempotent vectors x_0, x_1 of E. That pencil has rank 2 for every z ∉ {0, ∞} by (C), so there is no finite nonzero rank-drop point. The blown-up pencils of Proposition 6′ are rank-constant off {0, ∞} for the same reason, since X has E-dimension 1 in that factor. Using V as label mode, the rank loci are the minimal-support vectors of V, whose number is exponential in general (for generic V of dimension k in R there are about C(N, k−1) of them), so polynomial complete point data are unavailable. These instances therefore lie in the residual core of the one-mode framework. Under Theorem C the coset search on them is linear algebra.

## 6. What remains

1. One commutative mode only. If exactly one mode carries commutative covariant data with large factors and the other two modes carry no usable point data, the CTS of the torus-kernel package remains. Theorem C shows that this residual is a phenomenon of a single commutative mode.
2. Non-commutative large simple factors in the point-fixing algebras (unchanged from the torus-kernel package).
3. Generic tensors have no finite covariant point sets in any mode, so none of these frameworks reaches the hard core. OQ 1.9 remains open.

## Weakest step

The marked-query compilation for point marks in the X- and Y-modes. It is the same fixed-signature compiler statement used for label marks in the earlier packages; mode symmetry of that compiler was checked only at the level of its statement. Second: Lemma 2 relies on the generator-free mixed-field decision of the companion package, which is itself a written proof, not independently audited. Lemma 1 and Steps 1–4 are elementary.

## References

- X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang, On the complexity of isomorphism problems for tensors, groups, and polynomials III, arXiv 2306.03135 (Open Question 1.9, Theorem 4.1).
- J. A. Grochow, Y. Qiao, Isomorphism problems for tensors, groups, and cubic forms: completeness and reductions, arXiv 1907.00309 (code equivalence reduces to tensor isomorphism).
- Packages of this repository: TensorDeterminantSpecialization (geometric rank frames), TorusKernelTensorDeterminants (torus kernels, CTS), GeneratorFreeDeterminantSystemsOverFiniteFields (mixed-field multiplicative systems).
- H. W. Lenstra, Finding isomorphisms between finite fields, Math. Comp. 1991.
- E. Berlekamp, Factoring polynomials over large finite fields, Math. Comp. 1970.
- R. Kannan, A. Bachem, Polynomial algorithms for computing the Smith and Hermite normal forms, SIAM J. Comput. 1979.
- S. Lang, Algebraic groups over finite fields, Amer. J. Math. 1956.
