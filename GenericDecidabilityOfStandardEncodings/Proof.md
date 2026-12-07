# Generic-case Hilbert's tenth problem over Z in the standard height-box encoding

Written proof, not independently audited. Informal mathematics; no computation.

## 0. The model and what "generic" means

For n ≥ 1, d ≥ 1 and H ≥ 1 let Poly(n, d; H) be the set of f ∈ Z[x_1, …, x_n] of total degree ≤ d with every coefficient in [−H, H], with the uniform measure; N = C(n + d, n) coefficients. This is the standard encoding of H10(Z) at fixed shape (n, d). Densities are limits as H → ∞. Write f̃ for the degree-d part.

A *generic algorithm* (Kapovich–Myasnikov–Schupp–Shpilrain) is a partial algorithm that never answers wrongly and halts on a set of density 1. "Answer no always" is not one.

Earlier density results in this repository concern constructed encodings only. Here everything is about Poly(n, d; H).

## 1. Small solutions are rare

**Proposition 1.1. PROVED.** For every X ≥ 0, P(f(x) = 0 for some x ∈ Z^n with |x|_∞ ≤ X) ≤ (2X + 1)^n / (2H + 1).

*Proof.* Condition on all coefficients except the constant term a_0. For each x, f(x) = 0 holds for at most one value of a_0. □

So no search over a box of size o(H^{1/n}) is a generic algorithm on any shape whose density of solvable instances is positive.

## 2. Local solvability: an exact dichotomy

Let ρ_loc(n, d) be the limiting density of f that have a zero in Z_p^n for every prime p and a zero in R^n.

**Theorem 2.1. PROVED** (the positive case uses Ekedahl's sieve and Lang–Weil, quoted).
(a) ρ_loc(1, d) = 0 for all d ≥ 1.
(b) ρ_loc(2, 2) = 0. More precisely, 100% of quadratic polynomials in two unknowns have no zero in Z_p for some prime p.
(c) ρ_loc(n, d) > 0 in all other cases, and ρ_loc = σ_∞ · Π_p σ_p with σ_p the Haar measure of {f ∈ Z_p[x]_{≤d} : f has a Z_p-zero} and σ_∞ the corresponding real proportion.

*Proof.* For a fixed finite set of primes, the coefficients mod Π p^k become equidistributed as H → ∞, so for each M, limsup_H P(locally solvable) ≤ Π_{p ≤ M} (1 − P_p) with P_p the Haar probability of having no Z_p-zero. It suffices in (a), (b) to show Σ_p P_p = ∞.

(a) d = 1: f = a_0 + a_1x has no Z_p-zero if p | a_1 and p ∤ a_0: P_p ≥ (1/p)(1 − 1/p). d ≥ 2: for p > d, the proportion of polynomials of degree ≤ d over F_p without a root in F_p tends to Σ_{j=0}^{d} (−1)^j/j! ≥ 1/3; no root mod p means no Z_p-root. Either way Σ P_p = ∞.

(b) Let p be odd. Consider f whose reduction mod p is N(x − x_0, y − y_0) with N an anisotropic binary quadratic form over F_p and (x_0, y_0) ∈ F_p². Anisotropic forms ax² + bxy + cy² are those with a ≠ 0 and b² − 4ac a non-square: (p − 1)·p·(p − 1)/2 of them, and distinct (x_0, y_0) give distinct reductions. So this event has probability (p − 1)²p·p²/(2p^6) = (1/(2p))(1 − 1/p)². On it, any Z_p-zero reduces to (x_0, y_0) (N vanishes only at 0), the gradient of f vanishes mod p there, so f(x_0 + pX, y_0 + pY) ≡ f(x_0, y_0) (mod p²) for all lifts. Given the reduction mod p, the constant term mod p² is uniform among p lifts, so f(x_0, y_0) ≢ 0 (mod p²) with probability 1 − 1/p, and then there is no Z_p-zero. Hence P_p ≥ (1/(2p))(1 − 1/p)³ and Σ P_p = ∞.

(c) Let Y ⊂ A^N_Z be the closed set of coefficient vectors whose homogenisation in n + 1 variables is reducible over the algebraic closure or identically zero, together with the constant polynomials. For p larger than a constant depending on (n, d), if f mod p ∉ Y(F_p) then the affine hypersurface f = 0 over F_p is absolutely irreducible of positive degree, has ≥ p^{n−1} − C p^{n−3/2} points (Lang–Weil) and at most C p^{n−2} singular points, hence a smooth F_p-point, which lifts by Hensel. The codimension of the reducible locus is min over 1 ≤ e ≤ d − 1 of C(n + d, n) − C(n + e, n) − C(n + d − e, n) + 1, attained at e = 1, where it equals C(n + d − 1, n − 1) − n. This is ≥ 2 exactly when n ≥ 3 and d ≥ 2, or n = 2 and d ≥ 3; for d = 1 only the constant locus matters (codimension n ≥ 2). In these cases Ekedahl's sieve (T. Ekedahl, Comment. Math. Univ. St. Pauli 40 (1991); B. Poonen, Duke Math. J. 118 (2003), Theorem 3.3 form) gives lim_{M→∞} limsup_H P(f mod p ∈ Y(F_p) for some p > M) = 0, so ρ_loc exists and equals σ_∞ Π_p σ_p with a convergent product. Each σ_p > 0 (the set f(0) ≡ 0, ∂f/∂x_1(0) ≢ 0 mod p has positive measure and Hensel applies), and σ_∞ > 0 (an open cone of real coefficient vectors gives polynomials changing sign). The real and p-adic conditions are asymptotically independent because the real condition is a scale-invariant semialgebraic cone and the p-adic ones are congruence conditions. □

This is the affine-integral analogue of the local densities of B. Poonen and J. F. Voloch (*Random Diophantine equations*, in Arithmetic of Higher-Dimensional Algebraic Varieties, Progr. Math. 226, 2004), who treat projective hypersurfaces; the zero case (2, 2) has no projective counterpart there. It is consistent with the Bernays–Landau zero density of integers represented by a binary quadratic form.

For d = 1 the exact answer is classical: f = a_0 + Σ a_ix_i is solvable iff gcd(a_1, …, a_n) | a_0, so ρ_sol(n, 1) = Σ_g g^{−n}ζ(n)^{−1}·g^{−1} = ζ(n + 1)/ζ(n) for n ≥ 2.

## 3. Generic decidability: one algorithm and one equivalence

Let A be the partial algorithm that runs in parallel (i) a search for an integer zero and (ii) a search for a prime p with no Z_p-zero, or a certificate of no real zero (each Z_p question and the real question are decidable). A never errs.

**Proposition 3.1. PROVED.** A halts on f iff f is solvable or locally obstructed. Hence A is a generic algorithm at shape (n, d) iff the integral Hasse principle holds for 100% of f, i.e. the density of locally solvable but unsolvable f is 0.

So at shape (2, 2) A is generic (Theorem 2.1(b)), and at every shape where H10 is generically decidable only through effective finiteness (see §5) A fails.

## 4. The circle-method range, unconditionally

**Theorem 4.1. PROVED from a published theorem.** Let d ≥ 2 and n > (d − 1)2^d. Outside the proper Zariski-closed set E = {f̃ singular} ∪ {the affine hypersurface f = 0 singular}, integer solvability of f is decided by a finite search whose bound is explicit in the coefficients. Hence H10 at shape (n, d) is generically decidable, with exceptional set of density O(1/H).

*Proof.* KNOWN input: J.-W. M. van Ittersum, *Quantitative results on Diophantine equations in many variables*, Acta Arith. 194 (2020) 219–240, Theorem 1.1 (statement re-read): for integer polynomials f_1, …, f_r of degree d (not necessarily homogeneous) with K − r(r + 1)(d − 1) > 0, where K = (n − Δ)/2^{d−1} and Δ is the maximal dimension of the affine singular locus of a nonzero combination of the top-degree parts, if f has a zero over Z_p for every p, the top-degree part has a real zero, and the affine and projective varieties of f and f̃ are nonsingular, then f has an integer zero x with max|x_i| ≤ c(C³C̃²)^{E(n,d,r)}, C and C̃ the maximal coefficients of f and f̃, c independent of C and C̃. For r = 1 and f̃ nonsingular, Δ = 0 (the affine singular locus is the origin), and the condition reads n > (d − 1)2^d.
Algorithm off E: if f̃ has a real zero (always when d is odd), search |x| ≤ c(C³C̃²)^E: a zero exists iff one exists there, because if f has no Z_p-zero for some p it has no integer zero at all, and otherwise the theorem applies. If f̃ has no real zero, f̃ is definite, the real zero set of f lies in an explicit ball, and a finite search decides. E is proper (a generic form is nonsingular and a generic hypersurface is smooth), and a proper closed set contains O(H^{N−1}) points of the box. □

In this range the density of solvable instances equals ρ_loc on the part where f̃ is indefinite (in particular ρ_sol = ρ_loc > 0 for odd d). For d = 2 the whole shape is decidable anyway (Siegel 1972; Grunewald–Segal 1981). For cubic and quartic polynomials the theorem starts at n ≥ 17 and n ≥ 49. The improvements known for homogeneous forms (D. R. Heath-Brown, 14 variables for nonsingular cubic forms; T. D. Browning and S. M. Prendiville) are not stated for inhomogeneous polynomials, and we did not check whether they extend.

## 5. The table

| shape | decidable? | density of locally solvable | what it rests on |
|---|---|---|---|
| d = 1 | all instances | ζ(n+1)/ζ(n) solvable (n ≥ 2) | gcd |
| n = 1 | all instances | 0 | rational root test |
| d = 2 | all instances | 0 for n = 2; positive for n ≥ 3; = solvable density for n ≥ 5 (indefinite part) | Siegel; Grunewald–Segal; Thm 2.1; Thm 4.1 |
| (2, 3) | all instances | positive | genus ≤ 1: Baker–Coates, genus-0 algorithms |
| n > (d−1)2^d, d ≥ 3 | generically, unconditionally | positive, = solvable density for d odd | van Ittersum (Birch) |
| n = 2, d ≥ 4 | OPEN | positive | needs effective Siegel for generic plane curves |
| 3 ≤ n ≤ (d−1)2^d, d ≥ 3 | OPEN | positive | needs an affine integral analogue of the random Fano hypersurface theorem (n > d), or effective degeneracy (n < d) |

Notes on the open rows. For n = 2, d ≥ 4 the generic curve has genus (d − 1)(d − 2)/2 ≥ 3 and, with probability 1 (Hilbert irreducibility), its d points at infinity form one Galois orbit, so neither Runge's method nor Bilu's unit-rank criterion applies; by Proposition 3.1 the parallel search A cannot be generic there if (as the heuristic Σ_x 1/(H|x|^d) < ∞ suggests) almost all locally solvable instances are unsolvable. For 3 ≤ n ≤ (d − 1)2^d the projective analogue is KNOWN: T. Browning, P. Le Boudec and W. Sawin, *The Hasse principle for random Fano hypersurfaces*, Ann. of Math. 197 (2023), prove (Theorem 1.1) that, ordered by height, 100% of degree-d hypersurfaces in P^m with m ≥ d, d ≥ 2, (d, m) ≠ (3, 3), satisfy the Hasse principle for rational points; this concerns homogeneous forms and rational points and does not give integer points on affine hypersurfaces.

## 6. Other standard encodings (KNOWN, and a caution)

A. N. Rybalov proved generic undecidability of H10 for equations given as arithmetic schemes (Vestnik Omsk. Univ., 2011) and as polynomial trees (Prikl. Diskr. Mat. 44, 2019), and for systems in Skolem form (x_i = 1, x_i + x_j = x_k, x_i x_j = x_k) strong generic undecidability over Z and over N with zero, and a generic polynomial algorithm over N without zero (Prikl. Diskr. Mat. 37, 2017). These are encodings with unbounded numbers of unknowns. The contrast with §§4–5 and with ProductSystemsExactRankReduction (H_3 generically decidable at every fixed shape) is that generic undecidability needs the number of unknowns or products to grow with the size.

For the dense coefficient-list encoding of all polynomials (shape plus coefficient vector), the answer depends on how the shape is charged. HEURISTIC (not proved): if the shape costs n + d symbols, a uniformly random instance of size s has n ≈ d ≈ (1/2)log₂ s and bounded coefficients, a regime none of the theorems above covers; if the shape costs O(log) symbols, the mass shifts toward shapes of one variable or degree one. We state no theorem here.

## 7. Weakest steps and what was not checked

1. Theorem 4.1: we use van Ittersum's Theorem 1.1 as stated; we did not check that his constant c is explicitly computable (the method is the circle method with a quantitative Nullstellensatz, whose constants are effective in principle). If c were ineffective, Theorem 4.1 would still give generic decidability via Birch's asymptotic with an effective singular series, which we did not verify.
2. Theorem 2.1(c): the sieve is quoted; the real/p-adic independence is standard and only sketched.
3. Not checked: whether ρ_sol = ρ_loc for quadratic polynomials in n = 3, 4 unknowns (spinor exceptions).
