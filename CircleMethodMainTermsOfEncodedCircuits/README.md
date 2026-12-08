# Circle-method main terms of Diophantine encodings of circuits

Status: **written proof, not independently audited.** Informal mathematics only; nothing here is formalised.

Question: can one count the accepted inputs of a TC⁰ circuit by encoding it parsimoniously as an integer polynomial system and taking the Hardy–Littlewood main term (singular series × singular integral), with a rank dichotomy to control the error, fast enough (2ⁿ/n^{ω(1)}) to feed the algorithms-to-lower-bounds engine?

Answer: no, not along this route. Every encoding enforces Booleanness through equations, through the real place or through a bounded box. Each mechanism puts the count somewhere the main term cannot reach cheaply, and the low-rank recursion turns into exhaustive search. None of this says anything about whether NQP ⊄ TC⁰ or NEXP ⊄ TC⁰, both of which remain open.

## Results

| # | Statement | Status |
|---|---|---|
| Thm A | Boolean-closed encodings (idempotent variables v² = v, triangular gate equations, integer checks bounded by H): the number of solutions mod p^k equals #SAT(C) for every prime p > H and every k. For AND/OR/NOT this holds at every prime, including 2. Explicit degree-2 encodings of threshold gates have H = poly(s). | PROVED |
| Cor A1 | Computing, or approximating to relative error 1/10, one local factor at one polynomial-size prime is as hard as #SAT, or as approximate #SAT, for TC⁰. The main term is circular: no difficulty is removed. | PROVED |
| Cor A2 | Such encodings have Birch rank ≤ 1. | PROVED |
| Thm B | Boolean parameter block plus fibres: σ_p(F) = Σ_x σ_p(G_x) exactly. Algebraically rejected fibres vanish at almost all p. Geometrically integral fibres contribute ≥ 1 − O(p^{−1/2}) whether or not they are accepted. With ≥ 2 such fibres the singular series diverges. | PROVED (complete-intersection fibres) |
| Thm C | Sum-of-squares re-encoding U = Σ U_j² of a Boolean-closed system (N ≥ 3 variables): the singular integral is exactly 0, so the main term is 0 for every circuit. | PROVED |
| Thm D | Fixed box at maximal rank: for Σ yᵢ² = ⌊N/2⌋ on {0,1}^N (rank N, Birch's hypotheses hold) the main term is ≤ 5e⁶(πe/4)^{N/2} < 5e⁶·1.462^N, while the count is ≥ 2^N/(N + 1). Padding to a large box by free variables changes no local factor. | PROVED |
| Thm E | A rank-branching recursion on a system whose span contains every xᵢ² − xᵢ must fix every input at every leaf, so it has ≥ #SAT(C) leaves. | PROVED (stated recursion model) |
| Seed | "Tower-type regularity bounds wreck the budget": outdated as the main obstruction, since relative-rank regularisation is polynomial in the number of polynomials (Lampert–Ziegler). | KILLED as stated |
| Barriers | Pseudorandom functions, natural proofs and relativisation give no kill. CAPP for PRF circuits is trivial, and algorithm-based lower bounds need no largeness (Williams 2013). | NO KILL (argued) |
| Escape | An encoding whose Booleanness and acceptance are invisible at every place, yet whose box count is #SAT, and whose main term is accurate. | OPEN; conjectured impossible |

## Known versus new

- KNOWN: the Hardy–Littlewood method and Birch's theorem; Lang–Weil; Hensel lifting; idempotents of local rings; aggregation of integer equations; #P-hardness of point counting over finite fields; Williams' algorithms-to-lower-bounds theorems and the natural-proofs characterisation; Naor–Reingold PRFs in TC⁰; Lampert–Ziegler relative-rank regularisation; algorithms for polynomial systems over F₂ (Lokshtanov–Paturi–Tamaki–Williams–Yu; Björklund–Kaski–Williams; Dinur).
- Not found in the literature: any attempt to use circle-method main terms as circuit-analysis estimators, and hence the specific statements Theorems A–E as obstructions to that approach. The individual arguments are elementary.

## Weakest steps

1. Theorem B(iii) assumes the fibre equations generate the ideal near smooth points (complete intersections).
2. Theorem E is proved for the stated recursion (branch on linear forms of low-rank combinations, keeping the system's span). A recursion that re-encodes at each node is a new encoding and is covered only by Theorems C and D.
3. Corollary A1's connection to lower bounds quotes Williams' engine without re-checking its closure conditions.

## Open questions

1. Is there a parsimonious encoding of TC⁰ circuits whose acceptance is visible at no place (no idempotent equation in the span, no definite real enforcement, no bounded variables)? Theorem B says its large-prime factors would not depend on the circuit.
2. For a single high-rank equation with exponential coefficient height (aggregation), what is the smallest box from which an effective Birch-type error bound is ≤ 2ⁿ/10? Is it ever reached by a parsimonious encoding?
3. Is there a fixed-box version of the circle method with error explicit in N, for example for Boolean points of quadrics, that beats exhaustive search on some nontrivial class?

## Credits

G. H. Hardy, J. E. Littlewood; B. J. Birch; W. M. Schmidt; S. Lang, A. Weil; T. D. Browning, D. R. Heath-Brown; A. Lampert, T. Ziegler; R. Williams; A. Razborov, S. Rudich; M. Naor, O. Reingold; D. Lokshtanov, R. Paturi, S. Tamaki, H. Yu; A. Björklund, P. Kaski; I. Dinur; G. B. Mathews and G. H. Bradley (aggregation of equations).

See [Proof.md](Proof.md).
