# Proof checks and relation to earlier work

## What the structural statements require

The arguments distinguish membership in an individual class, satisfiability on the class, and the set of degrees obtained by varying subclasses. Even if class membership and ambient satisfiability are decidable, subclass satisfiability can have nonzero degree. Theorem A controls which degrees are possible while keeping the abstract test algebras isomorphic.

**Effective tests.** A Turing reduction requires an actual translation on query codes. Abstract definability is insufficient. In the cycle construction, a sentence is translated to an automaton and an ultimately periodic set by an effective procedure. In reverse, an explicit period table gives a modular coloring formula. If the Boolean quotient has a computable disjoint sequence, every c.e. degree is attained. Infinitude of the abstract quotient alone does not provide such a sequence.

**Two finiteness operations.** Deciding whether a test is finite and listing all points of a finite test have different strengths. Theorem B shows exactly where a finite test can contribute a degree. It still assumes decidable finiteness. No inference about the case of decidable nonemptiness alone follows. If listing is available, the part coming from finite tests collapses to zero.

**Stabilization.** In the oracle approximation in Theorem B, common prefixes are compared by the original codes, not the modified disjoint regions. Any change resets the affected suffix. A final negative answer on a reserved region certifies permanence because every discarded region receives a point. Permanent finite exclusions affect future placements only and cannot exhaust any infinite request. No computable bound on the settling stage is asserted. The true oracle computes a sufficient stage for each requested prefix.

**Logarithmic space.** The resource bound applies to membership on unary lengths or explicitly presented objects. Compiling an arbitrary query can be very expensive. The clock construction spreads compilation across later lengths. It does not put the satisfiability reduction itself in logarithmic space.

**Graph and word checks.** In the fork argument a proper subgraph can retain two degree-3 vertices in different components. The background therefore permits two branching tree components, each with exactly one degree-3 vertex with at least two leaf neighbors, every other degree at most two. The cycle argument uses only individual cycles and linear forests. For a pumped word $xy^n z$ occurring in $xy^m z$, the inner periodic run lies in the outer one because both end lengths are fixed. One complete period aligns the two periodic extensions even when $y$ is a proper power. These points preserve the small-background and incomparability arguments. The [structural theorem of Ding](https://doi.org/10.1002/jgt.3190160509) and [work on wqo for words](https://arxiv.org/abs/2501.07428) concern the underlying orders.

**Automatic orders.** Child comparisons made with different sibling values require equal diagonal states of those siblings. Domain states alone would not justify the comparison. The pumping proof retains the diagonal states and both one-sided padding states. Well-foundedness is essential to the argument. For example, order pairs of unary branches by the usual order in the first component and the reverse order in the second. The diagonal is an infinite antichain, but a regular set of such pairs is a finite union of rectangles by the two child states. Each rectangle containing distinct points has a comparable pair. Thus there is no infinite regular antichain in this example.

## Literature comparison

| Earlier result | Distinction relevant here |
|---|---|
| [Downey, Goncharov and Hirschfeldt, Degree Spectra of Relations on Boolean Algebras](https://www.math.uchicago.edu/~drh/Papers/Papers/boolean.pdf) | The classical relation spectrum varies the computable copy and follows a distinguished relation. Here each presentation is fixed while a computable selection varies. The resulting sets of degrees are then compared across presentations. |
| [Bazhenov, Harrison-Trainor and Melnikov, Computable Stone Spaces](https://homepages.ecs.vuw.ac.nz/~melnikal/CSSp.pdf) | Failure of effective categoricity for spaces with infinitely many isolated points is established. Failure of computable isomorphism alone does not imply different hit spectra. |
| [Conidis on TAC](https://www.math.csi.cuny.edu/~conidis/papers/TAC.pdf) and [Cervelle, Gaudelier and Patey, Theorem 5.1, Lemma 5.2 and Corollary 5.3](https://ludovicpatey.com/media/research/cac-for-trees.pdf) | Avoidance of a fixed low oracle is prior work. The tree proof makes the single infinite path explicit to obtain a finite-cofinite quotient and transfers avoidance to satisfiability. |
| [Yamakami and Kato on dissection](https://arxiv.org/abs/1202.4883) and [Rubtsov and Vyalyi on regular realizability](https://arxiv.org/abs/2311.15381) | Splitting languages and encoding problems by intersection with a fixed filter are established methods. Theorem A compares all computable selections for a fixed family of periodic tests in each of two presentations. |
| [Bergsträßer, Ganardi, Lin and Zetzsche on Ramsey quantifiers](https://arxiv.org/abs/2205.09015) | Their infinite-clique decision theorem supplies the algorithmic upper bound. The repeated-context proof supplies a regular family of incomparable names and a linear bound for locating equivalent representatives. |

The proofs are mathematical arguments by hand. These comparisons identify relevant precedents and do not certify publication priority.
