# Four published questions in the Manin research program

## Three factors in a class-two nilpotent group

For three fixed finitely generated free abelian subgroups of a fixed direct power of the integral Heisenberg group, membership in their ordered product is computably enumerable complete. König, Lohrey and Zetzsche had established undecidability for four fixed abelian factors and asked about three. Roman’kov proved decidability for two and explicitly asked about three in class two. Thus three is the exact threshold in this existential choice of a fixed ambient group and fixed subgroups. The hard input varies along a central progression and passes every finite quotient test. The proof uses classical DPRM, independently of the optional finite-fibre corollary. [Proof](Equations.md) · [König, Lohrey and Zetzsche, Remark 6.7](https://arxiv.org/html/1507.05145#S6.SS2) · [Roman’kov](https://doi.org/10.1515/jgth-2023-0119)

## Based and free loops on nilmanifolds

For based loops on any compact nilmanifold, the homology classes that eventually vanish already vanish when the Lipschitz bound \(L\) is increased to \(C(L+1)\). For free loops the analogous statement fails. One compact four-dimensional nilmanifold has pairs of freely homotopic loops at scale \(L\) whose least free-homotopy width is of order \(L^{4/3}\). The same example gives long finite persistence intervals in degrees zero through three, and the exponent is sharp on this manifold. In nilpotency class two the linear bound holds for free loops as well. The lower bound uses varying nontrivial free homotopy classes. [Proof](Topology.md) · [Block, Manin and Weinberger, Question 1.4](https://arxiv.org/html/2505.16907v2#S1.SS3)

## A limit after computing the perfect kernel

Westrick asked for the Weihrauch degree of a negative-name perfect-kernel computation on Baire space followed by one limit. It is exactly the hyperjump degree. The upper bound constructs a valid negative name together with its ordinary Turing jump using one hyperjump of the input. The converse is Cipriani–Marcone–Valenti's Theorem 4.11. [Proof](PerfectKernel.md) · [Problem 6.1](https://arxiv.org/pdf/2210.15556#page=33)

## Closed choice versus Cantor–Bendixson decomposition

Closed choice on Baire space does not reduce to computing the Cantor–Bendixson decomposition on Baire space, even with the scattered-part list and its exact cardinal code. In fact, a perfect-kernel computation followed by closed choice on the natural numbers still cannot do it. For one computable tree with paths but no hyperarithmetic path, the proof builds a correct kernel name from which no oracle program computes a path; a final natural number cannot overcome that. This answers both comparisons in Problem 6.4. [Proof](PerfectKernel.md) · [Cipriani, Marcone and Valenti, Problem 6.4](https://arxiv.org/pdf/2210.15556#page=33)

## A further exact answer and the arithmetic-geometric boundary

- Listing a countable negatively closed subset of the real line, including its cardinality, has exactly the strong Weihrauch degree of the same operation on Cantor space. Splitting intervals at certified points of the open complement avoids duplicate addresses and preserves the finite count. This answers the more specialized Problem 6.6. [Proof](Listing.md) · [Original question](https://arxiv.org/pdf/2210.15556#page=33)
- A smooth unirational Fano quartic over \(\mathbb Q(t)\) retains the encoded minimum chain degree on its marked points. Every finite list of degree cutoffs can be preserved in a smooth specialization over \(\mathbb Q\). Kollár's finiteness problem for \(R\)-equivalence over a number field remains open. [Proof and field hypotheses](Arithmetic.md) · [Kollár, §5](https://www.jstage.jst.go.jp/article/kyotoms1969/40/3/40_3_689/_pdf/-char/en#page=16)

These are written proofs. Lean checks the bilinear central-coordinate elimination and the real intermediate-value inequality used in the free-loop obstruction. [Checked supporting statements](LeanProofs.md)
