# Unbounded outputs of polynomial growth in the digit length

The [automatic classification](Classification.md) extends to fixed finite-dimensional rational linear representations whose output grows at most polynomially in the **number of digits**. This includes sums of digits and counts of fixed patterns, as well as every finite automaton with integer outputs.

Fix a base $b\ge2$ and arity $d$. Use the shortest simultaneous digit expansion of a tuple of natural numbers, most significant columns first, with zero represented by a single zero column. For a word $w=w_1\cdots w_m$ of columns write $A_w=A_{w_1}\cdots A_{w_m}$. Assume

$$
h(w)=\lambda A_w\gamma\in\mathbb N,\qquad
h(w)\le C(m+1)^a
$$

on canonical words, with fixed rational matrices and vectors and fixed positive integer constants $C,a$. Regard $h$ also as a function of the tuple. This is the linear representation viewpoint familiar from [regular sequences](https://www.cambridge.org/core/books/abs/automatic-sequences/kregular-sequences/474383BEAD7CF7CFFC5C406CDE05D1FF).

**Theorem.** If $h$ is unbounded, $\#\mathsf P$ is closed under $h$ if and only if $\mathsf{PP}=\mathsf{UP}$. If it is bounded, $h$ is automatic and the [finite-range classification](Classification.md) applies.

## A short first crossing

Set $h$ to zero on noncanonical words, including the empty word. This preserves a linear representation by tensoring with the zero-one transition matrices of an automaton recognizing canonical words, with its start vector and accepting indicator. Thus the output bound holds for every word.

Choose suffixes $u_1,\ldots,u_s$ such that the columns $A_{u_i}\gamma$ form a basis of the span of all suffix columns, including the empty suffix. The identically zero case is immediate. The vector

$$
v(w)=(h(wu_1),\ldots,h(wu_s))
$$

determines $h(w)$ and every $v(wc)$ for a digit column $c$, by fixed rational linear combinations. Indeed the columns $\gamma$ and $A_c A_{u_i}\gamma$ lie in the span. If $h$ is bounded there are finitely many such integer vectors. This gives a finite automaton on canonical words. Leading padding can be ignored by waiting for the first nonzero column and handling the all-zero tuple separately.

Now let $h$ be unbounded, and take a positive integer $T$. Among all words with $h(w)\ge T$, choose a shortest one and then the lexicographically first at that length. Order columns lexicographically by the ordinary digit order. Put $L=\max_i |u_i|$. Every prefix of length strictly less than $|w|-L$ has all signature entries below $T$ by minimality. Their signatures are distinct because deleting a segment between repeated signatures preserves the final answer. It follows that

$$
|w|\le T^s+L.
$$

The selected word is deterministically constructible in time polynomial in $T$. Up to the displayed length bound each signature has $s$ nonnegative integer entries bounded by $C(T^s+2L+1)^a$, giving polynomially many possible signatures. At each length retain the least word for each reachable signature, extend by each digit column and keep the least representative again. Equal signatures have identical futures. Stop at the first length with an output at least $T$ and choose the least qualifying word. This proves the construction without enumerating all words of that length.

## Two tests for an exact count

For any two $\#\mathsf P$ counts $F,G$ use widths padded to $n$ with both counts strictly below $R=2^n$. Choose $T$ one above the polynomial bound on $h$ for all tuples in $[0,R)^d$, using for instance $T=C(n+2)^a+1$. The first crossing word gives a tuple $z$ with some $z_i\ge R$. Its length and $H=h(z)$ are polynomial in $n$.

For every $1\le t\le R$, decreasing that coordinate gives a shorter canonical word or a lexicographically earlier word of the same length. Hence

$$
h(z-te_i)<T\le H.
$$

Under closure apply the counting machine to the two tuples $z\pm(F-G)e_i$. Their coordinates are counts because $z_i+(F-G)=(z_i-R)+F+(R-G)$, and likewise with $F,G$ exchanged. The term $R-G$ counts the complement of the padded witness predicate. For each of the two resulting machines guess $H$ accepting paths in strictly increasing order.

When $F=G$ both lists are complete and unique. Otherwise one of the two counts is below $T$, so no joint certificate exists, regardless of how large the other count is. This gives equality of arbitrary counts in $\mathsf{UP}$ and therefore $\mathsf{PP}=\mathsf{UP}$ by guessing the exact count. Conversely, that collapse supplies unique exact-count certificates as in the [classification proof](Classification.md). Evaluate the representation on the certified tuple and guess an index below its output. Fixed rational matrices can be multiplied exactly in polynomial bit complexity, since after clearing a common denominator the bit lengths grow at most linearly in the word length.
