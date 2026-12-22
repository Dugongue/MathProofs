# A locality threshold for automatic constraints

How far apart must variables of one constraint be to realize an arbitrary effectively closed space? In synchronous binary notation the boundary in order of growth lies exactly at linear separation. The linear coefficient can be arbitrarily small.

Use a finite alphabet of colors on a tail of the natural numbers. A finite list of constraint types specifies a fixed allowed table of colors at tuples of positions, with a binary automatic relation selecting the tuples for each type. Automatic means regular on parallel binary digits with zero padding, equivalently read most significant digits first with leading zeros. We allow finite pins. Span is largest minus smallest entry. A solution is automatic when each color class is.

## 1. A decidable geometric alternative

**Theorem 1.** Uniformly sublinear span in the maximum position is equivalent to bounded span and decidable. Otherwise one can compute a positive rational fraction attained or exceeded by the relative span infinitely often.

**Proof.** Form the automatic relation of pairs $(m,d)$ of maximum and span by order, addition and projection. Boundedness is finiteness of the regular language of canonical representations of $d$. Otherwise take accepted pairs with arbitrarily many significant bits of $d$, padding to exactly the width of $m$. A finite automaton also checks canonical pair width. Shorten the initial stretch before the first one of $d$ by removing repeated states. With $s$ states at most $s$ padding digits now remain and all significant digits of $d$ survive. Thus $d/m\ge 2^{-s-1}$ along an unbounded sequence. The converse is immediate. $\square$

## 2. Selection and cardinality on the bounded side

**Theorem 2.** For bounded spans, even after imposing any given omega-regular condition on the coloring, nonemptiness is decidable and an automatic solution can be constructed whenever possible. In fact, for any automatic infinite word and any finite Büchi automaton, acceptance admits an automatic choice of run, including its transition labels.

**Proof.** Find a span bound by enumeration with regular inclusion tests. At each position record the finite list of constraints ending there as offsets. This is an automatic word by closure under fixed translations and Boolean operations. A finite automaton guesses colors while retaining a bounded window and checking the listed constraints. Take a product with the extra condition. Missing initial positions can use prescribed dummy letters. It suffices to prove the general run assertion.

Generate the word with a deterministic automaton with output, reading from the high end. Read position zero separately. The remaining blocks $[2^h,2^{h+1})$ correspond to prefix 1 followed by all $h$-digit strings in order. For each generator state $q$ and height $h$ compute a summary of its block of descendants. This records all triples of start state, end state and a bit saying whether an accepting state was entered during a path through this block. Concatenation composes endpoints and takes OR. Thus the vector over $q$ evolves by a fixed finite map, using the two successor states in order. Its orbit is effectively ultimately periodic.

Consequently on block boundaries the possible marked transitions are ultimately periodic. After a finite prefix use the product of state with period phase. An accepting path exists exactly when a reachable cycle with a marked edge exists, allowing a closed walk. Choose an ultimately periodic path if possible. Within each block choose the first compatible split of the triple into child triples in a fixed ordering, continuing down to a first realizing transition at each leaf.

This choice is automatic. On reading a binary address starting with 1, a finite automaton can guess at each digit the class of the remaining length (exact below a threshold, residue above), taking a common threshold and period for both tables. Check that successive classes respect adding one backwards and terminate at exact zero. This determines all classes uniquely. The initial class gives the boundary triple and the successive digits and classes determine the child summaries, split and branch taken. Hence the inverse image of each transition is regular. $\square$

**Theorem 3.** In Theorem 2 one can compute the exact finite number of solutions or distinguish countable infinity from continuum. In the countable case every solution is automatic and one can compute a finite list of automatic solutions representing all solutions up to eventual equality. In the continuum case one can construct a computable embedded Cantor space with automatic branching intervals.

**Proof.** Use a deterministic parity automaton for the joint condition on descriptors and colors, keeping the chosen color as an edge label. Thus different runs correspond exactly to different solutions. Take minimum infinitely recurring priority even.

Test for a run eventually staying at priorities at least an even $p$, visiting $p$ infinitely often, admitting infinitely many disjoint finite excursions along alternative colors with the same endpoints, also respecting the lower bound $p$, and with visits to $p$ between excursions. This is an omega-regular test. Keep the alternative state and a disagreement bit within a marked interval, checking rejoining, then require a visit before starting again. By Theorem 2 all the data may be chosen automatic. Independent choices give a homeomorphic copy of Cantor space, decoded by testing disagreement on each interval.

If this fails, any two accepting runs meeting infinitely often are eventually identical. Indeed if they differ infinitely often, take as reference the one with smaller limiting minimum $p$. After both avoid smaller priorities, choose successive common states enclosing disagreements, waiting for a reference visit to $p$ between intervals. This would pass the test. Thus pairwise eventually inequivalent runs eventually occupy pairwise different states in any finite sample. Their number of classes is bounded by the number of states. Repeatedly apply Theorem 2 asking for a run differing infinitely often from each previously selected automatic run, adding their letters to the descriptor. This terminates with the required list. Finite changes preserve automaticity.

Finally test whether for every cutoff some solution differs beyond it from its own eventual representative. This is monadic second-order over the descriptor word enriched by the finite list, hence decidable by Büchi's theorem and Theorem 2. It holds exactly for infinite solution sets since a bounded cutoff permits only finitely many prefixes. Otherwise find such a bound by search and check each finite prefix against each tail. Distinct representatives stay distinct after every cutoff. $\square$

## 3. Universality at every positive relative tolerance

**Theorem 4.** Given any rational $\epsilon>0$, a binary automatic system of nonmonochromatic pairs and triples on integers starting at 3 of incidence at most three, every vertex in a pair and vertex 4 normalized zero, can be recoded on an integer tail with

$$
\max B\le (1+\epsilon)\min B
$$

for every constraint $B$. The same incidence conditions hold. The recoding gives a computable homeomorphism preserving computability, automaticity and the property that ones occur unboundedly on even positions. Finite pins transport effectively.

**Proof.** Write $\ell(x)$ for binary length. Inside any one tuple the binary lengths differ by a bounded amount $D$. Otherwise project to two participants with a large difference. In canonical padded form pump the leading stretch where the shorter is still zero, preserving the initial significant bit of the longer. This gives infinitely many neighbors of the same shorter vertex. A state bound gives an effective $D$. Number the at most three occurrences of each vertex by ordering their sorted tuples lexicographically, an automatic operation by first-order closure.

Take $K$ a power of two with $K\ge2$ and $2/K<\epsilon/2$. For level $l\ge1$ use consecutive bins

$$
[b2^{l+T},(b+1)2^{l+T}),\qquad K\le b<2K.
$$

The next level follows immediately. Within a bin use addresses $j=b2^{l+T}+x2^T+a$ with $x$ the source vertex of length at most $l$, and $a$ a fixed-width tag. Put the original vertex $x$ in the first bin at level $\ell(x)$ with tag zero.

For each occurrence route a path of disequalities from this original vertex to a fresh copy in the first bin of level $\max_{y\in B}\ell(y)$. Use each successive bin up to the target, duplicating bins to obtain positive even path length at least two, also when no level change is needed. All new vertices carry the same payload $x$ and a tag recording occurrence number and positive step index. There are at most $DK+2$ steps, so choose $T$ to fit all tags. Impose the original constraint on the last copies only. All these rules are automatic since the level offset is bounded, so encoding adds a finite prefix, a bounded amount of padding and a finite suffix. Pair edges transmit color uniquely to the copies. Every vertex so far belongs to a pair and uses at most three incidences.

To use a full integer tail replace each address $j\ge0$ by the eight positions $8(M+j)+i$, $3\le i\le10$. An occupied address uses offset 6 for an original even vertex and 3 otherwise. Fill as follows using only disequalities.

* In each block join 4 to 5 and 5 to the next block's 4. Include the path 4,7,8,9,10.
* Join unused 6 to 7 and unused 3 to 8.
* Normalize the first offset 4 to zero. Join the first intermediate vertex on the first route from original vertex 4 to offset 10 of its own block.

Offsets 4,8,10 are zero and 5,7,9 are one. The last join therefore forces original vertex 4 to zero, using the free third incidence of the intermediate vertex. All other incidence bounds are immediate. The map and inverse are computable by address decoding and the filling rules. Automaticity transfers both ways by projection and the parity of the step tag. Among even positions only original even vertices can have color one.

Two addresses in the same or successive bins have larger-to-smaller ratio at most $1+2/K$, including across a level boundary where the ratio is at most $(2K+2)/(2K-1)$. Passing to positions adds at most $7/(8M)$ to the relative gap for such pairs. Local filling edges have absolute span at most eight. Choose $M$ sufficiently large. $\square$

**Corollary.** For every such tolerance all effectively closed binary classes occur up to computable homeomorphism. In one fixed system, finite-pin extension, computable extension and extension with both colors recurring on even positions are respectively $\Pi^0_1$-, $\Sigma^0_3$- and $\Sigma^1_1$-complete.

Apply [the cycle realization and fixed system theorems](../QuadraticFibresAndSecantSections/Logic.md) before Theorem 4. Color zero recurs automatically. The upper bounds also apply to arbitrary pins in the new presentation by compactness, quantifying over total programs and quantifying over sequences, respectively.

For the wider decidability context see [Automata on S-adic words](https://arxiv.org/abs/2506.17460). For a different coloring problem see [Finiteness and Exact Chromatic Profiles of Automatic Graphs](https://hexagonmath.org/2612.03970v1).
