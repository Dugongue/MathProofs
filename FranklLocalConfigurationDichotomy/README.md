# Local configurations in union-closed families: Frankl-complete, or as hard as the whole conjecture

Frankl's union-closed sets conjecture says that in a finite union-closed family (other than {∅}) some element lies in at least half of the members. Call such an element abundant. The conjecture is **open**, and it is not settled here.

This package has two parts: new reductions, with proofs, and a referee report on three other packages in this repository.

## New results ([Proof.md](Proof.md))

A finite configuration 𝒜 of sets is *Frankl-complete* if every union-closed family containing 𝒜 has an abundant element among the points of 𝒜. Let c be the best universal constant (some element always lies in at least c·m of the m members).

| | Statement |
|---|---|
| Theorem 3 | **Dichotomy.** If 𝒜 is not Frankl-complete, then the conjecture for families containing 𝒜 already implies the conjecture for all families. This holds even if all members of size at most K are prescribed by 𝒜. |
| Theorem 2 | The best constant for families containing 𝒜 is exactly max(c, κ(𝒜)), where κ(𝒜) is the best constant when only the points of 𝒜 are allowed. |
| Corollary 4 | For each k ≥ 3, the conjecture is equivalent to its case for families with a k-element member. (With a member of one or two elements it is a classical theorem.) |
| Proposition 5 | The best constant for families with a k-element member is max(c, 4/9) for k = 3, max(c, 2/5) for k = 4, and exactly c for k ≥ 5. |
| Theorem 6 | The conjecture holds if the fractional transversal number τ* is at most 2. For every t > 2, the case τ* ≤ t is equivalent to the whole conjecture. |
| Corollary 7 | Suppose some k-point set is met by every nonempty member in at least s points. If 2s ≥ k the conjecture holds. If 2s < k this case is equivalent to the whole conjecture. |
| Proposition 8 | The sharp linear range m ≤ C·n for separating families is not improved by assuming a three-point transversal. |

**Method.** Take a large power of a hypothetical counterexample G. Independent rare events in the power, each closed under adding points, decide which family of subsets is attached on a fixed finite set P. The attached families can be prescribed freely, and the frequencies of all other points stay close to those in G.

**Meaning.** These are reductions. They say which extra assumptions cannot make the conjecture easier. The only new case that is proved is τ* ≤ 2, by a short averaging argument that may be known.

## Referee report ([RefereeReport.md](RefereeReport.md))

A line-by-line check, by hand, of FranklThreePointTransversals, FranklSparseSeparatingFamilies and FranklPositiveDensity. All theorems were found correct. The report lists small additions, and a priority correction: the padding reduction in FranklPositiveDensity was published earlier by X. Bai.

## Relation to earlier work

* Frankl-complete families: Vaughan (2002) and Poonen (1992), who characterised them by a linear program. Sarvate–Renaud and Poonen gave three-element members without abundant elements.
* Pulaj and Wood (arXiv:2301.01331) prove the conjecture for families containing a configuration that is not Frankl-complete, under extra restrictions on the fibres. The dichotomy also holds for each class in their theorem.
* The construction extends the one in FranklThreePointTransversals.
* We searched Hexagon, arXiv, the survey of Bruhn and Schaudt and the web for the dichotomy and for fractional transversals, and found neither. The search cannot be complete. alphaXiv was not searched separately.

**Status.** Hand proofs, no computation. The new results have not been independently audited.
