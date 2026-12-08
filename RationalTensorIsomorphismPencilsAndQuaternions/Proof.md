# Tensor isomorphism over Q: pencils, cubes and quaternions. Proofs

Written proof, not independently audited.

## 0. Conventions

Tensors have integer (equivalently rational) entries. Isomorphism over Q is the action of GL_a(Q) × GL_b(Q) × GL_c(Q) in the bilinear-map model (any array convention gives the same orbits). The input size s counts bits, and the field Q is fixed. A **witness** is a triple of rational matrices. Its height is the bit length of the largest numerator or denominator.

## 1. Format 2 × 2 × 2 over Q

**Theorem 1.1.** The orbits of GL_2(Q)³ on 2 × 2 × 2 rational tensors are:

- finitely many degenerate orbits (Q_1 ≡ 0, or proportional mode-1 slices), classified by ranks;
- one orbit for the dual numbers (D = 0, non-proportional slices);
- one orbit for Q × Q (D a nonzero square);
- one orbit for each quadratic field Q(√d) (D ∈ d·Q^{×2}, d squarefree, d ≠ 0, 1).

Hence 2 × 2 × 2 TI over Q is in P, and isomorphic pairs have witnesses of polynomial height.

*Proof.* The construction of Lemma 1.1 of the package CompactCertificatesForIntegralCubeIsomorphism works over Q. It identifies t_A with multiplication K × K → K through explicit rational maps Φ_i of polynomial height, where K = Q[T].

Over Q no lattice condition remains: if ψ : K → K' is an algebra isomorphism, then (Φ'^{-1}_1ψΦ_1, Φ'^{-1}_2ψΦ_2, Φ'^{-1}_3ψΦ_3) is a witness. Two-dimensional commutative algebras are classified by D modulo squares together with the type, and ψ(√D) = c√D' with c = (D/D')^{1/2} ∈ Q has polynomial height.

The degenerate cases reduce to ranks of 2 × 2 matrices, as in Lemma 1.3 of the same package with Smith form replaced by rank. ∎

Over Z the same format is at least as hard as principal-ideal testing in real quadratic orders, and needs exponentially long plain witnesses. Over Q it is trivial.

## 2. Formats with a side of length 2 (pencils, pairs of bilinear forms)

A tensor of format 2 × m × n (with the 2 on any mode) is a pencil P(x, y) = xA + yB of m × n matrices. Isomorphism means: there is g ∈ GL_2(Q) such that the substituted pencil P∘g is strictly equivalent to P', that is, U(P∘g)V = P' with U ∈ GL_m(Q) and V ∈ GL_n(Q). If the 2 sits on the mode of the output, g acts through an inverse transpose, which ranges over all of GL_2. This covers "pairs of bilinear forms" (A, B) under independent changes of the two arguments and of the pair.

**Kronecker invariants.** Strict equivalence of pencils over any field F is decided by:

- the column and row minimal indices;
- the homogeneous invariant factors d_1 | d_2 | … | d_r of the regular part, binary forms over F, each defined up to a scalar.

This is Kronecker's theorem in homogeneous form (Gantmacher, *Theory of Matrices* II, Ch. XII). Substitution by g ∈ GL_2(F) preserves the minimal indices (Ja'Ja' 1979) and replaces each d_i by d_i∘g. Hence:

  P ≅ P' ⇔ equal minimal indices, and ∃ g ∈ GL_2(Q) with d_i∘g ∈ Q^× d'_i for all i.   (2.1)

**Theorem 2.1.** TI over Q in every format with a side of length 2 is in P. Isomorphic pairs have witnesses of polynomial height.

*Proof.* **Invariants.**

1. The minimal indices are computed from ranks of the block Toeplitz matrices of the pencil.
2. The invariant factors are computed by dehomogenising at a rational point that is not a root of the determinantal divisor of the regular part. One computes the Smith form over Q[s] in polynomial time (Kannan 1985) and re-homogenises; the infinite elementary divisors give powers of the coordinate form.

**Projective equivalence of the invariant factors.** Let R := rad(d_r) and colour every irreducible factor p of R by its exponent vector (v_p(d_1), …, v_p(d_r)). Then g satisfies (2.1) iff g maps the irreducible factors of R onto those of R' (rad(d'_r)), preserving colours, as projective transformations of the roots in P¹(Q̄).

- **R has at most 2 distinct roots.** The roots are one or two rational points, or the two roots of an irreducible quadratic q. PGL_2(Q) is sharply 3-transitive on P¹(Q), so rational points can be moved freely, including swapping two of them, subject to colours. Two irreducible quadratics are projectively equivalent over Q iff their discriminants agree modulo squares. All of this is decided directly.
- **R has an irreducible factor p of degree e ≥ 3.** Fix a root α of p and F := Q(α). If g is valid, β := g(α) is a root of a factor p' of R' of the same colour and degree, and β ∈ F because g is rational. Moreover g is unique given β: if g_1(α) = g_2(α), then g_1^{-1}g_2 ∈ PGL_2(Q) fixes α and hence all its e ≥ 3 conjugates, so it is the identity.
  The algorithm:
  1. Factor each candidate p' over F (polynomial time: Lenstra 1983, Landau 1985) and list its roots in F. There are at most deg R' candidates.
  2. For each candidate β, solve the linear system aα + b = β(cα + d) over Q.
  3. Test the resulting g on all d_i.
- **All irreducible factors have degree ≤ 2 and R has ≥ 3 distinct roots.** Pick three distinct roots α_1, α_2, α_3, generating a field of degree ≤ 4. For each ordered triple of distinct roots of R' (at most (deg R')³), compute the unique Möbius map sending α_i ↦ β_i. This takes place in a compositum of degree ≤ 16. Keep the maps that are rational and colour-preserving, and test them on all d_i.

Every step uses arithmetic in fields of degree ≤ deg R or in fields of degree ≤ 16, so the procedure is polynomial. The valid g found has polynomial height, because it solves a linear system with polynomial-height coefficients.

**Witness.** Given g, put P'' := P∘g. The pairs (U, W) with UA'' = A'W and UB'' = B'W form a Q-subspace 𝒱, computable with a basis of polynomial height; then V := W^{-1}. Since an invertible pair exists, det U·det W is a nonzero polynomial of degree ≤ m + n on 𝒱. So some combination of the basis with coefficients in {0, …, m + n} is invertible. That combination has polynomial height. ∎

## 3. A fixed format where TI over Q is as hard as rational points on conics

**Lemma 3.1 (isotopy implies isomorphism, explicitly).** Let A and A' be unital associative algebras of dimension n over a field. If (a, b, c) is an isotopy, c(xy) = a(x)b(y), then u := a(1) and v := b(1) are invertible, and

  f(x) := u^{-1}c(x)v^{-1}

is an algebra isomorphism A → A'. It is computable from (a, b, c) in polynomial time.

*Proof.* c(y) = c(1·y) = u·b(y). Since c is bijective, left multiplication by u is bijective, so u is invertible; similarly c(x) = a(x)v shows that v is invertible. Then

  c(xy) = a(x)b(y) = c(x)v^{-1}·u^{-1}c(y),

so f(xy) = u^{-1}c(x)v^{-1}u^{-1}c(y)v^{-1} = f(x)f(y). Finally f(1) = u^{-1}(uv)v^{-1} = 1. ∎

(This is a special case of Albert's theorem on isotopes of associative algebras.)

For a, b ∈ Q^×, let H(a, b) be the 4 × 4 × 4 structure tensor of the quaternion algebra (a, b)_Q in the basis 1, i, j, ij.

**Theorem 3.2.**
1. (Deterministic.) Deciding whether a conic over Q has a rational point reduces by a Karp reduction to TI over Q in the fixed format 4 × 4 × 4.
2. (Randomized.) Quadratic residuosity modulo composites reduces to TI over Q in format 4 × 4 × 4.
3. (Search, randomized, under GRH.) Factoring squarefree integers reduces to finding TI witnesses over Q in format 4 × 4 × 4.
4. On the image family {H(a, b)} the decision problem is in NP ∩ coNP.

*Proof.*
1. Diagonalise the conic to ax² + by² = z² (polynomial time over Q). It has a rational point iff (a, b)_Q ≅ M_2(Q) ≅ (1, 1)_Q (classical; Voight, arXiv 1004.0994, Lemma 4.5). By Lemma 3.1, isotopy of the structure tensors, which is exactly their TI relation, is equivalent to algebra isomorphism. Map the conic to the pair (H(a, b), H(1, 1)).
2. Recognising M_2(Q) among quaternion algebras is probabilistic polynomial-time equivalent to quadratic residuosity (Voight, Theorem 8.2). Compose with 1.
3. From a TI witness, Lemma 3.1 gives an explicit isomorphism (a, b)_Q → M_2(Q), hence a zero divisor. Computing such an explicit isomorphism is at least as hard as factoring squarefree integers under a randomized reduction assuming GRH (Rónyai 1987, as reported by Voight and by Ivanyos–Qiao–Subrahmanyam).
4. A certificate is the factorisation of 2ab, checkable since primality is in P. From it, the Hilbert symbols (a, b)_p are computed in deterministic polynomial time (Voight, Theorem 6.1), and so is the isomorphism class of a quaternion algebra over Q. ∎

So TI over Q is in P on every format with a side of length 2, but already in the fixed format 4 × 4 × 4 it is as hard as conic solvability, and, under randomized reductions, as hard as quadratic residuosity. No polynomial-time algorithm is known for either problem without factoring.

## 4. Witness heights over Q

- Formats with a side of length 2, including 2 × 2 × 2: polynomial (Theorems 1.1, 2.1).
- The quaternion family: polynomial. If ax² + by² = z² is solvable with a, b squarefree, Legendre–Holzer gives a solution with |x| ≤ √|b|, |y| ≤ √|a| and |z| ≤ √|ab|. From it one writes down an isomorphism (a, b)_Q ≅ M_2(Q), and hence a TI witness, of polynomial height.
- General formats: OPEN. A polynomial witness-height law in all formats would put TI over Q in NP. TI over Q is GI-hard in growing formats (Grochow–Qiao). We do not use, and did not re-check, any decidability statement for TI over Q in general formats. We know no family over Q with superpolynomial least witnesses. Over Z such families exist already in format 2 × 2 × 2.

## 5. The quadric dichotomy

The proposed dichotomy reads: equivalence of rational quadratic forms is in NP ∩ coNP for indefinite forms and NP-hard for definite forms. It is **false unless NP = coNP**.

Equivalence of rational quadratic forms of either signature is decided by dimension, discriminant modulo squares, signature and Hasse invariants (Hasse–Minkowski). All of these are computable in deterministic polynomial time from the factorisation of the coefficients after a polynomial-time diagonalisation, and the factorisation is a certificate for both answers. So the problem is in NP ∩ coNP for every signature, and NP-hardness of any subfamily would give NP = coNP.

What is true instead is factoring-type hardness of the conic/quaternion kind, which Theorem 3.2 transfers into tensor isomorphism in a fixed format.

## 6. Open

1. The smallest format in which TI over Q is not in P (assuming that QR is not in P). Every format with a side of length 2 is in P, and 4 × 4 × 4 is QR-hard. Formats 3 × 3 × 3, 3 × 3 × 4 and 3 × 4 × 4 are open. The 3 × 3 × 3 case involves genus-one curves (Bhargava's parametrisation over Q).
2. A polynomial witness-height law over Q in all formats.
3. Is TI over Q in a fixed format in NP ∩ coNP, or reducible to factoring?
