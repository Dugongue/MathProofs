# Functional versus formal on the cube: explicit gaps, the multilinear case, and grid extension for the permanent

Status: written proof, not independently audited.

Notation as in the companion package FunctionalHamiltonianBooleanTransfer. L_K(f) is formal circuit size over a field K. L^fn_K(f) is functional size on {0,1}^n, I_0 = (x_i^2 − x_i). HC_m is the directed Hamiltonian cycle polynomial. "Hexagon-HC(K)" is the formal lower bound L_K(HC_m) > m^{c_0 (log_2 m)^{1/3}} for m ≥ m_0(char K), claimed in the unchecked preprint hexagon:2611.00954v1. "Hexagon-perm(K)" is the same for perm_m, char K ≠ 2.

The question: when does a small functional circuit for a multilinear f give a small formal circuit for f? If never cheaply in general, which restrictions on the functional circuit (degree, homogeneity, multilinearity, larger grids) rescue the passage?

## 1. Generic transfer is false: an explicit gap (KNOWN ingredients, combined)

Hrubeš, "On hardness of multilinearization, and VNP-completeness in characteristics two", ECCC TR15-067 (2015):

- Theorem 1: over every field F there are monotone 2-CNFs φ_n, polynomial-time constructible, whose multilinearisations φ̂_n (the unique multilinear polynomials agreeing with φ_n on the cube) form a VNP-hard family.
- Corollary 2: if VP ≠ VNP over F, there is {f_n} in VP with {f̂_n} ∉ VP.
- Proposition 3: multilinearisations of VNP families and of P/poly Boolean families are in VNP.

### Corollary 1.1 (CONDITIONAL on Hexagon-HC(F); the combination is not found stated)

For every field F, the family φ̂_n is not in VP over F. Yet L^fn_F(φ̂_n) ≤ 3 · (number of clauses) + O(1) = poly(n), by the formula Π_{(i,j)} (x_i + x_j − x_i x_j).

Proof. Hexagon-HC(F) gives HC ∉ VP over F, hence VP ≠ VNP over F. Apply Hrubeš's Corollary 2 in the form of Theorem 1: VNP-hardness under the reductions he uses (p-projections, or c-reductions where he needs homogeneous components) preserves membership in VP. The functional bound is the arithmetisation of a 2-CNF. ∎

So no transfer principle "L_F(f) ≤ poly(L^fn_F(f))" holds for all multilinear families, not even for multilinearisations of polynomial-time Boolean functions. This is the seed "no generic reduction exists", now an explicit theorem relative to the preprint.

## 2. Degree and homogeneity do not rescue the cube (PROVED, conditional on Hexagon-HC)

The 2-CNF circuit in Section 1 has formal degree far above deg φ̂_n. The following variant shows that even a homogeneous functional circuit whose formal degree equals deg f exactly does not help.

Construction. Variables x_{uv} (u ≠ v in [m]) and y_v (v in [m]); n = m^2. Let M be the m × m matrix with M_{uv} = x_{uv} y_v for u ≠ v and M_{uu} = 0. Put

    Q_m = (M^m)_{1,1} = Σ_{closed walks 1 = v_0 → v_1 → ... → v_m = 1, v_{t−1} ≠ v_t}  Π_{t=1}^m x_{v_{t−1} v_t} y_{v_t}.

Q_m is computed by an algebraic branching program of width m and length m: a homogeneous circuit of size O(m^3) and formal degree 2m. Let F_m be the multilinearisation of Q_m (reduce mod x^2 − x and y^2 − y). Then Q_m is a functional circuit for F_m: L^fn_K(F_m) = O(m^3) over every field K, and deg F_m = 2m = formal degree of Q_m.

### Lemma 2.1 (PROVED)

The part of F_m of degree exactly m in the y-variables equals HC_m(x) · y_1 y_2 ⋯ y_m.

Proof. Multilinearisation sends a monomial to a monomial, and sends the walk monomial to (Π_{arcs a used} x_a) · (Π_{v ∈ V(w)} y_v), where V(w) = {v_1, ..., v_m} is the set of visited vertices. Its y-degree is |V(w)|, which equals m iff v_1, ..., v_m are distinct. With v_m = v_0 = 1, that means the walk is a directed Hamiltonian cycle through 1, traversed from 1. Each directed Hamiltonian cycle arises from exactly one such walk. Its arcs are distinct, so its x-part is the multilinear monomial Π_u x_{u σ(u)} of the corresponding m-cycle σ. Summing gives HC_m(x) · y_1 ⋯ y_m. All other walks contribute only to y-degrees below m. ∎

### Lemma 2.2 (PROVED; any field)

For every field K, L_K(HC_m) ≤ O(m^2) · L_K(F_m) + O(m).

Proof. Take a formal circuit Γ for F_m. Grade by y-degree (x and constants have degree 0, y_v degree 1). Replace each gate by m + 1 gates holding its y-graded components of degrees 0..m, discarding higher ones: + acts componentwise, and × uses component_j(gh) = Σ_{a+b=j} g_a h_b. This is exact for all components of degree ≤ m, uses no division or interpolation, so it works over every field including F_2, and costs O(m^2) per gate. Output the degree-m component, which is HC_m(x) y_1 ⋯ y_m by Lemma 2.1, and set every y_v = 1. ∎

### Theorem 2.3 (CONDITIONAL on Hexagon-HC(K))

For every field K and m ≥ m_0(char K): F_m has a homogeneous functional circuit (indeed an ABP) of size O(m^3) and formal degree exactly deg F_m, while L_K(F_m) > m^{c_0 (log_2 m)^{1/3}} / O(m^2). In the number of variables n = m^2 this is a superpolynomial gap.

Proof. Lemma 2.2 and Hexagon-HC(K). ∎

Consequences.
- On the cube, a bound on formal degree, even "homogeneous of degree exactly deg f", does not make functional computation formal. The only syntactic restriction that does is individual degree ≤ 1 (Section 3). This answers the question of whether condition "(c) C = f on the cube and C has formal degree ≤ poly(n)" helps: it does not, for general multilinear targets.
- F_m is in VNP (Hrubeš, Proposition 3), so a functional-to-formal principle cannot hold even within multilinear, polynomial-degree VNP families that are VNP-hard under c-reductions.
- Prior art: labelled-walk multilinear-monomial detection is the k-path technique of Koutis (2008) and Williams (2009). The general phenomenon is Hrubeš's. The statement with a degree-exact homogeneous functional circuit is not found in the literature.

## 3. The multilinear case: functional equals formal, and its Boolean meaning

### Proposition 3.1 (KNOWN; Forbes–Kumar–Saptharishi, Observation 1.5)

If a circuit C over any field computes a polynomial of individual degree ≤ 1 and C(a) = f(a) on {0,1}^n for a multilinear f, then C = f formally.

### Corollary 3.2 (CONDITIONAL on Hexagon-HC(K); immediate)

Every arithmetic circuit over K that is semantically multilinear (every gate computes a polynomial of individual degree ≤ 1) and agrees with HC_m on the cube has more than m^{c_0 (log_2 m)^{1/3}} gates for m ≥ m_0.

### Lemma 3.3 (PROVED): the Boolean form over F_2

A circuit over {∧, ⊕} with constants 0, 1 is semantically multilinear over F_2 iff, at every ∧-gate, the two input functions have disjoint sets of essential variables.

Proof. By induction from the inputs: if both inputs of a gate are multilinear, each formal polynomial equals the algebraic normal form of its function, and the normal form contains x_i iff the function depends on x_i. For a product P_1 P_2 with x_i in both, write P_k = x_i A_k + B_k with A_k ≠ 0 free of x_i. The coefficient of x_i^2 in P_1 P_2 is A_1 A_2 ≠ 0 (a product in a domain), so the product is not multilinear. If the variable sets are disjoint, the product is multilinear. Sums of multilinear polynomials are multilinear. ∎

So Corollary 3.2 over F_2 is a Boolean statement, CONDITIONAL on Hexagon-HC(F_2): ⊕DHC_m needs more than m^{c_0 (log_2 m)^{1/3}} gates in {∧, ⊕}-circuits whose ∧-gates combine functions on disjoint essential-variable sets.

Calibration (KNOWN, showing this Boolean model is weak). Raz (J. ACM 2009; STOC 2004) proved that multilinear formulas for det_n and perm_n need size n^{Ω(log n)}, over any field. Over F_2 that is a lower bound in the same restricted Boolean model for det mod 2, which is in P. So lower bounds in this model say nothing about counting hardness. Corollary 3.2 is genuine new reach only as an arithmetic statement (no superpolynomial bound for semantically multilinear circuits is known unconditionally; the best syntactically multilinear circuit bound is about n^2 / log^2 n, Alon–Kumar–Volk). Even that new reach is just the formal bound read in a submodel.

## 4. Projections over F_2 preserve the cube (PROVED)

A p-projection substitutes for each variable a variable or a constant. Over F_2 the only constants are 0 and 1, so a projection maps {0,1}^n into {0,1}^{n'}. Hence if HC_m = f_{t(m)}(π(x)) with π a projection, then L^fn_{F_2}(HC_m) ≤ L^fn_{F_2}(f_{t(m)}). Conversely, a multilinear f in VNP over F_2 has its cube function in ⊕P/poly, hence (Valiant 2005 completeness) L^fn_{F_2}(f) ≤ poly(L^fn_{F_2}(HC_{poly})).

Consequence: over F_2, all multilinear families that are VNP-complete under p-projections have polynomially equivalent functional complexity. Examples are HC, and Hrubeš's clique and edge-cover polynomials, whose decision problems are in P. The choice of HC as the target is canonical, not special. In characteristic ≠ 2 this fails when the projection uses constants outside {0,1}; this is the hardness/completeness distinction Hrubeš notes.

## 5. Grid extension for the permanent: from the cube to all of F_p^n, and the exact failing step

Let p be an odd prime. Write "C computes f on F_p^n" for C(a) = f(a) for all a in F_p^n, that is, C ≡ f modulo (x_i^p − x_i).

### Theorem 5.1 (PROVED)

Let m' = m + m^2 p(p−1)/2. If C is an F_p-circuit of size s that agrees with perm_{m'} on {0,1}^{m'^2}, then there is an F_p-circuit of size s + O(p^2 m^2 log p) that agrees with perm_m on all of F_p^{m^2}.

Proof. View an m × m matrix x as a weighted digraph on [m] with loops, and perm as the weighted sum of cycle covers. For every ordered pair (u, v), loops included, and every w in {1, ..., p−1}, add w new vertices a^{uvw}_1, ..., a^{uvw}_w. Each gets a loop of weight 1, an arc a → v of weight 1, and an arc u → a of weight χ_w(x_{uv}) := 1 − (x_{uv} − w)^{p−1}. Original arcs are deleted. On F_p, χ_w(x_{uv}) is 1 if x_{uv} = w and 0 otherwise, so for each a in F_p^{m^2} the resulting matrix B(a) is a 0/1 matrix of order m'.

Cycle covers of B(a): each new vertex a has in-neighbours {u, a} and out-neighbours {v, a}. Either it takes its loop, or it lies on a path u → a → v. Only the gadget with w = a_{uv} has its entry arcs present, and u has out-degree 1 in a cover. So the covers of B(a) correspond to choosing, for each cover π of [m], one of the a_{uπ(u)} parallel paths for each u, with all other new vertices on loops. Arcs with a_{uv} = 0 have no gadget. Hence perm(B(a)) = Σ_π Π_u a_{uπ(u)} = perm_m(a), as elements of F_p.

The circuit: compute the O(p m^2) entries χ_w(x_{uv}) (each costs O(log p) by repeated squaring), place them and the constants 0, 1 into the m' × m' matrix, and feed C. Since every entry lies in {0,1} for every a in F_p^{m^2}, C returns perm_{m'}(B(a)) = perm_m(a). ∎

So for the permanent the cube is not the obstruction: cube-functional and F_p^n-functional complexity are polynomially equivalent for fixed p. The converse inclusion is trivial, since the cube is a subset of F_p^n.

### Proposition 5.2 (PROVED): the exact place where the passage to formal stops

(a) If an F_p-circuit computes perm_m on F_p^{m^2} and its output polynomial has individual degree ≤ p − 1, it computes perm_m formally (Forbes–Kumar–Saptharishi, Observation 1.5, with domain F_p of size p).

(b) The circuit of Theorem 5.1 has individual degree up to (p − 1) · deg C in each x_{uv}, unbounded in terms of s. Reducing it mod (x^p − x) is the remaining step, and that is a multilinearisation-type step.

(c) No 0/1-gadget construction can extend further, to an extension field: for any 0/1 matrix B, perm(B) lies in the prime field F_p, while perm_m takes values outside F_p on F_{p^k}^{m^2} (for example, a diagonal matrix with an entry in F_{p^k} \ F_p). So no map a ↦ B(a) into 0/1 matrices satisfies perm(B(a)) = perm_m(a) on F_{p^k}^{m^2}. To reach a domain of size above deg C, which is what (a) would need when deg C ≥ p, one must leave the 0/1 world. Then the Boolean circuit no longer applies.

(d) CONDITIONAL on Hexagon-perm(F_p): by the companion package (Theorem E, odd-p version), carrying out step (b) for perm with polynomial overhead is equivalent to Mod_pP ⊄ P/poly.

For HC over F_2, Theorem 5.1 is vacuous: F_2^n is the cube. Gadgets for HC are also harder, because new vertices must lie on the single cycle, so loops are unavailable.

## 6. Self-check (adversarial)

- Formal versus functional: Sections 1 and 2 compare a functional upper bound with a formal lower bound for the same multilinear polynomial. Section 5 compares two functional notions (cube versus F_p^n).
- Fields: Lemma 2.2 uses no interpolation, so it holds over F_2. Theorem 5.1 needs p odd only to be interesting; the gadget works for p = 2 trivially.
- Degree: Theorem 2.3's functional circuit has degree 2m = deg F_m. That is the point.
- Ineffective m_0: enters Corollaries 1.1, 2.3 and 3.2 only through Hexagon, as "for all m ≥ m_0(char K)".
- Weakest step: Corollary 1.1 relies on the exact reduction notions in Hrubeš's Theorem 1 (VNP-hardness under p-projections in some characteristics, c-reductions in others), recalled rather than re-proved. Theorem 2.3 is a self-contained replacement that avoids this.
