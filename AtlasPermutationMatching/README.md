# Atlas 203 · Deterministic exact bipartite matching

**Partial results.** Given a finite simple bipartite graph with red
and blue edges and a binary integer $k$, decide if a perfect matching
uses exactly $k$ red edges. The [ProofAtlas](https://www.proofatlas.ai/)
rank 203 question asks for deterministic time polynomial in input bit
length on **every** instance. We obtain several polynomial regimes and
a family where their bounds all deteriorate. The general question
remains unresolved here.

## Start on the original graph

Reject unequal side sizes, impossible counts and graphs without perfect
matchings. The empty graph realizes exactly zero. Write $a$ for the
minimum attainable red count and $g$ for the distance from $a$ to the
next distinct attainable count. These values take polynomial time to
find. Handle the case of one attainable count directly.

* [The first-gap theorem](Blocks.md) gives deterministic decision and
  witness recovery for $k-a\le K g$ for **every fixed** $K$, including
  arbitrarily many ties at the optimum. Interchanging colors gives the
  same guarantee at the other end. A polynomial-size linear program
  can lower the parameter further.
* [The matrix test](Matrix.md) implements the range $0\le k-a<3g$.
  Its decision function tries both ends and returns True, False or
  None, the last meaning that this test makes no decision.

For example, if the first two attainable counts are 10 and 110,
the first-gap theorem with $K=4$ covers targets through 410. The
matrix test from that end covers targets through 309. Neither bound
assumes all intermediate integers occur.

## Use the single-permutation model

The earlier single-permutation reduction in *Four structural reductions
for ProofAtlas*, section on rank 203, constructs a cubic bipartite brace
with one blue Hamiltonian cycle and a red perfect matching. Its side
size $N$ is polynomial in the original size. The blue order is
$u_0,v_0,\ldots,u_{N-1},v_{N-1}$ and the red edges specify just one
permutation $u_i v_{\pi(i)}$. A positive red target $r$ asks for $r$
chords whose endpoints alternate between rows and columns when read
cyclically. The surviving blue paths must have even order and
then each has a unique completion. At zero there are two blue choices.

| Route | Quantity controlling runtime | Conclusion |
| --- | --- | --- |
| [Contract red edges](Algorithms.md) | Blue volume $N-r$ divided by directed girth | Exact counts for every fixed ratio, with a faster matrix formula below three |
| [Switch chord endpoints](Algebra.md) | Minimum binary rank $d$ after switches and diagonal choices | All counts via at most $2^{d+1}$ determinants, with polynomial search for fixed $d$ |
| [Use prefix totals](Exchange.md) | Number of blocks leaving two signed terms per inequality | Convex description after fixing parities and deterministic feasibility for fixed block count |
| [Choose the order](Order.md) | Minimum such block count over orders and cuts | Polynomial construction within a factor three, and a simultaneous lower bound for the routes |

The first route sums diagrams of bounded complexity. Its time bound has
a parameter-dependent exponent. The second corrects determinant signs
by character sums. The third uses integer feasibility of signed pairs.
The lower bounds apply to the stated parameters. They give no hardness
result for the decision problem.

## Reproduction

Use Python 3.11 and run each note's Python blocks together, in order,
in a separate process. Algebra uses SymPy. For [Checks](Checks.md)
extract the modules from the Universal Engine transfer package using
the instructions in its Source note and put them on the Python import
path. The other replays need only the standard library.

The checks include all 19,768 square matrices with entries missing,
red or blue through side size three including the empty matrix, 240
seeded larger matrices, all 675 simple permutations of sizes three
through seven for the packing formula, and all 96 through size six
for determinant counts and the engine transfers. The general diagram
automaton and LP parameter theorem are mathematical constructions.
The executable tests cover the indicated specializations.

## Context

Dave Goel's [Deterministic Exact Matching in Subexponential Time](https://arxiv.org/abs/2612.04427)
reports an unrestricted subexponential bound. The preprint
[Bipartite Exact Matching in P](https://arxiv.org/abs/2604.01571)
was withdrawn in version 4. We use neither claim as a proof step.
No priority claim is made for the restricted algorithms.
