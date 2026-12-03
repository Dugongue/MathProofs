import Mathlib.Algebra.Module.Defs

/-!
# Effective decomposition of unmarked tensors

Fix a finite field k = F_q and a nonnegative integer c. The input is a pair
of explicit bilinear maps b : U × V → W and includes the mode dimensions
in the size L ≥ 2. Remove the two input radicals and replace W by the span
of the image. These operations use linear algebra and are intrinsic.
Isomorphisms of the reductions extend along complements when the original
ordered dimensions match. A zero map is handled by the dimension test.

For a nonzero reduced map, let C be its centroid of endomorphism triples
satisfying b(α_U u,v) = b(u,α_V v) = α_W b(u,v). These are linear equations.
Composition preserves the equations. Evaluating b(α_U u,β_V v) in both
orders shows that the output endomorphisms commute on the spanning image.
The vanishing radicals force commutativity also in the two input modes.
Each projection of C acts faithfully, by the same spanning and radical
conditions. Thus C is an explicit finite commutative k-algebra.

The Frobenius-fixed subspace F = ker(x ↦ x^q − x) is computable by linear
algebra. For each basis element a of F, compute
p_λ(a) = ∏_(μ≠λ)(a−μ)/(λ−μ) for λ in k. The identities modulo X^q−X give
orthogonal idempotents with sum 1 and a p_λ = λ p_λ. Start with 1 and split
each current idempotent e into the nonzero e p_λ(a), for each basis element.
At every stage there are at most dim_k C surviving idempotents since
orthogonal nonzero idempotents are linearly independent. In each final
summand every element of F acts by a scalar. Any idempotent in that summand
belongs to F, hence is zero or its identity. The final idempotents are
primitive, and every primitive idempotent equals one of them, by multiplying
it into the family. The three mode spaces split along these same idempotents.
Cross terms vanish by orthogonality, and each diagonal block is reduced
and has centroid eC, by extending its centroid triples by zero. Any
isomorphism permutes these blocks, and block isomorphisms assemble.

Here is a recognizable class of blocks of unrestricted size. Let A = eC,
a finite commutative algebra without nontrivial idempotents. Every nonunit
is nilpotent since a positive power is idempotent by finiteness. Nilpotents
form an ideal J, and A/J is a field. Compute J as ker(x ↦ x^(q^s)) for
q^s ≥ dim_k A, using the nilpotence bound on the regular action. Put
d = dim_k A/J. The fixed subspace K = {x : x^(q^d) = x} maps isomorphically
onto A/J. Injectivity follows by iterating Frobenius on a nilpotent.
For surjectivity raise any lift of a residue to a sufficiently large power
of q^d, which keeps the residue and kills the nilpotent difference between
it and its q^d power. Compute J² by spanning products. If dim_K J/J² ≤ 1,
then A ≅ K[t]/(t^e). For J = 0 take t = 0 and e = 1. Otherwise choose t
lifting a generator. From J = (t)+J² and nilpotence one gets J = (t) by
iteration. Using A = K+J yields generation by powers of t. A relation at
the first nonzero power would make that power zero after cancelling a unit,
so the powers before the nilpotence index e are independent.

Assume also that some mode is cyclic over A. This is recognized by
dim_K M/JM = 1, since a lift generates M by nilpotence. Such a mode is
isomorphic to A by faithfulness. In this regime the complete block
invariants are d, e, and the ordered nilpotent Jordan types of t on the
three K-spaces. The types are intrinsic since another generator of the
radical differs by a unit, preserving ranks of powers. If the first
input is cyclic, choose a generator called 1. Then b(1,−) identifies the
other input with the output. Injectivity follows from the zero radical,
and its image contains every b(a,v) = b(1,av) and spans. The block is the
scalar action. The second-input case follows by transposing the inputs.

If the output is cyclic, identify it with A and let λ be the coefficient
of t^(e−1). The pairing λ(ac) is perfect because a nonzero a can be
multiplied by a power of t so that its leading nonzero coefficient lands
in degree e−1. In particular λ∘b is a perfect K-bilinear pairing by
concision and the ability to multiply either input by elements of A.
Given matching types, choose a k-algebra isomorphism ρ : A ≃ A' mapping
t to t' and a ρ-semilinear isomorphism g_V on the second inputs using
Jordan bases. Define g_U by the perfect-pairing condition
λ' b'(g_U u,g_V v) = ρ(λ b(u,v)).
Testing against every g_V v shows g_U(au) = ρ(a)g_U(u). Applying the
displayed equality to au for every a and using the perfect pairing on A'
proves b'(g_U u,g_V v) = ρ(b(u,v)). This recovers the block isomorphism.

For the coefficient-field part of ρ, K ⊗_k K' is a product of d copies
of K' by finite-field separability. Find a primitive f by the same
Frobenius splitter. Match the two embeddings into the factor with
identity f by solving f(x ⊗ 1) = f(1 ⊗ x'). This is linear algebra in
dimension d².

For the other blocks allow the promise q^(a²+b²) ≤ L^c, with a,b their
two smallest mode dimensions. To compare same-shaped blocks, view them as
trilinear forms and choose the largest mode, dualized, as output. Enumerate
at most q^(a²+b²) pairs of matrices for the smaller modes, discard singular
ones, and solve for the output map. It is unique if it exists by spanning
and is tested for invertibility. Undo the dualization to recover the
original isomorphism. Construct the bipartite graph of compatible blocks
and find a perfect matching. Either an isomorphism or a negative decision
is returned for inputs satisfying the block promise.

For fixed q and c all steps are deterministic bit-polynomial. All matrix
dimensions are polynomial in L, Frobenius exponents have O(L^O(1)) bits,
and the bounded search uses at most L^c pairs per block comparison. The
large class contains the indecomposable action maps A × M → M for
A = F_(q^d)[t]/(t^e) and M = A ⊕ ⨁ A/(t^(sᵢ)) with 1 ≤ sᵢ ≤ e.
Their entire centroid is A by evaluating at 1 and using faithfulness.

For example, take A = F₂[t]/(t²). The action on A² and that on
A ⊕ (A/(t))² have dimensions (2,4,4). The slice ranks at 0,t,1,1+t
are (0,2,4,4) and (0,1,4,4), respectively, so the module types separate
tensors with the same dimensions.

Centroid and idempotent methods appear in James B. Wilson,
https://arxiv.org/abs/1005.0548. For general algorithms for finding
finite-field isomorphisms see H. W. Lenstra, Jr.,
https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1991b/art.pdf.
Lean certifies the orthogonality implication used in the decomposition.
-/

namespace LensCentroidDecomposition

theorem orthogonal_cross_term {A U V W : Type*} [CommSemiring A]
    [SMul A U] [SMul A V] [AddCommMonoid W] [Module A W]
    (b : U → V → W)
    (left : ∀ (a : A) (u : U) (v : V), b (a • u) v = a • b u v)
    (right : ∀ (a : A) (u : U) (v : V), b u (a • v) = a • b u v)
    {e f : A} (orthogonal : e * f = 0) (u : U) (v : V) :
    b (e • u) (f • v) = 0 := by
  rw [left, right, smul_smul, orthogonal, zero_smul]

end LensCentroidDecomposition
