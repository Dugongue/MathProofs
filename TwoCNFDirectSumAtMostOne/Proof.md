# A direct-sum theorem for 2-CNF encodings: proofs

**Status: written proof, not independently audited.**

## 0. Definitions

V is a finite set of propositional variables and S ⊆ V a set of *inputs*. A *2-CNF* is a finite set of clauses with at most two literals. A 2-CNF φ *encodes* a relation P ⊆ {0,1}^S if an input assignment τ: S → {0,1} extends to a model of φ exactly when τ ∈ P. size(P) is the least number of clauses of a 2-CNF encoding of P (∞ if there is none). For AtMostOne on n inputs write c(n) = size(AMO_n). By Hexagon 2612.00621 (Theorem 1, Remark 11), c(n) ≥ 2n + 4√n − ln n − 51 for n ≥ 1, and Chen's product encoding gives c(n) ≤ 2n + 4√n + O(n^{1/4}).

A coordinate a ∈ S is *constant* on P if all elements of P agree at a.

**Implication graph.** For a 2-CNF φ, the graph G(φ) has the literals as vertices. A clause {a, b} gives the edges ¬a → b and ¬b → a, and a unit clause {a} gives the edge ¬a → a. G(φ) is *skew-symmetric*: u → u' is an edge iff ¬u' → ¬u is one. R(ℓ) is the set of literals reachable from ℓ, with ℓ itself included. *Soundness*: if ℓ' ∈ R(ℓ), every model of φ satisfies ℓ → ℓ'.

**Lemma 1 (closure).** Let φ be a satisfiable 2-CNF and L a set of literals. Put Cl(L) = ⋃_{ℓ ∈ L} R(ℓ). If Cl(L) contains no complementary pair, then φ ∧ ⋀L is satisfiable.

*Proof.* Fix a model σ of φ. Let ν make every literal of Cl(L) true and agree with σ elsewhere. Take a clause {a, b}. If a or b is in Cl(L), the clause is satisfied. If ¬a ∈ Cl(L), the edge ¬a → b gives b ∈ Cl(L). The case ¬b ∈ Cl(L) is the same. For a unit clause {a} with ¬a ∈ Cl(L), we get a ∈ Cl(L), which the hypothesis excludes. So every clause that mentions a variable of Cl(L) is satisfied, and the other clauses are satisfied because ν agrees with σ on their variables. ∎

**Lemma 2 (Baker–Pixley).** The set of models of a 2-CNF is closed under coordinatewise majority, and so is every projection of it. A relation P ⊆ {0,1}^S closed under majority is determined by its projections to pairs of coordinates: τ ∈ P iff τ|_{{a,b}} ∈ P|_{{a,b}} for all a, b ∈ S (a = b allowed). (Baker–Pixley, Math. Z. 143 (1975), for the 3-ary near-unanimity operation majority. Closure under majority is Lemma 2 of 2612.00621.)

In particular P has a 2-CNF encoding iff P is closed under majority. One encoding is the list of forbidden literal pairs.

## 1. The direct-sum theorem

**Theorem 1.** Let S = S_1 ⊔ … ⊔ S_m, and let P_g ⊆ {0,1}^{S_g} be nonempty with no constant coordinate. Put P = P_1 × … × P_m. Every 2-CNF encoding φ of P contains pairwise disjoint subsets φ_1, …, φ_m ⊆ φ such that φ_g encodes P_g and mentions no input outside S_g. Hence

 size(P_1 × … × P_m) = size(P_1) + … + size(P_m).

*Proof.* Let φ encode P. Then φ is satisfiable, and P and every P_g are closed under majority (Lemma 2; P_g is the projection of P to S_g because the other factors are nonempty). Call a literal over S_g an *input literal of g*. Because no coordinate is constant, every input literal of g is true at some element of P_g. Put

 L_g = ⋃ { R(ℓ) : ℓ an input literal of g },  V_g = { variables v : v ∈ L_g and ¬v ∈ L_g }.

*(a) For g ≠ h, L_g ∪ L_h contains no complementary pair.* Suppose w ∈ R(ℓ) and ¬w ∈ R(ℓ'), with ℓ an input literal of g and ℓ' one of h. By soundness, every model of φ satisfies ¬ℓ ∨ ¬ℓ'. But some element of P makes ℓ and ℓ' both true: choose the g- and h-components independently. That element extends to a model, a contradiction.

*(b) The sets V_g are pairwise disjoint, and V_g contains no input outside S_g.* If v ∈ V_g ∩ V_h, then v ∈ L_g and ¬v ∈ L_h, contradicting (a). An input x_t with t ∈ S_h lies in V_h, because x_t and ¬x_t are input literals of h. So x_t ∉ V_g when h ≠ g.

*(c) Forbidden pairs have paths inside V_g.* Call a pair (ℓ, ℓ') of input literals of g on distinct variables *forbidden* if no element of P_g makes both true. Then φ ∧ ℓ ∧ ℓ' is unsatisfiable, since the g-component is already excluded. By Lemma 1, Cl({ℓ, ℓ'}) contains some w and ¬w. They cannot both lie in R(ℓ): by soundness φ would force ¬ℓ, but ℓ is true at some element of P. They cannot both lie in R(ℓ') either. So, after renaming, w ∈ R(ℓ) and ¬w ∈ R(ℓ'). By skew-symmetry the path ℓ' ⇒ ¬w gives a path w ⇒ ¬ℓ'. Concatenating gives a path

 π: ℓ = u_0 → u_1 → … → u_r = ¬ℓ'.

Every u_s lies in R(ℓ) ⊆ L_g. The complemented reversed path ℓ' = ¬u_r → … → ¬u_0 = ¬ℓ is a path of G(φ), so every ¬u_s lies in R(ℓ') ⊆ L_g. Hence every variable on π lies in V_g.

Choose one such path π_{ℓ,ℓ'} for every forbidden pair of g. Let φ_g be the set of clauses of φ that produce an edge of one of these paths. An edge u → u' comes from the clause {¬u, u'}, or from the unit clause {u'} when u = ¬u'. Both endpoints lie on the path, so every variable of a clause in φ_g lies in V_g. By (b), the sets φ_g are pairwise disjoint (every clause has a variable), and φ_g mentions no input outside S_g.

*(d) φ_g encodes P_g.* If τ ∈ P_g, extend τ by elements of the other P_h to an element of P. That element extends to a model of φ ⊇ φ_g. Conversely, let τ ∉ P_g. All one-coordinate projections of P_g are full, so by Lemma 2 there are inputs a ≠ b in S_g such that the literals ℓ, ℓ' made true by τ at a and b form a forbidden pair. The path π_{ℓ,ℓ'} lies in G(φ_g), so every model of φ_g satisfies ℓ → ¬ℓ', and τ does not extend.

So size(P) ≥ Σ size(P_g). The disjoint union of optimal encodings, with their auxiliary variables renamed apart, gives "≤". If some P_g is not closed under majority, then neither is P, and both sides are ∞. ∎

The proof gives more. In any 2-CNF encoding of a product, the clauses that "do the work" for different factors use pairwise disjoint sets of variables. Auxiliary variables can be shared, but sharing never saves a clause.

**Corollary 2 (AtMostOne on disjoint groups).** For disjoint groups of sizes n_1, …, n_m,

 size(AMO_{n_1} × … × AMO_{n_m}) = c(n_1) + … + c(n_m) ≥ Σ_g (2n_g + 4√n_g − ln n_g − 51),

for groups of size ≥ 1 (the lower bound is the one of 2612.00621, applied group by group). Groups of size 1 contribute 0. For size ≥ 2, AMO has no constant coordinate. This holds for every 2-CNF, with arbitrary sharing of auxiliary variables between groups.

## 2. ExactlyOne on disjoint groups

**Theorem 3.** Let S = S_1 ⊔ … ⊔ S_m with every |S_g| = n_g ≥ 3. Let φ be a CNF encoding of EO_{n_1} × … × EO_{n_m} (exactly one true input in each group), in which every clause with at least three literals consists of positive input literals only. Then

 |φ| ≥ Σ_g (c(n_g) + 1).

This is tight: take an optimal 2-CNF for AMO on each group plus the clause ⋁S_g. For m = 1 it is the ExactlyOne theorem of the package EncodingAndPackingCorollaries.

*Proof.* Let ψ be the clauses of φ with at most two literals, and 𝓛 the others ("long clauses"). Models of φ are models of ψ. The projection M of Mod(ψ) to the inputs is closed under majority (Lemma 2).

*(i) Every long clause contains a whole group.* If a long clause Q misses some input i_g ∈ S_g for every g, then the assignment making exactly the x_{i_g} true lies in the product and extends to a model of φ. That model falsifies Q, since Q has only positive input literals.

*(ii) Every legal AMO pattern lies in M.* Let τ have at most one true input per group. By Lemma 2 it suffices to check pairs and single coordinates against models of φ. A true input together with a true input of another group: choose those two in an EO assignment. A true input x_a together with a false input x_c: if c is in the group of a, any EO assignment with x_a true works; otherwise choose the true input of c's group different from c (n_g ≥ 2). Two false inputs c, d: if they are in different groups, or in the same group as a third input e, choose an EO assignment avoiding them; this is possible because n_g ≥ 3.

*(iii) No pattern with two true inputs in one group lies in M.* Let ν ∈ Mod(ψ) make x_i and x_j true, with i ≠ j in S_g. By Lemma 2, applied to the pattern "x_i = x_j = 1, the other inputs of S_g = 0, exactly one chosen input true in each other group", this pattern lies in M. Indeed, each pair of its literals is realised by ν (for the pair x_i, x_j) or by a model of φ (for every other pair). Its model satisfies every long clause by (i), since every group has a true input. So it is a model of φ with two true inputs in S_g, a contradiction.

By (ii) and (iii), ψ encodes AMO_{n_1} × … × AMO_{n_m}, so |ψ| ≥ Σ c(n_g) by Theorem 1.

*(iv) At least m long clauses.* Fix g. Suppose every long clause that contains S_g also contains another whole group. Consider the pattern "S_g all false, exactly one true input in every other group". Each pair of its literals is realised by a model of φ (for two false inputs of S_g use a third input, n_g ≥ 3), so the pattern lies in M by Lemma 2. Its ψ-model satisfies every long clause, because by (i) and the assumption each long clause contains a whole group other than S_g, and that group has a true input. This gives a model of φ with no true input in S_g, a contradiction. So some long clause Q_g contains S_g and no other whole group. The clauses Q_g are distinct for distinct g. Hence |𝓛| ≥ m. ∎

## 3. Remarks

- Theorem 1 needs no minimality assumption and no restriction on positive input literals. The argument uses only Lemma 1 (closure is complete for 2-CNF) and majority closure.
- Theorem 1 concerns 2-CNF size only; Lemma 1 has no analogue for wider clauses. Whether the 3-CNF optimum for AMO, 2n + 2√(2n) + O(n^{1/3}) (Krapivin–Przybocki–Subercaseaux), is additive over disjoint groups is not addressed here.
- Constant coordinates are excluded for a reason: a forced literal can be forced through auxiliary variables shared between factors, and the path argument in (c) then breaks. The statement for factors with constant coordinates is left open.

## References

- Hexagon 2612.00621, L. V. H. Le, *Every 2-CNF Encoding of AtMostOne Has at Least 2n + 4√n − o(√n) Clauses* (lower bound for c(n); majority closure).
- K. A. Baker, A. F. Pixley, Polynomial interpolation and the Chinese remainder theorem for algebraic systems, Math. Z. 143 (1975).
- B. Aspvall, M. F. Plass, R. E. Tarjan, A linear-time algorithm for testing the truth of certain quantified boolean formulas, Inf. Process. Lett. 8 (1979) (implication graphs).
- J.-C. Chen, A new SAT encoding of the at-most-one constraint, ModRef 2010.
- P. Kučera, P. Savický, V. Vorel, A lower bound on CNF encodings of the at-most-one constraint, Theor. Comput. Sci. 762 (2019).
- A. Krapivin, B. Przybocki, B. Subercaseaux, Near-optimal encodings of cardinality constraints, SAT 2026.
