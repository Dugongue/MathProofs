# Analytic rank of bilinear maps along finite-field extensions: oscillation in order 3

Extends: Toru Tanaka, "Oscillation of analytic rank along finite-field extensions and a linear separation from geometric rank", Hexagon 2612.03043. That paper builds, for every order d ≥ 4, tensors over F_q whose analytic rank over F_{q^m} has no limit as m → ∞ (refuting the limit theorem AR_{F_{q^m}} → GR, Theorem 4.3 of Chen and Ye, Discrete Analysis 2025:27). It leaves order 3 open and shows only 1 ≤ C_3 ≤ 2 for the best constant in AR_F ≤ C_3 · GR.

Main answer: **the limit theorem is false in order 3 as well.** An explicit 4 × 4 × 4 tensor over every F_q has AR → 3 along even m and AR → 4 along odd m (Theorem 3). The format and the value of GR are both the smallest possible: every 3-tensor with GR ≤ 2, or with some side of dimension ≤ 3, has convergent analytic rank (Theorems 6 and 7).

## Results table

| # | Statement | Status |
|---|---|---|
| 1 | Stratification: GR(T) = min over irreducible Y ⊆ A^a of (codim Y + generic rank of M on Y); the top components of Z are the kernel bundles K(Y) over the minimisers, and Frobenius maps K(Y) to K(Y^φ) | PROVED (known in substance: Kopparty–Moshkovitz–Zuiddam) |
| 2 | Dichotomy: AR_{F_{q^m}}(T) converges iff Z has a top-dimensional geometric component defined over F_q. If it does not, then liminf = GR and AR ≥ GR + 1 − O(1/m) along every prime m larger than the number of top components | PROVED (uses Lang–Weil) |
| 3 | **Order-3 oscillation.** T over F_q with K = F_{q²}: B((λ,γ),(u,v)) = (λv, λu + γ v^q), a 4 × 4 × 4 tensor. Exactly: #Z(F_{q^m}) = 3q^{4m} − 2q^{2m} for m odd and 2e⁵ + 3e⁴ − 6e³ + 2e² (e = q^m) for m even. So AR → 4 along odd m, AR → 3 along even m, and GR = 3. Chen–Ye Theorem 4.3 fails for d = 3 | PROVED |
| 4 | Family T_k (K = F_{q^k}, format 2k × 2k × 2k): #Z = 3q^{2km} − 2q^{km} when gcd(m,k) = 1; an explicit closed form when k divides m; GR(T_k) = 2k − ⌊k/2⌋. Hence AR → 2k along gcd(m,k) = 1 and AR → 2k − ⌊k/2⌋ along k ∣ m | PROVED |
| 5 | For every q, sup_T AR_{F_q}(T)/GR(T) over 3-tensors is ≥ 4/3. So C_3 ∈ [4/3, 2], up from [1, 2]. Already at q = 2, T_4 has AR_{F_2}/GR = 1.079 | PROVED |
| 6 | If GR(T) ≤ 2, then Z has a top component defined over F_q, so AR_{F_{q^m}}(T) → GR(T) | PROVED |
| 7 | If some side of T has dimension ≤ 3, then AR_{F_{q^m}}(T) → GR(T). This covers all 2 × b × c pencils. Theorem 3 shows 4 × 4 × 4 is the smallest format, and GR = 3 the smallest geometric rank, at which oscillation occurs | PROVED |
| 8 | Product lattice: if some top component (for any choice of two input slots) is a product U × W of linear subspaces, then one is defined over F_q, and AR_{F_{q^m}}(T) ≤ GR(T) for every m ≥ 1, not just in the limit. Corollary: monomial tensors converge | PROVED |
| 9 | Limits of positive results: in Theorem 3 the two top components lie over hyperplanes (linear strata), and the tensor is monomial except that one variable occurs twice. No Frobenius-equivariant symmetric "join" of top components into a top component can exist; the natural join and meet of the two components have dim J + dim M = 8 < 10 = dim C₁ + dim C₂ | PROVED |
| 10 | Exact AR over every F_{2^m} for all 11 orbit types of 2 × 2 × n tensors over F_2, with limits (the type A depends on the parity of m) | PROVED |
| 11 | Order d ≥ 4: B(x,y) ⊗ w₁ ⊗ … ⊗ w_{d−3} (w_j ∈ F^4) oscillates, with AR → 3 along even m and AR → 4 along odd m. Order 4: inputs 4, 4, 4 and output 16, against input dimension 225 in Tanaka's smallest example | PROVED |
| 12 | The exact value of C_3, and whether a rational nonlinear top component forces AR_{F_q} ≤ GR + o_q(1) | OPEN |

## 0. Definitions and conventions

F = F_q, F̄ an algebraic closure, φ the q-power Frobenius. A 3-tensor is a bilinear map B : F^a × F^b → F^c, written as B(x,y) = M(x)y, where M(x) is a c × b matrix whose entries are linear forms in x. For an extension E/F:

- Z(E) = {(x,y) ∈ E^a × E^b : B(x,y) = 0}, and #Z(E) = Σ_{x∈E^a} |E|^{b − rank M(x)}.
- AR_E(T) = (a + b) − log_{|E|} #Z(E).
- Z ⊆ A^{a+b} is the zero variety over F̄. D = dim Z and GR(T) = a + b − D (Kopparty–Moshkovitz–Zuiddam).

A *top component* is an irreducible component of Z_{F̄} of dimension D. It is *rational* if it is φ-stable, equivalently defined over F_q.

Slot symmetry. Let χ be a nontrivial additive character of E. Then |E|^{−(a+b)} #Z(E) = E_{x,y,z} χ(⟨B(x,y), z⟩), which is symmetric in the three slots. So AR_E does not depend on which two slots are taken as inputs. GR is slot-symmetric as well (Kopparty–Moshkovitz–Zuiddam).

The phrase "AR converges" means that AR_{F_{q^m}}(T) has a limit as m → ∞.

## 1. Stratification

**Theorem 1.** For an irreducible closed Y ⊆ A^a_{F̄}, let r(Y) be the generic (maximal) rank of M on Y, and let Y° = {x ∈ Y : rank M(x) = r(Y)}. Let K(Y) be the closure of {(x,y) : x ∈ Y°, M(x)y = 0}. Then:

- K(Y) ⊆ Z is irreducible of dimension dim Y + b − r(Y).
- GR(T) = min_Y (codim Y + r(Y)).
- The top components are exactly the K(Y) with Y a minimiser.
- The map Y ↦ K(Y) is injective on minimisers, and K(Y)^φ = K(Y^φ).

*Proof.* Over Y°, the set {M(x)y = 0} is a vector bundle of rank b − r(Y) over an irreducible base. So it is irreducible of dimension dim Y + b − r(Y), and so is its closure.

For each r, let X_r = {x : rank M(x) = r}. It is locally closed, hence open in its closure. Each irreducible component Y of the closure meets X_r in a dense open subset: otherwise Y would lie in the union of the other components. So r(Y) = r and Z ∩ (X_r × A^b) ⊆ ∪_Y K(Y). Hence Z is the finite union of the irreducible closed sets K(Y_{r,j}). Every component of Z is one of them, and D = max (dim Y + b − r(Y)) over these Y.

For an arbitrary irreducible Y, K(Y) ⊆ Z gives dim Y + b − r(Y) ≤ D. This proves the formula for GR. A minimiser Y gives an irreducible closed K(Y) of dimension D, which is therefore a component.

Y is recovered from K(Y) as the closure of its projection to A^a. Equivariance holds because M has coefficients in F_q. ∎

## 2. The convergence dichotomy

**Theorem 2.** Let C₁, …, C_t be the top components. φ permutes them.

(a) If some C_i is φ-stable, then AR_{F_{q^m}}(T) → GR(T).

(b) If none is φ-stable, then:
- AR_{F_{q^m}}(T) ≥ GR(T) + 1 − O(1/m) for every prime m > t;
- AR_{F_{q^m}}(T) → GR(T) along m ∈ t!·N.

So the sequence has no limit, its liminf is GR, and its limsup is ≥ GR + 1.

*Proof.* Two standard inputs are used:

- the Lang–Weil estimate: a geometrically irreducible variety V of dimension D defined over F_{q^m} has #V(F_{q^m}) = q^{mD} + O(q^{m(D−1/2)}), with constants depending only on the ambient dimension and the degree of V;
- the elementary bound #W(F_{q^m}) ≤ deg(W) q^{m dim W}.

The second bound gives #Z(F_{q^m}) ≤ C q^{mD}, so AR ≥ GR − O(1/m) for every m.

(a) The stable C_i is defined over F_q, so the first bound gives #Z(F_{q^m}) ≥ (1 − o(1)) q^{mD}.

(b) Let m be a prime with m > t. Every φ-orbit of top components has length ℓ with 2 ≤ ℓ ≤ t. Since ℓ does not divide m, no C_i is stable under φ^m. A point P ∈ C_i(F_{q^m}) satisfies φ^m(P) = P, so P ∈ C_i ∩ φ^m(C_i), and φ^m(C_i) = C_j with j ≠ i. Hence Z(F_{q^m}) lies in the union of the sets C_i ∩ C_j (i ≠ j) and the components of dimension < D. This is a fixed finite family, independent of m, of varieties of dimension ≤ D − 1. So #Z(F_{q^m}) ≤ C′ q^{m(D−1)}, which gives AR ≥ GR + 1 − O(1/m). For m ∈ t!·N every C_i is φ^m-stable, and (a) applies over F_{q^m}. ∎

So the question for order 3 is exactly whether a rational top component always exists. Theorem 3 shows it need not. The liminf statement is known: Tanaka, Remark 1.4, as the analogue of Kopparty–Moshkovitz–Zuiddam, Theorem 8.1.

## 3. An oscillating 4 × 4 × 4 tensor

Let K = F_{q²} and write v̄ = v^q for its nontrivial F-automorphism. Identify K ≅ F² by an F-basis. Define the F-bilinear map

  B : K² × K² → K², B((λ, γ), (u, v)) = (λ v, λ u + γ v̄).

It is F-bilinear because v ↦ v̄ is F-linear. As a tensor over F it has a = b = c = 4.

**Theorem 3.** Let e = q^m.

- If m is odd: #Z(F_{q^m}) = 3e⁴ − 2e², so AR = 4 − log_e(3 − 2e^{−2}).
- If m is even: #Z(F_{q^m}) = 2e⁵ + 3e⁴ − 6e³ + 2e², so AR = 3 − log_e(2 + 3/e − 6/e² + 2/e³).

Hence AR_{F_{q^m}} > 4 − log_{q^m} 3 for odd m, and AR_{F_{q^m}} < 3 − log_{q^m} 2 for even m. The limits are 4 and 3. Moreover GR(T) = 3, and Z_{F̄} has exactly two top components, which Frobenius swaps.

*Proof.* Let E = F_{q^m}. Base change replaces K by the E-algebra K ⊗_F E, multiplication by algebra multiplication, and v ↦ v̄ by τ = (bar) ⊗ id_E.

*m odd.* gcd(2, m) = 1, so K ⊗ E ≅ L = F_{q^{2m}} is a field, and τ is a bijection of L. Write Q = |L| = e². Points (λ, γ, u, v) ∈ L⁴ with λv = 0 and λu + γτ(v) = 0 split into two cases:

- If λ ≠ 0, then v = 0, then u = 0, and γ is free. This gives (Q − 1)Q points.
- If λ = 0, then γτ(v) = 0, so γ = 0 or v = 0, and u is free. This gives Q(2Q − 1) points.

Total: 3Q² − 2Q = 3e⁴ − 2e².

*m even.* K ⊆ E, and a ⊗ e′ ↦ (ae′, āe′) is an isomorphism K ⊗ E ≅ E × E under which τ becomes the coordinate swap. So T_E is the split model, with λ, γ, u, v ∈ E²:

  B = (λ₁v₁, λ₂v₂, λ₁u₁ + γ₁v₂, λ₂u₂ + γ₂v₁).   (∗)

Let S = {i : λ_i = 0}, and solve M(x)y = 0:

- For i ∉ S: v_i = 0, and u_i is determined.
- For i ∈ S: u_i is free.
- Each v_j with j ∈ S is free, except that v_j = 0 when the other index j′ lies in S and γ_{j′} ≠ 0.

So dim ker M(x) = 0 if S = ∅, = 2 if |S| = 1, and = 4 − #{i : γ_i ≠ 0} if S = {1,2}. Summing e^{dim ker} gives

  (e−1)²e² + 2(e−1)e²·e² + e²(1 + (e−1)/e)²e² = 2e⁵ + 3e⁴ − 6e³ + 2e².

*Geometric rank.* Over F̄, use the model (∗); its rank function is 4, 2, or #{i : γ_i ≠ 0} according as |S| = 0, 1, 2. Take Y irreducible, and let S be the zero set of λ at a generic point of Y.

- If S = ∅, then codim Y + r(Y) ≥ 0 + 4 = 4.
- If |S| = 1, then codim Y ≥ 1 and r(Y) = 2, so the value is ≥ 3, with equality iff Y = H_i := {λ_i = 0}.
- If S = {1,2}, let G₀ = {i : γ_i ≡ 0 on Y}. Then codim Y ≥ 2 + |G₀| and r(Y) = 2 − |G₀|, so the value is ≥ 4.

By Theorem 1, GR = 3, and the top components are exactly C_i = K(H_i). Explicitly:

  C₁ = {λ₁ = 0, v₂ = 0, λ₂u₂ + γ₂v₁ = 0},

and C₂ is obtained by swapping the indices. Each has dimension 5. The F_q-structure of the split model is λ ↦ (λ₂^q, λ₁^q), and similarly for the other variables, so φ swaps C₁ and C₂. No rational top component exists, in agreement with Theorem 2(b). ∎

**Corollary 3.1.** For every finite field F_q, Theorem 4.3 of Chen–Ye fails for 3-tensors (bilinear maps). Tanaka's Corollary 1.2 (no limit) therefore holds for every order d ≥ 3. The oscillation amplitude is exactly 1, the minimum Theorem 2(b) allows.

## 4. The family T_k

Let K = F_{q^k}, σ(v) = v^q, and

  T_k : B((λ, γ), (u, v)) = (λv, λu + γ σ(v)),  λ, γ, u, v ∈ K.

This is a 2k × 2k × 2k tensor over F_q, and T₂ is the tensor of Theorem 3.

**Theorem 4.** Let e = q^m.

(a) If gcd(m, k) = 1, then #Z(F_{q^m}) = 3e^{2k} − 2e^k, so AR = 2k − log_e(3 − 2e^{−k}).

(b) If k ∣ m, then #Z(F_{q^m}) = Σ_{S⊆Z/k} (e−1)^{k−|S|} e^{k+2|S|−2g(S)} (2e−1)^{g(S)}, where g(S) = #{i ∈ S : i+1 ∈ S}.

(c) GR(T_k) = 2k − ⌊k/2⌋.

So for k ≥ 2, AR → 2k along gcd(m,k) = 1 and AR → 2k − ⌊k/2⌋ along k ∣ m.

*Proof.* (a) As in Theorem 3, K ⊗ E is the field F_{q^{km}}, and σ ⊗ id is a bijection of it. The same two-case count gives 3Q² − 2Q with Q = e^k.

(b) The map a ⊗ e′ ↦ (σ^i(a)e′)_{i∈Z/k} is an isomorphism K ⊗ E ≅ E^k. Multiplication becomes coordinatewise, and σ ⊗ id becomes the shift w ↦ (w_{i+1})_i. In this split model the equations are

  λ_i v_i = 0 and λ_i u_i + γ_i v_{i+1} = 0 for all i.

Let S = {i : λ_i = 0}. For i ∉ S, v_i = 0 and u_i is determined. For i ∈ S, u_i is free and the equation reads γ_i v_{i+1} = 0. If i+1 ∉ S, this holds automatically. So

  dim ker M(x) = 2|S| − #{i : i, i+1 ∈ S, γ_i ≠ 0},  i.e.  rank M(x) = 2(k − |S|) + #{i : i, i+1 ∈ S, γ_i ≠ 0}.   (∗∗)

Summing e^{dim ker}: each of the g(S) relevant γ_i contributes 1 + (e − 1)/e, and each other γ_i contributes e. This gives (b).

(c) Take Y irreducible in the split model over F̄, with generic λ-zero set S. Let G(S) = {i : i, i+1 ∈ S}, and let G₀ ⊆ G(S) be the set of i with γ_i ≡ 0 on Y. Then:

- Y lies in the linear space {λ_S = 0, γ_{G₀} = 0}, so codim Y ≥ |S| + |G₀|;
- by (∗∗), r(Y) = 2(k − |S|) + |G(S)| − |G₀|.

So codim Y + r(Y) ≥ 2k − |S| + g(S), with equality for Y = {λ_S = 0}. Now compare the sets S:

- For S = Z/k, g(S) = k and the value is 2k.
- For S ≠ Z/k, |S| − g(S) is the number of maximal cyclic runs of S. It is at most ⌊k/2⌋, since each run is followed by a gap, and it reaches ⌊k/2⌋ at S = {1, 3, …, 2⌊k/2⌋ − 1}.

Theorem 1 then gives GR = 2k − ⌊k/2⌋. The limits follow from (a), and from (b), whose leading term is (number of S with ⌊k/2⌋ runs)·e^{2k+⌊k/2⌋}. ∎

## 5. The constant C_3

**Theorem 5.** For every q and every ε > 0 there is a 3-tensor T over F_q with AR_{F_q}(T) > (4/3 − ε)·GR(T). Hence the best constant satisfies 4/3 ≤ C_3 ≤ 2. The upper bound is Baily–Lampert, AR ≤ (d−1)GR. Tanaka's Corollary 1.3(i) at s = 2 gives only C_3 ≥ 1.

*Proof.* Take T_k with k even and apply Theorem 4(a) with m = 1:

  AR_{F_q}(T_k) = 2k − log_q(3 − 2q^{−k}) ≥ 2k − log_q 3,  and  GR(T_k) = 3k/2.

The ratio is ≥ 4/3 − 2log_q 3/(3k). ∎

Values at q = 2:

| k | ratio |
|---|---|
| 4 | (8 − log₂(3 − 1/8))/6 = 1.079 |
| 10 | 18.416/15 = 1.228 |

Relation to the main question:

- When a top component is a rational linear product, Theorem 8 gives AR_{F_q} ≤ GR for every q, including q = 2.
- The family T_k exceeds ratio 1 precisely because it has no rational top component; its rational strata cost 2k.
- Heuristic, not proved: in the obvious generalisations of Section 4 (several λ-variables per Frobenius layer, longer λ-chains), the absorption of the coupling seems to force the same ratio 4/3. Going beyond 4/3 probably needs a different mechanism (see the open questions).

## 6. Geometric rank at most 2

**Theorem 6.** If GR(T) ≤ 2, then some top component is defined over F_q, and AR_{F_{q^m}}(T) → GR(T).

*Proof.* Let R be the generic rank of M on A^a. Let Y be the x-projection of a top component, so codim Y + r(Y) = GR. If K(Y) is not rational, then Y^φ ≠ Y (Theorem 1). Go through the cases with GR ≤ 2:

1. **codim Y = 0.** Then Y = A^a, which is rational.
2. **r(Y) = 0.** Then Y ⊆ ker M := {x : M(x) = 0}, a linear subspace defined over F_q. Its value is codim(ker M) ≤ codim Y = GR, so it is a minimiser and K(ker M) is a rational top component.
3. **codim Y = 1 and r(Y) = 1, with GR = 2 < R.** This is the only remaining case. If instead GR = R, case 1 already gives a rational top component.

In case 3, Y is a hypersurface V(h), h irreducible, on which every 2 × 2 minor of M vanishes. Since R ≥ 3, some 2 × 2 minor μ is a nonzero quadratic form. μ vanishes on Y and on Y^φ ≠ Y, so the non-associate irreducibles h and h^φ both divide μ. Hence deg h = 1, and the φ-orbit of Y has exactly two members, since three would give degree 3 > 2. So Y and Y^φ are hyperplanes, and A^a = Y + Y^φ.

M(Y) is a linear space of matrices of rank ≤ 1. It has dimension ≥ 2: otherwise M(A^a) = M(Y) + M(Y)^φ would have generic rank ≤ 2. Such a space is either u ⊗ W (common image ⟨u⟩) or W ⊗ v (common row space), and the type is unique once the dimension is ≥ 2. φ preserves the type.

In the first case, every matrix in M(A^a) = M(Y) + M(Y)^φ has image in ⟨u, u^φ⟩, so R ≤ 2. This is a contradiction. The second case is symmetric. So case 3 cannot occur with Y^φ ≠ Y. ∎

## 7. Small sides

**Theorem 7.** If min(a, b, c) ≤ 3, then AR_{F_{q^m}}(T) → GR(T).

*Proof.* By slot symmetry, assume a ≤ 3. The stratum Y = {0} has value a, so GR ≤ a.

- If GR = a, then {0} × A^b is a rational top component.
- Otherwise GR ≤ 2, and Theorem 6 applies. ∎

**Corollary 7.1 (sharpness).** Oscillation in order 3 requires GR ≥ 3 and all three sides ≥ 4. The 4 × 4 × 4 tensor of Theorem 3 attains both bounds. This includes every 2 × b × c tensor (matrix pencils), with no need for Kronecker's classification.

## 8. Product components form a lattice

**Theorem 8.** Suppose that, for some choice of two input slots (say x, y), some top component of Z is a product U × W of linear subspaces. Then there is an F_q-rational linear subspace U* × W* ⊆ Z of dimension D. Hence #Z(F_{q^m}) ≥ q^{mD} and AR_{F_{q^m}}(T) ≤ GR(T) for every m ≥ 1, and AR converges to GR.

*Proof.* For a subspace W ⊆ F̄^b:

- let U_W = {x : B(x, w) = 0 for all w ∈ W};
- let ρ(W) be the dimension of the image of W ⊗ F̄^c under the flattening F̄^b ⊗ F̄^c → (F̄^a)*, (w, ζ) ↦ ⟨B(·, w), ζ⟩.

Then dim U_W = a − ρ(W). The image of (W₁ + W₂) ⊗ F̄^c is the sum of the two images, and the image of (W₁ ∩ W₂) ⊗ F̄^c lies in their intersection. So ρ is submodular, and f(W) = dim W + dim U_W = a + dim W − ρ(W) is supermodular.

Hence the maximisers of f are closed under + and ∩, and their sum W* is the largest maximiser. Since B is defined over F_q, f(W^φ) = f(W), so W*^φ = W*. A φ-stable subspace is spanned by rational vectors, and then U_{W*} is rational too.

A product top component U × W satisfies U × W ⊆ U_W × W ⊆ Z, so equality holds and max f = D. Therefore U_{W*} × W* is a rational linear subspace of Z of dimension D. It is a rational top component, and it has exactly q^{mD} points over F_{q^m}. If the product component lives in another slot pair, run the argument there and use slot symmetry of AR and GR. ∎

The argument is the standard one for maximal shrunk subspaces in non-commutative rank.

**Corollary 8.1 (monomial tensors).** Take T = Σ_{(i,j)∈Ω} x_{ij} y_i z_j, each x-variable occurring in one monomial. Its (y, z) zero locus is the union, over vertex covers of the bipartite graph Ω, of coordinate subspaces, so every component is a product. So AR_{F_{q^m}} ≤ GR = ν(Ω) for all m (the matching number, by König), and AR converges. This holds for any Frobenius action; for a Frobenius action by a graph automorphism preserving the two sides it recovers the fact that the minimum vertex covers form a lattice with an invariant top element.

The quantity a + b − max f equals the minimum number of x- and y-slices in a decomposition of T (slice rank restricted to two slots). So Theorem 8 says that convergence, and in fact AR ≤ GR at every m, holds whenever GR equals one of the three two-slot slice ranks.

## 9. What the counterexample rules out

**Proposition 9.** In Theorem 3:

(a) The top components lie over the hyperplanes H₁, H₂ of x-space. So "all minimising strata are linear" does not imply convergence; Theorem 8 needs products, not merely linear bases.

(b) T is "monomial up to one repetition". In the split model the entries of M are λ₁, λ₁, λ₂, λ₂, γ₁, γ₂, at six distinct positions. Giving the two occurrences of each λ_i separate names produces a monomial tensor, which converges by Corollary 8.1.

(c) Let ⊔ be any rule assigning to each pair of top components a top component, with C ⊔ C′ = C′ ⊔ C and (C ⊔ C′)^φ = C^φ ⊔ C′^φ. No such rule exists for this T: C₁ ⊔ C₂ would be φ-stable.

For the natural join J = closure of {(x₁ + x₂, y) : x_i ∈ H_i, y ∈ ker M(x₁) ∩ ker M(x₂)}:

- ker M(x₁) ⊆ {v₂ = 0}, and ker M(x₁) ∩ ker M(x₂) = 0 generically, so J = A⁴ × {0} has dimension 4.
- The meet is K(H₁ ∩ H₂), the kernel bundle over {λ = 0}, of dimension 2 + 2 = 4.

So dim J + dim(meet) = 8 < 10 = dim C₁ + dim C₂. The supermodular inequality that holds for products (Theorem 8) fails here, and must fail for any such ⊔.

*Proof.* (a) and (b) are read off (∗). For (c), φ swaps C₁ and C₂, so (C₁ ⊔ C₂)^φ = C₂ ⊔ C₁ = C₁ ⊔ C₂, contradicting Theorem 3. The kernels are computed from (∗). ∎

## 10. 2 × 2 × n tensors over F_2: exact analytic rank

The orbit types and their slice spaces R ⊆ M₂(F₂), with d = dim R, are those of Theorem 8 in the companion package ExactQueryComplexityII (file InvariantTensorProperties.md, item 8).

Use the n-slot as the x-slot. The kernel of x ↦ Σ x_t M_t has dimension n − d. So

  #Z(F_{2^m}) = e^{n−d} Σ_{X ∈ R⊗E} e^{2 − rank X},  and  AR = d + 2 − log_e(e² + N₁e + N₂),

where e = 2^m and N₁, N₂ count the rank-1 and rank-2 elements of R ⊗ F_{2^m}. AR does not depend on n.

**Theorem 10.**

| type | R (representative) | Σ = e² + N₁e + N₂ | AR over F_{2^m} | limit = GR |
|---|---|---|---|---|
| 0 | 0 | e² | 0 | 0 |
| R1 | ⟨E₁₁⟩ | 2e² − e | 1 − log_e(2 − 1/e) | 1 |
| B3 | ⟨I⟩ | e² + e − 1 | 3 − log_e(e² + e − 1) | 1 |
| B1, B2 | ⟨E₁₁, E₁₂⟩, ⟨E₁₁, E₂₁⟩ | e³ + e² − e | 3 − log_e(e² + e − 1) | 1 |
| G | ⟨E₁₁, E₂₂⟩ | (2e − 1)² | 4 − 2log_e(2e − 1) | 2 |
| W | ⟨E₁₁, E₁₂ + E₂₁⟩ | 3e² − 2e | 3 − log_e(3e − 2) | 2 |
| A | ⟨I, C⟩, C = [[0,1],[1,1]] | (2e−1)² for m even; 2e² − 1 for m odd | 4 − 2log_e(2e−1) for m even; 4 − log_e(2e² − 1) for m odd | 2 |
| H1 | {X₁₁ = 0} | 3e³ − 2e² | 3 − log_e(3e − 2) | 2 |
| H2 | {trace X = 0} | 2e³ − e | 2 − log_e(2 − e^{−2}) | 2 |
| F | M₂ | 2e⁴ − e² | 2 − log_e(2 − e^{−2}) | 2 |

*Proof.* In each case N₁ is counted directly, N₀ = 1 and N₂ = e^d − 1 − N₁. Writing a general element of R ⊗ E as a matrix:

- **R1.** Every nonzero element has rank 1, so N₁ = e − 1.
- **B3.** Every nonzero element is invertible, so N₁ = 0.
- **B1, B2.** Every nonzero element has rank 1, so N₁ = e² − 1.
- **G.** The elements are diag(a, b), of rank 1 iff exactly one of a, b is zero, so N₁ = 2(e − 1).
- **W.** [[a, b],[b, 0]] has determinant b², so it has rank 1 iff b = 0 ≠ a; N₁ = e − 1.
- **A.** aI + bC = [[a, b],[b, a+b]] has determinant a² + ab + b². This form has a nontrivial zero over F_{2^m} iff F₄ ⊆ F_{2^m}, i.e. iff m is even. So N₁ = 2(e − 1) for m even and N₁ = 0 for m odd.
- **H1.** [[0, b],[c, d]] has determinant bc. The number of nonzero (b, c, d) with bc = 0 is (2e − 1)e − 1.
- **H2.** [[a, b],[c, a]] has determinant a² + bc. Squaring is bijective in characteristic 2, so for each (b, c) there is exactly one a with a² = bc. Hence N₁ = e² − 1.
- **F.** N₁ = (e² − 1)(e + 1).

Substituting gives the table. Each limit is the GR of the type, as Theorem 7 predicts since one side is 2. ∎

Remarks:

- B3 and B1, W and H1, and H2 and F have identical AR at every m. A coincides with G at even m and with H2 and F at odd m.
- A is the only type whose AR depends on the parity of m. It still converges: x = 0 is a rational top component, and the two conjugate rank-1 lines tie with it.

## 11. Order d ≥ 4

**Theorem 11.** For d ≥ 4, let T^{(d)}(x, y, w₁, …, w_{d−3}) = B(x,y) ⊗ w₁ ⊗ ⋯ ⊗ w_{d−3}, with B from Theorem 3 and w_j ∈ F^4. The inputs have dimensions 4, 4, 4, …, 4 and the output has dimension 4^{d−2}. Then:

- GR(T^{(d)}) = 3;
- for odd m, AR_{F_{q^m}}(T^{(d)}) ≥ 4 − log_{q^m}(d);
- for even m, AR_{F_{q^m}}(T^{(d)}) ≤ 3 − log_{q^m}(2) − (d−3)·log_{q^m}(1 − q^{−4m}).

So the analytic rank oscillates between the limits 3 and 4. For d = 4 the tensor has inputs 4, 4, 4 and output 16. Tanaka's smallest order-4 example (s = 3, n = 5) has inputs of dimension 225.

*Proof.* The zero set is {some w_j = 0} ∪ {B(x,y) = 0}. Let P = (1 − e^{−4})^{d−3}, the probability that all w_j are nonzero. Then

  AR = −log_e[(1 − P) + P·e^{−AR(T)}].

- For odd m: 1 − P ≤ (d − 3)e^{−4} and e^{−AR(T)} ≤ 3e^{−4} (Theorem 3), which gives the lower bound.
- For even m: e^{−AR(T)} ≥ 2e^{−3}, which gives the upper bound.

Over F̄ the components are {w_j = 0}, of codimension 4, and Z × A^{4(d−3)}, of codimension 3. So GR = 3. ∎

## Enumeration-only data

These come from a C++ check with GF(2^m) arithmetic implemented directly, summing |E|^{b − rank M(x)} over all x ∈ E^a. Every count agreed with the closed forms above.

T₂ (Theorem 3, q = 2), #Z and AR:

| m | #Z | AR |
|---|---|---|
| 1 | 40 | 2.678 |
| 2 | 2464 | 2.367 |
| 3 | 12160 | 3.477 |
| 4 | 2269696 | 2.722 |
| 5 | 3143680 | 3.683 |
| 6 | 2196250624 | 2.828 |

T₃ (Theorem 4, q = 2), #Z and AR:

| m | #Z | AR |
|---|---|---|
| 1 | 176 | 4.541 |
| 2 | 12160 | 5.215 |
| 3 | 17042432 | 3.993 |
| 4 | 50323456 | 5.604 |

The split case is m = 3. The limits are 6 when 3 ∤ m and 5 when 3 ∣ m.

2 × 2 types (Theorem 10), #Z for m = 1..6, all matching the formulas:

| type | m = 1 | m = 2 | m = 3 | m = 4 | m = 5 | m = 6 |
|---|---|---|---|---|---|---|
| R1 | 6 | 28 | 120 | 496 | 2016 | 8128 |
| B3 | 5 | 19 | 71 | 271 | 1055 | 4159 |
| B1 = B2 | 10 | 76 | 568 | 4336 | 33760 | 266176 |
| G | 9 | 49 | 225 | 961 | 3969 | 16129 |
| W | 8 | 40 | 176 | 736 | 3008 | 12160 |
| A | 7 | 49 | 127 | 961 | 2047 | 16129 |
| H1 | 16 | 160 | 1408 | 11776 | 96256 | 778240 |
| H2 | 14 | 124 | 1016 | 8176 | 65504 | 524224 |
| F | 28 | 496 | 8128 | 130816 | 2096128 | 33550336 |


## Open questions

1. **C_3.** Determine sup_T AR_{F_q}(T)/GR(T) over 3-tensors, now known to lie in [4/3, 2]. Does the answer depend on q? Can a construction not based on a Frobenius layer structure beat 4/3?
2. **Rational nonlinear top components at fixed q.** If Z has a rational top component that is not a linear product, is AR_{F_q}(T) ≤ GR(T) + o(1) uniformly in T, for fixed q, in particular q = 2? Theorem 8 gives AR ≤ GR exactly for linear products.
3. **Amplitude.** For oscillating 3-tensors, is limsup − liminf bounded by a function of GR? T_k gives amplitude ⌊k/2⌋ with GR = 2k − ⌊k/2⌋, a ratio of 1/3 asymptotically.
4. **Intermediate gcd classes.** For T_k and 1 < gcd(m, k) = g < k, is lim AR = 2k − (k/g)⌊g/2⌋? The candidate rational strata are the S that are unions of residue classes mod g. A complete proof must also control F_{q^m}-points on intersections of non-stable components.
5. **Characterisation.** Give an intrinsic criterion on T (for example on its two-slot slice ranks, or on the structure of its minimising strata) for the existence of a rational top component. Theorems 6–8 are sufficient conditions, and Theorem 3 shows that linearity of the strata is not enough.
