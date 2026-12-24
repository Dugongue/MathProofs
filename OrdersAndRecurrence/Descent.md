# From linear descent to towers and an Ackermann diagonal

Consider a finite list of linear rules on natural tuples. Each tuple is assigned a truth value. A rule says that truth at one tuple implies truth at another whenever the displayed linear tests on the two tuples hold. Pin a single start true and all bad tuples false. There is a coloring exactly when no bad tuple is reachable, since one may mark just the reachable tuples. We classify **noncolorability**.

The following restriction puts all the growth in the descent coordinates. A configuration consists of a clock $`c`$, a rank $`r\in[0,c]^k`$, a finite label and finitely many work registers. Each step increases $`c`$ by one, strictly decreases $`r`$ in lexicographic order with the leftmost digit most significant, and bounds each new work register by $`2M+1`$, where $`M`$ is the maximum of one, $`c`$ and the old work values. These conditions are part of the semantics and can themselves be written as finite disjunctions of linear tests. Further edge and bad-state tests are quantifier-free Boolean combinations of linear inequalities. Start with unary clock $`n\ge1`$, legal rank and binary work data. All fields are explicit.

Put

```math
H_1(n)=2n,\qquad H_{k+1}(n)=H_k\big((H_k+1)^{\circ n}(n)\big),
```

where $`H_k+1`$ adds one to the output and the superscript denotes iteration.

**Theorem 1.** The largest possible final clock is exactly $`H_k(n)`$. For every fixed $`k\ge1`$ noncolorability is complete under polynomial many-one reductions for

```math
\bigcup_p \mathrm{NTIME}(H_k(p(N))),
```

where $`N`$ is the input length and $`p`$ ranges over positive integer polynomial bounds. With the number of explicit rank coordinates unrestricted the exact class is

```math
\bigcup_p \mathrm{NTIME}(H_{p(N)}(p(N))).
```

The first three fixed levels are NP, NEXPTIME and nondeterministic time with towers of polynomially bounded height. Variable rank reaches a polynomially padded Ackermann diagonal. The displayed union specifies the padding convention. Compare the broader ordinal descent theory of [Schmitz](https://lsv.ens-paris-saclay.fr/Publis/PAPERS/PDF/schmitz-rp14.pdf).

## Exact length

One digit permits at most $`n`$ steps, attained from digit $`n`$ by unit descent. For $`k+1`$ digits split a run into blocks on which the first digit is constant. In each block the suffix has the stated $`k`$-digit bound, and a first-digit drop costs one more step. There are at most $`n`$ drops and one last block. Monotonicity of the functions gives the displayed recurrence.

Equality is attained with every initial digit $`n`$. Decrement the rightmost nonzero digit by one and reset all digits to its right to the new clock. Keep earlier digits fixed. This runs every suffix block to exhaustion before dropping the leading digit and starts the next suffix at its maximum. The rule uses one linear case per possible chosen digit. In particular

```math
H_2(n)=(n+1)2^{n+1}-2 .
```

For $`n\ge2`$, $`2^n\le H_2(n)\le 2^{3n}`$. Iterating $`H_2+1`$ therefore builds at least a tower of height $`n`$ and at most one of height $`O(n)`$ over the starting argument, since $`2^{3x}+1\le2^{2^{2^x}}`$ for $`x\ge2`$. This gives the third-level description after polynomial padding.

## Completeness

Guess one legal successor at a time until reaching a bad label or exhausting the rank. At step $`t`$ the work bit lengths are $`O(N+t)`$ by the growth condition. Thus the simulation costs polynomial time in $`N+H_k(n)`$. This overhead is absorbed uniformly by the stated unions. By the exact formula, $`H_2(Cx)`$ dominates any fixed power of $`H_2(x)`$ for sufficiently large constant $`C`$. For $`k\ge3`$ the recurrence gives $`H_k(x+1)\ge H_{k-1}(H_k(x))`$ by increasing the starting point and adding one iteration. This is at least $`2^{H_k(x)}`$. The functions increase also in the rank index. To see the name Ackermann diagonal directly, the recurrence iterates the preceding function at least $`n+1`$ times. Starting with doubling, it dominates the diagonal of the hierarchy starting with successor and using $`n+1`$ iterations at each successor stage. For the reverse comparison let $`F_0(n)=n+1`$ and $`F_{i+1}(n)=F_i^{\circ(n+1)}(n)`$. Then $`H_k(n)\le F_{2k-1}(n)`$ for $`n\ge1`$. The base is immediate, and if $`H_k\le F_j`$ then $`H_k+1\le F_j^{\circ 2}`$. In $`F_{j+2}`$ even the first two iterations of $`F_{j+1}`$ give at least $`2(n+1)`$ applications of $`F_j`$, enough for $`H_{k+1}`$. The linear case uses ordinary polynomial padding. These estimates allow all fixed polynomial costs and the explicit input rank.

Conversely consider a fixed nondeterministic machine with one of the displayed time bounds. Encode a tape by two binary stacks with bottom sentinel one. Push and pop are $`z'=2z+b`$ and $`z=2z'+b`$ with $`b\in\{0,1\}`$, with a separate empty-stack test. A fixed tape alphabet costs a constant number of binary operations per symbol. Use the finite labels for control and let acceptance be the bad state. Every instruction obeys the work growth bound. The input stacks have polynomial-length binary descriptions.

Attach the greedy rank rule to every machine step. Choose a polynomial starting clock so that $`H_k(n)-n`$ covers the entire simulation by the preceding estimates. For the varying-rank class use the source polynomial number of digits, increasing to at least three if convenient. The product of the instruction cases and the greedy rank cases is still polynomial in the reduction input. Reachability is now exactly acceptance. The argument also preserves accepting paths if accepting configurations have no successors and distinct choices leading to the same configuration receive distinct intermediate labels. $`\square`$

## Where the numerical control enters

**Theorem 2.** If the rank cap $`r_i\le c`$ is removed but lexicographic descent retained, noncolorability is computably enumerable complete already for two digits. Each individual run still terminates. Removing descent while keeping the other bounds gives the same completeness with one digit.

**Proof.** With two digits start at $`(1,0)`$ and move to $`(0,t)`$ for any natural $`t`$. The work registers are unchanged. Follow the machine simulation with the second coordinate decreasing by one per step. A finite accepting run exists exactly when some fuel suffices. With no descent keep a zero rank forever and run the simulation directly. In both cases finite paths can be enumerated. The first construction uses infinite branching at the initial step. $`\square`$

## Order type alone cannot bound the clocks

For a separate variant allow a supplied polynomial-time comparison of unary rank names. Every total machine runtime $`T(a)`$ can occur as the exact length of a unit-growth decreasing run in a presentation of order type $`\omega`$.

Use pairs $`(a,t)`$ of naturals in unary. Call a pair valid if the machine has not halted strictly before step $`t`$ on input $`a`$. Place valid pairs in block $`a`$ in decreasing order of $`t`$. Put every other pair in block $`a+t`$, after all valid pairs of that block, ordered lexicographically among the invalid ones. Order blocks by increasing index. Comparison uses only bounded simulation. If the machine is total every block is finite and nonempty. The sole proposed transition $`(a,t)\mapsto(a,t+1)`$ is permitted only on strict descent. From $`(a,0)`$ it takes exactly $`T(a)`$ steps, with name length increasing by one per step. If the machine fails to halt on some $`a`$, that block contains an infinite descending sequence. Thus recognizing well-foundedness in this particular family is $`\Pi^0_2`$-complete by totality. This last variant changes the comparison language, leaving the linear classification intact.
