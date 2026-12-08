# FunctionalVPVNPBooleanConsequences

What a *functional* version of the claimed VP ≠ VNP lower bound (Hexagon preprint 2611.00954v1, an AI-written formal lower bound for the Hamiltonian-cycle polynomial HC_m) would imply for Boolean complexity, if it held on the Boolean cube. Here a functional circuit only has to agree with HC_m on {0,1}ⁿ. Also: where NP sits relative to it, and which transfer routes the quasi-polynomial rate rules out.

**Status: written proof, not independently audited.** No functional lower bound is claimed. ⊕P ⊄ P/poly, Mod_pP ⊄ P/poly, PP ⊄ P/poly, NP ⊄ P/poly and P ≠ PSPACE all remain open.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Over F_p, functional circuit size equals Boolean circuit size of a ↦ f(a) mod p, up to factors 7 and O(log² p) (factors 7 and 4 for p = 2) | PROVED (folklore) |
| 1.2 | Over characteristic 0, Boolean circuits for #DHC give functional circuits of the same size up to O(m log m) | PROVED |
| 2.1 | Functional bound at the Hexagon rate over F_2 ⇒ ⊕P ⊄ SIZE(2^{c₁(log n)^{4/3}}/7) almost everywhere (c₁ = 2^{−4/3}/1600²); hence ⊕P, PP, PSPACE, EXP ⊄ P/poly; P ≠ ⊕P, P ≠ PSPACE; BPP ⊆ DTIME(exp(2^{O((log n)^{3/4})})) | CONDITIONAL, implication PROVED |
| 2.2 | Same over F_p, p odd ⇒ Mod_pP ⊄ P/poly | CONDITIONAL, implication PROVED |
| 2.3 | Same over Q ⇒ PP ⊄ P/poly | CONDITIONAL, implication PROVED |
| 2.4 | Only membership of the cycle count in ⊕P / Mod_pP / #P is used; the functional bound over F_2 is *implied by* NP ⊄ P/poly | PROVED |
| 3.1 | The ineffective threshold m₀ affects no conclusion; the almost-everywhere form is what gives non-"infinitely often" derandomisation | PROVED |
| 3.2 | At the Hexagon rate the bound beats the best general-circuit lower bound (3.1n) only for n > 2^{2.6·10²⁰} | PROVED (arithmetic) |
| 3.3 | ⊕P ⊆ P relative to the Beigel–Buhrman–Fortnow oracle, so the conclusion of 2.1 cannot be proved by relativising methods | KNOWN (Fortnow–Santhanam 2006) |
| 4.1 | For fixed p: NP ⊄ P/poly ⇔ no polynomial-size F_p-circuits agree with HC_m on U_m = {digraphs with ≤ 1 Hamiltonian cycle}; ⇐ holds over every field | PROVED from Valiant–Vazirani, Adleman and parsimonious reductions |
| 4.2 | The decision-versus-counting gap is exactly the restriction from {0,1}ⁿ to U_m; isolation works in one direction only | PROVED |
| 4.4 | Support circuits over Q: lower bound ⇒ NP ⊄ P/poly; would need formal lower bounds for every positive reweighting of HC_m | PROVED + OPEN question |
| 5.1 | The Forbes–Kumar–Saptharishi route to ACC⁰ needs a rate beyond every exp((log n)^C); the Hexagon rate 2^{Θ((log n)^{4/3})} is not enough | PROVED (route killed at this rate) |

## Known versus new

Known and cited: the arithmetisation in 1.1–1.2 (folklore); Valiant–Vazirani; Adleman; the hardness-to-randomness chain (Nisan–Wigderson; Babai–Fortnow–Nisan–Wigderson; Impagliazzo–Wigderson; Sudan–Trevisan–Vadhan); the oracle facts (Beigel–Buhrman–Fortnow; Fortnow–Santhanam); Vinodchandran's PP ⊄ SIZE(n^k); Forbes–Kumar–Saptharishi Lemma 3.3; parsimonious hardness of Hamiltonicity (Seta; Demaine et al.). Not found in the literature as stated: the consequences table for the specific Hexagon rate, the U_m equivalence 4.1/4.2 in this functional form, the reweighting remark 4.4, and the rate-threshold kill 5.1. All are short compositions of known results.

## Weakest step

The parsimonious SAT → directed-Hamiltonian-cycle reduction is cited, not rechecked. If it failed, 4.1 would still hold for any VNP polynomial whose 0/1 evaluations form a parsimonious #P-complete count.

## Open questions

1. Is min over positive cycle weightings c of the formal complexity of Σ_σ c_σ ∏ x_{i,σ(i)} superpolynomial?
2. Can any functional lower-bound method be made to apply to circuits correct only on U_m? By 4.1 this is exactly NP ⊄ P/poly.
3. Is there an oracle relative to which NP ⊆ P/poly but ⊕P ⊄ P/poly? Not checked here.

## Credits

Forbes, Kumar, Saptharishi (functional computation, CCC 2016); Valiant, Vazirani; Adleman; Nisan, Wigderson, Babai, Fortnow, Impagliazzo, Sudan, Trevisan, Vadhan; Beigel, Buhrman, Fortnow; Fortnow, Santhanam; Vinodchandran; Aaronson, Wigderson; Allender, Gore; Williams; Murray; Chen, Lyu; Li, Yang; Seta; Demaine and coauthors; Razborov, Smolensky; Yao; Beigel, Tarui. The Hexagon preprint is AI-written and unchecked by humans.
