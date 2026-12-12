# Fixed-object universality through one definable port interprets arithmetic

Status: informal, not independently audited. Every theorem below is PROVED (unaudited) in `Proof.md`. Inputs: DPRM, the s-m-n and padding lemmas, and the definitions of FixedObjectUniversalityForDecisionProblems, FullGateLawForExistentialUniversality and LocalityAndTheFixedObjectHierarchy.

## The question

FixedObjectUniversalityForDecisionProblems (Q4) asks for a converse. A pinned bilinear interface, or a full integral gate (FullGateLawForExistentialUniversality), gives one fixed object whose answer sets are all c.e. sets. Is such a mechanism also *necessary*? The same gap appears as Conjecture G and §8 of FullGateLaw, as open question 1 of UniversalityLadderAndTheIndependenceProperty ("does fixed-instance universality without a definable pairing imply interpretation of arithmetic?"), and as open question 2 of LocalityAndTheFixedObjectHierarchy ("is the programmable structure (ℤ, +, P) free of arithmetic?").

## Answer in one sentence

**Fixed-object universality forces arithmetic exactly when the port is pp-definable.** Through one pp-definable port, universality of a single positive-primitive formula already pp-defines *every* c.e. relation, so it gives (ℕ; +, ×), a full integral gate and a pinned bilinear interface. Through a port that is not definable, universality can coexist with a semilattice polymorphism, which forbids every infinite finitely generated pp-interpreted group, and so every gate and every interface.

## Setting

M is any structure (any signature, possibly many-sorted); "pp" means positive-primitive, with parameters. A **port** is a pair (D, π) with D ⊆ M^k and π : D → ℕ surjective (π need not be computable or injective). The port is **definable** if D is pp-definable. M is **programmable through (D, π)** if some pp-formula φ(x, y) satisfies

  M ⊨ φ(a, b) ⟺ π(b) ∈ W_{π(a)}  for all a, b ∈ D.

Index and argument use the *same* port, as in the level L3 of LocalityAndTheFixedObjectHierarchy (there D = ν(ℕ) for an injective computable ν). The definability of D is not part of L3.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | **Index lemma.** If M is programmable through a definable port (D, π), then for every k and every c.e. relation R ⊆ ℕ^k the pullback {ā ∈ D^k : R(π a_1, …, π a_k)} is pp-definable. The defining formula uses 3k + 1 copies of φ and k + 1 parameters | PROVED |
| Cor 2 | **Characterisation.** For every structure M the following are equivalent: (i) M is programmable through some definable port; (ii) M pp-interprets (ℕ; 0, 1, +, ×) with parameters; (iii) some pp-interpreted copy of ℕ carries every c.e. relation as a pp-definable relation. Each implies that M pp-interprets (ℤ; +, ×) and a full integral gate | PROVED |
| Cor 3 | **Q4, pp-closed form.** For a marked decision problem closed under conjunction, existential quantification over markings and linear substitution (that is, the pp-theory of a structure), with right sides entering through one definable port: fixed-object universal ⟺ pinned bilinear interface for multiplication ℤ × ℤ → ℤ ⟺ (ℕ; +, ×) is pp-interpretable | PROVED |
| Thm 4 | **Semilattice obstruction.** If M has a binary polymorphism s with s(x, x) = x and s(x, y) = s(y, x), every abelian group pp-interpreted in M with parameters is uniquely 2-divisible. So M pp-interprets no infinite finitely generated abelian group, no copy of (ℤ, +), no full integral gate and no (ℕ; +, ×) | PROVED |
| Ex 5 | **Non-definable port, computable structure.** M_J = (ℕ ⊔ {j}; V^J), with V the decidable "n enters W_e at stage t" relation, extended by all triples whose first or second entry is j. It is computable and programmable at level L3 through ν = id_ℕ, and it has the semilattice polymorphism "x if x = y, else j". So it carries no gate and no arithmetic | PROVED |
| Ex 6 | **Two sorts, no transfer.** The two-sorted structure (I, N; U), U = {(e, n) : n ∈ W_e}, is L3-programmable through ν(n) = (n_I, n_N). It has the semilattice polymorphism (s_I, s_N) = ("x if x = y, else an index of ℕ", min). So it carries no gate. The single-sorted (ℕ; U) pp-defines (ℕ; +, ×) by Thm 1: identifying the two copies of ℕ is exactly what creates arithmetic | PROVED |
| Cor 7 | **The conjecture of FullGateLaw Proof §8 is false.** That conjecture says (ℕ; S, U) pp-interprets no full integral gate. In fact (ℕ; U) alone pp-defines + and × (Thm 1 with D = ℕ). Ex 5 and Ex 6 are correct replacements: programmable, gate-free | PROVED |
| Cor 8 | **Locality open question 2 answered.** The sparse decidable P of LocalityAndTheFixedObjectHierarchy Thm E: (ℤ, +, 0, 1, P) pp-defines ℕ and every c.e. relation on it, in particular multiplication. It is not "programmable without creation" | PROVED |
| Cor 9 | **Without pp-closure, Q4 fails already for one object.** The one-object class with Mark = ℤ² and P(a, b) ⟺ a, b ≥ 0 ∧ b ∈ W_a is fixed-object universal. It has no pinned bilinear interface for any unimodular pairing, because the right-side set of the (r+1) × (r+1) rank-≤ r completion pattern is invariant under no nonzero translation, while pullbacks along ℤ^s → ℤ² are | PROVED |

## What is new

1. Thm 1 removes the definable pairing from Theorem 4 of UniversalityLadderAndTheIndependenceProperty. Indices *are* pairings: padding makes the members of W_e taggable by disjoint c.e. classes of indices.
2. The dividing line for the converse of the gate law is definability of the port. It is not the presence of algebra: Ex 5 is a computable structure, and Ex 6 differs from the arithmetic (ℕ; U) only by splitting ℕ into two sorts.
3. A one-line obstruction (Thm 4) imported from the algebraic theory of constraint satisfaction, which shows that a structure has no gate.

## Consequences for the earlier statements

| earlier statement | reading now |
|---|---|
| FullGateLaw, Conjecture G (bilinear interfaces: programmable ⟺ gate) | in the "programmable ⇒ gate" direction it holds whenever the port is definable (Cor 2), for any structure, bilinear or not. The remaining content of Conjecture G is the case of a port that is not definable |
| FullGateLaw Proof §8 ((ℕ; S, U) gate-free?) | refuted (Cor 7) |
| UniversalityLadder Q1 (U2 without a pairing ⇒ arithmetic?) | yes when the parameters can be taken on a definable port (Thm 1); no in general for non-definable ports (Ex 5, Ex 6, which are U2 with A = the port) |
| Locality Q2 ((ℤ, +, P) free of arithmetic?) | no (Cor 8) |
| FixedObjectUniversality Q4 | yes for pp-closed problems with a definable port (Cor 3); no without closure (Cor 9) or without definability (Ex 5, Ex 6) |

## Open questions

1. **Group ports.** FullGateLaw defines programmability through numerals e·p₁, n·p₂ of a pp-interpreted abelian group. If p₁ = p₂ and the cyclic subgroup ℕp₁ is definable, Cor 2 applies. Is ℕp definable automatically, for example when the group is finitely generated? Thm 4 does not apply here, because a structure with a group port that is not 2-divisible has no semilattice polymorphism.
2. Is there a programmable structure, with a definable port *for the argument only* (D₂ definable, index set not), that interprets no gate?
3. Natural geometric classes: for which of the classes of the base package (CW pairs, lattices, configurations) is the port of the pp-closure definable? Gluing along spheres and lattice sums suggest yes for CW pairs and lattices.

## Prior art

- Diophantine definability of c.e. relations: Davis, Putnam, Robinson, Matiyasevich. Padding and s-m-n: Rogers, *Theory of recursive functions and effective computability*, chapter 1. The index lemma uses only these; we found no statement of it for arbitrary structures programmable through a port.
- Preservation of pp-definable relations by polymorphisms, and its use to separate pp-interpretability: the algebraic approach to constraint satisfaction (Jeavons; Bulatov–Jeavons–Krokhin; for infinite structures Bodirsky, and Barto–Opršal–Pinsker). The observation that an idempotent commutative binary polymorphism forbids interpreted groups that are not 2-divisible is standard in that literature in finite form. It is used here only as a tool.
- Programmability, gates and the hierarchy L0–L3: FullGateLawForExistentialUniversality, UniversalityLadderAndTheIndependenceProperty, LocalityAndTheFixedObjectHierarchy, FixedObjectUniversalityForDecisionProblems.

## Credits

M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich (DPRM); S. C. Kleene (s-m-n); H. Rogers; P. Jeavons, A. Bulatov, A. Krokhin, M. Bodirsky, L. Barto, J. Opršal, M. Pinsker (polymorphisms and pp-interpretations); A. Garreta, A. Miasnikov, D. Ovchinnikov (e-interpretations); F. Manin (Conjecture 7.2, behind the gate law).
