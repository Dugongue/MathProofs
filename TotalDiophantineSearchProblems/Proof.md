# Total Diophantine search problems and the cost of changing representations: proofs

Status: written proof, not independently audited.

At the computability level, the cost of Diophantine problems shows up in deciding (Weihrauch degree of χ_K, reflection principles), while translating one Diophantine representation of a c.e. set into another is free: search for a witness. At the NP level the picture changes. This note shows:

1. **Universality.** Every total NP search problem (TFNP) is equivalent, with a bijection of solutions, to a total Diophantine search problem "given x, find a zero of a fixed polynomial U(x, ·) in a box" (Theorem 1). So every TFNP subclass with a complete problem (PPAD, PPA, PPA_p, PPP, PWPP, PLS, CLS) has a complete problem given by one fixed polynomial.
2. **The cost of changing representations is exactly TFNP.** Translating witnesses between two polynomial-height representations of the same set is always a TFNP problem, and every TFNP problem arises this way, already for representations of the set of all inputs (Theorem 2). For any NP set S and any representation of it there is a second representation of the same S between which translation is as hard as any prescribed TFNP problem.
3. **Natural total Diophantine problems**, with their exact classes where known: two squares for primes (FP), four squares (zero-error randomized polynomial time; deterministic open), Chevalley–Warning (PPA_p-complete), constrained short integer solutions (PPP-complete), factoring (PPA ∩ PPP under randomized reductions). The seed that Pell's equation sits in a TFNP class is false as stated: least solutions can have exponential length (Section 3).

## 0. Definitions

A *total Diophantine search problem* TDS(U, p) is given by U ∈ Z[x, z₁..z_m] and a polynomial p such that for every x ∈ N there is z ∈ Box(x) := {0, …, 2^{p(ℓ(x))} − 1}^m with U(x, z) = 0. The task: given x, output such a z. It is in TFNP.

Reductions between search problems are polynomial-time many-one (Levin) reductions: an instance map f and a solution map g (g(x, y) is a solution for x whenever y is a solution for f(x)).

A *polynomial-height representation* (F, p) of a set S ⊆ N: S = {x : ∃w ∈ Box(x), F(x, w) = 0}, as in ParsimoniousDiophantineRepresentationsOfNP (cited as [Pars]).

## 1. Universality

**Theorem 1.** For every TFNP relation R (polynomial-time checkable, polynomially balanced, total) there is a total Diophantine search problem TDS(U, p) and polynomial-time maps φ, ψ such that, for every x, φ(x, ·) is a bijection from the R-solutions of x onto the box zeros of U(x, ·), with inverse ψ(x, ·). In particular R and TDS(U, p) are Levin-equivalent in both directions with the identity instance map.

*Proof.* Let 𝔐 be the nondeterministic machine that on input x guesses y of the allowed length and accepts iff R(x, y), with every computation normalised to a fixed length and the guessed y written on the tape in a fixed place. Its accepting computations are in polynomial-time bijection with the R-solutions of x (the computation is determined by y; y is read off the computation). Apply [Pars], Theorem 1, to 𝔐: it gives (U, p) over N whose box zeros are in polynomial-time bijection with the accepting computations. Totality of TDS(U, p) is totality of R. ∎

We use [Pars] only for the bijection; for Levin equivalence alone, any witness-preserving form of NP = D suffices (Yu, hexagon 2612.00279; ShortProofNPEqualsD), since the completeness direction there computes a Diophantine witness from a computation and the soundness direction (in the box) decodes one.

**Corollary.** Each of PPAD, PPA, PPA_p (p prime), PPP, PWPP, PLS, CLS has a complete problem of the form TDS(U, p) for one fixed polynomial U. (Apply Theorem 1 to a complete problem of the class; Levin equivalence preserves completeness.)

**Remark (decision versus search).** For a fixed representation (F, p) of an NP-complete set, the search problem "given x ∈ S, find a box witness" is FNP-complete under Levin reductions; with a parsimonious representation it is the search for an accepting computation itself.

## 2. Translation between representations

For representations (F, p), (G, q) of the same set S, the *translation problem* TR(F → G): given (x, w), output w' ∈ Box_q(x) with G(x, w') = 0, or the symbol ⊥ if w is not a box zero of F(x, ·). (The ⊥ option makes the problem total without a promise; it is checkable in polynomial time.)

**Theorem 2.**
(a) Every translation problem TR(F → G) is in TFNP.
(b) For every TFNP relation R there are polynomial-height representations F, G of the set N of all inputs such that TR(F → G) is Levin-equivalent to R.
(c) For every set S ∈ NP, every representation (G, q) of S and every TFNP relation R, there is a representation (G', q') of the same set S such that TR(G → G') is Levin-equivalent to R (on inputs x ∈ S), and TR(G' → G) is in FP.

*Proof.* (a) If w is a box zero of F(x, ·) then x ∈ S_F = S_G, so a box zero of G(x, ·) exists; otherwise ⊥ is a correct answer. Solutions are checked in polynomial time and have polynomial length.
(b) Let F(x, w) := w (one unknown; the only zero is w = 0, which lies in every box, so S_F = N), and let (G, q) := (U, p) from Theorem 1 for R, so S_G = N by totality of R. An instance x of R maps to (x, 0); a solution w' of TR maps back to the R-solution ψ(x, w'). Conversely an instance (x, w) of TR is answered by ⊥ if w ≠ 0 and otherwise by φ(x, y) for an R-solution y of x.
(c) Let (U, p) be as in Theorem 1 for R, and put G'(x, (v, u)) := G(x, v)² + U(x, u)², with box exponent max(p, q). Since the unknowns are natural numbers and a sum of two squares of integers vanishes only if both do, the zeros of G'(x, ·) are the pairs (v, u) with G(x, v) = 0 and U(x, u) = 0. Since U(x, ·) always has a box zero, S_{G'} = S_G = S. Translating G' → G is projection to v. Translating G → G' requires producing u, which is a solution of TDS(U, p), Levin-equivalent to R; conversely, given an R-solver, compute u from it and keep v = w. ∎

**Reading.** The cost of passing from one Diophantine representation of a set to another is not a single degree: it is all of TFNP, and it is realised already for the trivial set N. So, unlike the c.e. level, two representations of the same NP set can be computationally inequivalent as representations. If one-way permutations exist (their inversion is a TFNP problem), translation is not in FP in general. The representation-invariant content of a D-representation is its set and its witness counts ([Pars]); its witness *structure* is not invariant.

## 3. Natural total Diophantine search problems

| problem (Diophantine form) | class | status |
|---|---|---|
| p prime ≡ 1 mod 4 (else certificate): find x² + y² = p | FP | KNOWN (Schoof 1985 computes √−1 mod p deterministically; then Cornacchia) |
| n ≥ 0: find a² + b² + c² + d² = n | zero-error randomized polynomial time; FP not known | KNOWN (Rabin–Shallit 1986; Pollack–Treviño 2018 unconditionally) |
| Thue / Dirichlet: given a, n, find (x, y) ≠ 0 with x ≡ ay mod n, |x|, |y| ≤ √n | FP (extended Euclid), although total by pigeonhole | KNOWN |
| Chevalley–Warning over F_p: polynomial system with Σ degrees < number of variables and the zero 0; find another zero (as x ∈ box [0, p), f_i(x) = p·k_i) | PPA_p-complete (in the explicit form of Göös–Kamath–Sotiraki–Zampetakis); in PPA for p = 2 (Papadimitriou 1994) | KNOWN |
| constrained short integer solution: Ax ≡ 0 mod q with small-entry x (x_i³ = x_i) under further linear constraints | PPP-complete; a weak variant PWPP-complete | KNOWN (Sotiraki–Zampetakis–Zirdelis 2018) |
| n: find (x + 2)(y + 2) = n or a primality certificate | PPA ∩ PPP under randomized reductions | KNOWN (Jeřábek 2016) |
| Pell: d non-square, find x² − dy² = 1, y ≠ 0 | not a TFNP problem: least solutions can need exponentially many bits | seed KILLED |
| Pell with the solution in compact (power-product) representation | in TFNP; no TFNP subclass known to contain it; polynomial-time on a quantum computer (Hallgren 2002) | OPEN |

*Why the Pell seed fails.* Lagarias (arXiv math/0611209, §1) recalls that for d = 5^{2n+1} the least solution of the negative Pell equation x² − dy² = −1 is (2 + √5)^{5^n}, of length exponential in the input length 7n; the same family gives exponentially long least solutions for x² − dy² = 1 (square the unit). So "find a solution" has no polynomial-length output and is not in TFNP. In compact representation the output is polynomial and checkable (norms multiply), so the problem is in TFNP; we found no placement in PPA, PPP, PLS or PPAD.

*What the table shows.* Totality from pigeonhole does not imply hardness when the number of unknowns is fixed (Thue's lemma is in FP); the PPP- and PPA_p-complete Diophantine problems use many unknowns. **OPEN:** is there a total Diophantine search problem with a bounded number of unknowns (fixed shape) that is hard for PPP, PPA or PLS? Factoring has two unknowns but is total only with a certificate alternative.

## 4. Self-check

- *Box and integrality.* All unknowns are natural numbers in a box; Theorem 2(c) uses that a sum of two squares of integers vanishes only if both vanish.
- *Totality without promise.* TR uses the ⊥ answer; TDS problems are total by hypothesis; the catalogue entries with a primality condition include a certificate alternative.
- *Randomized versus deterministic.* Theorems 1 and 2 use deterministic reductions only. The factoring entry is for randomized reductions, as in the source.
- *Weakest step.* Theorem 1 with a bijection relies on [Pars] (unaudited; its uniqueness gadgets were re-derived in ParsimoniousDiophantineNPInBoundedArithmetic, where its monotonicity input was also removed). Without the bijection, Theorem 1 and all of Theorem 2 need only a witness-preserving NP = D.

## 5. Literature

Theorem 1 is a direct consequence of NP = D in its witness-preserving form; Theorem 2 is elementary. Neither was found in the literature in this form; both may be regarded as folklore-level once NP = D is available. The catalogue is KNOWN and cited entry by entry.
