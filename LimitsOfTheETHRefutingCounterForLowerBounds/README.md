# Limits of the ETH-refuting counter as a source of circuit lower bounds

**Status:** written proof, not independently audited.

This package is an adversarial check of a proposed programme. The programme takes the counting engine of OpenAI's "The Exponential Time Hypothesis is False" (Oct 2026) and feeds it into the algorithms-to-lower-bounds machinery, aiming at NEXP ⊄ THR∘THR or superlinear lower bounds. That paper's statements are treated as established. Each statement below names its hypothesis.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | The Boolean tensor contraction theorem (the paper's Thm D.1, its most general engine) gives a nontrivial guarantee only for networks with s ≤ (1+o(1)) A₀⁻¹ n√log n edges | PROVED from the stated bound |
| 1.2 | Chen–Williams NEXP ⊄ 𝒞 (needs every polynomial size), Murray–Williams NQP (needs 2^{n^ε}-size circuits), Chen–Lyu–Williams a.e. bounds (size s^K with K > 1, or 2^{n−n^ε} CAPP), Chen–Tell quantified derandomization, and easy-witness routes to NEXP/NQP ⊄ SIZE(n√log n) | KILLED (black-box, wire-faithful encodings) |
| 1.2′ | The PCP-based Gap/CAPP versions fail at near-linear size because known short PCPs have verifiers of size polynomial in n | KILLED, conditional on the PCP state of the art |
| 1.2″ | Williams' SAT template with the JMV local reduction survives up to η n√log n | KNOWN: the paper's own Cor 1.4 |
| 2.1 | Any CNF with total length L is counted in 2^{O(L/√log L)}; for width k and m ≤ Dn the route is nontrivial iff kD ≤ c√log n | PROVED from App. D.2 |
| 2.2 | Bounded width is essential only through sparsification | PROVED (reading of the proof) |
| 2.3 | "Linear summaries need bounded clause size" is false: scope size enters only a balance condition; what binds is incidence and product degree | PROVED (seed refuted) |
| 3.1 | #SAT for any-depth circuits over fan-in-2, symmetric, threshold (β-bit weights) and arbitrary fan-in-n^{0.8} gates, with W wires, in 2^{O(n^{0.8})}·2^{O((W+n)/√log(W+n))} | CONDITIONAL on Thm D.1 |
| 3.2 | An E^NP function needs > c n√log n wires, infinitely often, in that model | CONDITIONAL on Thm D.1 and the paper's App. C.1 template |
| 3.3 | The fan-in-2 / symmetric / O(1)-weight part of 3.2 is already implied, up to the constant, by the paper's Cor 1.4 | PROVED |
| 3.4 | Bounded depth d ≤ O(log log n) is dominated by Impagliazzo–Paturi–Saks; depth 2 is dominated by Kane–Williams | KNOWN |
| 3.5 | AND∘THR (0-1 ILP), small-wire depth-d THR, and ACC⁰∘THR algorithms are all stronger than anything the engine gives | KNOWN |
| 4.1 | The chain is not natural | KNOWN, re-checked |
| 4.2 | The counter relativises for oracle tensors of degree ≤ s^{9/10}; a single fan-in-n oracle gate forces 2^n queries, so relativisation fails exactly at the degree cap | PROVED |
| 4.3 | Algebrisation | OPEN (not analysed) |
| 4.4 | The chain is localising, so by the locality barrier it cannot certify the MCSP-type magnification hypotheses; the binding gaps today are size (N√log N vs N·polylog N or N^{1+ε}) and class (E^NP vs NP) | PROVED (localisation) + KNOWN (barrier) |

## Known versus new

- **Known:** the n√log n bound for fan-in-2 circuits (the paper's Cor 1.4), every algorithmic comparison in 3.4–3.5, the barrier facts in 4.1 and 4.2(c), and the locality barrier.
- **Not found in the literature:**
  - the kill table in 1.2 as a single statement;
  - the width bookkeeping in 2.1–2.3;
  - the observation 3.3 that splits Cor 3.2 into a known part and a new part;
  - the degree-cap form of relativisation in 4.2(a)(b).
- **Also obtained independently in a parallel study of superlinear circuits:** 3.1–3.2 and the localisation in 4.4.

## Weakest step

Wire-faithfulness in 1.1–1.2. An encoding that compresses a circuit class into networks with far fewer edges than wires is not ruled out; it would itself be new. Next in line is the reading of Thm D.1's hypotheses (degree cap; entries needed only at Boolean port values), on which 3.1, 3.2 and 4.2 depend.

## Open questions

1. A PCPP with query-and-decision circuits of size O(n·(log n)^{1/2−ε}) would reopen the Gap/CAPP versions at near-linear size. Does one exist?
2. Threshold gates of fan-in > n^{0.9} with exponential weights: can they be encoded with O(f) edges?
3. Algebrisation status of the chain.
4. A non-localising ingredient compatible with the counter.

## Credits

- OpenAI (the ETH paper: Theorem 1.1, Theorem D.1, Corollary 1.4, App. C).
- Williams (2013); Jahanjou–Miles–Viola; Žák.
- Chen–Williams (CCC 2019); Murray–Williams (STOC 2018); Chen–Lyu–Williams (FOCS 2020); Chen–Tell.
- Impagliazzo–Paturi–Saks (1997); Kane–Williams (2016); Impagliazzo–Lovett–Paturi–Schneider (2014); Chen–Santhanam–Srinivasan (2016); Calabro–Impagliazzo–Paturi.
- Vyas–Williams (ITCS 2023); Chen–Hirahara–Oliveira–Pich–Rajgopal–Santhanam (locality barrier); McKay–Murray–Williams; Oliveira–Pich–Santhanam; Chen–Jin–Williams.
- Wu–Wang (arXiv 2611.02560); Ben-Sasson–Sudan; Dinur; Razborov–Rudich.
