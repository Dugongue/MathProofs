# Intermediate scales of function reuse

Use the finite image language and notation of [Images](Images.md). A use is one positive top-level direct-image equation. Auxiliary Boolean set equations do not count as uses. Logarithms are binary.

**Theorem.** For a fixed integer $`s\ge1`$, allow at most $`\lceil\log(N+2)\rceil^s`$ uses per function at input length $`N`$. The resulting satisfiability problem is complete under polynomial many-one reductions for

```math
\mathcal D_s=\bigcup_{c\ge1}\mathrm{NTIME}\left(2^{2^{c\lceil\log(n+2)\rceil^s}}\right).
```

Hardness holds with one function and just one specified singleton, with all other constraints Boolean inclusions and image equations. The first level is NEXPTIME. These classes are strictly increasing. For every fixed positive rational $`\epsilon`$, allowing $`N^\epsilon`$ uses already gives the full nondeterministic double exponential class.

**Proof.** The upper bound in Images gives a prequadratic description of length polynomial in $`N+2^r`$, where $`r`$ bounds uses per symbol. Guessing its solution takes time $`2^{(N+2^r)^{O(1)}}`$. This yields membership at every stated scale.

For a fixed source machine take $`p=c\lceil\log(n+2)\rceil^s`$ large enough to cover its time by $`2^{2^p}`$. Padding to length of order $`2^p`$ and applying the polynomial PQ reduction gives a description generated in deterministic time $`2^{O(p)}`$. Normalizing the arithmetic and answering any one slot or row query still cost $`2^{O(p)}`$. All addresses in Images, including time and tape fields, have $`O(p)`$ bits.

We detail the number of images, since polynomial total size alone would give a weaker conclusion.

* There is a fixed list of row kinds and slots. Each needs a fixed number of deterministic predicate computations independent of $`n`$. The machines and their alphabets are fixed. Each grid uses a constant number of shifts of its carrier and letter sets. A section with specified address transformation costs one image for its full domain and at most two per address bit. Its uses on the fixed list of letter sets cost only constantly many more. The initial tape, including the word of length $`n`$, is defined by Boolean set circuits alone.
* Each carrier needs one successor section. There are constantly many carriers, mark projections, masked operands, copies and comparisons. The array representing all variables and the array representing all their occurrences each use a constant number of sets besides their bit fields and Boolean gates. Each product or comparison needs at most a constant times the number of bits plus one images, by the two slice tests of Images. Sums and equalities have bounded arity. No new sections are needed for the internal gates of an address circuit.
* Each whole section, including all its tests, uses just one singleton tag. Thus even the chain producing the section tags has bounded length for the fixed reduction.

The resulting one function has $`O(p)`$ uses and the total length is polynomial in $`n+p`$. Adding fresh Boolean variables constrained to be empty pads to length at least $`(n+2)^D`$ for any fixed $`D`$. Choosing $`D`$ large enough absorbs the constant in the use bound. The $`N^\epsilon`$ version takes $`p`$ polynomial in $`n`$ instead.

For strictness put $`l=\lceil\log(n+2)\rceil`$. Time $`2^{2^{l^s\lceil\log(l+2)\rceil}}`$ dominates all the bounds at level $`s`$, and is asymptotically smaller even on input length $`n+1`$ than $`2^{2^{l^{s+1}}}`$. The nondeterministic time hierarchy theorem applies to these constructible bounds. $`\square`$

## Removing the singleton

**Proposition.** With Boolean set constraints and no cardinality conditions or named elements at all, unrestricted reuse of one total binary function has NEXPTIME-complete finite satisfiability. The lower bound uses just inclusions on images and Boolean gates. This gives a finite-model version of the constant-free distinction in [Givan et al.](https://doi.org/10.1006/inco.2001.2973).

**Proof.** For the upper bound take all membership types on the named sets, introducing names for Boolean subterms as needed. Guess which are occupied, with at least one present. Check the Boolean conditions, including witnesses to any required failures of inclusion. For each occupied pair block there must be an allowed occupied output type. For each occupied output type and each demanded index there must be an occupied allowed input block covering that index, in the notation of Images.

These conditions suffice. Give every occupied type the same multiplicity $`M=\max(1,rq)`$, where $`q`$ is the number of occupied types and $`r`$ the number of images. The total number of individual coverage requests is at most $`rqM\le M^2`$, so even if all requests select one block there are enough pairs. Allocate and complete the map as in Images. The support checks take nondeterministic exponential time.

For hardness use the exponential square tableau of [Tables](Tables.md). Give every element an address in the flattened square and a label consisting of the letters at that cell and its two horizontal neighbors, using cyclic horizontal indexing and blank boundary columns. Enforce all unary restrictions by Boolean set circuits. They include the initial row, boundary columns, legal head choices and acceptance of any head in the last row. For each horizontal successor pair require overlapping triples to agree, and for each vertical successor pair from a nonfinal row check the upper triple against the lower center by the local transition rule. Require equal addresses to have equal labels.

To test these pair conditions give every element two extra records, each containing an address and label. Require the records of $`f(x,y)`$ to copy the primary address and label of $`x`$ and $`y`$ respectively. Also require the primary address of $`f(x,y)`$ to be the cyclic successor of the flattened address of $`x`$. Each output bit prescription uses images of the two slices of the relevant argument against $`U`$, with inclusion in the required output bit set. For successor bits form the Boolean carry circuit on the first argument before slicing. Impose the pair conditions on the two extra records by Boolean gates. Totality and nonemptiness force every primary address to occur. Every pair of primary records is tested. Thus they describe an accepting tableau.

Conversely take all triples of valid primary records from a fixed accepting tableau, one primary and two extra. Send $`(x,y)`$ to the triple with the prescribed successor primary and the two copied records. The universe is finite and every test holds. The construction is polynomial in the input and address length. $`\square`$
