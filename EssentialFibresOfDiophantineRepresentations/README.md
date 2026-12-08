# Essential fibres of Diophantine representations: invariance and a realizability no-go

Status: written proof, not independently audited.

The question: does some representation-invariant "essential fibre" of a Diophantine representation of an NP set S have geometry constrained by the complexity of S? This was open question 1 of IntegerTermSectionsOfDiophantineRepresentations. This package fixes the candidate notions and three equivalences (polynomial witness maps, polynomial-time witness maps, birational maps over the x-line), and decides invariance for each. The main result is a no-go: an explicit NP-complete set has a polynomial-height representation in which every integral fibre is finite. So its essential fibres can be made to lie in every class that any essential fibre of any set can lie in, exactly as for the set N.

## Results

| # | Statement | Status |
|---|---|---|
| 0 | Every component of the Zariski closure Z_x of the integral points of a fibre has Zariski-dense integral points (class 𝒟) | PROVED |
| T2 | The general-type padding of Proposition C (previous package) is invisible to Z_x: a Siegel curve contributes finitely many points | PROVED (from Siegel's theorem, KNOWN) |
| T3 | Pulling back a coordinate by s₁s₂ + s₃s₄ replaces Z_x by an irreducible-fibred quadric bundle over it; each fibre has dense integral points | PROVED |
| 1 | The closure of the polynomial-height witnesses is always 0-dimensional; its point count is not invariant | PROVED (trivial) |
| 2 | S_MA = Cantor-paired Manders–Adleman set {aX² + bY = c} is NP-complete and has a representation with all integral solutions bounded by x + 1, hence finite | PROVED |
| 3 | Realizable classes: R(S) ⊆ {G : G ∩ 𝒟 ≠ ∅} always; equality iff S has a finite-fold polynomial-height representation; hence R(S_MA) = R(N) | PROVED |
| 3.1 | One representation of the NP-complete S_MA has every component of every essential fibre in all of: rational, toric, abelian, Calabi–Yau, special, rationally connected (a point); for every F ∈ 𝒟 another has all components ≅ F | PROVED |
| 4 | For every S: dimension, number of components, uniruledness, log Kodaira dimension of Z_x are not invariant under polynomial witness maps | PROVED |
| 5 | "Z_x modulo split factors with sections" collapses to the number of components, which is not invariant | KILLED as an invariant |
| (d) | Campana core: same value set for S_MA and for N; constant (a point) for all representations under Campana's integral-points conjecture | PROVED / CONDITIONAL on Campana's conjecture |
| 6 | Every representation is equivalent, by polynomial witness maps, to one whose total space is isomorphic over Z[1/2], over the x-line, to the total space of a representation of the empty set | PROVED |
| (e) | Minimal representations under dominant witness maps: finite below a finite-fold representation; otherwise | OPEN |

## Known versus new

- KNOWN and cited: NP-completeness of aX² + bY = c (Manders–Adleman 1978), Siegel's theorem on integral points of curves, Campana's special varieties and his conjecture on integral points, bounded Diophantine sets (Adleman–Manders 1976; Pollett 2003), the finite-fold question for r.e. sets (Davis–Matiyasevich–Robinson).
- Not found in the literature: the notions of essential fibre and the realizability family R(S), Theorems 2–6 as stated. Theorem 2 is a short consequence of Manders–Adleman, and Theorem 6 is elementary; the point is what they rule out.

## Weakest step

Theorem 2 depends on the NP-completeness of aX² + bY = c in positive integers being as stated by Manders–Adleman (Garey–Johnson AN1). Every other step is elementary. In Theorem T3, density of integral points on s₁s₂ + s₃s₄ = c is proved slice by slice and uses irreducibility of the quadric.

## Open questions

1. Is every NP set in D_ff (finite-fold representation of polynomial height)? Equivalently, by Theorem 3, does every NP set have the largest realizable family? It suffices to give the graph of every polynomial-time function a finite-fold polynomial-height representation.
2. Does any representation of any set have a non-special component of Z_x? Yes would refute Campana's integral-points conjecture.
3. Minimal representations outside D_ff.

## Credits

K. Manders and L. Adleman (NP-complete binary quadratics); C. L. Siegel; F. Campana; C. Pollett; M. Davis, Y. Matiyasevich, J. Robinson; J. Robinson; Yu (NP = D).
