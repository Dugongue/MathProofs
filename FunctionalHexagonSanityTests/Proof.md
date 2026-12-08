# Can the Hexagon VP ≠ VNP method give functional (Boolean-cube) lower bounds? Sanity tests and barriers

Status: written proof, not independently audited.

## 0. Setting and conventions

K is a field, x = (x_1, …, x_n). A circuit computes a polynomial P ∈ K[x] formally. It computes f **functionally** if P(a) = f(a) for all a ∈ {0,1}^n, that is P ≡ f modulo the ideal I = (x_i² − x_i : i ≤ n). Every function {0,1}^n → K has a unique multilinear representative; we write M(P) for the multilinearisation of P (replace every exponent ≥ 1 by 1). M is K-linear, M(P) ≡ P mod I, and deg M(P) ≤ deg P.

The Hexagon preprint hexagon:2611.00954v1 ("VP ≠ VNP over every field", AI-written, with a Lean formalisation; not checked by a human) is used as a hypothesis, always named:

- **(MT-HC)**: there is an absolute c₀ > 0 (c₀ = 1/1600²) such that for every prime or zero p there is m₀(p) with: for every field K of characteristic p and every m ≥ m₀(p), every circuit over K computing HC_m formally has more than m^{c₀ (log₂ m)^{1/3}} gates. (Variables and constants count as gates.)
- **(Flat-rate)**: if the field K is in the "flat" case of the paper's dichotomy, then every circuit computing the complete-network polynomial f_{k,ℓ} formally has at least 2^{ℓ k^{3/2}/16} gates, for k ≥ 2 and ℓ ≥ 100√k.

Recall f_{k,ℓ} = Σ_σ ∏_{a=1}^{k} x_{a, σ_a}, where σ assigns an ℓ-bit string to each edge of the complete graph K_k and σ_a is the tuple of the k − 1 strings on the edges at node a. Its variables fall into k **blocks** B_a = {x_{a,τ} : τ ∈ ({0,1}^ℓ)^{k−1}}, and f_{k,ℓ} is block-multilinear: each monomial has exactly one variable from each block. The number of variables is n = k·2^{(k−1)ℓ}.

The proof has two kinds of steps (the paper's Figure 1). Steps marked P substitute into a circuit (projections from HC or PERM onto clause sums). Steps marked C look inside the circuit: the decomposition lemma (lem_balanced) uses the **block-multilinear part** bm(P) of the computed polynomial; the evaluation lemma (lem_lowdeg) evaluates the **part of degree ≤ D** of the computed polynomial at 0/1 points. The paper itself (its Section 2.5) says that the C steps break for functional circuits, with a one-monomial example, and that for HC the P steps send 0/1 inputs to 0/1 inputs (cor_clauses_hc). The results below make this precise and test the remaining routes.

For a polynomial P and a block partition, bm(P) is the sum of the terms of P whose monomials have degree exactly 1 in each block.

## 1. The C steps read data that the function does not determine

**Theorem 1 (planting lemma). PROVED.** Let the variables be partitioned into blocks B_1, …, B_k, with |B_1| = N_1. Let g be computed by a circuit of size s, and let h be any block-multilinear polynomial computed by a circuit of size s'. Write x^{(1)} for x with every variable of B_1 replaced by its square. Then

  P := g(x^{(1)}) + h(x) − h(x^{(1)})

satisfies (i) P(a) = g(a) for all a ∈ {0,1}^n, (ii) bm(P) = h, (iii) P has a circuit of size at most s + 2s' + N_1 + 3.

*Proof.* (i) On {0,1}, a² = a, so x^{(1)} = x on the cube and P(a) = g(a) + h(a) − h(a). (ii) Every monomial of g(x^{(1)}) and of h(x^{(1)}) has even degree in the variables of B_1, so its degree in B_1 is never exactly 1; neither contributes to bm. h is block-multilinear, so bm(h) = h. (iii) Compute the N_1 squares once, one copy of the circuit for g and two copies of the circuit for h on the appropriate inputs, one constant −1, one product and two additions. ∎

**Corollary 1.1.** For every functional circuit of size s for a block-multilinear target f there is a functional circuit of size ≤ s + N_1 + 3 whose computed polynomial has block-multilinear part 0 (take h = 0), and one of size ≤ s + 2L(f) + N_1 + 3 whose block-multilinear part is f itself. So any inequality of the form "a circuit of size s computing P forces Λ(bm(P)) ≤ B(s)", which is what lem_balanced together with the price bounds gives, says nothing about the function computed when it is applied to functional circuits: the circuit chooses bm(P).

**Corollary 1.2 (low-degree parts).** Let x^{∘2} replace every variable by its square. Q := g(x^{∘2}) agrees with g on the cube, has no homogeneous component of odd degree, and its part of degree ≤ D equals g_{≤⌊D/2⌋}(x^{∘2}). Combined with Theorem 1 (add any h(x) − h(x^{∘2}) with deg h ≤ D), the part of degree ≤ D of a functional circuit's polynomial can be made equal to the part of degree ≤ D of any cheaply computable polynomial, at additive cost. So lem_lowdeg, applied to a functional circuit, evaluates a polynomial the circuit chose. ∎

**Proposition 1.3 (exact degree threshold for the flat C step). PROVED.** Let f be block-multilinear of degree k (k blocks). If P ≡ f mod I and deg P ≤ k, then bm(P) = f. For every k ≥ 2 and every block-multilinear f with at least two blocks there is P ≡ f mod I with deg P = k + 1 and bm(P) ≠ f.

*Proof.* Write P = Σ_μ c_μ μ. Then M(P) = Σ_μ c_μ M(μ) = f, since both sides are multilinear and agree on the cube. bm(P) = Σ_{μ multilinear and block-multilinear} c_μ μ. Since deg P ≤ k, a non-multilinear monomial μ has deg M(μ) ≤ k − 1, so it contributes nothing to the degree-k part of M(P) = f. Hence f = f_k = Σ_{μ multilinear, deg μ = k} c_μ μ, and taking block-multilinear parts, f = bm(f) = Σ_{μ block-multilinear} c_μ μ = bm(P). For the second claim pick a variable x ∈ B_1 and any nonzero block-multilinear h on the blocks B_2, …, B_k (degree k − 1); P = f + (x² − x)h has degree k + 1, agrees with f on the cube, and bm(P) = f − x·h ≠ f. ∎

**Consequence.** For functional circuits of formal degree ≤ deg f_{k,ℓ} = k the flat-case C step survives, but this regime is formal in disguise: lem_balanced applied to such a circuit decomposes bm(P) = f_{k,ℓ}, so (Flat-rate) holds verbatim for functional circuits of degree ≤ k. This cannot be reached from HC through the P step, by the next proposition.

**Proposition 1.4. PROVED.** If a circuit over any field agrees with HC_S on {0,1}^{S²}, its formal degree is at least S. The same holds for any multilinear target of degree S.

*Proof.* M(P) = HC_S because both are multilinear and agree on the cube, and deg P ≥ deg M(P) = S. ∎

So after the P step (a Boolean projection π, which does not raise degree), the circuit C∘π for the clause sum has formal degree that is bounded only by deg C ≥ S, and S is far above the number of blocks k (respectively the degree D used in the contracting case). Restricting to circuits for HC_S of degree ≤ poly(S) does not bring the degree of C∘π down to k or D. The contracting case needs the parse-tree evaluator of lem_lowdeg to run in about D·(log s)^{O(1)} steps with D about the input length, far below the running time T of the programs being accelerated; for a functional circuit the full value at an encoding point needs parse trees with up to deg(C∘π) leaves, and the only available bound is deg(C∘π) ≤ deg C, which is unbounded in general and at least S for every functional circuit for HC_S. **Weakest point of this paragraph:** we did not prove that S ≥ T in the paper's construction (it is what the construction does, since the clause sum describes a run step by step, but we did not check the exact literal count); the statement proved is only that the degree bound needed by the evaluator is not supplied by functionality or by a polynomial degree bound on C.

## 2. A false positive through non-Boolean projections

**Construction.** Let b = ⌈log₂ m⌉. A *listing* is a bijection π: [m] → [m] with π(1) = 1; each directed Hamiltonian cycle on [m] is (π(1), π(2), …, π(m)) for exactly one listing. Encode π by the (m − 1)b bits of π(2), …, π(m) in binary, then **dual-rail**: each bit e becomes the pair (e, 1 − e). This gives a code word code(π) ∈ {0,1}^{2L}, L = (m − 1)b, and every code word has exactly L ones. For c ∈ {0,1}^{2L} let D_c(y) = ∏_j ℓ_j(y_j) with ℓ_j(y_j) = y_j if c_j = 1 and 1 − y_j if c_j = 0. Define

  F_m(x, y) = Σ_{listings π} D_{code(π)}(y) · ∏_{i=1}^{m} x_{π(i), π(i+1)}   (π(m+1) := π(1)).

**Theorem 2. PROVED (the formal half conditional on (MT-HC)).** Over every field K:
1. F_m is multilinear, with coefficients in {0, ±1}, on m² + 2L = O(m² ) variables.
2. On {0,1}^{m² + 2L}, F_m(x, y) = 1 if y = code(π) for a listing π and every edge (π(i), π(i+1)) is present in x, and 0 otherwise. This Boolean function has polynomial-size constant-depth unbounded fan-in Boolean circuits, so F_m has functional arithmetic circuits of size poly(m) over every field (simulate AND by product and NOT by 1 − x).
3. Let K' = K if K ≠ F_2 and K' = F_4 if K = F_2, and let t ∈ K' \ {0,1}, γ = t(1 − t) ≠ 0. Then F_m(x, t, …, t) = γ^L · HC_m(x). Consequently, under (MT-HC) in characteristic p = char K, every circuit over K computing F_m formally has more than m^{c₀(log₂ m)^{1/3}} − 3 gates for m ≥ m₀(p).

*Proof.* (1) D_c is multilinear in y, the x-part of each term is a product of m distinct variables, and different listings give different x-monomials (they are different cycles), so no cancellation or squares occur. (2) On the cube, D_c(y) = [y = c]; the code is injective, so at most one term survives. The check "y is dual-rail valid, decodes to m − 1 numbers in [m] \ {1}, pairwise distinct" is an AND of polynomially many conditions each on O(log m) bits; the product ∏ x_{π(i)π(i+1)} is an AND over i of an OR over pairs (u, v) of [π(i) = u ∧ π(i+1) = v ∧ x_{uv}]. Depth O(1), size poly(m). (3) Each dual-rail pair contributes ℓ(t)ℓ'(t) ∈ {t(1 − t), (1 − t)t} = {γ}, so D_c(t, …, t) = γ^L for every code word, and F_m(x, t) = γ^L HC_m(x). A circuit over K is a circuit over K'. From a circuit for F_m of size s, replacing each y_j by one shared constant gate t and multiplying the output by the constant γ^{−L} gives a circuit over K' of size ≤ s + 3 computing HC_m. Apply (MT-HC) over K', which has characteristic p. ∎

**Corollary 2.1 (the projection interface cannot carry functional bounds).** The Hexagon lower bound is transferred to any family G onto which the hard clause sums (here HC_m) project by affine substitutions with field constants (the Lean interface "GridComplete" is of this kind). F_m is such a family, it is formally Hexagon-hard over every field, and it is functionally of polynomial size. So no theorem of the form "every family onto which HC projects affinely is functionally hard" is true. Any functional version must use that the substitutions map {0,1} into {0,1}. For HC the paper's substitutions do (cor_clauses_hc), so the HC route is not killed by this test; for PERM in odd characteristic the grid construction uses the constant 1/2 (prop_grid), so the PERM route fails this test as stated.

**Prior art.** Hrubeš (ECCC TR15-067, "On hardness of multilinearization, and VNP completeness in characteristics two") proves, from VP ≠ VNP and over any field, that some polynomial-time Boolean function (even a monotone 2-CNF) has a multilinear representative needing superpolynomial circuits. Combined with (MT-HC) this gives the same phenomenon with a more economical function; Theorem 2 is an elementary self-contained instance whose only content beyond folklore is the dual-rail trick that makes the y-substitution work in characteristic 2. KNOWN in substance.

**Other false-positive tests (all passed by the HC route, none of them a kill).**
- PERM in characteristic 2 equals the determinant and is easy on the cube; the method refuses it at the P step (prop_grid needs 1/2). Passed.
- Directed HC under the Boolean projection x_{ij} = x_{ji} is 2·(undirected HC), which is 0 in characteristic 2, formally and functionally. Consistent; no test.
- f_{k,ℓ} itself: on the cube it counts edge labellings of K_k with ℓ-bit labels allowed by the vertex tables x, a counting CSP whose primal graph (the line graph of K_k) has treewidth Θ(k²). We know no sub-n^{Θ(k)} algorithm, and none is needed for consistency: the claimed rate n^{√k/16} is below the brute-force n^{k/2}. Not a false positive, but see Theorem 3.

## 3. What a functional flat case would already imply

**Theorem 3. PROVED (an implication).** Suppose some field K of characteristic 2 is in the flat case, and suppose the functional analogue of (Flat-rate) holds over K: every circuit over K agreeing with f_{k,ℓ} on {0,1}^n has at least 2^{ℓ k^{3/2}/16} gates (k ≥ 2, ℓ ≥ 100√k). Then for every c there is a function in P (polynomial time, uniformly) that has no Boolean circuits of size n^c for infinitely many n. That is, P ⊄ SIZE(n^c) for every fixed c, an open problem.

*Proof.* Fix k with √k/16·k/(k−1) > c + 1 and let ℓ → ∞. The function g_{k,ℓ} := f_{k,ℓ} mod 2 on {0,1}^n, n = k·2^{(k−1)ℓ}, is computable in time O(k² · 2^{ℓk(k−1)/2}) ≤ n^{k/2 + o(1)} by enumerating labellings; for fixed k this is polynomial. A Boolean circuit of size s over the basis of all two-input gates gives a circuit over F_2 ⊆ K of size ≤ 4s + O(n) agreeing with it on the cube (each two-input Boolean gate is a polynomial of degree ≤ 2 over F_2 with ≤ 4 gates; variables and constants counted), and its output takes values in F_2 = {0,1}, which is the value of f_{k,ℓ} reduced mod 2, equal to f_{k,ℓ} evaluated in K. So s ≥ (2^{ℓk^{3/2}/16} − O(n))/4 = n^{(k^{3/2}/16)/((k−1) + log₂k/ℓ) − o(1)} > n^{c} for large ℓ. ∎

So, in the flat branch, a functional version of the method is at least as strong as a fixed-polynomial Boolean lower bound for an explicit polynomial-time function. The best known Boolean lower bounds for explicit functions (in NP) against general circuits are about 3.1n. The contracting branch, if it were made functional, would give a bound for HC mod p directly.

## 4. Natural proofs

**Lemma 4 (multilinearisation preserves naturalness). PROVED.** Fix a partition of n variables into blocks of sizes N_1, …, N_k. Let Π be a set of block-multilinear polynomials over F_2 of this format, decidable in time poly(2^n) given the coefficient tensor, and containing a fraction δ of all such polynomials. Define the property of Boolean functions Π*(g) :⇔ bm(M(g)) ∈ Π, where M(g) is the unique multilinear representative of g over F_2. Then Π* is decidable in time poly(2^n) from the truth table, and holds for exactly a fraction δ of all functions {0,1}^n → {0,1}.

*Proof.* M(g) is the Möbius transform of the truth table, computable in O(n2^n) operations. The map g ↦ M(g) is a bijection from functions to multilinear polynomials over F_2 (2^{2^n} of each). bm is the coordinate projection onto the ∏N_a block-multilinear coefficients, an F_2-linear surjection whose fibres all have the same size. So the uniform distribution on functions is sent to the uniform distribution on block-multilinear coefficient tensors. ∎

**Consequence.** The obvious repair of the C step, "apply the lower-bound measure to bm(M(P)), which is a function of the cube restriction", turns any measure that is computable in time poly(2^n) and holds for random tensors into a natural property in the sense of Razborov–Rudich. If it were also useful against F_2-circuits of polynomial size (equivalently Boolean circuits, up to a constant factor), it would break every pseudorandom function family computable in P/poly with 2^{n^ε} security (Razborov–Rudich 1997). So such a repair can only work if the measure is non-constructive or non-large.

**Is the Hexagon measure constructive or large?** OPEN, and the "Zorn" argument does not settle it.
- The lower bound is not an explicit numerical measure: in the flat case it uses the existence of a flat price (a compactness argument over all prices, which are limits of spectral points obtained by Zorn's lemma), and in the contracting case a diagonalisation. Neither case outputs a property of single tensors that we can compute.
- By Strassen duality, a statement "every spectral point satisfies φ(T) ≥ X" is equivalent to a statement about asymptotic restriction of tensors; whether such statements are decidable in time poly(2^n) is not known. So "non-constructive" is unproved, not established.
- Largeness would ask whether a random block-multilinear tensor of the same format is as expensive, in prices, as the wire network of f_{k,ℓ}. We do not know. (Generic tensors have small subrank, so a lower bound on their spectral values is not automatic.)
- The weakest version of the barrier question that is decidable: rank-type measures (flattening ranks) are constructive and large, and they are exactly the measures the paper uses only as upper bounds; known rank barriers already show they cannot give the lower bound. So the load-bearing ingredient is precisely the non-explicit geometry.

**Algebraic natural proofs.** Grochow–Kumar–Saks–Saraf (2017) and Forbes–Shpilka–Volk (2018) show that, if succinct hitting sets for small circuits exist, no lower bound can be proved by an equation (a polynomial in the coefficient vector, itself in VP) vanishing on all small-circuit polynomials. Chatterjee–Kumar–Ramya–Saptharishi–Tengse (arXiv 2004.14147) show that over finite fields VP does have efficiently computable equations, which is evidence against such a barrier there. The Hexagon proof produces no equation, so this framework neither applies to it nor is it evaded in a checkable way. It concerns coefficient vectors, that is formal computation; for functional computation over F_2 the relevant barrier is Razborov–Rudich, as above.

## 5. Relativisation and algebrisation of the planned conclusion

All KNOWN; restated with the standard arguments.
- **Collapse oracle.** If A is PSPACE-complete then ⊕P^A ⊆ PSPACE^A = PSPACE = P^A ⊆ P^A/poly, and the same for Mod_pP^A and #P^A. So ⊕P ⊄ P/poly fails relative to some oracle; any proof must be non-relativising.
- **Separation oracle.** For a random oracle A, define L_A = {x : |{z ∈ {0,1}^{|x|} : xz ∈ A}| is odd} ∈ ⊕P^A. Fix an oracle circuit of size n^c on inputs of length n and inputs x_1, …, x_M with M = 2^n/(2n^c); the regions R(x) = {xz : |z| = n} are disjoint. The computations on x_1, …, x_i query at most i·n^c < 2^n strings, so some string of R(x_i) is unqueried, and conditioned on everything queried so far the parity of R(x_i) is uniform: the circuit is correct on x_i with conditional probability exactly 1/2. So it is correct on all M inputs with probability ≤ 2^{−M}, and a union bound over the 2^{O(n^c log n)} circuits gives L_A ∉ SIZE^A(n^c) for almost all n, with probability 1 over A, for every c. So ⊕P^A ⊄ P^A/poly for almost every A (folklore).
- **Algebrisation.** Aaronson–Wigderson (STOC 2008; TOCT 2009) give A and a low-degree extension Ã of A with NEXP^Ã ⊆ P^A/poly. Since ⊕P^Ã ⊆ NEXP^Ã relativises, ⊕P^Ã ⊆ P^A/poly, so ⊕P ⊄ P/poly (and Mod_pP ⊄ P/poly) cannot be proved by algebrising techniques.
- **What this says about the route.** The formal theorem is about polynomials and has no oracle version, so these facts do not touch it. They say that the functional extension, if it exists, must contain a step that neither relativises nor algebrises. The steps of the existing proof that would carry over (substitution steps P, Boolean-to-arithmetic simulation) all relativise; the C steps are the only candidates, and Theorem 1 shows that they currently carry no functional content.

## 6. Verdict

The functional route fails **as a method**: both steps that look inside the circuit read the block-multilinear part or the low-degree part of the computed polynomial, and Theorem 1 shows that a functional circuit can make these parts anything cheaply computable (in particular 0) at an additive cost of O(n) gates. The only regime where the flat C step survives is formal degree ≤ deg f_{k,ℓ} (Proposition 1.3), which is formal computation in disguise and is unreachable from HC because functional circuits for HC_S have degree ≥ S (Proposition 1.4). The projection interface admits cube-easy false positives (Theorem 2), so the route must keep projections Boolean; HC passes this test, PERM does not.

What survives is not the method but a problem: functional lower bounds for the clause sums f_{k,ℓ} (flat branch) or Φ (contracting branch). In the flat branch this is at least as strong as P ⊄ SIZE(n^c) for every c (Theorem 3). The planned Boolean conclusion is non-relativising and non-algebrising (KNOWN), and any multilinearisation repair with a constructive large measure is a natural proof (Lemma 4). Whether the Hexagon measure is constructive or large is open.

## References

- Hexagon preprint hexagon:2611.00954v1, "VP ≠ VNP over every field" (AI-written; Lean formalisation in the repository anthropics/formal-math, directory vp-vnp). Used only through (MT-HC) and (Flat-rate) and its own Section 2.5.
- M. Forbes, M. Kumar, R. Saptharishi, Functional lower bounds for arithmetic circuits and connections to Boolean circuit complexity, CCC 2016 (arXiv 1605.04207).
- P. Hrubeš, On hardness of multilinearization, and VNP completeness in characteristics two, ECCC TR15-067.
- A. Razborov, S. Rudich, Natural proofs, JCSS 1997.
- J. Grochow, M. Kumar, M. Saks, S. Saraf, Towards an algebraic natural proofs barrier via polynomial identity testing, arXiv 1701.01717.
- M. Forbes, A. Shpilka, B. Volk, Succinct hitting sets and barriers to proving lower bounds for algebraic circuits, Theory of Computing 2018.
- P. Chatterjee, M. Kumar, C. Ramya, R. Saptharishi, A. Tengse, On the existence of algebraic natural proofs, arXiv 2004.14147 (FOCS 2020 and STACS 2022 merged).
- S. Aaronson, A. Wigderson, Algebrization: a new barrier in complexity theory, STOC 2008 / ACM TOCT 2009.
- V. Strassen, The asymptotic spectrum of tensors, J. reine angew. Math. 1988; M. Christandl, P. Vrana, J. Zuiddam, Universal points in the asymptotic spectrum of tensors, STOC 2018.
