# The bilinear read-out ignition law

**Status:** informal, not independently audited. Written proofs. Theorem 1(c) quotes Lipshitz's decidability theorem; Theorem 1(d) and Theorem 2 use only the Davis–Putnam–Robinson–Matiyasevich theorem (DPRM). Nothing here is Lean.

## Summary

Many results in the Manin bilinear programme have the shape "rank 0 decidable, rank 1 open, rank ≥ 2 undecidable". This package gives one minimal model that explains the shape and isolates three ingredients. Undecidability is **created** exactly when a structure positive-existentially interprets

> **I₂ = (Z², +, C)**, where C(u, w) means u ∈ Z·w (cyclic membership with a *variable* generator).

The three ingredients are addition (a cancellative relation of length 3), cyclic membership with a variable generator, and rank at least 2. Removing any one of them gives a decidable model:

| model | ingredients | positive-existential theory | reason |
|---|---|---|---|
| (Z^ρ, +), any ρ | addition, rank | decidable | Presburger arithmetic |
| (Z^ρ, C), any ρ | membership, rank | decidable | Theorem 1(b) |
| (Z, +, C) = (Z, +, \|) | addition, membership | decidable | Lipshitz 1978 (Theorem 1(c)) |
| (Z^ρ, +, C), ρ ≥ 2 | all three | Σ⁰₁-complete | Theorem 1(d) |

At rank 1, cyclic membership is just divisibility, and existential arithmetic with addition and divisibility is decidable. This is the uniform reason the rank-1 cases of the programme are hard to settle: any hardness proof that reads only "shadows" on a rank-1 group lands inside a decidable theory (Theorem 3).

---

## 1. The model trichotomy

Language: constants for all elements of Z^ρ, the ternary relation x + y = z, the binary relation C(u, w) :⟺ ∃k ∈ Z, u = k·w, and equality. A positive-existential (p.e.) sentence is an existentially quantified finite disjunction of finite conjunctions of atoms. It suffices to decide conjunctions.

**Theorem 1.**
- (a) For every ρ the p.e. theory (indeed the full first-order theory) of (Z^ρ, +) is decidable.
- (b) For every ρ the p.e. theory of (Z^ρ, C) is decidable.
- (c) The existential theory of (Z, +, C) is decidable.
- (d) For ρ ≥ 2 the p.e. theory of (Z^ρ, +, C) with constants e₁, e₂, e₁ + e₂ is Σ⁰₁-complete.

*Proof of (a).* (Z^ρ, +) is interpretable in Presburger arithmetic coordinatewise. □

*Proof of (b).* Take a conjunction Φ of atoms x = y, x = a, C(s, t), where s, t are variables or constants, in variables x₁, …, x_n.

1. *Zero pattern.* Guess the set of variables that are 0 (finitely many choices) and substitute. Then C(0, t) is true, C(s, 0) forces s = 0 and is false for s now nonzero, and equalities to constants are checked directly. All remaining variables are nonzero.
2. *Lines.* Every nonzero u ∈ Z^ρ is u = c(u)·π(u), with π(u) the fixed generator of the line Qu ∩ Z^ρ (a chosen primitive vector) and c(u) ∈ Z ∖ {0}. For nonzero u, w,
   C(u, w) ⟺ π(u) = π(w) and c(w) | c(u);   u = w ⟺ π(u) = π(w) and c(u) = c(w).
   Guess an equivalence relation E on the remaining variables together with the constants occurring in Φ ("same line"). Reject if E identifies two constants on different lines, or separates two constants on the same line, or if some atom C(s, t) or s = t relates E-inequivalent terms. If ρ ≥ 2 there are infinitely many lines, so every E-class without a constant can be given its own fresh line. If ρ = 1 there is one line and E must be total. This step is a finite search.
3. *Contents.* What remains is a conjunction of atoms c(w) | c(u), c(u) = c(v) and c(u) = (given integer) in unknowns c(·) ∈ Z ∖ {0}. Signs appear only in equalities and are solved by equivalence classes. For absolute values: let P be the finite set of primes dividing some constant. Setting the exponent of every prime outside P to 0 preserves every atom, so solutions may be assumed supported on P. For each p ∈ P the exponents satisfy a finite system of x ≤ y, x = y, x = (given integer) over N, which is decidable (a difference-constraint system: it is solvable iff no forced lower bound exceeds a forced upper bound along the constraint graph).

Every step is effective and the guesses are exhaustive. □

*Proof of (c).* For u, w ∈ Z, C(u, w) holds iff w divides u (with 0 | u iff u = 0). So (Z, +, C) is (Z, +, |). Its existential theory is decidable by Lipshitz, *The Diophantine problem for addition and divisibility*, Trans. Amer. Math. Soc. 235 (1978). Over N this is due to Bel'tyukov (1976). Lechner, Ouaknine and Worrell (LICS 2015) place the existential theory of (Z, <, +, |) in NEXPTIME. The full first-order theory of (N, +, |) is undecidable, since J. Robinson (1949) defined multiplication from successor and divisibility; so the decidability in (c) is a genuinely existential phenomenon. □

*Proof of (d).* Upper bound: the structure is computable, so the p.e. theory is c.e. Hardness: we p.e.-define integer multiplication on the line Z e₁.
- x e₁ is any X with C(X, e₁).
- Transfer to the second axis: for X = x e₁, the element W with C(W, e₂) and C(X + W, e₁ + e₂) is unique and equals x e₂ (X + W = k(e₁ + e₂) forces k = x and W = x e₂).
- Product: for X = x e₁, Y = y e₁, Z = z e₁, let Y′ = y e₂ and Z′ = z e₂ be the transfers. Then
  C(X + Z′, e₁ + Y′) ⟺ (x, z) = k(1, y) for some k ⟺ z = xy.
- Addition is x e₁ + y e₁ = (x + y) e₁.

So (Z, +, ·) is p.e.-interpretable in (Z², +, C) on the line Z e₁, uniformly. For ρ ≥ 2, the subgroup Z e₁ + Z e₂ is p.e.-definable (sums of two C-atoms), so the same works. Hilbert's tenth problem over Z reduces, and by DPRM the theory is Σ⁰₁-complete. □

**Corollary (three keys).** Each of the three ingredients of I₂ (addition, membership with a variable generator, rank ≥ 2) is necessary in the model: every two of them give a decidable p.e. theory, all three give Σ⁰₁-complete.

The N-version I₂⁺ = (N², +, C⁺), with C⁺(u, w) :⟺ u ∈ N·w, works the same way. The proof of (d) runs verbatim with k ∈ N and defines multiplication on N.

## 2. The ignition criterion

**Theorem 2.** Let 𝒜 be any structure. If 𝒜 p.e.-interprets I₂ or I₂⁺ (with the constants used in Theorem 1(d) named), then the p.e. theory of 𝒜 is Σ⁰₁-hard, and Σ⁰₁-complete if 𝒜 is computable. Conversely, if 𝒜 p.e.-interprets (N, +, ·), it p.e.-interprets I₂⁺.

*Proof.* A p.e.-interpretation maps p.e. sentences to p.e. sentences, preserving truth. Compose with Theorem 1(d). Conversely, define C⁺ on N² coordinatewise by ∃k (u₁ = k w₁ ∧ u₂ = k w₂). □

The converse is formal. The content lies in the forward direction together with the corollary above. Every "creation" proof in the programme that we have checked produces exactly I₂ or I₂⁺, with three identifiable pieces: a cancellative addition, a cyclic-membership predicate with a variable generator, and two independent directions.

## 3. The rank-one ceiling

**Theorem 3 (shadow method no-go at rank 1).** Let a reduction of a problem P into a structure 𝒜 use only (i) linear equations among elements of a rank-1 abelian group A ≅ Z read off through a homomorphism ("shadows") and (ii) atoms of the form "the shadow of an element lies in Z·(shadow of a variable element)". Then P many-one reduces to the existential theory of (Z, +, |), and P is decidable.

*Proof.* Atoms of kind (i) and (ii) are atoms of (Z, +, C) = (Z, +, |) in the shadow values. Apply Theorem 1(c). □

So at rank 1 an undecidability proof must use information that does not factor through the shadow group: word structure, set structure, or a second hidden read-out.

## 4. Instances from the programme

| prior result (package, commit) | how it is the special case |
|---|---|
| Boolean group semirings 𝔹[G]: torsion-free rank ≥ 2 Σ⁰₁-complete, finite G NP-complete, 𝔹[Z] open (BooleanGroupSemiringsAndTheIdempotenceWall, c817a36) | Singletons {g} with Minkowski sum give (G, +). The chain lemma Ch(g, e) ⟺ e ∈ N·g is C⁺. Independent t, s give the N² of I₂⁺; the proof's "xt + x′s ∈ N(t + s) ⇒ x = x′" is the transfer step of Theorem 1(d). At rank 1 the chain and singletons give only (N, +, \|), the ceiling of Theorem 3; the package itself notes that Lipshitz blocks the obvious attempt. |
| Clifford gluing of F_k onto an abelian shadow: ρ ≥ 2 Σ⁰₁-complete, ρ = 0 decidable, ρ = 1 open (CliffordGluingCreatesBilinearHardness, 5840f41) | The shadow Ψ supplies (Z^ρ, +) through e_α s = e_α t. Cyclic centralisers C(aⁿb) = ⟨aⁿb⟩ supply C with the variable generator Ψ(aⁿb) = nΨ(a) + Ψ(b), that is (n, 1) in the basis Ψ(a), Ψ(b). The proof reads w = mu from Ψ(Z) = (mu, m), which is the relation C((u·k, k), (u, 1)) of Theorem 1(d) with the axes swapped. ρ = 1 is exactly Theorem 3's situation: "one visible number χ(Z) = m(nχ(a) + χ(b)), nothing ties m to a second read-out". |
| Clifford monoids over virtually nilpotent components: decidable iff every component is virtually abelian (CliffordSemilatticeBackEnds, 654d426; ManinThresholdCompanions/GroupEquations) | Virtually abelian groups give addition and finite data only, the Presburger corner (a). On the undecidable side the hardness goes through a Heisenberg-type commutator read-out [a^x, b^y] = c^{xy}: two independent directions a, b and a bilinear value in the centre. This is the bilinear form of I₂ (the graph of multiplication), read through the commutator rather than through cyclic membership. |
| Finite-image dichotomy: raw systems for fixed B over a finite-type ring decidable iff the image ideal I is finite (PortfolioTop30/ManinExtensions §1, 2c33be3) | I finite: no infinite discrete group is available, the rank-0 case. I infinite: the adjoint centre is an infinite f.g. ring, and Koymans–Pagano give a p.e. copy of (Z, +, ·), hence I₂ by the converse in Theorem 2. In this instance the law is bookkeeping: the ring supplies all three keys at once. |
| Monoid-scheme shadow: binomial H10 NP-complete over Z, three monomials carry full H10 (MonoidSchemeShadowOfManinsTheorem, 9038dd0) | Binomial systems are linear systems in the exponent vectors (v_p(x))_p together with signs: the Presburger corner (a), at unbounded rank, without membership. A third monomial (x + y = z) restores the ring Z, which carries (Z, +, ·) and hence I₂ by the converse in Theorem 2. The binomial fragment is rank-unbounded but membership-free; the wall between two and three monomials is the length axis of LengthThreeClosingRelationLaw. |
| Free monoids: two independent letter-count constraints make word equations undecidable (Büchi–Senger 1988, classical), length constraints open | The Parikh image in Z² supplies (Z², +). Cyclic membership comes from words commuting with a variable word, Z ∈ w*. A single length function is rank 1, the ceiling of Theorem 3. This instance is prior art and is listed for calibration only. |

## 5. New cases predicted

**Proposition 4 (powers in Skolem arithmetic).** Let Pow(u, w) :⟺ u ∈ {w^k : k ∈ N} on N_{>0}. The p.e. theory of (N_{>0}, ·, Pow, 2, 3) is Σ⁰₁-complete. The full first-order theory of (N_{>0}, ·) is decidable (Skolem arithmetic), so the single predicate Pow causes the jump.

*Proof.* The submonoid 2^N 3^N ≅ N² is p.e.-definable: X = UV with Pow(U, 2), Pow(V, 3). On it, multiplication is addition of exponent vectors, and Pow is C⁺. This is a p.e.-interpretation of I₂⁺ with constants 2, 3, 6. Apply Theorem 2. Restricted to 2^N, it gives only (N, +, |), the rank-1 ceiling. □

We did not find this statement in the literature; it is an immediate corollary and may be folklore.

**Proposition 5 (gluing any torsion-free hyperbolic group).** Let G be a torsion-free hyperbolic group. Let ψ: G → Z^ρ be a homomorphism, and suppose a, b ∈ G have images ψ(a), ψ(b) that extend to a basis of Z^ρ (ρ ≥ 2). Then the Clifford monoid G ⊔_ψ Z^ρ has Σ⁰₁-complete equations with constants. Equations with constants in G itself are decidable (Rips–Sela 1995; Dahmani–Guirardel 2010), and so are those in Z^ρ. Examples: every closed orientable surface group of genus ≥ 2 glued along its abelianisation, and every free product of two such groups.

*Proof.* The "any group with cyclic-centraliser pairs" variant of CliffordGluingCreatesBilinearHardness (5840f41, §2) needs only these facts. G has solvable word problem; a, b, ab and aⁿb have infinite order; their centralisers are the cyclic groups they generate; ψ(a), ψ(b) are independent. In a torsion-free hyperbolic group the centraliser of g ≠ 1 is infinite cyclic, generated by the root r of g, with g = r^k. Apply ψ: kψ(r) = ψ(g). For g ∈ {a, b, ab, aⁿb}, ψ(g) = nψ(a) + ψ(b) (or ψ(a), ψ(b), ψ(a) + ψ(b)) is primitive in Z^ρ, because ψ(a), ψ(b) extend to a basis. Hence k = ±1, g is its own root, and C(g) = ⟨g⟩. The rest of the proof is unchanged. □

Proposition 5 closes the "subject to checking the centraliser hypotheses" clause of 5840f41 for this class. At ρ = 1 the same groups fall under Theorem 3.

**Conjecture 6 (rank-1 cases).** Theorem 3 bounds the shadow method only. We make no prediction of decidability for 𝔹[Z], for Clifford gluing at ρ = 1, or for word equations with length constraints. The law predicts only that any proof of undecidability there must use a second, non-shadow read-out. We know of no counterexample to the following weaker statement: every finitely generated structure in the programme that p.e.-interprets (Z, +, |) but not I₂ has decidable p.e. theory. Evidence: Presburger, Lipshitz, virtually abelian groups, Skolem arithmetic, binomial systems. It is open in each of the three rank-1 cases above.

## 6. What the law does not cover

- **Transmission from a base field.** Incidence realisability over a field K is ≡ Th_∃⁰(K) (RelativeConcurrenceWallEveryField, 133cec5). There the field supplies the multiplication and the geometry adds nothing that I₂ measures. See the companion package CreateTransmitImportChannelsOfUndecidability.
- **Imported degrees.** Pierce stalk transfer (8d8ed83) and pseudo-finite F_X (GaloisSourcesOfUndecidability, a996de0) realise undecidability from oracle data in the presentation. No interpretation of I₂ is involved.
- **The left-unknown threshold** of integer bilinear systems (r ≤ 2 decidable, r ≥ 12 undecidable; FewLeftUnknowns) is not an instance. There the integers already carry I₂, and r measures the dimension of the multiplier family, a different resource (see LengthThreeClosingRelationLaw).
- **Function rings.** The undecidability of H10 over O(C²) and over real function rings in dimension ≥ 2 has a cup-product mechanism (a bilinear H¹ × H¹ → H²). Reading it as an interpretation of I₂ is suggestive, but we have not written it as one.

## Open questions

1. The rank-1 cases: 𝔹[Z], Clifford ρ = 1, (N, max, ·). Theorem 3 says what a proof must avoid.
2. Is (Z², C) together with a single linear relation (e.g. the graph of u ↦ u + e₁) already undecidable? This would separate "full addition" from "one translation" in the corollary.
3. Write the O(C²) and real dimension-2 mechanisms as explicit p.e.-interpretations of I₂, or show they are not.

## Credits

Lipshitz (1978) and Bel'tyukov (1976) for existential addition with divisibility; Lechner–Ouaknine–Worrell (2015) for its complexity; J. Robinson (1949); Skolem arithmetic (Skolem 1930, Mostowski 1952); Büchi–Senger (1988) for word equations with letter counts; Rips–Sela (1995) and Dahmani–Guirardel (2010) for equations in hyperbolic groups; Davis–Putnam–Robinson–Matiyasevich. Programme packages cited above by name and commit.
