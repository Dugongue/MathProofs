# The permanent as a point count on a parabola

Status: **written proof, not independently audited.** Informal mathematics only; nothing here is formalised.

For a 0/1 matrix A, is there a Diophantine point count that equals perm(A)? Yes, with very little algebra on the data side:

 perm(A) = #{(x, y) ∈ Z² : 0 ≤ x < 2^{h_n}, x² − b_n y = P_n(A)},

where b_n and h_n depend only on n, and P_n is an explicit polynomial of degree 2 in the n² entries. More generally, every #P function on the Boolean cube has this form.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | Every #P function f on {0,1}^N equals N_{b,h}(P_N(A)), with N_{b,h}(a) = #{x ∈ [0, 2^h) : x² ≡ a mod b} and deg P_N ≤ 2, all data poly(N)-computable | PROVED |
| Thm 2 | Explicit version for perm on {0,1}^{n×n}: perfect matchings → subset sum with items affine in A → one quadratic congruence in a window | PROVED |
| Cor 3 | For A ∈ {−1, 0, 1}^{n×n}, perm(A) is a difference of two such counts | PROVED |
| Rem 4 | For entries in [0, M], the same with an integer-valued P of degree ≤ 2M | sketched |
| Prop 5 | No such identity with fixed (b, h) holds on all integer matrices (counts are bounded, perm is not) | PROVED |
| — | Can deg P be lowered to 1? | OPEN |

## Reading

On the cube, the VNP-complete permanent factors as a fixed counting functional (square roots of a residue in an initial window) composed with a quadratic map. All hardness sits in the counting functional. The algebraic lower bounds for perm (VP ≠ VNP, treated as proved in this project via Hexagon 2611.00954, ineffective; dc(perm) = Ω(m³)) concern perm as a formal polynomial. They do not transfer to the functional, since every #P function has the same factorisation. No separation is claimed.

## Known versus new

- KNOWN: #P-completeness of the 0/1 permanent (Valiant 1979); the NP-completeness of quadratic congruences in a window (Manders–Adleman 1978); parsimonious Cook–Levin.
- Not found in the literature: the degree-2 factorisation of Boolean #P functions and of the permanent through a quadratic-congruence count. It uses the window lemma of the companion package PointCountsOfTwoUnknownQuadraticsAndTodasTheorem.

## Weakest step

The uniform choice of one window for all A, which needs H(A) < K/8 and |s(A)| bounded uniformly. Both are checked explicitly. Remark 4 is only sketched.

## Open questions

1. Degree 1: perm(A) = N_{b,h}(λ(A)) with λ affine on the cube?
2. A natural-number version without a window, i.e. a count of x² + bz = P(A) over N² with P polynomial.
3. Is there an analogous identity for the determinant in which N_{b,h} is replaced by a functional computable in polynomial time?

## Credits

L. Valiant; K. Manders and L. Adleman; S. Cook and L. Levin; G. Tseitin. VP ≠ VNP as cited from Hexagon 2611.00954.

See [Proof.md](Proof.md).
