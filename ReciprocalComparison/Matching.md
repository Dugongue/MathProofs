# Mutual first choices and unambiguous verification

We give an undirected form of polynomially bounded unique maximization. On positive instances **the highest-scoring incident edges form a perfect matching**, even though a vertex may have very many neighbors. The edge relation, score and choice of which endpoint to check first do not require an oracle. Determining that a given edge has the highest score is a separate issue.

The construction also gives an exact characterization of UP on the three comparison languages. For that characterization one can insist that each vertex have degree equal to its actual number of isomorphisms. The graph with a matching in this characterization need not be the earlier graph that has a local bijection with actual maps.

## 1. Definitions and statement

Use binary strings with the usual polynomial balance for witnesses. Fix a language $L$ containing a set of easy members encoded by an injection $E$ from arbitrary payloads. Its range and decoding are polynomial-time, as is $E$. We use the usual relation version of SelfNP from [Homan and Thakur](https://www.sciencedirect.com/science/article/pii/S0022000003000680), in which the union of all witness sets is the accepted language. For the path version take self-delimiting encodings as in [Reciprocal witnesses](../IsomorphismClassMap/Witnesses.md). A symmetric irreflexive relation with nonisolated set $L$ gives such a verifier. A polynomial-time recognizable perfect matching on its nonisolated vertices gives PermUP with a fixed-point-free involution. Recognition means checking a **given edge**, without extra guesses.

Say a verifier has a unique maximum if it has no words off $L$, and on $L$ exactly one of its valid words attains the highest score. Scores are nonnegative integers bounded by a polynomial and are evaluated in polynomial time. Compare [the earlier score model](../TensorUniqueMaxima/Maximum.md).

Let $T$ be a set of positive integers with the following spacing property. Given positive unary $u,v$ one can print $u$ members in polynomial time, with first bit length at least $v$ and successive increases at least $v$.

**Theorem 1.** The following statements are equivalent.

1. $L$ has a unique-maximum verifier.
2. There exists a polynomial-time recognizable, polynomially balanced simple undirected graph with nonisolated set $L$, with degrees there in $T$, and a polynomial-time symmetric score with polynomial range, such that each member has a unique highest incident edge and that edge is highest at **both** endpoints.

This works for every such $T$, with a separate relation for each choice. Examples are powers of two, factorials and the numbers $2^p-1$ with $p$ prime, by [the spacing argument](../IsomorphismAndRestrictedCounts/Targets.md). We can require all positive degrees to be at least two.

**Theorem 2.** With the degree restriction at least two, the same condition with only two scores is equivalent to $L\in\mathsf{UP}$. For graph isomorphism, finite-field tensor isomorphism and its determinant-one version there is a second equivalence. Membership in UP is equivalent to existence of a symmetric relation of exactly the actual map degrees with a polynomial-time recognizable perfect matching of all nonisolated vertices. The second equivalence allows degree one.

## 2. Giving the root its prescribed degree

Start with a unique-maximum verifier using $m$ bits after unique padding and scores $0,\ldots,s$. Let $c_i$ be its number of words of score $i$. Choose targets $t_0,\ldots,t_s$ in $T$ large and separated as specified below. We construct a new verifier with a unique maximum and **exactly** $t_j$ words on a positive input whose old highest score is $j$.

Process the scores in increasing order, starting with an empty verifier. Suppose the preceding verifier has count $F$ in a domain of $2^a$ words. Keep these words by one tag. With a second tag take an old word of score $i$ and an index below $t_i$, excluding the indices of successes of the preceding verifier embedded in the first $2^a$ positions. This gives
$$
                 F'=F+c_i(t_i-F).
$$
Take $t_i>2^a$. With the second tag distinguish the index $t_i-1$, which always survives, and give only this index score $i+1$. Other new words get score zero. Kept words retain their score. A previous call is needed only once on any verification path. The new word length can be taken to be $1+m+\operatorname{bitlength}(t_i)$ with unique zero padding on the kept branch. Hence initial lengths and gaps of at least $m+4$ suffice, starting at $a=0$. The total verifier has polynomial length and time because each path descends through at most $s+1$ stages.

At $i=j$ the old count $c_j$ is one. The total becomes $t_j$ and there is a unique new highest-scoring word. All higher rows are empty. On negatives nothing is ever added. Write $R(x,w)$ for the resulting test with words of exactly $M=M(|x|)$ bits, and $s(x,w)$ for its new score. All length parameters can be chosen uniformly from length bounds. This use of a distinguished surviving index is the extra property needed in the next step.

## 3. Reciprocal completion of the maximum

It would not suffice to connect $x$ to one new vertex for every valid $w$. The other vertices must choose partners too, and the edge score cannot call a procedure for finding the best word. We give the full construction.

Use a reserved subset $D$ of the easy members, whose elements encode tuples
$$
                        (x,j,i,e)
$$
by $E$, where $x$ is any string, $j$ has length $M(|x|)$, $i$ is any nonnegative integer in canonical binary, and $e\in\{0,1\}$. Use a uniquely decodable length-delimited tuple. The range test only checks this syntax. In particular it does **not** recurse into the membership of $x$. Strings outside $D$ are called roots. For a fixed $x,j$ call the easy vertices $L_i,R_i$ according to the last bit. Call the family active if $x$ is a root and $R(x,j)$ holds, a polynomial-time test.

For each $x$ pick a printable target $d\in T$ at least $2^M+2$ of polynomial bit length, depending just on $|x|$. Put the following undirected edges in the family.

* In an active family join $x$ to $L_0$ and join $R_i$ to $L_{i+1}$ for every $i\ge0$. Give these edges score $2s(x,j)+3$.
* In an inactive family join $L_i$ to $R_i$ with score one.
* In **every** family join $L_i$ to
$$
                    R_{i\mathbin{\oplus}2(a+1)}
                    \qquad(0\le a<d-1),
$$
where $\oplus$ is bitwise exclusive-or on nonnegative integers. In an active family, if $a<2^M$ represents a valid $M$-bit word $w$ of $R(x,\cdot)$, give this edge score $2s(x,w)+2$. Otherwise give it zero.

For each $a$ the third rule is a bijection of the two index sets. The even nonzero masks preserve index parity and change the index. Consequently none of these edges duplicates an edge from the first two rules. Each easy vertex has degree $d$. Among roots, a valid word gives exactly one edge, so the degrees there are exactly the counts from §2. No vertex outside $L$ has an edge. To check a third-rule edge read the mask from the two indices and recover its possible $a$. Index lengths increase by at most a polynomial in $|x|$ in either direction. All edges are therefore polynomially balanced and the symmetric rule can be checked in polynomial time.

An inactive family chooses the second rule everywhere. In an active family let $w_*$ be the true best word at $x$. If $j=w_*$ the first rule wins throughout and the root ranks its edge to this family highest. Otherwise
$$
                 2s(x,w_*)+2>2s(x,j)+3.
$$
The third rule at the unique mask of $w_*$ now wins at every easy vertex of this family. At a right vertex the same mask is uniquely best because its available masks and their scores are identical. Thus every chosen edge is chosen at both ends. In particular none of the unsuccessful competitors for the root is left without a partner. This proves the forward direction of Theorem 1. Conversely use the neighboring vertex as the word and the edge score as its score.

## 4. When the matching is recognizable

If scores take only two ordered values and every member has degree at least two, the unique best edge must have the higher score. Its test is therefore a UP verifier. Conversely, given a UP verifier use the construction above with any permitted $T$. In §2 the winning word is recognizable directly by the distinguished index in the sole possible original score row, since the original verifier has only one valid word on positives. Thus in each active family the bit $j=w_*$ can be tested from $j$.

There is a simpler way to ensure a **polynomial-time edge test** here without decoding the winning word from an unsuccessful competitor. In the third rule require that the mask code a distinguished valid word while $j$ is not distinguished. In the first rule require that $j$ be distinguished. In an inactive family take the second rule. These are precisely the matching edges proved above. Give them score one and all others zero. This proves the first part of Theorem 2.

For the second part let $f(x)$ be the actual number of isomorphisms. Whenever $x$ is positive, $f(x)$ equals the number of source automorphisms. Given a UP verifier, use as root words its unique successful word together with an arbitrary source automorphism. This gives exactly $f(x)$ words, with the identity automorphism marking exactly one. Checking the marked word does not require producing an isomorphism from the UP witness.

For easy members use the identical path comparisons and identical vector comparisons of [Reciprocal witnesses, §2](../IsomorphismClassMap/Witnesses.md). Their actual counts are efficiently available and at least two. For the special-linear vector example the free row alone has $q^{m+1}\ge2$ choices for payload length $m$. Apply the uncolored parent and child construction of [§1 of that proof](../IsomorphismClassMap/Witnesses.md) with these degrees. The construction assigns each easy vertex at most one incoming edge and exactly its degree minus the incoming flag many outgoing edges, indexed consecutively from zero. This holds also at roots of the additional easy trees. At ordinary roots mark the edge indexed by the distinguished word. At each easy vertex take the incoming edge if marked by its parent. Otherwise mark outgoing edge zero, which exists since the degree there is at least two.

This is a polynomial-time edge decision. Strip the flat suffixes toward the root, then compute the incoming flags and marks down that single chain. The length strictly decreases until the initial payload and all intermediate encodings have polynomial length. At an ordinary root the first edge contains its own candidate word. A vertex reached by a marked edge marks no other one. Every nonisolated vertex is covered exactly once. The converse again uses the matched neighbor as the unique witness.

## 5. Consequences for comparison

Graph isomorphism has the required unique maximum by a direct canonical subgroup table with the least map in a right coset, scored by the binary length of the group order. See [Counts, §1](../IsomorphismClassMap/Counts.md). Ordinary and special-linear dense tensor comparison have it under the earlier [unique full-order theorem](../TensorUniqueMaxima/FullOrder.md). Use its source records with attached positive comparison, since every reported order divides the true order and the full order has exactly one record with its attachment. Thus Theorem 1 applies to all three with the specified dependency. The true root score in this argument need not be known from an arbitrary incident edge.

In the opposite direction the two-score construction applies without those tensor hypotheses on any of the UP domains proved here having easy encodings. On a domain with uniquely verified exact counts one may also use root words consisting of the count transcript and an index strictly below the true count, marking zero. Easy vertices of degree at least two are needed for the actual-degree completion in §4. For the prescribed-degree version the easy vertices need only be members. The conditions on these encodings matter because reciprocal witnesses themselves must lie in the language.

Theorem 2 is an equivalence about the existence of a relation. It does not claim a polynomial-time matching test inside every preassigned SelfNP relation, nor does an arbitrary UP verifier necessarily return a concrete isomorphism. The polynomial-score statement of Theorem 1 does not by itself give the two-score statement.
