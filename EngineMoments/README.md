# Priced decisions for matrix moment problems

A real parameter $t\in[0,1]$ specifies symmetric polynomial matrices $M_0,\ldots,M_d$. The unknown object is a finite positive semidefinite matrix measure on $[0,1]$ satisfying

$$M_j(t)=\int x^j\,d\mu(x).$$

We ask which facts about this problem can be inferred from priced polynomial comparisons on $t$. The [solver](Source.md) computes the exact minimum worst-case price for a finite menu of acceptable answers. It handles matrix weights that need not commute, singular data, simultaneous lower bounds on atom weights, and parameters occurring only at isolated roots. An additional rational routine gives the full matrix interval for the next moment.

The [proof](Proof.md) gives a four-rank calculation of the interval's size, how it changes on adjoining any next moment, and how many rank-one summands are needed. It derives the criteria directly. For the classical theory of matrix intervals and distinguished solutions see Fritzsche, Kirstein and Mädler, [On the structure of Hausdorff moment sequences of complex matrices](https://arxiv.org/abs/1701.04246) and [Matricial Canonical Moments and Parametrization of Matricial Hausdorff Moment Sequences](https://arxiv.org/abs/1711.00797). We make no priority claim for the interval theory.

## A question that detects uniqueness

Take $M_0=I_2$ and $M_1=\operatorname{diag}(t,0)$. Then $M_2$ can be any matrix between $\operatorname{diag}(t^2,0)$ and $\operatorname{diag}(t,0)$ in positive semidefinite order. The measure is unique just at the two endpoints. The minimum number of rank-one summands remains two throughout. Asking $t^2-t\ge0$ directly decides uniqueness.

```json
{"moments":[[[1,0],[0,1]],[[[0,1],0],[0,0]]],"reserves":[],"tests":[[[0,-1,1],3]],"accept":{"one":["unique"],"many":["not",["unique"]]},"budget":3}
```

Use the [base Engine](../EngineArithmetic/Source.md) with [markov.py](../EngineMarkov/Source.md) and the [two listings](Source.md). Save the example as case.json. Run `python moments.py < case.json` and `python test_moments.py`. To obtain both matrix endpoints at a rational parameter, call `moments.interval(problem['moments'], '1/2')`. This routine rejects infeasible input.

Each entry is an integer, a rational string or a list of coefficients in ascending order. Each question is a polynomial and a positive integral cost. Its reply is true for a nonnegative value. The budget is a nonnegative integer. The parameter always ranges over the entire unit interval, even when some data are infeasible.

Answers have names and acceptance formulas using the following predicates, with zero-based indexing. They can be combined with prefix and, or and not.

| Formula | Meaning |
| --- | --- |
| `["exists"]` | A representing measure exists. |
| `["unique"]` | Exactly one exists. |
| `["atoms",k]` | There is one with at most $k$ rank-one terms, allowing repeated locations. |
| `["freedom",k]` | Data are feasible and the difference of next-moment endpoints has rank at most $k$. |
| `["reserve",j]` | A representing measure dominates the entire $j$th prescribed atomic measure. |

A reserve group is a list of pairs $[x,W]$ with polynomial location and symmetric polynomial weight. Every location must lie in the unit interval and every weight must be positive semidefinite at the parameter for the predicate to hold. Repeated locations add. For scalar moments $1,1/2$, reserving half at each endpoint works. Two reservations of one third each at zero cannot coexist, although either alone works.

The implementation computes signs of coefficients of determinants as polynomials in $t$. It reuses the exact open-interval root isolation from [EngineMarkov](../EngineMarkov/README.md) and adds both endpoints explicitly. Each representative carries the exact predicate truths and bit replies, including at irrational roots. Repeated observations cannot distinguish points with the same bit string. The Engine's finite planner therefore computes the true optimum by testing common answers before recursively choosing the least-priced split including the worse child. If some full reply string has no common answer, coverage fails. The arithmetic is exact but degrees and the number of transcripts can grow rapidly.

Tests include an irrational feasibility boundary, inconsistent matrices, interacting reservations and 42 random matrix sequences through degree six. They compare the four-rank result against independent elimination of the endpoint inequalities, then adjoin each endpoint and check uniqueness and the predicted number of rank-one summands. These are executable tests accompanying a mathematical proof.
