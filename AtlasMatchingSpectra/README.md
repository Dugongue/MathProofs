# Atlas 203 · Exact matching by positive coefficients and cost spectra

**Status.** The unrestricted deterministic polynomial-time question
remains unresolved here. We prove an exact noncancelling determinant
criterion on every input, deterministic polynomial bounds under several
different hypotheses, and exponential lower bounds on two particular
representations. The lower bounds do not exclude other algorithms.

An input is a finite simple bipartite graph with red or blue edges and
a binary integer $k$. The question is whether some perfect matching
uses exactly $k$ red edges. Reject unequal side sizes, targets outside
$0,\ldots,n$ for side size $n$, or the absence of an ordinary perfect
matching. The empty graph realizes just zero. These preliminary steps
matter when measuring time in the input bit length.

## Results

| Proof | Transfer | Scope |
| --- | --- | --- |
| [Algebra](Algebra.md) | Cancel permutation signs by exterior products and binary Fourier inversion | With a supplied rank $d$ correction and at most $p$ marked choices, $2^d7^p\operatorname{poly}(n)$ using the faster arithmetic below |
| [Straightening](Straightening.md) | Replace all complementary matching problems at once by a polynomial matrix with nonnegative minors | An exact two by two criterion, a six-edge obstruction and a factor-six search for fractional load in fixed orders |
| [Circulation](Circulation.md) | Replace robust interiors by balanced flow, then use two exterior products to enforce distinct endpoints | $49^p\operatorname{poly}(n)$ for at most $p$ special arcs, allowing arbitrary numbers of blocks |
| [Geometry](Geometry.md) | Reconstruct attainable costs from two strips at the extrema | Full polynomial-time support under bounded normalized changes at the two extrema, with a further theorem for totally unimodular systems |
| [Gluing](Gluing.md) | Transfer attainable cost sets across induced cycles and contractions | Sharp hereditary gap criterion and adaptive algorithms for bounded local repairs |
| [Moments](Moments.md) | Transfer alternating endpoints to paired vertices of a moment polytope, then to a polynomial filling | Exact affirmative and negative criteria, with dimension and explicit certificate lower bounds |

The formulas are mathematical arguments. No computational or formal
verification is assumed. No priority claim is made.

## What the single-permutation reduction buys

In the restricted model the blue graph is one Hamiltonian cycle and
the red edges give one perfect matching. Write $N$ for the side size
and $r$ for the red target. Mark whichever color has fewer required
edges. If red is marked, use the blue cycle order. If blue is marked,
order the red endpoints as consecutive pairs. In each case the
unmarked crossing matrix is zero. The sign cancellation in Algebra
and the matrix multiplication in Straightening therefore give

$$
             7^{\min(r,N-r)}\operatorname{poly}(N)
$$

for decision and witness recovery on **every** such permutation.
This is polynomial for logarithmic distance to either endpoint.
For middle targets one can also enumerate the red subsets directly
and test alternation. The displayed bound is useful near the ends.

The earlier single-permutation reduction can place the translated
target far from both ends. Its blue volume is $2(nd+k)$ for a padding
length $d\ge n$ in that construction. Reducing the graph to a single
permutation does not supply a logarithmic bound. Likewise, marking
all edges of a general graph makes the determinant criterion exact
but uses exterior dimension parameter $2n$. The resulting coefficient
is a known positive multiple of the entire matching count at $k$.
The exponential size cannot be ignored.

## Using the transfers together

A useful combined result operates on the original graph before
padding. Contract surplus-one regions as in Gluing. Each balanced
exit problem has a table of cost offers inherited from smaller
regions. For each such problem and the final exterior one can use
either of the following two guarantees independently.

1. A bounded number of exceptional edges repairs the hereditary
   progression criterion of Gluing.
2. The table has a split into ordinary and marked offers, with
   supplied orders satisfying the straightening criterion on the
   ordinary offers. The maximum number of marked choices needed
   for one witness of each attainable cost is logarithmic in the
   original side size.

Under these hypotheses the entire cost support and witnesses are
obtainable in deterministic polynomial time. For the second case
test every cost through the original side size and every permitted
marked count. To certify the logarithmic bound it suffices, for
example, to maximize the number of marked choices over all assignments
or over each fractional cost slice. The first case uses bounded
branching depth. The contraction proof gives only polynomially many
balanced problems, keeps costs polynomially bounded and lifts the
answers using saved choices. Thus the bounds need hold locally,
even when the number of exceptional choices over the full construction
is large. The required orders and decompositions have to be supplied
or obtained within the time bound.

A different composition in Circulation uses positive sums over
walks only near the two extremal values. The progression theorem
then gives interior costs without any small-load assumption on
interior witnesses. Its grouping hypothesis is substantive.
Failure to establish a hypothesis gives no negative answer.

## What still needs a proof

No argument here bounds the cost of these routes on every graph.
For example, a dense two-color block pattern forces linear load for
the simultaneous minor replacement in every order. An explicit
filling in Moments can require exponentially many columns even when
a short parity argument decides the graph. And a sign-rank example
in Algebra rules out compressing a particular product of local
corrections into polynomial dimension. These obstructions concern
different models. They do not prove that one instance defeats
every possible combination.

For context, [Goel's preprint](https://arxiv.org/abs/2612.04427)
reports a deterministic subexponential result. The preprint
[Bipartite Exact Matching in P](https://arxiv.org/abs/2604.01571)
was withdrawn in version 4. Neither is used as a premise here.
