import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

namespace KernelSchur

variable {V W : Type*}
  [AddCommGroup V] [Module ℝ V] [AddCommGroup W] [Module ℝ W]

/-- Completing the square leaves exactly the complementary quadratic form. -/
theorem completion (a : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (d : W →ₗ[ℝ] W →ₗ[ℝ] ℝ)
    (L : W →ₗ[ℝ] V) (symm : ∀ u v, a u v = a v u) (x : V) (y : W) :
    a x x + 2 * a x (L y) + d y y =
      a (x + L y) (x + L y) + (d y y - a (L y) (L y)) := by
  simp only [map_add, LinearMap.add_apply, symm (L y) x]
  ring

/-- Moving away from a kernel vector scales the quadratic value exactly. -/
theorem along_kernel (a : V →ₗ[ℝ] V →ₗ[ℝ] ℝ)
    (symm : ∀ x y, a x y = a y x) (u v : V) (h : ∀ y, a u y = 0) (t : ℝ) :
    a (u + t • v) (u + t • v) = t^2 * a v v := by
  simp only [map_add, LinearMap.add_apply, h, symm v u, map_smul, LinearMap.smul_apply,
    smul_eq_mul]
  ring

theorem negative_along_kernel (a : V →ₗ[ℝ] V →ₗ[ℝ] ℝ)
    (symm : ∀ x y, a x y = a y x) (u v : V) (h : ∀ y, a u y = 0)
    (hv : a v v < 0) {t : ℝ} (ht : t ≠ 0) : a (u + t • v) (u + t • v) < 0 := by
  rw [along_kernel a symm u v h]
  exact mul_neg_of_pos_of_neg (sq_pos_of_ne_zero ht) hv

end KernelSchur

#print axioms KernelSchur.completion
#print axioms KernelSchur.along_kernel
#print axioms KernelSchur.negative_along_kernel

/-!
# Schur complements at nonnegative kernel vectors

A real symmetric Q is copositive-plus if its quadratic form is nonnegative on the nonnegative orthant and each nonnegative zero belongs to ker Q. Write SPN for the sum of the positive-semidefinite and entrywise nonnegative cones. Let S be the union of the supports of the nonnegative vectors in ker Q. When S is nonempty choose a normalized vector (u,0) in ker Q with u positive on S, by adding one such vector for each index. Write

```
Q = [ A  B ; Bᵀ  D ],    R = D − Bᵀ A† B,
```

where † denotes the Moore–Penrose inverse and R uses the complementary indices T.

**Theorem.** If S is empty, Q is copositive-plus exactly when it is strictly copositive. If S is nonempty, Q is copositive-plus exactly when A is positive semidefinite, im B ⊆ im A, and R is strictly copositive on T. The zero-dimensional residual is allowed, with strict copositivity vacuous. Under these conditions, Q is SPN if and only if R is SPN, and Q and R have the same number of negative eigenvalues.

To prove necessity, first note Au=0 and Bᵀu=0. Testing the form at (u+tv,0) for small real t gives A positive semidefinite. For v∈ker A the same points are zeros. Copositive-plus forces Bᵀv=0, giving the image inclusion. With L=A†B, completion of squares gives

```
(x,y)ᵀQ(x,y) = (x+Ly)ᵀA(x+Ly) + yᵀRy.
```

For each y≥0 take x=au−Ly with a sufficiently large. The first term vanishes, so R is copositive. If y≠0 gave a zero, then (x,y) would be a nonnegative kernel vector with support outside S, a contradiction. Conversely the displayed sum is nonnegative on the orthant. Each zero has y=0 and Ax=0, hence Bᵀx=0 by the image inclusion, so it belongs to ker Q. For empty S the equivalence is immediate from the definition.

In the SPN claim, if R=P+N with P positive semidefinite and N nonnegative, use the completed square and add the nonnegative block diag(0,N). Conversely, if Q=P'+N', both terms have quadratic value zero on (u,0). Thus P'(u,0)=0, hence N'(u,0)=0 too. Entrywise nonnegativity and u>0 make every column of N' on S zero. Completing the square for P' gives R−N'_{TT} positive semidefinite, as required. The displayed change (x,y)↦(x+Ly,y) is invertible, so Sylvester's law of inertia gives the negative eigenvalue count.

**Exact quadratic loss on the enlarged simplex.** Define Δδ={v: 1ᵀv=1, vᵢ≥−δ}. For a boundary copositive-plus Q, put

```
m(R)=min { zᵀRz : zᵢ≥−1 }.
```

The minimum exists. When T is nonempty, strict copositivity gives a positive lower bound on the compact nonnegative unit sphere. Any unbounded sequence in the shifted orthant has a subsequence of unit directions tending to this sphere, so the quadratic tends to positive infinity along such a subsequence. Equivalently, beyond a sufficiently large radius all unit directions from the shifted orthant have quadratic value bounded below by half the positive sphere minimum. The empty T case has m(R)=0. For every sufficiently small δ>0 one has the exact identity

```
min_{v ∈ Δδ} vᵀQv = δ² m(R).
```

The lower bound follows from the completed square with z=y/δ. For the reverse bound choose a minimizing z*, let y=δz*, and set x=(1−1ᵀy+1ᵀLy)u−Ly, where 1ᵀu=1. Then x tends to u>0, the vector is feasible for small δ, and the completed square vanishes. In particular a boundary copositive-plus matrix is nonnegative on some enlarged simplex exactly when it is positive semidefinite. In the indefinite case m(R)<0, since a negative direction for R can be scaled into the shifted orthant. Larger δ cannot restore nonnegativity.

For rational Q, the small-δ coefficient can be computed exactly in 2^{|T|} times a polynomial in the input bit size. For each i use linear programming to test whether a normalized nonnegative kernel vector has i-th coordinate positive, and sum normalized witnesses for S. The Moore–Penrose inverse of a rational symmetric matrix is rational and computable by linear algebra on its image and kernel. Now enumerate the faces of z_i≥−1. On a face with fixed indices I, set z_I=−1 and solve R_{JJ}z_J=R_{JI}1, where J is the complement. Keep a rational feasible point if this affine system meets z_J≥−1. All solutions in that affine space have the same quadratic value, since their difference lies in ker R_{JJ} and the derivative in the free coordinates vanishes. A global minimizer lies in the relative interior of one of the enumerated faces and is stationary on that face, so the minimum of the retained values is exactly m(R). The resulting rational optimizer also yields an explicit rational small-δ interval by requiring each coordinate of the displayed x(δ) to remain nonnegative.

**Sharp zero-support bound and dense examples.** For an exceptional copositive-plus matrix of order n with a nonnegative zero, the largest zero support has size at most n−5. This follows from the SPN equivalence and the equality of the copositive and SPN cones through order four. Every size k with 1≤k≤n−5 is attained. Fix any positive u of length k, take A to be the orthogonal projector onto u⊥, choose any L, and set B=AL and D=R+LᵀAL for a strictly copositive exceptional R of order n−k. Such R exists by taking a sufficiently small positive diagonal perturbation of the five-cycle matrix below and adjoining a positive identity block. Completion of squares shows that the entire nonnegative zero cone is the ray through (u,0), and the SPN equivalence certifies exceptionality. If k≥2, take every column of L equal to t v for one v⊥u with all entries nonzero. Such v exists since u⊥ is not contained in any coordinate hyperplane. Then B has no zero entries, A has no zero entries, and D has no zero entries for all sufficiently large t. Rational choices are possible for rational u by avoiding finitely many proper rational hyperplanes and using a rational diagonal shift of the cycle matrix.

# The exact SPN shift of an odd cycle

For odd n≥5 let A be the adjacency of C_n and H=J−2A. For real ε≥0, H+εI is copositive, strictly so for ε>0. It is SPN if and only if

```
ε ≥ sec(π/n)−1.
```

For copositivity maximize the sum of edge products on the probability simplex. The mass on a pair of nonadjacent vertices can be concentrated at one of them without decreasing the objective, since the objective is affine along that move. Repetition gives a clique of size at most two, hence the sum of edge products is at most 1/4. Rescaling gives the claim. Let c=cos(π/n)>0. The minimum adjacency eigenvalue is −2c by the Fourier eigenbasis for the cycle. The doubly nonnegative matrix W=I+A/(2c) has trace pairing n(1+ε−1/c) with H+εI. A negative value therefore rules out SPN. For equality use the two-dimensional Gram matrix P with entries cos(2π k(i−j)/n)/c, k=(n−1)/2. It has diagonal 1/c and edge entries −1. As gcd(k,n)=1, every off-diagonal cosine is at most cos(2π/n)<c, so the nonedge entries are at most 1. Thus H+εI−P is nonnegative when ε≥1/c−1, and P is positive semidefinite by its explicit real Gram representation.

Consequently for every triangle-free finite G the unshifted H_G=J−2A_G is SPN exactly when G is bipartite. For a bipartition take the rank-one positive semidefinite matrix ssᵀ from the two signs. Otherwise a shortest odd cycle has no chord (a chord would split it into two cycles, one shorter and odd), and has length at least five. Its principal submatrix fails SPN by the theorem above.

The generalized copositive Schur complement has earlier forms in the literature. The distinctions here are strictness at the maximal nonnegative kernel support, the two-way SPN assertion, the exact enlarged-simplex coefficient, and the cycle shift threshold. [Bomze and Dür](https://doi.org/10.1007/s10013-024-00722-x) · [Generalized Schur complements in copositivity](https://doi.org/10.1080/03081087.2016.1215402) · [SPN graphs](https://arxiv.org/abs/1604.02172)
-/
