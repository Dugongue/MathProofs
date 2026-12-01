# Determinant and transporter recovery from one matched slice

Let `k = F_q`. For a cubic tensor `T`, write `M_T(w)` for the `n × n` matrix obtained by contracting the third mode with the column vector `w ∈ k^n`. Fix the action convention

```text
M_S(w) = A M_T(Cᵀw) Bᵀ.
```

A supplied pair of projective lines `[x]`, `[y]` is matched by a transporter if `Cᵀy = λx` for some `λ ∈ k×`. A tensor is rationally rigid here if its `GL_n(k)^3` stabilizer consists of the triples `(aI,bI,cI)` with `abc = 1`. This document gives two ways to recover a transporter and two ways to read its determinant product from one supplied match. The inputs are the dense tensors, representatives `x,y`, and the field. The proofs use ordinary field arithmetic throughout.

## Common normalization and determinant adjustment

Suppose that both anchor matrices `P = M_T(x)` and `Q = M_S(y)` are invertible, and the two slice maps are injective. Put `N_T(w) = P⁻¹M_T(w)`, `N_S(w) = Q⁻¹M_S(w)`, and write `L_T,L_S` for the two image spaces. These spaces contain `I`. Writing `H = Bᵀ`, every matched transporter satisfies

```text
N_S(w) = λ⁻¹ H⁻¹ N_T(Cᵀw) H.
```

Conversely, if an invertible `H` conjugates `L_S` to `L_T`, the equality `H N_S(w) H⁻¹ = N_T(Fw)` uniquely defines an invertible linear map `F`. It sends `y` to `x` because both normalized slices at the anchors equal `I`. Then

```text
Bᵀ = H,      Cᵀ = F,      A = Q H⁻¹ P⁻¹
```

is an ordinary transporter, with this choice of scale on the anchors. Recover `F` by solving for each basis vector, and verify the transporter on all `n` basis slices.

If all transporters under consideration differ by a central stabilizer, a transporter with determinants `d_A,d_B,d_C` can be made determinant-one exactly when

```text
d_A d_B d_C = 1,      d_A ∈ (k×)^n,      d_B ∈ (k×)^n.
```

Multiplication by a central stabilizer changes the tuple by `(a^n,b^n,c^n)` with `abc = 1`. For sufficiency, choose `a,b` with `a^n = d_A⁻¹`, `b^n = d_B⁻¹`, and use `c = (ab)⁻¹`. Membership in `(k×)^n` is tested by exponentiation to `(q−1)/gcd(n,q−1)`. When `gcd(n,q−1) = 1`, a transporter of product one always admits this correction. For rationally rigid `T`, if one ordinary transporter matches the supplied lines then every ordinary transporter matches them. Consequently the marked algorithms below decide the unrestricted determinant-one question for every target when the supplied lines match whenever an ordinary transporter exists.

## 1. Two exact transporter algorithms

For an anchored space `L ⊆ Mat_n(k)`, let `β(U,V) = tr(UV)`. Suppose its restriction to `L` is nondegenerate. For a basis `(U_i)` of `L` and inverse Gram matrix `(g^{ij})`, define

```text
C_L(X) = Σᵢⱼ g^{ij} U_i X U_j,
P_L(X) = Σᵢⱼ g^{ij} tr(U_i X) U_j,
D_L    = C_L(I).
```

The inverse pairing tensor `Σ g^{ij} U_i ⊗ U_j` is independent of basis. These operations and `D_L` are equivariant with respect to conjugation, since conjugation preserves the trace form and matrix multiplication. The prior campaign already used `D_L` to build a cyclic endomorphism of the coefficient space. The following tests use the ambient matrix algebra directly.

### Projection onto a regular centralizer

Suppose `D = D_{L_T}` has squarefree characteristic polynomial of degree `n`. Then `ker ad_D = k[D]`, where `ad_D(X) = DX−XD`. Indeed after scalar extension to a splitting field, `D` has `n` distinct eigenvalues, the diagonal entries form the kernel of `ad_D`, and its image consists of the off-diagonal matrices. Thus

```text
Mat_n(k) = k[D] ⊕ im ad_D.
```

The dimensions and vanishing intersection descend to `k`, and `I,D,…,D^{n−1}` form a basis of `k[D]`. The projection `π_D` along this direct sum is equivariant under conjugation because both summands are. Assume `π_D|L_T` is an isomorphism. In `L_T`, label the unique preimages of `I,D,…,D^{n−1}` in that order. Test whether the target Gram is nondegenerate, whether its Casimir has the same characteristic polynomial, and whether the corresponding target projection is an isomorphism. A failed test precludes a marked transporter. Otherwise label `L_S` in the same manner. Any conjugator must take equally labelled slices to one another, giving a homogeneous linear system in the `n²` entries of `H`.

Assume also that the joint centralizer algebra of `L_T` is scalar. This is a linear rank test. It follows automatically for rationally rigid `T` over `q > 2`. Any unit in the centralizer produces a tensor stabilizer by the normalization argument, so its units are scalar. A finite-dimensional algebra with scalar units has zero radical, since `1 + rad(E)` consists of units. Artin–Wedderburn then expresses the algebra as a product of full matrix algebras over finite extensions of `k`. A factor larger than `k` has nonscalar units, and over `q > 2` a product with multiple factors has nonconstant scalar tuples of units. Thus only one factor `k` is possible. Over `q = 2`, the signed decision is ordinary TI and the transporter test still applies under the stated linear rank check.

If the system has an invertible solution `H₀` and the joint centralizer is scalar, its solution space is `kH₀`, by multiplication by `H₀⁻¹`. Test whether the solution space has dimension one and its nonzero basis matrix is invertible. Any invertible solution proves conjugacy because the labels are full bases. The normalization reconstructs `A,C` from `H` at the chosen anchor scale. The test and recovery take deterministic polynomial time over the input field without computing eigenvectors.

### Scalar commutant of intrinsic contractions

Apply the October matrix-code projection and Casimir recognizer to the spaces obtained from the matched tensor. Begin with `I` and close its span under `C_L`, `P_L`, and matrix multiplication to obtain a unital subalgebra `E_L`. One can find a basis using at most `n²` successful span extensions. Store each retained vector as an evaluation of a straight-line expression in the two canonical operators and multiplication. Maintain a basis by Gaussian elimination. A full pass through the two operators on basis elements and products of pairs of basis elements either extends the basis or certifies closure. This gives a polynomial bound even if the full pass restarts after each extension.

Suppose the commutant of `E_{L_T}` is scalar. This is itself a linear rank test. Evaluate the same straight-line expressions in `L_S` and solve for `H` taking each target evaluation to its corresponding source evaluation by conjugation. If a marked transporter exists, conjugation equivariance gives a solution, and the scalar commutant makes the whole solution space one-dimensional by the preceding argument. Check the dimension and invertibility of a nonzero solution. Finally check `H L_S H⁻¹ = L_T` by linear algebra and recover the tensor transporter as above. This last check ensures soundness even if the paired evaluations alone admit a conjugacy of the smaller generated algebras. It suffices to use the first two matrices `C_L(I)` and `C_L(C_L(I))` when their joint commutant is already scalar.

Any conjugation stabilizing `L_T` preserves its projection labels in the first algorithm and fixes all intrinsic contractions in the second. The corresponding scalar commutant therefore forces it to be scalar in either case. By normalization, all ordinary transporters matching the supplied lines differ by central stabilizers. The determinant adjustment thus decides the marked signed problem under either algorithm's source checks, even without full rational rigidity. With rational rigidity and the guaranteed line match on ordinary twins it decides the unrestricted signed problem against every target. All tests and recovery steps use polynomially many operations in `n` and `log q` in a standard explicit finite-field model.

## 2. Two determinant-product algorithms

On the promise that an ordinary transporter matches the supplied lines whenever an ordinary transporter exists, take one ordinary TI decision query and return no on rejection. Each formula determines the product of every matched transporter. With `gcd(n,q−1) = 1`, the product decides the marked signed problem as soon as the existence of an ordinary transporter with that match is known. With rational rigidity the same answer decides unrestricted signed equivalence. The formulas do not require a witness from the oracle.

### Trace Gram ratio in characteristic two

Take the Gram matrices `G_T,G_S` of the normalized slice bases coming from the input coordinates. Under a matched transporter one has

```text
G_S = λ⁻² C G_T Cᵀ,
det(Q)/det(P) = λ^n d_A d_B.
```

If `G_T` is nonsingular, so is `G_S`, and

```text
(det(Q)/det(P))² · det(G_S)/det(G_T) = (d_A d_B d_C)².
```

In characteristic two the square map is injective on `k×`. For the signed decision test that the left side equals `1`. If the product itself is desired, apply the inverse Frobenius. In odd characteristic this formula gives the square, so a left side of `1` by itself permits both product signs. The next construction recovers the unsquared product.

For fixed even `q`, odd `n`, and a prechosen source anchor `x ≠ 0`, invertibility and nonsingularity hold on a positive fraction of uniform cubic tensors, bounded below independent of `n`. Reduce by a deterministic change of coefficient basis to `x = e₁`. Its slice `P` is a uniform random matrix, invertible with probability `∏_{j=1}^n (1−q⁻ʲ)`. Given `P`, the other normalized slices remain independent uniform matrices. Since `tr(I) = 1`, replace them by their projections into the trace-zero subspace. This changes the basis Gram by a determinant-one row and column operation and makes it a direct sum of `[1]` and a trace-zero Gram. The trace-zero space has dimension `N = n²−1` and is a nondegenerate alternating space for `β`: `tr(X²) = tr(X)²` in characteristic two, and the orthogonal complement of `kI` is nondegenerate. The projected matrices are independent uniform points of that space. For `m = n−1`, expose them in order. Whenever the first `j−1` are linearly independent, their pairings with the `j`th have the uniform law in `k^{j−1}`, by nondegeneracy. The probability of a dependence anywhere is at most `Σ_{j=1}^m q^{j−1−N}`. Coupling each pairing vector to an independent uniform one until the first dependence, the Gram law differs from a uniform alternating `m × m` matrix by at most this sum in total variation.

For `m = 2s`, a uniform alternating matrix is nondegenerate with probability `∏_{i=1}^s (1−q^{−(2i−1)})`. For completeness, the first row gives a nonzero functional on the remaining coordinates with probability `1−q^{−(2s−1)}`. Given any such row, a deterministic change of basis within the remaining coordinates gives a hyperbolic pair using the first two coordinates. The restriction to the remaining `2s−2` coordinates is still uniform alternating after orthogonalizing them, conditional on the first two rows. This gives the product by induction. The infinite products in both factors converge to positive numbers and the dependence error tends to zero. Each of the finitely many smaller odd dimensions also has a positive probability, by choosing a symplectic frame. This yields the claimed uniform lower bound for source Gram usability. It gives no probability guarantee for finding a compatible anchor on a target.

### An alternating volume reads the unsquared product

Let `n = 2r+1`. Choose the intrinsic matrix `D = D_L` above, and an intrinsic linear form `ℓ(X) = tr(D^j X)` for a fixed `j ≥ 0`. Set

```text
h(U,V) = tr(D(UV−VU)).
```

The form `h` is alternating in any characteristic. Define the top form on `L` by

```text
Ω(U₁,…,Uₙ) = Σᵢ (−1)^{i−1} ℓ(U_i) Pf((h(U_a,U_b))_{a,b ≠ i}).
```

Here `Pf` is the signed matching polynomial of an alternating matrix, using the same coordinate order in every summand. Equivalently this is `ℓ` wedged with the divided exterior power of `h`. The signed matching formula defines a multilinear alternating form over the integers without dividing by a factorial. One proof is to use the exterior-power identity in characteristic zero, and note that all the coefficients in both multilinearity and alternating identities are integral, so those identities specialize to any field. The `0 × 0` Pfaffian equals `1`. Pfaffians can be evaluated in polynomial time by finding a nonzero entry, splitting a hyperbolic pair by congruence, and recursing with its pivot. If no nonzero entry exists in positive dimension, the Pfaffian is zero.

The construction is conjugation invariant, by the transformation rule for `D` and cyclicity of trace. Denote its values on the two normalized input slice bases by `ω_T,ω_S`. Under any matched transporter the slice-coordinate change in the normalization formula is `λ⁻¹ Cᵀ`, hence

```text
ω_S = λ⁻ⁿ d_C ω_T,
(det(Q)/det(P)) · ω_S/ω_T = d_A d_B d_C        if ω_T ≠ 0.
```

This test recovers the product with its sign in odd characteristic. If `gcd(n,q−1) > 1`, it supplies the product test only, and the transporter methods give the separate determinant cosets. Since `h(I,−)=0`, a concrete sufficient condition for `ω_T ≠ 0` is `rank h = n−1` and `ℓ(I) ≠ 0`: use a basis beginning with `I` and a symplectic basis for the quotient by `kI`. The condition can be checked directly. If several fixed exponents are tried, always use the same source-selected exponent on the target.

For example, over `F₃`, take the first slice to be `I₅` and the other four slices as follows, with spaces separating matrix rows.

```text
12120 00222 12121 22210 22200
01111 11000 11021 20022 21101
12101 12221 11222 00221 00011
10111 22202 02022 11201 12211
```

The trace Gram determinant is `2`. For `D = C_L(I)` the six entries above the diagonal of the alternating block on the last four slices, in row order, are `2,2,1,2,2,0`. Their Pfaffian is `1`, so with `ℓ = tr` the top form has value `2`. Multiplying this tensor in the first mode by `diag(−1,1,1,1,1)` gives an ordinary twin with the same matched anchor and determinant product `−1`. The squared formula returns `1`, while the alternating form returns `−1`.

## Scope and comparison

The earlier R12 natural-line method constructs the same trace Casimir as an intermediate and uses a squarefree coefficient endomorphism, followed by eigenvalue-frame recovery and concomitant rescaling. The October matrix-code work already used projection and Casimir closure to recover a conjugator under a generation test. The ambient regular-Casimir projection test instead labels all normalized slices by polynomials in one intrinsic matrix. The Gram and alternating-form ratios extract the determinant product directly. The density estimate concerns the usability of the nonsingular source Gram with a fixed anchor. Finding a matching target line from an ordinary TI decision oracle remains open for an unmarked random cube.
