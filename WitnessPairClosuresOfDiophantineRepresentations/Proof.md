# Witness-pair closures of Diophantine representations

## 0. Question

For a Diophantine representation U(x, ȳ) of S ⊆ N with polynomial-height witnesses, the package EssentialFibresOfDiophantineRepresentations showed that the closure of the integral points of each fibre carries essentially no information about S. Here we study the other natural candidate: the generic fibre, over the x-line, of the Zariski closure of all witness pairs. We show:

1. For a fixed representation, this generic fibre has no invariant geometry. For the set N alone it can be a point or a curve of general type of any genus ≥ 2, through representations related by polynomial witness maps both ways.
2. Its **minimum dimension over all representations**, δ(S), is a representation invariant with real content. δ(S) = 0 holds exactly when S is, up to a finite set, the set of x-coordinates of the integral points on finitely many affine curves of genus 0 with at most two points at infinity (by Siegel's theorem). Such sets are in P, and the primes, the squarefree numbers and the sums of two squares all have δ ≥ 1.

## 1. Definitions

A representation of S is U ∈ Z[x, y₁, …, y_m] with x ∈ S ⟺ ∃ ȳ ∈ Z^m U(x, ȳ) = 0. It has height bound p if every x ∈ S has a solution with |y_j| ≤ 2^{p(n)}, n = bit length of x. The witnesses are W_x = {ȳ ∈ Z^m : U(x, ȳ) = 0, |y_j| ≤ 2^{p(n)}}.

- The *witness pairs* are P_U = {(x, ȳ) : x ∈ S, ȳ ∈ W_x} ⊆ Z^{1+m}.
- X_U is the Zariski closure of P_U in A^{1+m}_Q.
- X_U^{hor} is the union of the components of X_U that dominate the x-line. The other components lie over finitely many values of x (a closed proper subset of A¹ is finite).
- The *generic witness fibre* is the generic fibre of X_U^{hor} over Q(x). Write e(U) for its dimension, which is dim X_U^{hor} − 1.
- For infinite S, δ(S) is the minimum of e(U) over all polynomial-height representations U of S.

Equivalence (i) means polynomial maps over Z[x] carrying witnesses to witnesses in both directions. δ(S) is an invariant of S by construction.

## 2. The generic witness fibre of one representation is not invariant

**Proposition 1 (box padding).** Let U′(x, ȳ, t) = U(x, ȳ), with t a new unknown and the same height bound. Then X_{U′}^{hor} = X_U^{hor} × A¹, so e(U′) = e(U) + 1. U and U′ are (i)-equivalent (t = 0, and projection).

*Proof.* Let f(x, ȳ, t) vanish on P_{U′}. For each (x, ȳ) ∈ P_U, f(x, ȳ, ·) vanishes at the 2·2^{p(n)} + 1 integers in the box. Once that number exceeds deg_t f, every t-coefficient f_k vanishes at (x, ȳ). This holds for all x beyond some x₀. Removing the pairs with x < x₀ removes finitely many fibres, so the remaining pairs are still dense in X_U^{hor}. So the f_k vanish on X_U^{hor}, and X_U^{hor} × A¹ ⊆ X_{U′}. The reverse inclusion is clear. ∎

**Proposition 2 (the set N).** For every g ≥ 1 let

  U_g(x, y₁, y₂) = y₂² − y₁^{2g+1} − y₁ − x², and U₀(x, y) = y − x.

Each U_g represents N with height bound 2n + 2. All of them are (i)-equivalent: (x) ↦ (0, x) and (y₁, y₂) ↦ x. The generic witness fibre of U₀ is a point. The generic witness fibre of U_g is the affine curve y₂² = y₁^{2g+1} + y₁ + x² over Q(x), which has genus g. So for g ≥ 2 it is of general type, and in particular not special.

*Proof.* Representation: (0, x) is a solution for every x ≥ 0, of height x. The witnesses constructed below have |y₁| ≤ 2x and |y₂| ≤ 3x. Only their existence matters for the closure, since the closure is taken over all witnesses within the height bound, and these are among them.

Density. The surface Σ = {U_g = 0} ⊆ A³ is isomorphic, via (u, v) = (y₂ − x, y₂ + x), to {uv = y₁^{2g+1} + y₁}. That surface is irreducible: on u ≠ 0 it is the graph of v = (y₁^{2g+1} + y₁)/u, and it has no component inside u = 0, since that would need y₁^{2g+1} + y₁ ≡ 0. Fix an even u = 2r ≥ 2 and put y₁ = 4uk with k ≥ 1. Then u divides y₁, v = y₁(y₁^{2g} + 1)/u = 4k(y₁^{2g} + 1) is even, and x = (v − u)/2 and y₂ = (u + v)/2 are integers with x ≥ 0. Moreover v ≥ 4k·y₁^{2g} ≥ 4y₁ + u, so x ≥ 2y₁ ≥ y₁ and y₂ = x + u ≤ 2x. The bound 2n + 2 therefore holds. So for each even u ≥ 2, infinitely many witness pairs lie on the irreducible curve Σ ∩ {y₂ − x = u}, which is the graph of a function of y₁. Infinitely many distinct such curves, each the closure of its witness pairs, lie in the irreducible surface Σ. So the closure is Σ, X_{U_g} = Σ, and Σ dominates the x-line.

Genus. y₁^{2g+1} + y₁ + x² is squarefree in Q(x)[y₁], because at x = 0 it specialises to y₁(y₁^{2g} + 1), which is squarefree. A smooth model of y₂² = f(y₁) with deg f = 2g + 1 squarefree has genus g. ∎

**Consequence.** For one representation, the generic witness fibre's dimension, birational class, stable birational class, Kodaira dimension and speciality are all not (i)-invariant. The set N alone realises a point and curves of general type. This is the generic-fibre analogue of Proposition C of IntegerTermSectionsOfDiophantineRepresentations. Unlike the padding there, it is visible in the witness-pair closure, because the genus-g fibre over x has integral points that vary with x.

Status: PROVED. A uniform version for every S is open; see §5. Padding by an x-dependent family needs its integral points over x ∈ S alone to be Zariski dense, and that depends on S.

## 3. The minimum dimension: δ(S) = 0 exactly for Siegel sets

Call an irreducible affine curve C ⊆ A^{1+m}, defined over Q and dominating the x-line, a *Siegel curve* if it has infinitely many integral points. Siegel's theorem (1929, KNOWN) says that C is then of genus 0 with at most two points at infinity, that is, at most two places of its smooth completion outside C. Write x(C(Z)) for the set of x-coordinates of its integral points.

**Theorem 3.** Let S ⊆ N be infinite. Then δ(S) = 0 if and only if

  S = E ∪ ⋃_{i=1}^{r} (x(C_i(Z)) ∩ N)

for a finite set E and finitely many Siegel curves C_i.

*Proof.* (⇒) Take U with e(U) = 0, so X_U^{hor} = C₁ ∪ … ∪ C_s is a finite union of curves dominating the x-line. The vertical components of X_U lie over a finite set E₀ of x-values. For x ∈ S ∖ E₀, some witness pair over x lies in some C_i. Conversely, every integral point of any C_i lies in {U = 0}, because C_i ⊆ X_U ⊆ {U = 0}, so its x-coordinate lies in S if it is in N. Hence S ∖ E₀ ⊆ ⋃ x(C_i(Z)) ∩ N ⊆ S. The curves with finitely many integral points contribute only a finite set, which goes into E.

(⇐) Embed every C_i in a common A^{1+m} (padding coordinates by 0) and let G_{i1}, …, G_{ik} ∈ Z[x, ȳ] cut out C_i. For each e ∈ E let H_e = (x − e)² + Σ y_j². Put

  U = ∏_i (Σ_j G_{ij}²) · ∏_{e∈E} H_e.

Its integral zeros over x are the integral points of the C_i over x, together with (e, 0̄) for e ∈ E. So U represents S. Every witness pair lies on ⋃ C_i or on finitely many points, so e(U) = 0.

Polynomial height. Since C_i dominates the x-line, each y_j satisfies on C_i a nonzero relation R(x, y_j) = a_d(x) y_j^d + … + a_0(x), with d ≥ 1 and a_d ≠ 0. For integers x with a_d(x) ≠ 0 we have |a_d(x)| ≥ 1, and Cauchy's bound gives |y_j| ≤ 1 + max_k |a_k(x)|, polynomial in x. The finitely many other x have finitely many points over them. So all integral points of the C_i have height polynomial in x, a fortiori 2^{O(n)}. ∎

**Corollary 3.1.** If δ(S) = 0, then:

1. S ∈ P, and for x ∈ S a witness can be found in polynomial time. Take the finitely many curves C_i above. For a given x, find the integer roots of the univariate integer polynomials R(x, ·) for each coordinate. Integer roots of an integer polynomial are found in polynomial time, for instance by real root isolation, or by factoring (Lenstra–Lenstra–Lovász). Then test the boundedly many combinations. The finite set E is a table.
2. (Structure.) Let C be a Siegel curve. If C has one place at infinity, its normalisation is A¹ over Q, and x(C(Z)) is a finite union of sets {g(s) : s ∈ Z} with g ∈ Q[s] integer-valued and nonconstant. Indeed, the parameter t of an integral point has denominator dividing a fixed D, and integrality of the coordinates is a congruence condition on Dt. If C has two places at infinity, its integral points correspond to the units of a rank ≤ 1 group up to finitely many classes (the Pell / S-unit case), and #{P ∈ C(Z) : |x(P)| ≤ X} = O(log X). (Standard, KNOWN.)
3. Hence, counting only the pieces g with g(Z) ∩ N infinite: either S contains an infinite arithmetic progression (a piece with deg g = 1), or #(S ∩ [0, X]) = Θ(X^{1/d}) where d ≥ 2 is the least degree of a piece, or #(S ∩ [0, X]) = O(log X).

**Examples (δ ≥ 1).**

- The primes. They contain no infinite arithmetic progression, and π(X) ~ X / log X is neither Θ(X^{1/d}) for d ≥ 2 nor O(log X).
- The squarefree numbers. Every progression a + nb contains a multiple of p² for a prime p ∤ b, so there is no infinite progression, and the counting function is ~ (6/π²) X.
- The sums of two squares. Their counting function is ~ K X / √(log X) (Landau). The set contains no infinite progression a + nb: pick a prime p ≡ 3 (mod 4) with p ∤ b, and n with a + nb ≡ p (mod p²). Then p divides a + nb exactly once, so a + nb is not a sum of two squares.
- The composite numbers. Suppose the composites had this structure. The progression pieces form an eventually periodic set Q with complement density 0 inside the composites. Since the primes have density 0, Q has density 1. An eventually periodic set of density 1 contains all large integers, and that contradicts the infinitude of the primes.

So δ is a representation invariant that separates sets, but the first level it separates is "x-images of genus-0 curves" from everything else, not a complexity class. A set in P can have δ ≥ 1: the primes and the composites (Agrawal–Kayal–Saxena). For the squarefree numbers and the sums of two squares, membership in P is not known; both reduce to factoring. Every set with δ = 0 is in P.

Status: PROVED, given Siegel's theorem and the classical description of integral points on genus-0 curves (both KNOWN).

**Remark (all integral points).** The same theorem and proof hold if P_U is replaced by all integral solutions (no height bound), giving an invariant δ_all(S) with δ_all(S) = 0 iff S is a Siegel set as above.

## 4. Where NP-hardness could enter

δ(S) ≥ 1 for every NP-complete S unless P = NP, by Corollary 3.1(1). This is conditional on P ≠ NP, and it says nothing beyond "NP-complete sets are not Siegel sets". The informative question is the next level.

- δ(S) ≤ 1 means that for all large x ∈ S the witnesses lie on finitely many curves, namely the fibres over x of finitely many surfaces. The fixed-shape Manders–Adleman family αy² + βz = γ has parabolas (genus 0, one point at infinity) as fibres and is NP-complete. But its base has three parameters, and a one-variable input x cannot be decoded polynomially into (α, β, γ) without adding fibre dimensions. Pairing adds the surface τ(α, β, γ) = x.
- Whether some NP-complete S has δ(S) = 1 is OPEN. A positive answer kills the dimension programme at level 1. A negative answer, proved without hypotheses, would say that NP-hard sets need witness families of fibre dimension ≥ 2. That is exactly the kind of geometric constraint the original question asked for. Note that the sets with δ ≤ 1 are not known to lie in P.

## 5. Open questions

1. Is there an NP-complete set S with δ(S) = 1? With δ(S) = 2?
2. Is δ bounded on NP? A universal NP-complete representation gives a bound for each set separately, but composition with reductions adds unknowns that depend on the reduction.
3. Does every NP set S have a representation, (i)-equivalent to a given one, whose generic witness fibre is non-special? Proposition 2 does this for S = N. The general case needs an x-dependent family of general-type curves whose integral points over x ∈ S alone are Zariski dense.
4. Characterise δ(S) ≤ 1. This involves integral points on one-parameter families of curves, with Siegel's theorem replaced by its uniform and effective versions.

## References

- C. L. Siegel, Über einige Anwendungen diophantischer Approximationen, Abh. Preuss. Akad. Wiss. (1929).
- K. Manders, L. Adleman, NP-complete decision problems for binary quadratics, J. Comput. System Sci. 16 (1978).
- A. K. Lenstra, H. W. Lenstra, L. Lovász, Factoring polynomials with rational coefficients, Math. Ann. 261 (1982).
- E. Landau, Über die Einteilung der positiven ganzen Zahlen in vier Klassen … (1908), for sums of two squares.
- M. Agrawal, N. Kayal, N. Saxena, PRIMES is in P, Ann. of Math. 160 (2004).
- F. Campana, Orbifolds, special varieties and classification theory, Ann. Inst. Fourier 54 (2004).
