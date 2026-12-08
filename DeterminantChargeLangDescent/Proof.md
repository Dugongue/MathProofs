# Lang descent of the determinant charge of a tensor

Status: informal written proofs, for review. The arguments are standard Galois cohomology over finite fields. Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135) remains open.

## 0. Setting

F = F_q, F̄ an algebraic closure, φ the q-power Frobenius. A tensor A : V → Hom(X, Y) over F; GL^3 = GL(V) × GL(X) × GL(Y) acts, and δ : GL^3 → G_m^3 is the determinant triple. Let G ⊆ GL^3 be the stabiliser of A, taken with its reduced structure: a smooth affine algebraic group defined over F (F is perfect), with G(F) = Aut(A). Put

- S = δ(G) ⊆ G_m^3, the closed image, a diagonalisable group defined over F, S = {t : t^λ = 1 for λ ∈ Λ_A} for a sublattice Λ_A ⊆ Z^3;
- K = ker(δ|_G), with reduced structure;
- D_A(E) = δ(G(E)) for any finite extension E/F;
- the **charge group** C_A(E) = (E^*)^3 / D_A(E).

For B = g_0 A with g_0 ∈ GL^3(F), the class c(A, B) = δ(g_0) D_A(F) ∈ C_A(F) is the charge. A prescribed triple d is attained by a transporter A → B iff d ∈ c(A, B). In particular A ≅_SL B iff c(A, B) is trivial.

## 1. The decomposition

**Theorem 1.** There is an exact sequence of abelian groups

  1 → ker( H^1(F, π_0 K) → H^1(F, π_0 G) ) → C_A(F) → (F^*)^3 / S(F) → 1,

where the left term is identified with S(F)/D_A(F) and H^1(F, Π) for a finite group Π with Frobenius action is the set of φ-twisted conjugacy classes of Π.

*Proof.* D_A(F) ⊆ S(F) ⊆ (F^*)^3 gives 1 → S(F)/D_A(F) → C_A(F) → (F^*)^3/S(F) → 1. The sequence 1 → K(F̄) → G(F̄) → S(F̄) → 1 is exact as groups with continuous Galois action (the image of a homomorphism of algebraic groups on F̄-points is the F̄-points of the closed image). Galois cohomology gives the exact sequence of pointed sets G(F) → S(F) → H^1(F, K) → H^1(F, G), and two elements of S(F) have the same image in H^1(F, K) iff they differ by an element of δ(G(F)) (standard for the connecting map of a quotient). So S(F)/δ(G(F)) is in bijection with ker(H^1(F, K) → H^1(F, G)) as pointed sets, and the kernel inherits the group structure of the left side. By Lang's theorem H^1(F, H°) = 1 for a smooth connected group, so H^1(F, H) = H^1(F, π_0 H) for H = K, G (Serre, Galois Cohomology III.2.4). ∎

Call (F^*)^3/S(F) the **geometric part** and S(F)/D_A(F) the **arithmetic (Kummer) part** of the charge group.

**Example (rigid tensors).** If n_V = n_X = n_Y = n and G is the scalar torus {(a, b, c) : abc = 1} (generic tensors for n ≥ 3), then S = {t_1 t_2 t_3 = 1}, the geometric part is F^* via t ↦ t_1t_2t_3, K = {(a, b, c) : abc = 1, a^n = b^n = c^n = 1} ≅ μ_n^2 and H^1(F, K) = (F^*/F^{*n})^2, of order gcd(n, q − 1)^2. This recovers |C_A(F)| = (q − 1) gcd(n, q − 1)^2 and the "twins": pairs with trivial geometric and nontrivial Kummer charge.

## 2. Behaviour under extension of the field

**Theorem 2.** Let E/F be finite.
1. The restriction C_A(F) → C_A(E) is injective on the geometric part: its kernel lies in S(F)/D_A(F).
2. The union over all finite E of these kernels is exactly the arithmetic part S(F)/D_A(F).
3. If π_0 K is abelian with Frobenius of order r and exponent e, every arithmetic class dies over the extension of degree re.

*Proof.* 1. If t ∈ (F^*)^3 lies in D_A(E) ⊆ S(E), then t ∈ S(E) ∩ (F^*)^3 = S(F). 2. If t ∈ S(F), then t = δ(g) with g ∈ G(F̄), and g ∈ G(E) for some finite E. 3. Restriction from F to F_{q^k} on H^1(F, Π) sends the class of x to that of x·φ(x)···φ^{k−1}(x). For k = rm this is N_r(x)^m with N_r(x) fixed by φ, trivial when e | m. Compatibility of the connecting maps with restriction completes the argument. ∎

So the Kummer part is exactly the part of the charge that some finite extension forgets, and the geometric part is never forgotten.

## 3. What invariants see

Let O = GL^3 · A be the geometric orbit, an F-variety with O(F) ⊇ GL^3(F)·A.

**Proposition 3.** O/SL^3 ≅ G_m^3/S as F-varieties, via gA ↦ δ(g) mod S. Consequently every SL^3-invariant regular function on O (and every SL^3-invariant polynomial on tensor space) takes equal values on B, B′ ∈ GL^3(F)·A whose charges have the same geometric part. Conversely the geometric part of c(A, B) is the value at B of the F-morphism O → G_m^3/S, i.e. of the relative invariants f_λ(gA) = χ_λ(δ(g)) for λ ∈ Λ_A.

*Proof.* The map GL^3 → G_m^3/S, g ↦ δ(g)S, is constant on cosets of G·SL^3 and identifies GL^3/(G·SL^3) with G_m^3/S, because δ is surjective with kernel SL^3. For B = g_0 A, B′ = g_0′ A with δ(g_0′) ∈ δ(g_0)S(F), the images agree. ∎

So base-change-compatible and invariant-theoretic tools can at best compute the geometric part. The Kummer part is invisible to all of them. This generalises the earlier observation for generic tensors to every tensor.

## 4. Consequences for descent and twisting reductions

A **natural query** is a construction Q(A, B) with Q(A, gB) ≅ Q(A, B) for all g ∈ GL^3(F). A reduction whose queries are all natural cannot decide special-linear isomorphism on any GL-class that splits into several special-linear classes (its answers depend only on the GL-class of B).

**Proposition 4.** The following are natural, hence blind to the whole charge:
1. restriction of scalars of base changes, Res_{E/F}(B ⊗ E), which is isomorphic to B with the multiplication tensor of E attached functorially;
2. twisting B by a cocycle with values in Aut(B) ⊗ F̄ (the result is another GL(F)-form; for twists by cocycles of Stab_SL the cocycle must be produced from B, which is the search problem);
3. any construction functorial in B under GL^3(F), for instance rank and Kronecker data, covariant subspaces and their stabilisers.

Extension-field special-linear queries are not natural, but by Theorem 2 they lose exactly the Kummer part over a large enough extension. So a same-field reduction has to read Kummer classes from non-natural F-rational data of B, such as determinants of base maps computed from raw coordinates.

**Example.** The two-commutative-mode reduction (package TwoCommutativeModeTensorDeterminants) does this. Its residual multiplicative system compares det g_0, det h_0, κ_1 with norm characters, and the square-class obstruction displayed there is an arithmetic class in the sense of Theorem 1.

## 5. What this does and does not give

It gives a canonical split of the special-linear residue of any tensor:
- a geometric part, computable from the closed subgroup S = δ(G) and the relative invariants f_λ;
- a Kummer part, an explicit subgroup of H^1(F, π_0 ker δ).

The geometric part is visible to invariants, and the Kummer part dies over extensions. A full reduction TI_SL ≤ TI must compute both from TI answers. Neither is known to be computable for general tensors: computing S already requires the identity component of Aut(A), and the generic hard core has S = {t_1t_2t_3 = 1}, where even the geometric part (the product of the three determinants) has no known polynomial-time evaluation from TI answers.

## Weakest step

None of the steps is deep. The one place where care is needed is Theorem 1 for non-smooth stabiliser schemes in characteristic p. We work with the reduced stabiliser, which has the same F̄- and F-points, so the statements about points are unaffected.

## References

- S. Lang, Algebraic groups over finite fields, Amer. J. Math. 78 (1956).
- J.-P. Serre, Galois Cohomology, Springer, Chapter III §2.
- X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang, arXiv 2306.03135 (Open Question 1.9).
