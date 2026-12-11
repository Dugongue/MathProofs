# GL(k,p) string isomorphism by degree: proofs

Written proof, not independently audited.

**Notation.**
- V = F_p^k, n = p^k, and V′ = F_p ⊕ V with coordinates (x_0, x).
- AGL(k,p) is embedded in GL(V′) as the matrices [[1, 0],[b, A]], acting by (x_0, x) ↦ (x_0, Ax + bx_0). These are exactly the elements of GL(V′) that fix the coordinate x_0 and hence preserve the hyperplane {x_0 = 1} = 1 × V. GL(k,p) is the subgroup with b = 0.
- A group H acts on functions f : V → F_p by (h·f)(x) = f(h⁻¹x).
- Fun_{≤r} is the space of functions of reduced degree ≤ r. It is AGL-invariant, because composing with an affine map does not raise degree.

## 1. Colour-preserving group isomorphism (C1)

Let G, H be groups given by tables, and c : G → Σ, c′ : H → Σ colourings.

**Claim.** (G, c) ≅ (H, c′) iff some φ ∈ Iso(G, H) satisfies c′∘φ = c.

Modulo QZ Theorem 9.1, compute Iso(G, H) = φ_0 Aut(G), with Aut(G) given by permutation generators on the set G. Then (G, c) ≅ (H, c′) iff there is a ∈ Aut(G) with (c′∘φ_0)∘a = c. This is string isomorphism for the permutation group Aut(G) between the strings c and c′∘φ_0.

Conversely, string isomorphism for Aut(G), with G given by its table, is literally colour-preserving isomorphism of (G, c) and (G, c′).

For G = (F_p^k, +), whose table has size n², we have Aut(G) = GL(k,p), so this is Babai's problem.

A single point mark c = 1_{g} can be imposed by ZWZ Lemma 2.6 in polynomial time. A mark that is a set is a general string. ∎

## 2. The degree ≤ 3 layer (C2)

**Black box.** QZ Theorem 8.10 (Definition 25), which we use as stated. It takes:
- a finite group H, given by generators, with representations on F_p-spaces V_1, …, V_s, where d = Σ dim V_i;
- a tensor module Z = ⊕_a ⊗_{j ≤ k_a} W_{a,j} with k_a ≤ 3 and each W_{a,j} one of the V_i, their duals, or Frobenius twists;
- H-invariant subspaces P ⊆ N ⊆ Z;
- translations c_h, which are zero here;
- two points of N/P.

It returns the transporter coset in time p^{O(d)}·poly(InSize, log p).

**Instance.**
- Take s = 1 and V_1 = V′ with the representation of H = AGL(k,p) (or GL(k,p)) above, so d = k + 1. Generators: a bounded number of standard generators of GL(k,p), plus a translation.
- Let Z = ⊕_{j=0}^{3} (V′*)^{⊗j}, of dimension ≤ 4(k+2)³.
- Let ev : Z → Fun(V, F_p) be the linear map ξ_1 ⊗ ⋯ ⊗ ξ_j ↦ (x ↦ ∏_i ξ_i(1, x)), with the empty product equal to 1.

**Lemma 2.1.**
(a) ev is H-equivariant.
(b) im ev = Fun_{≤3}, for every prime p.

*Proof.*
- (a) Compute ev(h·ζ)(x) = ∏ ξ_i(h⁻¹(1,x)). Since h⁻¹ preserves 1 × V, we have h⁻¹(1, x) = (1, h⁻¹x), and the product equals (h·ev(ζ))(x).
- (b), the inclusion "⊆": a product of at most three affine functions has reduced degree ≤ 3.
- (b), the inclusion "⊇": every reduced monomial of degree ≤ 3 is a product of at most three coordinate functions x_i, possibly repeated. Each coordinate function is ξ(1, ·) for a coordinate covector ξ of V′. ∎

Set N = Z, P = ker ev, and Q = N/P ≅ Fun_{≤3}.
- P is H-invariant by Lemma 2.1(a).
- A basis of P is computable by linear algebra on vectors of length n, in time poly(n).
- For strings x, y : V → F_p, first test x, y ∈ Fun_{≤3}, again by linear algebra in poly(n). Then choose preimages ζ_x, ζ_y.
- Theorem 8.10 returns Trans_H(ζ_x + P, ζ_y + P) = {h : h·x = y}. The string isomorphisms x∘g = y are g = h⁻¹. The time is p^{O(k)}·poly(n) = poly(n).
- Modulo degree ≤ 1: use P′ = ev⁻¹(Fun_{≤1}) instead. It is H-invariant because Fun_{≤1} is. For p = 2 this compares cosets f + RM(1,k) with deg f ≤ 3 under AGL(k,2).

For Σ ⊆ F_p fixed, string equality is function equality, so this is exactly AGL- or GL-string isomorphism restricted to these strings. ∎

**Remark (p = 2, 3).** For p ≤ 3 a function of degree ≤ 3 is not the same as a cubic form. For example, over F_2 we have x_1³ = x_1 as functions. The evaluation quotient handles this automatically. It needs no symmetric-tensor identification, so it works in every characteristic. For p = 2 the result inherits every characteristic-2 step of QZ Theorem 8.10 (its Theorems 6.1 and 6.3), which have been flagged as not yet verified.

## 3. Counting (C3)

**Lemma 3.1.**
(a) For every prime p and k ≥ 4, the functions Σ_{|S|=4} a_S ∏_{i∈S} x_i (S ⊆ [k], a_S ∈ F_p) are pairwise distinct. There are p^{C(k,4)} of them, all of degree ≤ 4.
(b) There are at least p^{C(k,4) − k² − k} AGL(k,p)-orbits of functions of degree ≤ 4.
(c) There are at least 2^n / p^{k²+k} AGL-orbits of {0,1}-valued strings.

*Proof.*
- (a) Distinct multilinear polynomials are distinct reduced polynomials, hence distinct functions.
- (b) and (c) follow because |AGL(k,p)| ≤ p^{k² + k}. ∎

**Theorem C3(a): groups with point marks.** Let F map strings (degree ≤ 4, respectively arbitrary) on n = p^k points to groups of order ≤ N with s ordered point marks, reflecting isomorphism. Then:
- the t orbits map injectively into the targets;
- there are at most 2^{L³/2 + L² + L}·N^s targets, with L = log₂ N, for solvable groups. This uses Lemma 1.1 of IsomorphismReflectingMapsToCayleyGroups; for arbitrary groups use Pyber;
- so L³/2 + L² + L + sL ≥ (C(k,4) − k² − k) log₂ p.

For a polynomial-size map, L = O(k log p). With p fixed and k → ∞ the left side is O(k³) + O(sk), so s = Ω(k³). For arbitrary strings the right side is n − (k² + k) log₂ p, which forces s = Ω(n/log n). ∎

**Theorem C3(b): tensors.** Let F map strings to 3-tensors T_x of format a × b × c over F_q, with x ≅ y ⟺ T_y ∈ Γ·T_x for a group Γ ≤ GL_a × GL_b × GL_c depending only on (k, p). The Γ-orbits number at most q^{abc}, so log₂ t ≤ abc·log₂ q ≤ ((a+b+c)/3)³ log₂ q. Hence

  (a+b+c) log₂ q ≥ 3 (log₂ t)^{1/3} (log₂ q)^{2/3} ≥ 3 (log₂ t)^{1/3}.

- For degree-4 strings: q^{a+b+c} ≥ 2^{3((C(k,4) − k² − k) log₂ p)^{1/3}} = 2^{Ω(k^{4/3}(log p)^{1/3})}. Since log₂ n = k log₂ p, this is n^{Ω(k^{1/3}/(log p)^{2/3})}, superpolynomial for fixed p.
- For general strings: 2^{Ω(n^{1/3})}.

If q varies with the instance, apply the bound to the largest q used. ∎

**Remark (C4: what counting misses).**
- QZ Theorem 8.10 allows summands of large multiplicity with trivial action. These are counted in InSize, not in d. A target with dim Q = poly(n) has up to p^{poly(n)} points, so counting is silent there.
- Many point marks are likewise silent.
- For linear H-equivariant encodings of the degree-4 layer into degree-≤3 tensor modules, the composition-factor argument of the companion package TensorIsomorphismCatalogueInSinglyExponentialTime applies. We did not re-derive it.
