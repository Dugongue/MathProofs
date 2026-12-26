# Frankl's conjecture under biased weights

Frankl's union-closed sets conjecture is open, and it is not settled here. This package studies a biased version, in which a member A of a union-closed family has weight θ^|A| with θ = p/(1−p) and 1/2 ≤ p < 1. The question **P(p)** is whether some element always has weighted frequency at least p, as in the full cube. P(1/2) is Frankl's conjecture. For p = 1 − 2^(−t), P(p) is Frankl's conjecture for *t-saturated* families: the elements come in blocks of t, and membership depends only on which blocks a set meets.

## Results

| | Statement | Status |
|---|---|---|
| Thm 1 | Bai's edge-boundary criterion for Frankl-complete configurations holds for every p ≥ 1/2, with a converse. | proved |
| Thm 2 | A member of size s forces an element inside that member with weighted frequency ≥ p if and only if s·p^(s−1) ≥ 1. For p = 1/2 this means s ≤ 2, for p = 3/4 it means s ≤ 8, for p = 7/8 it means s ≤ 25. | proved |
| Thm 3 | Local density theorem: if the nonempty members inside a finite set Y have p-biased measure at least g(p), some element of Y has weighted frequency ≥ p. Here g = g(p) solves g ln(1/g)/(1−g) = ln(1/p). | proved |
| Thm 4 | The best possible threshold τ(p) in Theorem 3 satisfies τ(p) ~ (1−p)/ln(1/(1−p)) as p → 1. So g(p) is asymptotically sharp. | proved |
| Cor 6, 7 | Frankl's conjecture holds for a 2-saturated family if some nonempty member meets at most 8 blocks, or if the nonempty members have density at least 0.12. For 3-saturated families the numbers are 25 and 0.04. | proved |
| Thm 5 | For p > 1/2 every nonempty member of every union-closed family has an element of weighted frequency at least 1 − e(1−p)/p. | proved |
| Prop 8 | A union-closed family containing 78% of the supersets of some four-point set (at least 6 points in all) has an element in half of its members. | conditional on Bai's local theorem |

Proofs are in [Proof.md](Proof.md). They are written by hand and use no computation beyond evaluating a few numbers. They have not been independently audited.

## Relation to earlier work

* X. Bai, *The union-closed sets conjecture for dense families* (22 December 2026, DOI 10.5281/zenodo.25519906), proves the criterion for p = 1/2 and uses it to get a local density theorem with constant 1/4 and Frankl's conjecture at density 83/384. Theorem 1 extends his criterion, and its proof follows his. At p = 1/2 our Theorem 3 gives only the constant 1/2 and is much weaker than his result. We checked his criterion (his Theorem 2.1) and his Theorem 3.3. We did not check his proofs of the constants 1/4 and 83/384. Only Proposition 8 uses the constant 1/4.
* G. Gendler, *Partial results for union-closed conjectures on the weighted cube* (arXiv:2504.13347), extends Karpas's half-density theorem to product measures. For equal probabilities p it needs density at least 1 − p in the cube on the ground set (see Proposition 7.1 of Hexagon 2612.00261 for this form). For p > 1/2 the threshold g(p) is smaller than 1 − p, by a factor of order ln(1/(1−p)) as p → 1. It counts nonempty members only, and it applies to any subset Y of the ground set.
* M. Zargar (arXiv:2305.19338) and the note *Frankl's frequency inequality at positive tilt* (Hexagon 2612.00261) show, for certain activities θ ≥ 5/2 and for all θ above about 1.59 respectively, that some element has weighted frequency at least 1/2. They have no density assumption. P(p) asks for p instead of 1/2, and Theorem 5 gives a bound that tends to 1.
* That s ≤ 2 are the only good sizes at p = 1/2 is classical (Sarvate and Renaud; Poonen). The reduction to finitely many linear inequalities is Poonen's. Lemma 4 is the usual isoperimetric inequality for monotone families under biased measures. Products of fibres in Proposition 8 use Daykin's inequality.
* Proposition 8 answers, conditionally, the first open question of the package FranklPositiveDensity in this repository.
* We searched the arXiv and Hexagon listings on union-closed families and the web, and did not find Theorems 2 to 5.

## Open

* Is P(p) true for any single p < 1? For p = 1 − 2^(−t) it follows from Frankl's conjecture. We do not know whether it follows for other p.
* The exact threshold τ(p) for fixed p. At p = 1/2 Bai's results place the corresponding constant between 27/128 and 1/4 for large ground sets.
* Families containing all supersets of a five-point set.
