# The odd-degree small tangent space condition above a polynomial dimension threshold

**Theorem.** Let $t\ge2$, $s=t+1$ and $n\ge(256t)^8$. In every characteristic the general divided-power form $F$ of degree $d=2t+1$ in $n$ variables is compressed and its apolar ideal $I_F$ in the polynomial ring $S$ satisfies
$$
 \dim(S/I_F^2)_j=
 \begin{cases}
 \binom{n+j-1}{j},&0\le j\le 2t+1,\\
 n,&j=2t+2,\\
 0,&j\ge2t+3.
 \end{cases}
$$
Here general refers to a nonempty Zariski open set over the algebraic closure. A single example with coefficients zero and one works over all fields. The conjecture in question is the odd-degree small tangent space condition discussed in [R. Szafarczyk, *New elementary components of the Gorenstein locus of the Hilbert scheme of points*, §1](https://arxiv.org/abs/2206.03732). This theorem treats the indicated dimension range.

The key is to allow a monomial of degree $s$ to have several partners under contraction. Its image can be represented by a **sum** of monomials with unique partners. Each replacement can be chosen to work against a small prescribed list of other monomials. This avoids requiring all the degree-$s$ submonomials of a large support to be unique at once.

## 1. Local conditions on a family of blocks

A word is a multiset of letters from $[n]$, identified with a monomial in $S$. Juxtaposition adds multisets, and division removes occurrences. A block is a word of length $d$. Given a family $\mathcal B$ of distinct blocks, define for each word $A$ of length $s$
$$
 \mathcal P(A)=\{P:|P|=t,\ AP\in\mathcal B\}.
$$
A word of length $s$ is bad if this set is empty and clean if the set is a singleton. A block $E$ is safe for $e$ if it avoids $e$ and the only block dividing $Ee$ is $E$. Write $L=32t$.

We will use three conditions.

1. Every word of length $s$ has at most $L$ partners.
2. Given a word $P$ of length $t$, a set $D$ of at most $4Ls$ letters containing its support, a list of at most $L+1$ words $B$ of length $s$ supported on $D$ with $P\nmid B$, and a designated $b\in D$ for each $B$ whose multiplicity is larger in $B$ than in $P$, one can choose a squarefree $X$ of length $s$ avoiding $D$ and a letter $a\in X$ such that
   * $\mathcal P(X)=\{P\}$,
   * for each listed pair $(B,b)$, $(B/b)a$ is bad, and $(X/a)b$ is bad if $b\nmid P$, or clean with partner $(P/b)a$ otherwise.

   One may additionally prescribe one letter $f$ in $D$ outside $P$ and require $(X/a)f$ to be bad. The list can be empty.
3. For every $e$, the squarefree blocks safe for $e$ cover all squarefree words of length $t$ avoiding $e$, and are connected by steps sharing a length-$t$ word.

The proof of existence occupies §§4–5. Define $F$ as the linear functional on $S_d$ equal to one on the blocks and zero elsewhere. The map $S_s\to S_t^*$ sends $A$ to the sum of the dual vectors for $\mathcal P(A)$. Condition 2 supplies every dual basis vector. By transposition the degree-$t$ contraction is injective, and so are all lower contractions by multiplying to degree $t$. This proves compression. Let $K=(I_F)_s$ be the kernel in degree $s$. Write $\equiv$ for equality in $S_{2s}$ modulo the span of products $K^2$. Whenever $A-A',B-B'\in K$ we have
$$
 AB\equiv A'B+AB'-A'B'. \tag{1}
$$
A replacement with only one factor changes no class if the other factor belongs to $K$.

## 2. Simultaneous exchanges

**Exchange.** Every listed $B$ in condition 2 satisfies $XB\equiv0$ for the chosen $X$. Indeed
$$
 XB=((X/a)b)((B/b)a).
$$
The second factor is bad. If $b$ is absent from $P$ the first is bad too. Otherwise the first is clean with partner $P'=(P/b)a$. This partner does not divide $B'=(B/b)a$ since $P$ does not divide $B$. The multiplicity excess of $b$ persists. Replace the first factor by a completion from condition 2 for $P'$ with the single test $(B',b)$. This is valid since $B'$ is bad. The multiplicity of $b$ in the partner has decreased by one. Induction gives the exchange.

For an arbitrary word $AB$ with $|A|=|B|=s$, replace $A$ and $B$ in (1) by
$$
 A'=\sum_{P\in\mathcal P(A)}X_P,\qquad
 B'=\sum_{Q\in\mathcal P(B)}Y_Q.
$$
Choose each $X_P$ by condition 2 avoiding $A,B,P$ and the supports of all partners of $B$. If $P\nmid B$, list $B$ for the exchange. Then choose $Y_Q$ avoiding $A,B,Q$, all the $X_P$, and all partners of $A$. List every $X_P$ and, if $Q\nmid A$, also $A$. Here $Q\nmid X_P$ because $X_P$ avoids $Q$. The list has at most $L+1$ entries. All forbidden sets have size at most $(2L+3)s\le4Ls$.

All the cross terms vanish by exchange. Thus
$$
 AB\equiv
 \sum_{\substack{P\in\mathcal P(A)\\P\mid B}} X_P B
 +
 \sum_{\substack{Q\in\mathcal P(B)\\Q\mid A}} A Y_Q.
 \tag{2}
$$

In either sum a surviving term has the form $XPe$ for a letter $e$, where $X$ is a clean completion of $P$, avoids $P,e$, and avoids the supports of all partners of $Pe$. The only block dividing $XPe$ is $XP$. Removing a letter of $Pe$ to get a block must leave partner $P$ since $X$ is clean. Removing a letter of $X$ would give a partner of $Pe$ supported in $X$, impossible. Call such a completion suitable for $(P,e)$. The number of letters to avoid to obtain it by condition 2 is at most $(L+1)s$. In particular a word of length $2s$ with no block divisor vanishes by (2).

## 3. Identifying the surviving classes

For safe blocks $E$ avoiding $e$, all $Ee$ represent the same class $V_e$. To see this first take two safe blocks sharing $P$ of length $t$. Write $E=AP$ and use (2) with $B=Pe$. In the first sum the only term comes from $P$ because $E$ is safe. In the second sum any term would give a block containing $e$, which is impossible. Thus $Ee\equiv X_P Pe$. We can choose the same $X_P$ at the two ends of the step by avoiding both old halves $A$, since $P$ needs no exchange test. The forbidden set still has size at most $(L+4)s$.

Condition 3 connects the safe squarefree blocks. An arbitrary safe block containing a length-$t$ word $P$ shares $P$ with a block $PX$ for a suitable squarefree completion avoiding $e$. The latter block is safe by the observation after (2), and contains a squarefree length-$t$ word inside $X$. This connects it to a safe squarefree block by condition 3. This proves the assertion for all safe blocks.

Suppose $W$ has length $2s$ with exactly one block divisor $W/e$. If $e$ occurs $h$ times in $W$, then
$$
 W\equiv h V_e .
$$
For $h=1$ this is precisely safety. For $h>1$ split $W=AB$ with $e$ present in both factors. In (2) the only terms are for $P=B/e$ and $Q=A/e$. Both resulting words have just one block divisor, with missing letter $e$. Their multiplicities of $e$ are its multiplicities in $B$ and $A$ respectively. Induction proves the formula, including in positive characteristic. Applying (2) once more shows that **all** classes lie in the span of the $V_e$, even for words with several block divisors.

The functionals $f\mapsto F(\partial f/\partial e)$ annihilate $K^2$ by the product rule. They pair with the $V_e$ as the identity matrix, since a safe representative has just one block divisor and the added letter occurs once. Thus the dimension is exactly $n$.

For two letters $e,f$ choose any $P_0$ of length $t$ avoiding them. Apply condition 2 with $e,f$ forbidden and extra test letter $e$. Taking $P=X/a$ gives a squarefree word with $Pe$ bad. Next choose a suitable completion $Y$ for $(P,e)$ avoiding $f$ and with extra test letter $f$. Thus $(Y/b)f$ is bad for some $b\in Y$. Now $PY$ is safe for $e$ and $PYef$ contains the disjoint bad factors $Pe$ and $(Y/b)f$. Therefore $V_e f=0$ modulo the degree-$2s+1$ part of $I_F^2$. This works also when $f=e$. All higher degrees vanish as well. Full contraction rank in the middle degree, the product spans and independence of the derivative functionals are open rank conditions on a chart where the contraction has full rank. This proves the generic conclusion once the block family is constructed.

## 4. Simultaneous local choices in a random support

Set $\lambda=n^{3/8}$ and retain each multiset of size $d$ independently with probability $p=s!\lambda/n^s$. We assume $n\ge(256t)^8$. In particular $p<1$. The expected number of blocks through a fixed word of length $s$ is
$$
 p\binom{n+t-1}{t}\le 2s\lambda/n\le n^{-1/2}.
$$
Here the rising factorial correction is bounded by $\exp(t^2/n)<2$. By counting lists of distinct blocks, failure of condition 1 has probability at most $n^{s-L/2}$.

For each $P$ of length $t$ the candidate blocks are $PX$ with $X$ squarefree of size $s$ outside the support of $P$. Their expected number selected is between $\lambda/2$ and $\lambda$ since $\binom{n-t}s\ge n^s/(2s!)$. The binomial lower tail gives probability at most $\exp(-\lambda/16)$ of fewer than $M=\lfloor\lambda/4\rfloor$ selections. Conditional on at least $M$, the first $M$ in uniform random order form a sample without replacement from the candidates. Greedily keep disjoint $X$'s. At each step the conditional probability of an intersection with previously kept words is at most $2Ms^2/(n-t)\le n^{-1/4}$, by the union bound and because removing at most $M$ candidates loses less than half the population. The probability of at least $M/2$ rejections is at most $2^M n^{-M/8}$. Thus except with probability
$$
 n^t(\exp(-\lambda/16)+2^M n^{-M/8})
$$
every $P$ has a collection of at least $\lambda/10$ selected completions with pairwise disjoint $X$.

Fix the least letter of $X$ as $a$. Consider separately each of the following tests for a fixed $P$.

* Require $X$ clean.
* Fix $B,b$ as in condition 2 and consider only candidates disjoint from $B$ in the $X$ part. Require the two assertions for $(B,b)$.
* Fix $f$ outside $P$ and consider only $X$ avoiding $f$. Require $(X/a)f$ bad.

For a candidate, failure of a relevant test requires a **different** selected block containing one of at most two specified words of length $s$. Indeed $(B/b)a$ cannot divide $PX$ because $B/b\ne P$ and $B$ avoids $X$. The word $(X/a)b$ divides $PX$ exactly when $b\mid P$, and then its partner there is $(P/b)a$. Every tested word uses a letter of $X$.

For one fixed test count ordered pairs consisting of a selected candidate and a different selected block spoiling it. Their expected number is bounded by
$$
 \lambda\cdot 4s\lambda/n\le n^{-1/8}.
$$
The probability of $L$ such pairs with all $2L$ blocks distinct is at most $n^{-L/8}$ by independence, summing products over ordered lists. There are at most $n^{2t+3}$ tests including choices of $P$. Outside an event of probability at most $n^{2t+3-L/8}$ each test has a maximal matching with fewer than $L$ pairs. Its endpoints meet every offending pair.

In any collection of disjoint $X$ as above, each endpoint accounts for at most one candidate as first member and at most $d$ spoiled candidates as second member, since it must meet their disjoint $X$'s. Thus each test eliminates at most $2L(d+1)$ candidates. Avoiding $D$ costs at most $4Ls$ candidates by disjointness. The total number lost for any requested list, including cleanliness and the extra test, is at most
$$
 4Ls+(L+3)2L(d+1)<\lambda/10 .
$$
This gives condition 2 for all lists at once. In particular no independence between adaptively chosen tests is needed.

## 5. Connectivity after unsafe blocks are removed

Fix $e$. A squarefree block $E$ avoiding $e$ is unsafe precisely when a block $E'=Ee/x$ is selected for some $x\in E$. The expected number of such ordered pairs of selected blocks is at most
$$
 \frac{dn^d}{d!}p^2=\frac{d(s!)^2}{d!}n^{-1/4}\le n^{-1/8}.
$$
Here $(s!)^2\le d!$ for $t\ge2$. As before the probability of a matching of size $L$ for some $e$ is at most $n^{1-L/8}$. Each second member has at most $n$ potential first members, with $np\le n^{-t/2}$ by $s!\le n^{s/8}$. The probability any second member for any $e$ has eight or more selected predecessors is at most $n^{d+1-4t}$. In the absence of these events there are at most $J=9L$ unsafe selected squarefree blocks avoiding $e$. Indeed a maximal matching covers all pairs by its endpoints, and for this fixed $e$ the first and second vertex classes are disjoint.

We prove that the selected squarefree blocks avoiding $e$ remain connected on the squarefree $t$-sets even after arbitrary deletion of $J$ blocks. Write
$$
 N=\binom{n-1}t,\qquad D=\binom{n-1}d,\qquad q=\binom dt,\qquad
 R=\binom{n-1-t}s .
$$
Thus $Dq=NR$ and $pR\ge\lambda/2$. A block joins all the $q$ vertices contained in it, with the $N$ vertices being the $t$-sets avoiding $e$.

For a block $E$, let $L_E$ be the orthogonal projection on real functions on the $N$ vertices that subtracts the mean on the $q$ vertices of $E$ and sets all other coordinates to zero. For uniformly random $E$ and every mean-zero $g$ we have
$$
 \mathbb E \|L_Eg\|^2\ge\frac{q}{4N}\|g\|^2.
 \tag{3}
$$
To see this, given $E$ choose two uniformly random ordered disjoint $t$-subsets $A,B$ of $E$. Both marginals are uniform there. The conditional mean of $(g(A)-g(B))^2$ is at most four times the variance on $E$ by subtracting the mean. Unconditionally this gives a uniform ordered disjoint pair in the whole ground set avoiding $e$. For two independent uniform vertices the expected square difference is $2\|g\|^2/N$. Pairs meeting one another contribute at most $4t^2\|g\|^2/((n-1)N)$ to this expectation, using $(u-v)^2\le2u^2+2v^2$ and the uniform bound $t^2/(n-1)$ on the probability of meeting a fixed vertex. Conditioning on disjointness therefore gives at least $\|g\|^2/N$, proving (3).

Expose $a$ distinct blocks in uniform order without replacement. Let $H$ be the space of mean-zero functions constant on each block already exposed. The next block cuts its dimension by the rank of $L_E|_H$, at least $\sum_i\|L_Eg_i\|^2$ for any orthonormal basis of $H$ because the singular values are at most one. Every previously exposed block gives zero on $H$. Thus sampling from the remaining blocks only increases the average bound (3) for this basis. The expected final dimension is at most
$$
 N\left(1-\frac q{4N}\right)^a\le N\exp(-aq/(4N)).
$$
Disconnection would leave positive dimension, so this bounds its probability.

The number $m$ of selected blocks in this sample is binomial with mean $pD$. Except with probability at most $\exp(-pD/8)$ it is at least $pD/2$. Conditional on such $m$, order them uniformly. After dropping any prescribed $J$ indices the remaining list is still uniform without replacement and has length at least $pD/4$ because $N\ge q$ and $\lambda/8\ge J$. Thus the failure probability for any deletion, summed over all $e$, is at most
$$
 n\exp(-pD/8)+n^{1+dJ+t}\exp(-\lambda/32).
$$
Here $D^J\le n^{dJ}$ bounds the number of index choices, and $pDq/N=pR\ge\lambda/2$. Robust connectivity implies coverage since $N>1$. Removing the unsafe blocks now gives condition 3.

All stated failure probabilities sum to less than one. For explicit margins, $1+dJ+t\le 800t^2$ and $\lambda\ge 10^5 t^2\ln n$ under $n\ge(256t)^8$, by monotonicity of $n^{3/8}/\ln n$ and evaluation at the endpoint. Also $pD\ge\lambda/2$ and $2^M n^{-M/8}\le n^{-M/10}$ since $n\ge 2^{72}$. Each displayed union bound is then less than $1/10$. A single support satisfies all three conditions, completing the proof. $\square$

