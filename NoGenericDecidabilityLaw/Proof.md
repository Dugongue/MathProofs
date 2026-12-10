# Proofs

Densities: for T ⊆ ℕ, d̲(T) = liminf_X |T ∩ [0, X)|/X and d̄(T) = limsup_X |T ∩ [0, X)|/X.

## G1. An absolutely undecidable c.e. set

Let K be the halting set and M_e = (e+1)! (so M_{e+1}/M_e = e + 2 → ∞). Blocks B_e = [M_e, M_{e+1}). Put

 S = ⋃_{e ∈ K} B_e.

S is c.e. (enumerate K, output the blocks). Note |B_e| / M_{e+1} = 1 − 1/(e+2) → 1.

**Generic part.** Let A be a partial algorithm that is never wrong on S when it halts, and let H be its halting set. Let D = {e : H ∩ B_e ≠ ∅}; D is c.e., and for e ∈ D the answer of A on any halting point of B_e equals [e ∈ K]. If D were cofinite, then K would be decidable: for e outside the finite exception list, search B_e for a point where A halts (dovetailing) and output its answer. Hence D is coinfinite. For e ∉ D, H ∩ [0, M_{e+1}) ⊆ [0, M_e), so |H ∩ [0, M_{e+1})| / M_{e+1} ≤ 1/(e+2). Along X = M_{e+1}, e ∉ D, this tends to 0, so d̲(H) = 0.

**Coarse part.** Let A be total. The function e ↦ majority value of A on B_e is computable, so it differs from [e ∈ K] for infinitely many e (else K would be decidable after finitely many corrections). For such e, A errs on at least half of B_e, i.e. on at least (1/2)(1 − 1/(e+2)) M_{e+1} points below M_{e+1}. Hence the error set has upper density ≥ 1/2. ∎

## G2. Transfer to structures interpreting arithmetic

By DPRM there is a polynomial P(a, x_1, …, x_m) with integer coefficients such that S = {a ∈ ℕ : ∃x ∈ ℕ^m P(a, x) = 0}. Suppose M positive-existentially interprets (ℕ; +, ×) with parameters: an ∃-definable domain D ⊆ M^k, ∃-definable graphs of + and ×, equality a positive-existential relation, and a computable map ι sending each a ∈ ℕ to a tuple of codes of elements of M naming the interpreted number a. Translating P(a, x) = 0 through the interpretation (one new existential variable per subterm) gives an existential formula φ(y) with M ⊨ φ(ι(a)) ⟺ a ∈ S. A generic (resp. coarse) decision procedure for the family a ↦ "M ⊨ φ(ι(a))" is literally one for S, so G1 applies. ∎

## G3. Instances

- Z: ι(a) = a, ℕ defined by four squares.
- Q: Bhargava–Burungale (2611.16130) give a Diophantine definition of Z in Q; compose with four squares; ι(a) = a.
- O_K: Koymans–Pagano (2412.01768) give a Diophantine definition of Z in O_K; ι(a) = a.
- Q-BLIN: the proof of Manin's Conjecture 7.2 gives a computable many-one reduction R from H10(Z) to Q-BLIN. Then a ↦ R(P(a, ·)) is a one-parameter family of bilinear systems with solvable set S, so G1 applies to it (the density is on the parameter a, not on the systems). ∎

## G4

Immediate from G3 and the cited positive results: the same structure (Z, or Q-BLIN) has a generically decidable natural distribution and a strongly generically undecidable one-parameter family. ∎
