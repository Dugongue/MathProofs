# Clique certificates in cyclic rule systems and resolution

Let $k\to\infty$ with $k=o(\log n)$. A positive rule system on graph edges that rejects every $(k-1)$-colorable graph and accepts a fixed positive fraction of pure $k$-cliques needs $n^{(1-o(1))k}$ facts and rules in total. Arbitrary cycles and unlimited iteration are allowed. Listing cliques achieves the leading exponent.

Consequently, consider any CNF on $N\le n^{b+o(1)}$ variables, including edge and auxiliary variables, for a fixed integer $b\ge2$. Suppose every $(k-1)$-colorable graph extends to a model. After asserting just the edges of a uniformly chosen $k$-clique, the minimum resolution refutation width is at least $(1/b-o(1))k$ with probability tending to one. Use infinite width if the formula stays satisfiable. Conversely there are polynomial-size encodings of colorability with this variable budget and width at most $\lceil k/b\rceil+1$ for **every** asserted clique, for sufficiently large $k$.

Unrolling a cyclic system for one round per possible fact could square its size and lose a factor of two in the exponent. We instead bound how many different tests can ever be inserted during approximation.

## A bound independent of the iteration count

Facts can be input edges, unconditional facts or heads of rules with one or two premises. Input edges have no defining rules. A fact holds if it has a finite derivation. Designate one fact as output. Let $s\ge2$ bound the total number of facts and rules. The graph $J_K$ has precisely the edges within $K$, where $|K|=k\ge3$.

Put $q=k-1$, $t=\lceil e^{8k}\log(es)\rceil$, $M=(kt)^k$ and $H=(k^2 2^k t)^k$. We prove that at most $sM^2$ pure cliques are accepted when every $q$-colorable graph is rejected.

The proof adapts Razborov's approximation method. See [Alon and Boppana](https://web.math.princeton.edu/~nalon/PDFS/Publications/The%20monotone%20circuit%20complexity%20of%20Boolean%20functions.pdf) for the classical circuit setting and [Cavalar, Kumar and Rossman](https://arxiv.org/abs/2012.03883) for later sunflower methods.

Give each fact a family of vertex sets of sizes $0,2,\ldots,q$. Each set tests whether its vertices span a clique. The family takes their disjunction. The empty set passes on all graphs. Normalize singleton tests to the empty set. A candidate is covered if it contains a current member.

Start with empty families. Propose the edge pairs for inputs and empty tests for unconditional facts. Unary rules propose each premise test to their head. Binary rules propose each union of one test from each premise. Only insert uncovered proposals of size at most $q$. Keep each family an antichain by removing proper supersets of each insertion. After each ordinary insertion, compress any sunflower of $t$ distinct sets of one size in that family by inserting its core and removing supersets. Repeat compressions until none remains before making another ordinary insertion. A sunflower has every pairwise intersection equal to the core. The core is uncovered by the antichain condition, even after singleton normalization. Coverage only increases. Continue until no proposal permits insertion. Strict increase of coverage ensures termination. All choices are independent of the graph.

Recall the Erdős–Rado bound $j!(u-1)^j$ for a family of distinct $j$-sets without a sunflower of size $u\ge2$. For $j=0$ this is immediate. Otherwise a maximal disjoint subfamily has fewer than $u$ members and its union meets every set. If the bound fails, some vertex occurs in more than $(j-1)!(u-1)^{j-1}$ sets. Delete it from these sets and apply induction. Summing the layer bounds gives at most $M$ members per stabilized family.

**History bound.** At a single fact consider all sets ever inserted by ordinary proposals. Take a sunflower of these historical $j$-sets with core $C$. Immediately before the last of them is inserted, each earlier member contains a current test. None of those tests lies inside $C$, since then the last member would already be covered. Thus the chosen tests are distinct, each meeting its own petal. Group them by size and intersection with $C$. There are at most $k2^k$ groups. Any $t$ tests in one group form a sunflower of equal-size tests, impossible at this stabilized instant.

The historical sunflower therefore has size at most $1+k2^k(t-1)$. No ordinary insertion repeats. The layer bound limits the number of ordinary insertions to

$$
\sum_{j=0}^{k-1} j!\,[k2^k(t-1)+1]^j.
$$

Each compression decreases family size by at least one, so there are at most as many compressions as ordinary insertions. Twice this sum is at most $H$ (bound the bracket by $k2^k t$ and $j!$ by $k^j$). This counts even insertions during unfinished compression sequences.

**Colorable graphs.** Independently give each vertex a uniform color among $q$ colors and include all edges between different colors. A test passes precisely when its colors are distinct. Conditional on fixed distinct core colors, petal completions in a compression are independent. Each succeeds with probability at least $q!/q^q\ge e^{-k}$ by the integral bound on $\log(q!)$. A singleton core has the same passing event after normalization. The probability of the new test passing while all replaced tests fail is at most $\exp(-t e^{-k})$.

Outside the union of those events, every passing test ever inserted is at a fact with a true derivation. This follows in chronological order, since a passing union implies that both premises pass. Total exceptional probability is at most $sH\exp(-t e^{-k})<e^{-k}$. Indeed, with $L=\log(es)\ge1$, $\log t\le 8k+1+\log L$, so $\log(sH)+k\le 20k^2 L<e^{7k}L$. A single final output test would pass with probability at least $e^{-k}$. Hence the final output family is empty.

**Pure cliques.** For each binary rule mark every $K$ that is exactly a union of two final premise tests. There are at most $sM^2$ marks of size $k$. On any unmarked $J_K$, induction on finite derivations shows that every derived fact has a passing final test. Indeed passing premise sets lie inside $K$ by singleton normalization. Their union cannot have size $k$ and is therefore covered at stabilization. Unary rules and initial facts satisfy the same implication directly. Emptiness at the output proves the bound.

For $s\le n^{O(k)}$ the extra factor $M^2$ is $\exp(O(k^2+k\log\log n))=n^{o(k)}$. Also $\binom nk=n^{k-o(k)}$. This proves the leading exponent since larger systems already satisfy it. An OR of all conjunctions of clique edges uses $O(k^2\binom nk)$ facts and rules.

## All bounded-width resolution proofs at once

Let $F(X,Y)$ be the encoding, with edge variables $X$ and auxiliary variables $Y$. On graph $G$ we add positive unit clauses for its edges. Absent edges remain free. Width counts literals, including those in any axiom actually used. We allow weakening and ordinary binary resolution and treat clauses as sets of literals.

Make a fact for each clause of width at most $w\ge1$ on the $N$ variables. Include permitted axioms, edge-to-unit rules, single-step weakenings by one literal, and every resolution inference of this width. The output is the empty clause. Soundness on colorable graphs follows by assigning all edge variables according to the graph and using the assumed extension. Finite derivability exactly expresses existence of a width-$w$ proof. The construction allows a different proof for each graph.

The size is at most $C^{w+1}N^{w+1}$ for an absolute constant $C$. For each possible resolvent choose a pivot variable and allocate each resolvent literal to the left parent, the right parent or both. Add complementary pivot literals. This gives at most $2N3^w$ choices per resolvent, including an overcount for orientations. Single-literal weakening and axioms also fit. Allowing tautological clauses causes no increase beyond this bound.

For every fixed $\varepsilon>0$ and $1\le w\le (1/b-\varepsilon)k$, the fraction of $K$ admitting such refutations is thus at most

$$
n^{-k+b(w+1)+o(k)}\le n^{-(b\varepsilon-o(1))k}.
$$

The encoding need not be uniform. In particular one may encode the gates of a Boolean circuit together with an assertion that its output is zero, if the circuit rejects colorable graphs. A lower bound on refutation width in this encoding does not imply a size lower bound for the original circuit.

## Matching leading constant

For every $b$-vertex set $B$ make a Boolean variable $y_{B,a}$ for each of its $q^b$ colorings $a$. Require at least one choice per block. Forbid two choices that disagree on any common vertex. For choices on blocks $B,D$, each $i\in B$, $j\in D$ with $i\ne j$ and equal assigned colors, include

$$
\neg y_{B,a}\ \lor\ \neg y_{D,c}\ \lor\ \neg X_{ij}.
$$

Allow identical choices here, suppressing repeated literals. A proper coloring supplies a model. Conversely any selection of one true choice per block induces a consistent proper coloring. All requirements have polynomial size for fixed $b$.

Use a chain of fresh variables for each at-least-one clause on $y_1,\ldots,y_L$. Take units $z_0,\neg z_L$ and clauses $\neg z_{i-1}\lor y_i\lor z_i$ for $1\le i\le L$. This is extendible exactly when some choice is true. The total variable count is $O(n^2+n^b q^b)=n^{b+o(1)}$.

Cover the asserted clique by $h=\lceil k/b\rceil$ distinct blocks, filling the last block if needed. For each tuple of choices on these blocks derive the disjunction of their negations. Inconsistent tuples violate a binary clause. Consistent tuples assign $k$ vertices only $k-1$ colors, so a guarded clause and an asserted edge unit give the required conflict. Weaken to the tuple clause. Now eliminate one block at a time. With $D$ the disjunction of negations of choices retained on the other blocks, all $D\lor\neg y_i$ are available. Starting from $z_0$, resolve along the chain, first removing $\neg z_{i-1}$ and then $y_i$ to obtain $D\lor z_i$. Finish with $\neg z_L$. The largest intermediate clause has at most $|D|+2\le h+1$ literals. The width is at most $\max(3,h+1)$, as claimed.
