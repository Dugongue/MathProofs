# Testing equality of p-adic closure dimensions is symbolic determinant testing

**Status.** Conditional written proof for the complexity equivalence. The matrix construction, its promise and the characterization of the required logarithm hypothesis are unconditional. No priority claim.

Fix a rational prime p. Given m generators in the positive rational points of a split torus G=𝔾_m^d, all p-units, let a be the dimension of their p-adic analytic closure and let

    b = min_H (dim H + rank Γ − rank(Γ∩H))

be [Poonen's algebraic bound](https://math.mit.edu/~poonen/papers/leopoldt.pdf), with Γ the generated subgroup and H ranging over algebraic subgroups. Let **SD-Nonzero** ask whether a square matrix of rational affine linear forms has nonzero determinant as a commutative polynomial. This is the nonidentity version of polynomial identity testing for symbolic determinants.

Under the logarithm hypothesis of §1, deciding **a=b** is polynomial-time many-one equivalent to SD-Nonzero. Hardness holds even with all these promises simultaneously:

* d=m, b=m and a is either m or m−1.
* Every coordinate is 1 or a rational prime different from p.
* Each generator has at most three nonidentity coordinates. Each coordinate is nonidentity for at most three generators.

Thus even distinguishing equality from a one-dimensional gap in sparse integer data captures symbolic determinant testing. With the complement convention for identity testing, determinant identity corresponds to a strict gap.

## 1. Precisely which logarithm hypothesis?

Write ℓ_q=log_p q for rational primes q≠p. Each ℓ_q is nonzero because the kernel on units consists of torsion. We use

    (H) No nonzero homogeneous polynomial over ℚ vanishes on a finite list of distinct ℓ_q.

Equivalently, for any chosen prime q₀≠p the ratios ℓ_q/ℓ_{q₀} for q≠p,q₀ are algebraically independent over ℚ. This is ordinary homogenization and dehomogenization. The claimed weak p-adic Schanuel theorem in [OpenAI family 382, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-conjectures-of-Leopoldt-and-Gross-Kuzmin-December-11-2026/build/main.tex) implies (H).

## 2. Reduction to a symbolic determinant

First produce pairwise coprime integers c_i>1 generating all input coordinates multiplicatively with integer exponents. No factoring oracle is necessary. Start with the numerators and denominators. Whenever two distinct entries a,b of the multiset have gcd g>1 replace them by g,a/g,b/g, discarding ones and updating their exponents. Duplicates can be merged. The product of the multiset falls by at least a factor of two at each such step, so the number of steps is polynomial in total bit length. One can track each original positive integer separately with nonnegative exponents bounded by its bit length before forming rational quotients.

Form A(X)=Σ_i X_i A_i with A_i the d-by-m coordinate exponent matrices for c_i. On substituting X_i=log_p c_i, the rank is a by the local logarithm on a finite-index principal-unit subgroup. The c_i have disjoint nonempty prime supports, so their formal logarithms are independent rational linear forms in the prime symbols. Substitution of these forms preserves nonzero homogeneous polynomials. Thus (H) makes a equal to the generic rank of A(X).

Unconditionally,

    b = min_{U⊆ℚ^m} (m−dim U + dim Σ_i A_i U).

Indeed a connected subtorus corresponds to a rational cocharacter subspace W⊆ℚ^d. Its inverse image on exponent vectors has rational span ∩_i A_i^{-1}W by the character equations, positivity and multiplicative independence of the c_i. The kernel rank cancels between the two ranks in b. Passing to identity components preserves intersection rank. Taking U=∩_i A_i^{-1}W in one direction and W=Σ_i A_i U in the other proves the formula.

This minimum can be computed in deterministic polynomial time. To test b≥s for 0≤s≤min(d,m), enlarge the rectangular matrix space by m−s unrestricted rows and d−s unrestricted columns, with independent new entries throughout the border. A subspace projecting nontrivially to the new column coordinates has full image span under the enlarged space. A nonzero U contained in the old coordinates has image span of dimension m−s+dim Σ_i A_i U. Thus b≥s exactly when the new square space has no shrunk subspace. Apply [Garg–Gurvits–Oliveira–Wigderson's deterministic noncommutative invertibility algorithm](https://arxiv.org/abs/1511.03730).

With b known, use independent variable matrices X′ of size m-by-b and Y of size b-by-d. The determinant of Y A(X) X′ is nonzero exactly when rank A(X)≥b, since row and column selectors can extract any b-minor. A single linear determinant suffices, by taking the Schur complement in

    [ I_m    0    X′ ]
    [ A(X)  I_d   0  ]
    [ 0      Y    0  ].

The generic rank cannot exceed b by the subspace formula. This proves the first reduction, including the trivial b=0 case.

## 3. The sparse reverse construction

Given a symbolic determinant f(x), construct a polynomial-size acyclic algebraic branching program over the rationals for it. We recall a construction to specify the coefficient costs. For a matrix D of size n, write det(I+tD)=Σ c_j t^j. The Newton recurrence

    c_0=1,       c_j=Σ_{i=1}^j (−1)^{i−1} tr(D^i)c_{j−i}/j

follows by logarithmic differentiation. Use one vertex per c_j in increasing order. Each transition from j−i to j is a fresh branching program for the indicated scaled trace, summing length-i walks from each start vertex back to itself. This gives polynomial size and polynomial-bit constants. Split affine labels into parallel paths of constant and variable factors.

Add new variables w,u,v and form a branching program for

    w f(x) + uv − vu.

Here multiplication order is path order. The original program may have any noncommuting lift of f. The prefactor w will turn it off in a later test. Clear rational denominators by layering the acyclic program with identity edges and multiplying all edges of each layer by a common denominator. This multiplies the entire result by a nonzero scalar of polynomial bit length. Integer scalar factors can be implemented using O(log(2+|c|)) vertices per factor by counting paths: successive binary digits double the previous count and add either zero or one fresh path from the start, with an extra sign for negative c. Now labels are signs, units and individual variables.

Use binary trees of identity edges to bound both indegree and outdegree by two, keeping a single source s and sink t. For every resulting edge labelled σx with σ=±1 and x a variable or 1, replace it by a private path with first label x and remaining labels 1. Use length two for a positive sign and length three for a negative sign. This also removes parallel edges. Let A be the strictly upper triangular adjacency matrix in topological order. Then

    e_sᵀ (I+A)^{-1} e_t

is the required signed path sum, since the inverse is the finite alternating series in A. This identity also holds with matrix substitutions in place of the variables, by the same path expansion.

Form the square matrix

    L = [ I+A   e_t ]
        [ e_sᵀ   0  ].

Replace **every constant 1 entry** by a fresh common variable z, giving a homogeneous linear matrix M of size m. Every nonzero entry is a single variable. Each row and column has at most three such entries. The extra column is attached to the sink, which has no outgoing edges, and the extra row to the source, which has no incoming edges.

At z=1 the commutative determinant is a nonzero scalar times w f(x) by the Schur complement. Thus det M is identically zero exactly when f is, by homogeneity. Independently of f, specialize the variables to two-by-two matrices with z=I, w=0, u=E₁₂, v=E₂₁ and the original variables zero. The upper block stays invertible. The Schur complement is a nonzero scalar times the invertible commutator diag(1,−1). Therefore the full block substitution is invertible. In particular, writing M=Σ M_i X_i, no U can satisfy dim Σ M_i U < dim U, since then U⊗ℚ² would map into a smaller-dimensional space under that substitution.

Finally assign distinct small primes different from p to the variables, found by sieving. Replace zero entries of M by 1 and every variable by its assigned prime. Read the columns as m generators in dimension m. The exponent matrices are exactly M_i. Hence b=m unconditionally. The top-left triangular block on actual logarithms has nonzero diagonal ℓ_z, so a≥m−1 unconditionally. Under (H), a=m exactly when f is nonzero. This proves every promise and the reduction.

## 4. Necessity for the symbolic identification

Even on the promised family, correctness of the rule “analytic rank equals generic rank” for every such prime assignment implies (H). Indeed any nonzero rational polynomial in finitely many proposed log ratios can be used as f. A polynomial has a finite branching program, or one can use a symbolic determinant representing its path sum by the same triangular construction. Assign the chosen denominator prime to z and the numerator primes to the original variables. Choose fresh primes for w,u,v. The generic determinant is nonzero. On actual logs, division of the entire matrix by ℓ_z gives z=1 and exactly the desired log ratios, with w also nonzero. If the relation held the analytic rank would drop, contradicting correctness. This is necessity for the symbolic rank rule, without any claim that all possible decision procedures would require (H).
