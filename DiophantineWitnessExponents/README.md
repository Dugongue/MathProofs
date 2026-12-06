# Fixed equations and fixed pairing graphs: witness exponents, and the ladder P, factoring, NP, NEXP, c.e.

> **Status.** Informal written proofs, self-checked, for review. Not formalized. No novelty claim.

"Given Yu" means: assuming NP = D in the strong form of J. Yu, *A fixed Diophantine verifier for native binary bitwise inclusion* (hexagon 2612.00279): every NP set S of naturals has a polynomial F with integer coefficients such that x ∈ S has a zero of F(x,·) of polynomially many bits, and x ∉ S has no integer zero at all.

## 1. Results

Let ℓ(x) be the bit length of x. A *Diophantine definition* of S ⊆ N is a polynomial F over Z with x ∈ S ⟺ ∃w ∈ Z^r F(x,w) = 0. It has *witness exponent* a if every x ∈ S has a zero of total length O(ℓ(x)^a). Put

 e(S) = inf of the a ≥ 0 for which some Diophantine definition of S has witness exponent a (∞ if there is none).

**Theorem 1 (gap).** For every Diophantine S, e(S) ∈ {0} ∪ [1,∞]. Moreover e(S) = 0 exactly when S is finite or S = N.

**Theorem 2 (division).** If 1 < e(S) < ∞ and s ∈ [1, e(S)] is a dyadic rational, some S' has e(S') = e(S)/s.

**Theorem 3 (no gap above 1; given Yu).** The finite witness exponents are dense in [1,∞). So for all real 1 ≤ a < b there is a Diophantine set with definition F of witness exponent b, such that *no* definition of the same set has witness exponent a.

Theorems 1 and 2 do not use NP = D. Theorem 2 uses the rational points of the curve y² + y = x³ − x, the device in Yu's appendix, as a machine that does arithmetic on *lengths*.

**Theorem 4 (fixed graphs).** For every r ≥ 3, Theorems 1–3 hold with the same e(S) for rank-r pairings: fixed bipartite graphs with edge labels 0, ±1, x, solvable in Z^r exactly when x ∈ S; the length is the maximum bit length of an entry.

Next we fix the graph, let the labels be the input (in binary), and vary the ring or the budget.

| vectors over | upper bound, every fixed graph | some fixed graph |
|---|---|---|
| Z/p^k, p fixed, **k in binary** | **P** (Theorem 5) | |
| Z/Q, Q = product of the primes < B, B in binary | **P^FACTORING, under GRH** (Theorem 6) | FACTORING-hard in every rank ≥ 1; in rank 1, the path with labels 1, x, 1 |
| Z, at most K bits, K unary | NP | NP-complete (given Yu) |
| Z, at most K bits, K binary | NEXP | NEXP-complete (given Yu) |
| Z | c.e. | c.e.-complete |

With the graph in the input, rows 2–5 are Π₂^p-complete, NP-complete, NEXP-complete and c.e.-complete (rank ≥ 3), and row 1 is between NP-hard and NEXP. So fixing the graph lowers the modular rows and (given Yu) does not lower the integral ones. Row 2 is in BQP under GRH, so it falls to P if P = BQP.

**Theorem 7 (given Yu).** In the last three rows a single graph, with a single label u, is complete for all three. For this graph:
(a) {u : vectors with entries of at most 2^{ℓ(u)} bits exist} is not in NTIME(2^{δn}) for some δ > 0; in particular it is not in NP;
(b) for some c, {u : vectors with entries of at most 2^{(log ℓ(u))^c} bits exist} has no polynomial-size ACC⁰ circuits.

Given NP = D, Theorem 7 is routine.

## 2. Proof of Theorem 1

Write F(x,w) = Σ_{i≤d} F_i(w) x^i and let F(x,w) = 0. If all F_i(w) vanish, F(x',w) = 0 for every x', so S = N. Otherwise Cauchy's bound gives x ≤ 1 + max|F_i(w)|, so ℓ(x) ≤ c_F·(total length of w). If S is infinite and S ≠ N, the second case holds for every x ∈ S, and the witness exponent is at least 1. Finite sets and N have definitions with witnesses of bounded length. ∎

## 3. Arithmetic on lengths

Let E: y² + y = x³ − x and P = (0,0). E(Q) = ZP is infinite cyclic. Write h(Q) = log₂ H(x(Q)), with h(O) = 0. Then |h(jP) − κj²| ≤ 4 with 1/20 < κ < 1/10 (Yu, Lemma A.2 and its proof). L(V) means log₂ V. Constants in O, Θ are absolute, or depend on s only.

The conditions below are systems of polynomial equations with a bounded number of unknowns: points are reduced fractions (Bézout), inequalities use four squares, and addition on E is a finite case distinction. The y-coordinates have O(1 + h(Q)) bits, and all auxiliary unknowns can be chosen with O(1 + the heights involved) bits. Let V be at least a suitable constant.

- **SQUARE.** Q with V·H(Q) ≤ H(Q+P) ≤ V²·H(Q). Then Q = jP with j = Θ(L(V)), j > 0 (Yu, Lemma A.2). Output H(Q), of length **Θ(L(V)²)**.
- **ROOT.** Q with H(Q) ≤ V < H(Q+P). Let Q = jP. Then κ(j+1)² ≥ L(V) − 4, so |j| is large. If j < 0, then h(Q+P) − h(Q) ≤ κ(2j+1) + 8 < 0, a contradiction. So j > 0 and j = Θ(L(V)^{1/2}). Output ⌈H(Q+P)/H(Q)⌉, of length κ(2j+1) + O(1) = **Θ(L(V)^{1/2})**. Such a Q exists, since h(0·P) = 0 and h(jP) → ∞.
- **PRODUCT.** For V₁, V₂ take Q₁ = j₁P, Q₂ = j₂P as in SQUARE. Output ⌈H(Q₁+Q₂)/(H(Q₁)H(Q₂))⌉. Since h(Q₁+Q₂) − h(Q₁) − h(Q₂) = 2κj₁j₂ + O(1), its length is **Θ(L(V₁)L(V₂))**. The unknowns have O(L(V₁)² + L(V₂)²) bits.

**Lemma 8.** For every dyadic rational s > 0 there are a polynomial system R_s(V, Z, unknowns) and a constant V_s such that for V ≥ V_s:
(i) if R_s(V,Z) is solvable over Z, then L(Z) = Θ(L(V)^s), and there is a solution of total length O(L(V)^{max(1,s)});
(ii) some Z makes it solvable.

*Proof.* Write s = 2^J s' with J ≥ 0, s' ≤ 1/4, and s' = Σ_u 2^{−i_u} with distinct i_u ≥ 2. Apply ROOT i_u times to V: lengths Θ(L^{2^{−i_u}}), unknowns of O(L) bits. Multiply these numbers with PRODUCT: both exponents are always ≤ 1/4, so the unknowns have O(L^{1/2}) bits. This gives length Θ(L^{s'}). Apply SQUARE J times; each uses a number of bits linear in the length of its output, at most O(L^s). Every block bounds the heights of all its points for every integral solution, so (i) holds for all solutions after choosing the auxiliary unknowns short. ∎

## 4. Proof of Theorem 2

Put ⟨x,z⟩ = (x+z)² + x; it is injective on N² since (x+z)² ≤ ⟨x,z⟩ < (x+z+1)². Let β = e(S) and

 S' = {⟨x,z⟩ : x ∈ S, x ≥ V_s, and z ≥ Z for some Z with R_s(x,Z)}.

S' is Diophantine. For y = ⟨x,z⟩ ∈ S' we have ℓ(x)^s = O(ℓ(y)) and ℓ(z) ≤ ℓ(y).

*e(S') ≤ β/s.* For b > β the witnesses have length O(ℓ(x)^b + ℓ(x)^{max(1,s)} + ℓ(y)) = O(ℓ(y)^{b/s}), as b/s > 1.

*e(S') ≥ β/s.* S is infinite and S ≠ N, so the same holds for S'. Let G define S' with witness exponent a. By Theorem 1, a ≥ 1. For x ≥ V_s: x ∈ S ⟺ ∃z ≥ 0 ∃w G(⟨x,z⟩, w) = 0. Here "⇐" is injectivity of the pairing. For "⇒" take z = Z from Lemma 8; then ℓ(⟨x,z⟩) = O(ℓ(x)^s), and the witnesses have length O(ℓ(x)^{as}). The finitely many smaller elements of S are added by a disjunction. Hence β ≤ as. ∎

## 5. Proof of Theorem 3

If S has a definition with witness exponent k ≥ 1, then S ∈ NTIME(n^{3k}): guess the witness and evaluate the fixed polynomial. By the nondeterministic time hierarchy there is, for every k, a set S ∈ NP ∖ NTIME(n^{3k}). So e(S) ≥ k. By Yu, e(S) < ∞. By Theorem 2 the exponents e(S)/s, s dyadic in [1, e(S)], occur; they are dense in [1, e(S)]. Let k → ∞. For the last sentence choose S with a < e(S) < b. ∎

Without Yu this still shows: any Diophantine set with 1 < e(S) < ∞ makes the exponents dense in [1, e(S)].

## 6. Proof of Theorem 4

A definition F becomes a system of equations u+v = w, uv = w, u = 1 in the unknowns, x and boundedly many intermediate values. The reduction of [bit-bounded pairings](../BitBoundedPairings/README.md) (a frame p_i·q_j = δ_ij, and gadgets for sum and product) turns it into a fixed graph with labels 0, ±1, x. It is solvable in Z^r iff F(x,·) has a zero, and then with entries 0, ±1 or ± values of variables. Conversely a fixed graph is a fixed polynomial system in x and the entries; take the sum of squares. Both directions change lengths by a constant factor. ∎

## 7. One prime, exponent in binary

**Theorem 5.** Fix a prime p and polynomials F_i(x,w) over Z, x = (x₁,…,x_a). Given x ∈ Z^a and k, both in binary, it is decidable in polynomial time whether F_i(x,w) ≡ 0 mod p^k (all i) has a solution w.

*Proof.* Equivalently, with π = p^k: ∃w with entries in Z_p such that all F_i(x,w)/π lie in Z_p. This is a fixed first-order formula φ(x,π) over Q_p. By Macintyre's theorem it is equivalent to a fixed Boolean combination of conditions g(x,π) = 0 and "g(x,π) is an n-th power in Q_p", with g over Z.

Write g(x,p^k) = Σ_{j≤d} G_j(x) p^{kj}. The integers G_j(x) have at most Λ = poly(ℓ(x)) bits. Let c = 2v_p(n)+1. If k ≤ Λ + c, write the number out; n-th powers are recognised from the valuation mod n and the unit part mod p^c. If k > Λ + c and not all G_j(x) vanish, let j be least with G_j(x) ≠ 0. Then g(x,p^k) = p^{kj}(G_j(x) + p^k·integer) is not 0, and v_p(G_j(x)) ≤ Λ, so it equals p^{kj}G_j(x) times an element of 1 + p^cZ_p. That element is an n-th power. So test p^{kj}G_j(x): its valuation kj + v_p(G_j(x)) modulo n, and the unit part of G_j(x) modulo p^c. ∎

When the graph is part of the input, the problem reduces in polynomial time to solvability of polynomial systems over Z_p: add y₀ = p, y_{i+1} = y_i², build π = p^k, and write F_i(x,w) = πz_i. Its complexity stays open. Theorem 5 says that hardness can only come from the size of the graph.

## 8. All primes below B

**Theorem 6 (GRH for Dedekind zeta functions).** Fix polynomials F_i(x,w) over Z. Given x ∈ Z^a and B in binary, deciding whether F_i(x,w) ≡ 0 is solvable modulo **every** prime below B is in P^FACTORING. Unconditionally it is in coNP.

*Proof.* (1) *One unknown.* By Ax, two pseudofinite fields of characteristic 0 are elementarily equivalent over tuples a₁, a₂ as soon as the relative algebraic closures of Q(a₁), Q(a₂) in them are isomorphic with a₁ ↦ a₂; and this holds if the same polynomials h(a,t), h over Z, have a root. By compactness there are h₁,…,h_m ∈ Z[x,t] such that for all but finitely many primes p and all x ∈ F_p^a, solvability of the system is a fixed Boolean combination of the statements "h_i(x,t) has a root in F_p". For a given p this is decided in time poly(log p) by gcd(t^p − t, h_i(x,t)). The finitely many exceptional primes are tested directly. This gives coNP.

(2) *The bad primes.* Let x be given, n the input length, g_i(t) = h_i(x,t) ∈ Z[t]. A zero g_i always has roots. For each other g_i take its leading coefficient (the constant itself, if g_i is constant) and the discriminant of its squarefree part, with the leading coefficient of that part. Let N be the product of these and of the exceptional primes. N is a nonzero integer of poly(n) bits, computable in polynomial time. For p ∤ N, whether g_i has a root mod p depends only on the Frobenius class of p in Gal(K/Q), K the splitting field of all nonzero g_i. The degree of K is bounded, and its discriminant has poly(n) bits.

(3) *Small primes suffice.* By the effective Chebotarev theorem under GRH (Lagarias–Odlyzko) every class contains more primes up to y = n^C than N has prime factors. So every Frobenius class of a prime p ∤ N is also that of some p' ≤ y with p' ∤ N. Test all primes below min(B, y), then factor N and test its prime factors below B. If a prime p < B fails and p ∤ N, p > y, then p' ≤ y < B fails too. ∎

**Hardness.** Take a path b — a — c — d with labels ab = 1, ac = x, cd = 1 in rank 1. Modulo p it says that a and c are units with product x. So it is solvable modulo all primes < B iff x has no prime factor < B, and binary search on B factors x. In rank r > 1 add a frame p_i·q_j = δ_ij and use it to pin the other coordinates of a, b, c, d to 0. (Without the frame the path alone is always solvable in rank r > 1.)

So for a fixed graph the question "are there local obstructions below B?" is no harder than factoring and can be as hard. The reason: generic obstructions show up at tiny primes (Chebotarev); all others sit at primes dividing a discriminant, which must be found.

## 9. Proof of Theorem 7 (given Yu)

Let L₀ be the set of pairs (u,z) such that u codes a nondeterministic machine with an input, accepting within ℓ(z) steps. L₀ ∈ NP. Let F₀(u,z,w) be Yu's polynomial for it, and regard z as another unknown. If u is accepted in t steps, F₀(u,·) has a zero of at most (ℓ(u)+t)^C bits; if u is never accepted, it has no zero. Let Γ be the pairing graph of F₀, with label u (Section 6); its entries have at most C'(ℓ(u)+t)^C bits. For L ∈ NTIME(T) map the input to u = (machine, input) and K = C'(ℓ(u)+T)^C. With K in unary, in binary, and without K this proves the three completeness statements.

(a) u has length n + O(1). For small δ > 0, NTIME(2^{2δn}) is reduced to the set in (a), since C'(ℓ(u)+2^{2δn})^C ≤ 2^{ℓ(u)} for large n. Apply the nondeterministic time hierarchy. (b) For fixed n the bits of u are constants or bits of the input, so ACC⁰ circuits would transfer to NTIME(2^{(log n)^{c'}}), contradicting Murray and Williams for a suitable c'. Choose c > c'. ∎

## ESTABLISHED

- PROVED (no NP = D): Theorems 1, 2, 5, Lemma 8; Theorem 4 for Theorems 1 and 2; the hardness in Section 8.
- PROVED under GRH: Theorem 6 (coNP unconditionally).
- PROVED given Yu: Theorems 3, 7.
- A few web searches did not turn up these statements. Adleman–Manders, Pollett and Chistov's papers on p-adic solvability were not read. No novelty claim.

## KILLED

- Alternation, majority, reachability (PH, PP, PSPACE) for fixed polynomials: immediate from NP = D.
- A uniform bound on the number of unknowns and the degree for all of NP: immediate from a universal polynomial (Section 9, with the code of the machine as a constant). NP-*completeness* with two unknowns is Manders–Adleman; *defining* every NP set with few unknowns is a different question.
- Padding by powers z = 2^N: Yu's power graph costs about ℓ(z)^4 bits, so it only separates exponents ≥ 4. The length arithmetic of Section 3 replaces it at linear cost.
- A strict hierarchy with the length bound *outside* the equation, by the same argument: too-long false zeros spoil the translation, since lengths are only certified up to a constant factor.

## SURVIVES (open)

- Pairings modulo p^k, k in binary, graph in the input: NP-hard, in NEXP. A heuristic count suggests it is not NEXP-hard: a p-adic register cannot hold exponentially many free bits. Is it in PSPACE?
- Is every real b ≥ 1 a witness exponent? Is 1 < e(S) < ∞ for some *natural* S, such as the powers of 2 or the primes?
- Theorem 6 without GRH.

## NEXT

- Extend Theorem 6 to prime powers, using uniform elimination over Q_p.
- Use Lemma 8 to shorten other Diophantine definitions.

## Weakest steps

1. Lemma 8: that every integral solution of each block has bounded heights, and that the cost is linear in the output. It rests on E(Q) = ZP and the height constants, quoted from Yu.
2. Theorem 6, step (1): elimination to one unknown is quoted (Ax), with the compactness step only sketched.
3. Theorem 3 uses the strong form of Yu's theorem (no false zeros of any size).
4. Theorem 7(b) quotes Murray–Williams and needs the reduction to be a projection.
