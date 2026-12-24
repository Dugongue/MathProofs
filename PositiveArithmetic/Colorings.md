# Boolean constraints indexed by arithmetic

Fix a finite library $`\Gamma`$ of Boolean relations of positive arity. A rule consists of $`R\in\Gamma`$ and a prequadratic presentation of a set of tuples of addresses $`(a_1,\ldots,a_r)`$ of its arity. A presentation uses natural variables, linear integer constraints, upper products $`x\le yz`$ and existential auxiliary variables. Addresses are natural numbers. The problem asks for one coloring $`f\colon\mathbb N\to\{0,1\}`$ satisfying

```math
R(f(a_1),\ldots,f(a_r))
```

on every tuple of every rule. Repetitions of addresses and several rules for the same relation are allowed. There are two versions. In the finite version each presented tuple set is promised finite, with no bound supplied. In the unrestricted version those sets may be infinite. Unused addresses have no effect on satisfiability.

Use the following descriptions of libraries. All relations in a listed class must have definitions of the indicated kind on their own argument positions.

* **One sign** means pins and clauses containing only negative literals, or the dual throughout the library. Pins can have either sign.
* **Weak Horn** additionally allows implications between individual variables. Weak dual Horn reverses the signs.
* Bijunctive means definable by clauses of width at most two, affine by linear equations over the two-element field. Horn permits at most one positive literal per clause, and dual Horn at most one negative.

**Theorem.** Discard empty relations for the structural test, then use the first applicable row. All complexity labels other than “always” mean completeness. Finite reductions are polynomial many-one reductions respecting the promise.

| Library | Finite | Unrestricted |
| --- | --- | --- |
| All contain their all-zero tuples or all contain their all-one tuples | always | always |
| One sign | coNEXPTIME | coNEXPTIME |
| Bijunctive, affine, weak Horn or weak dual Horn | EXPSPACE | $`\Pi^0_1`$ |
| Horn or dual Horn | 2EXPTIME | $`\Pi^0_1`$ |
| All others | nondeterministic double exponential time | $`\Pi^0_1`$ |

If an empty relation is available, the first row becomes coNEXPTIME-complete in both versions. The other rows are unchanged. The infinite hardness in the last three rows already holds with a finite list of purely linear rules.

The finite classification uses the Boolean structure in [Allender, Bauland, Immerman, Schnoor and Vollmer](https://doi.org/10.1016/j.jcss.2008.11.001). The arithmetic description introduces two distinct issues. The addressed instance can be doubly exponentially large, and without the promise an infinite set of implications can express nontermination.

## Access to a finite presentation

For input size $`n`$ each visible coordinate of a finite rule has at most $`2^{\mathrm{poly}(n)}`$ bits. Use the gap argument in [Monomials](Monomials.md). If that coordinate exceeds the final bound, it grows on the simultaneous ray, contradicting finiteness of the projection even if the hidden fibres are infinite.

For a tuple in this range, rule membership can be tested in deterministic exponential space. Pin the addresses. In the upper-bound elimination of [Cantone, §1.1](https://arxiv.org/html/2612.34346v2) the dimension and row count remain polynomial in $`n`$. Each substitution increases maximum coefficient bit length $`b`$ to at most $`O((n+1)(b+\log(n+2)))`$ by the vertex minor bound. Starting with exponentially many bits, polynomially many such steps still use exponentially many bits. Once all remaining coordinates are unbounded on the linear polyhedron, integer feasibility of the linear part suffices by the simultaneous ray argument. Integer feasibility has polynomial-bit certificates in its own input size. Determinize the exponential space search by Savitch's theorem.

Conversely a fixed deterministic polynomial-time predicate of a fixed number of $`W`$-bit addresses, $`W=2^{p(n)}`$, and an ordinary input word can be given by a polynomial-size PQ presentation of exactly its accepting tuples, with finite full solution set. Here $`p`$ is a fixed polynomial large enough for the input length. Use the word representation and tableau of Cantone, Corollary 11 and Appendix C. More explicitly take a padded square of power-of-two side polynomial in $`W`$ large enough for the time and tape. Supply an address as a free integer below $`2^W`$. In the flattened tableau its input bits are that word shifted to its initial tape offset, with zeros elsewhere. A mask for the segment is the shifted word $`2^W-1`$. Multiplication by the relevant power of two uses repeated squaring in polynomial description length. Test the initial row, local triples, endpoints and final state as in the tableau construction. The numeric input length of each shift is polynomial in $`n`$. All word widths and all raw arithmetic bit lengths are singly exponential. Cantone's bounded compilation applies, and fixing the terminal multiplier of his forcing system to one removes its unbounded scaling. This proves the access assertion. It also applies to tagged concatenations of fields by increasing $`p`$.

## Upper bounds

For a finite list of addresses within the bound, the expanded problem has doubly exponential length. Use a fixed rectangular list of slots for each rule and all address tuples in range. A missing tuple is a vacuous slot. Each slot is accessible in exponential space and singly exponential nondeterministic time for presence. For a deterministic expansion one can enumerate all such witnesses in doubly exponential time.

For the first row use the common constant. For one sign, propagate only pins. A contradiction consists of conflicting pins or a clause violated by at most its width many pins. The existence of this fixed-size pattern is a finite union of PQ feasibility tests by identifying addresses. The same test works without the promise. An occurrence of an empty relation is handled by a single feasibility test.

For bijunctive systems use reachability in the implication graph. For weak Horn propagate positive pins by reachability and check each negative clause on the closure. Reverse colors for the dual. These tests use at most polynomial space in the logarithm of expanded size plus the address access space. For affine systems use the standard $`\oplus\mathrm L`$ upper bound for explicit Boolean affine feasibility, as in Allender et al. Parities of paths in the polynomial-size configuration graph of that machine can be evaluated by recursive matrix powering in polylogarithmic space in expanded size. Each simulated input-bit query uses the slot procedure above. Thus all these bounds fit EXPSPACE.

Horn and dual Horn use polynomial time in expanded size by closure. In general guess all colors and verify the expanded list in nondeterministic double exponential time. For infinite lists, failure always has a finite witness by propositional compactness. Enumerate finite collections of triggered tuples with their arithmetic certificates and test them for Boolean inconsistency. This proves the $`\Pi^0_1`$ upper bound.

## Available Boolean relations

Here are details of the reductions, including the absence of named pins. Use nonempty relations. Outside the first row pins can be simulated. A pin specifies a single required color. Diagonalizing relations which accept only one of the two constant tuples gives its pin. If both pins are not thereby available, some relation has neither constant tuple. Identify its argument positions according to the zeros and ones of one satisfying tuple. This gives the ordered pair $`(0,1)`$ alone or disequality. In the latter case introduce two global opposite colors. A satisfying tuple whose complement fails fixes their orientation by one constraint, if such a tuple exists. Otherwise all relations are self-dual and a global flip is harmless. In this convention represent pins by identifying the relevant variable with the appropriate global color or requiring disequality to the other one. Unary pin rules on many addresses use the latter test when only the relative orientation is fixed.

Use prime implicates, meaning entailed clauses minimal under deletion of literals, with no tautologies. A prime clause has, for each literal, a tuple making just that literal true among the clause literals. Projection onto its variables preserves these witnesses.

* In a bijunctive library, a mixed binary prime gives implication or equality. With no mixed prime, failure of the one-sign condition gives binary primes of both signs. Their projections give disequality, or OR and NAND whose conjunction gives disequality. Two disequalities in series give equality.
* In an affine library outside the one-sign case, some relation has a dependence among nonconstant positions. Project onto a minimal dependent set in an affine parametrization. Its image satisfies exactly one parity equation. Pinning all but two positions gives equality or disequality.
* In a weak Horn library outside one sign a mixed prime is needed and gives implication or equality. The same applies after dualizing.
* For Horn outside weak Horn there is a prime implication with at least two antecedents. Project to its positions and pin all antecedents but two to one. The resulting relation $`H(a,b,c)`$ excludes $`110`$, contains $`010,100,111`$ by primeness, and $`000`$ by meet closure. If $`011`$ or $`101`$ occurs, pin the corresponding true antecedent to one to get implication from the other. If neither occurs but $`001`$ does, identify the antecedents to obtain implication. Otherwise $`H`$ is the graph of AND and $`H(a,b,a)`$ gives implication. Now $`\exists t\,(H(a,b,t)\land(t\to c))`$ defines exactly $`a\land b\to c`$. Dualize for the other case.
* In the remaining case the Boolean primitive-positive definability theorem, equivalently Post's classification with both constants, gives every Boolean clause. In detail a nonprojection idempotent Boolean clone contains meet, join, majority or ternary parity, respectively giving Horn, dual Horn, bijunctive or affine invariance. Thus only projections preserve the pinned language. The finite relational Galois correspondence gives conjunctive definitions with auxiliary variables. Equality inside such definitions can be eliminated by identification for the signed three-literal clauses, since they impose no equality between distinct free positions.

For the finite lower bounds each fixed definition expands to constantly many rules with private addresses tagged by the source tuple and the auxiliary position. These expansions have polynomial-time address predicates. For infinite linear progressions of rules, index the private positions by the progression parameter with distinct residue tags. Different rule families have disjoint tags. This ensures all required local choices can be made together.

## Lower bounds

In the absence of a common constant there is a fixed inconsistent conjunction by applying all relations to the same repeated variable. Trigger it exactly when a given finite-witness PQ instance is satisfiable. Cantone's bounded hardness construction gives coNEXPTIME-hardness. An empty relation alone works as well.

For EXPSPACE take a deterministic exponential-space decider with a unique accepting sink after cleanup. Configurations have exponential-length addresses and one-step legality is polynomial-time in their length. Impose implications along edges, pin the start true and the accepting sink false. This is feasible exactly for nonacceptance. Equality works in place of implication since in a partial functional graph the basin of a sink is closed in both directions along every edge. Use closure of deterministic space under complement.

For 2EXPTIME use the [alternating space theorem of Chandra, Kozen and Stockmeyer](https://research.ibm.com/publications/alternation) with exponential space. Use a halting alternating decider with binary branching. Seed accepting terminals, use implications from each accepting child to an existential parent and a two-antecedent implication from both children to a universal parent. The least closure is precisely the configurations with finite accepting proof trees. Pin the start false and again take complements. The dual case flips colors.

For nondeterministic double exponential time use a tableau of a machine with doubly exponential time bound. Row and column numbers have exponential length. A fixed local alphabet, one-hot clauses, initial and final tests and constant windows give bounded-width clauses whose incidence is decidable in polynomial time in the address length. Record a chosen move at each head so adjacent windows refer to the same choice. A fixed splitting of long clauses into width three uses private addresses per window. Padding shorter clauses by repetitions is harmless. The address construction above and the Boolean definitions implement the tableau. No expanded tableau is part of the reduction output.

Finally take a deterministic universal two-counter machine starting on an encoded input, with counters cleared before entering its terminal state. Use the standard two-counter universality theorem. Encode a configuration by $`Qt+q`$ where $`Q`$ exceeds the state codes $`q`$, $`t=2^a3^b`$, and $`a,b`$ are the counters. Impose transitions for **all** positive $`t`$. Multiplication by two or three, exact division on the divisible branch, and testing the other residue classes on a zero branch require only finitely many linear progressions. Extraneous prime factors are preserved and the graph is still partial functional. Pin the start true and the halt with $`t=1`$ false. The same implication or equality argument now tests nonhalting. In the last row implication is available from clauses. All parameters in these progressions are ordinary naturals. This proves the infinite lower bounds and completes the classification. $`\square`$
