# The dual-number cube in slope coordinates: Farey relations, a lattice criterion, and the crux

Notation. A vector is v = (n_v, b_v) = n_v + b_v ε, ε² = 0. T(x, y, z) = ℓ(xyz) with ℓ(n + bε) = b, so

T(x, y, z) = n_x n_y b_z + n_x n_z b_y + n_y n_z b_x,  H(x, y) = ℓ(xy) = n_x b_y + b_x n_y.

For n_v ≠ 0 the *slope* is θ_v = b_v / n_v ∈ Q. A primitive vector with n_v ≠ 0 is, up to sign, the same thing as a rational number in lowest terms: θ_v = b_v/n_v, D(θ_v) = |n_v|.

## 1. The basic identity

For n_x n_y n_z ≠ 0,

T(x, y, z) = n_x n_y n_z · (θ_x + θ_y + θ_z).   (S)

So a hyperedge with label c says: θ_x + θ_y + θ_z = c / (n_x n_y n_z). Vertices with scalar part 0 are treated separately: if n_x = 0 the hyperedge reads b_x n_y n_z = c.

**Lemma 1 (near-coprimality).** On a hyperedge with label c ≠ 0, every common divisor of two of the scalar parts divides c, and the content of each vertex divides c. *Proof.* Each term of T contains two scalar parts; T is linear in each vertex. ∎

**Lemma 2 (residues).** On a hyperedge with label c: n_y n_z b_x ≡ c (mod n_x). If gcd(n_x, c n_y n_z) = 1 this determines b_x mod n_x. *Proof.* T − n_y n_z b_x is a multiple of n_x. ∎

## 2. Dictionary

| Vectors | Slopes |
|---|---|
| ring product yz (content bounded) | θ_y + θ_z, denominators multiply |
| conjugate (n, −b) | −θ |
| unit twist v(1 + kε) | θ + k, k ∈ Z |
| pin (1, 0) | θ = 0 |
| scalar register (s, μ) | θ = μ/s: numerator fixed, denominator = the value |
| slope register (1, t) | θ = t ∈ Z |
| det-edge H(y, z) = λ | D(θ_y) D(θ_z) (θ_y + θ_z) = ±λ; after conjugating one side, |det| = λ: a Farey-type relation F_λ |
| rigid 2×2 block | a Farey edge: two rationals with |det| = 1 |
| third vertex of a frame | mediant |
| product reader | the difference of two Farey neighbours is ±1/(D D′), a unit fraction, hence a register |
| label-0 hyperedge | θ_x + θ_y + θ_z = 0 |

Consequences.

- **Full addition of slopes.** Label-0 hyperedges on free vertices give θ_x + θ_y + θ_z = 0 for arbitrary rationals. Scalar parts are not seen by label-0 hyperedges (they are scale-invariant in each vertex).
- **Scalar parts are seen only through nonzero labels**, where the three denominators are pairwise nearly coprime (Lemma 1) and the hyperedge says that θ_x + θ_y is F_c-related to −θ_z, with no cancellation in θ_x + θ_y beyond a divisor of c.
- **The hidden layer is the Farey graph.** A frame is a Farey edge, split-form readers are the unit fractions 1/(D(α)D(β)) attached to pairs with fixed determinant. The three readers of a Farey triangle with denominators p, q, p + q satisfy 1/(pq) = 1/(p(p+q)) + 1/(q(p+q)): they are a primitive solution of the label-0 hyperedge on three registers.
- **Visible theory.** Register slopes are rationals with bounded numerators. Among them one has: every Q-linear relation Σ a_i μ_i/s_i = a_0 (chains of label-0 hyperedges through free vertices), every binary affine relation on the values βs + αs′ = c, hence squaring, coprimality, the divisibility relation t² | w − λt − μ, and the Selling relation μ(1/s + 1/t + 1/w) = c/(stw).

The whole problem is therefore: rationals θ_v with denominators n_v, full addition, and on each nonzero hyperedge θ_x + θ_y + θ_z = c/(n_x n_y n_z).

## 3. Lattice criterion and the fractional-twist symmetry

Fix all scalar parts (nonzero). Let M be the 0/1 incidence matrix of hyperedges against free vertices and χ_u its columns. Put

γ_e(n) = c_e / ∏_{v ∈ e} n_v − Σ_{registers r ∈ e} μ_r/s_r − Σ_{pins in e} (pin slope).

**Proposition 3.** With these scalar parts the instance is solvable iff γ(n) ∈ L(n) := Σ_{u free} (1/n_u) Z · χ_u ⊂ Q^E. *Proof.* Divide each hyperedge equation by ∏ n and use (S); θ_u ranges over (1/n_u)Z. ∎

So solvability is (i) rational: γ(n) lies in the Q-span of the columns, which is a system of polynomial equations in the scalar parts coming from linear dependencies among hyperedges, and (ii) integral: a finite-index membership, i.e. congruences.

**Corollary 4 (fractional twists).** Solutions with the same scalar parts differ exactly by θ_u ↦ θ_u + k_u with k_u ∈ (1/n_u)Z, Σ_{u ∈ e} k_u = 0 on every hyperedge, and k = 0 on pins and scalar registers.

**Lemma 5 (ℓ-primary network).** Let ℓ be a prime not dividing any nonzero label. Each nonzero hyperedge contains at most one vertex u with ℓ | n_u, and then the ℓ-primary part of θ_u in Q_ℓ/Z_ℓ equals that of c/(n_u n_x n_y). On label-0 hyperedges the ℓ-primary parts add to zero. *Proof.* Lemmas 1, 2 and (S). ∎

## 4. The crux in this language

For θ = b/n in lowest terms, the Farey neighbours have denominators q ≡ ±b̄ (mod n), b b̄ ≡ 1. Consecutive neighbours in the fan have q_{k+1} = q_k + n. The visible readers are

A_k = n q_k,  A_{k+1} − A_k = n²,  A_k ≡ ±b̄ n (mod n²).

More generally F_λ-neighbours give readers ≡ ±λ b̄ n (mod n²). So what a hidden vertex shows is a coset of n²Z inside nZ, and the unit of measure of that coset is b̄. For a register (b = ±1) the unit is 1.

Each of the following would settle undecidability (first four are equivalent to each other; proofs in `DualNumberCubeHiddenLayer/ProductGadgetAndVisibility.md`, or immediate):

1. **VIS**: the relation ψ = 1/D(θ) between an arbitrary rational θ and a unit fraction.
2. **EQN**: D(θ) = D(θ′) between arbitrary rationals.
3. **Denominator divisibility**: D(ψ) | D(θ), i.e. ψ ∈ Zθ + Z (then VIS is "ψ a unit fraction, D(ψ) | D(θ), D(θ) | D(ψ)").
4. **Modular inverse of slopes**: from coprime visible a, b produce the slope b̄/a mod Z (equivalently, the Farey edge with denominators a, b).
5. **J**: the swap (n, b) ↦ (b, n) on any thick set, e.g. θ ↦ 1/θ on integers (this is the earlier EQ criterion). H and all F_λ are invariant under J; only slope addition is not.
6. **Lower unipotent**: (n, b) ↦ (n + b, b) on free vertices. With twists it generates SL₂(Z), hence J.
7. **Coprime multiplication of registers**: {(a, b, ab) : gcd(a, b) = 1}. Implied by VIS, and sufficient: 1/(as) + 1/(bs) = 1/(ab) ⟺ s = a + b gives coprime addition, then addition and squaring give multiplication (proved in `UnitFractionTheory.md`).
8. **VIS into an integer slope**: copying a hidden scalar part n_v into a slope register (1, t), t = n_v. Slope registers add in one hyperedge, so this also suffices (`VisibilityGadgetSearch.md`).

What is known to fail (each with an exact reason):

- Equal-difference comparison: ties A_0 = A′_0, A_1 = A′_1 between the fan of θ and the fan of a register 1/s force n² = s² but also q = ±q′, hence b ≡ ±1 (mod n).
- Residue operations available without changing the denominator: b ↦ −b, b ↦ b + kn, b ↦ jb and b ↦ b/j for constants j coprime to n, and b ↦ b̄ only in the sense that neighbours' denominators are ≡ ±b̄. Multiplication of the residue by a variable is exactly what is missing.
- ε-scaling: (n, b) ↦ (n, tb) multiplies every label by t. The form has degree one in the ε-parts and degree two in the scalar parts; J does not respect this grading.

## 5. Status

Sections 1–3 are proved as written and were re-checked independently. Section 4 lists equivalences and failed attempts; no gadget for any of 1–8 is known. Impossibility is proved only for restricted gadget classes (`MultiplierSystemsAndImpossibility.md`). Over Q, without integrality of denominators, the same language defines inversion, so any general impossibility proof must use integrality.
