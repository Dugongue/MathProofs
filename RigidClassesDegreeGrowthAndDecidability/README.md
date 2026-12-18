# Rigid classes: degree growth, decidability and simply connected dominators

**Status:** informal written proofs, for review. Not independently audited. One finite identity was additionally checked by a C++ program; no proof depends on a computation.

Three notes that build on the paper *Simply connected strongly inflexible manifolds* (D. Ganz, December 2026; short version in [SimplyConnectedStronglyInflexibleManifolds](../SimplyConnectedStronglyInflexibleManifolds/)) and on the converse theorem of [StrongInflexibilityIsRationalInflexibility](../StrongInflexibilityIsRationalInflexibility/): a simply connected closed manifold T is strongly inflexible (every mapping degree set D(M,T) is finite) exactly when its minimal model is rationally inflexible. Theorem and question numbers refer to the paper.

## Main results

| File | Statement | Status |
|---|---|---|
| [DecidabilityAndDegreeSets.md](DecidabilityAndDegreeSets.md) | **Finite but not computable.** For the fixed simply connected strongly inflexible 64-manifold T* = T_64 # (S^2 × S^5 × S^57) there is a computable family of simply connected 64-manifolds M_I with D(M_I, T*) = {0,1} if an integer bilinear system I is solvable and {0} otherwise. So "M dominates T*" is Σ^0_1-complete and the finite set D(M,T*) is not computable from M. Unconditional (uses only the Matiyasevich–Robinson–Davis–Putnam theorem). | Proved |
| | For every rationally inflexible simply connected T, an algorithm outputs from a triangulated M a finite set containing D(M,T); in particular the size of the degrees has a computable bound. | Proved |
| | Rational inflexibility (hence, by the converse theorem, strong inflexibility) is decidable from the model, in polynomial time in the size of the truncated model; from a triangulation it is decidable. | Proved; polynomial time in the triangulation at fixed dimension is partial |
| | The paper's four-case classification by weights is computable (linear programming on a maximal toral subalgebra of derivations). Flexibility is decided outside the case "a non-negative but no positive weight detects the fundamental class". | Proved |
| | For the repository's fixed aspherical 9-manifold N: "D(M,N) finite" is Σ^0_2-complete; domination is Σ^0_1-complete. | Proved given the repository theorem |
| | For the Arkowitz–Lupton manifolds T (dimensions 64, 108, 208): D(M,T) = {0, E·b} occurs for every b ≠ 0, E the product of the orders of the stable stems below the dimension; all subset-sum sets of such values plus intervals occur. | Proved |
| [DegreeGrowthAndSemiNorms.md](DegreeGrowthAndSemiNorms.md) | **Gap theorem.** For a simply connected closed Riemannian T, either the degree of L-Lipschitz maps M → T is bounded for every M (the rigid case), or it grows at least linearly for some M = S^1 × N; in general it is O(L^κ), κ the *rigid codegree* (least k such that the fundamental class is a combination of products a·r with r rigid and deg a ≤ k). | Proved |
| | The 729-dimensional example: the fundamental cocycle is t·q with [q] a rigid class of degree 623 (explicit 13-term certificate), κ = 106, growth between L and L^106. | Proved; exact exponent open |
| | T_1 × S^k with T_1 rationally inflexible has growth exactly L^k, with uniform O(L^k) bounds from every source; every integer exponent 2 ≤ α ≤ n − 36 occurs in dimension n ≥ 38. | Proved |
| | Rigid classes vanish on every formal or positively weighted source of any fundamental group; a rationally inflexible T is not dominated by products of surfaces or Kähler manifolds, and the surface semi-norm of Crowley–Löh is infinite on [T]. | Proved |
| | On wedges of Arkowitz–Lupton manifolds the pullback semi-norm equals the domination semi-norm and is max(sum of positive parts, sum of negative parts). | Proved |
| | In every degree carrying a simply connected strongly inflexible manifold, no finite functorial semi-norm dominates all others up to a constant, even on simply connected classes. | Proved |
| | max |D(M,T)| ≤ F(number of simplices of M) for a computable F, with F at least linear. | Proved |
| [SimplyConnectedDominators.md](SimplyConnectedDominators.md) | **Simply connected dominators.** If T is simply connected of dimension ≥ 5 with b_2(T) = 0 and its model is not rationally inflexible, then T is dominated by a simply connected flexible manifold (the spin of a simply connected N), with D(M,T) ⊇ d·Z. Hence for such T strong inflexibility can be tested on simply connected sources only, and the 729-dimensional inflexible manifolds are dominated by simply connected flexible ones. | Proved |
| | In the 729-dimensional algebra the fundamental cocycle is t^2·m with m a Massey product ⟨x^26, x^26, s⟩, and its circle transfer is carried by two loop generators; no negative-degree derivation moves the fundamental class, so sphere families of self-maps based at the identity never change the degree. | Proved |
| | The case "non-negative but no positive weight" is non-empty (T_36 × S^2 in dimension 38); a weight non-negative on generators detecting the fundamental class exists iff an endomorphism of degree outside {0, ±1} preserves a lattice. | Proved |
| | Is every manifold in that case flexible? Reduced to one rational discrepancy class per Postnikov stage. | Open |

## Open questions

1. The exact Lipschitz degree-growth exponent of the 729-dimensional manifolds (between 1 and 106).
2. Is every finite set containing 0 a mapping degree set D(M,T) for one fixed simply connected strongly inflexible T? First open cases: {0,2} and {0,1,3} for T_64.
3. Is every simply connected manifold whose model has a weight non-negative on generators detecting the fundamental class flexible?
4. Simply connected dominators when b_2(T) > 0.
5. Is the pullback semi-norm equal to the domination semi-norm on all classes? Is it multiplicative on products?

## Credits and prior work

Strong inflexibility, the domination semi-norm and the questions on functorial semi-norms: Crowley and Löh. Quantitative degree bounds and the scalable/formal/non-formal trichotomy: Gromov; Berdnikov, Guth and Manin (arXiv 2207.12347); Manin (positive weights and self-maps). The inflexible algebras: Arkowitz and Lupton; Crowley and Löh. Decidability of mapping degrees was asked by Duan and Wang (arXiv math/0402119). Undecidability inputs: Matiyasevich–Robinson–Davis–Putnam; the encodings follow the repository notes HomotopyDominationAndDegreeOne, AllMappingDegreeSetsForProductsOfTwoSpheres and OneAsphericalNineManifoldRealizesAllMappingDegreeSets. Domination by flexible manifolds: Neofytidis; Kotschick and Löh. Prior art was checked only against the sources named in the files.
