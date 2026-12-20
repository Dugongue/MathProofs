# A sparse construction for the odd-degree small tangent space conjecture

**Theorem.** Fix $t\ge2$. In every characteristic, for $n\ge 2^{100t}$, a general divided-power form $F$ of degree $2t+1$ in $n$ variables is compressed and satisfies
$$
 \dim (S/I_F^2)_j=
 \begin{cases}
 \binom{n+j-1}{j}&0\le j\le 2t+1,\\
 n & j=2t+2,\\
 0 & j\ge 2t+3.
 \end{cases}
$$
Here $S$ is a polynomial ring on $n$ variables acting by contraction and $I_F$ is the apolar ideal. General means on a nonempty Zariski open set over the algebraic closure. The construction itself uses only zero and one and a single support works simultaneously over every field.

This gives the large-dimension range for each fixed higher odd degree in the Iarrobino–Kanev conjecture as stated in [R. Szafarczyk, *New elementary components of the Gorenstein locus of the Hilbert scheme of points*, §1](https://arxiv.org/abs/2206.03732). The dimension threshold here is deliberately coarse. The proof uses a sparse packing of multisets. An exchange in the packing becomes a binomial relation. Multiplying two such relations controls the entire degree $2t+2$ quotient. Multiplicities in multisets matter even over fields of characteristic zero.

## 1. The finite conditions

Identify monomials with multisets of letters from $[n]$, writing juxtaposition for multiset sum and divisibility for inclusion with multiplicity. A word is unordered. Write $s=t+1$ and $d=2t+1$. A block is a word of length $d$. Take a family $\mathcal B$ of distinct blocks satisfying the following.

1. No two blocks share a word of length $s$.
2. Given any word $P$ of length $t$ and any **set** $D$ of at most $4s$ letters containing the support of $P$, there is a block $PA$ where $A$ consists of $s$ distinct letters outside $D$. Every word of length $s$ using at least one letter of $A$ and otherwise only letters of $A$ or $D$ that occurs in a block occurs in $PA$ itself. Call $A$ fresh for $(P,D)$.
3. For each letter $e$, all blocks avoiding $e$ are connected by steps sharing a word of length $t$, staying among blocks avoiding $e$.

In the second condition the other letters may be repeated arbitrarily. In §4 we prove the conditions simultaneously. In particular each $P$ occurs, even after forbidding a letter outside it.

Define the linear functional $F$ on $S_d$ by giving the blocks value one and every other monomial value zero. A word of length $s$ is good if it occurs in a block and bad otherwise. A good $A$ has a unique partner $P$ of length $t$ such that $AP$ is a block. Its contraction is exactly the dual basis vector indexed by $P$. Thus $S_s\to S_t^*$ is onto. No element of degree at most $t$ other than zero annihilates $F$, by transposing and multiplying lower-degree operators up to degree $t$. This proves compression, meaning maximal ranks of all the contraction maps.

Write $K=(I_F)_s$. It contains every bad word and every difference of two good words with the same partner. Write $\equiv$ for equality in degree $2s$ modulo the span $K^2$ of products of pairs of elements of $K$. In particular
$$
 AB\equiv A'B \ \text{if }A-A'\in K,\ B\in K,
 \qquad
 AB\equiv A'B+AB'-A'B' \ \text{if } A-A',B-B'\in K.
 \tag{1}
$$
A relation in $K$ alone does not permit a substitution modulo $K^2$.

## 2. Eliminating words

**Exchange lemma.** Let $P$ have length $t$ and $B$ length $s$, with $P$ not dividing $B$. If $A$ is fresh for a set containing the supports of $P,B$, then $AB\equiv0$. The same conclusion holds for any $A$ with partner $P$ if $B$ is bad.

**Proof.** In the last situation replace $A$ by a fresh word using (1). Choose a letter $b$ whose multiplicity in $B$ exceeds that in $P$. Pick $a$ in $A$. Split the same product into
$$
                  C=(A/a)b,\qquad D'=(B/b)a .
$$
The second word is bad. It uses a fresh letter, but $B/b$ cannot equal $P$, and it uses no letters of $A$. Thus $D'$ does not divide $PA$. If $b$ is absent from $P$, the first word is bad too and we are done. Otherwise $C$ has partner $P'=(P/b)a$. Now $P'$ does not divide $D'$ and the multiplicity excess of $b$ persists, with one fewer copy in the partner. Replace $C$ by a fresh completion of $P'$ relative to the supports of $P',D'$ using the bad factor $D'$. Repeating with the same $b$ terminates. $\square$

If neither of two good words $A,B$ contains the other's partner $P,Q$ respectively, then $AB\equiv0$. Choose $A'$ fresh for $P$ relative to the supports of $P,Q,B$ and $B'$ fresh for $Q$ relative to $Q,A,A'$. The exchange lemma kills all three terms on the right in (1), since $A'$ avoids $Q$. It follows that **every word of length $2s$ containing no block vanishes**. Indeed split into two words of length $s$ and use the preceding argument or the bad-factor part of the lemma.

## 3. All surviving classes

A word of length $2s$ contains at most one distinct block since two such blocks would share at least $2s-2\ge s$ letters with multiplicities. For fixed $e$, first consider $Ee$ for blocks $E$ avoiding $e$. We claim these all give the same class $V_e$.

For a step sharing $P$ write $E=PA$, $B=Pe$. If $B$ is bad, the class of $AB$ is independent of the completion $A$ by (1). If $B$ is good with partner $Q$, then $Q$ cannot divide $A$, since that would give a second block $BQ$ containing $e$. Take one fresh completion $A'$ of $P$ avoiding $Q$ and $e$. Replace $B$ by a fresh completion $B'$ of $Q$ relative to $Q,A,A'$ in the two-difference identity (1). The exchange lemma kills $AB'$ and $A'B'$. Thus again $AB\equiv A'B$, and the same $A'$ works at the other end of the step. Connectivity proves the claim.

If $e$ occurs $m$ times in a block $E$, then
$$
                           Ee\equiv(m+1)V_e .
$$
For $m>0$ split $Ee=AB$ so both halves of length $s$ contain $e$. They are both good as each divides $E$, with partners $P=B/e$ and $Q=A/e$. Replace them in (1) by fresh completions $A',B'$ as in §2, avoiding $e$ as well. The forbidden sets have size at most $4s$. The term $A'B'$ vanishes. The terms $A'B$ and $AB'$ are $e$ times blocks with smaller multiplicities of $e$, namely those in $B/e$ and $A/e$. Their two coefficients from induction sum to $m+1$. This argument never divides by a multiplicity.

For each letter $e$ the functional $f\mapsto F(\partial f/\partial e)$ on degree $2s$ kills $K^2$ by the product rule. On $V_{e'}$ it gives the Kronecker delta, by uniqueness of the block and the choice avoiding $e'$. Thus the quotient has dimension exactly $n$.

To kill $V_e f$ for any letter $f$, choose a squarefree word $P$ of length $t$ avoiding $e,f$ for which $Pe$ is bad. First complete any word of length $t$ avoiding $e,f$ by a fresh word avoiding both, and take $P$ inside this fresh word. Next choose a fresh completion $A$ for $P$ relative to $P,e,f$. For any length $t$ subword $Q$ of $A$ the word $Qf$ is bad. Hence $PAef$ contains the two disjoint bad factors $Pe,Qf$, giving the desired vanishing in degree $2s+1$. This proves all higher vanishings. On the open set of compressed forms the kernel $K$ varies regularly on charts, and the product ranks and independence of the displayed derivative functionals are open minor conditions. This proves the generic assertion subject to the finite conditions.

## 4. Existence of the packing

Here are details with explicit margins. Set $n\ge2^{100t}$. Select each multiset of size $d$ independently with probability
$$
                  p=s!\,n^{-s+1/4}.
$$
Delete every selected block sharing a length $s$ word with any other selected block. We bound the cost of this deletion and of the extra restrictions in condition 2. Write $L=60t$. All counts below are over the original selected family unless specified otherwise.

For any fixed word of length $s$ the expected number of selected extensions is
$$
 p\binom{n+t-1}t\le 2s n^{-3/4}.
$$
For a word of length $t$ the analogous upper bound is $2n^{1/4}$. These follow by bounding the rising factorials using $\exp(s^2/n)<2$.

**Few deletions through each word.** Call distinct blocks conflicting when they share a length $s$ word. For a fixed block the expected number of selected neighbors is at most $2^d\cdot 2s n^{-3/4}\le n^{-2/3}$. The probability any block has at least $L$ selected neighbors is at most $n^d n^{-2L/3}$ by counting lists of distinct neighbors. For fixed $P$ of length $t$, the expected number of ordered selected conflicting pairs with first member containing $P$ is at most $2 n^{1/4}n^{-2/3}\le n^{-1/3}$. The probability that for some $P$ there are $L$ such pairs with all $2L$ blocks distinct is at most $n^t n^{-L/3}$, since selection is independent on disjoint lists of blocks. Outside these events, for each $P$ at most $2L(L+1)$ selected blocks through $P$ are deleted. Indeed the endpoints of a maximal matching of the indicated pairs meet every such pair, and their closed neighborhoods contain every deleted first member.

**Freshness.** Fix $P,D$ from condition 2. Candidate blocks $PA$ with $A$ squarefree outside $D$ have expected selected count at least
$$
                p\binom{n-4s}s\ge n^{1/4}/2.
$$
The chance of fewer than $n^{1/4}/4$ is at most $\exp(-n^{1/4}/16)$ by the binomial lower tail bound.

For fixed $PA$ the expected number of other selected blocks spoiling freshness is at most $2^{6s}\cdot 2s n^{-3/4}\le n^{-3/5}$, since this counts even all length $s$ multisets on the at most $5s$ letters. The expected number of ordered pairs of selected candidate and distinct selected spoiler is thus at most $2n^{1/4}n^{-3/5}\le n^{-1/3}$. Again the chance of a matching of size $L$ is at most $n^{-L/3}$ for these $P,D$.

Among surviving candidates, distinct $A$ are disjoint since the common part already contains $P$. A spoiler meeting any such $A$ cannot itself be another surviving candidate, and can spoil at most $d$ of them. Hence in the absence of such a matching fewer than $dL$ survivors are spoiled. This leaves a fresh completion since $n^{1/4}/4>2L(L+1)+dL$. There are at most $n^{t+4s}$ choices of $P,D$ (encode a nonempty set by a padded list). The total probability bound for this step is at most
$$
 n^{t+4s}\big(\exp(-n^{1/4}/16)+n^{-L/3}\big).
$$

**Connectivity.** Fix $e$ and use as vertices the $N=\binom{n-1}t$ squarefree words of length $t$ avoiding $e$. A squarefree block avoiding $e$ joins all vertices contained in it. In any cut whose smaller side has $h$ vertices, at least $hN/4$ ordered pairs across the cut are disjoint. Indeed a fixed vertex meets at most $Nt^2/(n-1)$ others by a union bound. Each disjoint pair has at least $n/2$ choices of an additional letter giving a squarefree block avoiding $e$. A block accounts for at most $4^d$ ordered pairs. The expected number of selected crossing blocks is therefore at least
$$
          \frac{hNnp}{8\cdot4^d}
          \ \ge\ \frac{hs n^{1/4}}{16\cdot4^d}
          \ \ge\ h n^{1/8}.
$$
Here $N\ge n^t/(2t!)$. The probability of any cut for any $e$ having fewer than half this last lower bound is at most
$$
             n\sum_{h\ge1} n^{th}\exp(-h n^{1/8}/8).
$$
After deletion at most $2hL(L+1)$ crossing blocks are lost, since each contains a vertex of the smaller side. Thus a crossing remains. The sum of all displayed failure probabilities is less than one. For instance each of the two deletion bounds is below $1/10$, each freshness term after the union bound is below $1/10$, and the last geometric sum is below $1/10$ under $n\ge2^{100t}$ and $t\ge2$.

Fix a resulting family. To include an arbitrary surviving block avoiding $e$, choose any length $t$ subword $P$ in it. Use freshness to join it through $P$ to a block avoiding $e$ with a squarefree length $t$ subword. This attaches it to the connected system just proved. The argument works also when $P$ has repetitions. This gives condition 3 and completes the proof. $\square$

