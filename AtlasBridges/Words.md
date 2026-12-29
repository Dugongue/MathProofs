# Two-sided cancellation for Post correspondence with three pairs

## Question and scope

The three-pair case of the Post correspondence problem is [ProofAtlas 494, edition 36 status 12](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). Given a finite list of pairs of words, a solution is a nonempty sequence of indices whose concatenated upper and lower words agree. [Halava and Salo, Theorem 1 and Section 3](https://arxiv.org/abs/2612.09469) prove undecidability for four pairs. Their simulation uses two deletion tiles sharing a short lower word, followed at fixed intervals by one of two different production tiles. The lower side of the shorter production completes the code of a letter across a tile boundary. Their proof also uses two different upper codes.

A natural three-tile experiment would have one production, with strings of identical lower deletion letters encoding data on their own. The result here shows that a fairly large version of that experiment is decidable. There is an exact bound on the number of productions in a shortest match in the simplest encoding. Making the two lower deletion words unequal and allowing an arbitrary second upper codeword still gives decidability. The proof uses the two directions of the word equation, a signed count of letters and a finite bound on the residual words. This is a restriction on one route to the three-pair problem. General three-pair instances are outside the theorem.

## 1. Statement

Let $\Sigma$ be any finite alphabet containing $0$. Call the other symbols markers. Write $|U|_0$ and $m(U)$ for the numbers of zeros and markers in $U$. Choose integers $d>a>0$ and $b>0$, and any word $W$ on $\Sigma$ with $M=m(W)>0$. Let $r,s$ be the leading and trailing zero counts of $W$. Define a morphism $E$ on binary data by
$$
 E(0)=0^d,\qquad E(1)=W .
$$
The three pairs, written upper word first, are
$$
 D=(E(0),0^a),\qquad C=(E(1),0^b),\qquad A=(E(H),V)
$$
for arbitrary nonempty binary data $H$ and any nonempty word $V$ over $\Sigma$. The same result applies after applying an injective code to both sides of all tiles. For binary data let $|H|_1$ count its ones. Set
$$
 \phi(w)=|w|_0+\frac{b-|W|_0}{M}m(w),\qquad
 \Delta=d-a,\qquad \eta=\phi(V)-\phi(E(H)).
$$
Write $\operatorname{den}$ for the positive reduced denominator, with $\operatorname{den}(0)=1$, and put
$$
 q=\operatorname{lcm}\left(\operatorname{den}\frac{m(V)}{M},
                            \operatorname{den}\frac{\eta}{\Delta}\right).
$$
Thus $q$ divides $M\Delta$. For $M=1$ this becomes $\Delta/\gcd(\Delta,\eta)$. When $V$ contains a marker, let $l,t$ be its leading and trailing zero counts and put
$$
       B=\max\{0,r-l-b,s-t-b\}.
$$

**Theorem.** Existence of a solution is decidable in this entire family. Suppose $V$ contains a marker.

1. If $B=0$ and there is a solution, every shortest solution has exactly $q$ productions $A$. In particular this holds for $r=s=0$ with arbitrary positive $a,b$ and $d>a$.
2. In general put $L=B\max(d,|W|)$. Every shortest solution has at most
$$
             q\left(1+2\sum_{h=1}^L |\Sigma|^h\right)
$$
   productions. Thus for explicitly written words there is a singly exponential bound in a polynomial of input size.
3. When $B=0$ there are polynomial-size certificates of solvability, and for every fixed upper bound on $q$ there is a deterministic polynomial time decision procedure. In particular $d=a+1$, $M=1$ and $r=s=0$ need at most one production in a shortest solution.

The elementary counts are useful throughout. Every solution has a positive number $n$ of productions. Indeed without $A$ the lower word has no markers, eliminating $C$, and a nonempty word of $D$ tiles cannot match. If $m_D,m_C$ count occurrences of the two other tiles, the letter counts and the additive weight give
$$
 m_C=n\left(\frac{m(V)}{M}-|H|_1\right),\qquad
 \Delta m_D=n\eta .
 \tag{1}
$$
In fact $C$ contributes zero upper minus lower weight, even when the marker weight $(b-|W|_0)/M$ is negative. In particular $q$ divides $n$. A negative count rules out a solution, and bounds on $n$ give bounds on every tile count.

If $V$ contains no marker, a solution requires $|H|_1=0$ and $m_C=0$. The remaining unary problem has a solution precisely if $|V|\ge d|H|$, by balancing the two lengths with nonnegative integer multiplicities and at least one $A$. This handles the omitted case.

## 2. Finishing a partial match

Consider a cut between tiles of a solution. Suppose the lower prefix is the upper prefix followed by a nonempty extra word $U$. The upper prefix ends at a code boundary in the complete upper word, so $U$ is a prefix of a concatenation of codewords starting at a boundary. Suppose also
$$
                     M\mid m(U),\qquad \phi(U)\in\Delta\mathbb Z.
$$
Both conditions hold when the number of productions before the cut is a multiple of $q$, since each upper tile has marker count divisible by $M$, and the two deletion tiles have upper minus lower weights $\Delta$ and zero.

We seek a list of $D,C$ tiles encoding a data word $Y$, with no further production. If $p(Y)=a|Y|_0+b|Y|_1$, the required equation after canceling the old common prefix is
$$
                     E(Y)=U\,0^{p(Y)}.
 \tag{2}
$$

Parse the upper code up to the last marker of $U$. Since $M\mid m(U)$ and each copy of $W$ contributes exactly $M$ markers, the last marker, if present, is the final marker of a copy of $W$. Thus only zeros can be missing from that copy. If the last marker has at least $s$ zeros after it, write $U=E(Z)0^w$ for some $w\ge0$, taking $Z$ empty if there is no marker. We have
$$
       \phi(U)=\Delta |Z|_0+p(Z)+w.
$$
Therefore $h=(p(Z)+w)/\Delta$ is a nonnegative integer. Take $Y=Z0^h$. The equation $dh=w+p(Z)+ah$ proves (2).

If the final marker has $u<s$ zeros after it, put $e=s-u$. Now $U0^e=E(Z)$ for a data word $Z$ ending in a one. The same argument makes
$$
                   h=\frac{p(Z)-e}{\Delta}
$$
an integer. When $h\ge0$, take $Y=Z0^h$ again. Indeed $p(Z)+ah=e+dh$. Any failure of this construction thus forces
$$
                p(Z)<s-u,\qquad p(Z)\ge b+|Z|-1.
 \tag{3}
$$
If the lower prefix contains a production, its trailing zero count is at least $t$, since all later deletions contribute only zeros below. In the incomplete-marker case $u$ is also that lower prefix's trailing zero count. Consequently (3) implies
$$
     |Z|\le s-t-b,\qquad |U|\le |E(Z)|\le L .
 \tag{4}
$$
For $B=0$ this failure is impossible.

The same argument applies to the reversed pairs, reversing the order of the tiles as well as each individual word. Its code has $r,s$ exchanged, and the production's leading and trailing zero counts exchange places. The weight, modulus, $B$ and $L$ remain unchanged. No decoding assumption on $V$ is required.

## 3. Using both ends

Consider a shortest solution and cut immediately after the $q$th, $2q$th and subsequent multiples of $q$ productions, strictly before the last production. Both sides of each cut contain a positive multiple of $q$ productions.

At any such cut the two prefixes are comparable since both are prefixes of the same final word. Equality would already give a match using just one side of the cut. If the lower prefix is longer, apply Section 2. Successful completion gives another solution with strictly fewer productions. This also means strictly fewer tiles, since by (1) the total tile count is proportional to the positive production count.

If the upper prefix is longer by a word $U$, the lower suffix is the upper suffix preceded by $U$, by cancellation in the full equality. Reverse the suffix to obtain a partial match of the reversed pairs with extra lower word the reversal of $U$. Apply Section 2 there. A successful completion, reversed back, would again yield a solution with strictly fewer productions.

Thus every inner cut has a nonempty extra word of length at most $L$ on one specified side. If two cuts had the same word on the same side, remove the block of tiles between them. The equality of the remaining concatenations follows by canceling the common prefix at each cut, since the same unequal remainder is to be matched in both cases. The result still has a production and is shorter, a contradiction.

This bounds the $n/q-1$ inner cuts by the number of nonempty words over $\Sigma$ of length at most $L$, times two. If $B=0$, there are no inner cuts. This proves the first two assertions.

## 4. Complexity and applicability

For $B=0$, $n=q\le M(d-a)$. Both $\eta$ and the factors in (1) are polynomially bounded in the total length of the explicitly given tiles. Guessing the solution and checking its two concatenations supplies the certificate bound.

For fixed bounded $q$, first compute the required counts (1) with $n=q$. Enumerate the counts of $D$ and $C$ tiles in each of the $q+1$ gaps before, between and after productions. This costs polynomially many choices for bounded $q$. Each choice determines the entire lower word, since both deletion tiles contribute powers of zero. Test whether it is in the image of $E$ and decode it. For the run of zeros before the first marker, reserve $r$ zeros and require the remainder to be a nonnegative multiple of $d$. These multiples decode to data zeros. Read the entire copy of $W$ beginning with the reserved zeros, checking every letter, and start again after this copy. When no marker remains, require the remaining zero count divisible by $d$. This both proves unique decoding and implements it. The decoded candidate has fixed gap lengths determined by the guessed counts, with a copy of $H$ between consecutive gaps. Check these copies and the bit counts in the gaps. If the tests pass, replace each gap letter by its deletion tile and the designated copies of $H$ by $A$ to get a match. The enumeration handles every solution of the required size.

More generally the proof permits finitely many different productions $(E(H_i),V_i)$, each $V_i$ containing a marker, if the pairs of residues
$$
   \left(\frac{m(V_i)}{M},\frac{\phi(V_i)-\phi(E(H_i))}{\Delta}\right)\bmod\mathbb Z^2
$$
are the same for all $i$. Take $q$ to be the order of this common element and $B$ to be the maximum over productions. Choose a solution minimizing the number of productions. Every inner cut satisfies both required congruences as before, and the two-sided shortening argument uses only a decrease in this number. Equation (1) becomes a sum over the productions actually used, again bounding the number of deletions in terms of their number. This gives the same production bound for such a minimal-production witness. The fixed-$q$ argument for $B=0$ can also enumerate the type of each production.

The decisive restrictions here are that deletion outputs contribute only zeros, the first upper codeword is also a power of zero, and every upper word is built from the same two codewords. The four-tile construction cited above uses a different code and a production ending the long run that forms a codeword. The result rules out a direct universal simulation within the displayed family. It does not rule out three-pair encodings that violate these restrictions.
