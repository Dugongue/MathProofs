# One-value pairings with a bit budget: NP, Π₂, NEXP, c.e.

> **Update, 6 December 2026.** An earlier version listed NP = D as open. Yu (hexagon 2612.00279) gives a proof.

> **Status.** Informal written proofs, self-checked, for review. Not formalized. No novelty claim.

Let PAIR_r be: given a bipartite graph with integer edge labels, are there vectors in Z^r at the vertices whose dot product along each edge is the label? It is in P for r ≤ 1, NP-complete for r = 2, c.e.-complete for r ≥ 3 ([one-value integral pairings](../OneValueIntegralPairings/README.md)).

PAIR_r[K]: the same, with all vector entries of at most K bits. **K is written in binary.** PAIR_r mod Q: vectors over Z/Q.

## 1. Results

| entries of the vectors (r ≥ 3 fixed, labels 0, ±1) | complexity |
|---|---|
| at most K bits, K in unary (equivalently \|entry\| ≤ B, B in binary) | NP-complete |
| modulo a fixed prime power | NP-complete |
| modulo Q = product of all primes < 2^n, n in unary | **Π₂^p-complete** (Theorem 3) |
| at most K bits, K in binary | **NEXP-complete** (Theorem 1) |
| unrestricted | c.e.-complete |

In rows three and four the numbers have about equally many bits, 2^{Θ(n)}. Modulo Q the problem splits into independent problems, one per prime. Over Z the order links the primes. That is the whole difference between Π₂^p and NEXP.

**Theorem 1.** For every r ≥ 3, PAIR_r[K] is NEXP-complete under polynomial-time reductions, with labels in {0,1,−1}. In the instances produced, feasibility over Z without any bound is equivalent to feasibility within K bits.

**Corollary 2 (unconditional lower bounds).** For r ≥ 3, PAIR_r[K]
(a) is not in NP, and not in NTIME(2^{m^δ}) for some δ > 0 (m = input length);
(b) has no polynomial-size ACC⁰ circuits, even non-uniform.
For r = 2, PAIR_2[K] is NP-complete. So the provable jump out of NP is between ranks two and three.

**Theorem 3.** For r ≥ 3, PAIR_r mod Q, with Q = ∏_{p<2^n} p and n in unary, is Π₂^p-complete.

**Theorem 4 (NP in polylogarithmically many equations).** Let L ∈ NP. For each length ℓ there is an integer polynomial system S_ℓ(x, y) with (log ℓ)^{O(1)} equations and unknowns y, all of the forms a+b=c, ab=c, a=1, constructible in time (log ℓ)^{O(1)}, such that for 0 ≤ x < 2^ℓ:
x ∈ L ⟺ S_ℓ(x,·) has an integral solution ⟺ it has one with ℓ^{O(1)} bits.

The usual proofs of the Davis–Putnam–Robinson–Matiyasevich theorem use witnesses exponentially longer than the running time. Adleman and Manders (1976) asked whether NP = D, that is, whether **one fixed** polynomial and polynomial-length witnesses suffice. Theorem 4 does not answer this: its number of unknowns grows, polylogarithmically. Yu (hexagon 2612.00279) gives a proof that NP = D, with a reported Lean formalization that we have not rebuilt. It supersedes Theorem 4, and it independently uses idempotents modulo a product of prime powers.

**Theorem 5 (split cube).** Theorem 1 also holds for trilinear one-value problems for T = x₁y₁z₁ + x₂y₂z₂ on Z², with a finite label set.

The upper bounds in Theorem 1 and Corollary 2 are immediate: guess the 2^{|K|}-bit entries and check. For r = 2, feasible instances have witnesses of polynomially many bits, b(m); but a bound K < b(m) is itself polynomial, so in either case one guesses min(K, b(m)) bits. Taking K ≥ b(m) gives hardness. (For r = 1 the bound matters. xy = N with |x|,|y| ≤ B is an instance; binary search on B factors semiprimes N.)

## 2. From polynomial systems to pairings, keeping the bit length

Let R be a commutative ring, and r = 3 (for r > 3 pin the extra coordinates to 0). Frame: left vertices p₁,p₂,p₃ and right vertices q₁,q₂,q₃ with labels p_i·q_j = δ_ij. Then PQᵗ = I, and after the change of basis that replaces left vectors x by (x·q_j)_j and right vectors y by (p_i·y)_i, the frame is standard and dot products are unchanged. So any coordinate of any vertex can be prescribed ("pinned").

For a variable x we make left vertices A(x) = (x,1,0), L₁(x) = (1,0,x), L₂(±x) = (0,1,±x). Here 0,1 are pinned, and the value x is shared as follows.
- Right vertex σ = (1,s,1): A(x)·σ = 0 gives s = −x; a vertex (0,1,w) with (0,1,w)·σ = 0 has w = x. This is L₂(x).
- Right vertex ρ = (u,v,1): L₂(x)·ρ = 0 gives v = −x; (−1,1,0)·ρ = 0 gives u = v; (1,0,w)·ρ = 0 gives w = x. This is L₁(x).
- Right vertex τ = (u,v,1): L₁(x)·τ = 0 gives u = −x; (1,1,0)·τ = 0 gives v = x; (0,1,w)·τ = 0 gives w = −x. This is L₂(−x).

*xy = z*: right vertex b = (u,v,1); L₁(y)·b = 0 gives u = −y; A(x)·b = 0 gives v = xy; L₂(−z)·b = 0 gives xy = z.
*x+y = z*: left vertex e = (1,1,w). Right b = (u,v,1) with L₁(x)·b = L₂(y)·b = e·b = 0: u = −x, v = −y, w = x+y. Right b' = (u',0,1) with L₁(z)·b' = e·b' = 0: w = z.
*x = 1*: pin.

**Lemma 6.** A system of equations x+y=z, xy=z, x=1 over R becomes, in linear time, an equivalent pairing instance with labels 0, ±1. From a solution of the system one gets a solution of the instance in which every entry is 0, ±1 or ± the value of a variable.

So it suffices to treat polynomial systems with values of at most K bits. Non-negativity and a ≤ b are expressed by four squares. Powers b^E with a given exponent E in binary are computed by repeated squaring.

## 3. A vector of exponentially many bits as one integer

Let N = 2^n, n ≥ 2. *Rows* are the primes p with N/2 < p < N. All systems below have size polynomial in n, and, when solvable, solutions with 2^{O(n)} bits.

**3.1 The modulus M = ∏ p over all rows.** For 1 ≤ j ≤ n let b_j = C(2^j, 2^{j−1}). With β = 2^{2^j+1} and t = 2^{j−1}, it is determined by (1+β)^{2t} = a + β^t(b_j + βc), 0 ≤ a < β^t, 0 ≤ b_j < β, c ≥ 0. Put Π = b₁⋯b_{n−1}. Require
 b_n = M·R, M,R ≥ 1; sM − tΠ = 1; R divides Π^n.
*Claim: M is the product of the rows.* Every prime p ≤ N/2 lies in some (2^{j−1}, 2^j] with j < n (p = 2 at j = 1) and divides b_j, so divides Π, so does not divide M. Primes dividing Π are ≤ N/2. A row divides b_n exactly once and does not divide R, so it divides M exactly once. Conversely a solution exists: the part R of b_n made of primes ≤ N/2 divides Π^n, since by Kummer p-adic valuations of b_n are at most n.

**3.2 Wires.** Fix k (below) and work modulo M^{2k}; a congruence is an equation with a quotient unknown. Z/M^{2k} = ∏_p Z/p^{2k}. A *Boolean wire* is e with e² ≡ e. Since Z/p^{2k} is local, e is 0 or 1 at each row. Boolean gates are ring operations, so any Boolean circuit can be evaluated in all rows at once.

**3.3 Each row knows its own name.** Take Boolean wires z₀,…,z_{n−1} with z_{n−1} ≡ 1 and P = Σ 2^j z_j ≡ 0 mod M. At row p the bits represent a multiple of p in [N/2, N). As p > N/2, this multiple is p. So the z_j are the binary digits of p, and P ≡ p mod p^{2k}.

**3.4 Sums over all rows (the main point).** Let G be a wire that at every row p is congruent mod p^{2k} to an integer g_p ≥ 0, and let w be a power of 2, 2^{O(n)}, with Σ g_p < 2^{w−1}. *We construct the integer Σ_p g_p.*

Put J = Nw, k = Jw. Take unknowns H, c, Y, τ with
 2H ≡ P^J − (P−2)^J, c ≡ G·H^w (mod M^{2k}),
 Y·P^k ≡ c·M^k (mod M^{2k}), 0 ≤ Y < M^k,
 (τ−1)M^k < 2^w Y ≤ τ M^k.

**Lemma 7.** Then τ = Σ_p g_p; and the unknowns exist.

*Proof.* Rows are odd, so at row p, H is η_p = (p^J − (p−2)^J)/2, an integer, and c is c_p = g_p η_p^w. The third congruence at p, divided by p^k, is Y ≡ c_p (M/p)^k mod p^k. By the Chinese remainder theorem
 Y ≡ Σ_p c_p (M/p)^k mod M^k.
The right side is an integer ≥ 0, equal to
 M^k Σ_p g_p (η_p/p^J)^w = M^k 2^{−w} Σ_p g_p (1 − (1−2/p)^J)^w,
which is less than M^k. So Y equals it. Hence 2^wY/M^k ≤ Σ g_p, and the defect is at most Σ_p g_p·w·e^{−2J/N} ≤ 2^w·w·e^{−2w} < 1. So Σ g_p = ⌈2^wY/M^k⌉ = τ. ∎

What happens here: the CRT only gives Σ_p (fractions with denominator p^k) modulo 1. The number g_p·2^{−w} is not such a fraction, but (1−(1−2x)^J)/2 is an *integral* polynomial in x without constant term, and at x = 1/p it is almost 1/2. This approximates 2^{−w} extremely closely by a fraction with denominator p^k whose numerator is a closed expression in p.

**3.5 Histograms.** If key(p) is a number whose binary digits are Boolean wires κ_j, and s is a Boolean wire, the wire G = s·∏_j (1 + κ_j(2^{h2^j} − 1)) is s·2^{h·key(p)} at row p. With 2^h > N, Lemma 7 produces the integer Σ_{p: s=1} 2^{h·key(p)}: in base 2^h, the list of how often each key occurs. Equating two such integers says that two multisets of exponentially many keys are equal.

## 4. Proof of Theorem 1

Reduce from SUCCINCT 3SAT (NEXP-complete): a circuit C maps c ∈ {0,1}^ν to a clause, with variables u₁,u₂,u₃ ∈ {0,1}^ν and signs; is the 3CNF with these 2^ν clauses and the variables {0,1}^ν satisfiable?

Let n = 8ν, h = n. The *index* c(p) of a row consists of the ν binary digits of p after the leading one. The rows of index c are the primes in an interval of length 2^{n−1−ν} at about 2^{n−1}. For ν ≥ ν₀ every index has a row (prime gaps are O(x^{5/8+ε}), Ingham). Smaller ν are padded.

Every row carries Boolean wires: its digits; a selector s; a wire evaluation of C at c(p), giving u_ℓ and signs; values v₁,v₂,v₃ satisfying the clause; a value a; and h digits of a number μ. Two sum conditions are imposed, through Lemma 7 with w the least power of two ≥ h·2^{ν+3}:

 (i) Σ_p s·2^{h c(p)} = Σ_{c<2^ν} 2^{hc} (the right side is O with O(2^h−1) = 2^{h2^ν}−1);
 (ii) Σ_p s·Σ_ℓ 2^{h(2u_ℓ+v_ℓ)} = Σ_p s·μ·2^{h(2c(p)+a)}.

There are fewer than 2^h rows, so (i) says: each index has exactly one selected row. Write a(c), μ(c) for the values in it. In (ii), left: the digit at position 2u+v (base 2^h) counts the occurrences of variable u with value v in the selected rows; it is at most 3·2^ν < 2^h. Right: position 2c+a receives at most one term, μ(c) < 2^h. Both expansions are carry-free, so the digits agree. So an occurrence of u with value v forces v = a(u), and the assignment a satisfies all clauses. Conversely, for a satisfying assignment let every row carry the honest values, select one row per index, and let μ(c) be the number of occurrences of variable c.

The system has polynomial size, all values in the honest solution have 2^{O(n)} bits (M has O(N) bits, k = Nw², w = 2^{O(n)}; quotients, Bézout coefficients and squares are no longer by more than a constant factor). Soundness used no size bound. Put K = 2^{Cn} and apply Lemma 6. ∎

**Corollary 2.** (a) SUCCINCT 3SAT is complete for NTIME(2^ℓ) with polynomial blow-up; apply the nondeterministic time hierarchy theorem. (b) For L ∈ NEXP use the usual succinct tableau, in which the circuit is D_ℓ(x, c), depending only on ℓ = |x|, with x as additional input wires set to constants. These constants are labels of pinned edges, so for each ℓ each bit of the pairing instance is a constant or a (possibly negated) bit of x. Polynomial-size ACC⁰ circuits for PAIR_r[K] would give them for all of NEXP, contradicting Williams. ∎

## 5. Proof of Theorem 4

For L ∈ NP, the Cook–Levin 3CNF for length ℓ has ℓ^{O(1)} clauses, and it is described by a circuit of size (log ℓ)^{O(1)}. Let the variables 0,…,ℓ−1 be the input bits. Use Section 4 with ν = O(log ℓ), and, with λ the Boolean wire for "c(p) < ℓ", add
 x = Σ_p s·λ·a·2^{c(p)},
again by Lemma 7. By (i) this says that the bits a(0),…,a(ℓ−1) are those of x. ∎

## 6. Proof of Theorem 3

*Upper bound.* By CRT, feasible mod Q iff for every prime p < 2^n (n bits) there is a solution in F_p (polynomially many bits).

*Hardness.* Let Ψ = ∀y ∈ {0,1}^ν ∃z φ(y,z), φ a 3CNF, n = 8ν, ν ≥ ν₀. Over Z/Q take Boolean wires e² = e: digits z_j, z_{n−1} = 1, Σ 2^j z_j = 0; the ν digits after the leading one are y; further wires z; and the equations of φ. For a prime p > 2^{n−1} the digits are those of p, as in 3.3. If Ψ fails at y₀, a prime whose digits start with 1y₀ gives unsolvability mod p. If Ψ holds, all p > 2^{n−1} are fine; and for p ≤ 2^{n−1} there is a multiple of p in [2^{n−1}, 2^n), whose digits give some y, and then z exists. Apply Lemma 6 over R = Z/Q. ∎

The same upper bound holds for every squarefree Q whose primes have polynomially many bits. So no such modulus, of however many bits, takes the modular problem above Π₂^p.

## 7. Proof of Theorem 5

In every slot impose the frame: e₁,e₂ with the values of T on basis triples. By the frame lemma of MultilinearPairingClassification, it may be taken standard. Registers: (u,1) in slot 1, (v,1) in slot 2, (1,w) in slot 3; T = uv + w. Pinning u or v to ±1 gives w = c ∓ u, hence copies between slots, negation and successor. The label 0 gives w = −uv, multiplication. For addition use J. Robinson's identity: for Z ≠ 0, X+Y = Z iff (XZ+1)(YZ+1) = Z²(XY+1)+1. Apply it to X = 3x+1, Y = 3y+1, Z = 3z+2: then Z ≠ 0 always, and X+Y = Z iff x+y = z. Bit lengths grow by a constant factor. ∎

## 8. One prime, large exponent

For p^k with k in binary only "NP-hard, in NEXP" is shown here. The method of Section 3 does not apply: one prime is one row, and there is no order. The exponent at which a solution stops lifting can be exponential in the size of the system: x₀ = p, x_{i+1} = x_i² (i < s), x_s = 0 is solvable mod p^k exactly for k ≤ 2^s.

## ESTABLISHED

- PROVED: Theorems 1, 3, 4, 5, Lemmas 6, 7.
- PROVED, using the nondeterministic time hierarchy and Williams' NEXP ⊄ ACC⁰: Corollary 2.
- Two web searches and a search of the repository index did not turn up these statements. The literature on Diophantine complexity (Adleman–Manders and successors) was not read; no novelty claim.

## KILLED

- Direct use of the DPRM theorem: bounded universal quantifiers over N rows, with row values as large as the global integers, need N'! with N' exceeding those integers. With 2^n-bit entries this only gives NP-hardness.
- Bounding base-B digits of an exponentially long number (masking) through binomial coefficients: needs 2^x for a 2^n-bit x.
- Linking rows 1+uA by divisors of ∏(1+uA) and grand products modulo large numbers: the factors 1+uA need not be prime, and their partial factors break soundness.

## SURVIVES (open)

- p^k with k in binary: between NP-hard and NEXP.
- Nonsplit 2×2×2 cubes with a bit budget.

## NEXT

- The smallest exponent e such that NTIME(T) is captured with T^{e+o(1)}-bit witnesses. No attempt was made to optimise Section 3.
- Replace the Boolean wires by boundedly many wires with range checks ∏_{j<U}(y−j) ≡ 0, as a route to fewer unknowns.

## Weakest steps

1. Lemma 7: everything rests on it. Check that Y is determined modulo M^k (after dividing by p^k) and that the sum is below M^k.
2. Primes in every index interval is quoted (Ingham); ν₀ is not computed.
3. Corollary 2(b): that the standard succinct tableau makes the reduction a projection for each length.
4. In Theorem 5 the frame lemma, and in the table the r = 2 bound, are quoted from earlier packages.
