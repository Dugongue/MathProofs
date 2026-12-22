# Hereditary classification of Boolean games by information sets

A Boolean circuit tests a tuple of universal bits indexed by $U$ and response bits indexed by $I$. Response $i$ must be a single Boolean function of the bits in its view $D_i\subseteq U$. Are there response functions passing the test on every universal assignment? The circuit and the incidence matrix are explicit. This is dependency quantified Boolean formula truth with circuit matrix.

Fix any nonempty class of incidence matrices closed under permuting and deleting rows and columns and duplicating rows. Deleting a universal bit removes it from all views. Duplicating a response gives another independently chosen function of the same view. No duplication of universal bits is assumed. Work on the promise that the input matrix belongs to the class. All reductions below are polynomial-time many-one reductions on this promise. We need no algorithm recognizing the class.

**Classification.** Exactly one of the following structural cases holds.

1. The maximum number of bits that must be removed per view to make the views nested is unbounded, optimizing the worst row over all simultaneous choices. Game truth is NEXPTIME-complete.
2. That number is bounded, but the nested chains constructed below have unboundedly many distinct levels. Game truth is PSPACE-complete.
3. Both parameters are bounded. Game truth is equivalent to a finite tagged union of quantified circuit problems with fixed alternating block patterns. The patterns are exactly those realizable at every block size in the class. In particular, if the longest patterns have length $k>0$, one gets $\Sigma_k^P$-completeness for an existential start alone, $\Pi_k^P$-completeness for a universal start alone, and the tagged join of both complete problems when both starts occur. Length zero gives polynomial time.

The alternatives refer to matrix structure and make no assumption of complexity class separation. The theorem for a fixed class need not compute its case from a presentation of the class.

For background see [Wimmer et al., From DQBF to QBF by Dependency Elimination](https://abs.informatik.uni-freiburg.de/papers/2017/WKB%2B_2017.pdf) for local dependency elimination and optimization of the number of copies, and [Scholl et al., A PSPACE Subclass of Dependency Quantified Boolean Formulas and Its Effective Solving](https://ira.informatik.uni-freiburg.de/~wimmer/pubs/scholl-et-al-aaai-2019.pdf) for a different restriction. We use the standard completeness of quantified Boolean circuits for PSPACE and their fixed alternating prefixes for the polynomial hierarchy. The main argument here turns a worst-row optimization into unavoidable submatrices, then uses the closure hypotheses to obtain hardness for the entire class.

## Optimal deletion and hidden views

Write $w$ for the minimum of $\max_i |D_i\setminus K_i|$ over nested subviews $K_i\subseteq D_i$. Use zero for no rows. For a nonempty set $S$ of rows put $J_S=\bigcap_{i\in S}D_i$. Then
$$
 w=\max_{S\ne\varnothing}\min_{i\in S}|D_i\setminus J_S|.
$$
Indeed the smallest retained view in $S$ lies in $J_S$, proving the lower bound. For the upper bound begin with all rows, choose a row minimizing the displayed cost in the current set, give it the current intersection, and remove it. The successive intersections grow weakly, proving the equality and giving a polynomial-time algorithm. Break ties by input order. The second parameter in the classification counts the distinct retained views.

For each row introduce $2^{|D_i\setminus K_i|}$ response bits with view $K_i$, one per assignment of the discarded bits. In the test use a multiplexer indexed by those discarded bits. Restriction and reassembly of truth tables are inverse, so this preserves even the number of successful tuples of functions. The nested matrix is an ordinary quantified circuit by introducing universal bits as soon as their first retained view is reached, placing each response at its view, and appending the remaining universal bits. This proves the PSPACE upper bound even when $w$ is logarithmic in input size.

A second operation goes in the opposite direction. A response with view $J_S$ is implementable by one response per row of $S$, testing that they all agree, and using one representative. A common output is unchanged on flipping any bit outside the intersection, since at least one of its representatives cannot see that bit. Conversely any function of the intersection gives such representatives. Duplication allows independent uses.

Let $f$ be the largest $\min(|A\setminus B|,|B\setminus A|)$ for two nonempty-family intersections of views, with default zero. Then
$$
 f\le w\le f(2f+1).
$$
For the first inequality the smallest retained view in each family is contained in its intersection and misses at most $w$ bits of it. Compare these two nested retained views. For the second take a maximizing $S$ in the width formula and a smallest original view $D$ by cardinality in $S$. Every $D\setminus D_i$ for $i\in S$ has size at most $f$ by comparison of the two original views. Choose an inclusion-minimal subcover of $D\setminus J_S$ by these differences. Each of its $t$ members has a private bit in $D$ missed by its row and seen by all other chosen rows. Dividing the chosen rows as evenly as possible into two groups and intersecting within groups gives $f\ge\lfloor t/2\rfloor$ for $t\ge2$. Thus $w\le |D\setminus J_S|\le tf\le (2f+1)f$.

## Two unavoidable families at unbounded width

If balanced differences of pairs of original rows are unbounded, deleting columns gives two disjoint views of size $n$ for every $n$. Otherwise these pair differences are bounded by some $b$ in the minimum-of-two-directions sense. The subcover proof now gives $w\le tb$, so arbitrarily large subcovers occur. Restrict to their chosen rows and private bits. This gives every square matrix having zero diagonal and ones elsewhere. In a matrix of size $2n$, intersect the first $n$ rows and separately the other $n$ rows. These implement the same two disjoint views of size $n$. Consequently in either case the reduction can write a canonical matrix directly, without finding the original large witness.

For clarity, two disjoint addresses suffice for NEXPTIME-hardness. Use the space-time tableau of a fixed nondeterministic single-tape machine with exponential time bound. Make accepting runs return the head to the left end and freeze in an accepting state, and freeze rejecting runs separately. Take a square of side $2^p$ with polynomial $p$ large enough for all runs and the return trip. Each cell label includes its tape symbol, any head state and, at a head, a legal choice of next transition. Store at each address a window of three horizontally consecutive labels centered there, with fixed exterior markers. Use the two groups of response bits to supply windows for two independently addressed cells, each address consisting of $p$ time and $p$ position bits.

Require equality at equal addresses, horizontal overlap at neighboring addresses, correct exterior markers, legal labels, the prescribed initial row, and an accepting head at the final left end. At two addresses in consecutive times and equal position require the later center to be the update of the earlier window, permitting any legal fresh choice at a new head. Forbid moves through either exterior boundary. These tests are polynomial-size circuits by binary comparisons and the fixed local transition table. Equal-address tests identify one table, horizontal tests reconstruct its rows, and induction from the initial row gives one legal computation because the unique head's chosen transition is shared by every affected window. Conversely an accepting tableau meets every test. Guessing all function tables and checking all assignments takes nondeterministic exponential time for general inputs. This proves case 1.

## Recovering arbitrarily long quantified prefixes

Suppose $w\le b$ uniformly. Given a chain with $h$ distinct levels choose one representative row per level in increasing order. For each level after the first mark one column in the retained view newly gained there. In the retained matrix each marked column is absent from earlier rows and present thereafter. In the original matrix each row has at most $b$ erroneous presences among later marks.

Make an undirected graph on levels by joining an earlier row's level to each later level whose mark is erroneously present there. Every induced graph on $s$ levels has at most $bs$ edges. Repeatedly keeping a vertex of degree at most $2b$ and discarding it and its neighbors finds at least $h/(2b+1)$ independent levels. On these rows and their marks the original matrix has the required staircase, ignoring the first level if unmarked. Hence arbitrarily large exact staircases occur. These express a prefix of alternating single universal and existential bits starting universal and ending existential. Deleting rows and columns realizes every finite prefix as a subsequence. This proves case 2.

## The bounded case and its exact levels

An alternating word of universal and existential blocks is *available* if for every $n\ge1$ its ordinary prefix matrix with $n$ bits per block belongs to the class. A row sees exactly preceding universal columns. Include the empty word. Each available word gives hardness for its quantified circuit problem by padding with ignored bits or deleting them. Available words have bounded length if retained chains have bounded length. Indeed on an already nested matrix the greedy algorithm always keeps the smallest remaining view unchanged, so distinct existential blocks give distinct levels.

Let the level bound be $H$. The nested circuit constructed above has at most $2H+1$ blocks after merging and omitting empty blocks. Choose a constant $N$ so every unavailable alternating word up to that length fails at size $N$. This is possible by heredity and finiteness. Delete from the prefix every universal block of size less than $N+bH$, expanding all its bits into both values. More precisely move these bits into the multiplexer indices for every response that saw them, and conjoin the resulting tests for all assignments of these bits using the same response tables. This costs only a constant factor since the total number of expanded universal bits is bounded. Remaining responses have exactly their retained views minus expanded columns. Merge adjacent existential blocks.

The resulting word is available. Choose one original representative row per surviving existential block, corresponding to any response there. In each surviving universal block discard columns erroneously present in any chosen earlier row in the original matrix. This loses at most $bH$ columns per block. Every later row sees the whole block already in its retained view. Keep $N$ columns per block and duplicate each representative to $N$ rows. This realizes the word at size $N$ in the original class, proving availability. The argument includes words with just one kind of block.

Thus the polynomial translation outputs a circuit and an available prefix tag. The reverse translation reads the tag and supplies its ordinary prefix matrix. Shorter words embed in any longest alternating word by deleting blocks and using dummy variables. This proves case 3 and the classification.


## Effective classification from forbidden submatrices

Suppose the class is specified by finitely many forbidden submatrices up to permutations, still under the closure hypotheses. Put $q$ equal to the maximum of one and the sums of row and column counts of the forbidden patterns. Then the classification and all constants needed in its upper reductions are computable.

Test the two-disjoint-view matrix with $q$ columns per side and the zero-diagonal coidentity of size $q$ (ones everywhere off the diagonal). If either is allowed, its whole family is allowed. Indeed any forbidden occurrence in a larger member uses at most $q$ columns per side in the first family and at most $q$ distinct row or column indices together in the second. It would compress into the tested matrix. Either family has unbounded width by the intersection bound. If both are disallowed, the pair bound and private-bit subcover argument give $w\le(q-1)^2$, taking singleton covers into account by the same private-bit construction.

Next test a staircase of $q$ universal-existential pairs. Any forbidden occurrence in a larger staircase uses at most $q$ distinct pair indices, so allowance implies case 2. Otherwise the independent-level argument gives the safe bound $H=(2b+1)(q+1)$ with $b=(q-1)^2$. Finally test every alternating word through length $2H+1$ at block size $q$. Every forbidden occurrence at any larger size compresses to this size by retaining at most $q$ bits per block. Thus one can take $N=q$ in the bounded-case proof. These finite tests classify the family without deciding whether any neighboring complexity classes differ.

## The cost of classifying a program

These same games give an exact change in the decidability of classification when the presentation varies. We ask for the **structural output** of the classification above, including the available words in the bounded case. This avoids any convention for choosing names in the event of class collapses.

For classes presented by a total matrix membership algorithm, the output is computable with the halting oracle. The unbounded-width case alone is $\Pi^0_1$-complete on the promised presentations. For classes presented by a computable enumeration the output is computable with the second jump and the unbounded-width case is $\Pi^0_2$-complete. These bounds for the whole output are sharp in Turing degree.

Indeed test whether **every** size occurs for either of the two canonical width families. Each universal test is $\Pi^0_1$ for membership algorithms and $\Pi^0_2$ for enumerations, and a finite disjunction preserves these respective classes. On a negative result obtain one missing size per family by search, using the halting oracle for individual membership in the enumeration case. Taking their maximum $q$ gives the same bound $(q-1)^2$ by heredity and the private-bit argument. Test all sizes of the staircase family in exactly the same way. A missing size bounds the levels as above. Only finitely many words then require an all-sizes test. The same procedure obtains expansion constants by finding missing sizes for unavailable words.

For sharpness, use all matrices with at most $m$ columns, allowing $m=\infty$. The finite cases have NP-complete game truth. A constant number of universal assignments suffices for verification after guessing the response tables. With zero columns the responses already express circuit satisfiability. The infinite case is NEXPTIME-complete. These two complexities are genuinely distinct by the nondeterministic time hierarchy.

Given a machine, allow a matrix with $c$ columns just when the machine has not halted in the first $c$ steps on blank input, allowing zero columns always. This is a polynomial-time membership test with explicit dimensions, and unbounded width means nonhalting. For an enumerated set of integers allow all matrices with at most as many columns as distinct integers seen so far, dovetailing their enumeration. Unbounded width means infinitude. Infinitude is $\Pi^0_2$-complete since for any predicate $\forall u\,\exists v\,R(e,u,v)$ with computable $R$ one can enumerate $k$ when all $u<k$ have witnesses. Both constructions preserve all closure assumptions.

Thus on the restricted promise of column caps alone the two lower bounds already distinguish actual NP-completeness from actual NEXPTIME-completeness. The same cap classes each admit some finite forbidden presentation (for a finite cap forbid the zero-row matrix with one column beyond the cap). The cost comes from obtaining the classification from the supplied description.

For related classifications with a bounded number of response variables and matrix syntax restrictions see [Fine-Grained Complexity Analysis of Dependency Quantified Boolean Formulas](https://doi.org/10.4230/LIPIcs.SAT.2025.10). Here duplicating a response is essential and circuit tests are unrestricted.
