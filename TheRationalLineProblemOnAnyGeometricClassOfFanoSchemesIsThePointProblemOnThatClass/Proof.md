# Proofs

Conventions follow the companion package RationalLinesOnSmoothHypersurfacesAreManyOneCompleteOverEveryNumberFieldInAFixedProjectiveSpace (cited as [RL]). K is a number field. A *class* 𝒞 is a set of projective K-schemes, each given by homogeneous equations over K, closed under K-isomorphism. PT(K; 𝒞) is the promise problem: given W ∈ 𝒞, is W(K) ≠ ∅? LINE_c(K; 𝒞) is the promise problem: given a smooth complete intersection X of codimension c with F(X) ∈ 𝒞, does X have a K-line?

## 1. Transfer theorem

**Theorem T.** For every class 𝒞 and every c ≥ 1, LINE_c(K; 𝒞) ≡_m PT(K; 𝒞). Both reductions are given by one algorithm each, uniform in K and c.

*Proof.*
- (≤) From X compute equations of F(X) by elimination on the standard Grassmannian charts. They define a projective K-scheme isomorphic to F(X), and hence in 𝒞. Its K-points are the K-lines of X.
- (≥) From W ∈ 𝒞 compute X with F(X) ≅ W by [RL, Lemma 1.1]. Here r is the dimension of the ambient space ℙ^r of W. Since κ(W) ≤ dim W + r ≤ 2r, the ambient N = 2r + 2 + c satisfies N ≥ κ(W) + 2 + c. Then W(K) ≅ F(X)(K) = {K-lines of X}, and F(X) ∈ 𝒞 because 𝒞 is closed under isomorphism. ∎

The same proof gives the analogues for the Hasse principle, for infinitude, and for any property of the set of K-points that is invariant under K-isomorphism of the scheme.

## 2. The rows of the table

**(a)** A finite K-scheme has a K-point iff one of its residue fields, computed by primary decomposition, is K.

**(b) Curves.** Let C be a projective K-scheme of dimension ≤ 1. Compute:
- its reduced irreducible components over K;
- its finitely many singular points and isolated points, and their residue fields;
- the normalisation C̃_i of each 1-dimensional component.

Every K-point of C is either one of the finitely many special points or the image of a K-point of some C̃_i.

- If C̃_i is not geometrically irreducible, its K-points lie in the intersection of its geometric components. That set is finite and computable.
- If C̃_i is geometrically integral of genus 0, it is a conic. Hasse–Minkowski over K decides whether it has a K-point, and if it does there are infinitely many.
- If the genus is ≥ 2, the set C̃_i(K) is computable by effective Mordell (Alpöge et al., statements 14–16, confirmed). Statement 16 is uniform over the field and covers every curve through a plane model, the finitely many exceptional points being handled separately.
- If the genus is 1, one query to GO(K) decides it.

This gives PT(K; curves) ≤_T GO(K). Conversely, GO(K) is the restriction of PT(K; curves) to smooth genus-one curves. Theorem T then gives (b) and (b″). Row (b′) is the genus ≥ 2 case. The height bound of statement 16 bounds the height of the point w, and the Plücker height of the line is H(w)^{2a}; see the counting package of this series, or compute it directly from the Segre–Veronese model.

**(c), (d).** These are Theorem T applied to the cited point-problem theorems. The surface package proves GO(K) ≤_m (smooth surfaces with ample K_S) ≤_m (general-type surfaces) ≤_T GO(K). The general-type package proves that n-dimensional general type reduces to dimension ≤ n − 1, via the effective Bombieri–Lang statements 25–27.

**(e) Hereditarily of general type.** By Theorem 2.2 of RationalPointsOnVarietiesOfGeneralTypeReduceToLowerDimensionOverEveryNumberField, W(K) is finite and computable, uniformly from equations. For Z ⊂ A, a closed subvariety of an abelian variety containing no translate of a positive-dimensional abelian subvariety, Ueno's theorem gives that Z is of general type. Every subvariety of Z has the same property, so Z is hereditarily of general type. Faltings' theorem gives finiteness. The effective statement 20 gives computability directly; the general route above also does.

**(f) Rationally connected.** The upper bound is Σ⁰₁. The encodings Y_f behind (g) contain a curve of genus ≥ 2 in their base, so they are not rationally connected. The package ContainingAUnirationalSurface… (Limits paragraph) records that Colliot-Thélène's conjecture, which is not assumed, would make the rationally connected point problem decidable. Theorem T transfers both remarks. Status: OPEN.

**(g)** This is [RL, Theorem 1].

**(h) Dimension frontier.** Let 𝒞_{≤d} be the projective K-schemes of dimension ≤ d. Define d_min(K) as the least d with PT(K; 𝒞_{≤d}) undecidable. It is finite by (★) and (g). Theorem T gives ℓ(K) = d_min(K). The bounds 1 ≤ d_min(K) ≤ n_K + 2 come from (a) and (g). By (b), d_min(K) = 1 iff GO(K) is undecidable. For general-type schemes of dimension n ≤ d_min(K), row (d) reduces the problem to dimension < d_min(K), where it is decidable. So the least undecidable general-type dimension is ≥ d_min(K) + 1. ∎

## 3. Remark: the geometry of X is not the controlling invariant

Every X produced by [RL, Lemma 1.1] can be taken with Σd_j ≥ N + 2, so K_X is ample. Row (g) gives Σ⁰₁-complete instances and row (e) gives decidable ones, all with ample K_X. So for lines no Bombieri–Lang-type statement about X itself decides the problem. Only the geometry of F(X) matters, and every projective geometry occurs there.
