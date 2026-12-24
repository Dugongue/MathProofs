# How many infinite colorings are there?

Color the addresses in a fixed finite power of the natural numbers with two colors. The dimension may be chosen once sufficiently large. Use a finite list of rules imposing pins, equality or implication on addresses given by linear equations and inequalities in natural parameters. A rule applies at every parameter tuple satisfying its conditions. All addresses count, including auxiliary ones. For the implication column, even scalar addresses with linear progression rules suffice.

**Theorem.** On satisfiable instances the following complexities hold under computable many-one reductions. The hardness constructions always have a coloring.

| Question | Equality and pins | Implication and pins |
| --- | --- | --- |
| Finitely many colorings | $`\Sigma^0_3`$-complete | $`\Sigma^0_3`$-complete |
| Uncountably many colorings | $`\Pi^0_3`$-complete | $`\Sigma^1_1`$-complete |
| At most countably many colorings | $`\Sigma^0_3`$-complete | $`\Pi^1_1`$-complete |
| Countably infinitely many colorings | impossible | $`\Pi^1_1`$-complete |

The upper bounds also hold for computably enumerable lists of ground constraints, hence for rules indexed by prequadratic projections. The existence question alone for both libraries on unrestricted instances is $`\Pi^0_1`$-complete by [Colorings](Colorings.md). Here cardinality makes an additional distinction even under guaranteed existence.

## Realizing enumerable edges without adding choices

We first prove a representation lemma. For any computably enumerable directed graph on $`\mathbb N`$, the space of Boolean assignments satisfying the edge implications is effectively homeomorphic to the solution space of a finite linear rule list. The same is true with equality in place of implication. One may also prescribe pins at finitely many specified vertices. Homeomorphisms are for the product topology on binary sequences.

For tuple addresses use tracks identified by one coordinate, with a fixed number of further coordinates reserved for registers. Pin unused addresses to zero. A primary track contains the colors $`X(i)`$ at addresses whose unused fields are zero. On a finite list of auxiliary tracks keep the two original indices $`i,j`$, a fuel register $`k`$, and a fixed number of work registers. Simulate a deterministic register program semideciding the edge $`(i,j)`$, with the two inputs copied into work fields at initialization. A fixed universal register program suffices with the enumeration index supplied as an additional initial constant. Recall that a Turing tape can be stored as two stacks in a fixed base, using loops of increments, decrements and zero tests to implement multiplication and division with remainder by that base.

At an accepting configuration equate its bit to $`X(j)`$. At a failure or fuel exhaustion without success equate it to $`X(i)`$. Otherwise equate the bit to that of the next configuration with fuel decreased by one. These rules are linear. Every auxiliary address, even a malformed configuration, reaches a terminal in finitely many steps because fuel decreases. Arrange idle or invalid labels to be failures. At each initial configuration, for **every** fuel value, impose the edge relation from $`X(i)`$ to its bit. This is vacuous on failure and precisely the requested relation on success. Thus the auxiliary assignment exists uniquely and is computable coordinatewise from the primary assignment. Reading the primary track is the continuous computable inverse.

### Scalar implementation for implications

Equalities can now use pairs of implications. Encode finitely many tracks by $`Qt+q`$ for $`t\ge1`$, $`0\le q<Q`$, pinning the initial unused addresses. A mask track is forced by

```math
M(1)=1,\qquad M(2t)=M(t),\qquad M(2t+1)=0\quad(t\ge1).
```

Impose $`X(t)\to M(t)`$. Thus only the primary bits $`X(2^i)`$ can be free. Encode registers by exponents of distinct fixed primes in $`t`$, using two and three for the original indices. An increment, decrement, zero test and simultaneous fuel decrement use multiplication and exact division by fixed integers and tests of fixed residues. Each has a finite description by paired arithmetic progressions. The cofactor coprime to the register primes is unchanged throughout.

Construct total readout tracks for both indices. To read the first, strip all register primes except two by equating the current position to the one obtained by dividing by the first available such prime. When none remains equate to $`X`$ at the resulting position. For the second strip all except three, then on a new track repeatedly replace $`t`$ by $`2t/3`$ while three divides it, and read $`X`$ at the end. The clearing stages terminate by decreasing the integer, and the transfer stage by decreasing the exponent of three. The two readouts are determined everywhere. With cofactor one they equal $`X(2^i)`$ and $`X(2^j)`$. With larger cofactor they both vanish.

Start the simulation on all positions for which the scratch exponents are zero, with arbitrary indices and arbitrary fuel. A finite initialization program first copies each input exponent by draining it into a work register and a temporary register and then restoring it from the temporary register. This preliminary phase does not test fuel. Each loop drains its own source register and leads to a later phase, so even from arbitrary intermediate configurations it terminates. The enumeration index may be written by a finite sequence of increments. In the subsequent bounded simulation only the copies are modified. All terminal values are specified by the two readout tracks exactly as before. Impose the initial implications from the first readout. Larger cofactors impose no extra condition. The mask, readouts and every program track are uniquely determined once the primary power-of-two bits are given. This proves the scalar assertion.

## Cardinality

For every effective list of constraints the solution set is effectively closed in Cantor space. A finite prefix fails to extend exactly when some finite subset of the constraints already excludes it, by compactness. Having finitely many solutions is equivalent to the existence of a bound $`k`$ such that no two different extendible prefixes of the same length agree on their first $`k`$ bits. This has form $`\exists k\,\forall\text{ pairs}\,\exists\text{ finite exclusion}`$, hence is $`\Sigma^0_3`$.

For equality and pins each connected component lacking a pin gives one free bit, independently. There are either finitely many solutions or continuum many on a satisfiable instance. For hardness let $`W_e`$ be a computably enumerable set. Pin one vertex false and connect to it by equality precisely the vertices corresponding to members of $`W_e`$. By the representation lemma there are finitely many colorings exactly for cofinite $`W_e`$. Cofiniteness is $`\Sigma^0_3`$-complete. The implication lower bound follows also with scalar addresses, by replacing each edge by two directed ones.

In general an uncountable closed set of binary sequences contains a perfect subtree, and conversely. For an effective closed set the existence of such a subtree is $`\Sigma^1_1`$, by quantifying a system of extendible prefixes indexed by finite binary strings, splitting incompatibly at every step.

For the matching lower bound start from ill-foundedness of a recursive tree $`T`$ on finite strings of naturals, the standard $`\Sigma^1_1`$-complete problem. Decorate every symbol by an independent binary digit. Order the resulting tree by Kleene–Brouwer order, with extensions before their proper prefixes and siblings in the order $`2a+b`$ for symbol $`a`$ and bit $`b`$. Impose implications from every larger vertex to every smaller one. Use natural codes of nodes and pin nonnodes false by implications to one pinned false vertex. Solutions are precisely initial segments.

If $`T`$ is well founded, the decorated tree is well founded, and its order is a well-order. Indeed each subtree is the ordered sum of the child subtrees followed by its root. There are only countably many cuts. If $`T`$ has a branch, every binary decoration of it gives a cut consisting of the nodes strictly below every prefix of that decorated branch. Two decorations first differing at a position give different cuts. The prefix through that position on the smaller side lies below every prefix on the larger side and is excluded from its own cut. Thus there are continuum many cuts. Apply the representation lemma. The empty initial segment is always allowed.

Finally take the disjoint union of the order construction with a separate copy of the natural order carrying its initial-segment implications. This multiplies the number of choices by a countably infinite factor. Hence countably infinite cardinality is $`\Pi^1_1`$-hard, and the preceding upper bounds give membership. $`\square`$
## Effective choice

**Theorem.** Existence of a computable coloring is $`\Sigma^0_3`$-complete even on these guaranteed satisfiable instances. This holds already for equality with pins on tuple addresses and for implication with pins on scalar addresses.

**Proof.** Guess an index for a total binary function. Totality is $`\Pi^0_2`$, and a witnessed constraint violation using converged outputs is enumerable. This gives the upper bound.

Reduce cofiniteness of $`W_e`$. At stage $`s`$ let marker $`i\le s`$ be the $`i`$-th missing natural in the current finite enumeration, counting from zero. On first appearance or change give it a fresh vertex coded by $`(i,s)`$. While this assignment lasts, simulate the $`i`$-th partial computable function at that vertex, with increasing time allowance. If it returns a bit, force the opposite bit by an equality to the corresponding one of two pinned vertices. Each assigned vertex receives at most one demand, hence a coloring always exists. Use separate codes for the pins and never recycle a retired vertex.

If infinitely many naturals are missing, every marker eventually stabilizes. Each total computable binary function is contradicted on its own permanent vertex. If only $`h`$ naturals are missing, only the first $`h`$ markers have permanent vertices. A computable coloring exists by hardwiring their finitely many addresses and admissible bits. For any other vertex, inspect its stage of issue. If it was never assigned, give it zero. Otherwise simulate until retirement and respect any demand made before retirement. This terminates on every remaining vertex. The representation lemma preserves computable colorings in both directions. $`\square`$
