# Proofs

Notation as in the README. Degrees of polynomials are written in unary and coefficients in binary, so a candidate solution is checked in polynomial time.

## 0. Ingredients

**Universal polynomial.** By DPRM there is a polynomial U(e; w) ∈ ℤ[e; w_1, …, w_m] such that e ∈ K ⟺ ∃ w ∈ ℤ^m U(e; w) = 0 (unknowns over ℕ converted to ℤ by four squares; m is fixed).

**Planted codes.** Fix a numbering of programs in which, for every string a, there is a code pad(a) of a program that halts at once on every input and carries a as unused data; pad is polynomial-time, injective, with polynomial-time decidable range and polynomial-time inverse. (Any standard numbering of Turing machines admits this.) Every pad(a) lies in K.

**Boolean systems.** For A ∈ NP fix a polynomial-time Karp reduction f from A to 3-SAT, and let B_{f(a)}(x) be the Boolean system of the formula f(a) (Proof of FeasibleShadowOfUndecidabilityThresholds, conventions): its integer solutions are exactly the satisfying assignments, all in {0,1}. Let E_1(a; x) = Σ (equations of B_{f(a)})², so E_1 = 0 ⟺ x is a satisfying assignment.

Fix a_yes ∈ A and a_no ∉ A.

## Theorem A

Define
- for e not a planted code: S_e = { U(e; w) = 0 };
- for e = pad(a): S_e = { E_1(a; x) · (y − 2) = 0 } in the unknowns x (one per variable of f(a)) and y.

*Representation.* For non-planted e, S_e is solvable iff e ∈ K. For e = pad(a), S_e is solvable (x = 0, y = 2), and pad(a) ∈ K. So S represents K, and e ↦ S_e is polynomial-time.

*VB(S) ≤^p_m A.* Given (e, 1^N):
- e not planted: decide by trying all w ∈ [−N, N]^m, i.e. (2N + 1)^m candidates, each evaluated in time polynomial in |e| and m·log N. Output a_yes or a_no.
- e = pad(a), N ≥ 2: (x, y) = (0, 2) lies in the box; output a_yes.
- e = pad(a), N = 0: the only point is 0, and E_1(a; 0)·(−2) = 0 iff the all-false assignment satisfies f(a); decide and output a_yes or a_no.
- e = pad(a), N = 1: a box solution has y ∈ {−1, 0, 1}, so y ≠ 2 and E_1(a; x) = 0 with x ∈ [−1, 1]; since all solutions of B_{f(a)} are 0/1, this holds iff f(a) is satisfiable iff a ∈ A. Output a.

*A ≤^p_m VB(S).* a ↦ (pad(a), 1^1), by the last case. ∎

## Theorem B

Exponential Diophantine format over ℕ: systems of polynomial equations and atoms z = x^y. By Davis–Putnam–Robinson there is a fixed such system E(e; w), w ∈ ℕ^m, with all exponentials written as atoms w_k = w_i^{w_j} between unknowns, such that e ∈ K ⟺ ∃ w E(e; w). Bit length ℓ(0) = 1, ℓ(n) = ⌊log₂ n⌋ + 1.

**P-shadow representation.** For non-planted e put
 S_e = E(e; w) ∧ h = w_1² + ⋯ + w_m² ∧ z = 2^h,
with new unknowns h, z (2^h written as the atom z = c^h with an unknown c and c = 2). S_e is solvable iff E(e; ·) is, since h and z are determined by w; so S represents K on non-planted codes.

*BB(e, 1^s) ∈ P.* A solution with all bit lengths ≤ s has ℓ(z) = h + 1 ≤ s, so every w_i ≤ √h < √s. Conversely, for w with E(e; w) and Σ w_i² + 1 ≤ s, the completion (w, h, z) has all bit lengths ≤ s (h < s, ℓ(z) = h + 1 ≤ s, w_i < √s). So BB(e, 1^s) holds iff some w ∈ [0, √s]^m satisfies E(e; w) and Σ w_i² ≤ s − 1. There are (⌊√s⌋ + 1)^m candidates; for each, polynomial equations are evaluated directly, and an atom w_k = w_i^{w_j} is checked by repeated multiplication, aborting as soon as the partial product exceeds w_k ≤ √s. Polynomial time in |e| + s.

**Planting.** For e = pad(a) put S_e = { E_1(a; x)·(y − 2) = 0 } as in Theorem A (over ℕ the Boolean system is unchanged). Then: s = 1 allows only coordinates in {0, 1}, so y ≠ 2 and the answer is a ∈ A; s ≥ 2 allows (x, y) = (0, 2), answer yes. The two reductions are as in Theorem A. With A ∈ P one can omit the planting: the representation above already has BB ∈ P. ∎

## Theorem C

Apply Theorem A or B with: A = SAT (NP-complete shadow); A ∈ P nontrivial (shadow in P); A = graph isomorphism (GI-complete shadow); A ∈ NP ∖ P not NP-complete, which exists if P ≠ NP by Ladner's theorem (intermediate shadow). ∎

## Theorem D

If S_e = {U(e; w) = 0} with U fixed and m unknowns, VB(S) is decided by the brute force in the first case of Theorem A, in time (2N + 1)^m·poly(|e|, log N). This is the arity law of FeasibleShadowOfUndecidabilityThresholds, Theorem 3. In Theorems A and B, all hardness of the shadow sits in the planted codes, where the number of unknowns grows with a. ∎

## Remarks on Theorem E (open)

1. In the bit-box convention the brute force of Theorem D is not available, and the NP = D polynomial F_SAT shows that some fixed polynomials have NP-complete bit-box shadows. Whether a fixed *universal* polynomial can have a bit-box shadow in P is open; Theorem B's padding needs a relation "z ≥ 2^h" whose minimal witnesses have a size computable from h, and the known polynomial Diophantine definitions of exponentiation (Pell-type) carry auxiliary unknowns whose minimal sizes are not known to be computable in polynomial time.
2. The same constructions apply to any c.e. set W with a planted subset as above (an injective polynomial-time map into W with polynomial-time decidable range and inverse), including every decidable infinite set with such a subset. So decidability of W does not force a box shadow in P either.
