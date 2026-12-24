# One fixed chain of binary solutions

A coloring is a function from the naturals to $`\{0,1\}`$. A progression rule imposes

```math
f(an+b)\longrightarrow f(cn+d)\qquad(n\ge0)
```

for fixed natural coefficients, with the usual Boolean implication. Allow individual pins and order colorings pointwise. Use the product topology.

**Theorem 1.** One fixed finite list of progression rules and pins has a linearly ordered solution space. By adding just two pins, one positive and one negative, its solution space realizes every effectively closed subset of Cantor space, with the lexicographic order. The order isomorphisms are computable homeomorphisms with computable inverses, uniformly in the enumeration of the excluded cylinders. The new pin addresses can even be successive powers of two in one fixed track.

**Theorem 2.** Among these two-pin sections there are countable compact spaces of every computable successor Cantor–Bendixson height. There is a fixed effective decoding of the sections into binary streams for which the loci of parameters with uncountable fibres are exactly the lightface analytic sets. With alternating stream questions on these loci one obtains every finite projective level.

The scalar-address requirement matters. In particular unused addresses must not create extra independent bits.

## Compiling an enumerable implication graph

Here is the representation fact used in both this construction and [the fixed order interpretation](Orders.md). Every computably enumerable graph of implications on bits $`X_i`$, with finitely many pins, has an exact presentation by finitely many progression rules and pins. Every auxiliary bit is a constant or a specified copy of an original bit. Hence the maps preserve the pointwise order in both directions.

Use tracks with addresses $`Qt+q`$ for positive $`t`$ and $`0\le q<Q`$, and pin the finitely many unused initial addresses. Equality is a pair of implications. Force one mask by

```math
M(1)=1,\qquad M(2t)=M(t),\qquad M(2t+1)=0\quad(t\ge1).
```

The last family is a pin along a progression, expressed by implication to a single pinned false bit. Require $`X(t)\to M(t)`$ on a primary track, so $`X(2^i)`$ is the original bit $`X_i`$ and all other positions are zero.

Represent a fixed list of natural registers by exponents of distinct fixed primes in $`t`$. Reserve two and three for the source and target indices, another prime for fuel. An instruction multiplying or dividing by a fixed rational with integral result, on fixed residue classes, is a finite union of paired progressions. This includes simultaneous register updates and zero tests. The cofactor prime to all register primes stays unchanged.

Construct readouts for each of the two indices. On a first track repeatedly strip the first available register prime other than two by equating the present bit to the bit at the quotient. When none remains, read the primary track. On a second track strip all except three, then on a further track repeatedly replace $`t`$ by $`2t/3`$ while divisible by three, then read the primary track. These recursions terminate by decreasing the integer during clearing and decreasing the exponent of three during transfer. For cofactor one the readouts are $`X_i,X_j`$. For larger cofactor both vanish.

Take a deterministic register program semideciding the enumerated edge $`(i,j)`$. A fixed number of registers suffices by the ordinary two-stack simulation of Turing tapes, using fixed-base push and pop by loops of increments, decrements and zero tests. Use one track per instruction label. An initial copying phase drains each input register into a work register and a temporary register, then restores it from the temporary register. Only the copies are modified by the subsequent simulation. These copying loops terminate from every label even on arbitrary scratch data. In the simulation decrease fuel on every nonterminal instruction. Give success priority over exhaustion. At success the bit equals the second readout, at failure or timeout the first. Elsewhere equate the bit with the deterministic successor bit. Every track value is therefore determined even for configurations which would never occur in a run.

For all initial positions with scratch registers zero and arbitrary input and fuel exponents require the first readout to imply the initial bit. A timeout imposes a tautology, while enough fuel imposes precisely the desired edge if enumerated. Larger cofactors impose no extra requirements. All used residue predicates have fixed moduli. Unused tracks are pinned by the same constant rule as for the mask. This proves the representation fact, including coordinatewise computability in both directions.

## Lexicographic thresholds

Take one variable for every internal binary split of Cantor space. The split at a finite string $`s`$ asks whether the stream is lexicographically at least $`s1 0^\infty`$. Order the thresholds by the corresponding dyadic rationals, and add sentinels at zero and one, pinned to one and zero respectively. Require a higher threshold to imply every lower one.

Every assignment is the threshold pattern of exactly one stream. Starting at the two sentinels, query the midpoint and retain the half with lower bit one and upper bit zero. Repeating gives the stream. At each finite depth monotonicity specifies all thresholds outside the retained cell. Every internal threshold occurs at a finite depth. Conversely comparing with $`s1 0^\infty`$ uses only $`|s|+1`$ bits. The two binary expansions at a dyadic rational have distinct patterns, since the split between them can take either value.

A forbidden prefix $`s`$ is excluded by a single implication from its lower boundary to its upper boundary. Thus any enumeration of forbidden cylinders gives a computably enumerable graph. Its assignments form a chain, uniformly homeomorphic to the closed class.

Use as one fixed class

```math
\{1^\infty\}\ \cup\ \bigcup_{e\ge0}1^e0\, C_e ,
```

where $`C_e`$ ranges over the effectively closed classes, given by enumerated forbidden prefixes. The complement is effectively open by prefixing the exclusions. The lower and upper boundaries of the cylinders $`1^e0`$ are the successive thresholds $`1-2^{-e}`$ and $`1-2^{-e-1}`$. Number these thresholds in order on the even indices and use the odd indices for all remaining thresholds including the upper sentinel. To obtain successive powers, impose on a new track $`Y(2^e)=X(2^{2e})`$ by the following register transfer.

On the new track move each factor two into two factors three by $`t\mapsto9t/2`$ while even, then convert threes back to twos on a separate track and read $`X`$. The two stages use equalities on all positions and terminate by descent of the source exponent of each stage. No mask is required on these two tracks since even the extra positions are determined copies. Now pin $`Y(2^e)=1`$, $`Y(2^{e+1})=0`$. Exactly the specified cylinder survives. Remove its fixed prefix in the decoder. This proves Theorem 1.

## Heights

Let a computable well-order have type $`\alpha`$. Use the empty node and all finite strictly decreasing strings of elements, permitting every next element with an arbitrary additional natural tag. Code each successive pair by $`0^m1`$ for its natural pairing index $`m`$, and pad a finite string by zeros forever. The resulting binary class is effectively closed. Invalid completed blocks are detected in finite time, and there is no infinite descent. Hence every point is a finite node with zero padding.

Give the root rank $`\alpha`$ and any nonempty node the order type below its last element. After $`\beta`$ Cantor–Bendixson derivatives exactly the nodes of rank at least $`\beta`$ remain. This follows by induction. At a successor stage a node of rank exactly $`\beta`$ has no remaining strict extension, whereas one of larger rank admits extensions of rank at least $`\beta`$ with arbitrarily long initial zero runs by varying the next tag. Limits take intersections. Thus the first empty derivative is $`\alpha+1`$. The two-pin realization preserves each derivative.

## Hidden bits and uncountable fibres

Strip the section prefix by the threshold decoder and observe the even bits $`x`$ of the resulting binary stream. The odd bits form an unobserved stream $`t`$. This is one uniform decoding rule on the sections. Equivalently on the global chain away from the single all-ones stream, remove the initial run of ones and the first zero before reading the even bits.

For any lightface analytic $`A`$ write $`x\in A`$ as the existence of a Baire sequence $`y`$ through a recursive tree on pairs of prefixes of $`x,y`$. Read $`t`$ in blocks $`0^{y_i}1b_i`$, where $`b_i`$ is an arbitrary decoration. At each completed block require the corresponding pair of prefixes to pass the tree test. This specifies an effectively closed class of interleavings. A witness $`y`$ gives continuum many completions by varying the decorations. If no witness exists, only finitely many blocks can be complete in any one stream, leaving a tail of zeros or an unfinished block. There are at most countably many such streams. One may add, under a separate hidden tag, an always available convergent sequence with its limit, making every small fibre countably infinite.

Conversely the fibre of a closed binary class at $`x`$ is closed, with exclusions enumerable relative to $`x`$. It is uncountable exactly when it admits a perfect subsystem, witnessed by a system of compatible prefixes splitting into two incompatible extensions at each node. This is an analytic condition. Hence the analytic loci are exact. A mere projection onto a fixed subset of the original chain coordinates would be inadequate. Its fibres are convex in the chain and at most countably many contain two distinct points, since every such fibre uses a separate separating binary coordinate.

Split the visible stream into $`k`$ streams by interleaving. Apply alternating real quantifiers to the assertion of an uncountable fibre when the last visible quantifier is universal, and to countability when it is existential. The resulting section-index problems are complete at projective level $`k+1`$ with polarity given by the initial quantifier. For hardness put a projective definition into alternating real normal form and use its last analytic or coanalytic predicate as just constructed. For the upper bound use the perfect-subsystem test. With no visible quantifier the two cases give analytic and coanalytic completeness directly, using loci constant in $`x`$.

In particular fullness of the uncountable-fibre locus is $`\Pi^1_2`$-complete. Inclusion and equality of two such loci are also $`\Pi^1_2`$-complete, since an analytic witness on one side must admit a witness on the other, and fullness compares with the whole space. $`\square`$
