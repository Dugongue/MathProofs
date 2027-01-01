# Sums with many representations

Let $S$ be a set of $s$ distinct letters in the integer box $[0,d]^n$, including zero. A word is a multiset of letters. Its **symbol** is the pair consisting of its size (grade) and vector sum. Write $e(I)$ for the sum. Add symbols by concatenation. Say $B$ divides $A$ if $A=B+C$ for some word symbol $C$.

A primitive relation consists of two different disjoint words of equal symbol with no nonempty proper subwords of equal symbol across the two sides. Cancelling common letters and splitting off minimal matches decomposes every equality into trivial matches and primitive relations. Join distinct letters appearing **on the same side** of any primitive relation of grade at most $r$. Let $\delta$ be the maximum degree. A letter can face arbitrarily many opponents, unlike in the [earlier graph](../SparseFactorGeometry/Collisions.md).

**Theorem.** A polynomial of degree at most $r\ge1$ in $m$ sparse polynomials supported on $S$ admits deterministic formal identity testing and nonzero point search in

$$
 f(m,r,\delta)\operatorname{poly}(s,n,d)
$$

field operations with an absolute polynomial exponent. The function can be taken polynomial in $1+\delta$ for fixed $m,r$. The graph and the bound need not be supplied. For point search allow an extension with more than $n(rd)^2$ elements. Rational bit costs are also polynomial in the input bit length with absolute exponent.

We prove the structural assertion here, then give the [learning algorithm](Learning.md) and the [optimization and witness proof](Optimization.md). For an example, take $v_i$ the indicator of the first $i$ places out of $M+1$, for $1\le i\le M$, together with their complements. The vectors $2v_i-\mathbf1$ are independent by taking adjacent differences. Equal sizes and sums therefore fix all within-pair count differences. After cancellation every equality matches whole complementary pairs, so the only primitive relations exchange one such pair for another. A common extra coordinate one forces added zero letters to cancel. For a factorization example include the zero vector in the initial support so no monomial stripping removes this coordinate. Tripling every coordinate preserves the argument after any two deletions. Here $\delta=1$ for $M,r\ge2$ while the degree counting opponents tends to infinity.

## Large classes

Fix an upper bound $D$ for $\delta$. Put $M_0=1$ and

$$
 M_t=\big(10(2r+1)(D+2)(M_{t-1}+1)\big)^{20r+20}.
$$

In increasing grades $t=1,\ldots,r$, mark a symbol $B$ if it has more than $M_t$ representations by words and has no marked proper divisor. Call a symbol free if no marked symbol divides it. Every free symbol of grade less than $t$ has at most $M_{t-1}$ representations. These concepts are used in the proof only.

**Choice lemma.** Given any more than $M_t$ representations of a marked $B$ of grade $t$, one can choose a representation $I$ avoiding up to $6r$ specified letters and their neighbors. One can simultaneously require that no nonempty proper part of $I$ have the symbol of a subword of a specified word $W$ of size at most $2r$.

Indeed all proper parts have free symbols. For the second requirement additionally forbid all letters of all representations of free subword symbols of $W$ of grades below $t$. This forbids at most $2^{2r}rM_{t-1}$ further letters. Fix one representation $I_0$. Those admitting a proper nonempty match with $I_0$ are obtained by splitting $I_0$ into two proper parts and representing each. There are at most $2^r M_{t-1}^2$ of these. Apart from $I_0$ every remaining representation forms a primitive relation with it and so has clique support. At most $(D+1)^r$ such words of size $t$ contain a given forbidden letter, by listing letters in its closed neighborhood. These exclusions total less than $M_t$.

**Divisibility lemma.** If a word $W$ of size at most $r$ has symbol $B+C$ for marked $B$, it contains an actual subword representing $B$.

Choose a representative $J$ of $C$ and apply the choice lemma to get $I$ for $B$, avoiding the letters of $J,W$ and their neighbors and forbidding proper matches with $W$. Decompose $I+J=W$ into primitive and trivial matches. No letter of $I$ cancels or occurs in a primitive side with a letter of $J$. Thus $I$ must match as a whole. In particular a primitive relation whose symbol has a marked divisor must itself have that marked symbol, since both sides contain a representing subword.

**Disjointness lemma.** For distinct marked symbols $B,B'$ of grades $t,t'$ with $t+t'\le r$, no representations $J,J'$ share a letter.

Suppose they share $a$. Choose $I$ for $B$ avoiding $J'$ and its neighbors and forbidding proper matches with $J'$. The symbol of $I+(J'-a)$ is also that of $(J-a)+J'$. By divisibility it contains a representation of $B'$. That subword must use some of $I$ by size. It cannot contain all of $I$ since $B'$ is distinct and has no marked proper divisor. Comparing the subword with $J'$ and decomposing into primitive and trivial matches forces a nonempty proper match from $I$ to $J'$, a contradiction.

All lemmas use relations only through grade $r$. For disjointness, pairs with greater combined grade will never contribute to a product truncated at $r$.

## Many more terms than dimensions

The complementary-pair example can have exponentially many letters in its dimension for each fixed $r$. Choose $M$ sign vectors in $\{-1,1\}^N$ admitting no nonzero integer dependence of coefficient norm $\ell_1$ at most $2r$. Such vectors exist with $N=O(r\log(2M))$. Indeed, sample the signs independently. For each fixed coefficient list, condition in each row on all but one sign having nonzero coefficient. At most one remaining sign works, giving probability at most $2^{-N}$ for the full dependence. At most $(2M+1)^{2r}$ lists arise by choosing signed indices or blanks. A union bound proves existence.

Use the vectors and their negatives, mapped to binary vectors by $x\mapsto(\mathbf1+x)/2$. A relation of grade through $r$ forces exactly the same within-pair count differences as before. To ensure separation from an adjoined zero even after stripping a monomial, append a common tag one to the paired letters **and include the zero vector itself** in the support. Triple every coordinate. Projecting away one or two axes preserves the tag and at least one copy of every sign coordinate. Thus the degree on the same side stays at most one while the full relation degree grows with $M$. One may scale the binary coordinates by any positive integer $d$. Taking $r$ to dominate the degrees of the coefficient tests for each $d$ gives examples with no near-linear term bound in affine dimension.
