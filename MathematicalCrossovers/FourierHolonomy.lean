import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Tactic.LinearCombination

namespace FourierHolonomy

open scoped BigOperators

/-- The Laurent polynomial representing the squared multiplier on a mixed Fourier mode. -/
theorem square_multiplier {K : Type*} [CommRing K] (z w : K) (h : z * w = 1) :
    (z + w - 2)^2 = z^2 + w^2 - 4 * z - 4 * w + 6 := by
  linear_combination 2 * (h : z * w = 1)

/-- For cyclic order greater than two, the mixed multipliers have total squared weight 6p. -/
theorem cyclic_multiplier_sum {K : Type*} [Field K] {p : ℕ} {z : K}
    (hz : IsPrimitiveRoot z p) (hp : 2 < p) :
    ∑ i ∈ Finset.range p, (z^i + (z⁻¹)^i - 2)^2 = 6 * (p : K) := by
  have hpow {u : K} (hu : u^p = 1) (hne : u ≠ 1) :
      ∑ i ∈ Finset.range p, u^i = 0 := by
    have h := geom_sum_mul u p
    rw [hu, sub_self] at h
    exact (mul_eq_zero.mp h).resolve_right (sub_ne_zero.mpr hne)
  have h1 := hz.ne_one (by omega)
  have h2 := hz.pow_ne_one_of_pos_of_lt (by decide : 2 ≠ 0) hp
  have hz1 := hpow hz.pow_eq_one h1
  have hi1 := hpow (u := z⁻¹) (by rw [inv_pow, hz.pow_eq_one, inv_one])
    (by simpa using h1)
  have hz2 := hpow (u := z^2) (by rw [← pow_mul, Nat.mul_comm, pow_mul, hz.pow_eq_one, one_pow]) h2
  have hi2 := hpow (u := (z⁻¹)^2)
    (by rw [inv_pow, inv_pow, ← pow_mul, Nat.mul_comm, pow_mul, hz.pow_eq_one, one_pow, inv_one])
    (by rw [inv_pow]; simpa using h2)
  have hn : z ≠ 0 := hz.ne_zero (by omega)
  calc
    _ = ∑ i ∈ Finset.range p, ((z^2)^i + ((z⁻¹)^2)^i - 4 * z^i - 4 * (z⁻¹)^i + 6) := by
      apply Finset.sum_congr rfl
      intro i _
      rw [square_multiplier _ _ (by rw [← mul_pow, mul_inv_cancel₀ hn, one_pow])]
      simp only [← pow_mul, Nat.mul_comm i 2]
    _ = _ := by
      simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum,
        hz1, hi1, hz2, hi2, zero_add, mul_zero, sub_zero, Finset.sum_const, Finset.card_range,
        nsmul_eq_mul]
      exact mul_comm _ _

/-- In any field the nontrivial character weights are nonzero, including characteristic two. -/
theorem multiplier_ne_zero {K : Type*} [Field K] {z : K} (h0 : z ≠ 0) (h1 : z ≠ 1) :
    z + z⁻¹ - 2 ≠ 0 := by
  intro h
  have ht : (z - 1)^2 = 0 := by
    linear_combination z * h - (mul_inv_cancel₀ h0 : z * z⁻¹ = 1)
  exact (pow_ne_zero _ (sub_ne_zero.mpr h1)) ht

end FourierHolonomy

#print axioms FourierHolonomy.cyclic_multiplier_sum
#print axioms FourierHolonomy.multiplier_ne_zero

/-!
# Tight holonomy frames for deformed Fourier products

Let p be prime. Let X and Y be nonzero vector spaces over the field with p elements, of sizes M and N, and put D = MN. Use perfect bilinear pairings to identify each space with its dual. Write χ(t) = exp(2πit/p), and form the complex Hadamard matrix

```
H(Q)[(i,a),(j,b)] = χ(<i,j> + <a,b>) Q[a,j]
```

with i,j in X and a,b in Y. The phase array Q is normalized by Q[a,0] = Q[0,j] = 1. If u = (l,k) ∈ Y × X is nonzero, define h[u,C] for each coset C of the line spanned by u as the product over z = (a,j) in C of

```
Q[a,j+k] Q[a+l,j] / (Q[a,j] Q[a+l,j+k]).
```

The two-phase factors here are unit complex numbers. This convention uses the Berezin operator whose kernel on row-column coordinates (r,c),(r',c') is H[r,c'] H[r',c] / (D H[r,c] H[r',c']). Taking the inverse convention conjugates all holonomies and gives the same conclusions.

**Theorem.** The characteristic polynomial of the Berezin operator is

```
(λ−1)^D ∏_{u≠0} ∏_{C mod <u>} (λ^p − h[u,C]).
```

For real logarithmic inputs x on Y × X, let Lx be the vector of the corresponding signed coset sums, so h(exp(2πix)) = exp(2πiLx). Let P be orthogonal projection onto the real arrays having every row sum and every column sum zero. With the unweighted Euclidean norms and all the indicated labels counted,

```
L* L = c_p D P,       c_p = 6 for odd p, and c_2 = 8.
```

In particular:

1. A labelled holonomy fiber is a translate of a fixed finite p-group on the normalized parameter torus. It is elementary abelian; its order is p^r, with r given below. Every *unlabelled* Berezin spectral fiber is finite too.
2. On any local branch where the labels and continuous phase logarithms are fixed, the Euclidean log distance between the two holonomy vectors equals √(c_p D) times the Euclidean distance between the doubly centered logarithms of the arrays.
3. The maximum dephased defect is (D−1)(D/p−1), and the normalized parameters attaining it are exactly the finite p-group in (1). In particular there is no nonconstant continuous path of normalized parameters with maximal defect.
4. There is an explicit monomial basis for the maximum-defect group. Write a monomial as a^α j^β in linear coordinates over the field of p elements, with each exponent less than p. Keep the mixed monomials for which

```
min(|α|, p−1) + min(|β|, p−1) ≤ p.
```

Then r is the number of kept monomials, and the arrays Q[a,j] = χ(f(a,j)) for f in their span give the entire group. For p = 2, r = (M−1)(N−1). For p = 3, if dim X = d and dim Y = e, then r = d(N−1) + e(M−1) − de. In particular the deformed Fourier square on a 9-element vector space has exactly 3²⁸ normalized maximum-defect parameters.

## Proof

Fourier-transform the function on row-column coordinates in i and b only. For fixed modes k and l, test a function χ(<i',k> + <l,b'>) g(a',j'). Orthogonality in i' and b' forces j' = j+k and a' = a+l. The residual factor χ(<i,k> + <l,b>) restores the same mode, and on g the operator translates by u = (l,k), with the ratio in the definition of h. When u = 0 it is the identity. Otherwise translation has one cyclic block of size p per coset C, with characteristic polynomial λ^p−h[u,C]. This proves the first formula. The multiset of holonomies can therefore be recovered from the spectrum by dividing out the fixed factor and reading the roots in the variable λ^p.

Let T_v be translation by v. For fixed u, extend the coset function L_u x back to every point of Y × X, repeating its value p times. Its operator is

```
Σ_{t∈F_p} T_{tu} (T_(0,k) + T_(l,0) − I − T_u).
```

On a product character (α,β) ∈ Y* × X*, the operator vanishes unless α(l)+β(k)=0. If that equation holds and s = α(l) = −β(k), the multiplier is p(χ(s)+χ(−s)−2). Counting each coset once divides the squared norm by p. The sum of these squared norms over u is diagonal in the orthonormal Fourier basis. An axis character, with α or β zero, contributes nothing. For a mixed character and each s, there are D/p² pairs (l,k) with the required values. Allowing u = 0 here adds zero. For odd p,

```
Σ_s (χ(s)+χ(−s)−2)^2 = 6p
```

by expanding into the constant term and the characters of frequencies ±1, ±2. For p = 2 the two terms give 0+16. Hence the mixed squared multiplier is c_p D. The mixed projection is exactly the stated row- and column-centered projection.

For a complex Hadamard matrix the undephased defect is the multiplicity of the eigenvalue 1 of its Berezin operator. Dephasing subtracts 2D−1. Each of the (D−1)D/p cyclic blocks contributes one copy of 1 exactly when its holonomy is 1. Hence the maximum occurs exactly at the holonomy kernel and has the stated value. For an unlabelled spectrum there are only finitely many assignments of its recovered holonomy multiset to the labels. Each assignment is either unattainable or has a coset of the kernel as its fiber. The distance formula follows by applying the frame identity to the difference of the lifted logarithms.

### The kernel on a product of two prime-order lines

First suppose X=Y=F_p. For p=2 there is a single normalized coordinate Q[1,1]. Its only mixed-direction condition is Q[1,1]²=1. For odd p let Λ be the lattice of p×p integer arrays with row and column sums zero. Its character torus is the normalized phase torus. For a nonzero slope m, let R_m be generated by differences of indicators of lines a−mj=r. Write S_m for the subgroup generated by the holonomy characters on those lines. The mixed-direction holonomy characters are precisely the second differences of indicators at all nonzero steps. The step-one differences generate them, by factoring each cyclic difference 1−T^s through 1−T. In R_m/S_m all adjacent differences agree and sum to zero. The first moment of coefficients modulo p maps the common adjacent difference to a generator of F_p, so [R_m:S_m]=p.

Different slopes give orthogonal sublattices because any two such lines meet in one point. In the basis of differences with the intercept-zero line, R_m has Gram matrix p(I+J), where J is the all-ones matrix of size p−1. Its determinant is p^p. The basis (e_a−e_0)⊗(e_j−e_0) for Λ has Gram matrix (I+J)⊗(I+J), of determinant p^{2(p−1)}. The direct sum of the R_m has full rank, so the Gram determinants give its index in Λ as p^{(p−1)(p−2)/2}. Multiplying by the p−1 indices [R_m:S_m] gives [Λ:⊕_m S_m]=p^{p(p−1)/2}. The kernel on the character torus has this size.

Every normalized phase Q[a,j]=χ(f(a,j)) with f a linear combination of mixed monomials of total degree ≤p belongs to the kernel. Applying the two coordinate differences lowers the polynomial degree by at least two, so its sum along a p-line vanishes in F_p. Indeed each t^k with 0≤k≤p−2 sums to zero over F_p. The p(p−1)/2 mixed monomials in question are reduced and independent as functions. Thus these phases fill the entire prime-order kernel.

### Lifting the kernel to the two vector spaces

Every affine product of a line in Y and a line in X inherits its mixed holonomy equations from the ambient array. Conversely every ambient mixed holonomy lies in such a product, and pure directions impose no conditions. Row or column factors cancel in every holonomy. Restrict first to products of lines through the origins. The prime-order result makes each entry of a normalized kernel array a p-th root of unity, so write it uniquely as χ(f). Next use all affine products. In scalar coordinates s,t on each product, remove the pure terms of f by taking its rectangle difference with (0,0). The prime-order result says exactly that the reduced restriction has zero coefficient on each mixed monomial s^i t^j with i+j>p.

Expand the reduced ambient polynomial at a pair of independent affine lines, a=A+sU and j=B+tV. For each monomial a^α j^β, its terms are indexed by componentwise γ≤α, δ≤β. The coefficient of A^{α−γ}U^γ B^{β−δ}V^δ is the original coefficient times the binomial factors, and it multiplies s^{|γ|}t^{|δ|}. Reduce each positive exponent of s or t to its representative in {1,…,p−1} modulo p−1. No other choice of α,β,γ,δ gives the same monomial in the basepoints and directions. Also every exponent of those variables is less than p. Thus the bad-coefficient functions vanish identically exactly when the ambient coefficient of each monomial admitting a bad pair vanishes. In this argument the bad-coefficient functions vanish automatically if either direction is zero, so it is equivalent to test all basepoints and directions.

As γ runs componentwise from 0 to α, |γ| takes every value from 0 through |α|. Its largest reduced value is therefore min(|α|,p−1), with the analogous assertion for δ. Every binomial factor in the expansion is nonzero modulo p. A bad mixed pair exists exactly when the two capped degrees sum to more than p. This proves the claimed monomial basis and exact kernel order. The p=2 formula counts all mixed monomials. For p=3, at least one block must be linear, giving the stated count by inclusion–exclusion.
The cycle decomposition specializes the weighted-translation argument of Banica and Codex, Section 10 of *On deformations of McNulty–Weigert and other matrices* (https://hexagonmath.org/2611.01260v1). The value at Q=1 also follows from the known generalized Fourier defect formula of Banica (https://arxiv.org/abs/1210.2556). The coefficient argument is the affine-restriction method of Guo, Kopparty and Sudan, applied here to the two independently varying line factors (https://arxiv.org/abs/1208.5413).
-/
