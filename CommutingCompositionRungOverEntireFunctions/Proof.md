# Proofs

## 0. Setting

O = O(C), base language L = {0, 1, +, ·, z}. For a polynomial P with algebraic coefficients (named) let C_P be the unary operator f ↦ f∘P. We ask whether (O, L ∪ {C_P}) has decidable existential theory. Diophantine sets of plain (O, L) used below (earlier package OperatorLadderOverEntireFunctions, Lemma 1.1 and Prop. 2.1): constants K; f ≠ 0; f(c) = r; f^{(j)}(c) = r for fixed j and constant c, r.

Since P∘f is a polynomial expression in f, the centraliser

 M_P = {f ∈ O : C_P f = P(f)} = {f entire : f∘P = P∘f}

is Diophantine (quantifier-free) in (O, L ∪ {C_P}).

## 1. Entire functions commuting with a polynomial are polynomials

**Lemma 1.1.** Let P be a polynomial of degree d ≥ 2 and f entire with f∘P = P∘f. Then f is a polynomial.

This is classical (Baker showed that a polynomial of degree ≥ 2 cannot be permutable with a transcendental entire function; see I. N. Baker, *Permutable entire functions*, Math. Z. 79 (1962), and the survey literature on permutable functions). We include a proof.

*Proof.* Assume f nonconstant and let M(r) = max_{|z| ≤ r} |f|, L(r) = log M(r). Write P(z) = a z^d + … .

Upper side: for r large, M(P∘f, r) ≤ 2|a| M(r)^d (when M(r) ≥ 1 and large), so log M(P∘f, r) ≤ d L(r) + C₁.

Lower side: there are c > 0 and r₀ such that P(D_r) ⊇ D_{c r^d} for r ≥ r₀, where D_r = {|z| ≤ r}. Indeed with c = |a|/2, for |w| ≤ c r^d and |z| = r we have |P(z)| ≥ |a| r^d − O(r^{d−1}) > |w|, so P − w has as many zeros in |z| < r as P, namely d (Rouché). Hence M(f∘P, r) ≥ M(c r^d).

So L(c r^d) ≤ d L(r) + C₁ for r ≥ r₀. Put s = log r, ℓ(s) = L(e^s) (nondecreasing) and γ = log c: ℓ(ds + γ) ≤ d ℓ(s) + C₁. Fix s₀ ≥ log r₀ large enough that s_{k+1} := d s_k + γ increases to ∞ with s_k ≥ d^k s₀/2. Induction gives ℓ(s_k) ≤ d^k (ℓ(s₀) + C₁/(d − 1)) ≤ A s_k. For s ∈ [s_k, s_{k+1}], ℓ(s) ≤ ℓ(s_{k+1}) ≤ A s_{k+1} = A(d s_k + γ) ≤ A' s. Thus M(r) ≤ r^{A'} for large r and f is a polynomial by Cauchy's estimates. ∎

## 2. Polynomials commuting with P

**Theorem 2.1 (Julia 1922, Ritt 1923).** Let P, Q be polynomials of degree ≥ 2 with P∘Q = Q∘P. Then either some iterates coincide, Q^{∘r} = P^{∘s} with r, s ≥ 1, or P and Q are simultaneously affinely conjugate to power maps z^m, z^n, or to Chebyshev polynomials ±T_m, ±T_n.

(J. F. Ritt, *Permutable rational functions*, Trans. Amer. Math. Soc. 25 (1923) 399–448; G. Julia, *Mémoire sur la permutabilité des fractions rationnelles*, Ann. Sci. ÉNS 39 (1922) 131–215.) We use it as stated there. For the Chebyshev case we use the classical consequence that the polynomials of degree ≥ 1 commuting with T_d (d ≥ 2) are ±T_n (with the sign constrained by d), also due to Ritt.

## 3. The parabolic case: P = z² + z

**Theorem 3.1.** Let P(z) = z² + z. Then

 M_P ∩ {f : f(0) = 0} = {0} ∪ {P^{∘k} : k ≥ 0}  (P^{∘0} = z),

and P^{∘k}(z) = z + k z² + O(z³). Consequently

 N = {n ∈ K : ∃f, a, q (C_P f = f² + f ∧ a ∈ K ∧ f = a z + n z² + z³ q)}

and (O, L ∪ {C_P}) has undecidable existential theory.

*Proof.* Let f ∈ M_P with f(0) = 0. If f is constant, f = 0. Otherwise f is a polynomial by Lemma 1.1.

deg f = 1: f = αz + β with α(z² + z) + β = (αz + β)² + αz + β. Comparing z²: α = α², so α = 1; comparing z: 1 = 2β + 1, so β = 0. Thus f = z = P^{∘0}.

deg f = m ≥ 2: P is not affinely conjugate to a power map or to ±T₂: the affine conjugacy classes of quadratic polynomials are represented by z² + c, the class of P is c = 1/4 (substitute z = u − 1/2), the power map is c = 0 and the Chebyshev class is c = −2. By Theorem 2.1, f^{∘r} = P^{∘s} for some r, s ≥ 1, so m^r = 2^s and m = 2^j, j ≥ 1.

Böttcher coordinate at ∞: there is a conformal map φ(z) = z + O(1) on a neighbourhood U of ∞ with φ(P(z)) = φ(z)². Let ψ = φ∘f∘φ^{−1} near ∞ (defined since f(z) → ∞). From f∘P = P∘f and φ^{−1}(w²) = P(φ^{−1}(w)) we get ψ(w²) = ψ(w)². Write ψ(w) = w^m χ(w) with χ holomorphic near ∞ and χ(∞) = b ≠ 0 (b is the leading coefficient of f). Then χ(w²) = χ(w)², so b = b², b = 1. Let δ = log χ near ∞ (δ(∞) = 0); δ(w²) = 2δ(w). If δ ≠ 0, let c_{j₀} w^{−j₀} be its first nonzero term in the expansion in 1/w; the left side then starts with w^{−2j₀} and the right side with w^{−j₀}, a contradiction. So ψ(w) = w^m = w^{2^j} = φ∘P^{∘j}∘φ^{−1}(w), hence f = P^{∘j} near ∞ and everywhere.

Second coefficient: if F(z) = z + k z² + O(z³), then P(F) = F + F² = z + (k + 1) z² + O(z³); induction gives P^{∘k}(z) = z + k z² + O(z³).

The set N: for n ∈ N take f = P^{∘n}, a = 1 (a = 1 also for n = 0). Conversely, f satisfies C_P f = P(f) and f(0) = 0, so f = 0 (then n = 0) or f = P^{∘k}, and then n = k. The condition f = a z + n z² + z³ q with constants a, n is Diophantine (it says f(0) = 0, f'(0) = a, f''(0)/2 = n). DPRM finishes. ∎

**Corollary 3.2.** The same holds for every P = A^{−1}∘(z² + z)∘A with A(z) = αz + β affine, α, β named algebraic, α ≠ 0 — that is, for every quadratic polynomial with algebraic coefficients having a fixed point of multiplier 1. (For g = A∘f∘A^{−1}: f commutes with P iff g commutes with z² + z; read the second Taylor coefficient of g at 0, i.e. of f at A^{−1}(0), rescaled by α.) Every quadratic polynomial with a fixed point of multiplier 1 is affinely conjugate to z² + z, since in the normal form z² + c this forces c = 1/4.

## 4. Chebyshev polynomials

**Theorem 4.1.** For d ≥ 2 and T_d the Chebyshev polynomial (T_d(cos θ) = cos dθ), (O, L ∪ {C_{T_d}}) is undecidable. Explicitly, with S = {f'(1) : f ∈ M_{T_d}, f(1) = 1},

 S = {n² : n ∈ N}, and Z = {x ∈ K : x² ∈ S}.

*Proof.* Let f ∈ M_{T_d}, f(1) = 1. If f is constant it is a fixed point of T_d equal to 1, and f'(1) = 0. Otherwise f is a polynomial (Lemma 1.1). If deg f = 1, f = ±z (the affine symmetries commuting with T_d), and f(1) = 1 gives f = z = T₁. If deg f ≥ 2, f = ±T_n by Ritt's theorem; since T_n(1) = 1 and −T_n(1) = −1, f = T_n. Conversely all T_n commute with T_d (T_n∘T_d = T_{nd} = T_d∘T_n). Finally T_n'(1) = n² (differentiate cos nθ = T_n(cos θ) twice at θ = 0, or use T_n'(cos θ) = n sin nθ / sin θ). So S = {n² : n ≥ 0}. For x ∈ K, x² = n² with n ∈ N iff x ∈ Z. Z Diophantine gives undecidability by DPRM. ∎

## 5. General polynomials

**Theorem 5.1.** Let P have algebraic coefficients, degree d ≥ 2, and a fixed point z₀ whose multiplier P'(z₀) is a root of unity. Then (O, L ∪ {C_P}) is undecidable.

*Proof.* The exceptional cases are covered by Theorems 4.1 and the earlier package (power maps; f(z^d), Theorem 3.4 there, including affine conjugates). So assume P non-exceptional. Let q be the order of the multiplier; then P^{∘q}(z₀ + ζ) = z₀ + ζ + a ζ^{t+1} + O(ζ^{t+2}) with a ≠ 0, t ≥ 1 (P^{∘q} is not the identity). Consider

 M₀ = {f ∈ M_P : f(z₀) = z₀, f'(z₀) = 1}, β(f) = (coefficient of ζ^{t+1} in f(z₀ + ζ) − z₀) / a, when f − z ∈ ζ^{t+1}O.

(i) M₀ is a monoid under composition, every nonidentity element f has f(z₀ + ζ) = z₀ + ζ + b ζ^{t+1} + …: indeed f is a polynomial of degree ≥ 1 commuting with P; if f ≠ z, then by Theorem 2.1 (degree ≥ 2; degree-1 elements of M₀ commuting with a non-exceptional P are of finite order and tangent to the identity, hence equal to z), f^{∘r} = P^{∘s} for some r, s ≥ 1, and comparing the germs at z₀ (both tangent to the identity; P^{∘s} tangent to the identity forces q | s) gives that f − z has order exactly t + 1 at z₀ and r·b = (s/q)·a. So β(f) = s/(qr) ∈ Q_{>0}, and β is additive under composition (first nonlinear coefficients add for germs tangent to the identity with the same order).
(ii) β(P^{∘qk}) = k, so N ⊆ β(M₀).
(iii) β(M₀) ⊆ (1/e)N for some integer e ≥ 1: by the structure of the polynomial centraliser of a non-exceptional P (Ritt; the commuting polynomials are σ∘R^{∘k}, R of minimal degree ≥ 2, σ in a finite group of affine symmetries), every f ∈ M_P of degree ≥ 2 has degree deg(R)^k, and comparing degrees in f^{∘r} = P^{∘s} gives s/r = k/k_P with P = σ₀∘R^{∘k_P}; hence β(f) = k/(q k_P).

Then G = {x − y : x, y ∈ β(M₀)} is a subgroup of Q with Z ⊆ G ⊆ (1/e)Z, so G = (1/e')Z for some e' | e, and Z = {e'x : x ∈ G}. The set β(M₀) is Diophantine (the order-t+1 coefficient at the algebraic point z₀ is Diophantine), so Z is Diophantine for the fixed integer e', and the structure is undecidable. ∎

The proof of (iii) relies on the stated structure theorem for centralisers; for P = z² + z (Theorem 3.1) we gave a self-contained replacement via Böttcher coordinates, which shows e' = 1.

**Remark 5.2 (where the general case stops).** For P without a fixed point of root-of-unity multiplier, the centraliser M_P is still Diophantine, but its local invariants at fixed points are multipliers ρ^k, i.e. a finitely generated multiplicative group, and higher Taylor coefficients of P^{∘k} at a linearisable fixed point are rational functions of ρ^k. The field C with a predicate for a finitely generated multiplicative group is decidable by van den Dries and Günaydın in many cases, so this data alone cannot give N. One can still interpret (N, +): with a non-preperiodic constant x₀, the constants P^{∘k}(x₀) are Diophantine (values of elements of M_P), and P^{∘(k+m)}(x₀) = f(g(x₀)) for f = P^{∘k}, g = P^{∘m}, which is a value relation. Whether multiplication is available is open.

**Remark 5.3 (the earlier dead end).** The equation f∘P = f^d used for power maps has only constant solutions for non-monomial P (earlier package, Remark 3.5). The centraliser equation f∘P = P∘f is the right replacement: it is satisfied by all iterates for every P, and rigid by Lemma 1.1 and Theorem 2.1.
