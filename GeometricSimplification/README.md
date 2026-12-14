# When does a geometric translation simplify a problem?

A translation is useful for a specific task if it reduces the work required to answer the original question, including the cost of returning the answer. We study four measurable gains. They concern how many candidates must survive, how many rounds must be checked, how complicated a limiting witness must be, and how much reserve is needed to round an integral demand.

## Main results

| Question | Positive conclusion | Boundary |
|---|---|---|
| [Can a search forget most of its past?](Compression.md) | For a fixed constructible success relation over an algebraically closed field there is an effective dichotomy. On the bounded side a constant number of original candidates preserves every future answer. A further decidable test determines whether rules respect these answers. | On the unbounded side, lists of length $n$ can require at least $n$ field coordinates even with arbitrary encoding and constructible decoding. |
| [When can a finite test decide indefinite play?](Uniform/Proof.md) | A bounded relation on each feedback cycle gives an explicit cutoff. Proper existential and open universal moves with closed tests give a different computable cutoff. A dimension condition on reachable states also lets all finite horizons imply a strategy. | One excess dimension allows failure at every fixed finite transcendence degree. The proof classifies path existence and implication for sequence equations, even with homogeneous quadratic equations on consecutive positions. |
| [When do limiting witnesses return?](Rigid/Proof.md) | For one vector in the limit of a moving span with prescribed generators, finite rank tests replace arbitrary power series. With $r$ prescribed generators, polynomial factors and coefficient poles of order at most $2r$ suffice. A greedy elimination reduces the search. | A finite reduced section prevents collisions but allows linear dependence. Two rational tensors have the very same six reduced rank-one points and ordinary rank seven, with respective geometric border ranks six and seven. Several missing directions can require simultaneous motions. |
| [When does fractional feasibility return an integer solution?](Integral/Proof.md) | A fraction $\alpha$ of successful residue tests gives a reserve of order $1/\alpha$ at fixed rank and bounded basis coordinates. A separate randomized construction uses $O(\log(2/\alpha)/\alpha)$ expected solver calls with a larger explicit reserve. Fundamental cycles test eventual recovery for two matroids. | The reciprocal dependence can be necessary. The results apply with the stated reserve and lattice. They do not in general give an unpadded decomposition. |

## The connection

[The transmission theorem](Joint.md) gives a converse to compression. If bounded summaries fail, **two copies of the same relation can test equality of arbitrary field elements** using constructible existential choices on each side. Sometimes one copy cannot do it. Allowing a fixed number of such copies per feedback edge leads either to bounded horizons or to a language capable of simulating arbitrary constructible path problems. The latter assertion concerns expressive power. It does not predict the difficulty of every individual instance.

[The tensor theorem](Tensors.md) supplies bounds even as the format grows. For fixed $k$ and algebraically closed field, a bounded sublist of tensors preserves the entire set of centres within geometric border rank $k$ of them all, independently of order and dimensions. The proof uses [Draisma and Kuttler, Theorem 2.1](https://arxiv.org/pdf/1103.5336#page=5). For matrices the exact list bound for rank at most $k$ is $\binom{2k+2}{k+1}$ when both dimensions exceed $k$.

[Independent sums of choices](Joint.md) give a computational consequence. Over explicitly stored rational tensors with geometric tests in characteristic zero and fixed $k$, deciding whether some sum has border rank above $k$ admits a deterministic polynomial time algorithm. The varying-order proof uses an existential contraction constant. Fixed order requires no such input. Ordinary rank above two already gives NP-completeness on $2\times2\times2$ choices. Low border rank changes the answer to the algorithmic question too.

## How to use the tests

1. Specify the original quantifiers, field, costs and required witness. Keep equality constraints between repeated uses visible. Check both implications of the translation.
2. Write down what a future query can observe. Test boundedness and compatibility with each rule. In a recursive problem inspect the entire transition across a feedback edge, including any information that bypasses the proposed summary.
3. For a relaxation, identify the exact task of returning to the source. Test dependence as well as collisions for limiting bases. For a discrete demand record the lattice, the reserve and the cost of acquiring the probe witnesses.
4. State the actual gain. A bound on rounds, a bound on field operations, and a bound on bit time answer different questions. None alone implies a calibrated probability of solving an open problem.

## Verification and scope

These are proposed arguments with internal cross-checks. They make no claim of priority, formal verification or independent publication review. Each note describes the existing results it uses. In particular the sequence results build on work on difference equations and the density arguments use classical addition and concentration theorems. No recent unverified lab result is required for the main claims.

[Results.txt](Results.txt) records finite checks. Run [Check.py](Check.py), [Uniform/Check.py](Uniform/Check.py), [Rigid/Check.py](Rigid/Check.py) and [Integral/Check.py](Integral/Check.py) separately with Python 3.10 or later and assertions enabled. They use the standard library. The tests check examples and finite identities. They cannot verify the uniform bounds, asymptotic complexity classifications or general proofs by enumeration.
