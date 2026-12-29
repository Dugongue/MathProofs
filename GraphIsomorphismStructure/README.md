# Graph isomorphism under random perturbations and algebraic structure

These proof notes treat three questions. How much independent noise suffices for polynomial **mean** running time? When does triangle parity restrict a permutation search to one proper coset? Can highly generated Latin squares still admit a polynomial isomorphism test?

## Perturbations

Start with an arbitrary $n$-vertex simple graph and independently toggle each pair at rate $p\le1/2$. The test is deterministic and always correct. The expectation is over the perturbation, with the worst relabeling and comparison graph chosen after it.

| Starting graph | Sufficient lower bound on $p$ for polynomial expected time |
| --- | --- |
| Arbitrary | $100/n$ |
| Every two open neighborhoods differ on at least $c n^\alpha$ vertices, $0<\alpha\le1$ | $c_0 n^{-1-\alpha/(4\lceil20/\alpha\rceil+2)}$ |
| Latin-square graphs and Steiner triple system block graphs | $c_0 n^{-1-1/324}$ |
| Conference graphs | $c_0 n^{-1-1/82}$ |

Here $c,c_0>0$ are fixed. The bounds are sufficient and the constants are not optimized.

* [Linear expected noise](SmoothedGI.md) bounds the number of exceptional vertices in the random core. The tail pays for searching over possible pins. It uses the [disparity component estimate](Disparity.md) after three rounds of random singleton colors.
* [Separated neighborhoods](SparseNoise.md) uses orthogonality of successive row differences, disjoint bases in a random matching and Fourier inversion. Section 5 proves the implication to worst-case zero-error randomized polynomial time **if** the power saving below $1/n$ holds for all centers. The separation assumption excludes the padding graphs used in that implication.

## Structure without perturbation

* [Triangle parity](Johnson.md) gives one proper covariant coset in two regimes of the action on pairs. It gives polynomial canonical forms for quadratic majority functions and for several classes of sparse exceptions. The padding reduction in Section 5 shows that matching unrestricted triangle relations already contains graph isomorphism.
* [Latin squares and Steiner systems](LatinSteiner.md) gives the sharp generator extremum $m-1$ for squares of order $2^m$ outside group isotopy, an elementary abelian quotient theorem near maximal generation, and a polynomial classification for a family of nonassociative Latin squares and anti-Pasch designs. The number of required generators in that family is unbounded.

## Scope

These are mathematical proofs with cited dependencies. A proper coset still leaves a residual action to solve. A classification on a family of Latin squares does not yield a general procedure for that action. Likewise, a bound for one refinement dimension or proof system does not exclude combinations of methods. The notes do not establish unrestricted worst-case graph isomorphism in deterministic or zero-error randomized polynomial time.
