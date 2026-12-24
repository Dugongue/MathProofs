# Reusing a binary function on finite sets

Work over a finite nonempty universe $`U`$. Allow quantifier-free Boolean algebra of sets with Presburger arithmetic on cardinalities, and positive top-level equations

```math
A_i=f[B_i\times C_i].
```

Each $`f`$ denotes a total function $`U^2\to U`$. Multiple equations can use the same symbol. Inputs and outputs may be named sets, since Boolean definitions can be flattened. An inclusion in either direction involving an image abbreviates an equation to a fresh set and an ordinary Boolean inclusion.

**Theorem.** Write $`N`$ for input length.

1. With at most $`O(\log(N+2))`$ uses of each function the problem is NEXPTIME-complete.
2. With unrestricted reuse it is complete for nondeterministic double exponential time, $`\bigcup_p\mathrm{NTIME}(2^{2^{p(N)}})`$ over polynomials $`p`$. Hardness holds with one binary function, Boolean inclusions and just one cardinality constraint $`|C|=1`$.
3. A triply exponential finite model bound suffices, and some polynomial-size families require triply exponentially many elements.

The single-use case is [Cantone, Theorem 22](https://arxiv.org/html/2612.34346v2). The upper bound uses the type and capacity method of [Givan, McAllester, Witty and Kozen](https://doi.org/10.1006/inco.2001.2973). The finite-universe convention matters when comparing statements. [Mielniczuk and Pacholski](https://doi.org/10.1007/BFb0055809) announce an NEXPTIME bound for nonrecursive Tarskian satisfiability. We make no use of that bound or claim about its proof. The theorem here concerns finite structures with the precise cardinality and image syntax above. By the nondeterministic time hierarchy that upper bound cannot apply to this whole finite problem.

## Pair capacities and the upper bounds

Fix one function used $`r`$ times. Partition elements into local types by their membership bits in its $`3r`$ named sets. Write $`n_s`$ for the population of type $`s`$. For a pair of types $`(s,t)`$ let $`J_{st}`$ be the indices of input rectangles containing this whole block. For an output type $`u`$ let $`I_u`$ be its set of output memberships.

For each output element of type $`u`$, select a set $`H`$ of at most $`r`$ pair blocks with

```math
J_{st}\subseteq I_u\quad ((s,t)\in H),\qquad
\bigcup_{(s,t)\in H}J_{st}=I_u .
```

Let $`m_{u,H}`$ count elements making that selection. The exact conditions are

```math
\sum_H m_{u,H}=n_u,\qquad
\sum_{u,H\mid (s,t)\in H}m_{u,H}\le n_s n_t ,
```

and every nonempty pair block must have some populated output type $`u`$ with $`J_{st}\subseteq I_u`$. Necessity follows by selecting one preimage per demanded index and dropping repeated blocks. For sufficiency assign a distinct pair in each selected block to each requesting element. Map unused pairs to any allowed element. This covers every demand and creates no unwanted membership. The argument includes empty demands and blocks.

There are $`2^{O(r)}`$ local types and blocks. One can avoid listing all selections. In the vector of type totals and block loads each selection contributes a zero-one column. In dimension $`d`$ a minimum-support representation by such columns uses $`O(d\log(2d))`$ distinct columns. Indeed if there are $`q`$ columns in the support with $`2^q>(q+1)^d`$, two different subsets have equal sums. Cancel their intersection and transfer equal multiplicity from one side to the other until a column vanishes. This contradicts minimality. The same argument compresses global membership patterns of all set variables, retaining cardinalities of all needed Boolean terms, including the local types for each function and the whole universe.

Guess those supports and the populated types. All consistency checks on patterns and selections are Boolean. Remaining size constraints reduce to PQ by guessing the truth values of arithmetic atoms, splitting signed integers into differences of naturals and using Euclidean division for constant divisibility. Empty blocks are detected by their factor supports. Different functions use independent allocations on the same elements. Thus the resulting PQ length is polynomial in $`N`$ and $`2^{\max r}`$. [Growth, Theorem 1](Growth.md) gives both upper time bounds and, by including the total size, the model bound. Single-use hardness gives the first lower bound.

## Addressed populations

We give the details that allow one shared function to express exponentially many arithmetic constraints. An address is a list of membership bits on a set. Boolean circuits on these bits are expressed gate by gate by set equations relative to the set. A population $`X_i`$ is the fibre with address $`i`$. The notation $`x_i`$ denotes its size.

Use the singleton $`C`$ to generate polynomially many distinct singleton tags by $`T_0=C`$, $`T_{j+1}=f[T_j\times C]`$ and pairwise disjointness. Reserve the second argument $`C`$ for this purpose alone. Below each unary map means the section with its own fresh singleton as second argument. A requirement that its values on $`X`$ lie in $`Y`$ with prescribed address bits uses image inclusion in $`Y`$ and one image inclusion per bit value on the corresponding Boolean slice of $`X`$.

For each required address length make a set $`D`$ with exactly one element per address. Set its all-zero slice equal to a reserved singleton tag. Require a unary section to have image exactly $`D`$ on $`D`$, with output address the cyclic successor of the input. The successor circuit uses linear size by carry propagation. Each successive fibre is the image of the preceding one, so all are singletons. These conditions have the evident cyclic realization.

For $`z_i\le x_i`$, require $`Z`$ to be contained in the image of $`X`$ under a fresh section. Whenever the output lands in $`Z`$ its bits must agree with the source. For instance the image of the bit-$`b`$ slice at position $`j`$ must lie in $`(U\setminus Z)\cup Z_{j,b}`$. Each $`Z_i`$ therefore needs that many distinct preimages in $`X_i`$. Conversely map the needed elements onto the targets and send leftovers to an extra element outside $`Z`$. The same device allows any prescribed relabeling of source addresses. For a bijective relabeling impose the reverse comparison with the inverse to get equality of populations. Sums are disjoint unions of fresh copies, whose sizes are forced by these comparisons. Zero is the empty set and one is the corresponding address carrier $`D`$.

For $`z_i\le x_i y_i`$ use fresh disjoint copies $`X,Y`$ of the two arrays. Require $`Z\subseteq f[X\times Y]`$. On every bit slice impose

```math
f[X_{j,b}\times Y]\subseteq(U\setminus Z)\cup Z_{j,b},\qquad
f[X\times Y_{j,b}]\subseteq(U\setminus Z)\cup Z_{j,b}.
```

Every preimage of an element in $`Z_i`$ within this rectangle belongs to $`X_i\times Y_i`$. Conversely allocate distinct matching pairs and send all others outside $`Z`$. Require the second operand of every product to be disjoint from the tags and the second operands of all other products. This is possible by the copy comparisons. All sections and product rectangles now have disjoint domains except for the intentional tests of the same map. They extend to one total function by assigning arbitrary remaining values. Auxiliary image sets can always be taken to be the actual images.

## Reading exponentially large instance descriptions

The following uniformity argument avoids assuming that an exponentially long polynomial-time reduction has small circuits for its individual output bits.

Given an input word $`w`$, any predicate on polynomial-length addresses decidable deterministically in time $`2^{\mathrm{poly}(|w|)}`$ can mark the corresponding subset of an address carrier by polynomially many constraints. Enlarge the carrier address to $`(i,t,h)`$, with $`i`$ the predicate input and $`t,h`$ time and tape position of polynomial bit length. Select bounds with room to return the output to a fixed cell and idle. Unary sections implement cyclic unit shifts in each field by requiring the prescribed bit transformation and image in the carrier. Since each address has a unique element, images of subsets implement exact shifts.

On this carrier use one set per tape letter or letter bearing a head and state, forming a partition. Initialize the row $`t=0`$ by a Boolean circuit on $`i,h`$ and the fixed word. For later rows check each letter against the three letters above it using shifted sets and the fixed finite transition table. Reserve blank end columns and place the start far enough from either end to avoid wraparound. A deterministic machine can leave its answer at the start cell and enter an absorbing state. By induction each row is uniquely determined. Project the accepting final slice to the original carrier by a section with output in that carrier and matching $`i`$ bits, taking its exact image. This produces precisely the desired mark. To restrict a population to marked addresses, map it into the unique-address carrier with matching bits. Require the selected part to land in the mark and its relative complement in the complementary slice. This forces the whole fibre to make the same choice.

Now consider an exponentially long PQ system written by a deterministic exponential-time machine on $`w`$. Normalize to addition, equality, zero, one and upper product rows by binary doubling and linear slack variables. Give variables and rows equal polynomial bit widths, padding with unused variables and vacuous rows. Row kinds and the incidence predicate “variable $`i`$ is in slot $`a`$ of row $`j`$” are decidable in deterministic exponential time by generating the whole description.

Take variable populations $`x_i`$. Make a second array on $`(i,j)`$ pinned at $`j=0`$ to $`x_i`$ by comparisons in both directions, dropping or inserting the zero field. Enforce equality under cyclic successor of $`j`$. All copies now have size $`x_i`$. For each slot select the incidence-marked fibres and read them with address $`j`$ alone. Since exactly one variable occurs in a used slot, these counts are exactly the desired operands. Restrict by row kind and apply the preceding pointwise constructions, using one only on the selected addresses. Conversely any arithmetic solution supplies these populations and hence a finite realization. All descriptions have polynomial size.

For a language in nondeterministic double exponential time, pad $`w`$ to exponential length with an unambiguous delimiter and padding of prescribed length $`2^{p(|w|)}`$ large enough to put the padded language in NEXPTIME. Testing padding and recovering the original word cost only polynomial time in padded length. By Cantone's Theorem 2 a deterministic polynomial-time reduction on this padded input writes an equivalent PQ instance. As a function of $`w`$ its generation takes deterministic exponential time. The construction just proved yields the required polynomial reduction to finite image constraints. This proves the second lower bound.

## Necessary universe size

Apply the same description method to the forcing system in [Growth](Growth.md) with $`A=1`$ and $`d=2^m`$. Its explicit description, including linear normalization, can be written in time $`2^{O(m)}`$. It has a solution and the designated population is at least

```math
2^{2^{2^m-1}} .
```

Thus a description polynomial in $`m`$ requires at least this many elements in every finite realization. In particular no doubly exponential bound in a polynomial of the description length suffices. $`\square`$
