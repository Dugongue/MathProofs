# Two diagonals, integral relations and exact restrictions

**Research proofs.** The unrestricted implication remains open here. We resolve a finite question in Appendix C, give sufficient conditions and quantitative rates for the main problem, and isolate a remaining issue about freely chosen linear maps. No claim of priority is made.

## Problem

Let $X_D=\sum_{i,j=1}^D e_i\otimes e_i\otimes e_j\otimes e_j$, ordered as $a,a',b,b'$. It consists of two independent wires connecting opposite corners of a square. Additional legs have one-dimensional output. [Eto, Corollary 8.15](https://arxiv.org/pdf/2612.39031#page=53) singles out the following implication for every nonzero integral supply $T$ on any fixed finite set of legs containing these four. Its condition is (QX).
$$
         X_2^{\otimes k}\preceq_A T
         \quad\Longrightarrow\quad
         X_2^{\otimes k}\lesssim T.
$$
We use $k\ge1$, the case of zero wires being immediate. On integral tensors the arithmetic preorder equals the two-error preorder $\preceq_M$. Exact asymptotic restriction $\lesssim$ allows subexponentially many copies with rational maps. The [definitions and quantifiers](Duality.md) are important. The definition requires witnesses at all precisions and large powers. We make no inference from a single congruence modulo two to the arithmetic preorder.

## Results

| Note | Result and scope |
| --- | --- |
| [Controlled-sign tensor](Walsh.md) | Three unassisted copies cannot give $X_{4,5}$ or $X_{3,6}$ in characteristic zero. The maximum product is at most 16 over the rationals and equals 16 over $\mathbb Q(\sqrt5)$. All half versus half-plus-one splits are excluded from three copies onward. |
| [Integral relations](Duality.md) | For all integral targets, replace modular witnesses by lists of ternary images with no short integral relation detecting the target slices. Exact comparison asks for no detecting relation of any length. Sparse block lengths suffice. A volume inequality and an example delimit this method. |
| [Contraction geometry](Geometry.md) | For two diagonals, low slice rank on a locus of sufficiently small codimension gives exact extraction. This includes subexponential geometric border partition rank allowing all pairings and slices. |
| [Universal incidence](Incidence.md) | Every rational projective scheme occurs as the scheme of directions of slice rank at most two in suitable witnesses even for $X_2$ supplied by itself. |
| [Dyadic windows](Windows.md) | Two short intervals in the map expansion suffice for a test on the errors after rounding, with cancellation allowed. |
| [Network supplies](Networks.md) | For products of wires with arbitrary helpers, the two copy exponents equal the maximum positive cut deficit. Direct sums admit upper and lower distribution formulas agreeing under a common optimizer condition. |
| [Four-site prices](Prices.md) | For arbitrary direct sums of $m$ graph products on the four sites, modular comparison bounds the exact copy exponent by $(3-2\sqrt2)\log_2 m$. The rate fraction $(2+\sqrt2)/4$ extends to nested products and subset sums of shared labels. |
| [Two-cut trade-off](Cuts.md) | The sharp two-cut graph frontier of Zhu, Ren and Liu persists for simultaneous small and divisible errors, even for border decompositions. This compares rank budgets with no prescribed supply. |

## What would finish the unrestricted problem?

Fix a distinguished leg. At power $n$, $E$ is the span of the target slices and $U$ the joint slice span of a freely chosen list of ternary images of the powered supply. Let $\lambda$ be the least integral length of a relation annihilating $U$ but detecting $E$, or infinity if none exists. A counterexample would have both properties below.

1. For every copy exponent $\epsilon>0$ and constant $c$, some list of size at most $2^{\epsilon n}$ has $\lambda>2^{cn}$ for all sufficiently large lengths, allowing the lists to vary.
2. For some fixed $\epsilon_0>0$, every list of size at most $2^{\epsilon_0 n}$ has finite $\lambda$ at every positive length. Indeed a capturing list at even one length bounds the exact exponent by its rate.

These two conditions are also sufficient for a counterexample by [the dual test](Duality.md). Bounding finite lengths separately for each list fails even for the identity comparison. The problem is to replace lists while respecting their exponential cost. None of the positive cases here shows that replacement is always possible.

The three-copy exclusion answers the finite question [following Eto's Corollary C.6](https://arxiv.org/pdf/2612.39031#page=80). It neither supplies such a counterexample nor settles the asymptotic extraction rate of the controlled-sign tensor.
