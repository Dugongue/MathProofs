# Minimal witnesses and a finite local test for Seese's conjecture

**Local theorem.** For every fixed $k$ there is a computable $m(k)$ such that the following suffices for ordinary MSO universality. A class contains induced witnesses of unbounded clique-width, and every induced subgraph on at most $m(k)$ vertices in each witness has linear rank-width at most $k$. The small subgraphs can have unrelated layouts. No stability or effectiveness assumption on the class is needed.

Universality means a fixed ordinary vertex-set MSO transduction has every nonempty finite simple graph among its outputs. We use bounded copying and finitely many unary parameters. By translating sentences and existentially quantifying these parameters, finite graph satisfiability reduces to satisfiability on the original class. Thus universality implies undecidability of its common theory. No decision procedure for an arbitrary subclass is assumed.

## Proof guide

1. [Principal reduction](Critical.md) permits simultaneous deletion of a set of independent parity checks while preserving unbounded width under nonuniversality. In particular one can keep just one representative per component of a graph of neighborhood differences.
2. [Linear layouts](Linear.md) gives the elementary argument with a half-graph exclusion, including direct finite enumeration for that case.
3. [The general local test](Layouts.md) uses a finite list of comparisons to remove the half-graph exclusion. In an infinite ordered limit, one earlier point of the right type can orient arbitrarily many comparisons. The resulting finite bound is computable via first-order completeness. No practical estimate is claimed.
4. [Recurrent matrix patterns](Minimal.md) gives a minimality argument covering both minimal hereditary families and escaping antichains. The distinction between recurrence inside finite witnesses and recurrence within the limiting family matters.
5. [Independent extensions](Extensions.md) combines these results. Even a bounded-clique-width limiting family would have to have unbounded linear rank-width, and hence supply all finite trees by an existing tree transduction theorem.
6. [Stable matrices](Stable.md) gives a separate sufficient theorem by minimizing the sum of two Littlestone dimensions and examining contacts between lower-dimensional pieces.

## Scope

The general Seese conjecture remains open here. In particular an unbounded-width sequence can have small induced subgraphs requiring layouts of arbitrarily high linear rank-width. The linear order argument uses a gap between two groups of independent rows and columns. General rank decompositions can branch and do not give such an order. The tree conclusion does not by itself supply all graphs.

The structural proofs are informal. Only the algebraic expansion in the principal reduction has a separate kernel check. No claim of priority is made.
