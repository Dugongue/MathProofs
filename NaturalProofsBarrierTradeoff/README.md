# The exponent in the unconditional algebraic natural-proofs barrier: trade-off, optimality, and a VNP reading

> **Status.** Informal written proofs, self-checked, for review. Conditional on one named external input, (H) below: the border lower bound for the Hamiltonian cycle polynomial announced in [hexagon 2611.00954](https://hexagonmath.org/pdf/2611.00954v1). (H) is not independently refereed, and its threshold is unknown.
>
> **Negative part.** The exponent 3/4 of the folder UnconditionalNaturalProofsBarrier **cannot be lowered to 1/2 with the present input.** That folder already uses the Hamiltonian-cycle bound, and 3/4 is exactly what that bound gives. Lowering the exponent along the same route would itself prove a new permanent lower bound. No error was found in the earlier folder.

Everything is over C. log = log₂. b(f) is border circuit size, as in UnconditionalNaturalProofsBarrier.

## Input

**(H)** There are c > 0 and m₀ such that b(HC_m) > m^{c(log m)^{1/3}} = 2^{c(log m)^{4/3}} for all m ≥ m₀. Source: hexagon 2611.00954, used exactly as in UnconditionalNaturalProofsBarrier. We also state results for a general input b(HC_m) ≥ 2^{c(log m)^γ}, with γ > 1.

## Results

Notation: N = C(n+d, d) is the number of coefficients of an n-variate polynomial of degree ≤ d. W(n,d,M) is the Zariski closure of the set of polynomials of degree ≤ d of the form perm_M(A), where the entries of A are variables x_i or complex constants. An *equation* of a set is a nonzero polynomial vanishing on it. Here "easy" means small border size, **at any degree**.

| # | Statement | Status |
|---|---|---|
| A | **Trade-off.** Suppose b(HC_m) ≥ s(m), S ≥ 4N², and s(m) > 2C₀·S·m² log m. Then every equation of W(n,d,M) with M ≥ (n + 2m⁴ + d + m)^{C_V} has b > S. | Proved (informal), conditional on the input |
| B | **Multilinear exponent.** Input exponent γ gives the barrier for perm of size 2^{n^α} for every α > 1/γ (superpolynomial S), and at α = 1/γ against N^k. With γ = 4/3 this recovers 3/4 from UnconditionalNaturalProofsBarrier. | Conditional on (H) |
| C | **Low-degree VNP has no easy equations.** For d → ∞ with d = o((log n)^{1/3}), every equation of the degree-≤d slice of VNP (projections of perm_{(4n)^{C_V}}) has b ≥ N^{ω(1)}, for **all** large n. The slice is a proper subvariety of dimension N^{o(1)}. | Conditional on (H) |
| D | **No free lunch.** A proof of the barrier at exponent α by the hardness-to-hitting route certifies b(perm_M) ≥ 2^{(k−1)(log M)^{1/α}} − 2. For α < 3/4 that is a permanent lower bound beyond (H). So 3/4, and (log n)^{1/3} in C, are optimal for this route. | Proved (informal), unconditional; a statement about the route |
| E | The same route cannot give the full conjecture (no easy equations for VP): coordinates of VP-succinct generators are all easy. | Proved (informal), unconditional |
| F | Consistency with the unconditional *positive* results of Chatterjee–Kumar–Ramya–Saptharishi–Tengse: no contradiction (explained in Proof.md, §5). | Checked |
| G | The win-win (Theorem 4) of UnconditionalNaturalProofsBarrier is a restatement of its Theorem 1. No interesting branch is decided. | Open |

Instantiations of the trade-off:

| input lower bound for HC_m | multilinear threshold α | VNP degree range |
|---|---|---|
| 2^{c(log m)^{4/3}} (H) | α > 3/4 | d = o((log n)^{1/3}) |
| 2^{c(log m)^2} (quasi-polynomial; not known) | α > 1/2 | d = o(log n) |
| 2^{m^ε} (exponential; the earlier conditional theorem) | poly(n) | d ≤ n |

## Method

This is the Kabanets–Impagliazzo generator on a Reed–Solomon design, with the succinctness trick of Kumar–Ramya–Saptharishi–Tengse and Bürgisser's border factor theorem, as in UnconditionalNaturalProofsBarrier. The only new ingredients:

1. the bookkeeping of a general input s(m);
2. the choice of polynomial shape (n, d). Picking n ≥ 2^{(log N)^{3/4}} makes the permanent size polynomial in n. That turns the earlier statement about superpolynomial-size permanents into a statement about VNP in low degree;
3. an interpolation bound showing that every coordinate of a succinct generator costs at most N times the permanent.

Result C partly answers a question of Kumar–Ramya–Saptharishi–Tengse (arXiv 2012.07056, §4): does VNP fail to have efficient equations under a hardness weaker than exponential, for example n^{polylog n}? The answer here is yes, but only in degree o((log n)^{1/3}). The input used, (H), is weaker than n^{polylog n}.

## What it rests on

- (H), as above. It holds for all m ≥ m₀ with m₀ unknown and astronomically large, so every threshold here is astronomical too.
- Valiant's criterion and VNP-completeness of the permanent in characteristic 0. The constant C_V is asserted, not computed.
- Bürgisser's theorem on approximate complexity of factors (Lemma A of UnconditionalNaturalProofsBarrier).
- Characteristic 0 is essential. Over finite fields, with constants from the field, VP and VNP do have efficient equations (CKRST, Theorems 1.7 and 1.9).

## Credits

- Forbes–Shpilka–Volk, arXiv 1701.05328; Grochow–Kumar–Saks–Saraf, arXiv 1701.01717: natural proofs ⟺ succinct hitting sets.
- Chatterjee–Kumar–Ramya–Saptharishi–Tengse, arXiv 2004.14147. Unconditional efficient equations with bounded coefficients; the conditional barrier for VNP from exponential (approximative) permanent hardness.
- Kumar–Ramya–Saptharishi–Tengse, arXiv 2012.07056: the VNP-succinct generator.
- Chatterjee–Tengse, arXiv 2309.07612: consequences of succinct hitting sets for VP.
- Kabanets–Impagliazzo; Bürgisser; the hexagon 2611.00954 lower bound.
- The folder UnconditionalNaturalProofsBarrier of this repository.

## Open questions

1. Is there an explicit VNP family with b ≥ 2^{(log m)^γ} for some γ > 4/3? By D, this is exactly what lowering 3/4 requires. γ = 2 gives 1/2.
2. Is there a converse: does "W(n,d,M) has no equations of size S" imply a permanent lower bound? This would need efficient equations for small-circuit classes with complex constants, which is open.
3. Decide either branch of the win-win for border-rank varieties with r ≥ 2n.
4. A VP-succinct hitting set for VP that does not come from a single hard coordinate.
