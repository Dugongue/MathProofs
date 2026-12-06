# NP = D over F_q[t]: short solutions over polynomial rings, over Q, and in pairings

> **Status.** Informal written proofs, self-checked, for review. Not formalized. The novelty search was light.

*Yu* is J. Yu, "A fixed Diophantine verifier for native binary bitwise inclusion", hexagon 2612.00279v1, which claims NP = D over Z (the question of Adleman and Manders, 1976). *BB* is Bhargava–Burungale, arXiv 2611.16130v2 (Z is Diophantine in Q).

Let R be a ring with a notion of length: bits over Z and Q, degree over F_q[t]. Call L ⊆ R **honestly Diophantine over R** if there are a fixed polynomial F over R and a polynomial p such that, for every x,

- if x ∈ L, then F(x,w) = 0 has a solution w in R of length at most p(length x);
- if x ∉ L, then F(x,w) = 0 has no solution in R **of any length**.

Such sets are in NP. "NP = D over R" means that, conversely, every NP set is honestly Diophantine.

## 1. Results

**Theorem 1. PROVED (does not use Yu).** NP = D over F_q[t] for every odd prime power q.

**Theorem 2. PROVED (does not use Yu).** For q odd, the graph {(c, b, c∘b)} of composition of polynomials is honestly Diophantine over F_q[t].

**Corollary 3. PROVED.** Let q be odd. For every NP set L ⊆ F_q[t] there is one fixed bipartite graph, with all edge labels but one fixed, such that for every f: putting f on the remaining edge, vectors in F_q[t]^3 with the prescribed dot products along the edges exist if and only if f ∈ L; and then they exist with degrees polynomial in deg f. (Over Z the same holds given Yu, with an integer label and poly-bit vectors.)

**Theorem 4. PROVED (about the formula in BB).** The definition of Z in Q in BB's Theorem A is not honest. For infinitely many integers Q, every rational witness that Q is an integer has at least Q^24 bits, which is exponential in the length of Q.

**Theorem 5.** (a) PROVED given Yu: NP = D over Q, for sets of rationals, holds **if and only if** Z is honestly Diophantine in Q. (b) PROVED given Yu: NP = D over Z[1/N] for every N ≥ 1.

NP = D over Q itself remains **open** here.

## 2. Tools over A = F_q[t]

Let q = p^e be odd, K = F_q(t), ε a nonsquare of F_q, ζ a generator of F_q^*. "And": f = g = 0 iff f² − εg² = 0. "Or": product. Nonzero: z ≠ 0 iff za = (tb − 1)((t−1)c − 1) is solvable. (Write z = t^k z₁ with t ∤ z₁; z₁ divides some tb−1, and t^k some (t−1)c−1.)

**Lemma 6 (degrees).** LT(r,g): for h = g or h = g+1 there are Z ≠ 0, X, Y, U in A with

Z²(h² − εt r²) = X² − εY² − tU².

For g nonconstant this holds iff deg r < deg g, and then with X, Y, Z, U of degree O(deg g). If g is constant, LT(1,g) fails.

*Proof.* Rewrite it as Z²h² = (X² − εY²) − t(U² − ε(Zr)²). Since u² − εv² is anisotropic over F_q, the two parts on the right have degrees 2max(deg X, deg Y) and 1 + 2max(deg U, deg Zr). One is even and one odd, so nothing cancels. Hence 2deg(Zh) ≥ 1 + 2deg(Zr), that is deg r < deg h.

Conversely let deg r < deg g, g nonconstant. Choose h ∈ {g, g+1} with h(0) ≠ 0. Put c = h² − εt r². At t = 0 and at t = ∞, c is a nonzero local square, so ⟨1, −ε, −t, −c⟩ contains ⟨1,−1⟩ and is isotropic there. At all other places ⟨1, −ε, −t⟩ has unit entries, so it is isotropic. By Hasse–Minkowski the form is isotropic over K. A zero has Z ≠ 0, because ⟨1, −ε, −t⟩ is anisotropic at ∞. Prestel (J. reine angew. Math. 378, 1987) bounds the least zero by a constant times the degree of the coefficients. ∎

**Lemma 7 (powers).** Let k be a finite field of characteristic p, and z ∈ k[s] with z′ a nonzero constant. For y ∈ k[s] the following are equivalent:

- y = z^{p^r} for some r ≥ 0;
- y − z = u^p − u for some u ∈ k[s], and for each c ∈ F_p, y + c ≠ 0 and 1/(y+c) − 1/(z+c) = v^p − v for some v ∈ k(s).

In the first case u and v can be chosen of degree O(deg y).

*Proof.* If y = z^{p^r}, take u = Σ_{i<r} z^{p^i} and v = Σ_{i<r} (z+c)^{−p^i}.

Conversely, a function v^p − v has only poles of order divisible by p. Each z + c has only simple zeros. At a zero of z + c, therefore, y + c also vanishes; and either (*matched*) its zero is simple and 1/(y+c) − 1/(z+c) is regular there, or the zero of y + c has order divisible by p. At any other zero of y + c the order is also divisible by p. In particular y is not constant: every z + c has a zero, so y would equal −c for all c ∈ F_p.

*Case y′ = 0.* Then y = y₁^p. The conditions hold for y₁, with u − y₁ and v − 1/(y₁+c). Use induction on the degree.

*Case y′ ≠ 0.* Let d = deg y, d₀ = deg z, and let s be the number of matched points, for all c together. A zero of y + c of order k divisible by p is a zero of y′ of order at least k. So the orders of the unmatched zeros add up to at most d − 1. Counting all zeros of all y + c gives s ≥ pd − (d−1) ≥ (p−1)d + 1. The pd₀ zeros of all z + c are zeros of the y + c, so s ≥ pd₀ − (d−1)/p. At a matched point y − z vanishes at least doubly, because (z−y)/((y+c)(z+c)) is regular. If y ≠ z, then 2s ≤ max(d, d₀). If d ≥ d₀ this contradicts the first bound, and if d < d₀ the second. So y = z. ∎

Write Pow(z,y) for the second condition (denominators cleared).

**Lemma 8 (Frobenius).** The relation "T = t^P and y = f^P for some P = q^j, j ≥ 0" between f, T, y ∈ A is honestly Diophantine, with auxiliary degrees O(P(1 + deg f)).

*Proof.* Require Pow(t,T), Pow(f^p + t, w), Pow(f^p + 2t, w′), w′ = w + T and y^p = w − T. By Lemma 7, T = t^{P₁}, w = (f^p+t)^{P₂}, w′ = (f^p+2t)^{P₃} with powers P_i of p. Let P be the least of them. Take P-th roots in w′ = w + T and differentiate: 2[P₃=P] = [P₂=P] + [P₁=P] in F_p. Not all brackets are 0 and p is odd, so all are 1. Hence y^p = (f^p+t)^P − t^P = f^{pP}. To force P to be a power of q, require the same relation with (f,y) replaced by (ζ,ζ): it says ζ^P = ζ. ∎

Such a T is called a *scale*. For a scale T = t^P, f^P = f(T).

**Proof of Theorem 2.** y = c∘b iff there are scales T₁ = t^{P₁}, T = t^P with

LT(b,T₁), LT(T₁,T), LT(c(T₁),T), LT(y,T), and T − b divides y − c(T),

where c(T₁), c(T) are given by Lemma 8. Indeed deg(c∘b) = deg c · deg b < P (if c is constant this is clear). T − b divides c(T) − c(b). So y and c∘b have degree < P = deg(T − b) and are congruent modulo T − b, hence equal. Conversely scales exist with degrees at most a constant factor above what is needed. ∎

**Lemma 9 (a sparse scale).** The set of polynomials t^{q^m}, m = p^r, r ≥ 0, is honestly Diophantine over A.

*Proof.* The F_q-linear polynomials Σ g_i t^{q^i} (g_i ∈ F_q), under + and ∘, form a ring isomorphic to F_q[φ], φ = t^q. A polynomial G is F_q-linear iff G∘(ζt) = ζG and G∘(t+X) = G + G∘X for some scale X of degree above deg G. (The last identity, in two variables of degrees < deg X, then holds for X independent.) Now impose the condition Pow(φ, T) of Lemma 7 **inside this ring**, products being compositions. It says T = φ^{p^r} = t^{q^m}. The elements used have φ-degree O(m), so degree q^{O(m)}, polynomial in q^m. ∎

## 3. Proof of Theorem 1

**The field.** Given the input f ∈ A, take T = t^N, N = q^m, m = p^r, as in Lemma 9, with LT(f,T). Let D = T∘⋯∘T − t (p factors), so D = t^M − t with M = N^p. The roots of D are the elements of 𝔽 = F_M. Let B be a nonconstant divisor of T − t − 1 (nonconstant: LT(1,B)).

A root ρ of B satisfies ρ^N = ρ + 1. Let Frob be x ↦ x^q. Then Frob^m ρ ≠ ρ and Frob^{pm} ρ = ρ. So the degree of ρ over F_q divides pm but not m. Since m is a power of p, it is pm: **F_q(ρ) = 𝔽**.

**Rows.** The unknowns are polynomials X₁,…,X_k, σ ∈ A, called *fields*. The *row* α ∈ 𝔽 carries the values X_i(α), σ(α) ∈ 𝔽. An F_q-polynomial identity between

 t, X_i, X_i∘σ, X_i∘X_j, f∘X_i

holds at every row iff it holds modulo D. By Theorem 2 finitely many such identities form an honest Diophantine condition. So each row α may refer to its own address α, to the values at its successor row σ(α), to the values at any row whose address it stores, and to the value of the input polynomial f at any element it stores.

**The program.** A program has finitely many states (coded by fields with X^q = X), finitely many registers with values in 𝔽, and finitely many stacks of symbols from a finite alphabet. It may compare registers, do field operations, evaluate f at a register, and make guesses. Stacks are linked lists of rows: a field "top" holds the address of a row. A push at row α makes top(σ(α)) = α, where row α stores the new symbol and the old top. A pop makes top(σ(α)) = top(top(α)). The address ρ of the start row, kept in a register, means "empty". (No push is made at the start row.)

Impose modulo D: each row is in the state "accept", or the row and its successor are related by a legal step. Inequalities u ≠ v use an auxiliary field g with g(u−v) = 1. Impose modulo B: the row is in the start state, its register ρ and all its tops equal its own address (the polynomial t).

**Lemma 10 (soundness).** If every computation of the program from the start configuration at ρ halts, then any solution yields an accepting computation.

*Proof.* Let r₀ = ρ be a root of B and r_{i+1} = σ(r_i), as long as r_i is not in the accept state. While r₀,…,r_i are distinct, tops point to earlier rows, so each row unfolds to a genuine configuration, and consecutive ones are related by legal steps. If r_i = r_l, l < i, is the first repetition, the configurations at l,…,i−1 form a cycle of legal steps, giving a computation that never halts. So there is no repetition. As 𝔽 is finite, the sequence reaches the accept state. ∎

**The program for L ∈ NP**, L decided by a nondeterministic machine in time O(n^a).

1. Put y = ρ and repeat y ← y^q until y = ρ + 1. This takes exactly m steps: if Frob^j ρ = ρ+1 with j ≥ 1, then Frob^{pj}ρ = ρ, so pm | pj. Count the steps and write N = q^m on a stack.
2. Guess w₀,…,w_{N−1} ∈ F_q and store them.
3. Guess g ∈ 𝔽. Check that g^i ≠ 1 for 1 ≤ i < N, and for 0 ≤ i < N check by Horner's rule that f(g^i) = Σ_j w_j g^{ij}.
4. Run the machine for L on w₀,…,w_{N−1}, with the zeros at the end removed.

Every computation halts. After step 3, f and Σ w_j t^j have degree < N (for f by LT(f,T)) and agree at N distinct points, so w is the coefficient word of f. By Lemma 10, any solution gives f ∈ L. No bound on the degrees of the unknowns was used.

**Completeness.** Let f ∈ L, n = 2 + deg f. Choose N = q^{p^r} ≥ n^a, N > deg f, N at least a constant, and N polynomial in n. (Consecutive values of q^{p^r} are p-th powers of each other.) Take an accepting computation; in step 3, g generates 𝔽^*. It has τ = O(N²m²) steps. The elements of 𝔽 outside F_N have degree exactly pm, since pm is a power of p. They form (N^p − N)/(pm) Frobenius orbits, more than τ + 1 for N large, as p ≥ 3. Choose r₀ a root of T − t − 1 and r₁,…,r_τ in other, distinct orbits. Put the configurations in these rows; extend to conjugates by X(r^q) = X(r)^q; in all remaining rows let everything be 0, which codes "accept". All conditions have coefficients in F_q, so they hold at the conjugate rows also. A function 𝔽 → 𝔽 commuting with Frobenius is given by a polynomial of degree < M over F_q. Take B to be the minimal polynomial of r₀. All degrees are polynomial in N, so in n. ∎

*Remark.* That c.e. sets are Diophantine over F_q[t] is due to Denef and Demeyer (Invent. Math. 170, 2007). New here is the length of the witnesses. Compared with Z: the Frobenius map gives f(t^P) = f^P for free. This replaces both exponentiation and the packing theorem.

**Proof of Corollary 3.** Write F as a system of equations x+y = z, xy = z, x = constant, with x = f for the input. The gadgets of [bit-bounded pairings](../BitBoundedPairings/README.md), Lemma 6, work over every commutative ring. They use a fixed graph, labels 0, ±1, and pinned coordinates carrying the constants (t, elements of F_q) and f. Every entry in the solution is 0, ±1, a constant, or ± a value of the system. ∎

## 4. Q

**Proof of Theorem 4.** BB's Theorem A: an integer Q is certified by u, a, b, s, t, z ∈ Q where, among other conditions, [a,b] contains an integer and Q, b − a < C₀^{−Num(u)^24} (C₀ ≥ 2), a + b√13 is the y-coordinate of a point P′ of E: y² = x³ − d²x over F = Q(√13), d = (1+√13)/2, and M(16Q+8) divides Num(u). (The last is derived in their Section 6. M(x) is the product of the primes > 25 dividing (x²−1)(x²−9)(x²−25) to an odd positive power.)

*Suppose a ≠ b.* Then b − a is a positive rational below C₀^{−Num(u)^24}, so the denominators of a and b have together at least Num(u)^24 bits.

*Suppose a = b.* Then a = b = Q and y(P′) = 2dQ. With x = dξ, this and its conjugate give points over F on the curve d(ξ³−ξ) = 4τ² = d′(ξ′³−ξ′), τ = Q. Each factor is a triple cover of the τ-line, totally ramified at ∞, with four simple branch points τ² = ±d/(6√3), respectively τ² = ±d′/(6√3). These sets are disjoint because d′ ≠ ±d. So the two cubic function fields differ, and the fibre product is irreducible. Its normalisation has degree 9; ramification contributes 6 at ∞ and 3 at each of 8 points; 2g − 2 = −18 + 30, g = 7. By Faltings this occurs for finitely many Q.

Finally let 16Q + 7 = ℓ be one of infinitely many primes (Dirichlet), ℓ > 25. With x = 16Q+8 we have x − 1 = ℓ, and ℓ divides none of x+1, x±3, x±5. So ℓ | M(16Q+8) | Num(u), and the witness has at least ℓ^24 > Q^24 bits. ∎

The formula is therefore useless for NP = D over Q, even if long witnesses are cut off from outside. Theorem 4 concerns this formula, not all definitions of Z in Q. A second source of length, the index model n ↦ nP₀ with heights of order n², is not even needed.

**Proof of Theorem 5(a).** If NP = D over Q, then Z, as a set of fractions, is in P and so honestly Diophantine. Conversely let Z be honestly Diophantine in Q and L ⊆ Q in NP. The pairs (m,n), n ≥ 1, with m/n ∈ L form an NP set. By Yu they are the projection of the integer zeros of a polynomial, sound for all lengths, with short witnesses. Quantify over rationals, require each variable to be in Z, and add nx = m. ∎

**Proof of Theorem 5(b).** It suffices that Z is honestly Diophantine in Z[1/N], and for that: for each prime ℓ | N there is an honestly Diophantine set S with Z ⊆ S ⊆ Z_(ℓ) ∩ Q over Q. (Rationals are fractions of elements of Z[1/N], with nonzero denominator d expressed by a four-square condition on d² − 1 after multiplying d by a power of N.)

Let (α,β) be a rational quaternion algebra ramified exactly at ℓ and one other prime ℓ′. Let S₀ be the set of traces s of elements of norm 1, that is (s/2)² − αX² − βY² + αβW² = 1. At a ramified prime, elements of norm 1 are integral, so S₀ ⊆ Z_(ℓ). A rational s is in S₀ as soon as s² − 4 is a nonsquare in Q_ℓ and in Q_{ℓ′}. This holds for all integers s in one class s₀ mod m: at an odd prime take s = 2 + (prime), so s² − 4 has valuation 1; at 2 take s ≡ 4 mod 32, so s² − 4 is 4 times a unit ≡ 3 mod 8. Put S = ∪_{j<m} (j + S₀). The witnesses X, Y, W come from a zero of a quaternary quadratic form; the ternary part is anisotropic at ℓ, so the last coordinate is nonzero; by Cassels' bound there is a zero of polynomially many bits. ∎

## 5. Dictionary for the pairing and lens problems

| problem, input in one label or value | fixed instances with short solutions capture |
|---|---|
| dot products, rank 3, over F_q[t], q odd | exactly NP (Corollary 3) |
| dot products, rank ≥ 3, over Z; split 2×2×2 cube | exactly NP, given Yu |
| lens equation 1/x+1/y = 1/z with y = x+1, input as values | **less than NP, unconditionally** |

For the second row, the reductions (frames, pins, gates, and J. Robinson's identity for the cube) lengthen solutions by a constant factor only. For the third, [the lens equation with successor](../LensEquationAndSuccessor/README.md), Theorem 5, shows that such systems define only NP relations, but not even x < y. There the input must be put into the shape of the system.

## ESTABLISHED

- PROVED: Theorems 1, 2, 4; Corollary 3 over F_q[t]; Lemmas 6–10. Uses Hasse–Minkowski and Prestel's bound (read only as quoted in later papers), and Faltings for Theorem 4.
- PROVED given Yu: Theorem 5, and Corollary 3 over Z.
- Novelty: two web searches (Diophantine complexity over F_q[t]; Demeyer's theorem with short witnesses) and the repository index showed no earlier NP = D over F_q[t]. Not a thorough search.

## KILLED

- BB's formula as a route to NP = D over Q (Theorem 4).
- Yu's readout over Q with integrality imposed only at the rows: the conditions at the rows and the real inequality are independent, by weak approximation.
- Frobenius and length cut-offs as a way to force polynomials inside F_q(t): they only force denominators to be high powers.

## SURVIVES (open)

- Is Z honestly Diophantine in Q? Equivalently (given Yu), is NP = D over Q?
- F_q(t); F_q[t] with q even; rings of integers O_K. The known proofs for O_K represent an integer x by an x-th multiple or power, so they do not give short witnesses as they stand.

## NEXT

- q even: replace Lemma 6 by the norm form of a quaternion algebra in characteristic 2, and the synchronisation in Lemma 8. Lemma 7 already holds for p = 2.
- O_K: idempotents modulo a D whose primes have degree one or are inert, to avoid certifying x by its index.
- A small exponent in Theorem 1.

## Weakest steps

1. Lemma 7, the count of matched zeros: everything over F_q[t] rests on it.
2. Lemma 10: that row constraints imposed on all of 𝔽 cannot be satisfied by a cycle.
3. Lemma 9: Lemma 7 applied in the ring of F_q-linear polynomials.
4. Theorem 4 uses BB's Section 6 for M(16Q+8) | Num(u), and the genus computation.
5. In Section 5, row two, the frame lemmas are quoted from earlier packages.
