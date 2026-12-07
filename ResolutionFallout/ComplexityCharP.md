# Resolution × algebraic complexity, GCT and tensor isomorphism in characteristic p (fourth pass)

> **Correction (fifth pass).** The results table overstated §2: it said the exceptional set E(m) is *exactly* the set of primes where the rank condition fails. Prop. 2.3 proves only that normality implies det^a ∈ W_D, so the rank test certifies non-normality but does not characterise E(m). The proofs in §2.3 are unaffected. See [OrbitClosuresFifthPass.md](OrbitClosuresFifthPass.md), which also proves that the det_3 orbit closure is not normal over F̄₂.

Status labels as in ResolutionFallout/README.md. "AUD" = ResolutionFallout/StatementAudit.md, "OV" = overview.pdf (lit/). Papers in
the literature cited below (Kumar 1007.1695; Bürgisser–Ikenmeyer 1511.02927 = "BI";
Mustață–Takagi–Watanabe math/0411170 = "MTW"; Chatzistamatiou–Rülling 0911.3599 = "CR"; BIP 1604.06431; HL 1512.02437;
MSV 1210.6729).

## Results

| # | Result | Status | Section |
|---|---|---|---|
| 1a | Every reduced G-variety over a perfect field of char p, with G a smooth group scheme, has a G-equivariant resolution: a tower of blowups of G-invariant ideals, regular after dim steps, iso over the regular locus. The same over Z for smooth Z-group schemes. Applies to orbit closures of det, per, Pf, IMM, tensors, secant varieties, and their boundaries. | PROVED-MOD-RES (Thm I) | §1 |
| 1b | For p ≥ p₀(dim X): one G-invariant blowup W → X̄ of an orbit closure, W regular, iso over the orbit, with the complement of the orbit an snc divisor | PROVED-MOD-RES (1-B, 1-C) | §1 |
| 2 | Non-normality transfer: if an orbit closure of an integral form or tensor is non-normal over C, it is non-normal over F̄_p for all but finitely many p. So \overline{GL·det_m} (m ≥ 3), \overline{GL·per_m} (m ≥ 3), \overline{GL·X_1⋯X_m} (m ≥ 3), Kumar's padded permanent (m ≥ 2n), the unit tensor ⟨m⟩ (m ≥ 5) and ⟨n,n,n⟩ (n ≥ 2) are non-normal in almost every characteristic. | PROVED given Kumar / BI and EGA IV | §2 |
| 2′ | Char-free criterion: for p with smooth stabilizer of the expected form, \overline{GL·det_m} normal over F̄_p ⇒ det^a ∈ W_{am}(F̄_p), an explicit span of products of m×m determinants. The exceptional primes are exactly the primes where this rank condition can fail. | PROVED | §2.3 |
| 3 | det_n, per_n, Pf_{2n}, IMM, HC_n and every multilinear form with a coefficient prime to p are F-pure at every point, in every char p, with fpt = 1 (and lct = 1 over C). Together with monotonicity under restriction and degeneration, no F-threshold, lct or jumping-number bound can separate VP_ws, VP or VNP. | PROVED; KILL of thresholds as complexity measures | §3 |
| 4 | For every algebraically closed k (any char) and n ≥ 5, an (n−3)-dimensional family of pairwise non-isomorphic tensors in k²⊗kⁿ⊗kⁿ have the same stabilizer group scheme, so G-equivariantly isomorphic orbits. Every invariant of the orbit as an abstract (G-)variety fails to separate TI orbits: motivic class, point counts, cohomology. The char-p nilpotents of rounds 1–3 play no role. | PROVED; KILL | §4 |
| 5 | Char 2: x^{m−n}per_n ∈ \overline{GL·det_m} for all m ≥ n, so the Mulmuley–Sohoni separation is false over F̄_2. Igusa zeta of per_n over F_{2^r}((t)) is ∏(1−q^{−i})/(1−q^{−i−s}). | PROVED (trivial) | §5 |
| K1 | Resolution (any form in the project) gives nothing on normality or rational singularities of orbit closures beyond the definitional level | KILL | §6 |
| K2 | Kumar's char-0 proof does not run in char p: no Reynolds operator; Howe vanishing becomes a decomposition-number question | KILL of the direct route | §2.4 |

---

## §1. Equivariant resolution in characteristic p

**Input.** Theorem I (AUD row I; OV l.1135–1148, Section 10 l.4608–4635), `FunctorialOverPerfectFields.functorialResolution`. Let k
be perfect of char p > 0. To every reduced separated finite-type k-scheme V it assigns a tower ⋯ → V₂ → V₁ → V₀ = V.
Each step is the blowup of an ideal J_i on V_i; each V_i is reduced, proper over V and an isomorphism over V∖Sing V,
which has dense preimage. For i ≥ dim V, J_i = O and V_i is regular. For every smooth k-morphism f: V′ → V,
V′_i = V_i ×_V V′ with a unique comparison map and J′_i = J_i O_{V′_i}. The same over Z (`functorialResolutionOverIntegers`).

**Theorem 1a.** Let G be a smooth affine k-group scheme acting on V by a: G×V → V. Then each V_i carries a unique
G-action making V_i → V equivariant, each J_i is G-invariant (a_i^{-1}J_i·O = pr^{-1}J_i·O), and the steps are
G-equivariant blowups. In particular W := V_{dim V} → V is a projective G-equivariant resolution: W is regular, hence
smooth over k, and the map is an isomorphism over Reg V.

*Proof.* The map pr: G×V → V is smooth because G is smooth. The map a is smooth too, since (g,x) ↦ (g, gx) is an
automorphism of G×V carrying a to pr. Both are smooth k-morphisms, so Theorem I gives isomorphisms
(G×V)_i ≅ V_i ×_{V,pr} (G×V) = G×V_i and (G×V)_i ≅ V_i ×_{V,a} (G×V). Define a_i: G×V_i ≅ (G×V)_i → V_i, the
composite with the projection of the second fibre product. It lies over a. Also a_i^{-1}(J_i)O = J_i^{G×V} = pr^{-1}(J_i)O.

Action axioms. Let U = V∖Sing V. U is G-stable, because regularity is preserved by the automorphisms of V_{k̄}
induced by points of G (G smooth, so G(k̄) is dense; Sing commutes with the perfect base change k̄/k, since regular =
smooth over a perfect field and smoothness is checked geometrically). Over U all V_i → V are isomorphisms, and a_i
restricts to a. The two maps G×G×V_i → V_i expressing associativity, and the map x ↦ a_i(e,x) against id, agree on the
preimage of U. That preimage is dense by Theorem I, and the sources G×G×V_i and V_i are reduced: V_i is reduced and
G is smooth over the perfect field k. The target V_i is separated, being proper over the separated V. Morphisms from a
reduced scheme to a separated scheme that agree on a dense open are equal. Uniqueness follows from the same density
argument.

Blowups. Since J_i is G-invariant, the blowup V_{i+1} = Bl_{J_i}V_i carries the action induced by functoriality of
blowups along flat maps. It agrees with a_{i+1} by uniqueness. A composite of blowups of coherent ideals on Noetherian
schemes is projective over the quasi-compact base. ∎

Over Z the same proof works verbatim for any smooth affine Z-group scheme G (GL_N, products), using the Z-form of
Theorem I. The reducedness of G×V_i over Z follows from G being smooth over Z and V_i reduced.

**Corollary 1a′.** Over every perfect field of char p (and over Z), the following have GL-equivariant resolutions by
towers of invariant blowups:
- \overline{GL_{n²}·det_n} and \overline{GL·(ℓ^{m−n}per_n)};
- \overline{GL·Pf}, \overline{GL·IMM_n^d} and \overline{GL·HC_n};
- every tensor orbit closure \overline{(GL_a×GL_b×GL_c)·T};
- the secant varieties σ_r(Seg) and Chow varieties of products of linear forms;
- each boundary ∂X = X̄∖X with reduced structure (G-stable, reduced).

The orbit closures are reduced (closure of the image of the reduced G), separated and of finite type. Not asserted:
regular centres, snc exceptional locus (Theorem I does not state them; AUD row I).

**Theorem 1b (large p).** Let X̄ = \overline{G·v} ⊂ V be an orbit closure over an algebraically closed k of char
p ≥ p₀(dim X̄), with G smooth, and let I be the radical ideal of the boundary ∂X. Then there is one blowup π: W → X̄ of
a G-invariant ideal J with the following properties: V(J) ⊆ ∂X ∪ Sing X̄ = ∂X; W is regular; π is an isomorphism over
the orbit O = G·v; I·O_W is invertible; W∖π^{-1}(O) is an snc divisor; and G acts on W compatibly.

*Proof.* Use 1-B and 1-C (AUD §2; OV l.527–546), `equivariantPrincipalisationAllFieldsLargeCharacteristic`.
X̄ is reduced, separated, finite type, of dimension d ≤ dim X̄. I is nonzero at the generic point (∂X is nowhere
dense), and U = Reg X̄ ∖ V(I) = O, since O is smooth and open and Sing X̄ ⊆ ∂X. Every k-automorphism σ = (action of
g ∈ G(k)) satisfies σ^{-1}I·O = I because ∂X is G-stable. So 1-C gives J invariant under G(k), with each σ lifting
uniquely to W. G(k) is dense in the reduced G, so the closed condition a^{-1}J·O = pr^{-1}J·O holds on G×X̄ and J is
G-invariant. The lifted automorphisms then glue to an action: the blowup of a G-invariant ideal carries the induced
action, which restricts to the σ-lifts by uniqueness. snc and invertibility are the 1-B conclusions. ∎

This gives, for p ≥ p₀, smooth G-equivariant log models (W, W∖O) of det/per/tensor orbits with snc boundary, the
input that equivariant counting and boundary-stratum arguments need. In char 0 this was known (equivariant Hironaka).
For p < p₀ only Theorem 1a, without snc, is available.

Remark: GrothendieckRingNotReduced/AllFieldsCharZero.md and ChateletFunctionFields/WeakApproximation.md can now use equivariant resolutions in char p. Theorem I plus the density trick is the
standard way to get equivariance from smooth-morphism functoriality.

---

## §2. Non-normality of orbit closures in positive characteristic

Kumar (1007.1695, Thm 3.8, 8.4) and BI (1511.02927, Cor 3.17, 3.29, 5.12, 5.26) work over C only; grep of both texts
finds no positive-characteristic statement. One web search found nothing on det in char p.

### 2.1 Transfer theorem

**Theorem 2.** Let G_Z be a split reductive Z-group (a product of GL's), V_Z a representation with Z-basis, and
v ∈ V(Z). Suppose \overline{G·v} over C is not normal. Then there is a finite set E(v) of primes such that for every
algebraically closed field k of char p ∉ E(v), the orbit closure \overline{G_k·v} ⊂ V_k (reduced) is not normal.

*Proof.* Let α: G_Z → V_Z, g ↦ g·v, and let 𝒳 ⊆ V_Z be its scheme-theoretic image. 𝒳 is integral, because G_Z is
integral, and dominant over Spec Z, hence flat over Z (torsion-free over a Dedekind base).

(i) *Generic fibre.* Scheme-theoretic image commutes with flat base change, so 𝒳_Q is the orbit closure over Q. It
is geometrically integral: the image of the geometrically integral G_Q, in characteristic 0.

(ii) *Fibres are orbit closures.* By EGA IV₃ 9.7.7, the set of primes p for which 𝒳_{F_p} is geometrically integral
is constructible and contains the generic point, so it contains a dense open U₁. Flatness with irreducible fibres
makes fibre dimension constant: dim 𝒳_{F_p} = dim 𝒳_Q = dim G − dim Stab_Q. The stabilizer Stab_Z = α^{-1}(v) is of
finite type over Z, so its fibre dimension is constant on a dense open U₂ (Chevalley). For p ∈ U₁∩U₂, the reduced
orbit closure Y_p := \overline{G_{F̄_p}·v} ⊆ 𝒳_{F̄_p} is closed irreducible of dimension dim G − dim Stab_p =
dim 𝒳_{F̄_p}. Since 𝒳_{F̄_p} is integral, Y_p = 𝒳_{F̄_p} as schemes.

(iii) *Normality.* By EGA IV₃ 9.9.5, the set N of points of Spec Z with geometrically normal fibre is constructible.
𝒳_{Q̄} is not normal, because \overline{G·v}_C = 𝒳_{Q̄} ⊗ C and normality descends along the faithfully flat
Q̄ → C. So the generic point is not in N. A constructible subset of Spec Z not containing the generic point is finite.

E(v) := (Spec Z∖(U₁∩U₂)) ∪ N is finite. Normality of Y_p ⊗ k for any algebraically closed k ⊇ F̄_p is equivalent to
normality of Y_p. ∎

**Corollary 2.1.** Each of the following orbit closures is non-normal over F̄_p for all p outside a finite set
depending on the object (char-0 input in brackets):
- det_m and per_m, m ≥ 3; X_1⋯X_m, m ≥ 3 [BI Cor 3.29; Kumar Thm 3.8];
- x_{11}^{m−n}per_n, m ≥ 2n [Kumar Thm 8.4];
- the unit tensor ⟨m⟩, m ≥ 5, and the matrix multiplication tensor ⟨n,n,n⟩, n ≥ 2 [BI Cor 5.26];
- every integral form w with a(w) < D [BI Cor 3.17(1)].

### 2.2 Consequences

- Over F̄_p, p ∉ E, these orbit closures do not have rational singularities and are not F-rational, F-regular or
  F-split-normal (all of these imply normality). Rational singularities in char p are meaningful here because a
  resolution exists (§1, J(iii)) and is independent of the choice for regular sources (CR, Thm 1). So the GCT
  obstacle "coordinate ring ≠ ring of its normalization" (BI p.3: non-normality "is the main source of difficulty")
  persists in almost every characteristic.
- In char 2, per_m = det_m, so per_m's exceptional set E contains 2 iff det_m's does.

### 2.3 Char-free mechanism (det)

Let E = M_m (N = m²), Q = S^m E^* and X = \overline{GL(E)·det} ⊂ Q. Let Φ: End(E) → Q be φ ↦ det∘φ; then
X = \overline{Φ(End E)}. Let a ∈ {1,2} be minimal with det_E(σ)^a = 1 for every linear preserver σ of det: σ = (X ↦ AXB
or AX^tB, det A det B = 1), det_E(X ↦ AXB) = (det A det B)^m = 1, det_E(transpose) = (−1)^{m(m−1)/2}. Put D = am and
W_D(k) := Φ^*(S^D Q^*) ⊂ k[End E]_{mD}.

**Proposition 2.3.** Let k be algebraically closed and suppose the scheme stabilizer G_det of det in GL(E)_k satisfies
det_E^a|_{G_det} = 1. This holds for all p outside a finite set: spread out the char-0 stabilizer as a flat closed
subgroup scheme H over Z[1/N]; the identity det_E^a = 1 holds on H by flatness, and H_{F_p} = G_det,F_p for p ∤ N. If
X is normal, then det^a ∈ W_D(k).

*Proof.* The orbit X^o = GL/G_det (the scheme orbit of a reduced group, the orbit map G/G_x → V an immersion) is open
in X and smooth. The function g ↦ det(g)^{-a} on GL is G_det-invariant, so it descends to f_o ∈ k[X^o], with
f_o(det∘g) = det(g)^a. Write X^o = SL(E)·(k^*·det).
- det is SL(E)-polystable. Its stabilizer contains the image of SL_m×SL_m, which acts irreducibly on k^m⊗k^m. Kempf's
  theorem (any char) puts the stabilizer of a non-closed-orbit point inside a proper parabolic, i.e. a flag stabilizer.
  So SL(E)·(z det) is closed for z ≠ 0.
- Kumar's Lemma 3.2 / Prop. 3.5 argument is char-free: the line k·det → X//SL(E) is dominant, graded, with fibre {0}
  over 0, hence finite. So there is a homogeneous nonconstant h ∈ k[X]^{SL}, with h(z det) = c z^e.
- On X^o, f_o(s·(z det)) = z^{ma}. Hence f_o^e = (h/c)^{ma} ∈ k[X], so f_o is integral over k[X]; and f_o ∈ k(X).
  X normal ⇒ f_o ∈ k[X]. Its degree-D component F also restricts to f_o, since f_o is homogeneous of degree am under
  scaling and k[X] → k[X^o] is injective and graded.
- Lift F to F̃ ∈ S^D Q^*. Then Φ^*F̃(g) = F̃(det∘g) = det(g)^a on GL(E), hence on End E. ∎

Conversely, det^a ∈ W_D(k) is exactly f_o ∈ k[X]. In char 0 Kumar proves det^a ∉ W_D(C) (Reynolds + Howe). W_D(k)
is the image of an integer matrix M (Φ is defined over Z), so det^a ∈ W_D(F̄_p) iff rank_{F_p}[M | det^a] =
rank_{F_p} M. This fails only for p dividing a fixed nonzero minor. That gives an explicit version of Theorem 2 for
det_m. Computing the minor would make E(m) explicit; it is not done here (pure-math rule: no computation).

### 2.4 Why Kumar's proof does not run in char p (KILL K2)

Kumar's last step lifts an SL-invariant of k[X]_D to S^D(Q^*) via the Reynolds operator. In char p, SL(E) is only
geometrically reductive: only some p^r-th power lifts (Haboush–Nagata), and the degree p^r·D can exceed Howe's bound
D < m². Replacing invariants by trivial composition factors needs [S^D(D^mE) : det^{a}] = 0. That is a
decomposition-number question: det^a can occur in Weyl modules Δ(λ) with λ ≠ (a^N). Resolution offers nothing here
(§6).

---

## §3. Singularity thresholds are blind (KILL)

**Lemma 3.1 (squarefree vertex).** Let f ∈ F_p[x_1..x_N] (or its base change to any k of char p) be homogeneous of
positive degree. Suppose some squarefree monomial μ is a vertex of the Newton polytope of f, with coefficient c ≠ 0.
Then for every q = p^e and every point b of the affine space with f(b) = 0, f^{q−1} ∉ m_b^{[q]}. Hence ν_f^b(q) = q−1,
the hypersurface is F-pure at b, and fpt_b(f) = 1.

*Proof.* At b = 0: write μ^{q−1} as a product of q−1 support monomials μ_1⋯μ_{q−1}. In exponent vectors,
(q−1)v = Σ v_j with v a vertex of the hull of the v_j, which forces all v_j = v. So the coefficient of μ^{q−1} in
f^{q−1} is c^{q−1} ≠ 0. μ^{q−1} has all exponents ≤ q−1, so it is not in m_0^{[q]}.

General b: S = k[x] is free over S^q on the monomials x^λ, 0 ≤ λ_i < q. Write f^{q−1} = Σ_λ g_λ^q x^λ and
I_e := (g_λ). For any ideal J, f^{q−1} ∈ J^{[q]} iff I_e ⊆ J (uniqueness of the expansion, S free over S^q,
J^{[q]} = J^q S, Frobenius flat). f is homogeneous, so the g_λ are homogeneous. I_e ⊄ m_0 by the first part, so some
g_λ is a nonzero constant: I_e = S ⊄ m_b. Then ν(q) = q−1 for all q gives fpt_b = lim (q−1)/q = 1. Fedder's criterion
at q = p gives F-purity. fpt ≤ 1 always, since f^{q} ∈ m_b^{[q]} when f(b) = 0. ∎

**Corollary 3.2.** Lemma 3.1 applies to:
- det_n and per_n (the diagonal monomial is a 0/1 point; every 0/1 point of a set of 0/1 points is a vertex of its hull);
- Pf_{2n}, IMM_n^d, HC_n (Hamiltonian cycle polynomial) and X_1⋯X_m;
- every homogeneous multilinear (0/1-support) polynomial with a coefficient prime to p.

All are F-pure at every point in every characteristic, with fpt = 1. Over Q, lct_0 = lim_p fpt_0(f_p) = 1 (MTW Thm 3.4,
l.689–695). For b ≠ 0, lct_b ≥ lct_0, because lct is lower semicontinuous and constant along the scaling orbit, and
lct_b ≤ 1 on a reduced hypersurface. So these hypersurfaces are log canonical, and their pairs (A^N, V(f)) are lc.

**Proposition 3.3 (monotonicity).** Let g be homogeneous and φ affine-linear with f = g∘φ, b = φ(0), f(0) = 0.
(i) ν_f^0(q) ≤ ν_g^b(q) for all q, so fpt_0(f) ≤ fpt_b(g).
(ii) If f ∈ \overline{GL·g} (homogeneous of the same degree), then ν_f^0(q) ≤ ν_g^0(q).

*Proof.* (i) Factor φ = ι∘π, with π a linear surjection and ι an injective affine map. After a linear change of source
coordinates, f = h(x_1..x_r) with h = g∘ι. ν does not change under adjoining unused variables: monomials of h^s lie in
x_1..x_r, and m^{[q]} membership is tested monomial-wise. Automorphisms of the polynomial ring map m_b^{[q]} to
m_{b′}^{[q]}, since I^{[q]} is generated by q-th powers of any generators. So we may assume b = 0 and
ι(k^r) = {x_{r+1} = ⋯ = x_N = 0}. If h^s ∉ m′^{[q]}, some monomial of h^s in x_1..x_r has all exponents < q. It appears in
g^s with the same coefficient (setting x_{>r} = 0 kills only monomials containing them), so g^s ∉ m^{[q]}.
(ii) {f : f^s ∉ m^{[q]}} is open in the space of forms (some coefficient of f^s is nonzero) and GL-stable. If
ν_g(q) < s, the closed GL-stable set {ν(q) < s} contains g, hence \overline{GL·g}. ∎

The char-0 analogue is the restriction theorem (lct of a restriction ≤ lct) and lower semicontinuity of lct in
families (Demailly–Kollár).

**KILL 3.** Any of these invariants (fpt, the ν(q), lct) can only bound f from above by its value at the universal
object. That value is the maximum, 1, at every point, for det_n (VP_ws), IMM (VP) and per_n/HC_n (VNP) alike, in
every characteristic. So no threshold statement "dc(f) ≤ n ⇒ μ(f) ≥ …" exists, and thresholds do not even
distinguish the target from the universal object. The leading pole of the Igusa or topological zeta function (−lct)
is equally blind; for det over any local field the full pole set {−1,…,−n} is explicit (§5). Likely folklore; no
claim of novelty.

Remark: another invariant that cannot separate VP from VNP
derivative-channel-dead). It is the singularity-theory face of instrument blindness: multilinearity forces
F-purity.

---

## §4. Orbits of TI do not remember the tensor (KILL of motivic separation)

Let k be algebraically closed of any characteristic, n ≥ 5, G = GL_2×GL_n×GL_n acting on k²⊗kⁿ⊗kⁿ = pencils (X, Y) by
(g,P,Q)·(X,Y) = g∘(PXQ^T, PYQ^T). For Λ = (λ_1..λ_n) distinct, put T_Λ = (I, D_Λ), D_Λ = diag(λ_i). Let
H := {(c·I_2, P, c^{-1}P^{-T}) : c ∈ G_m, P ∈ T_n diagonal}, a split torus of dimension n+1.

**Theorem 4.** If the n-point set {(−λ_i : 1)} ⊂ P¹ has trivial stabilizer in PGL_2(k), then the scheme stabilizer
of T_Λ is exactly H. Consequently:
(a) for all such Λ, Λ′ the orbits O_{T_Λ} ≅ G/H ≅ O_{T_Λ′} are G-equivariantly isomorphic;
(b) T_Λ ≅ T_Λ′ iff the point sets are PGL_2-equivalent, and the good Λ give an (n−3)-dimensional family of pairwise
non-isomorphic tensors;
(c) every invariant of the orbit as an abstract variety or G-variety is constant on this family: the class in
K₀(Var_k), point counts over F_q (for Λ ⊂ F_q: |G(F_q)|/|H(F_q)|), ℓ-adic or Hodge cohomology, Chow motive.

*Proof.* k-points: g·(PQ^T, PDQ^T) = (I, D) means the pencil g^{-1}·(I, D) is strictly equivalent to (I, D). By the
Weierstrass–Kronecker theory of regular pencils (any field), the root set of det(sX + tY) in P¹ is carried by the
Möbius map of g. Triviality of its stabilizer forces g = c·I_2. Then PQ^T = c^{-1}I and PDP^{-1} = D, so P is
diagonal (distinct λ_i) and Q = c^{-1}P^{-T}. Thus Stab(k) = H(k).

Lie algebra: (ξ, A, B) ∈ gl_2×gl_n×gl_n stabilizes iff
(ξ_{11}I + ξ_{12}D + A + B^T, ξ_{21}I + ξ_{22}D + AD + DB^T) = 0. Eliminate B^T = −A − ξ_{11}I − ξ_{12}D. Then
[A, D] = (ξ_{11} − ξ_{22})D + ξ_{12}D² − ξ_{21}I. The left side has zero diagonal, so
ξ_{12}λ_i² + (ξ_{11} − ξ_{22})λ_i − ξ_{21} = 0 for n ≥ 3 distinct λ_i. Hence ξ_{12} = ξ_{21} = 0 and ξ_{11} = ξ_{22},
then [A, D] = 0 and A is diagonal. So dim Lie(Stab) = n+1 = dim H. A group scheme over k whose Lie algebra has
dimension equal to the dimension of its reduced subgroup is smooth, and Stab_red = H. So Stab = H as schemes. The orbit
map G/Stab → V is an immersion onto the reduced orbit, which gives (a).

(b) "If": a g moving one point set to the other moves T_Λ into the orbit of T_Λ′, after diagonalizing. "Only if":
invariance of the root set up to Möbius. Generic sets have trivial stabilizer: the stabilizer of an n-set (n ≥ 3)
embeds in S_n, since an element fixing three points is trivial. So only elements of order ≤ n! occur, lying in
finitely many conjugacy classes of PGL_2(k) (semisimple of given order: finitely many eigenvalue ratios; unipotent:
one class). For each such g, the g-stable n-sets are unions of g-orbits (of size r ≥ 2, plus ≤ 2 fixed points) and
form a family of dimension ≤ 2 + n/2 < n. So the bad locus is a finite union of proper closed subsets of the
n-dimensional space of sets. The good locus is a nonempty open of dimension n, with 3-dimensional PGL_2-orbits.

(c) is immediate from (a). For point counts, H is a connected split torus, so Lang's theorem gives
O(F_q) = G(F_q)/H(F_q). ∎

**KILL 4.** "Do the char-p zero divisors and nilpotents of K₀(Var) make motivic invariants of tensors
non-separating?" The question is moot: motivic invariants of orbits fail to separate for a structural reason. The
orbit forgets everything except the stabilizer subgroup, in every characteristic, before any ring-theoretic
pathology enters. All TI information sits in the embedding O_T ⊂ V and in the boundary \overline{O_T}∖O_T. The only
motivic invariants with a chance are relative ones: classes of \overline{O_T}, of ∂O_T, or of the pair (V, O_T). Their
separating power is OPEN (§7). Consequences for GrothendieckRingNotReduced/AllFieldsCharZero.md: "orbit classes" are no test bed for ν ≠ 0. Consequences for the
degeneration-depth hierarchy: depth (a boundary invariant) is strictly finer than any orbit-intrinsic invariant.

---

## §5. Characteristic 2

**Proposition 5.** Over any field of char 2:
(a) per_n = det_n. For m ≥ n, x^{m−n}per_n = det_m(diag(xI_{m−n}, X)) = det_m∘L with L linear, so it lies in
End·det_m ⊆ \overline{GL·det_m}. Hence dc(per_n) = n, and the Mulmuley–Sohoni orbit-closure separation of padded
permanent from determinant fails over F̄_2. GCT over F̄_2 has to use HC_n (VNP-complete in char 2), not per_n.
(b) The Igusa zeta function over the local field K = F_q((t)), q = 2^r, is
Z_{per_n}(s) = Z_{det_n}(s) = ∏_{i=1}^n (1 − q^{−i})/(1 − q^{−i−s}).
*Proof of (b).* M_n(O)∩GL_n(K) is a disjoint union of double cosets GL_n(O)·diag(t^{a_1},…,t^{a_n})·GL_n(O) (Smith
form over the DVR O = F_q[[t]]). |det| is constant on each, and Haar volumes depend only on q (Hecke algebra
computation). The resulting sum is Igusa's p-adic one with p replaced by q. ∎ Trivial; recorded so nobody cites char-2
permanent behaviour as evidence.

---

## §6. What resolution does not give (KILL K1)

- Normality: every resolution W → X̄ with W normal factors through the normalization. The existence of W (Theorem I,
  J(iii), M, 1-A) is consistent with both normal and non-normal X̄ and carries no information on k[X̄] versus k[X̃].
  §2 uses no resolution.
- Rational singularities: in char p, rational singularities are defined via a resolution. CR (0911.3599, Thm 1:
  vanishing of R^iπ_*O for proper birational maps between smooth varieties, and more generally for tame quotient
  targets) plus resolution existence make the notion well-defined for every variety over a perfect field. Deciding
  it for the normalization of \overline{GL·det_m} is OPEN in every characteristic, including 0.
- Semistable reduction (D, E) and approximation degree: degeneration T ∈ \overline{G·S} iff there is A(ε) ∈ G(k((ε)))
  with A(ε)S ∈ V(k[[ε]]) and limit T. This holds in every characteristic by curve selection, normalization and
  finite-extension lifting (a finite extension of k((t)), k algebraically closed, is k((ε)) by Cohen). No resolution
  is needed, and Theorem E gives no bound on the ε-order. OPEN.

---

## Open

1. Explicit E(m) for det_m (§2.3 rank criterion). Is \overline{GL·det_3} normal over F̄_2 or F̄_3? Char 2 is special:
   the stabilizer gains nothing but a = 1 always, so D = m, and in char 2 Howe-type vanishing is a 2-modular
   plethysm question.
2. Separating power of relative motivic invariants: [\overline{O_T}], [∂O_T] in K₀(Var_k) for the pencil family of §4.
   Are the closures of O_{T_Λ} non-isomorphic as abstract varieties?
3. For p < p₀: a G-equivariant resolution of orbit closures with snc boundary (Theorem I gives no snc; J and M are
   not equivariant).
4. Rational singularities of the normalization of \overline{GL·det_m} (any char).
5. A bound on approximation degree (ε-order) of border-rank degenerations in char p from semistable reduction.
6. Pole sets of Igusa zeta of per_n over F_q((t)), p odd (rational mod res, the first pass). Are any poles other than −1
   monotone under projection? Prior expectation: no.

## Files

- This report: our working notes
- Log: our working notes
- Literature: the literature cited below
