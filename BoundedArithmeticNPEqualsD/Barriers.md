# Incompleteness, existentially closed models, oracles, model constructions

> **Status.** Informal written proofs, self-checked once by a second reader, for review. Part of [Bounded arithmetic proves NP = D](README.md). Novelty was not checked by a literature search unless stated.

S₂ ⊬ MRDP is **not** proved, and no contradiction was found from S₂ ⊢ MRDP. Instead §3 proves a barrier showing why arguments from incompleteness cannot give one unless they use something that fails with an oracle. The unconditional unprovability results are in §2 (oracle version) and §5 (open induction with #).

| | Result | Status |
|---|---|---|
| 2.1 | With a bare predicate α as oracle, even NP = D fails. The right relativization lets one query ask for a list | proved |
| 2.2 | With that form, Theorem A and its Corollary relativize | proved |
| 2.4 | S₂(α) + all true Π₁ arithmetic ⊬ MRDP(α) (not with all true arithmetic, which contains exp) | proved (easy) |
| 2.5 | Stronger: "f is injective from [0,a] into [0,a)" has no Diophantine definition in S₂(f), though it is always false in N | proved from a cited lower bound |
| 3.1 | **Barrier.** A finite, true theory T* ⊇ S₂(α), interpretable in Q, *does* prove MRDP(α) | proved |
| 4.1–4.5 | E.c. models: coNP is Diophantine there; no model companion; they refute Con(T); they refute exp | proved, 4.4–4.5 in a sketched Herbrand form |
| 4.6 | Amalgamation of cofinal extensions ⟺ a statement on provably disjoint NP pairs, implied by MRDP | proved |
| 5.1 | **Every infinite element of every countable model of S¹₂ (even of true arithmetic) becomes composite in a cofinal extension satisfying open induction, with #** | proved from cited standard algebra |

I made no literature search for this file. "Cited" means from memory. No novelty is claimed.

Conventions as in Consequences.md §0. L_ar = {0,1,+,·,≤}. "Model" of T ⊇ S¹₂ may be read as a semiring. For M ⊆ N ⊨ S₂ the *hull* of M in N is {y ∈ N : y ≤ some m ∈ M}; it is an initial segment closed under #, so bounded formulas are absolute between it and N. PV functions are polynomial-time functions with their S¹₂-definitions.

---

## 1. Three easy reductions

**1.1.** S₂ ⊢ MRDP ⟺ S₂ + BΣ₁ ⊢ MRDP. *Proof.* An instance of MRDP is Π₂, and S₂ + BΣ₁ is Π₂-conservative over S₂ (cited). ∎

**1.2.** S₂ ⊢ MRDP ⟺ S₂ + ¬exp ⊢ MRDP. *Proof of ⇐.* By Consequences.md A1(6) it suffices that a cofinal pair M ⊆ N of models of S₂ is elementary for bounded formulas. The condition y = 2^e is polynomial time, hence absolute (A2). If N ⊨ exp, then for e ∈ M, 2^e lies below some m ∈ M, and M computes it from m and e; so M ⊨ exp. If M ⊨ exp, so does N, since exp is monotone and M cofinal. So both satisfy exp or both ¬exp, and each of S₂+exp (C2), S₂+¬exp (assumption) proves MRDP. Bounded formulas and their negations are then preserved. ∎

**1.3. End extensions (cited, Wilkie–Paris).** It is sometimes stated that every countable model of S₂+BΣ₁ has a proper end extension to a model of S₂. As far as I remember, this is known only under extra assumptions, one being that the bounded hierarchy provably collapses. MRDP implies that collapse. So: *one countable model of S₂+BΣ₁ with no proper end extension to a model of S₂ would refute MRDP.* None is known.

---

## 2. The relativized version

### 2.1. The naive version is wrong

Let α be a new predicate, usable in atomic formulas only. Call a formula naive-Diophantine if it is ∃y θ with θ open in L_ar(α).

**Proposition.** "∀i<|x| α(i)" is not naive-Diophantine, not even in truth. So naively S¹₂(α) ⊬ NP = D, and IΔ₀(α)+exp ⊬ MRDP.

*Proof.* Suppose ∃y θ(x,y) is equivalent to it in (N,α) for every α. θ contains k atoms with α. Take |x| > k and α = N. Some y satisfies θ(x,y), and its truth depends on at most k values of α. Remove from α some i < |x| that is not among them. θ(x,y) remains true, the sentence becomes false. ∎

The naive version thus destroys the theorem of Gaifman and Dimitracopoulos, and its failure says nothing.

### 2.2. The right version

Let **α̂(w)** be the number whose i-th bit is the truth value of α((w)_i), i < lh(w). In S¹₂(α) it is total (comprehension for Δᵇ₁(α) over lengths), and |α̂(w)| ≤ |w|. A formula is **Diophantine(α)** if it is ∃y p(x,y,α̂(y₁)) = q(x,y,α̂(y₁)), with p, q polynomials over N, y₁ the first component of y.

**Theorem 2.2.**
1. S¹₂(α) proves that every Σᵇ₁(α) formula is Diophantine(α).
2. For bounded T(α) ⊇ S¹₂(α): T(α) ⊢ MRDP(α) (every bounded formula of L₂(α) is Diophantine(α)) ⟺ T(α) proves that every Πᵇ₁(α) formula is Σᵇ₁(α).
3. IΔ₀(α)+exp ⊢ MRDP(α).

*Proof.* (1) By the usual normal form, S¹₂(α) proves φ(x) ↔ ∃z,w,v [R(x,z,w,v) ∧ v = α̂(w)], R polynomial time without α: z codes an accepting computation, w the list of its queries, v the answers. By Theorem A, R is ∃u p(x,z,w,v,u) = q(x,z,w,v,u) in S¹₂. Substitute v = α̂(w).
(2) Consequences.md A1 (1⇒3⇒1) word for word; Parikh's theorem relativizes. (Diophantine(α) with bounded y is Σᵇ₁(α).)
(3) Consequences.md C1 and C2 word for word. ∎

So here the true theorems survive. This is the version used below.

### 2.3. Theorems of the project that relativize
Theorem A, the Corollary, Consequences.md A1–A3, B1, B2, C1, C2, D1, E1; Parikh, Buss and Herbrand witnessing; Gödel's theorems; §4 below.

### 2.4. It fails

*Caution.* With *all* true sentences of L_ar added, the statement is false: that theory contains exp, so it proves MRDP(α) by 2.2(3). (Solutions may then list all of [0,x].) True sentences must be restricted to bounded ones, so that Parikh's theorem applies.

**Theorem 2.4.** Let Th₁ be the set of all true Π₁ sentences (∀ bounded) of L_ar. S₂(α) + Th₁ does not prove that "∀y≤x ¬α(y)" is Diophantine(α).

*Proof.* This theory is bounded, so by Parikh solutions, if any, can be taken with y ≤ t(x), t a term, hence with at most |x|^c queries. Let α = ∅ and |x|^c ≤ x. The formula is true, so a solution exists; some y ≤ x is not queried. Adding it to α keeps the solution and falsifies the formula. ∎

### 2.5. It fails even for a formula with trivial truth value

2.4 only reflects NP ≠ coNP for some oracle. Here is a failure which comes from weak induction alone. Let f(x) be the number with bits α(x,j), j < |x|. (As f(x) < 2^{|x|}, all values below a are available at the x with |x| ≥ |a|; to reach all x ≤ a write f(x) := bits α(x,j), j < |a|, with a as a parameter.) Let

 **inj(a)** := ∀x≤a f(x)<a ∧ ∀x<x′≤a f(x) ≠ f(x′).

It is Πᵇ₁(α), and false for every a ∈ N, every α. So in truth it is defined by 0 = 1.

**Theorem 2.5.** S₂(α) + Th₁ does not prove that inj(a) is Diophantine(α). So the same holds for each T^i₂(α).

*Proof.* Suppose S₂(α)+Th₁ ⊢ inj(a) ↔ ∃y E(a,y), E being the equation p = q with α̂. By Parikh, S₂(α)+Th₁ ⊢ ¬inj(a) ∨ ∃y≤t(a) E(a,y).

*(i)* In (N,α) no E(a,y) ever holds, for any α, because inj(a) is false. For fixed numbers a, y, E(a,y) says: for some v of fixed length, α̂(y₁) = v and p(a,y,v) = q(a,y,v). So E(a,y) is a disjunction over v of statements "α takes the values v on the list y₁", where v is restricted to those satisfying the equation. Any such v that is consistent (equal queries get equal answers) is realized by some α. So there is none. Hence each disjunct contains a literal and its negation.

*(ii)* Apply the Paris–Wilkie translation, with a fixed a ∈ N. Sentences of Th₁ become constants ⊤. For some d, c we get, for all a, depth-d Frege proofs of size 2^{|a|^c} of the translation of ¬inj(a) ∨ ∃y≤t(a) E(a,y), where the matrix of E is written as in (i): a disjunction over y ≤ t(a) and over v of contradictory conjunctions of literals. (The disjunction over v is another bounded existential quantifier, v ≤ 2^{|y₁|}.) These are refuted in quasi-polynomial size. Atoms α(x,j) other than those in inj(a) are set to ⊥. So ¬inj(a), in the atoms α(x,j) with x ≤ a, j < |a|, has depth-d proofs of size 2^{|a|^{c′}}.

*(iii)* Substitute ⋁{q_{x,v} : v < a, bit j of v is 1} for α(x,j). This increases the depth by a constant. We get proofs of the functional pigeonhole principle from a+1 to a (with "each x goes to exactly one v" among the hypotheses) of constant depth and size 2^{(log a)^{c″}}. By Krajíček–Pudlák–Woods and Pitassi–Beame–Impagliazzo (cited) such proofs need size 2^{a^ε}, ε > 0 depending on the depth. Contradiction. ∎

**Generally** (same proof of (i)): if a Σᵇ₁(α) formula φ is true for all α in N, and T(α) contains all ∀Πᵇ₁(α) sentences that are true for all α, then T(α) proves ¬φ Diophantine(α) ⟺ T(α) ⊢ φ. So every independent combinatorial ∀Σᵇ₁(α) principle is a counterexample to MRDP(α).

---

## 3. The barrier for incompleteness arguments

Suppose S₂ ⊢ MRDP. Then S₂ is finitely axiomatized, true, interpretable in Q, does not prove Con(Q), has its bounded formulas all Diophantine, and proves some G_i complete. Can this be contradictory? The next theorem gives a theory with an oracle that has all these properties.

**The theory T\*.** α is a predicate of pairs (C,u): C a Boolean circuit with m inputs, u a string of j ≤ m bits. Intended meaning: Q_{j+1}z_{j+1} … Q_m z_m C(u,z) = 1, where Q_i is ∃ for odd i, ∀ for even i. T* is S¹₂(α) plus
- α(C,u) ↔ C(u) = 1, if j = m;
- α(C,u) ↔ α(C,u0) ∨ α(C,u1), if j < m and j+1 is odd;
- α(C,u) ↔ α(C,u0) ∧ α(C,u1), if j < m and j+1 is even.

**Theorem 3.1.**
1. T* is finitely axiomatized, bounded, and true in (N,α) for the intended α.
2. T* ⊢ S₂(α), and T* ⊢ MRDP(α).
3. Q interprets T*. Hence T* ⊬ Con(Q).

So S₂(α) ⊬ MRDP(α) by §2, but a finite true extension of it, as weak as Q in the sense of interpretability, proves MRDP(α).

*Proof of 1.* S¹₂(α) is finitely axiomatizable (cited for S¹₂; the proof relativizes). The rest is clear.

*Proof of 2.* Claim: for every bounded formula φ(x) of L₂(α) there is a PV function g (without oracle), with values in circuits, such that T* ⊢ φ(x) ↔ α(g(x),ε). Then all bounded formulas are Δᵇ₁(α) in T*, so S¹₂(α) gives them length induction, which is S₂(α); and by 2.2(1) they are Diophantine(α).

The claim is proved by induction on φ. Recall that S¹₂(α) has LIND for Πᵇ₁(α) formulas.

- *Open formulas without α:* a constant circuit, m = 0.
- *α(t(x)):* t(x) = (C,u) (otherwise false: constant circuit). Let C′(z₁…z_m) = C with its first |u| inputs fixed to u, ignoring z₁…z_{|u|}. Show by induction on m−j, from j = m down to |u|: for all u′ of length j extending no condition on the first |u| bits, α(C′,u′) ↔ α(C,u″), u″ being u′ with the first |u| bits replaced by u. (Πᵇ₁(α); the step is the same axiom on both sides.) At j = |u|, all α(C′,u′) equal α(C,u). Then going on down to j = 0, still by the axioms, α(C′,ε) ↔ α(C,u).
- *¬φ:* g(x) = C with inputs z₁…z_m. Let C̄(z₀,z₁,…,z_m) = ¬C(z₁,…,z_m), with m+1 inputs. Show by induction on m−j: for all b and all u of length j, α(C̄,bu) ↔ ¬α(C,u). At the start both are the values of the circuits. In the step, the input after bu has number j+2 in C̄ and j+1 in C: opposite quantifiers. At j = 0: α(C̄,0), α(C̄,1) and so α(C̄,ε) are all equivalent to ¬α(C,ε).
- *∃y≤t(x) φ(x,y):* Let φ(x,y) ↔ α(f(x,y),ε). Adding dummy inputs at the end as before, let f(x,y) always have exactly m = m(x) inputs, for y ≤ t(x). Let y have l = |t(x)| bits. Let D = D_x have inputs y₁,d₁,y₂,d₂,…,y_l,d_l,z₁,…,z_m, and D = 1 iff y ≤ t(x) and the circuit f(x,y) accepts z. D is computed from x in polynomial time.
 (a) For e of length 2l, with y its odd bits, and u of length ≤ m: α(D,eu) ↔ y ≤ t(x) ∧ α(f(x,y),u). Induction on m−|u|; numbers of inputs are shifted by the even number 2l, so quantifiers agree.
 (b) If α(D,ε), an oracle search finds e: at odd positions take a bit that keeps α true, at even positions 0. By LIND (Δᵇ₁(α)), α(D,e). So by (a) ∃y≤t φ.
 (c) If y ≤ t(x) and φ(x,y), then α(D,e) for all e whose odd bits are y. By induction downwards on j ≤ 2l: for all e′ of length j whose odd bits agree with y, α(D,e′). (At an odd position one of the two extensions suffices; at an even position both are covered.) So α(D,ε).
- *φ∨ψ* is ∃y≤1 of "φ if y = 0, ψ if y = 1", and the corresponding f is defined by cases. ∧, ∀ and sharply bounded quantifiers follow. (Padding with final dummy inputs: compare by the induction on m−j as above.) ∎(2)

*Proof of 3.* Q interprets IΔ₀+Ω₁ on a definable cut I (Nelson, Wilkie; cited). K = {x ∈ I : 2^x ∈ I} is a cut closed under + and ·: 2^{xy} ≤ 2^x # 2^y. By Solovay's shortening there is a definable cut J ⊆ K closed under +, ·, #. For a pair v = (C,u) in J let 𝒯_v be the full binary tree of extensions of u to length m. It has at most 2^{m+1} ≤ 4v nodes (codes are chosen so that 2^m ≤ v). A *table* for v is a number W < 2^{4v} whose bits give values to the nodes: C's value at the leaves, and ∨ or ∧ of the children otherwise. Since 2^{4v} ∈ I, Δ₀ induction in I shows that there is exactly one table. Let α(v) be "the table has 1 at its root". The table of (C,u) restricts to those of (C,u0) and (C,u1), by uniqueness; so the three axioms hold in J. A bounded formula of L₂(α) with arguments in J speaks, by Parikh-style bounds, only about α(v) with v ≤ s ∈ J, and these are Δ₀ in I with the parameter 2^{4s}. So Δ₀ induction in I gives induction in J for it. So (J,α) ⊨ T*.

If T* ⊢ Con(Q): the interpretation of the finite T* in Q is a fixed one, so S¹₂ ⊢ Con(Q) → Con(T*), and T* ⊢ Con(T*), against Gödel's second theorem for theories containing S¹₂ (Buss; cited). ∎

**What this excludes.** Any derivation of a contradiction from "S₂ ⊢ MRDP" that uses only: Theorem A and its consequences, finite axiomatizability, truth in N, interpretability in Q, provability logic and the second incompleteness theorem, unprovability of Con(Q), e.c. models (§4), or hierarchy theorems by simulation. All of these are available for T* too, with MRDP(α). A successful argument must use a property of S₂ that is false for T*: either that S₂'s axioms mention no oracle, or something non-relativizing about computations.
**What it does not exclude:** use of known upper bounds on the *strength* of S₂ that T* exceeds. T* contains polynomial-space reasoning: it proves the consistency of every G_i, for instance.

**Finitistic consistency.** If S₂ ⊢ MRDP, then for every (p-time axiomatized) theory S, S₂ proves: for each n in Log there is an S-proof of contradiction of size ≤ n, or a G_i-proof of size n^c of the formula Con_S(n). So Pudlák's conjectures are false, but this is no contradiction. Self-reference does not help: the sentence "I have no proof of size ≤ t(|me|)" has, as a propositional formula, size at least t(|me|). Only bounds n^ε result.

---

## 4. Existentially closed models

T ⊇ S¹₂ consistent, with a polynomial-time set of axioms. T_∀: its universal consequences in L_ar. M ⊨ T_∀ is **e.c.** if every existential L_ar formula with parameters in M that holds in some N ⊇ M, N ⊨ T, holds in M. Every model of T_∀ has an e.c. extension.

*Warning.* An e.c. model satisfies all ∀∃ consequences of T, i.e. (for bounded T, Theorem A) all ∀Σᵇ₁ consequences. In particular it is a model of PV₁ and Theorem A's equivalences hold in it. It need not satisfy T: S₂ and S¹₂ are not known to be ∀∃ theories. If T ⊢ MRDP, then T is ∀∃, and e.c. models are models of T.

**4.1. Basic fact.** M e.c., ψ existential, a ∈ M: M ⊨ ¬ψ(a) ⟺ there is an existential δ with M ⊨ δ(a) and T ⊢ δ(x) → ¬ψ(x).
*Proof.* ⇐: ψ(a), δ(a) would persist to N ⊇ M, N ⊨ T. ⇒: T ∪ Diag(M) ∪ {ψ(a)} is inconsistent (else M ⊨ ψ(a)), so a finite part D(a,m) of the diagram refutes ψ(a); take δ(x) = ∃z D(x,z). ∎

**4.2. Which bounded formulas are Diophantine.** In an e.c. model:
- For T = T^i₂ (i ≥ 1): Taut(τ) ⟺ τ has a G_i-proof. *One* Diophantine formula, for all e.c. models. Hence every Πᵇ₁ and every Σᵇ₂ formula is equivalent to one Diophantine formula (∃y unbounded).
- For T = S₂: each Πᵇ₁ and each Σᵇ₂ formula is an infinite disjunction ⋁_i of Diophantine formulas ("there is a G_i-proof …").

*Proof.* By the translation of T^i₂ into the proof systems G_i (Krajíček–Pudlák; cited), at a fixed level i for the first item. (It uses M only through ∀Σᵇ₁ consequences of S¹₂: PV functions build the proofs.) A Σᵇ₂ formula is ∃y≤t of a Πᵇ₁ formula; ∃ commutes with ⋁. ∎

**A correction.** I do not see this for *every* bounded formula. A Πᵇ₂ formula is the negation of ⋁_i D_i, i.e. ⋀_i ¬D_i = ⋀_i ⋁_j D_{ij}, an infinite conjunction. Even for T^i₂ the Diophantine form of a Σᵇ₂ formula has an unbounded ∃, so its negation is not Πᵇ₁, and one cannot go on. One could if M had collection, "all τ ≤ a that have proofs have proofs below one m". I cannot prove or refute that for e.c. models.

**Consequence for the conjecture.** Inside an e.c. model one does not see the failure of MRDP, but the opposite: coNP is Diophantine there. A bad pair M ⊂ N always has a non-e.c. M.

**4.3 Theorem (no model companion).** T_∀ has no model companion; equivalently, the e.c. models do not form an elementary class.

*Proof.* Suppose T′ is a model companion: T′_∀ = T_∀ and T′ is model complete. Let U(x) be the existential formula "x codes a sentence ∃y p = q which is true", Diophantine by Theorem A; for standard sentences, T ⊢ U(⌜δ⌝) ↔ δ. By model completeness T′ ⊢ ¬U(x) ↔ ∃z θ(x,z), θ open. The implication ∃zθ(x,z) → ¬U(x) is universal, so T proves it. By diagonalization (in S¹₂; existential formulas are Diophantine) there is a Diophantine sentence δ with T ⊢ δ ↔ ∃z θ(⌜δ⌝,z). So T proves: δ → ¬U(⌜δ⌝) → ¬δ. Hence T ⊢ ¬δ, and T ⊢ ¬U(⌜δ⌝) and T ⊢ ¬∃zθ(⌜δ⌝,z). Both are universal, so T′ proves them. But T′ ⊢ U(⌜δ⌝) ∨ ∃zθ(⌜δ⌝,z). Contradiction. ∎

**4.4 Theorem.** Every e.c. model of T satisfies ¬Con(T). (So T ⊬ Con(T), as Con(T) is universal. The analogue for PA is known: Adamowicz–Bigorajska, cited.)

*Proof.* Let V(x) := ∃δ,π [U(δ) ∧ π is a T-proof of ¬(δ∧x)]. It is existential, in S¹₂. Let M be e.c.
(i) *For standard sentences x: M ⊨ U(x) or M ⊨ V(x).* If M ⊨ ¬x, then by 4.1 (no parameters) a true existential sentence δ has T ⊢ ¬(δ∧x).
(ii) *S¹₂ ⊢ U(x) ∧ V(x) → ¬Con(T).* S¹₂ proves that a true closed equation between numerals is S¹₂-provable, with polynomial-size proofs. So true sentences x and δ are T-provable, and so is ¬(δ∧x). This implication is ∀∃, so M satisfies it.
(iii) Let δ₀ be a Diophantine sentence with S¹₂ ⊢ δ₀ ↔ V(⌜δ₀⌝). Both implications are ∀∃ and hold in M.
Suppose M ⊨ Con(T). If M ⊨ δ₀, then U(⌜δ₀⌝) and V(⌜δ₀⌝), against (ii). If M ⊨ ¬δ₀, then by (i) V(⌜δ₀⌝), so δ₀. Contradiction. ∎

**4.5. Herbrand form, and exp.** Let HCon(T) say: there are no finite set of closed instances of the Skolemized axioms of T (and equality axioms) and Frege refutation of it. *Every e.c. model of T satisfies ¬HCon(T).* The proof is that of 4.4, with Herbrand refutations of T ∪ {δ,x} instead of proofs of ¬(δ∧x). In (i), standard inconsistencies have standard Herbrand refutations. In (ii), replace the Skolem constants of the sentences δ and x by binary numerals of true witnesses, and add the polynomially many instances of the ring axioms that verify the two equations; no cuts with quantifiers are needed. (*Sketch*: the size estimates are routine and not written out.) So S₂ ⊬ HCon(S₂). Results of this kind are known (Adamowicz, Kołodziejczyk, Salehi, cited).

**Corollary.** *E.c. models of S₂ satisfy ¬exp.* *Proof.* IΔ₀+exp ⊢ HCon(S₂): let π be a refutation. Its closed terms are nested at most |π| deep, # squares lengths up to constants, and Skolem functions of bounded axioms can be given values bounded by their arguments' term bounds. So all values are below some B ≤ 2^{π^c}. A truth definition for bounded formulas of size ≤ |π| at arguments ≤ B needs only numbers below 2^{B^{|π|}}, which exist; under it all axioms of S₂ are true, by Δ₀ induction; so all instances in π are true, and π does not refute them. Now let M be e.c. with M ⊨ exp. Let M ⊆ N ⊨ S₂ and N′ the hull of M in N. N′ ⊨ S₂+exp (as in 1.2), so N′ ⊨ HCon(S₂). This is universal, so M ⊨ HCon(S₂). Contradiction. ∎

**4.6. Amalgamation.** T ⊇ S¹₂ bounded. Say T has **AP** if any two cofinal extensions N₁, N₂ ⊇ M, all models of T, embed over M into one model of T. Say that T *certifies* a pair (A,B) of Σᵇ₁ formulas if there are Σᵇ₁ formulas θ₁, θ₂ with T ⊢ θ₁ → ¬A, T ⊢ θ₂ → ¬B, T ⊢ θ₁ ∨ θ₂.

**Theorem.** T has AP ⟺ T certifies every pair (A,B) with T ⊢ ¬(A∧B).

*Proof.* ⇐. If N₁, N₂ do not amalgamate, T ∪ Diag(N₁) ∪ Diag(N₂) is inconsistent. So there are equations with T ⊢ ¬(∃y≤m E₁(a,y) ∧ ∃z≤m E₂(a,z)) for the variables a, m (parameters of M, with m ∈ M by cofinality), where N₁ satisfies the first and N₂ the second. Let A, B be the two formulas. M satisfies θ₁(a,m), say. Then N₁ ⊨ θ₁, since Σᵇ₁ formulas are Diophantine, so N₁ ⊨ ¬A. Contradiction; the other case is the same.
⇒. Let (A,B) be disjoint in T but not certified. Formulas θ₁ allowed for A are closed under ∨, and the same for B. So T + {¬θ₁(c) : T ⊢ θ₁→¬A} + {¬θ₂(c) : T ⊢ θ₂→¬B} is consistent. Take a model and its part M = {x : x ≤ t(c), t a term} ⊨ T. If T ∪ Diag(M) ⊢ ¬A(c), then T ⊢ D(x,z) → ¬A(x) for some open D with M ⊨ D(c,m), m ≤ t(c). Then θ₁(x) = ∃z≤t(x) D(x,z) is allowed and holds at c, contradiction. So some N₁ ⊇ M, N₁ ⊨ T, has A(c); pass to the hull of M. Similarly N₂ with B(c). They do not amalgamate, as T ⊢ ¬(A∧B). ∎

So MRDP ⇒ AP (θ₂ = A, θ₁ = ¬A). AP looks much weaker, so *refuting AP is a stronger goal than refuting MRDP*, not an easier one. For T = S¹₂, AP gives by Buss's witnessing that every pair of NP sets which is provably disjoint in S¹₂ is separable in P; this fails if RSA is secure (the pair is Krajíček–Pudlák's, cited). In general AP links the question to feasible interpolation.

---

## 5. A bad pair above open induction, with #

**Theorem 5.1.** Let M be a countable nonstandard model of S¹₂ (for instance of true arithmetic) and let a ∈ M be infinite. There is N ⊇ M such that
1. N ⊨ IOpen, and M is cofinal in N;
2. N has functions |x|, ⌊x/2⌋, # extending those of M and satisfying BASIC, and the lengths |x| of elements of N are exactly those of elements of M;
3. a = zw with z, w ∈ N, both infinite and of the size of √a.

So "a is prime" is not absolute: take a prime in M.

**Corollary 5.2.** Let Θ be IOpen + BASIC in L₂ (with # and |x|), plus all sentences true in N in which every quantifier ranges over lengths, only lengths occur as arguments, and the functions are 0, 1, +, ·, and 2^i for lengths i. Let D(x) be any existential formula of L₂ true of infinitely many numbers. Then **Θ ⊬ D(x) → x is prime.**
So no true Diophantine or certificate-type definition of the primes, or of an infinite set of primes, is sound in Θ; and Θ ⊬ MRDP, with the explicit counterexample "x is prime".
*Proof.* If infinitely many x satisfying D are not prime, the implication is false in N, and N ⊨ Θ. Otherwise let M be a countable nonstandard model of true arithmetic, a ∈ M infinite with D(a), and N as in 5.1. Then N ⊨ D(a), because D is existential and M is an L₂-substructure; N ⊨ Θ by 5.1(1),(2); and a is composite in N. ∎

*Compare* Kołodziejczyk 2011 (cited): T⁰₂ + LeastBit does not define primality by a Σᵇ₁ formula. His theory is stronger: T⁰₂ contains IOpen. By the Łoś–Tarski argument of WithoutSmash.md ("Model form") it also yields a pair M ⊂ N for that theory. What 5.1 adds is an explicit pair in which M may satisfy all of true arithmetic, and any infinite element is split. The method (Z-rings) is Wilkie's.

### Proof of 5.1

We write M also for the ordered ring ±M. *Facts used (cited):* (S) Shepherdson: a discretely ordered ring R is (the integers of) a model of IOpen iff every element of the real closure of Frac(R) lies in some [r, r+1), r ∈ R. (K) A real closed field F with residue field k ⊆ R and value group Γ (for the natural valuation v, whose valuation ring is the set of finite elements) embeds, with order and valuation, into the Hahn field H = R((Γ)), which is real closed with value group Γ. "Finite" means bounded by a standard integer; "infinite" means not finite, i.e. v < 0.

Let F be the real closure of Frac(M). M ⊨ IOpen since S¹₂ ⊢ IOpen (cited; roots of polynomials of standard degree are found by binary search, in polynomial time). Fix F ⊆ H as in (K). Everything below happens inside H. All fields constructed are countable; so are their residue fields, which are subfields of R.

**Lemma 1.** Let F′ ⊆ H be a countable field, k′ ⊆ R its residue field, u ∈ R transcendental over k′. For c_j ∈ F′, finitely many, v(Σ c_j u^j) = min v(c_j) (j ∈ Z).
*Proof.* Let c* be one of the c_j with least value, c* ≠ 0. Then Σ (c_j/c*)u^j has standard part Σ res(c_j/c*)u^j, a nonzero Laurent polynomial over k′ in u; so it is not 0. ∎

**Good rings.** A *good ring* is a countable ring R with M ⊆ R ⊆ H, together with a ring homomorphism ψ: R → Ẑ (the profinite integers), such that (g1) every finite element of R is in Z; (g2) if n ≥ 1 is standard and ψ(r) ∈ nẐ, then r/n ∈ R. Consequences: R is discretely ordered; and for r ∈ R and standard n ≥ 1 there is i ∈ Z with (r−i)/n ∈ R.

M is good: (g1) is clear, as a finite element of ±M lies between two consecutive standard integers and M is discretely ordered; ψ is given by remainders modulo standard numbers, and (g2) holds because division with remainder exists in M.

**Lemma 2 (closing).** If R′ is a countable ring, M ⊆ R′ ⊆ H, with (g1) and a homomorphism ψ: R′ → Ẑ, then R = {r/n : r ∈ R′, n ≥ 1 standard, ψ(r) ∈ nẐ} with ψ(r/n) = ψ(r)/n is a good ring.
*Proof.* Ẑ is torsion-free, so ψ is well defined on R, and R is a ring with (g2). If r/n is finite, so is r, so r ∈ Z by (g1), so ψ(r) = r and n | r. ∎

**Step 1: splitting a.** Let k be the residue field of F, u > 0 a real number transcendental over k, z = √a·u, w = √a/u; so zw = a. (√a ∈ F.) Let R′ = M[z,w]. Each element is c + Σ_{j≥1} m_j z^j + Σ_{j≥1} n_j w^j with c, m_j, n_j ∈ M, i.e. c + Σ m_j(√a)^j u^j + Σ n_j(√a)^j u^{−j}. By Lemma 1 its value is the least value of the coefficients. If some m_j or n_j is not 0, that coefficient is infinite, so the element is infinite. So the representation is unique, R′ ≅ M[Z,W]/(ZW−a), and the finite elements of R′ are in M, so in Z: (g1). Extend ψ by ψ(z) = 1, ψ(w) = ψ(a). By Lemma 2 we get a good ring R₁ ∋ z, w.

**Step 2: integer parts.** Let R be good, F_R the real closure of Frac(R) in H, and λ ∈ F_R such that λ − r is infinite for all r ∈ R. Choose ε ∈ R, 0 < ε < 1, transcendental over the residue field of F_R; let β = λ+ε. Let f = Σ_{i≤d} r_i X^i, r_i ∈ R, d ≥ 1, r_d ≠ 0. *Claim: f(β) is infinite.* We have f(λ+ε) = Σ_i c_i ε^i with c_i ∈ F_R, c_d = r_d, c_{d−1} = d·r_d·λ + r_{d−1}. By Lemma 1 it is enough that one c_i is infinite. If r_d is infinite, done. Otherwise r_d ∈ Z; put n = d·r_d ≠ 0. There are i ∈ Z, s ∈ R with r_{d−1} = ns + i. Then c_{d−1} = n(λ+s) + i is infinite, because λ − (−s) is. This proves the claim. So β is transcendental over R, the finite elements of R[β] lie in R, hence in Z, and ψ extends by ψ(β) = 0. Lemma 2 gives a good ring R⁺ ∋ β, and λ − β is finite.

**Step 3.** Start with R₁. By bookkeeping in ω steps, each elements λ of the real closure of each ring obtained is treated once: if it is not at finite distance from the current ring, apply Step 2. Let R_∞ be the union. It is good; every λ in the real closure of its fraction field is in the real closure of some stage, so at finite distance from some r ∈ R_∞. Then λ − r lies in some [i,i+1), i ∈ Z. By (S), R_∞ gives a model N of IOpen. It contains z, w. This proves (3), and the first part of (1).

**Step 4: sizes.** Let x ∈ N be infinite. v(x) ∈ Γ = v(F), so there is y ∈ F, y > 0, with x/y finite and not infinitesimal; there is m ∈ M with m ≤ y < m+1; so x/m is finite and not infinitesimal. So M is cofinal in N. In M there is i with 2^i ≤ m < 2^{i+1}. The numbers 2^{i+e}, e ∈ Z, are in M (i is infinite), and x/2^i is finite and not infinitesimal. So there is a unique length i′ = i+e of M with 2^{i′} ≤ x < 2^{i′+1}. Put |x| = i′+1; for standard x take the usual length. For x ∈ M this is the old |x|. Put x#y = 2^{|x|·|y|}, which is in M because M is closed under #. ⌊x/2⌋ exists in N by IOpen. BASIC holds: its axioms on + , ·, ≤ hold in discretely ordered rings; those on ⌊x/2⌋ are clear; |x| is monotone, |2x| = |2x+1| = |x|+1 for the new |x| (x ≥ 1); and those on # and |x| otherwise only concern lengths, which are lengths of M. (|x| ≤ x, |x#y| = |x||y|+1, and |x| = |x′|+|x″| → x#y = (x′#y)(x″#y) all hold in M.) ∎

**How far up.** N satisfies also everything M says about Log. It fails, for a prime of M, any fragment proving the soundness of some certificate of primality that M has at a. What is missing for T⁰₂ is induction for formulas with sharply bounded quantifiers over arbitrary elements x of N: the sets {i < |x| : …} need not be coded in M. I did not try to add it.

---

## Open
- Do e.c. models of T^i₂ satisfy S¹₂, or collection? Open.
- A countable model of S₂+BΣ₁ without proper end extension to S₂ would refute MRDP (1.3).
- AP for S₂ (4.6): follows from MRDP, status otherwise unknown.
