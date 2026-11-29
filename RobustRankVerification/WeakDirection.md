# Exact robust rank-loss tests from a single weak singular direction

Let K be a compact finite simplicial complex and F a continuous field of real m-by-n matrices, with m ≥ n. At radius ε > 0, rank loss is robust if every continuous perturbation of supremum operator norm at most ε leaves a matrix of column rank less than n somewhere on K. A field of full column rank throughout K within the closed ball will be called a repair. If a repair B exists, its least singular value has a positive minimum. Moving B uniformly a sufficiently small fraction toward F gives a repair of norm strictly less than ε. Thus the open and closed repair tests agree.

## An exact Schur-complement reduction

Suppose on a compact subset the domain splits orthogonally into H ⊕ L, the range splits into U ⊕ V, and F is block diagonal for these splittings. Suppose F_H maps H isomorphically onto U and has least singular value at least ε. The bundles and their maps may move continuously. For B = F + Δ with ‖Δ‖ < ε, its upper left block is invertible. For ℓ ∈ L define h = −(F_H+Δ₁₁)⁻¹Δ₁₂ℓ and Sℓ = P_V B(h+ℓ). The kernel of B is identified with the kernel of S, because every vector with zero upper image has the form h+ℓ. The upper projection of Δ(h+ℓ) is −F_Hh. If a = F|L, orthogonality gives

$$
\|(S-a)\ell\|^2
=\|\Delta(h+\ell)\|^2-\|F_Hh\|^2
\le \|\Delta\|^2\|\ell\|^2.
$$

The same bound holds at ‖Δ‖ = ε when the least singular value of F_H is strictly greater than ε. Conversely any injective S with ‖S−a‖ ≤ ε lifts as the block-diagonal field F_H ⊕ S with exactly that perturbation norm. The construction works with any residual dimension. It does not require frames that are globally constant or even globally defined.

## A sphere-bundle extension test

Write σ₁ ≥ ⋯ ≥ σₙ for the singular values. Suppose σₙ₋₁ > ε on K for n > 1, and choose c with ε < c < min σₙ₋₁. For n = 1 choose any c > ε. Set Z = {σₙ ≤ c} and D = {ε ≤ σₙ ≤ c}. On Z the weak right singular space L is a line bundle. Put H = L⊥, U = F(H) and V = U⊥. The residual a = F|L is a section of W = Hom(L,V) with norm σₙ. This Euclidean bundle has rank q = m−n+1. The decompositions are block diagonal because H and L are orthogonal spectral subspaces for FᵀF. The test also works for any c > ε where this splitting persists on Z and the strong singular value is only bounded below by ε, using the strict repair at the start of the proof.

There is a repair if and only if the prescribed unit section a/‖a‖ on D extends to a unit section of W over Z. For necessity, extract a nowhere-zero Schur residual b. Its unit direction u has positive inner product with a on D, since `‖b−a‖² ≤ ε² ≤ ‖a‖²` implies `2⟨a,b⟩ ≥ ‖b‖² > 0`. In an open neighborhood of D the same positivity holds. Interpolating between u and a/‖a‖ with a continuous cutoff supported there, and renormalizing, gives an extension equal to the prescribed section on D.

Conversely, given a unit extension u, use the section b = tu with

$$
t=\langle a,u\rangle+
\sqrt{\varepsilon^2-\|a\|^2+\langle a,u\rangle^2}.
$$

On Z outside D, the square root is strictly greater than the absolute value of the inner product. On D, alignment gives t = ‖a‖+ε. The section is therefore continuous and nonzero, and ‖b−a‖ = ε. Modify it by blending toward a only where σₙ > ε, with a scalar cutoff equal to one near σₙ = c. On that region b and a have the same unit direction, so the blend remains nonzero and within the ball. Lift by the block-diagonal construction on Z and use F elsewhere. They agree near their common boundary, and F has full rank where σₙ > c.

## Exact decision regimes and equality

For rational PL input F and rational thresholds, Z, D, the spectral projections, and the bundle W are semialgebraic. This follows by ordering the eigenvalues of FᵀF and expressing the unique weak projector by its rank, symmetry, idempotence and eigenvalue equation. Real quantifier elimination and compatible semialgebraic triangulation give an effective finite CW pair. Refining into bundle charts is effective using QE-tested containment in the open charts where a fixed subset of projected coordinate vectors is independent. [Basu, Karisani and Percival, algorithmic semialgebraic triangulation background](https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/efficient-simplicial-replacement-of-semialgebraic-sets/C32B4A3FA99FAF864D70274612ADA1C2)

- For q = 1, W is a line for a square matrix. In fixed ambient orientations the determinant of F_H ⊕ s is a continuous nonzero linear functional of s on each fiber, so W is trivialized by it. Repair is equivalent to consistency of the sign of det F on D in each connected component of Z. A component disjoint from D can choose either sign.
- For q ≥ 2 and dim Z < q, unit sections extend automatically, since S^{q−1} is (q−2)-connected.
- For q ≥ 2 and dim Z ≤ q, or for q = 2 in every dimension, repair is equivalent to vanishing of the relative Euler class in H^q(Z,D;ℤ_{or(W)}). It is the obstruction obtained by extending through the relative (q−1)-skeleton and taking the degrees of the boundary sections on the relative q-cells. Changing the lower-skeleton section changes the cochain by a twisted coboundary. In the dimension range there are no higher cells, and for q = 2 the higher homotopy groups of S¹ vanish. Thus a nonzero class certifies robust rank loss, while a zero class guarantees a repair. [Hatcher, Vector Bundles and K-Theory, §3.3](https://pi.math.cornell.edu/~Hatcher/VBKT/VB.pdf)

For effectivity in the Euler test, choose semialgebraic frames on simplices by projecting coordinate vectors and using Gram–Schmidt. In each cell of dimension less than q a continuous extension exists. An effective semialgebraic extension is obtained by enumerating normalized rational PL approximations in the local frame until one is nonzero and approximates the prescribed boundary within 1/2. The two tests use real quantifier elimination. Uniform PL approximation to a continuous extension guarantees termination. A collar interpolates to the exact boundary section, preserving positivity of the norm. For each q-cell compute the degree by simplicial approximation, with a cross-polytope sphere as the target. Searching subdivisions and testing open-star containment semialgebraically terminates, and the degree is the induced signed top chain. Chart transitions determine signs of the local coefficient system. The twisted integral coboundary equation is decidable by Smith normal form.

The same algorithms apply to the promise σₙ₋₁ ≥ ε on K for n > 1, including points where σₙ₋₁ = σₙ = ε. A repair at ε has strict slack, so existence is equivalent to existence at some radius ρ < ε. At any such radius the strict localized test applies with ρ < c < ε. To obtain a single effective test, semialgebraically trivialize σₙ over a final interval (u,ε), where u > 0. Over that interval the weak line is simple wherever the fiber is nonempty. Any two pairs ρ < c in the interval can be carried to each other by increasing changes of the scalar coordinate that are the identity off a compact subinterval. Interpolate linearly from the identity to the scalar change, and use the product trivialization to obtain an isotopy on K, supported in that band. It carries both sublevel sets and their prescribed subsets to the new ones. [Hardt, Semialgebraic Local-Triviality in Semialgebraic Mappings](https://doi.org/10.2307/2374240)

On the compact band, W splits into the prescribed unit line generated by a/‖a‖ and its orthogonal complement. Transport the prescribed unit vector to the corresponding unit vector, and transport its complement through finitely many steps of the isotopy by orthogonal projection. Such projections are isomorphisms when the two subspace projectors have operator distance less than one, which follows uniformly for a sufficiently fine subdivision. These maps are the identity off the band. They transport the sphere-bundle extension problem after normalization. Consequently the answer is constant for ρ < c in this final interval. One rational choice decides radius ε because any smaller repair implies repairs at all larger radii. The interval can be found by effective semialgebraic triviality or by enumeration of rational left endpoints and semialgebraic product graphs, checking by quantifier elimination that each candidate is a homeomorphism preserving σₙ. If the interval has empty preimage, its isotopy is the identity.

In dimensions d = dim K < q, there is also an unconditional repair without any spectral-gap assumption for PL F. The deficient determinantal variety has codimension q, as the rank-k stratum has dimension k(m+n−k). The set of constant translations that cause rank loss lies in the difference of that variety and F(K). Its dimension is at most mn−q+d < mn. Arbitrarily small constant translations outside that set give full rank on K.

Whenever a repair exists, it can also be certified by a rational PL field on a rational subdivision of K. First obtain a strict repair as above. Uniform PL approximation and rounding its vertex matrices to rationals preserve both strict norm feasibility and the positive least singular value margin. Each simplex can be checked exactly by real quantifier elimination.

## Octahedral hairy ball and a sharp radius

Take K to be the boundary of the rational octahedron `|x₁|+|x₂|+|x₃|=1` and F(x) = [x,0] as a 3-by-2 matrix. On each face this is rational affine. The strong singular value is ‖x‖ ≥ 1/√3 and the weak singular value is zero. At ε = 1/2, Z = K and D is empty. The residual bundle is x⊥, the pullback of the tangent bundle of S² by the radial homeomorphism. Its Euler number is 2. Thus every admissible continuous perturbation loses rank somewhere, although a pointwise arbitrarily small perturbation produces rank two at every individual point.

For a sharp equality example let K = [−1,1]², and let the columns of F(x,y) be `(4,0,0)ᵀ` and `(0,x,y)ᵀ`. At ε = 1 the normalized residual on the boundary has degree one, and the prescribed subset includes the whole boundary, including points of norm exactly one. Thus rank loss is robust. For any ε > 1, translating the second column by `(0,t,0)ᵀ` with 1 < t < ε gives a repair. This proves the exact transition at the closed radius one.
