# Which countable cancellative monoids occur among polynomial cardinals?

A p-bijection between languages has polynomial-time forward and inverse maps on the indicated domains. Write $[A]$ for the resulting cardinal, with addition by tagged disjoint union and zero the empty language. See J. A. Grochow, [Polynomial-time axioms of choice and polynomial-time cardinality, Question 4.38](https://arxiv.org/pdf/2301.07123#page=21). We use the three partitions and the division theorem of [Independent finite-factor relations on decidable languages](../FiniteFactorArithmetic/Proof.md), especially Sections 2–4 and 6. The innovation here is to vary the finite relations themselves, even when no global integer grading or finite quotient separates the desired elements.

## Classification

Let $M$ be a countable cancellative commutative monoid. Call it conical if $x+y=0$ forces $x=y=0$, and torsion-free if $mx=my$ for a positive integer $m$ implies $x=y$.

**Theorem.** There is a zero-preserving additive embedding of $M$ into the p-cardinals if and only if

* $M$ is conical, and
* either $M$ is torsion-free or $\mathsf P\ne\mathsf{PSPACE}$.

**Effective refinement.** Fix a list of nonzero generators, with repetitions allowed. Require a uniform algorithm deciding the representing languages from generator index and word. The exact additional condition is that equality of finite sums in this presentation is $\Sigma^0_2$, meaning it has the form $\exists w\,\forall t\,R(u,v,w,t)$ with recursive $R$. For every fixed $\epsilon>0$ we can then achieve deterministic time $2^{O(N^\epsilon)}$ on combined input length $N$.

This concerns the additive submonoid itself. We impose no preservation of ambient order or products. Conicality is necessary by nonemptiness. Under class equality the division theorem cited above forbids torsion even for arbitrary languages. For uniform decidable representatives the two clocked programs witnessing a p-bijection can be guessed and checked on every word in both directions for membership of replies and round trips. This gives the stated arithmetical upper bound. The trivial monoid needs no construction. Repeat generators to make any other list infinite.

## Finite tables

Use vectors $u,v$ of nonnegative multiplicities with finite support. Given finitely many true equations and one false equation on finitely many generators, there is a table of integers

$$
 d\ge 2,\qquad T_i>0,\qquad 0\le a_i\le T_i
$$

for which the test

$$
 T\cdot(u-v)=0,\qquad a\cdot(u-v)=0\pmod d                         \tag{1}
$$

accepts all the true equations and rejects the false one. In the torsion-free case one may require $d=2$ and all $a_i=0$.

Indeed embed the finitely generated submonoid into its difference group by cancellation. This group is finitely generated abelian. Project to its free part. No nontrivial nonnegative integral combination of the generator images is zero there, since multiplying away the torsion would contradict conicality. Hence zero lies outside their convex hull by rational feasibility of rational linear systems. Strict separation and clearing denominators give a positive integral functional on the generators. If the tested difference projects nontrivially, take a large multiple of this functional plus a coordinate detecting the difference, keeping positivity and avoiding the one possible zero. This gives $T$ and we may use zero residues. Otherwise a cyclic summand of the finite torsion part detects the difference. Take its residues as $a_i$ and enlarge the positive functional by a common factor to dominate them. In the torsion-free case the difference group has no torsion since its elements are differences. This proves the assertion.

All tables are finite strings. Outside their specified initial segment give generators the default pair $(1,0)$. The construction will write the entire table into each word. Thus a p-bijection can use it without deciding which tables were selected.

## A component for a table

Here are details of the graph used below to specify precisely the uniformity needed. Fix a polynomial-space function $h(z)$ taking values in $\{0,1,2\}$ such that eventual polynomial-time avoidance of its value implies $\mathsf P=\mathsf{PSPACE}$. To recall the construction, fix a polynomial-space decider for quantified Boolean truth with stationary halts. Encode in $z$ an input, start configuration, binary time and three distinct equal-length proposed prefixes of the concatenated midpoint and endpoint configurations. Use the correct prefix index when present and zero otherwise, with fixed defaults. The midpoint uses half the time rounded down. An avoiding algorithm prunes the bit-by-bit extensions of the empty prefix to at most two candidates, deleting the named member of any triple until at most two remain. The truth survives. For two different midpoints recurse only to determine the midpoint and take its paired endpoint. For identical midpoints recurse only on the remaining half. Times zero and one are direct. With polynomial-bit configuration names and an exponential time bound this takes polynomial time, including hardwired corrections for finitely many exceptions.

For $n=1+|z|$ make $d$ left centres each with $d$ arms. Each arm has $H(n)$ finite pairs followed by infinitely many unary-indexed tail pairs, each pair consisting of a right and a left vertex joined by $d-1$ parallel edges. A single edge joins each centre to each first right vertex and each paired left vertex to the next right vertex on its arm. All vertices have degree $d$. Tail names $(i,j)$ modulo $d$ are grouped by centre according to one of

$$
 i,\qquad j,\qquad i+\mathbf 1_{j=0}\pmod d,                       \tag{2}
$$

selected by $h(z)$. No centre label is written on a tail.


For clarity, use the [Bennett reversible simulation](https://doi.org/10.1137/0218053) as follows. Compute the stationary final configuration for $h$ by adding it by exclusive-or into a zero register after $2^{k(n)}$ simulated steps, with $k$ a sufficiently large polynomial at least $n$. At depth zero add the one-step successor. At higher depth compute a halfway configuration into fresh space, use it as start for the second half, then undo the first subroutine. This restores scratch space and uses polynomially many bits. Permute the two arm registers from $(r,j)$ to $(r,j)$, $(j,r)$ or $(r-\mathbf1_{j=0},j)$ according to the output, then reverse the computation. Use one pair per program prefix including both ends, giving $H(n)\ge 2^n$. Name each by the binary prefix index and current registers, omitting any separate initial arm label. Only actual runs belong. Reversibility separates arms, and descending the three equal subprogram lengths identifies an instruction or its inverse in polynomial time. Restored registers allow local attachment to the tails. Hence traversing an edge with its reciprocal port is polynomial time without knowing $h$. The interior (centres and finite pairs) has polynomial-length names and can be listed with component labels in $2^{\operatorname{poly}(n)}$ time for fixed table.

Retain either nothing or one whole connected component per layer $n$. Include in every name the layer, $z$, table, an auxiliary integer $q$ between $1$ and $4n+1$, and padding of length $n^L$ for a fixed positive integer $L$. Use canonical self-delimiting encodings, binary copy numbers and explicit unary tail positions. For generator $i$ take $a_i$ copies of the left side and $T_i-a_i$ copies of the right side of every retained component. The name includes side and copy number. Sums add external summand tags.

Whenever (1) holds, match equal-side copies in order. The remaining opposite copies split into blocks of $d$ on each side. Identify block positions with ports and cross the corresponding edge. This bijection and its inverse take polynomial time uniformly in the word length, using binary arithmetic for block indices and the fixed finite list of summands. If (1) fails on only finitely many retained layers, two nonempty sums still agree. Hardwire each exceptional finite interior and its tail labels, then enumerate the finite interior followed by tail positions interleaved over the fixed positive number of rays with copies. Matching equal ranks is polynomial time in both directions since positions are unary and all constants here are fixed. The empty sum needs only the identity with itself.

## Detecting a false equation

Fix a table rejecting an equation, a pair of polynomially clocked programs for its two directions, and the padding exponent. For each proposed component test every tagged interior vertex in both directions and every tagged tail vertex through position $b(n)$, where $b$ bounds output lengths on all interior inputs by the clocks and syntactic size bounds. Require replies to belong to the prescribed opposite sum **within this component** and return correctly. Use a common polynomial bound for all $q,z$ at this length for the fixed data.

Write $D=T\cdot(u-v)$ and $s=a\cdot(u-v)$. If all tests pass in a component, the excess of source over target interior vertices is

$$
 d H(n)D+s.
$$

Its absolute value cannot exceed the total number of tested tail vertices on the two sides, since all replies involving an interior endpoint have their reciprocals checked. For $D\ne0$ this is impossible at all sufficiently large lengths, unconditionally.

Suppose $D=0$ and $d$ does not divide $s$. For fixed $z,q$ count for each tail the tested target copies sent back to the interior minus tested source copies sent forward to the interior. Count by syntax alone, checking identifying data and tags but ignoring actual interior membership. If all components pass, these counts sum to $s$ on each class of the true partition by cancellation of interior-to-interior matches. They cannot do so on all three partitions. Equal row and shifted-row sums force the entries of column zero to be constant, contradicting its required sum. Output the first failing partition, with a default if none fails. This procedure is polynomial time on $z$ for fixed table and programs because it reads only polynomially many tail inputs. When all components pass it avoids $h(z)$.

In particular even if up to $n$ values of $q$ are forbidden by an arbitrary history at each length, some allowed test fails at arbitrarily large lengths under $\mathsf P\ne\mathsf{PSPACE}$. Otherwise for every sufficiently long $z$ run the procedure on **all** $4n+1$ values. At most $n$ votes equal $h(z)$, so a most frequent vote avoids it. This argument requires no polynomial-time access to the history. In the torsion-free construction only $D\ne0$ occurs.


## Selecting layers

Enumerate tasks indexed by $k\ge1$ consisting of an equation and two clocked programs, covering all such triples. Use also a list of constraints. For arbitrary languages let these be all true equations (allow repetitions). For the effective version enumerate all equation-witness pairs. At layer $n$ keep a pair provisionally unless a search for a counterexample to its universal predicate has found one in $n$ steps. For each fixed initial segment this list stabilizes to precisely its valid witnesses. In the arbitrary version there is no filtering.

At layer $n$ consider in order the unfinished tasks $k\le n$. For task $k$ take the first $k$ constraints before filtering, impose those surviving, and seek a table satisfying them but rejecting the task equation. Include all generator indices through the largest mentioned in these data, including the task. Use a fixed enumeration of tables, restricted as above in the torsion-free case. In the effective version allow $n$ search steps per task for this table search, skipping a task when no table is found in time. In the arbitrary case take the first such table if any. For each fixed task with false equation the table eventually stabilizes to an existing fixed choice by the finite table argument.

Try all strings $z$ of length $n-1$, all allowed $q$ and all components for the selected table. On the first failed local test do the following, marking the task finished and ending this layer.

* Ordinarily retain the proposed component. If the failed reply has a syntactically possible later layer and auxiliary index, forbid that index there. This excludes any later repair by that word. Within the current layer every other component is absent.
* The exception is a reply already present on the required opposite side in an earlier retained layer with correct reciprocal. Leave the current layer empty. The earlier word now maps to an absent word. If the reciprocal was incorrect, retention already witnesses failure.

These rules apply with either direction playing the forward role. A malformed or absent reply cannot repair a failed test. Earlier membership here is checked on the full tagged word. There is at most one reservation per prior layer, as required by the voting argument. Layers without a selected failure remain empty.

For precision about resources in the effective case, cap all tentative work for a layer at $2^{n^{c+1}}$ steps, taking an empty layer with no new decisions on timeout. Require tables retained at stage $n$ to have encoding length at most $n$ and $d,T_i\le n$ (skip oversized tables). Store just the chosen identifying data, centre number, reservations and finished indices. Thus the past record has polynomial size. For any fixed finite prefix of tasks, surviving constraints stabilize and the table searches either time out in $n$ steps or eventually produce constant tables. Complete testing of this prefix until a decision then costs at most $2^{O(n^c)}$ steps for a common $c$ independent of the prefix and $L$. Indeed interior generation uses a fixed polynomial in the exponent from the space machine, with at most $2^n$ choices of input and polynomially many additional choices. For fixed programs the tail bounds, parsing, program calls and reciprocal calls cost polynomial time per vertex, with degrees allowed to depend on the prefix and $L$. Use explicit syntactic length bounds from the register layout and clocks. Earlier membership needs only comparison with the record and regeneration at parameter at most $n$, with bounded table entries. Finitely many such exponential factors are absorbed by choosing $c$ larger than the fixed exponent degree. Use ordinary bounded simulation, charging any polynomial bookkeeping overhead separately. In particular timeouts cannot permanently prevent a decision found in a fixed prefix.

Fix a task with a false equation. Only finitely many smaller tasks can ever finish, each once. After their last action, if our task stays unfinished, its stabilized table and programs have an allowed failure at arbitrarily large lengths by the preceding section. The prefix bound ensures action at such a length, a contradiction. Thus every proposed pair for a false equation fails permanently. This also ensures that every generator has a nonempty representative by comparison with zero.

Conversely, a true equation occurs at a fixed constraint index, in the effective case with a true witness. All retained layers from tasks at least that index respect it. Only finitely many others are retained, so the previously constructed bijections apply. This proves exactness.

Finally choose $L$ with $L\epsilon>c+1$. Check syntax and padding before replaying the construction through $n\le N^{1/L}$. Polynomial overhead on the sum of the budgets, final graph regeneration and reading even a very long tail or generator index fit $2^{O(N^\epsilon)}$. No class separation is needed to execute the effective construction.

## Consequences

* Unconditionally even the nonnegative rationals under addition occur with uniformly decidable representatives. There is no strictly positive integral grading on that monoid, since the grade of one would be divisible by every positive integer.
* For any countable abelian group $G$, take zero together with pairs $(m,g)$ for positive integer $m$ and $g\in G$, with coordinatewise addition. Under class separation all these monoids occur. Taking $G=\mathbb Q/\mathbb Z$ gives a single coherent system of all finite orders and compatible roots, with uniform representatives using the ordinary rational presentation. No homomorphism of that divisible group to a finite group detects a nonzero element. Conversely this single example forces separation by its order-two difference.
* Hence a negative answer to Question 4.38 is equivalent to universality for countable conical cancellative commutative monoids, by the cited division theorem and the order-two example. The implication from Conjecture 4.9 in Section 7 of the same [finite-factor note](../FiniteFactorArithmetic/Proof.md) also suffices for universality.

These are informal proofs. The classification leaves the complexity separation open.

## Sharpness on one uniformly decidable family

For each fixed positive time exponent there is unconditionally a single uniform family in the asserted time bound on which equality of **individual** p-cardinals is $\Sigma^0_2$-complete under computable many-one reductions, even though the generated monoid is free commutative.

Indeed choose a complete set $S$ at this level, for example the pairs of machine and input for which some natural-number witness yields a nonhalting computation. This is universal by searching for refutations of a proposed witness to a recursive universal predicate. Take symbols $x_e,y_e$ and identify just the pairs with $e\in S$, then form the free commutative monoid on the resulting classes. Two sums agree exactly when their totals agree separately at each index and each index with mismatching $x$-counts belongs to $S$. Only finitely many positive membership tests are needed, so the presentation qualifies. Apply the torsion-free construction. The comparison of $x_e$ with $y_e$ gives hardness and the program-pair criterion gives membership. The complexity is in the presentation, even with this simple abstract monoid.
