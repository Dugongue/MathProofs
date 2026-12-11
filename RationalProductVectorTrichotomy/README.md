# Rational product vectors: a decidability trichotomy

**Summary.** Take a rational subspace L of Q^a ⊗ Q^b. Does it contain a nonzero rational product vector u ⊗ v? In quantum-information terms: is L completely entangled over Q? Equivalently: does a rational linear space of a × b matrices contain a rank-one matrix? Over R and C this is decidable, so the difficulty is purely arithmetic. We show that the answer depends on min(a,b) in three regimes. For min(a,b) ≤ 2 the problem is decidable in polynomial time. For min(a,b) = 3 it is many-one equivalent to deciding whether a plane curve over Q has a rational point, so it contains the genus-one problem (Selmer's cubic and the like): decidable if Sha is finite and Stoll's conjecture holds, open unconditionally. For one fixed larger format (a_0, b_0) it is Σ⁰₁-complete. The tool is a Veronese linearisation lemma that turns any system of degree-d forms in n+1 variables into a product-vector problem in Q^{n+1} ⊗ Q^{C(n+d−1,n)}.

## Main theorems
- **Theorem A.** PROD(a,b) is decidable, in polynomial time, when min(a,b) ≤ 2.
- **Lemma V.** For forms F_1..F_s of degree d in n+1 variables there is a computable L ⊆ Q^{n+1} ⊗ Q^{C(n+d−1,n)} that contains a rational product vector iff the F_t have a common nontrivial rational zero.
- **Theorem B.** PROD(3,·) ≡_m PLANE (nontrivial rational zeros of ternary forms). Degree-d curves go into Q^3 ⊗ Q^{d(d+1)/2}, and PROD(3,b) lands in curves of degree ≤ b. So PROD(3,6) already decides rational points on all plane cubics.
- **Proposition B2.** If Sha(E/Q) is finite for all E and Stoll's finite-descent conjecture holds, then PROD(3,·) is decidable.
- **Theorem C.** There is a fixed format (a_0, b_0) with PROD(a_0, b_0) Σ⁰₁-complete. Inputs: Bhargava–Burungale (ℤ Diophantine in ℚ, arXiv 2611.16130) and Poonen's Châtelet family (JEMS 2009, arXiv 0712.1782).

## Relation to the literature
- The uniform problem (a, b in the input), rank ≤ 1 in a rational matrix space, is equivalent to H10(Q). This is close to Buss–Frandsen–Shallit (JCSS 58, 1999) on minimum rank over Q, and our earlier packages record it as HTP(Q)-complete. It is not claimed as new.
- The integral, inhomogeneous analogue (bilinear systems by number of left unknowns: ≤ 2 decidable, 3 contains integer points on plane curves) is in our earlier package ManinThresholdCompanions. Here the problem is rational and homogeneous, and at 3 we get an equivalence, not just one inclusion.
- Over C, the maximal dimension of a completely entangled subspace is (a−1)(b−1) (Parthasarathy 2004; Wallach). Over Q the question is arithmetic, and this package locates exactly where arithmetic enters: at local dimension 3.
- Fixed-format undecidability is the new point of Theorem C. It needs Poonen's device for removing rational points at infinity.
- No named open question from quantum information is settled. Questions of this type there, such as constant-size correlations, were settled by Fu–Miller–Slofstra (arXiv 2101.11087) and are not touched.

## Results
| Statement | Status |
|---|---|
| Theorem A: min(a,b) ≤ 2 decidable (polynomial time) | PROVED |
| Lemma V: Veronese linearisation | PROVED |
| Theorem B: PROD(3,·) ≡_m PLANE | PROVED |
| Proposition B2: PROD(3,·) decidable | CONDITIONAL on finiteness of Sha and Stoll's conjecture (and computability of finite descent levels, Stoll 2007) |
| PROD(3,·) decidable unconditionally | OPEN (contains the genus-one rational-point problem) |
| Theorem C: fixed (a_0,b_0) Σ⁰₁-complete | PROVED, given Bhargava–Burungale and Poonen 2009 as inputs |
| Explicit a_0, b_0 | OPEN (computable in principle, not computed) |
| Uniform problem HTP(Q)-complete | KNOWN (Buss–Frandsen–Shallit style; earlier packages) |

Status: written proof, not independently audited.

## Score
5/10, Top-40 rank about 38–40. The trichotomy is sharp and clean, but it answers no named question, and its endpoints are close to known results. Its value is that local dimension 3 is exactly the plane-curve problem.

## Open questions
1. The least m with PROD(m,m) undecidable. It is ≥ 4 under Stoll + Sha. Is PROD(4,·) already undecidable, given that it contains rational points on all surfaces in P^3?
2. The minimal b with PROD(3,b) ⊇ all plane cubics. Lemma V gives 6. Is 3 enough, through determinantal representations of cubics over Q? This needs a second rational degree-3 line class.
3. The same trichotomy over Q(i), which is the natural field for complex amplitudes. It needs H10 over Q(i).

## Credits
M. Bhargava, A. Burungale (arXiv 2611.16130); B. Poonen (JEMS 11 (2009), arXiv 0712.1782); M. Stoll (Algebra & Number Theory 1 (2007), arXiv math/0606465); Y. Manin (Brauer–Manin obstruction); J. Buss, G. Frandsen, J. Shallit (JCSS 1999); Y. Matiyasevich, J. Robinson, M. Davis, H. Putnam; K. R. Parthasarathy (2004).
