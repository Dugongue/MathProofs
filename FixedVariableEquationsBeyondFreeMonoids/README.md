# Fixed-variable equations beyond free monoids: products, free groups, power constraints, Heisenberg systems

Status: Informal, for review.

**Summary.** Kumabe and Uezato (hexagon:2612.03778) proved that word equations with k distinct variables are solvable in time n^{k^{O(k)}}. We ask how far this transfers to other monoids and groups. Free-group equations with d variable occurrences reduce, without rational constraints, to n^{O(d)} systems of twisted word equations with at most k+4d−1 variables, and the first two lemmas of the source extend to the involution setting; XP in d for free groups then follows from an XP bound for twisted word equations (conjectured) or from polynomial minimal-solution lengths. Direct products of free, free commutative and finite monoids are XP in k. In the other direction, power constraints x ∈ ⟨y⟩ make every group containing Z² (including Z² itself) undecidable at a fixed number of variables, and systems in the Heisenberg group are undecidable at fixed size although single equations are decidable.
Throughout, n is the input length, k the number of distinct variables, d the number of variable occurrences (so k ≤ d ≤ n).

## Results table (most important first)

| # | Statement | Status |
|---|---|---|
| 1 | Free-group equations with d occurrences reduce, without rational constraints, to n^{O(d)} systems of twisted (involution) word equations with ≤ k + 4d − 1 variables | PROVED |
| 2 | Lemmas 2 and 3 of KU (prescribed lengths; certificates) extend to word equations with involution | PROVED |
| 3 | If minimal solutions of free-group equations with d occurrences have length ≤ L(n,d), solvability is decidable in time L^{O(d)}·poly(n). Hence quadratic equations in free groups are solvable in n^{O(k)} time if minimal solutions have polynomial length | PROVED (Lemma); corollary PROVED MODULO a polynomial solution-length bound for quadratic equations (flagged) |
| 4 | Z² — hence every group containing Z² — with power constraints x ∈ ⟨y⟩: undecidable with a fixed absolute number k₀ of variables | PROVED MODULO fixed-unknown MRDP |
| 5 | Heisenberg group H₃(Z): systems of equations with a fixed number of variables and of equations are undecidable; single equations are decidable (Duchin–Liang–Shapiro). The free-monoid collapse "system ⇒ one equation with the same variables" fails | PROVED MODULO fixed-unknown MRDP (systems); cited (single) |
| 6 | Direct products of free monoids, free commutative monoids and finite monoids (= trace monoids with transitive dependence, times finite factors): XP in k | PROVED MODULO KU Theorem 1 |
| 7 | Free commutative monoids: single equations in P for every k; systems NP-complete for unbounded k, P for fixed k | PROVED (classical ingredients) |
| 8 | Obstructions: k = 0 is the word problem (NP-complete for some f.g. groups); several regular constraints on one variable make k = 1 PSPACE-hard | PROVED (classical) |
| C1 | Systems of twisted word equations are in XP in the number of variables | CONJECTURE |
| C2 | Free-group equations are in XP in k (not just in d) | CONJECTURE (no k-preserving reduction known) |
| — | RAAGs/trace monoids in general, hyperbolic, virtually free, free products, free inverse monoids | OBSTRUCTIONS identified, open |

---

## 1. Free groups: reduction to twisted word equations without constraints

Let F = F(A), alphabet A^± = A ∪ A^{-1} with the fixed-point-free involution a ↦ a^{-1}, extended to words by \bar{a₁⋯a_r} = a_r^{-1}⋯a₁^{-1}. A *twisted word equation* (word equation with involution) is a word equation over A^± and variables X ∪ \bar X; a solution σ must satisfy σ(\bar x) = \overline{σ(x)}.

An equation U = V in F is rewritten as W := U V^{-1} = 1, W = c₀ y₁ c₁ y₂ ⋯ y_d c_d with y_t ∈ {x_j, x_j^{-1}} and constant words c_i, which we freely reduce (this changes nothing in F). Let m ≤ 2d+1 be the number of nonempty factors (variable occurrences and nonempty constant blocks).

**Theorem 1.1.** W = 1 has a solution in F iff at least one of at most 2^{O(d)} n^{O(d)} explicitly listed systems S_β of twisted word equations over A^± has a solution. Each S_β has at most k + 4d − 1 variables, O(d) equations, total length O(n + d), and no rational constraints. The list is produced in time 2^{O(d)} n^{O(d)}.

*Proof.* (⇒) Take a solution with every σ(x_j) freely reduced. Concatenating the factor values gives a word Ŵ that freely reduces to the empty word, so there is a noncrossing perfect matching μ of the positions of Ŵ in which matched letters are mutually inverse (record the pairs cancelled in any reduction sequence; this is the usual Dyck-type argument).

(a) *No factor is matched with itself.* If positions i < j of one factor were matched, every position strictly between them is matched inside (i, j), so an innermost pair is adjacent: two adjacent mutually inverse letters inside a reduced word, impossible.

(b) *In each factor P, every position matched to the left of P precedes every position matched to the right of P.* Otherwise p < p′ in P with partner q > p′ of p and partner q′ < p of p′ gives q′ < p < p′ < q, a crossing.

(c) *For each other factor Q, the positions of P matched into Q form one interval of P, matched in reverse order onto an interval of Q.* Among right-matched positions p₁ < ⋯ < p_r of P the partners satisfy q₁ > ⋯ > q_r (noncrossing, all partners right of P). If q_i, q_j ∈ Q then every q_l with i < l < j lies between them, hence in the interval Q. Similarly on the left.

Contract each factor to a vertex placed in order on a line and join P, Q when some letter of P is matched into Q. By (a) there are no loops; two edges P₁Q₁, P₂Q₂ with P₁ < P₂ < Q₁ < Q₂ would yield crossing letter pairs. So the graph G is a noncrossing (outerplanar) simple graph on m ordered vertices, with at most 2m − 3 edges. By (b)–(c), each factor splits into consecutive *pieces*, one per incident edge, in an order determined by G, and the two pieces of an edge are mutual formal inverses. Pieces may be empty.

Branch data β: the graph G (at most c^m noncrossing graphs on m points in convex position, c an absolute constant) and, for each constant block, the cut points between its pieces (at most n^{deg} choices; total n^{2(2m−3)}). Given β, the system S_β has one variable u_e for every edge e joining two variable occurrences, besides x₁,…,x_k. For every occurrence y_t write the equation

  y_t = π_{t,1} π_{t,2} ⋯ π_{t,r}

where y_t is x_j or \bar x_j, and π_{t,i} is: u_e or \bar u_e (according to a fixed orientation of e) for an edge to another variable occurrence; the constant word \overline{c} for an edge to a constant piece c. Edges joining two constant pieces are checked directly (c′ = \bar c). Variable count ≤ k + (2m − 3) ≤ k + 4d − 1; total length O(n + d). The reduced solution and its matching yield a solution of S_β.

(⇐) Given a solution of S_β, substitute. Ŵ is a concatenation of piece values arranged according to the noncrossing graph G, matched pieces being w and \bar w. Induction on the number of pieces: a noncrossing matching of the pieces has an innermost pair that is adjacent after deleting empty pieces, and w \bar w = 1 in F. Hence Ŵ = 1 in F; nothing requires the values to be reduced. ∎

**Remark.** The usual Diekert–Gutiérrez–Hagenah reduction triangulates W and imposes reducedness through rational constraints. Theorem 1.1 needs no constraints: since soundness (⇐) holds for unreduced values, reducedness is only used in the completeness direction. The price is a variable count proportional to d, not to k.

**Corollary 1.2.** If C1 holds with bound n^{g(K)} for K variables, then equations in free groups are solvable in time n^{O(d) + g(k+4d)}: XP in the number of occurrences d. (CONDITIONAL on C1.)

## 2. KU Lemmas 2 and 3 with involution

**Proposition 2.1 (Lemma 2 with involution).** Given a system of twisted word equations over an alphabet with fixed-point-free involution and prescribed lengths ℓ_x, a solution of these lengths can be found or ruled out in time polynomial in the input size plus the expanded lengths.

*Proof.* Vertices: one per letter orbit {a, a^{-1}} and (x, i) for 0 ≤ i < ℓ_x. Expand an occurrence of x into the signed slots ((x,0),+), …, ((x,ℓ_x−1),+), an occurrence of \bar x into ((x,ℓ_x−1),−), …, ((x,0),−), and a constant letter into its orbit vertex with sign + for a and − for a^{-1} (one representative per orbit fixed). Reject if expanded lengths differ. For slots in equal positions add an edge with parity = sign₁ ⊕ sign₂. Run union–find with parity. A cycle of odd parity forces a letter to equal its inverse, which is impossible, so reject. Also reject if a component contains a constant orbit vertex reached with both parities. Otherwise label each component from its constant if it has one, or from an arbitrary letter if it has none, propagating a or a^{-1} by parity. Then σ(\bar x) = \overline{σ(x)} holds by construction, and every edge carries equal letters. ∎

**Proposition 2.2 (Lemma 3 with involution).** Let ψ: Γ* → Σ* commute with the involutions. Write the padded equation (Z unbarred at both ends) as X₀B₁X₁⋯B_mX_m with X_i ∈ A ∪ \bar A, and replace KU's condition (2) by

  ψ(D_i) = L_{i−1} τ(B_i) L′_i,   L_{i−1} = R_X if X_{i−1} = X (else ε),  L′_i = \bar R_X if X_i = \bar X (else ε).

Then σ(X) := ψ(f(X))R_X (X active), σ(X) := τ(X) (X inactive) solves E whenever f solves F. Indeed σ(\bar X) = \bar R_X ψ(f(\bar X)), so the barred occurrences contribute their R-word on the left. With this, the telescoping in KU's proof goes through unchanged and yields ψ(f(side))R_Z on both sides. Finding a certificate with prescribed lengths is one application of Proposition 2.1. ∎

**Status of the rest of KU for involution (assessment, not proof).** KU §3 (periodicity) shortens repetitions by whole periods in every copy of a variable. Reversal preserves periods and \bar x is cut in the mirror position, so the linear-Diophantine shortening (KU Lemmas 4–7) should go through with paired constraints. KU §4 marks length-d prefixes *and* suffixes; the prefix of \bar x is the bar of the suffix of x, so the mark set is closed under the involution. In KU §§5–7 the new alphabet must carry an involution and every recompression-type step must commute with it. That is the step we have not checked. Exponent-of-periodicity bounds for the involution case exist in exponential form (Diekert–Gutiérrez–Hagenah). Hence **Conjecture C1**: systems of twisted word equations with K variables are solvable in n^{K^{O(K)}}.

## 3. Polynomial solution length ⇒ XP in occurrences (free groups)

**Lemma 3.1.** Suppose every solvable free-group equation of length n with d occurrences has a solution whose values have total reduced length ≤ L = L(n,d). Then solvability is decidable in time 2^{O(d)} (L+n)^{O(d)}.

*Proof.* In Theorem 1.1, a reduced solution of length ≤ L gives piece lengths ≤ L. Enumerate β and all piece-length vectors ((L+1)^{O(d)}), and decide each prescribed-length system by Proposition 2.1 in time poly(n + dL). ∎

**Corollary 3.2.** Quadratic equations (each variable occurring at most twice, so d ≤ 2k): if minimal solutions have length polynomial in n with degree independent of k, they are solvable in n^{O(k)}, i.e. XP in k. Kharlampovich–Lysënok–Myasnikov–Touikan (2010) proved NP-completeness for unbounded k. **Flag:** we recall that their NP membership rests on a polynomial bound for minimal solutions of standard quadratic equations. We have not verified the exact form of that bound (in particular, that its exponent does not grow with k). Status: PROVED MODULO that bound.

One variable: polynomial time is known (Bormotov–Gilman–Myasnikov 2009; Ferens–Jeż, cubic time, 2021). We know of no polynomial algorithm for two variables in free groups.

## 4. Power constraints: undecidable at a fixed number of variables

Refines Corollary 2.2 of the existing entry ExistentialTransmissionTheorem, which gives Σ⁰₁-hardness without bounding variables.

**Theorem 4.1.** There is an absolute constant k₀ such that for every group G containing a subgroup ⟨a, b⟩ ≅ Z², the solvability of systems of equations with constants plus constraints x ∈ ⟨y⟩ (y a variable) is undecidable for systems with at most k₀ variables. This includes G = Z² itself, where plain equations are linear systems over Z and are in P for every k. If G is f.g. with decidable word problem, the problem is Σ⁰₁-complete.

*Proof.* Fixed-unknown MRDP (Matiyasevich; explicit universal polynomials by Jones 1982; 11 unknowns over Z by Sun 2021): there is a polynomial P(t, z₁, …, z_ν) ∈ Z[t, z] with fixed ν and a non-recursive set S ⊆ N with s ∈ S ⇔ ∃z ∈ Z^ν P(s, z) = 0. Fix a straight-line program for P using M additions and multiplications. Encode an integer r as a^r. Constant-base membership x ∈ ⟨a⟩ uses a variable y_a with equation y_a = a.

- *Addition*: Z = XY.
- *Transport* a^m ↦ b^m: with a variable u₁ and the equation u₁ = ab, impose v₁ ∈ ⟨u₁⟩, v₁ = X w₁, w₁ ∈ ⟨b⟩. Then v₁ = a^t b^t = a^m b^s and ⟨a⟩ ∩ ⟨b⟩ = 1 give t = m = s, so w₁ = b^m.
- *Multiplication*: u₂ = a w₁ (= a b^m), v₂ ∈ ⟨u₂⟩ (variable base), v₂ = Y w₂, w₂ ∈ ⟨b⟩. Then a^t b^{mt} = a^n b^s, so t = n and w₂ = b^{mn}. Transport back: v₃ ∈ ⟨u₁⟩, v₃ = Z w₂, Z ∈ ⟨a⟩ gives Z = a^{mn}.

Each gate uses ≤ 8 variables. The input s enters only as the constant a^s. Total variables k₀ ≤ 8(M + ν + 2), independent of s. ∎

So in this setting the dependence on k is not merely superpolynomial: the problem is undecidable at fixed k. KU's XP phenomenon is specific to the absence of an injective arithmetic read-out. Free groups and torsion-free hyperbolic groups (no Z²) remain exactly at Question Q2 of ExistentialTransmissionTheorem; KU Theorem 1 does not reach it, because x ∈ ⟨y⟩ is not a word-equation predicate.

## 5. Heisenberg group: systems undecidable at fixed size, single equations decidable

H = H₃(Z) = ⟨a, b | c = [a,b] central⟩, elements a^x b^y c^z.

**Theorem 5.1.** For an absolute constant k₁, solvability of systems of equations with constants in H with ≤ k₁ variables and ≤ k₁ equations is undecidable (only constants vary).

*Proof (gadgets; the method is that of Roman'kov and Duchin–Liang–Shapiro).* The centraliser of a is ⟨a, c⟩, so X a = a X forces X = a^m c^*. Likewise Y b = b Y forces Y = b^n c^*. Then [X, b] = c^m, [a, Y] = c^n and [X, Y] = c^{mn}.

- *Equality of exponents across generators*: [X, b] = [a, Y] forces n = m.
- *Multiplication*: with X ∈ C(a), Y ∈ C(b), Z ∈ C(a), the equation [X, Y] = [Z, b] forces z = mn.
- *Addition*: X₃ = X₁X₂ within C(a); the central junk is irrelevant because only a-exponents are read.

Apply this to the fixed universal P of §4. ∎

Duchin, Liang and Shapiro (2015) proved that single equations in H₃(Z) are decidable. Hence in H the free-monoid collapse of a system into one equation with the same variables (Hmelevskii's trick, valid in free monoids and free groups) fails. The parameter "k" is meaningful only for single equations, and there the complexity at fixed k is open. CONJECTURE (weak): single equations in H₃(Z) with fixed k are decidable in polynomial time. The reduction is to one quadratic Diophantine equation in O(k) unknowns, for which fixed-dimension methods are plausible but not automatic.

## 6. Products: positive transfers of KU Theorem 1

**Theorem 6.1.** Let M = Σ₁* × ⋯ × Σ_r* × N^{Δ} × F₁ × ⋯ × F_s, with F_i finite monoids, each fixed or given by Cayley tables. Equations over M (constants given componentwise) with k variables are solvable in time n · n^{k^{O(k)}} + Σ_i |F_i|^k · poly(n), with SLP output. In particular, trace monoids M(Σ, I) whose dependence relation D is transitive (an equivalence) are covered, since M(Σ,I) ≅ ∏_{classes} Σ_c*.

*Proof.* Equality in a direct product is componentwise and variables x ↦ (x^{(1)}, …) have independent components. So U = V is solvable iff each projected equation is solvable, with the same k variables and length ≤ n. Free factors: KU Theorem 1, restricting to the letters occurring, at most n factors. N^Δ: §7. Finite factors: exhaustive search. ∎

This is the full extent of the positive transfer to trace monoids we can prove. For a general dependence graph, the projection lemma (a family of words is the projection family of a trace iff the projections agree on overlaps) couples the projected equations through constraints π_{Σ_i ∩ Σ_j}(x^{(i)}) = π_{Σ_i ∩ Σ_j}(x^{(j)}). For a singleton overlap these are letter-count equalities, the Büchi–Senger type of constraint. So KU does not apply directly.

## 7. Free commutative monoids (boundary case)

**Proposition 7.1.** (a) A single equation over N^Σ is decidable in time O(nk) for all k. (b) Systems are NP-complete for unbounded k and in P for fixed k.

*Proof.* (a) Letters decouple: for each a ∈ Σ we need Σ_j α_j X_{j,a} = c_a over N, with α_j = (occurrences in U) − (occurrences in V), |α_j|, |c_a| ≤ n, and independent unknowns X_{j,a} for different a. If all nonzero α_j share a sign, use dynamic programming up to |c_a| ≤ n. If the signs are mixed, the equation is solvable iff gcd(α_j) | c_a. Take any integer solution and pick α_p > 0 > α_q. Adding (−α_q)e_j + α_j e_q for α_j > 0, or (−α_j)e_p + α_p e_j for α_j < 0, preserves the sum and raises coordinate j, so all coordinates can be made ≥ 0 (coordinates p, q only grow). (b) Exact cover by 3-sets: one unknown x_S ∈ N per set and, for each element e, the equation Π_{S∋e} x_S = a over {a}*. In the other direction, ILP in fixed dimension is in P (Lenstra 1983). ∎

So in N^Σ a system is not equivalent to a single equation, in contrast with free monoids.

## 8. Obstructions that are not about the method

- **k = 0 is the word problem.** Birget–Ol'shanskii–Rips–Sapir (2002) give f.g. groups with NP-complete word problem. So "fixed k ⇒ polynomial" needs at least a polynomial word problem, and for such groups it fails at k = 0 unless P = NP.
- **Regular constraints at k = 1.** For one variable x with constraints x ∈ L(A₁), …, x ∈ L(A_r) (DFAs) and the trivial equation x = x, solvability is DFA-intersection non-emptiness, PSPACE-complete (Kozen 1977). This holds in free monoids, free groups and trace monoids alike. XP with constraints therefore needs one automaton per variable (then fixed k gives an n^k product automaton). Whether word equations with one NFA per variable are in XP is open; it is not settled by KU.
- **Fixed-point-free involution is used** in Proposition 2.1. For involutions with fixed letters (e.g. plain reversal), odd cycles are allowed and the labelling changes, which is harmless but must be stated.

## 9. Other classes: what blocks a transfer

- **General RAAGs / trace monoids.** Diekert–Muscholl (2006) reduce graph-group equations to free monoids with involution and rational constraints. The construction multiplies variables by a factor depending on the independence alphabet, and the constraints are not one automaton per variable of fixed size. No XP claim follows. Fixed-alphabet trace monoids might still be XP via a KU-style argument on traces; open.
- **Hyperbolic groups.** Rips–Sela canonical representatives and Dahmani–Guirardel reduce to free groups after triangulating, which costs Θ(d) variables. Combined with C1 and an effective Rips–Sela with n^{O(d)} branches, one would get XP in d for torsion-free hyperbolic groups. CONJECTURE.
- **Virtually free groups.** Writing x = f t with t a coset representative of a normal free subgroup F introduces automorphic twists φ_t(f), and y = φ(x) is not a word-equation relation. Exception: G = F × H with H finite, where the product argument of §6 separates the factors. So G = F(A) × H inherits whatever holds for F(A).
- **Free products.** Diekert–Lohrey-type reductions again triangulate, costing Θ(d) variables.
- **Free inverse monoids.** Equations are undecidable (Rozenblat 1985), with decidable fragments (Deis–Meakin–Sénizergues 2007). We did not determine whether Rozenblat's reduction uses a bounded number of variables. Open: undecidable at fixed k?
- **Baumslag–Solitar.** BS(n,n) ⊇ ⟨a^n, t⟩ ≅ Z², so Theorem 4.1 applies with power constraints. BS(1,n) has no Z² (its abelian subgroups have rank 1), so questions of the type of Q2 in ExistentialTransmissionTheorem apply.

## 10. Relation to earlier entries in this collection

- ExistentialTransmissionTheorem, Corollary 2.2: strengthened to fixed k₀ (Theorem 4.1); Q2 unchanged.
- CliffordGluingCreatesBilinearHardness row 1 (free-group analogue of word equations with length constraints): unchanged; KU says nothing about constraints.
- SemilatticeMethodsForManinIndex: unchanged.

## Open questions

1. C1: XP for twisted word equations (needs KU §§5–7 with an involution-compatible alphabet).
2. C2: free-group equations XP in k with unrestricted occurrences. Even two variables: polynomial?
3. Polynomial (for fixed k) minimal-solution length in free groups. By Lemma 3.1 this gives XP in d. Check the exponent in the KLMT quadratic bound.
4. Single equations in H₃(Z) with fixed k: polynomial?
5. Word equations with one NFA constraint per variable: XP?
6. Free inverse monoids: undecidable at fixed k?
7. Question Q2 of ExistentialTransmissionTheorem (x ∈ ⟨y⟩ in free groups) at fixed k.

## Credits

Kumabe–Uezato, hexagon:2612.03778 (AI-generated proof per the source). Makanin; Razborov; Diekert, Gutiérrez, Hagenah (2005); Ciobanu, Diekert, Elder (2016); Bormotov, Gilman, Myasnikov (2009); Ferens, Jeż (2021); Kharlampovich, Lysënok, Myasnikov, Touikan (2010); Diekert, Muscholl (2006); Matiyasevich (trace equations, 1997); Rips, Sela (1995); Dahmani, Guirardel (2010); Rozenblat (1985); Deis, Meakin, Sénizergues (2007); Kozen (1977); Birget, Ol'shanskii, Rips, Sapir (2002); Roman'kov (1977); Duchin, Liang, Shapiro (2015); Matiyasevich, Robinson, Davis, Putnam; Jones (1982); Sun (2021); Lenstra (1983); Hmelevskii (1971); Ciobanu, Garreta (2204.13946); Büchi, Senger (1988); Plandowski, Rytter.
