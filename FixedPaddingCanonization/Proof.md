# A logspace canonical form for a four-generator word congruence

**Theorem.** There is a fixed residually finite monoid on four generators whose word congruence has a deterministic logspace canonical form. Its classes can include a CNF formula together with all of its satisfying assignments. The algorithm works without an oracle.

## Presentation

Use the alphabet consisting of the four letters 0, 1, < and >. For a valid binary CNF encoding x of length n, let an assignment w be a string of n bits, with variables indexed from 1 to n and unused bits ignored. One concrete encoding uses constant-width binary codes for the seven tokens [, ], +, -, 0, 1 and a terminator. A formula is a sequence of bracketed clauses. Each literal consists of a sign, the ordinary nonempty binary expansion of an index between 1 and n with no leading zero, and a terminator. Reject invalid syntax. Empty conjunctions and clauses have their usual Boolean meanings. Syntax, index bounds, and satisfaction of a supplied assignment can be checked with counters and repeated scans in deterministic logarithmic space.

Put $g(x)=1^n0x$. Define the two marked words

$$
A_x=\mathtt{<}\,0g(x)10\,0^{n+2}\,\mathtt{>},
\qquad
B_{x,w}=\mathtt{<}\,1g(x)10\,w\,\mathtt{>}.
$$

Let $M$ be the monoid presented by the four letters and all relations $B_{x,w}=A_x$ for valid $x$ and satisfying $w$. Write $uEv$ when $u$ and $v$ represent the same element of $M$. This is the fixed-exponent $d=1$ presentation. All words, including malformed inputs and the empty word, belong to its domain.

## Algorithm and proof

A block is an occurrence of < followed by zero or more binary letters followed by >. Distinct blocks are disjoint since their interiors have no delimiters. Define $C$ by replacing each block of the form $B_{x,w}$ with $A_x$ exactly when $w$ satisfies $x$. Copy everything else literally. Parsing is unambiguous because $g$ specifies the length of $x$ before the formula bits. For example, every satisfying assignment of the same formula yields the same output block, with no assignment appearing in that output.

Every replacement is a defining relation, so $C(u)Eu$. A defining move in either direction preserves the two delimiters of the affected block and changes only its binary interior. In every surrounding word the affected block has the same normalized value on either side, and all other blocks and literal gaps are unchanged. Thus $C$ is constant along every finite derivation of equality in $M$. Conversely, $C(u)=C(v)$ implies $uEv$ by the representative property and transitivity. Each replacement produces an anchor with initial payload bit 0, so another pass leaves the output fixed.

For input length $N$, a read-only input head, a write-only output tape, and a constant number of counters of $O(\log(N+2))$ bits suffice. Locate candidate blocks by offsets. Verify a witness before writing its replacement, rescanning the assignment for each literal, and rescan a literal gap or unchanged block to copy it. For a valid witness, rescan $x$ and emit the prescribed anchor. Each replacement increases length by exactly two letters, and the disjoint blocks number at most $N$. All scans have polynomial total running time. Hence $f=C$ is an FP complete invariant and $C$ is an FP canonical form in the sense of [Fortnow and Grochow, Definition 1.1](https://arxiv.org/pdf/0907.4775#page=2). On the binary alphabet use two bits per generator, re-encode the output on even-length inputs, and give each odd-length input a singleton class fixed by $C$. Even-length outputs remain even.

## Residual finiteness

The fiber of a normalized word is finite. Each of its anchor blocks can independently be an anchor or one of at most $2^n$ satisfying witness blocks for its own formula. Other blocks and literal gaps are fixed. For two distinct elements choose the word class $L$ of the first. This finite language has a finite syntactic monoid, for instance because it is recognized by a finite trie automaton with a sink. Words equal in $M$ have identical membership in $L$ in every left and right context, so the syntactic morphism factors through $M$. The empty contexts distinguish a word for the first element from a word for the second. The induced finite quotient therefore separates the pair.

The theorem establishes membership in CF(FP) for this particular word congruence. In a presentation that also admits unbounded exponents $d$, the padding $(n+2)^d$ prevents the same anchor-writing algorithm from having polynomially bounded output on all witnesses.
