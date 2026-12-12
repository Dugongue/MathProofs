# Proofs

## Conventions

K is a number field and M_K its set of places.

**Heights.** For x ∈ ℙ^n(K) the absolute multiplicative height is

  H(x) = ∏_{v ∈ M_K} max_i |x_i|_v^{d_v/[K:ℚ]},

with the usual normalisation, so that the product formula holds. The relative height is H_K = H^{[K:ℚ]}.

**Plücker height.** For a line ℓ ⊂ ℙ^N spanned by x and y, the Plücker vector is p(ℓ) = (x_i y_j − x_j y_i)_{i<j}, and H_Pl(ℓ) := H(p(ℓ)).

**Counts.** N_X(B) := #{K-lines ℓ ⊂ X : H_{Pl,K}(ℓ) ≤ B}. For W ⊂ ℙ^r with embedding ι, N_W(T) := #{w ∈ W(K) : H_K(ι w) ≤ T}.

## 1. The height identity

In 2612.00619, Theorem 2.1, S = W × ℙ¹ is embedded by ν_a ⊠ id followed by the Segre map. Write v = ν_a(ι(w)) for the vector of all degree-a monomials in the coordinates of ι(w). The two points v ⊗ e₀ = (v, 0) and v ⊗ e₁ = (0, v) span the line ℓ_w. The hypersurface lives in ℙ^N ⊇ Segre space, as a coordinate subspace; the padding coordinates of ℓ_w are zero.

**Lemma 1.1.** H_Pl(ℓ_w) = H(ι(w))^{2a}.

*Proof.* The Plücker coordinate p_{(0,i),(1,j)} equals v_i v_j. Every coordinate with both indices in the same block, or involving a padding index, is 0. So p(ℓ_w) = v ⊗ v, padded by zeros.

At every place v′ we have max_{i,j} |v_i v_j|_{v′} = (max_i |v_i|_{v′})². So H(v ⊗ v) = H(v)².

The monomials of degree a include the pure powers x_k^a, and every monomial is bounded by (max_k |x_k|)^a at each place. So max |v_i|_{v′} = (max_k |x_k|_{v′})^a, and H(v) = H(ι w)^a. ∎

**After projection.** In SchemeOfLinesSharpBounds Theorem C, S is replaced by its image under a linear projection π that is a closed immersion on S. The map F(S) → F(π S) is induced by Λ²π, which has no base point on F(S) and pulls back the Plücker O(1) to the Plücker O(1). By functoriality of Weil heights, log H_Pl(π ℓ) = log H_Pl(ℓ) + O(1) on F(S). So all counts below hold up to replacing B by c^{±1}B. This does not affect exponents, logarithmic powers, or the hardness statements.

**Corollary 1.2.** N_X(B) = N_W(B^{1/(2a)}) for the relative heights, exactly in the Segre–Veronese model. ∎

## 2. Shapes of growth

All of the following are realised by choosing W and ι, then applying Theorem 2.1 of 2612.00619 over K.

- **Powers.** W = ℙ^n with ι = id. Schanuel's theorem over K gives N_W(T) ~ c T^{n+1}, so N_X(B) ~ c B^{(n+1)/(2a)}. Given r = p/q in lowest terms, take a = 2q (so a ≥ 2) and n + 1 = 4p. Then (n+1)/(2a) = 4p/(4q) = r.
- **Logarithms.** W = (ℙ¹)^m with ι the Segre embedding of O(1, …, 1). The point count of the product height is N_W(T) ~ c T² (log T)^{m−1}; this is classical, by summing Schanuel over the factors. So N_X(B) ~ c B^{1/a} (log B)^{m−1}.
- **Ranks.** W = E, an elliptic curve over K, embedded by |3O|. The heights differ from exp of the Néron–Tate height by a bounded factor. The lattice-point count in E(K) ⊗ ℝ ≅ ℝ^ρ gives N_W(T) ~ c (log T)^{ρ/2}. So N_X(B) ~ c′ (log B)^{ρ/2}. If ρ = 0, N_X is eventually #E(K), the torsion order.
- **Finite counts.** W = n reduced K-points gives exactly n K-lines.

## 3. Hardness

Theorem T of TheRationalLineProblemOnAnyGeometricClassOfFanoSchemesIsThePointProblemOnThatClass applies to every K-isomorphism-invariant property of W(K) together with its height function, once the embedding ι is fixed.

**(i) Growth.** Corollary 1.2 transports the counting function exactly. In RationalPointCountsOnSmoothProjectiveRationalVarieties…, Theorem 2.1, the varieties Bl_Y ℙ^M ⊂ ℙ^M × ℙ^{s−1} carry the height H(πx)^α H(φx). This is the height of the embedding by ν_α ⊠ id followed by the Segre map, exactly, by the argument of Lemma 1.1. Take ι to be that embedding. Then N_X(B) = N_{Bl}(B^{1/(2a)}), and the dichotomy becomes:
- B^{(M+1)/(2aα)} or smaller, when Y(K) = ∅;
- at least B^{c/(2a)}, when Y(K) ≠ ∅.

The three hardness statements follow with γ rescaled by 1/(2a). They are Π⁰₁-hard, Σ⁰₁-hard and Σ⁰₁-hard, by Theorem 3.1 of that package.

**(ii) Infinitude.** "X has infinitely many K-lines" is the same as "F(X)(K) is infinite". This is Σ⁰₁-hard by ContainingAUnirationalSurface…, transferred by Theorem T. The upper bound Π⁰₂ is immediate.

## 4. Uniform bounds

**(4a) Curves.** Let F(X) ≅ C be smooth, projective and geometrically integral of genus g ≥ 2. Statement 22 (Alpöge et al., UniformMordellCount, confirmed) gives #C(K) ≤ G(g + [K:ℚ]) for an explicit G. Since #K-lines = #C(K), the bound depends on neither d nor N.

Let L_K(g) := sup #K-lines over all smooth hypersurfaces in any ℙ^N with F(X) a smooth genus-g curve. Let C_K(g) := sup #C(K) over all genus-g curves. Then L_K(g) = C_K(g):
- ≤ is the identity #K-lines = #C(K);
- ≥ holds because every genus-g curve is realised, by universality over K.

Example: the general quartic threefold has a smooth Fano curve of genus 801, so it has at most G(801 + [K:ℚ]) K-lines.

**(4b) Hereditarily of general type.** Gr(2, N+1) is covered by C(N+1, 2) standard charts 𝔸^{2(N−1)}. On each chart, F(X) is cut out by the coefficients of the restricted binary form, which are polynomials of degree ≤ d in the chart coordinates.

Statement 28 (UniformBombieriLang, "Count") applies to an affine X′ ⊂ 𝔸^{N′} cut out in degrees ≤ σ, over a field of degree ≤ σ over ℚ, with N′ ≤ σ. If every point of X′ has general-type function field (hereditarily of general type), it gives #X′(K) ≤ Ack(23, σ + 1).

With σ = max(2N − 2, d, [K:ℚ]), summing over the charts gives the bound in the README.

Examples:
- the general cubic threefold, whose Fano surface contains no elliptic curve (Roulleau); there N = 4, d = 3, so σ = max(6, [K:ℚ]);
- quartic threefolds with a smooth Fano curve of genus ≥ 2.

## 5. Weak approximation and the Hasse principle

F(X) ≅ W over K, so F(X)(K_v) ≅ W(K_v) as topological spaces, compatibly with the diagonal embeddings of the K-points. Hence:
- "the K-lines are dense in ∏_{v∈S} F(X)(K_v)" is equivalent to the same statement for W;
- likewise for the Hasse principle.

Theorem T transfers both. By WeakApproximationIsDecidableOnCurves…, Theorem 2.1, a nice curve satisfies weak approximation iff it has genus 0 or is not everywhere locally soluble, and this is decidable. Singular or reducible curves of dimension ≤ 1 reduce to their normalised components and finitely many points: a finite union of nice curves and points satisfies weak approximation iff each 1-dimensional component does and no isolated K_v-point is missed. This is decidable from the same criterion. So weak approximation for lines is decidable when dim F(X) ≤ 1, for example for smooth hypersurfaces in ℙ⁴ of degree ≥ 4. ∎
