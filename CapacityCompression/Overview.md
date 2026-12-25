# Compressing families of zero-error coding problems

The target is a finite graph $`G`$ for which the ordinary Shannon capacity $`\Theta(G)=\sup_n\alpha(G^n)^{1/n}`$ has halting degree. Here $`G^n`$ is the strong power. A code is an independent set. A real has halting degree if access to arbitrarily precise rational approximations and access to the halting set compute each other.

The results separate three transfers. One may preserve every product context, preserve just the minimum, or recover information from every optimizer. We prove exact results for each comparison below. The target for the ordinary scalar remains open.

## One fixed graph and every optimizer

[Arithmetic in every maximum code](Codes.md) gives one connected diameter-two graph in whose powers **every** maximum code interprets bounded arithmetic. A single first-order binary formula gives a count of halting-degree exponential growth independently of all optimizer choices. Its star counts recover all lower semicomputable rates up to explicit rescaling. The common eventual theory is complete at the second existential level of the arithmetic hierarchy.

[Imperfect codes](Robust.md) preserves the arithmetic and a halting-degree reading even with exponentially many missing words. It covers codes that need not extend to a maximum code. The relative deficit allowed is exponentially small. Both results use a formula on the ambient power with a predicate for the chosen code. The ordinary capacity itself is an explicit quadratic number.

## When one graph suffices

[Absorption](Absorption.md) characterizes universal replacement of varying sums of graph products by one finite graph expression. A separation argument recovers even nonconcave constraints on count profiles. For irreducible finite-state systems the universal arithmetic test reduces to a polynomial identity and a Perron root test for each fixed block length.

[Information in minimizing prices](Prices.md) gives a criterion for a fixed ordinary capacity to compute a set. It is enough that each spectral optimizer in some relatively open patch can supply that set through some finite list of graph prices. The list and reduction can both depend on the optimizer. An example at capacity twelve has incomparable full optimizer oracles despite individually computable prices.

## Why the two orders of optimization matter

[Calibration](Calibration.md) proves that auxiliaries with a unique maximum code in every power suffice for sharp comparisons in all product contexts. It rules out such a replacement for the two-line halting program by evaluating at the Lovász number. The obstruction concerns preservation in every context.

[Local representation](Local.md) constructs a different halting-degree minimum. A sequence of rationally normalized graph prices becomes exact at **each** spectral point, even on the entire true minimizing set from the start. It stabilizes uniformly on compact sets away from that set. Many reoptimized products also stabilize exactly. Yet every finite stage has a smaller minimum. A local lower bound with equality at one minimizing point would suffice to transfer the scalar to a single graph.

These are mathematical proofs in prose. No claim of independent formal verification is made.
