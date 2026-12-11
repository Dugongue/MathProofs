# Heisenberg frames and the wall at three

Status: informal, not independently audited.

## Question

In the plane over an infinite field K, faithful point–line realisability is linear at point degree ≤ 2 and equivalent to Th_∃⁰(K) at degree 3 (DesarguesForcingAndTheConcurrenceWallAtThree). Is there a *group* whose frame geometry reproduces this exactly, with the same field and the same wall?

## Answer

Yes: the Heisenberg group H₃(K). Frame schemes are those of FrameSchemesAndTheExistentialTheoryOfAGroup: darts on sides, declared balanced triangles, and dart degree = number of declared triangles through the dart.

| | Statement | Status |
|---|---|---|
| Thm 1.1 | For every infinite field K: conj-Th_∃⁰(H₃(K)) ≡ Th_∃⁰(K), by polynomial-time reductions that do not depend on K. Hence frame schemes over H₃(K) with dart degree ≤ 3 are equivalent to Th_∃⁰(K). | proved |
| Thm 2.1 | For infinite K with char K ≠ 2, frame schemes over H₃(K) with dart degree ≤ 2 are decidable in polynomial time, uniformly in K. | proved |
| Cor 2.2 | **Wall at three:** degree ≤ 1 trivial, degree 2 in P, degree 3 ≡ Th_∃⁰(K). Over ℚ degree 3 is Σ⁰₁-complete (Bhargava–Burungale). Over ℝ it is ∃ℝ-complete. | proved |

**How it works.**
- *Degree 3.* The commutator [x, y] = ω(x̄, ȳ) is the symplectic form. Inside the centraliser of g it reads off a field coordinate t with x̄ = tḡ. Then [x, y] for x ∈ C(g) and y ∈ C(h) multiplies coordinates, products add them, and C(g) ∩ C(h) = Z(H) tests equality. This is Mal'cev's interpretation, written existentially.
- *Degree 2.* The complex is a pseudo-surface, so π₁ is a free product of surface groups and a free group. A surface group maps into H₃(K) along a single quadratic form Σ(α_kδ_k − β_kγ_k) = 0 of rank 4g, or along an affine space in the non-orientable case. These varieties are irreducible and have dense K-points. So a conjunction of inequations is satisfiable iff each one is, and each test is linear algebra on polynomials of degree ≤ 2.

## Relation to the Desargues Δ = 3 theorem

Same field, same wall, same shape of statement:

| degree | point–line schemes in P²(K) | frame schemes over H₃(K) |
|---|---|---|
| ≤ 2 | linear | polynomial (char ≠ 2) |
| 3 | ≡ Th_∃⁰(K) | ≡ Th_∃⁰(K) |

In the plane the wall arises because Desargues forcing needs three lines at a point. In the frame geometry, degree 3 is where the 2-complex stops being a surface. A single quadratic relation is replaced by several commutator relations sharing variables, and these encode multiplication.

## Prior art

- Mal'cev: interpretation of rings in nilpotent groups.
- Undecidability of systems of equations in the integral Heisenberg group by interpreting ℤ is classical (Romankov; recorded by Duchin–Liang–Shapiro, *Equations in nilpotent groups*). We did not open those papers.
- Garreta–Miasnikov–Ovchinnikov (arXiv 1612.01242, 1805.02573): Diophantine problems in nilpotent groups and bilinear maps reduce to rings of integers.
- Our contribution is the frame-scheme form, the field-uniform equivalence with Th_∃⁰(K), and the degree-2 algorithm that locates the wall at 3.

## Open

1. Characteristic 2 at degree 2.
2. H₃(ℤ) at degree 2 (parity conditions from non-orientable factors).
3. Higher nilpotency class: is the wall still 3?

## Credits

A. I. Mal'cev; V. A. Roman'kov; M. Duchin, H. Liang, M. Shapiro; A. Garreta, A. Miasnikov, D. Ovchinnikov; T. A. Dowling; M. Bhargava and A. Burungale; G. Desargues.
