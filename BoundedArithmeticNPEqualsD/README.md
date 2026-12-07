# Bounded arithmetic proves NP = D

> **Status.** Informal written proofs, self-checked, for review; not formalized. Standard facts about bounded arithmetic are cited from memory. That NP = D is true is a theorem of Yu ([hexagon 2612.00279](https://hexagonmath.org/pdf/2612.00279v1)). Here it is proved inside Buss's theory S¹₂. A light search found no earlier proof of Theorem 1 or of the direction (NP = coNP ⇒ MRDP) of Theorem 2; the older papers listed under "Prior work" were not all available.

|x| is binary length. Variables range over N. S¹₂ is Buss's theory of polynomial-time reasoning: length induction for NP formulas. S₂ is the union of Buss's hierarchy, and is the same theory as IΔ₀+Ω₁: bounded induction plus "x^{log x} exists".

## The question

The MRDP theorem says that every computably enumerable set is Diophantine. Gaifman and Dimitracopoulos (1982) asked whether IΔ₀+Ω₁ proves it for bounded formulas φ: are there polynomials p, q such that the theory proves φ(x) ↔ ∃y p(x,y) = q(x,y)? This is open ([Chen–Müller–Yokoyama, arXiv 2211.06121](https://arxiv.org/abs/2211.06121)), and "no" is expected, because a proof would give NP = coNP.

## Results

**Theorem 1.** For every Σᵇ₁ formula φ(x) (these define the NP sets) there are polynomials p, q with natural coefficients such that
 S¹₂ ⊢ φ(x) ↔ ∃y p(x,y) = q(x,y).
The solutions y are not bounded in advance.

**Theorem 2.** Let T ⊇ S¹₂ be a theory axiomatized by universal closures of bounded formulas. Then T proves the MRDP theorem for bounded formulas if and only if T proves NP = coNP. In particular, **IΔ₀+Ω₁ proves MRDP if and only if it proves NP = coNP.**

So Diophantine equations drop out of the 1982 question. The question itself stays open.

**Theorem 3 (the levels).**
- S¹₂ proves MRDP if and only if S¹₂ proves P = NP. Hence it does not if P ≠ NP.
- If T¹₂ proves MRDP, then NP = coNP and every total NP search problem reduces to polynomial local search (PLS).
- NP = coNP is true if and only if S¹₂ + π proves MRDP for some true ∀Σᵇ₁ sentence π. P = NP is true if and only if this holds for some true ∀Πᵇ₁ sentence π.

**Theorem 4 (models).** A map between models of S¹₂ that preserves 0, 1, + and · commutes with every polynomial-time function. A bounded theory T ⊇ S¹₂ proves MRDP if and only if all such maps between models of T preserve all bounded formulas.

**Theorem 5 (quantifiers).** Over S¹₂, Buss's hierarchy needs no sharply bounded quantifiers: T^i₂ is S¹₂ plus induction for formulas with i alternating blocks of bounded quantifiers in front of one polynomial equation or inequation.

**Theorem 6 (a window with no long solutions).** There is a fixed polynomial system D(V,W,r), based on t² = s⁴ − 2d⁴, such that for every V ≥ 1 it has a solution, and every solution of any size has |V|²/32 ≤ |W| ≤ (|V|+2)². S¹₂ proves this, with gcds and Euler's addition formulas only. It replaces the height theorem for the elliptic curve 37a1 used in [Yu's paper](https://hexagonmath.org/pdf/2612.00279v1) and in our [short proof of NP = D](../ShortProofNPEqualsD/README.md).

**Theorem 7 (unconditional, without x^{log x}).** Let S be the functions of linear growth computable in polynomial time and space n^{1−ε}. The set of all true universal sentences about functions in S does not prove MRDP. This set contains open induction. The method is Pollett's (see below).

## Second round: limits, lower theories, barriers

**Theorem 8 (where unconditional methods stop).** Let T_C be the set of all true universal sentences about the functions in a class C.
- C = AC⁰ functions with x # y, with multiplication only as a relation x·y = z: T_C does not prove MRDP. It cannot even prove parity equivalent to an existential formula whose complement is also existential. The proof is a switching-lemma restriction and a short degree lemma: r zero tests of polynomials of degree d decide parity of m bits only if rd ≥ m/2.
- The same with multiplication by factors of n^ε bits made total: T_C proves MRDP if and only if NP ⊆ TC⁰.
- C closed under composition and bit-definitions, containing #, inside FP: T_C proves MRDP if and only if NP ⊆ C. So uniform TC⁰ gives NP ⊆ TC⁰, logspace gives NP ⊆ L.
- Adding open induction to AC⁰ with # already gives every polynomial-time function, so that theory proves MRDP if and only if P = NP (not NP = TC⁰).
- Without #, Theorem 7 extends to growth n·λ(n)^{O(1)} for any λ = n^{o(1)}, which covers x^{log log x}, and to nondeterministic space n^{1−ε}.
- IΔ₀ plus all true universal sentences about functions with Δ₀ bits proves MRDP if and only if every Δ₀ set is Diophantine with polynomially bounded solutions.

**Theorem 9 (below S¹₂).** VTC⁰ proves Theorem 1 with a bound on the solutions. For a bounded theory T ⊇ VTC⁰, Theorem 1 without bounds holds in T if and only if the graph of # is Diophantine in T. For the standard theories VC (C = TC⁰, NC¹, L, NL, NC², P): VC proves MRDP if and only if VC proves NP = C. VTC⁰ + bounded existential induction is T¹₂, and so is BASIC + bounded existential induction + "bitwise AND is total".

**Theorem 10 (IΔ₀ with room).** A Diophantine system with no elliptic curve forces W ≥ 2^{(|V|−1)²/2} for all its solutions, provably in IΔ₀. With it, IΔ₀ proves MRDP for NP formulas at every x for which 2^{|x|^k} exists (k depends on the formula), and a semiring embedding between models of IΔ₀ preserves every polynomial-time predicate at such x.

**Theorem 11 (consistent lower bounds).** For each k, T¹₂ plus all true ∀Σᵇ₁ sentences does not prove that every P^NP set has, at each length, a Diophantine definition with coefficients and solutions of n^k bits; also on every large length. S²₂ does not prove it for Σ₂ ∪ Π₂. Oracles show that P^NP cannot be lowered to NP ∪ coNP by relativizing arguments. Such arguments cannot reach MRDP: over all true universal sentences, unprovability with a free exponent is equivalent to NP ≠ coNP.

**Theorem 12 (barriers and models).** With list queries, Theorem 1 relativizes. S₂(α) plus all true Π₁ sentences does not prove MRDP(α), yet for α = QBF a finite true theory interpretable in Robinson's Q does prove it, so arguments from incompleteness alone cannot give S₂ ⊬ MRDP. Existentially closed models of S₂ make coNP Diophantine, refute exp, and there is no model companion. Every infinite element of a countable model of S¹₂ becomes composite in a cofinal extension satisfying open induction with #.

## Where the proofs are

| File | Content |
|---|---|
| [Core.md](Core.md) | Theorem 1, given the window |
| [Window.md](Window.md) | Theorem 6 |
| [Consequences.md](Consequences.md) | Theorems 2–5; small numbers; other growth axioms; sufficient hypotheses |
| [WithoutSmash.md](WithoutSmash.md) | Theorem 7 |
| [Dictionary.md](Dictionary.md) | Theorem 8 |
| [BelowS12.md](BelowS12.md) | Theorems 9, 10 |
| [LowerBounds.md](LowerBounds.md) | Theorem 11 |
| [Barriers.md](Barriers.md) | Theorem 12 |

## Why Theorem 1 needs two parts

Powers are described by Pell equations. A Pell solution only tells its index j modulo some A−2, so one needs j < A−2. If solutions are bounded in advance, this is automatic. But MRDP asks for an equation with *no* solution when φ fails, however long. So some equation must itself exclude long solutions, and a weak theory must be able to prove that it does. Theorem 6 does this. A second difficulty is that S¹₂ cannot factor long numbers; the proof uses gcds instead, and the only long number that has to be factored turns out to be a product of short primes.

## Scope and open ends

- Checked twice by hand. The long polynomial identities in Window.md were also expanded exactly by a program. Parts of Core.md have a counterpart in the [Lean proof of NP = D](../ShortProofNPEqualsD/README.md), but §7.3 (sharply bounded quantifiers) has none.
- Not known: whether anything weaker than S¹₂ proves Theorem 1; whether bounded existential induction with Ω₁ is T¹₂ (reduced in BelowS12.md to proving that bitwise AND is total); whether S¹₂ ⊬ MRDP outright. The last is equivalent to "P ≠ NP is consistent with S¹₂".
- The theory with x^{log log x} in place of x^{log x} (the other question of Gaifman and Dimitracopoulos) is covered only for true universal theories with small-space witnesses (Theorem 8), not for IΔ₀ + x^{log log x}.
- Theorems 8–12 were each checked once by a second reader; Dictionary.md Prop 5(ii), BelowS12.md §3 and parts of Barriers.md §4 are sketches.

## Prior work

- MRDP ⇒ NP = coNP: Wilkie 1980, for IΔ₀. IΔ₀+exp proves MRDP: Gaifman–Dimitracopoulos 1982; a short new proof is in Consequences.md.
- Unprovability in weaker theories: Pollett, *On the bounded version of Hilbert's tenth problem* (2003), for I⁵E₁, where the importance of bitwise inclusion for NP = D is also shown; Kołodziejczyk, *Independence results for variants of sharply bounded induction* (2011), for T⁰₂ + LeastBit. Both are known to us only through abstracts and summaries.
- Pollett's preprint [arXiv 2508.13195](https://arxiv.org/abs/2508.13195) (version 1) claims a relative of Theorem 7 by the same plan. It was withdrawn in September 2026 with the comment "Need to fix proofs". Theorem 7 is proved here independently of it.
- The model-theoretic form of NP = coNP, for embeddings that respect the full language: Alam–Moniri 2022. Kaye, *Diophantine induction* (1990), not read, is close to Theorem 5.
