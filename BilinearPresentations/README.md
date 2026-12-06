# Tensor rank of bilinear presentations of Boolean functions

> **Status.** Informal written proofs, self-checked, for review. Not formalized.

All proofs are by hand. Nothing is conditional unless stated. None of this bears on whether P = NP.

## 0. Definitions

Let K be a field and f : {0,1}^n → {0,1}. A **presentation** of f over K is a finite system of polynomial equations of degree at most 2,

 q_j(x,w) = 0 (1 ≤ j ≤ m), with f(x) = 1 ⇔ some w ∈ K^N satisfies all of them.

The number N of auxiliary variables, the number m of equations, and the constants in K are unrestricted and may depend on f. With v = (x,w), write the quadratic part of q_j as T_j(v,v), where T = (T_j) ∈ V*⊗V*⊗K^m. The **rank** of the presentation is the least rank of such a T. Its **border rank** is the least border rank of such a T. Terms of degree at most 1 are free, as are equations of degree at most 1.

- R_K(f): least rank of a presentation of f.
- BR_K(f): least border rank of a presentation of f.
- NMC(f): least number of AND gates in a circuit over {AND, XOR, 1} with inputs x and guessed bits w such that f(x) = 1 iff some w makes it output 1. This is nondeterministic multiplicative complexity.

**Reduction (any K).** A presentation of border rank r can be replaced, without increasing rank or border rank, by one with at most r quadratic equations, at most 2r auxiliary variables, and some equations in x alone.
*Proof.* T lies in A⊗B⊗C with dim A, dim B, dim C ≤ r, since flattening ranks are at most border rank. So after row operations at most r equations have a quadratic part. Use the equations of degree 1 to eliminate auxiliary variables. What is left of them involves x only. Among directions of w on which all forms of A and B vanish, the variables occur only linearly. Each such variable that occurs solves one equation, so delete both. The remaining w-coordinates are determined by the restrictions of A + B to w-space, of dimension at most 2r. Approximations of T may be projected to A⊗B⊗C, so they use the same variables. ∎

The same reduction applies to the Boolean case K = F_2, where w_i² = w_i is a linear term.

## 1. The exact bridge over F_2

Let d(f) be the codimension of the affine hull of f^{-1}(1) in F_2^n, for f ≢ 0.

**Theorem 1 (PROVED).** If f is not constant, R(f) ≤ NMC(f) ≤ 2R(f) + d(f) − 1. For every m, d ≥ 0 with m + d ≥ 1 there is an explicit f with R(f) = m, d(f) = d and NMC(f) = 2m + d − 1. So the factor 2 and the linear term are both exactly right.

*Proof.* Lower bound: give each AND gate a variable u_i and an equation u_i = a_i b_i with a_i, b_i affine, and add "output = 1".

Upper bound: let p_i = a_i(x,w) b_i(x,w), i ≤ r, be the products of a rank-r presentation. Its equations are affine relations among x, w and p. After row reduction at most r of them involve p. The others are affine in (x,w). Use them to eliminate guessed bits, leaving equations in x alone, at most d independent ones because all hold on f^{-1}(1). A circuit guesses w, computes the r products, and takes the AND of at most r + d affine conditions, using r + (r + d − 1) gates.

Sharpness: let f(a,b,c,z) = 1 iff c_i = a_i b_i for i ≤ m and z_1 = … = z_d = 0. Then R(f) ≤ m. Since 1, a, b, ab are independent functions, d(f) = d. Suppose a nondeterministic circuit has s AND gates. At an accepting (x,w), fix the left input of each AND gate, in order, to its current value, and fix the output to 1. These are at most s + 1 affine conditions and every point satisfying them accepts. Projecting to x, the point x lies in an affine subspace of f^{-1}(1) of codimension at most s + 1. An affine subspace of the graph c = ab has image of dimension at most 1 in each (a_i,b_i)-plane, since a_i b_i is not affine on F_2^2. So its dimension is at most m, and its codimension is at least 3m + d − m = 2m + d. Hence NMC(f) ≥ 2m + d − 1, and by the upper bound R(f) ≥ m. ∎

Consequently UNSAT (or any family) has super-polynomial R over F_2 exactly when it is not in NP/poly. This is a translation of that question, not progress on it.

## 2. Border rank costs a factor of four over the reals

There are two ways to pass to a limit. One may replace rank by border rank, or exact by **approximate acceptance**: f(x) = 1 iff inf_w max_j |q_j(x,w)| = 0, equations of degree at most 1 being imposed exactly.

**Theorem 2 (PROVED).** Let f be a Boolean function and let ρ_1, ρ_2, ρ_3, ρ_4 be the least rank, or border rank, of a real presentation of f under exact, or approximate, acceptance. Then max ρ_i ≤ 4 min ρ_i + 1. In particular

 BR_ℝ(f) ≤ R_ℝ(f) ≤ 4 BR_ℝ(f) + 1.

Moreover the upper bound 4 min ρ_i + 1 is reached by presentations all of whose constants are rational.

*Proof.* Start from a presentation of border rank r, reduced as in Section 0: at most r quadratic equations q_j, at most 2r variables w. Equations in x alone stay as they are, and from now on x ranges over the cube points satisfying them. Let T_ε → T with T_ε of rank at most r, and let q^ε be q with T replaced by T_ε. Use Euclidean norms.

*Choice of constants, exact acceptance.* Pick a witness for each accepted x, and let B bound their norms. Put ρ = 2B + 1. Let μ be the minimum of |q(x,w)| over rejected x and |w| ≤ ρ. It is positive by compactness (take μ = 1 if there are no rejected x).

*Choice of constants, approximate acceptance.* Let μ be the minimum over rejected x of inf_w |q(x,w)|, which is positive because the cube is finite. For each accepted x pick w with |q(x,w)| ≤ μ/8. Let B bound these norms, and put ρ = 2B + 1.

In both cases put η = μ/2 and κ = η²/ρ², and fix ε so small that |q^ε − q| ≤ η/4 for all x in the cube and |w| ≤ ρ. The new presentation is

 δ_j = q_j^ε(x,w) for all j, κ Σ w_i² + Σ δ_j² + s² = η². (★)

It uses r products for T_ε, at most 2r squares w_i², at most r squares δ_j², and s²: rank at most 4r + 1.

*Accepted x.* The chosen w has κ|w|² ≤ η²/4 and |q^ε| ≤ η/4 + η/4 = η/2, so the sum is at most η²/2 and s exists.

*Rejected x.* A solution has |w| ≤ ρ and |q^ε| ≤ η, so |q| ≤ 5η/4 < μ. Contradiction.

So (★) presents f exactly with rank at most 4r + 1. All variables in (★) are bounded, also along approximate solutions, so exact and approximate acceptance agree for (★). That bounds all four quantities. Finally, the accepting and rejecting inequalities have strict slack on a compact set, so the coefficients of q^ε, κ and η² can be perturbed to rationals. Equations in x alone may be replaced by rational equations of the affine hull of the cube points they select. ∎

**Theorem 3 (PROVED).** The same holds over every non-archimedean local field, with 4r + 1 replaced by 7r if the residue characteristic is odd and 13r if it is 2. (The statement on rational constants becomes: constants in any prescribed dense subfield containing a uniformiser.)

*Proof.* Let O be the ring of integers and π a uniformiser. If the residue characteristic is odd, then y ∈ O iff 1 + πy² is a square: for y ∈ O use Hensel's lemma, and for v(y) < 0 the valuation 1 + 2v(y) is odd. This costs two products. If it is 2, then y ∈ O iff 1 + πy³ is a cube, by the same argument with 3 in place of 2. This costs four products. The choice of constants is as before, with balls π^{-b}O and π^kO. Replace (★) by w_i ∈ π^{-b}O and q_j^ε(x,w) ∈ π^kO, at most 3r membership conditions. Approximate solutions of a membership condition stay bounded: if v(y) < 0, an error in the maximal ideal cannot repair the mismatch of valuations modulo 2 or 3, including when the error is made in the intermediate equations y' = y², z' = z². So the new system is again compact, and exact and approximate acceptance agree. ∎

**What remains: ℂ and finite fields.** The argument needs "small" to be existentially definable at bounded cost. It is so over every local field except ℂ. Over any field, including ℂ and algebraic closures of finite fields, the reduction of Section 0 gives

 BR_K(f) ≤ R_K(f) ≤ BR_K(f)², (1)

because a tensor with flattening ranks at most r has rank at most r². So **closure never collapses a presentation**. Over ℂ the status of approximate acceptance (zero in the closure of the image) is not settled here.

Two consequences for the closure approach. First, (1) also says that a tensor of format N has rank at most N². No tensor of polynomial format has super-polynomial rank or border rank. A lower bound must range over all presentations of f. Second, over ℝ, proving the bound for border rank rather than rank is neither easier nor harder, up to the factor 4.

## 3. Which tensor invariants see nondeterministic size

Over F_2, let E(f) be the least number of equations with a quadratic part in a presentation of f (unlimited variables, unlimited rank per equation). Let S(f) be the least s such that some presentation has a T = Σ_{i≤s} a_i ⊗ M_i, with a_i linear forms on V and M_i ∈ V*⊗K^m. So E is the flattening rank along the equations, and S the flattening rank along one variable factor. Any such T has slice rank at most s.

**Theorem 4 (PROVED): the equation flattening sees everything.** E(f) ≤ R(f) ≤ E(f)(n + 4E(f)²).

*Proof.* The first inequality is the reduction. For the second, take M quadratic equations, after removing equations of degree at most 1 (those in x alone are kept and cost nothing). For λ ∈ F_2^M let B_λ be the polar form of Σ λ_j q_j on w-space W. Start with L = 0 and K = W. While some λ ∉ L has rank of B_λ on K below 4M, add λ to L and replace K by the radical of B_λ on K. There are at most M steps, each of codimension less than 4M, so c = codim K ≤ 4M². Write w = w_0 + k with k ∈ K and w_0 in a fixed complement.

For λ ∈ L, B_λ vanishes on K × K, so λq is affine in k for fixed (x,w_0), with linear coefficients depending affinely on (x,w_0). Its quadratic part is a sum of n + c products of a coordinate of (x,w_0) with a linear form. So the equations from a basis of L form a system of rank at most M(n + 4M²).

The remaining equations may be deleted. Given x, w_0, k solving the L-equations, those solutions k form an affine subspace K' of K, of codimension at most dim L ≤ M. Choose a complement of L in F_2^M, of dimension h. Each nonzero λ in it has rank at least 4M − 2M ≥ 2h on the direction of K'. The number of k ∈ K' giving the h remaining equations prescribed values is |K'| 2^{-h} times 1 plus 2^h − 1 terms of absolute value at most 2^{-h}, hence is positive. ∎

**Theorem 5 (PROVED): the variable flattening sees nothing.** S(f) is exactly ⌈log_2 A(f)⌉, where A(f) is the least number of affine subspaces covering f^{-1}(1) (f ≢ 0). Hence S(f) ≤ n − 1 for **every** f ≢ 0 with n ≥ 1.

*Proof.* (≥) Fix the values of a_1, …, a_s: all equations become affine, so each of the 2^s cells contributes one affine subspace, possibly empty, and these cover f^{-1}(1). (Over F_2 a product of a linear form with itself is linear.) (≤) List the cover as A_y = {x : M_y x = b_y}, y ∈ F_2^s, with repetitions. Introduce y, and for I ⊆ [s] variables u_I and p_{I,k}, with u_∅ = 1, p_{∅,k} = x_k, u_{I∪i} = y_i u_I and p_{I∪i,k} = y_i p_{I,k} for i > max I. These are forced to be ∏_{i∈I} y_i and x_k ∏_{i∈I} y_i, so M_y x = b_y is a set of linear equations in them. Every product has a left factor y_i. (n − 1) Any two points form an affine line, so A(f) ≤ 2^{n−1}. ∎

The equality in Theorem 5 is the known [equivalence between affine covers and isotropic codimension](../PvsNPProofResearch/AffineCoverEquivalence.md) for projected quadratic systems. The consequence for invariants is the point:

**Corollary 6 (PROVED).** Let F be a tensor invariant over F_2, and F(f) its minimum over presentations of f.
- If F lies between the equation flattening rank and tensor rank, then F(f) is polynomially equivalent, for each fixed polynomial loss in n, to R(f) and so to nondeterministic circuit size: F(f) ≤ R(f) ≤ F(f)(n + 4F(f)²). This covers flattening rank, border rank and asymptotic rank.
- If F is at most slice rank, then F(f) ≤ n − 1 for every f ≢ 0. This covers slice rank, partition rank, subrank, and analytic rank in its usual normalisation. No such invariant can show that anything is hard, even for random f.

*Proof.* The first part is Theorem 4: a presentation has at most F quadratic equations after row reduction. The second is Theorem 5. Comparison of partition rank, subrank and analytic rank with slice rank is standard. ∎

Almost every f has R(f) ≥ 2^{n/2 − O(1)}: by the reduction, rank-r presentations are described by O(r² + rn + n²) bits. So the gap in Corollary 6 is n − 1 against 2^{Ω(n)}.

## 4. The best unconditional bound, and its ceiling

**Theorem 7 (PROVED, given an explicit extractor).** R(f) ≥ log_2 A(f) over F_2. For f an explicit affine extractor for dimension D with constant error below 1/4, R(f) ≥ n − D − 2. With the known explicit D = O(log n) (X. Li, FOCS 2023) there is an explicit f in P with R(f) ≥ n − O(log n), hence NMC(f) ≥ n − O(log n).

*Proof.* The left factors of a rank-r tensor show S(f) ≤ R(f); apply Theorem 5. The extractor has at least 2^{n−2} ones and no affine subspace of dimension D inside f^{-1}(1), so A(f) ≥ 2^{n−2−D}. ∎

By Theorem 5 the method stops at n − 1. So the bound is within O(log n) of everything that slice rank or any smaller invariant can prove. (For deterministic multiplicative complexity of a single output, n − 1 is also where the general explicit bounds stand.) The O(log n) extractor was checked only through its citation in a later abstract (Li and Zhong, arXiv 2404.17013).

## 5. Status

**ESTABLISHED.**
1. R ≤ NMC ≤ 2R + d − 1 over F_2, sharp in both terms.
2. Over ℝ, rank, border rank, exact and approximate acceptance all agree within 4r + 1, with rational constants. Same over every non-archimedean local field with constants 7 and 13.
3. Over every field R ≤ BR².
4. Over F_2, equation flattening alone is polynomially equivalent to R, while a variable flattening, slice rank and everything below it are at most n − 1 on all functions.
5. Explicit R(f) ≥ n − O(log n).

**KILLED.** "Border rank collapses presentations": false over every field. "Super-polynomial border rank of a polynomial-format tensor": impossible. "Slice, partition or analytic rank lower bounds on presentations": blind.

**SURVIVES.** Whether R ≤ O(BR) over finite fields; applied to bilinear maps it is of the same kind as the open question of verifying a matrix product by linear-size nondeterministic circuits. Whether R ≤ O(BR) over ℂ.

**NEXT.** Over ℂ, approximate acceptance asks whether 0 lies in the Zariski closure of the image of a quadratic map. Is this, nonuniformly, no stronger than exact solvability? The natural test (counting intersections with a generic line through 0) needs exact counting of exponentially many points, so a hardness result is conceivable.

**Weakest steps.** (a) Theorem 2 bounds no bit length: the rational constants may be enormous, so it compares ranks, not Turing complexity. (b) In Theorem 3 with residue characteristic 2, the boundedness of approximate solutions with errors in the intermediate equations is the least routine line. (c) Novelty: three web searches found no prior statement of Theorems 1, 2 or 4; this is not a literature review. Theorem 5's equality is prior work.
