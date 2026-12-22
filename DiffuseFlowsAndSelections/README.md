# Reverse mathematics of width, agreement and diffuse flows

How much information survives when a witness is replaced by a numerical answer? Three independent arguments vary the requested output while keeping tight restrictions on the input. All results are relative to $\mathsf{RCA}_0$. Each chapter specifies the representation of its objects and proves both implications of every equivalence.

## [Width and symmetry on binary trees](Trees.md)

Begin with a binary tree whose unique path is already supplied. For each cone leaving the path, let $w(n)$ count the words at relative depth $n$. Ask for simultaneous thresholds after which

$$
2^{k+d(n)} w(n)<2^n
$$

for every prescribed precision $k$. With zero or unit increments of $d$, the dividing line is simply whether $d$ is bounded.

| Result | Requested conclusion | Strength |
|---|---|---|
| 1 | Thresholds with bounded savings | Weak weak König's lemma |
| 2 | Thresholds with any unbounded savings | Weak König's lemma |
| 3 | A spine-preserving isomorphism from finite matches on pruned trees | Weak König's lemma |
| 4 | Counting the three-path teeth with only finitely many mistakes | Arithmetical comprehension |

The proof of 2 retains the input bits only at the increases of $d$. The unused bits produce exactly the width needed for the reversal.

## [Agreement in finite windows](Ramsey.md)

An increasing sample must respect an arbitrary prescribed gap function. What matters is which decisions persist from one window to the next.

| Result | Requested conclusion | Strength |
|---|---|---|
| 1 | Unanimity within arbitrarily long independent windows | Base theory |
| 2 | Persistent triple majorities for a variable finite list | $\mathsf{B}\Sigma^0_2$ |
| 3 | Joint local majorities and separate eventual row decisions | Cohesiveness |
| 4 | Tail agreement on sparse pairs with known error budgets | Arithmetical comprehension |

In 4 the erroneous positions can be completely hidden. A bound on their number nevertheless gives a finite vote which recovers the range of any injection.

## [Diffuse flows and one quadratic supremum](Flows.md)

At depth $h$ every node carries mass at most $2^{-h}$. A path can still support a unit flow by dividing equally along an auxiliary binary coordinate. All scores below omit the root.

| Result | Requested conclusion | Strength |
|---|---|---|
| 1 | Extend finite feasibility to a unit flow on a binary tree | Weak König's lemma |
| 2 | Normalize a family of individually feasible flows on countable alphabets | Analytic choice |
| 3 | Separate two incompatible families by a functional with a fixed margin | Arithmetical transfinite recursion |
| 4 | Give one optimal quadratic value for binary trees | Arithmetical comprehension |
| 5 | Give the same value on countable alphabets | Coanalytic comprehension |
| 6 | Replace geometric weights by arbitrary positive rational weights with a tail bound | Both classifications persist |

In 5 the output is just one real. Its approximations identify all rows admitting paths even though no maximizing flow is requested. The proof shows why extracting these bits does not secretly require choosing paths simultaneously.

