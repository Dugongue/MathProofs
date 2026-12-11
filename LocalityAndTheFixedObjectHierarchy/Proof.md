# Locality and the fixed-object hierarchy: proofs

Status: informal, not independently audited.

## 0. Definitions

Languages are finite and relational; a function symbol is replaced by its graph and a constant by a unary predicate. A structure M is *computable* if its universe is ℕ and its atomic diagram is decidable.

The **Gaifman graph** G(M) has vertex set M, and an edge between a ≠ b whenever a and b occur together in some tuple of some relation of M. d(·,·) is the path distance (∞ between components), and for a finite set F, d(F, b) = min_{a∈F} d(a, b). G(M) is *locally finite* if every vertex has finite degree. For a function f this means that f is finite-to-one. M is *highly computable* if it is computable, G(M) is locally finite, and the map a ↦ (finite list of neighbours of a) is computable.

A **pe formula** is built from atoms with ∧, ∨, ∃. Every pe formula is equivalent to a finite disjunction of **pp formulas** ∃x̄ θ, θ a conjunction of atoms. Parameters are elements of M named by constants. The **pe-diagram** D(M) is the set of pe sentences with parameters true in M. For computable M it is c.e.

A **port** is an injective computable map ν : ℕ → M^k. For a formula φ(z̄) with parameters, its answer set along ν is A_φ = {n : M ⊨ φ(ν(n))}. For φ(ȳ, z̄) the *sections* are S_e = {n : M ⊨ φ(ν(e), ν(n))}. (W_e) is a standard numbering of the c.e. sets and K = {e : e ∈ W_e}.

**Levels** (M computable):
- L0: D(M) is undecidable;
- L1: D(M) is Σ⁰₁-complete (equivalently K ≤_m D(M));
- L2: some pe φ(z̄) with parameters and some port have A_φ Σ⁰₁-complete;
- L3: some pe φ(ȳ, z̄) with parameters and some port have S_e = W_e for every e. We call M *programmable*.

First-order versions L2^fo and L3^fo use first-order formulas instead.

**Lemma 0.1.** L3 ⇒ L2 ⇒ L1 ⇒ L0, and L3^fo ⇒ L2^fo.

*Proof.* L3 ⇒ L2: fix e₀ with W_{e₀} = K and put ψ(z̄) = φ(ν(e₀), z̄), using ν(e₀) as parameters; then A_ψ = K. L2 ⇒ L1: n ↦ the sentence φ(ν(n)) (parameters ν(n), computable) many-one reduces the Σ⁰₁-complete set A_φ to D(M). L1 ⇒ L0 is trivial. The first-order statement is the same argument. ∎

At L3 the conclusions of FixedObjectUniversalityForDecisionProblems, Cor. 2.2 hold verbatim for the sections of the one formula φ: R_e = ∅ is Π⁰₁-complete, R_e finite Σ⁰₂-complete, cofinite Σ⁰₃-complete, decidable Σ⁰₃-complete, Turing-complete Σ⁰₄-complete, and Rice's theorem holds. These are statements about index sets of c.e. sets transported along e ↦ e.

## 1. Creation collapses the hierarchy (Theorem A)

**Theorem 1.1.** Let M be computable and suppose M pe-interprets N = (ℕ, 0, 1, +, ×) or N = (ℤ, 0, 1, +, ×) with parameters ā. Then M is programmable.

*Proof.* By DPRM there is a polynomial Q(a, b, x₁, …, x_m) with integer coefficients such that n ∈ W_e ⟺ ∃x̄ ∈ ℕ^m Q(e, n, x̄) = 0 (a universal Diophantine relation; Jones, J. Symbolic Logic 47 (1982), gives explicit ones). If N = (ℤ, +, ×), replace each x_i by a sum of four squares (Lagrange). Write the resulting existential formula as a pe formula χ(a, b) of N.

Let the interpretation be given by pe formulas δ (domain D ⊆ M^k), ε (equivalence E) and pe definitions of 0, 1, +, ×. By the translation lemma (ExistentialTransmissionTheorem, Lemma 0.1) there is a pe formula χ*(ȳ, z̄, ā) of M such that for tuples s, t ∈ D representing a, b: M ⊨ χ*(s, t, ā) ⟺ N ⊨ χ(a, b).

*The port.* For n ∈ ℕ, the statement "t represents n" is the pe formula ∃u₀ … u_n (u₀ represents 0 ∧ u_{i+1} = u_i + 1 ∧ t E u_n). Its truth for a given t is certified by a finite list of witnesses, checked on the decidable atomic diagram. Search all pairs (t, certificate) and let ν(n) be the first t found. This search terminates because representatives exist, ν is computable, and ν is injective because representatives of different integers are not E-equivalent, hence different. Then M ⊨ χ*(ν(e), ν(n), ā) ⟺ n ∈ W_e. ∎

**Corollary 1.2.** If M satisfies the two keys of ExistentialTransmissionTheorem (a pe-definable abelian group of rank ≥ 2 with pe-definable cyclic membership), then M is programmable. *Proof:* by Theorem 2 of that package, M pe-interprets (ℤ, +, ×). Apply Theorem 1.1. ∎

**Remark 1.3 (size).** The fixed formula has at most k·(m′ + c) existential variables, where m′ is the number of unknowns of a straight-line form of the universal polynomial and c depends on the interpretation. With Jones' 9-unknown universal relation over ℕ this is an explicit number for each interpretation. We do not optimise it.

## 2. The locality obstruction (Theorem B)

Fix M, parameters c̄, and a port ν. Write ν(n) also for the finite set of its coordinates. Say that ν is **locally finite in M** if for every finite F ⊆ M and every R ∈ ℕ the set {n : d(F, ν(n)) ≤ R} is finite. If G(M) is locally finite, then every ball is finite, and since ν is injective, every port is locally finite.

**Lemma 2.1 (distance bound).** Let ∃x̄ θ be a pp formula with free variables w̄ and parameters c̄. Let H be the graph on the variables and parameter symbols of θ, with an edge between two of them if they occur together in an atom. Let L be the number of vertices of H. In every assignment satisfying θ in M, any two vertices in the same component of H take values at Gaifman distance ≤ L.

*Proof.* An atom R(…, u, …, v, …) puts the values of u and v in a common tuple of R, so they are equal or adjacent. An equality atom gives distance 0. A path in H of length ≤ L − 1 gives distance ≤ L − 1. ∎

**Theorem 2.2 (pe locality).** Let ν be locally finite in M, and let φ(ȳ, z̄) be a pe formula with parameters c̄, written as a disjunction of J pp formulas. There are pp formulas β₁(z̄), …, β_J(z̄) *without parameters* such that, with B_j = {n : M ⊨ β_j(ν(n))}, for every e there are J(e) ⊆ {1, …, J} and a finite set F_e with

  S_e Δ ⋃_{j∈J(e)} B_j ⊆ F_e.

In particular the sections S_e fall into at most 2^J classes modulo finite sets, and M is not programmable through ν with any pe formula.

*Proof.* Let φ = ⋁_{j≤J} ∃x̄_j θ_j. For each j form H_j as in Lemma 2.1, and let L be the maximum of the L_j. Call a component of H_j *linking* if it contains a z-variable and also a y-variable or a parameter symbol. Fix e and put F_e = {n : d(c̄ ∪ ν(e), ν(n)) ≤ L}, which is finite because ν is locally finite.

Let n ∉ F_e. If disjunct j has a linking component, it is false at (ν(e), ν(n)), by Lemma 2.1. If disjunct j has no linking component, split θ_j into three conjunctions: θ_j^y, the components containing a y-variable or a parameter; θ_j^z, the components containing a z-variable; and θ_j^0, the remaining components, which have no free variables and no parameters. These three share no variables, so

  M ⊨ ∃x̄_j θ_j(ν(e), ν(n)) ⟺ M ⊨ α_j(ν(e)) ∧ β_j(ν(n)) ∧ σ_j,

with α_j = ∃(variables of θ_j^y) θ_j^y, β_j = ∃(variables of θ_j^z) θ_j^z and σ_j = ∃(variables of θ_j^0) θ_j^0. β_j has no parameters, and σ_j is a sentence without parameters. (For a disjunct with a linking component, β_j is not needed; such j never enter J(e).) Put J(e) = {j : disjunct j has no linking component, M ⊨ α_j(ν(e)) and M ⊨ σ_j}. Then for n ∉ F_e, n ∈ S_e ⟺ n ∈ ⋃_{j∈J(e)} B_j.

There are at most 2^J sets ⋃_{j∈J(e)} B_j. The c.e. sets fall into infinitely many classes modulo finite sets (for instance {0, …, m}, m ∈ ℕ, together with ℕ), so the sections cannot be all the W_e. ∎

**Theorem 2.3 (first-order locality).** Under the same hypothesis, for every first-order formula φ(ȳ, z̄) with parameters c̄, there are finitely many sets T₁, …, T_m ⊆ ℕ, depending only on φ, such that each section S_e agrees, outside a finite set, with a union of some of the T_i. Hence M is not programmable through ν even with first-order formulas.

*Proof.* By Gaifman's theorem (Gaifman, Proc. Herbrand Symposium 1982, cited by name), φ(c̄, ȳ, z̄), with c̄ treated as free variables, is equivalent in all structures to a Boolean combination of basic local sentences and of r-local formulas ψ(c̄, ȳ, z̄), for some r. An r-local formula about a tuple w̄ is one whose truth depends only on the substructure induced on the r-neighbourhood N_r(w̄), with w̄ named.

Let q be the quantifier rank of the local formulas involved. Fix e and let n satisfy d(c̄ ∪ ν(e), ν(n)) > 2r + 1. This fails only for finitely many n. Then N_r(c̄ ν(e)) and N_r(ν(n)) are disjoint, and no relation tuple meets both: such a tuple would join points at distance ≤ 1. So the induced substructure on N_r(c̄ ν(e) ν(n)) is the disjoint union of the induced substructures on the two neighbourhoods. By the Ehrenfeucht–Fraïssé argument for disjoint unions (Feferman–Vaught), the truth of a rank-q formula in a disjoint union with named tuples is determined by the rank-q theories of the two parts with their tuples. In a finite relational language there are finitely many rank-q theories, say τ₁, …, τ_m for the part (N_r(ν(n)), ν(n)). Put T_i = {n : (N_r(ν(n)), ν(n)) has rank-q theory τ_i}. Hence, for all n outside a finite set, φ(c̄, ν(e), ν(n)) is a fixed Boolean function of three things: the rank-q theory of (N_r(c̄ ν(e)), c̄ ν(e)), which depends on e only; the index i with n ∈ T_i; and the finitely many basic local sentences, which are constants. So S_e agrees outside a finite set with a union of some T_i, and there are at most 2^m such unions. Conclude as in 2.2. ∎

## 3. Highly computable structures (Theorem C)

**Theorem 3.1.** Let M be highly computable, ν a port, and φ(z̄) a pe formula with parameters c̄. Then A_φ is decidable. The same holds for first-order φ.

*Proof (pe).* Write φ = ⋁_j ∃x̄_j θ_j, and let H_j, L be as in §2, now with only z-variables free. For n with d(c̄, ν(n)) > L, the argument of Theorem 2.2 gives φ(ν(n)) ⟺ ⋁_{j ∈ J₀} β_j(ν(n)), with J₀ a fixed set of indices: the disjuncts without a component containing both a z-variable and a parameter, whose parameter part and sentence part hold. J₀ is a finite amount of information. Every variable of β_j lies in a component containing a z-variable, so in a satisfying assignment it takes a value within distance L of ν(n) (Lemma 2.1). Hence β_j(ν(n)) holds iff it holds with all witnesses in the finite ball N_L(ν(n)). That ball is computable from ν(n) by iterating the neighbour function, and the atoms are decidable on it. So β_j(ν(n)) is decidable uniformly in n. The finitely many n with d(c̄, ν(n)) ≤ L form a finite set: it is computable from the ball N_L(c̄), and its members are finitely many exceptions. So A_φ is decidable.

*First-order.* Use the Gaifman decomposition as in 2.3. For n far from c̄, φ(ν(n)) is a fixed Boolean function of finitely many constant bits and of the rank-q theory of (N_r(ν(n)), ν(n)). That theory is computable, because the induced substructure on the ball is a computable finite structure. ∎

So in a highly computable structure L2 and L2^fo fail, whatever the degree of D(M).

## 4. Separations (Theorem D)

All three examples are computable structures with locally finite Gaifman graphs, so none is programmable (Theorem 2.3).

### 4.1 L1 without L2

Fix a computable enumeration of K in which at most one element enters at each stage. Build an infinite word w ∈ {0, 1}^ℕ: start with "1". At stage s append "1", and if e enters K at stage s, append "0^{e+1} 1". The word is computable. Its maximal 0-runs have lengths exactly {e + 1 : e ∈ K}, because each run is preceded and followed by 1.

Let W_K = (ℕ, Z, S, P₀, P₁), where Z = {0}, S is the successor graph and P_i = {x : w_x = i}. Its Gaifman graph is the path, which is highly computable.

- L1: e ∈ K ⟺ W_K ⊨ ∃x (P₁(x) ∧ P₀(x+1) ∧ … ∧ P₀(x+e+1) ∧ P₁(x+e+2)), where x + k abbreviates k applications of S, written with auxiliary variables. So K ≤_m D(W_K), and D(W_K) is c.e.
- Not L2: Theorem 3.1.

### 4.2 L2 without L3

Let A_H = (ℕ, 0, S, f) be the algebra of ExistentialTransmissionTheorem, Thm 4.2: f(⟨e, t⟩) = 2e if the e-th machine halts at exactly step t, and f(⟨e, t⟩) = 2⟨e, t⟩ + 1 otherwise. It is computable, and f is injective. So every vertex has at most four neighbours, S(x), S⁻¹(x), f(x) and f⁻¹(x), and the Gaifman graph is locally finite. (It is not highly computable: f⁻¹ on even numbers needs the halting set.)

- L2: with ν(n) = n and φ(z) = ∃x f(x) = z, A_φ = range(f). Then e ∈ K ⟺ 2e ∈ range(f), so A_φ is Σ⁰₁-complete.
- Not L3, not even L3^fo: Theorem 2.3.

### 4.3 L0 without L1

Let A be a c.e. set that is neither computable nor Turing-complete (Friedberg–Muchnik), with a computable enumeration in which at most one element enters at each stage. Build w_A: start with "1". At stage s append 1^{s+1}, and if a enters A at stage s, append 0^{a+1}. Let W_A be as in 4.1. It is highly computable.

*Claim.* D(W_A) ≡_T A. So D(W_A) is undecidable and not Σ⁰₁-complete.

(≥) a ∈ A ⟺ the pattern 1 0^{a+1} 1 occurs in w_A, a pe sentence.

(≤) A pe sentence with parameters is a disjunction of pp sentences ∃x̄ θ. Split θ into components (Lemma 2.1). A component containing a parameter, or the constant Z, has all its values within distance L of known elements. It is decided by searching the computable finite ball. A parameter-free component describes a *pattern*: after solving the S-equalities, which fail outright or fix all variables of the component as offsets from one of them, it asks whether some position p has w_A[p + o] = λ_o for o in a finite set O ⊆ [0, L], with prescribed letters λ_o. Decide this with oracle A as follows. Let s₀ = L + 1. The prefix of w_A written before stage s₀ is finite and computable; check every occurrence of the pattern that meets it. After stage s₀ every 1-run between two 0-runs has length > L, so a window of length ≤ L + 1 beyond the prefix meets at most one maximal 0-run.
- If the pattern has two prescribed 0s with a prescribed 1 between them, it needs two 0-runs, so it can occur only in the prefix.
- If it prescribes no 0, it occurs, inside a long 1-run.
- Otherwise let I be the interval from its first to its last prescribed 0. It occurs beyond the prefix iff some 0-run written after stage s₀ has length ℓ with |I| ≤ ℓ ≤ |I| + g, where g is the number of unprescribed positions between I and the nearest prescribed 1s; g = ∞ on a side without a prescribed 1. Such runs come from elements a ∈ A entering after stage s₀, with ℓ = a + 1. If g < ∞ this is a question about finitely many a: ask the oracle, and for those in A find their stage by running the enumeration. If g = ∞ the answer is yes, because A is infinite (it is noncomputable) and only finitely many elements enter before stage s₀.

So every pp sentence is decided with oracle A, uniformly. ∎

This improves ExistentialTransmissionTheorem Thm 4.1, whose example is not computable.

## 5. Where the hierarchy collapses

The following classes satisfy **L0 ⇔ L3**: if the uniform problem is undecidable, one fixed object is programmable, and otherwise every fixed object is decidable. In each class the hard side is creation (Theorem 1.1 or a direct pinned interface), and the ports are the natural integer markings of the cited package.

| Class | decidable side | programmable side | source |
|---|---|---|---|
| rings finitely generated as abelian groups | A² finite | A² infinite (pe-interprets (ℤ,+,×)) | ExistentialTransmissionTheorem Thm 5.1 (Garreta–Miasnikov–Ovchinnikov + Koymans–Pagano) + Theorem 1.1 |
| finitely generated nilpotent groups | virtually abelian (semilinear answer sets) | not virtually abelian | FixedSystemUniversalityInNilpotentGroups (modulo the bilinear compiler) |
| SL_n(ℤ) | n = 2 (virtually free, Diekert–Elder) | n ≥ 3 | FixedSystemsInArithmeticGroupsAndMinimality |
| one-term realisation for integral bilinear forms | rank ≤ 2 | rank ≥ 3 | RankLawForIntegralBilinearForms (modulo Diekert–Elder) |
| matrix completion over ℤ | rank ≤ 2 | rank ≥ 3 | RankTwoIntegerMatrixCompletionIsDecidable; FixedObjectUniversalityForDecisionProblems Thm 4.3 |
| rank-3 matroids over ℚ | (none: undecidable) | one fixed matroid | FixedMatroidUniversality |
| fields | e.g. ℝ, ℚ_p, algebraically closed | ℚ and every field pe-interpreting ℤ | Theorem 1.1 with Bhargava–Burungale 2611.16130 |
| bounded-degree configurations | point degree ≤ 2 (linear time) | point degree 3 over ℚ | DesarguesForcingAndTheConcurrenceWallAtThree for the decision wall; a fixed degree-3 configuration with marked cross-ratios is being written in this same series (FixedConfigurationsAreUniversalOnlyArithmetically) |

Outside such classes the collapse fails (§4), and Theorem 2.3 identifies the obstruction: local finiteness along the port. Algebraic structures never have it, because in a group, ring or module the product relation puts each element in a tuple with every other element.

## 6. Addition links imported data (Theorem E)

Let ⟨e, n, t⟩ be a computable bijection ℕ³ → ℕ with e, n ≤ ⟨e, n, t⟩. Fix a standard enumeration in which each n enters W_e at most once. Call k = ⟨e, n, t⟩ *active* if n enters W_e at exactly stage t, and write (e_k, n_k) = (e, n). Put A_k = 8^{k+10} and

  P₁ = {A_k}, P₂ = {A_k + e_k}, P₃ = {A_k − e_k}, P₄ = {A_k + n_k}, P₅ = {A_k − n_k}  (k active),
  P = ⋃_{i=1}^{5} {5x + i : x ∈ P_i}.

*P is decidable.* Given y, write y = 5x + i with 1 ≤ i ≤ 5. At most one k satisfies |x − A_k| ≤ k, since consecutive A_k differ by more than 2k + 2. Find it, decode k, decide activity by running the enumeration for t steps, and compare offsets.

*Sparseness.* All elements lie within 5k + 5 of 5A_k for some k, and 5A_{k+1} = 8 · 5A_k. So an interval [N, 2N] meets at most one cluster, which has at most five elements.

**Theorem 6.1.** With φ(y, z) = ∃p [P(5p+1) ∧ P(5(p+y)+2) ∧ P(5(p−y)+3) ∧ P(5(p+z)+4) ∧ P(5(p−z)+5)], for all e, n ∈ ℕ:

  (ℤ, +, 0, 1, P) ⊨ φ(e, n) ⟺ n ∈ W_e.

*Proof.* (⇐) If n enters W_e at stage t, then k = ⟨e, n, t⟩ is active, and p = A_k is a witness.

(⇒) Let p be a witness. P(5p + 1) gives p ∈ P₁, so p = A_k with k active. P(5(p − e) + 3) gives p − e ∈ P₃, so A_k − e = A_j − e_j with j active.
- If j > k then A_j ≥ 8A_k and e_j ≤ j < 7A_k, so A_j − e_j > A_k ≥ A_k − e. This is impossible.
- If j < k then e = A_k − A_j + e_j ≥ A_k − A_{k−1} = (7/8)A_k, and e ≤ A_k because e_j ≤ j < A_j. Now P(5(p + e) + 2) gives A_k + e = A_i + e_i with i active. But A_k + e lies in [(15/8)A_k, 2A_k]. Every A_i + e_i with i ≤ k is at most A_k + k < (15/8)A_k, and every one with i > k is at least 8A_k > 2A_k. This is a contradiction.

So j = k and e = e_k. The same argument with P₄ and P₅ gives n = n_k. Since k is active, n ∈ W_e. ∎

So (ℤ, +, P) is programmable through ν(n) = n. Its Gaifman graph is not locally finite, because every element meets every other in the addition relation. The predicate is sparse and decidable, and the information it carries is imported, not created. Whether (ℤ, +, P) interprets (ℤ, +, ×) is open (README, question 2).

**Remark 6.2 (why both signs).** The points A_k ± e_k are what stops a large port value from reaching a later block. Without P₃, a value e ≈ A_{k'} − A_k could read the block k′ from the marker of block k. The two-sided test pins the port to the block of its marker. The same device works for any finite number of ports.

## 7. Self-check

- Theorem 2.2: the factorisation uses only that distinct components share no variables. The finite exceptional set depends on e, which is allowed because the conclusion is modulo finite sets. The count 2^J does not depend on e.
- Theorem 2.3: the disjoint-union step needs that no relation tuple meets both neighbourhoods. Distance > 2r + 1 gives this: such a tuple would make a point of one neighbourhood adjacent to a point of the other, giving distance ≤ 2r + 1 between the centres.
- §4.3: "A infinite" is used for windows with an unbounded side. The prefix check is finite, and the stage of each a ∈ A is found by running the enumeration.
- Theorem 6.1: the only inequalities used are A_{k+1} = 8A_k, e_k, n_k ≤ k < A_k/8, and A_k + k < (15/8)A_k. All hold because A_k = 8^{k+10}. Negative witnesses p are excluded by P(5p + 1), since P₁ ⊆ ℕ.
- §5 table: the rows cite results proved in the named packages. Where those are modulo a named theorem (Diekert–Elder, the bilinear compiler), the collapse inherits that status.
