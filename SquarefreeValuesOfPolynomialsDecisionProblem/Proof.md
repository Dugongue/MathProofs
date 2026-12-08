# Proofs: the decision problem for squarefree values of polynomials

Notation. f ∈ Z[x_1, …, x_n], f ≠ 0, total degree d ≥ 1, f = c·g with c ∈ Z the content and g primitive. "f is
squarefree as a polynomial" means no irreducible factor of f in Q[x] occurs twice. For a prime p and j ≥ 1,
ρ_f(p^j) = #{x ∈ (Z/p^j)^n : f(x) ≡ 0 mod p^j}. SQUAREFREE = {N ∈ Z : N squarefree}.

## 0. Inputs used

**AbcInequalityRationals.lean** (L. Alpöge and coauthor, December 2026, alpo.ge/statements_only.tar.gz; full proof not
yet public): c ≤ tower(3, 12m+90)·rad(abc)^(1+1/(m+1)) for coprime positive a + b = c and every m. This is the ε-abc
conjecture over Q; only its qualitative form is used.

**Granville (1998), conditional on abc.** For f ∈ Z[x] squarefree as a polynomial,
#{1 ≤ x ≤ N : f(x) squarefree} = (c_f + o(1))N, c_f = ∏_p (1 − ρ_f(p^2)/p^2).

**Poonen (2003), conditional on abc.** For f ∈ Z[x_1, …, x_n] squarefree as a polynomial, the density of
{x ∈ Z^n : f(x) squarefree} (limit over boxes with all sides → ∞) exists and equals ∏_p (1 − ρ_f(p^2)/p^{2n}).

Both are listed as MATCH in the catalogue ConditionalLiteratureDischargedByAnnouncedStatements, Part I #21 and #23;
the k-free analogues (p^2 → p^k) as #24.

## 1. The local criterion

**Lemma 1.1.** Let p > d be prime. Then ρ_f(p^2) = p^(2n) iff p^2 | c.

Proof. If p^2 | c, every value is divisible by p^2. If p ∤ c, g mod p is a non-zero polynomial with every individual
degree ≤ d < p, hence not the zero function on F_p^n; any x with p ∤ g(x) lifts to (Z/p^2)^n with p ∤ f(x). If p ∥ c,
then p^2 | f(x) iff p | g(x), and again some x has p ∤ g(x). ∎

**Lemma 1.2.** If f is squarefree as a polynomial and ρ_f(p^2) < p^(2n) for every p, the product
∏_p (1 − ρ_f(p^2)/p^(2n)) is positive.

Proof. Each factor is positive. For n = 1 and p ∤ c·disc(g), Hensel gives ρ_f(p^2) = ρ_f(p) ≤ d, so the factors are
1 − O(1/p^2) and the product converges to a positive number. For n ≥ 1 the convergence of the product (to a positive
limit when all factors are positive) is part of Poonen's theorem (his Lemma on ρ_f(p^2) = O(p^(2n−2)) for squarefree f). ∎

**Theorem 1.3** (abc via Granville/Poonen). Let f be squarefree as a polynomial. Then f takes a squarefree value iff
(i) no prime p > d has p^2 | c and (ii) ρ_f(p^2) < p^(2n) for every prime p ≤ d. In that case the set of x with f(x)
squarefree has positive density, in particular it is infinite.

Proof. Necessity: if ρ_f(p^2) = p^(2n), every value is divisible by p^2. By Lemma 1.1 the obstructions at p > d are
exactly (i). Sufficiency: by Lemma 1.2 and Granville/Poonen the density is positive. ∎

## 2. One variable: decidability and exact complexity

**Theorem 2.1** (abc). SQF-VALUE_1 is decidable. There are polynomial-time truth-table reductions
SQF-VALUE_1 ≤_tt SQUAREFREE and SQUAREFREE ≤_m SQF-VALUE_1 (the latter unconditional).

Proof. Algorithm on input f ∈ Z[x] of degree d (dense encoding, length s ≥ d):
1. Factor f over Z (Lenstra–Lenstra–Lovász, polynomial time): f = c·∏ f_i^(e_i), f_i primitive irreducible distinct.
2. If some e_i ≥ 2: f(x) squarefree forces f_i(x) = ±1 for all such i (f_i(x)^2 | f(x)). Compute the integer roots of
   f_i ∓ 1 (polynomial time); there are at most 2d candidates x, each of bit length O(s). Query SQUAREFREE on each f(x)
   (values of bit length poly(s)); answer YES iff one query says yes. (If d_i = deg f_i = 0 this case does not arise,
   since constant factors are in c.)
3. If all e_i = 1: remove from |c| all prime factors ≤ d by trial division, obtaining c'. Condition (i) of 1.3 holds iff
   c' ∈ SQUAREFREE (one query). Condition (ii): for each prime p ≤ d evaluate f on Z/p^2 (d^2 points, each O(d) ring
   operations). Answer by Theorem 1.3.
Every step is polynomial time apart from the queries, which are non-adaptive: a truth-table reduction.

Converse: N ↦ f(x) = N·x (N ≠ 0; N = 0 ↦ the fixed NO instance 4x). f = N·x is squarefree as a
polynomial; if N is squarefree, f(1) = N is squarefree; if p^2 | N, every value is divisible by p^2. ∎

**Corollary 2.2.** SQF-VALUE_1 ∈ NP ∩ coNP; it is in P iff SQUAREFREE ∈ P.

Proof. SQUAREFREE ∈ NP ∩ coNP: a non-squarefree N has the witness p with p^2 | N; a squarefree N has the witness of
its prime factorisation, each prime certified in polynomial time (Agrawal–Kayal–Saxena). NP ∩ coNP is closed under
polynomial-time truth-table reductions. The equivalence with P follows from 2.1 in both directions. ∎

## 3. Several variables

**Theorem 3.1** (abc via Poonen). For fixed n, SQF-VALUE_n restricted to polynomials that are squarefree as
polynomials is decidable, and polynomial-time tt-equivalent to SQUAREFREE.

Proof. Theorem 1.3; condition (i) as in 2.1 step 3; condition (ii) by evaluation on (Z/p^2)^n for p ≤ d: at most
d^(2n) points, polynomial for fixed n. Squarefreeness of f as a polynomial is decidable in polynomial time (multivariate
factorisation, Kaltofen), so the promise can be checked. Hardness: N ↦ N·x_1. ∎

**Theorem 3.2** (unconditional). For n ≥ 11, SQF-VALUE_n (all f) is undecidable.

Proof. Given G ∈ Z[x_1, …, x_11], put f = (1 + G^2)^2. A square m^2 is squarefree iff m = ±1, and 1 + G(x)^2 ≥ 1, so
f(x) is squarefree iff G(x) = 0. Solvability of G = 0 over Z with 11 unknowns is undecidable (Z.-W. Sun, "Further
results on Hilbert's tenth problem", Sci. China Math. 2021). ∎

So the abc-decidable class (squarefree polynomials) is exactly delimited: once a repeated factor is allowed, the
problem contains H10.

## 4. k-free values

For fixed k ≥ 2 replace p^2 by p^k throughout. Lemma 1.1 becomes: for p > d, ρ_f(p^k) = p^(kn) iff p^k | c (if
p^j ∥ c with j < k, then p^k | f(x) iff p^(k−j) | g(x), and some x has p ∤ g(x)). The density statement for
k-free values of polynomials squarefree as polynomials is the k-free form of the Granville/Poonen theorem (catalogue
Part I #24, discharged by the same announced statement). The reductions are the same with SQUAREFREE replaced by
k-FREE (N ↦ N·x), and Theorem 3.2 with f = (1 + G^2)^k.

## 5. Counting levels

For f squarefree as a polynomial, Theorem 1.3 gives: some squarefree value ⇔ positive density ⇔ infinitely many. For
n = 1 and f with a repeated factor, the candidate set of step 2 is finite and computable, so "exactly j squarefree
values" is decidable (with SQUAREFREE queries). For n ≥ 11 and repeated factors, f = (1 + G^2)^2 has infinitely many
squarefree values iff G = 0 has infinitely many integer solutions, which is undecidable as well (Davis–Matiyasevich–
Robinson: the set of G with infinitely many solutions is not recursive; the 11-unknown bound carries over since Sun's
reduction preserves infiniteness of the solution set only up to the usual padding, so we claim the Inf level for some
fixed n, not for n = 11).

## Self-check (adversarial)

- Could a squarefree polynomial without local obstruction still have no squarefree value? Under abc, no (positive
  density). Unconditionally this is open in degree ≥ 4 for n = 1; that is where the announcement is used.
- Examples. f = x^2 − x + 4: every value is even, f mod 4 on Z/4 takes 4, 4, 6, 10, so no obstruction at 2 (d = 2,
  p = 2 checked directly); f(2) = 6 is squarefree. f = 4x + 4: d = 1, p = 2 > d and 4 | c, obstruction (i); indeed all
  values are divisible by 4. f = x^2(x + 1): repeated factor, candidates x = ±1: f(1) = 2 squarefree, YES.
- Weakest step: the exact hypotheses of Poonen's multivariable theorem (squarefree as a polynomial; density over boxes).
