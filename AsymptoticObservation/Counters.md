# Exact constrained rates with two zero-testing counters

In the single-track free-bit model of [Constrained strong powers](Filters.md), no stack alphabet for data is necessary. Two counters suffice, even with only unit changes, only one counter touched per letter and no simultaneous tests. The issue is to reproduce a prescribed density at arbitrarily small relative preparation cost. A universal machine alone does not give that conclusion.

**Theorem.** Use the three-vertex path $`P`$ with endpoints $`0,1`$ and center $`*`$. The allowable words in $`P^{\boxtimes n}`$ arise from length-$`n`$ paths in a finite control from reset back to reset. Each transition performs one of the following operations.

- Increment one of two nonnegative counters.
- Decrement one positive counter.
- Test one counter for zero.
- Do nothing.

Both counters start and end at zero. Each transition either emits $`*`$ or offers an independent choice of $`0,1`$. The control does not see the bit choices. Include a reset loop emitting $`*`$ and doing nothing. Then the possible limits of $`n^{-1}\log_2 A_n`$, where $`A_n`$ is the largest independent code among allowable words, are exactly the lower semicomputable reals in $`[0,1]`$. A single finite control suffices if a regular condition prescribing a program literal at each block start is allowed to vary.

One counter gives exactly the rational rates, by the context-free case in [the frequency theorem](Filters.md). The restriction to free bits matters to both statements.

## Counting and preparation

Call a transition offering a bit active. For a fixed path of length $`n`$ with $`b`$ active steps the word choices give a code of size $`2^b`$. Each allowable word specifies a subcube of $`\{0,1\}^n`$ by allowing either completion at each $`*`$. Distinguishable words have disjoint subcubes, so even mixing paths the largest code has size exactly two raised to the maximum active count. Concatenation and idle padding give the limit as the supremum of active fractions on nonempty paths. Finite path tests are decidable, giving the necessity assertion.

We use the classical prime-power register simulation of [Minsky](https://wolframscience.com/prizes/tm23/images/Minsky.pdf#page=10). We detail the output convention. Given a computably enumerable set $`E`$ of positive integers, a preparation using blank transitions can offer exactly the launches
```math
 (2^m,0),\qquad m\in E.
```
First work with a fixed finite collection of virtual registers with unit changes and zero tests. Choose $`m\ge 1`$ by an arbitrary positive number of increments in a designated register. Preserve a copy while testing membership by waiting for $`m`$ in an enumeration of $`E`$. Register machines can perform this simulation by storing the two sides of a tape as integers in a fixed base with nonzero digits and the scanned symbol in the control. Push multiplies by the base and adds a digit, and pop uses quotient and remainder, supplying a blank on an empty side. These operations use transfers through temporary registers, with fixed-size groups counted by the finite control. Copying is implemented by transferring to two registers and restoring from one. On success clear every register except the designated one.

Represent the virtual register values $`h_i`$ by the single integer $`\prod_i p_i^{h_i}`$ for distinct primes with $`2`$ assigned to the designated register. Initialize this physical counter to one and keep the second as scratch. An increment multiplies by a fixed prime, by consuming units and building groups in the scratch counter, then transferring back. For a decrement or zero branch, divide by the prime with the remainder in the finite control. If divisible, the quotient implements a decrement. A nonzero remainder indicates a zero exponent and the original number is restored by reversing the arithmetic. Empty-source tests end the transfers. This proves the stated launch property. For uniformity, use a fixed interpreter with its input program built in virtual registers from a delimited binary literal. A regular restriction to a prescribed literal on each preparation fixes the program. All preparation transitions and subsequent cleanup transitions remain blank.

## Reversible excursions with controlled length

Track both physical residues modulo $`20`$ in the finite control throughout the paths, starting at zero. Every allowed elementary operation updates them without extra steps. In particular direction changes based on residues need no test letters.

At an excursion boundary one counter holds a positive even $`z_0=2^m`$ and the other is empty. Use the two rules
```math
 5q+2\longmapsto 4q+1\quad(b=0),\qquad
 5q+4\longmapsto 4q+3\quad(b=1).
```
Write $`r_b=2+2b`$ and $`c_b=1+2b`$. Apply forward rules until the current value is divisible by five. Other residues without a rule cause failure. Each forward rule strictly decreases the value and leaves a positive odd number. A successful forward path has some length $`k\ge1`$, since a power of two is a unit modulo five. Write its successive values as $`z_0,\ldots,z_k`$ and its labels as $`b_0,\ldots,b_{k-1}`$.

At the terminal value reverse the rules. The current odd value determines the inverse by its residue modulo four. Continue until the first even value. This recovers exactly the path in reverse order and returns to $`z_0`$, since every intermediate value after a forward step was odd. The nonempty counter swaps on each step and therefore returns to its initial location as well.

Here are the exact lengths. For a forward rule execute some number of groups of five decrements of the source followed by four increments of the destination, then $`r_b`$ decrements and $`c_b`$ increments, then one source zero test. That test and the ban on negative counters force the group count to be $`q`$. In the inverse use groups of four decrements and five increments, then $`c_b`$ decrements and $`r_b`$ increments and one source zero test. In each direction all transitions of this rule are active for $`b=1`$ and blank for $`b=0`$. Each direction costs exactly
```math
 \ell_j=z_j+z_{j+1}+1.
```
The finite paths for the two alternative tails and the repeated groups can branch on their first transitions. The last zero test goes directly to the next rule boundary. There is no need for a transition solely to choose a branch, change direction or mark a repetition. In particular whether to start a new excursion or clean up is a choice of the next outgoing transition at the recovered launch. Only whole excursions can be repeated. The exact active fraction on every excursion is
```math
 R(m)=\frac{\sum_{j<k}b_j\ell_j}{\sum_{j<k}\ell_j}.
```
This rational is defined and effectively obtainable on all successful launches. Success is decidable by the strict decrease.

## Density of available fractions

Fix a nonempty binary pattern $`b_0,\dots,b_{k-1}`$. The forward rules with these labels followed by the condition $`z_k\equiv0\pmod5`$ determine one residue class for $`z_0`$ modulo $`5^{k+1}`$. Indeed, given a prescribed residue for $`z_{j+1}`$ modulo $`5^s`$, solve
```math
 4q+c_{b_j}\equiv z_{j+1}\pmod{5^s}
```
uniquely for $`q`$ modulo $`5^s`$, then set $`z_j=5q+r_{b_j}`$ modulo $`5^{s+1}`$. The resulting initial class is a unit and the prescribed intermediate residues prevent premature termination.

There are arbitrarily large $`m`$ with $`2^m`$ in this class. The order of $`2`$ modulo five is four, and $`2^4-1`$ is divisible by five exactly once. If $`u-1`$ is divisible by five to exact order $`a\ge1`$, the binomial expansion shows that $`u^5-1`$ has exact order $`a+1`$. Therefore the order of $`2`$ modulo $`5^{k+1}`$ is $`4\cdot5^k`$, the number of units. There is no parity constraint on the exponent $`m`$.

Put $`\rho=4/5`$. For this fixed pattern along the indicated powers of two, the recurrence gives $`z_j=\rho^j z_0+O(1)`$ for $`0\le j\le k`$. Thus $`R(m)`$ tends to
```math
 \frac{\sum_{j<k}b_j\rho^j}{\sum_{j<k}\rho^j}.
```
The values in this display are dense in $`[0,1]`$ as the pattern varies. Indeed the two maps $`x\mapsto \rho x`$ and $`x\mapsto 1-\rho+\rho x`$ send $`[0,1]`$ to intervals covering it. Recursive choice of inverse branches represents every $`x`$ as $`(1-\rho)\sum_{j\ge0}b_j\rho^j`$. The normalized finite truncations converge to $`x`$. Hence the successful rational fractions $`R(m)`$ are dense as well.

## Realization

Let $`t\in[0,1]`$ be lower semicomputable. Choose for $`E`$ exactly the successful exponents $`m\ge1`$ with $`R(m)<t`$. This is a computably enumerable set by the rational formula and approximation of $`t`$ from below. The enumeration uses only the abstract recurrence and the displayed lengths, independently of any time spent in preparation.

At a launch repeat any positive number of complete excursions, then clear the counters with blank transitions and return to reset. For fixed $`m`$ the cost outside the excursions can be held fixed while the number of repetitions grows. Every complete block has active fraction at most $`t`$ and fractions approach each permitted $`R(m)`$. Concatenation preserves the upper bound. Density gives supremum $`t`$ for $`t>0`$, and idle words suffice for zero. This proves the theorem.

Taking $`t=\sum_{e\in K}4^{-(e+1)}`$ for the halting set $`K`$ gives a two-counter constrained base $`2^t`$ of halting degree by the separated-tail argument in [the stack version](Filters.md). The unconstrained path still has capacity two. In this construction it is the legal-path condition, including unbounded counter tests, that restricts the vertices available in each strong power.
