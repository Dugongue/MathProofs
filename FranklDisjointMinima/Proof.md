# Frankl's conjecture with disjoint minimal members

Consider a finite union-closed family of finite sets with nonempty union. Call its inclusion-minimal **nonempty** members atoms. A point is abundant if it belongs to at least half the members.

## Theorem

Suppose there are exactly $t$ atoms, pairwise disjoint, each of size at most $k$. The table classifies these versions of Frankl's conjecture.

| Number of atoms | Abundance proved here | Equivalent to the general conjecture |
|---|---|---|
| 1 or 2 | all sizes | |
| 3 | $k\le 6$ | $k\ge 7$ |
| 4 | $k\le 3$ | $k\ge 4$ |
| at least 5 | $k\le 2$ | $k\ge 3$ |

In the positive column some point **in an atom** is abundant. In the last column this stronger conclusion is false, and equivalence holds even if every atom must have size exactly $k$. The general conjecture remains open. For three atoms the positive conclusion also holds without disjointness.

The distinction from merely requiring the presence of specified sets is that every nonempty member must contain one of them. We give informal proofs throughout.

## Counting along one block

For one or two atoms, pick one point per atom. These points hit all nonempty members. With two distinct points the top member counts twice, offsetting a possible empty member. The same argument applies to three atoms if two intersect, using a common point and a point of the third. A singleton atom gives abundance by adjoining it to each row missing it. For a two-point atom, group members by their part outside it. Each nonempty group contains the full pair, offsetting the empty trace, while singleton traces are neutral.

For the remaining positive cases it suffices to consider equal block sizes $k=6$ for three atoms and $k=3$ for four. Enlarge a smaller atom by duplicating one of its points, with the same incidence in every member. This preserves the order, unions and all old frequencies. Any abundant duplicate gives an abundant original.

Discard the empty member if present. We will prove that some point of the union $P$ of the atoms occurs in a **strict** majority of the remaining rows. Integrality then gives the claim.

Call the atoms blocks. Write $N_j$ for the number of rows with exactly $j$ full blocks. Every row has at least one full block. Fix a block and all coordinates except that block, including any outside $P$. In any nonempty group so obtained there is one full trace by adjoining the atom. If no other block is full, this is the only row. Otherwise let $n$ count the proper traces and $w$ sum their sizes. The proper traces together with the full trace are union-closed. The contribution of the group to the sum of $k-2|B|$ over its block traces $B$ is

$$
D=kn-2w-k.
$$

We use two estimates.

* For $k=6$, $D\le 3n-3/2$. Equivalently we need $2w\ge 3n-9/2$. If there are $s$ singleton traces, their unions force at least $2^s-1$ proper traces when $s<6$ and 63 when $s=6$. Also $w\ge 2n-2-s$. For $n\ge4$ we have $2s\le n$ since $s\le2$ or $2^s-1\ge2s$. This suffices. For $n=0,1,2,3$ use respectively $w\ge0,0,1,3$. In the last case two singletons force their pair.
* For $k=3$, $D\le\min(1,n-1)$. The empty trace contributes 3, each singleton 1, and each pair $-1$ before subtracting 3 for the full trace. The singleton traces force all their pairs, and $s-\binom{s}{2}\le1$. For $n=0,1$ use $D=-3$ and $D\le0$ respectively.

For $1\le j<t$, let $D_j$ be the sum of $D$ over all choices of block and group with exactly $j$ other full blocks. There are $(j+1)N_{j+1}$ groups, counted by their full rows, and their $n$ sum to $(t-j)N_j$, counted by their proper rows. Thus the total deficit over rows and blocks is

$$
\sum_A (tk-2|A\cap P|)=-kN_1+\sum_{j=1}^{t-1}D_j.
$$

For three blocks of size six,
$$
D_1\le 6N_1-3N_2,\qquad D_2\le 3N_2-\tfrac92 N_3.
$$

For four triples we can use $D\le a n+1-2a$ for any $0\le a\le1$ by interpolation. Take $a=1,2/3,1/2$ in succession to obtain
$$
D_1\le 3N_1-2N_2,\qquad D_2\le 4N_2/3-N_3,\qquad D_3\le N_3/2.
$$

Both totals are strictly negative because a union of three atoms has exactly three full blocks. Averaging over $P$ proves the strict majority.

## Lifting to prescribed atoms

Fix $t$ disjoint blocks of size $k$ with union $P$. Let $\mathcal A$ consist of all unions of whole blocks, including the empty union. Let $\mathcal T$ be all subsets of $P$ containing at least one full block.

Choose $r<k$ positive and mark $r$ points in each block. Form a family $\mathcal B$ of traces by allowing, independently in each block, either the full block or any subset of the marked points, and requiring at least one full block. This is union-closed and stable under adjoining any member of $\mathcal A$. List all choices of the markings as $\mathcal B_1,\ldots,\mathcal B_J$.

For a uniform marking followed by a uniform trace in its family, put $b=2^r$. The probability a fixed block is full and the probability a fixed point occurs are respectively

$$
p=\frac{(b+1)^{t-1}}{(b+1)^t-b^t},\qquad
v=p+(1-p)\frac r{2k}.
$$

Indeed, conditional on a block being proper its trace is uniform among the marked subsets. The expression for $p$ decreases with $t$ by dividing through by $(b+1)^t$. Thus $v$ decreases with either $t$ or $k$ at fixed $r$. The following choices give strict slack throughout the last column.

| $t$ | $k$ | $r$ | $v$ |
|---|---|---|---|
| 3 | 7 | 2 | $211/427$ |
| 4 | 4 | 1 | $127/260$ |
| 5 | 3 | 1 | $308/633$ |

Here is an elementary version of the multiple-fibre construction for local configurations. Its purpose is to realize this average while controlling all outside points. The use of union-closed fibres stable under adjoining prescribed members goes back to B. Poonen, *Union-closed families*, J. Combin. Theory Ser. A 59 (1992), 253–268.

Take any finite union-closed family $G$ with empty member and at least two members. Write $\gamma$ for its maximum point frequency as a proportion. Fix $h$ and let $M=|G|^h$. A packet is a tuple of $h$ members on disjoint copies of the ground of $G$, identified with their union. A packet has $M$ possibilities. Give each marking its own group of $l$ packets, using fresh disjoint grounds throughout. A tuple $X$ of all $Jl$ packets activates marking $i$ if every packet in its group is nonempty.

Include $\mathcal A$ on its own. For each tuple $X$ with active markings, include $X\cup B$ for every $B$ in the following family.

* With just $i$ active use $\mathcal B_i$.
* With at least two active use $\mathcal T$.

All other tuples contribute nothing. Activation persists under union. If the resulting tuple has multiple active markings, its trace contains a full block. With a single active marking use closure of its trace family and stability under $\mathcal A$. Thus the construction is union-closed. Its atoms are precisely the blocks, since they occur and every other nonempty row contains one.

For uniform tuples the activations are independent with probability $\delta=(1-1/M)^l$. There are $M^{Jl}$ tuples. As $l$ tends to infinity at fixed $h$, the fraction with multiple activations is $O(\delta^2)$ and the fraction activating only $i$ is $\delta(1-\delta)^{J-1}$. Each such tuple supplies the same number of rows for every $i$. Moreover $M^{Jl}\delta\to\infty$ for $M>2$. Hence the fixed family $\mathcal A$ and the multiple activations have vanishing share of rows, and each point of $P$ has limiting frequency $v<1/2$. This already disproves guaranteed abundance within the atoms in the last column.

For any outside point, condition on which packets are empty. This determines the number of allowed traces, so nonempty packets remain uniform on their $M-1$ possibilities. The frequency of the point is therefore at most $\gamma/(1-1/M)$, including the rows of $\mathcal A$ which omit it.

If Frankl's conjecture fails, take a counterexample for $G$, adjoining the empty set if necessary. Choose $h$ large enough that $\gamma/(1-1/M)<1/2$, then choose $l$ large enough for all block points to have frequency below half. This gives a counterexample with exactly the required atoms. The reverse implication follows by restriction. In fact every added row contains at least $l$ outside points, so the same reduction allows an arbitrarily large size gap above the unions of whole blocks.
