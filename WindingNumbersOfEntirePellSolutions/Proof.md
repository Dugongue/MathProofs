# Winding numbers of entire Pell solutions: proofs

**Status: written proof, not independently audited.**

## 0. Setting

This continues the folder `PellEquationsOverEntireFunctions` and uses its notation.

- O = O(C), and d ∈ C[z] is square-free of degree m ≥ 2, with roots r_i.
- X = {w² = d(z)}, with deck involution σ.
- G_d = {f ∈ O(X) : f·σ^*f = 1} is identified with the solutions of a² − d b² = 1 via f = a + wb.
- Theorem 1 there: G_d = {±1} × Γ × Z^{m−1}, where Γ = exp(wO) and c: G_d → H¹(X, Z) ≅ Z^{m−1} is the class (winding-number) map.
- Theorem 2 there: the sign vector s(f) = (a(r_i))_i satisfies a(r_i)a(r_{i+1}) = (−1)^{⟨c(f), ℓ_i⟩}.
- Lemma 3 there (jet freedom): for a finite σ-stable set Σ, any admissible unit jets on Σ, and any class c₀ compatible with the prescribed signs, some element of G_d has class c₀ and these jets.

For m = 1, G_d = ±Γ, so the identity component is trivially Diophantine. From now on m ≥ 2.

A subset of O^n is *Diophantine* if it is the projection of the set of entire solutions of a polynomial system with coefficients in C[z]. Coefficients in Z[z] are the case of interest, but the negative results below hold for C[z]. A *transcendental* element of G_d is one not in C(z)(w), i.e. a or b is not a polynomial.

The question is whether ±Γ = ker c is Diophantine, and more generally which relations on winding numbers are Diophantine.

## 1. The fibre-dimension-one barrier

Let S(z; a, b, y₁, …, y_r) be a polynomial system over C[z] that contains the equation a² − d b² = 1. Let V → A¹_z be its solution scheme. We say S has *fibre dimension ≤ 1* if the generic fibre V_η over K = C(z) has dimension ≤ 1. Put

  D_S := {a + wb : (a, b, y) is an entire solution of S} ⊂ G_d.

**Theorem 1.** Let S have fibre dimension ≤ 1, and let f ∈ D_S be transcendental. Then there are an integer N ≥ 1, a finite σ-stable set Σ ⊂ X and an order M such that

  f·u^N ∈ D_S  for every u ∈ G_d with u(r̂_i) = 1 for all i and u ≡ 1 to order M at every point of Σ.

In particular c(D_S) ⊇ c(f) + 2N·Z^{m−1}.

*Proof.*

1. *The surface component.* Let s = (a, b, y) be the solution with a + wb = f. It has transcendence degree exactly 1 over K: at least 1 because f is transcendental, at most 1 because of the fibre dimension. Its Zariski closure Z(s) is an irreducible surface dominating A¹. By the classification of entire solutions of transcendence degree one (`EntireSolutionsOfTranscendenceDegreeOne`, as completed in `PellEquationsOverEntireFunctions` §4), the normalised generic fibre Z′_η is one of the following over K:
   - hyperbolic: impossible for a transcendental entire solution;
   - a line A¹_K;
   - a split torus G_{m,K};
   - a twisted torus T_{d′} = {α² − d′β² = 1}, with d′ ∈ C[z] square-free.

2. *The map to the Pell torus.* The coordinates (a, b) give a K-morphism φ: Z′_η → T_d. Over L = K(√d, √d′) both tori split, so φ is t·χ for a unit t of the coordinate ring and a character χ. Units of K[t] are constants, so a morphism from A¹_K is constant.

   For a split torus or a twisted torus with K(√d′) ≠ K(√d), Galois equivariance forces χ to be trivial, because the character modules are non-isomorphic Galois lattices (Z with trivial action against Z(−1)). Then φ is constant, a ∈ K and b ∈ K. Since a and b are entire they are polynomials, so f is not transcendental, a contradiction.

   Hence K(√d′) = K(√d). Since d′ and d are square-free polynomials, d′ = λd with λ ∈ C^*; rescaling β, take d′ = d. Then φ(g) = t·g^N with N ∈ Z ∖ {0} and t ∈ T_d(K). Galois descent gives t ∈ T_d(K) because φ and g ↦ g^N are defined over K. Replacing g by g^{−1} we may take N ≥ 1.

3. *Entire sections of Z′.* As in Theorem 5 of `PellEquationsOverEntireFunctions`, entire sections of Z over the complement U of the bad set B correspond to meromorphic g on X with g·σ^*g = 1 and divisor supported on π^{−1}(B). Let Σ := π^{−1}(B) together with the branch points. The section is entire exactly when finitely many jet conditions at Σ hold, namely holomorphy of every coordinate F_i(g, z). Let M exceed the jet order in those conditions and the orders of t at Σ.

   Write g₁ for the parameter of s, so f = t·g₁^N. For u as in the statement, put g := g₁u. Then g has the same divisor and the same M-jets at Σ as g₁. So every coordinate F_i(g, z) is holomorphic at B, and also σ-invariant on X. By (D1) of the earlier folder it is entire, and it solves S over U, hence everywhere. Its a + wb is t·g^N = f·u^N.

4. *Classes.* c(f·u^N) = c(f) + N·c(u). By Lemma 3 of the earlier folder, for every class c ∈ 2Z^{m−1} there is u ∈ G_d of class c with u ≡ 1 to order M on Σ. Indeed:
   - the required signs at the branch points are all +1, which is compatible with c because c ≡ 0 mod 2 (Theorem 2 there);
   - the jet data u ≡ 1 satisfy the symmetry j_{σp} = 1/σ^*j_p.

   Hence c(D_S) ⊇ c(f) + 2N·Z^{m−1}. ∎

**Corollary 2.** For m ≥ 2:
- (a) ±Γ is not of the form D_S, nor equal to {±1} ∪ D_S, for any system S of fibre dimension ≤ 1. More generally, no D_S of fibre dimension ≤ 1 has transcendental elements whose classes lie in a finite set.
- (b) Let D ⊂ G_d × G_d be defined by a system of fibre dimension ≤ 1, and let (f, g) ∈ D with both coordinates transcendental. Then there are N, N′ ≥ 1 (up to sign) with

  (c(f) + N·c, c(g) + N′·c) ∈ c(D)  for all c ∈ 2Z^{m−1}.

  So the class relation contains a full lattice line. In particular no relation of the form c(g) = Q(c(f)), with Q a non-affine polynomial map, nor c(g) = c(f)·c(f′) (three coordinates, same argument), is cut out on transcendental pairs.

*Proof.* (a) is immediate from Theorem 1, because 2N·Z^{m−1} is infinite.

(b) The joint solution has transcendence degree 1, so (f, g) is the image of one torus parameter u. Repeat steps 2–4 of the proof of Theorem 1 with the two morphisms g ↦ t₁g^{N} and g ↦ t₂g^{N′}. A non-affine polynomial map cannot agree with an affine one on a lattice line. ∎

**Remark (scope).** Theorem 1 is a statement about the shape of a Diophantine definition, not about Diophantine sets themselves. Any definition of ±Γ, or of a multiplicative relation on winding numbers, must use auxiliary unknowns whose joint solution has transcendence degree ≥ 2 over C(z), on a surface fibre that is not a product of a Pell curve with finitely many points.

This is the Pell counterpart of the result of `ExponentialsAndTorusFibresOverEntireFunctions`, where the exponential set E = {(c, e^{cz})} needs witnesses of transcendence degree ≥ 2 that are not of torus type. It also explains why growth restrictions matter in the rings where Pell methods do work:
- J. Chompitaki, N. Garcia-Fritz, H. Pasten, T. Pheidas and X. Vidaux (arXiv:2004.00612) treat exponential polynomials;
- H. Pasten (arXiv:2406.12791) treats holomorphic functions of bounded order.

In those rings the factor e^{wk} of a Pell solution is constrained, while in O(C) it is free (Lemma 3 of the earlier folder). The freedom of u in Theorem 1 is exactly that factor.

## 2. A constant-exponent version gives undecidability

Take d = z² − 1. Put

  Γ_E := {(c, a, b) : c ∈ C, a + wb = e^{cw}} ⊂ O³,

so a = cosh(cw) and b = sinh(cw)/w. These are entire because they are even, resp. odd, in w.

**Proposition 3.** If Γ_E is Diophantine in O(C) with coefficients in Z[z], then Z is Diophantine in O(C), and H10 over O(C) with coefficients in Z[z] is undecidable.

*Proof.*

1. Constants are Diophantine: x ∈ C iff ∃y with y² = x³ + 1 (little Picard; see the proof of Proposition 10 in the earlier folder).
2. Divisibility in O(X) is Diophantine in O: (p₁ + wp₂) divides (q₁ + wq₂) iff there are r₁, r₂ ∈ O with q₁ + wq₂ = (p₁ + wp₂)(r₁ + wr₂), that is,

   q₁ = p₁r₁ + d·p₂r₂,  q₂ = p₁r₂ + p₂r₁.

   Here we use O(X) = O ⊕ wO, by (D1) and (D2) of the earlier folder.
3. **Claim.** For c ∈ C, (e^w − 1) divides (e^{cw} − 1) in O(X) iff c ∈ Z.
   - If c = n ≥ 0, then e^{nw} − 1 = (e^w − 1)(1 + e^w + ⋯ + e^{(n−1)w}). If c = −n, then e^{−nw} − 1 = −e^{−nw}(e^{nw} − 1).
   - Conversely, the point p = (z₀, 2πi) with z₀² = 1 − 4π² lies on X, and e^w − 1 vanishes there. So e^{cw} − 1 must vanish at p, giving e^{2πic} = 1, so c ∈ Z.
4. Hence

   Z = {c : c ∈ C, ∃a, b, a′, b′ with (c, a, b) ∈ Γ_E, (1, a′, b′) ∈ Γ_E, and (a′ − 1 + wb′) | (a − 1 + wb)}.

   This is Diophantine. Z is Diophantine inside the constant subring C ⊂ O, so every integer Diophantine equation is equivalent to one over O, and Matiyasevich's theorem applies. ∎

Unlike E, the set Γ_E lies inside the Pell group. Proposition 3 locates the problem: it suffices to cut the constants out of the identity component, i.e. to define {e^{cw} : c ∈ C} inside Γ with its parameter. Theorem 1 shows that this, too, needs witnesses of transcendence degree ≥ 2.

## 3. What remains

- Whether ±Γ (m ≥ 2) is Diophantine, by a definition of fibre dimension ≥ 2.
- Whether Γ_E, or the one-parameter subgroup {e^{cw}}, is Diophantine.
- Whether any non-semilinear relation on winding numbers is Diophantine. By Theorem 1 and Proposition 7 of the earlier folder, the relations reachable with fibre dimension ≤ 1 together with the N-th power maps are: sums of classes, classes mod N, and affine lattice lines through transcendental points.

## References

- `PellEquationsOverEntireFunctions` and `EntireSolutionsOfTranscendenceDegreeOne` (the classification for transcendence degree one; it cites the big Picard theorem for families, Imayoshi 1983 and Noguchi 1985).
- J. Denef, The Diophantine problem for polynomial rings and fields of rational functions, Trans. AMS 242 (1978).
- J. Chompitaki, N. Garcia-Fritz, H. Pasten, T. Pheidas, X. Vidaux, The Diophantine problem for rings of exponential polynomials, arXiv:2004.00612.
- H. Pasten, Hilbert's tenth problem for rings of holomorphic functions of bounded order, arXiv:2406.12791.
- T. Pheidas, X. Vidaux, Hilbert's tenth problem for complex meromorphic functions in several variables, arXiv:1711.09412.
- Y. Matiyasevich (1970).
