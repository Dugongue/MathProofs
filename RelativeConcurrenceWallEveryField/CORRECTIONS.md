# Correction (2026-12-10)

## Lemma 5.1, number-field case: the extension step fails (repaired)

The proof takes an embedding σ of a subfield ℚ(α) ⊆ K and extends it to K → K. Such an extension need not exist. Example: K = ℚ(2^{1/4}), α = √2, σ(√2) = −√2. Any extension would send 2^{1/4} to a square root of −√2, which is not real, so it does not lie in K.

**Repair.** Use the minimal polynomial of a primitive element θ of K itself (K = ℚ(θ)) instead of an intermediate α; the embeddings are then given directly by roots of that polynomial and no extension step is needed. The conclusion of Lemma 5.1 (H10(K) and Th_∃⁰(K) are equivalent for number fields K) stands.
