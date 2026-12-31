# How much does abstract unambiguity determine?

**Theorem.** There is one oracle $O$ relative to which all nine [profiles](README.md) occur for pairs $G',S'$ of abstract equivalence problems with $G'\le_m^p S'$. Each language and its complement have unique maximum certificates relative to $O$. Each problem admits polynomial-time composition of arbitrary polynomial-size monotone circuits of its instances into one instance. For every profile one can arrange $S'\notin\mathsf P^{O,G'}$. Equal profiles can also have identical languages. When $G'$ has exactly one polarity and $S'$ has neither, one can instead have $S'\le_{tt}^p G'$.

These are constructed languages. The theorem concerns relativizing deductions from these particular hypotheses. It neither assigns a profile to real tensors nor models their linear algebra, determinant maps or arithmetic identities.

## Blocks

Use finitely many independent tags of each of three sorts. A tag and a unary length $n\ge1$ index an atom. Two disjoint oracle sections of $2^n$ positions are labelled positive and negative. Exactly one section is populated. A positive section being populated means the atom is true.

| Sort | Number if positive | Number if negative |
|---|---|---|
| $U$ | 1 | 1 or 2 |
| $V$ | 1 or 2 | 1 |
| $W$ | 1 | 1 |

Reserve separate auxiliary oracle sections for each ordinary monotone circuit on positive $U$ atoms alone and for each such circuit on **negated** $V$ atoms alone, with constants allowed. A circuit of encoding length $m$ has $2^m$ positions. Put one hidden mark there if the circuit is true and none otherwise. All indices $n$ occur in unary, so a circuit using index $n$ has length at least $n$. No circuit in an auxiliary section may refer to the auxiliary tables, mixed sorts or $W$. Use disjoint self-delimiting formats with query lengths at least the parameter lengths and computable in polynomial time.

For a set of tags $T$ let $L_T$ evaluate monotone circuits on **positive** atoms of those tags. Reject malformed strings. Composition uses circuit substitution with sharing, replacing malformed leaves by false.

For membership in $M^O$, guess a sorted list of distinct marked positive positions from the distinct blocks used, with a single encoding including empty padding. Set precisely the atoms represented in this list true. Accept if the circuit accepts and score by the length of the list in positions. Every proposed assignment is dominated by the actual one. On yes inputs the complete list is the unique maximum and its length is at most twice the number of blocks. On no inputs no list works. For the complement use the dual monotone circuit with negative positions. Exchanging AND and OR and complementing constants computes the complement on complemented inputs. Invalid encodings are handled directly.

When $T$ omits $V$, guess the unique marks of any $W$ atoms, substitute their values and guess a single mark from the resulting pure $U$ auxiliary section. This gives UP relative to $O$. When $T$ omits $U$, the dual gives coUP.

## Simultaneous lower bounds

For each $U$ tag diagonalize against every clocked polynomial-time nondeterministic machine purporting to be unambiguous for its negative unary language. For each $V$ tag do the dual. Enumerate these requirements together with the deterministic requirements below. At each stage take an index $n$ above all previously frozen lengths, large enough for the inequalities below. Freeze all other relevant blocks through the clock bound, using default singleton marks as necessary. For the trial worlds fix all auxiliary positions through that bound identically whenever the underlying atom truth values agree. There are only finitely many such sections. Previously fixed sections cannot refer to the new block. One may increase the freezing bound to include the entire fresh block. At the end of the stage freeze the chosen world through this bound. This defines consistent oracle answers at all later stages.

For $U$, try every singleton negative position $x$. If any such world fails to have exactly one accepting path, retain it. Otherwise its accepting path must query $x$, or there is an immediate losing world for the machine. Indeed if the path avoids $x$, change the block to a singleton positive mark outside its queries. Previously true pure $U$ circuits remain true by monotonicity. Newly true circuits mentioning the block have length at least $n$ and their marks can all avoid the path, since $2^n$ exceeds the clock. No other auxiliary section changes. This preserves an accepting path on a false instance of the negative language.

Thus for each $x$ we have a path reading its own mark. Direct an edge from $x$ to any other negative position queried by this path. Outdegree is at most the clock $p(n)$, and $2^n-1>2p(n)$ for large $n$. A pair $x,y$ therefore exists with neither directed edge. Put both marks in the negative section. Neither accepting path changes and they are distinct, as the first reads $x$ and the second avoids it. The atom truth and every auxiliary entry are unchanged. This defeats unambiguity. For $V$ start with a singleton positive mark and reverse signs, using monotonicity in negated $V$ atoms.

It follows by the single-leaf reductions that $L_T$ has the positive polarity exactly when $V$ is absent, and the negative polarity exactly when $U$ is absent. For each nested pair of polarity sets, give the smaller language a tag of sort $U$ for a missing negative polarity, $V$ for a missing positive polarity and a common $W$ tag. Enlarge the tag set for the second language in the same fashion. Inclusion of alphabets gives a many-one reduction, sending malformed encodings to fixed false circuits.

To force deterministic separation give the second language a fresh $W'$ tag invisible to the first. On a fresh single-leaf input simulate the proposed deterministic machine with no mark yet visible in that block. The auxiliary and first-language answers are independent of it. Freeze all other blocks on which those answers depend, possible through the clock bound by unary encodings. Hide a singleton mark of the sign contradicting the output outside the path. Conversely equal profiles can simply use the same language.

## More precise one-sided examples

Take the first language on one $U$ tag alone or one $V$ tag alone. In the second allow both signs of that same tag as leaves. The latter language lacks both polarities by the leaf reductions. It truth-table reduces to the first by querying the underlying atoms. Both maximum proofs still work by treating signed leaves as distinct inputs and listing the marks making each literal true. Complementation uses the other sign.

One can independently destroy either or both **relative** polarities of the second language, now measured with both $O$ and the first language as oracles. Add a fresh $U'$ to destroy the relative negative polarity and a fresh $V'$ to destroy the relative positive polarity. Diagonalize as before on these tags, also enumerating the clocked machines with first-language access. Answers of the first language are independent of the new tags. The upper bounds for the remaining polarities substitute the base signed leaves by deterministic first-language queries, then use the corresponding pure auxiliary table. If both relative polarities remain, a separate $W'$ can still force deterministic separation as above. All constructions use distinct tags as needed, with countably many requirements interleaved.

Finally turn each language into an equivalence problem on objects $(C,b)$ with a string and a bit. Two objects agree exactly when their strings agree and either the bits agree or the common string is in the language. This is an equivalence relation with classes of size at most two. It is many-one equivalent to the original language by pairing $(C,0)$ with $(C,1)$ and, in reverse, using constants or the common string. All the stated closure and degree conclusions survive this conversion.
