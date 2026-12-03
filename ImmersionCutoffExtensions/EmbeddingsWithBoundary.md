# Embeddability of compact manifolds with boundary

**Theorem.** Fix an even c ≥ 2. Smooth embeddability in R^{m+c} of compact smooth m-manifolds with boundary, in the Manin–Weinberger model, is computably enumerable complete:
- for every m ≥ 3c+3, using the arbitrary-π1 family of [AnyFundamentalGroup.md](AnyFundamentalGroup.md);
- for every m ≥ 3c+5 on simply connected inputs, using the [base theorem](../SmoothImmersionCutoff/README.md).

Manin–Weinberger, Thm 4.2, proves undecidability for m ≥ 10c+1. For example, with c = 2 the threshold moves from 21-manifolds in R^23 to 9-manifolds in R^11.

## Proof

**Step 1: separating double points with few extra coordinates.**
- Let f: M^n → R^{n+c} be a self-transverse immersion of a closed manifold. Its double-point pairs D̃ = {(x,y) : x ≠ y, f(x) = f(y)} form a compact manifold of dimension n−c, bounded away from the diagonal.
- Fix an embedding ι: M → R^N. For linear A: R^N → R^k, the map (x, y, A) ↦ A(ι(x) − ι(y)) is a submersion in A. By parametric transversality, for almost every A the restriction to D̃ misses 0, provided k > n−c.
- Choose such an A and ε > 0 with |A(ι(x) − ι(y))| > 2ε on D̃. Then F(x,t) = (f(x), Aι(x) + εt), for t ∈ D^k, is an injective immersion of M × D^k into R^{n+c+k}, hence an embedding.

So k = n−c+1 suffices. Manin–Weinberger use k ≥ 2(n−c)+1, because they embed the whole double-point complex; separating pairs needs less.

**Step 2: the converse.** If M × D^k embeds in R^{n+k+c}, it immerses there. Since T(M × D^k) = pr^*TM ⊕ ε^k and M × D^k ≃ M, Hirsch–Smale gives an immersion of M in R^{n+c}. Hence, for k ≥ n−c+1,

M × D^k embeds in R^{n+k+c} ⟺ M immerses in R^{n+c}.

**Step 3: dimension count.** For the hard (2c+1)-manifolds, take k = m−(2c+1) ≥ c+2, that is m ≥ 3c+3. For the simply connected (2c+2)-manifolds, the same count gives m ≥ 3c+5. The map M ↦ M × D^k is computable on product triangulations.

**Step 4: upper bound.** Embeddings of compact manifolds form a C¹-open set and can be approximated by rational piecewise-polynomial maps. Injectivity together with the immersion condition is semialgebraic, so the embeddable inputs are c.e.

## Closed manifolds

The closed case stays open. A closed oriented embedded submanifold has normal Euler class zero (Manin–Weinberger §4.1). Immersion with zero normal Euler class is decidable, so the e² = p_{c/2} mechanism cannot detect closed embeddings. The hard region m ≥ 2c+2, n = m+c also lies outside Haefliger's metastable range. A smaller k on the hard family, such as k = 1 or 2, would lower the threshold further. This is open.
