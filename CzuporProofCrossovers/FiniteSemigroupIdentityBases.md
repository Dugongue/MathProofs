# Finite identity bases in a binary Cayley-table format

Ábel Czupor proves that no partial recursive Boolean procedure, total on valid nonempty associative multiplication tables, decides whether the identities of the input semigroup follow from finitely many identities. The reduction constructs a table with a finite identity basis exactly when the associated blank-tape Turing machine does not halt. The cited release includes the Lean proof. The representation change and the word-evaluation observation below are proved in prose. [Czupor, Finite Identity Bases for Finite Semigroups](https://czupor.me/research/finite-semigroup-identity-bases/)

## Binary representation

**Corollary.** Let the table of an $n$-element semigroup on $\{0,\ldots,n-1\}$ be stored as $n$ one bits, a zero delimiter, and the $n^2$ entries in row-major order, each in $\lfloor\log_2 n\rfloor+1$ bits, least significant bit first. There is no partial recursive Boolean procedure, total on the encodings of all valid nonempty associative tables in this format, which correctly decides the finite identity basis property.

Indeed, from a valid multiplication table the displayed encoding is computable by traversing its entries and extracting each low-order bit. Extend the encoder to a total computable map on the ambient numeric representation by returning a fixed word on malformed records. Composing this encoder with the hypothesized procedure gives a partial recursive Boolean procedure defined and correct on all valid tables, contradicting Czupor’s theorem. The reduction requires no condition on what the proposed procedure does on malformed bit strings. [Encoding transfer in the formalization](https://github.com/AbelCz/finite-semigroup-identity-bases/blob/main/Proof/Problem455StandardDecision.lean#L37-L73)

## Coordinate word evaluation

For a finite monoid $M$, let $T_a$ be the zero-one transition matrix for right multiplication by $a$, with the current state indexing the row and the next state indexing the column. Then $T_{a_1}\cdots T_{a_\ell}=T_{a_1\cdots a_\ell}$, and its identity row gives the evaluated word. For a product of tester monoids, transition matrices for the same letter in different coordinates combine by Kronecker product. The mixed-product identity shows that the resulting word transition is the Kronecker product of the separate word transitions.

If $S$ is a submonoid of a product and projects onto each tester, an identity holds in $S$ exactly when it holds in each tester. One implication uses the surjectivity of each projection to lift each variable assignment. The other follows from equality in each coordinate for every assignment in $S$. This justifies coordinate evaluation for the subdirect tester monoid in Czupor's construction. The finite-basis conclusion uses Czupor's computation-rectangle argument. [Czupor’s proof](https://czupor.me/research/finite-semigroup-identity-bases/finite-semigroup-identity-bases.pdf)
