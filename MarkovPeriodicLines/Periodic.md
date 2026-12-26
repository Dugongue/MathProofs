# Dense doubly periodic points for finitely dependent Markov fields

**Theorem.** Let $X$ be a stationary finitely dependent random field on a finite alphabet on $\mathbb Z^2$, satisfying the finite-set Markov property of some finite range. Doubly periodic points are dense in the topological support $S$ of its law. The same holds for the support of any finite-window shift-equivariant observation of $X$.

This resolves the stated class of cases of [Chandgotia and Thorat, Question 9.6](https://arxiv.org/pdf/2605.02226v2#page=64). The argument uses the Markov property of the source. It does not assume that its support is a shift of finite type. The observation need have no Markov property.

## Two periodizations

Use sup-norm dependence range $k$ and Markov range $r\ge 1$ as in [Finite dependence, the Markov property and periodic lines](Lines.md). Theorem 2 there says that any entire slab of $h$ consecutive layers of any point in $S$ extends inside $S$ to a point periodic normal to those layers with any period at least $h+k$.

Fix a finite pattern occurring at prescribed sites in $S$. After translation suppose its sites lie in $[0,w-1]\times[0,h-1]$, where $w,h\ge r$. First apply slab periodization to the entire horizontal strip of height $h$ of a point realizing the pattern. This gives a point $x$ with vertical period $q=h+k$ still realizing the pattern. Now apply it to the entire vertical strip $[0,w-1]\times\mathbb Z$ of $x$, with horizontal period $p=w+k+r$. We obtain a point $y$ with horizontal period $p$. There is no claim that $y$ retains global vertical periodicity. It does retain the vertical period $q$ inside every strip

$$
D_j=[jp,jp+w-1]\times\mathbb Z,\qquad j\in\mathbb Z.
$$

Consider the nonempty compact set $Y$ of all horizontally $p$-periodic points of $S$ agreeing with $y$ on every $D_j$. Every point of $Y$ realizes the prescribed pattern. The set is invariant under vertical shifts by $q$ and their inverses. Read each point as a sequence over the finite alphabet of rectangles of width $p$ and height $q$ by taking columns $0,\ldots,p-1$ and rows $iq,\ldots,(i+1)q-1$ at index $i$. The image is a nonempty one-dimensional subshift $Z$.

## Splicing

If two points of $S$ agree on the exterior $r$-boundary of a finite region, one can replace the contents of that region in one by the contents in the other while remaining in $S$. Indeed each prescribed interior has positive conditional probability given the common boundary since both points belong to the support. The Markov property leaves that conditional probability unchanged on additionally specifying any finite exterior pattern from the receiving point. This proves positivity for all finite restrictions after replacement.

Suppose two sequences of $Z$ agree at indices $a<b$. One may replace the indices strictly between them in the first sequence by the corresponding entries of the second. To prove this, lift to $Y$. For each $j$ use the finite rectangle

$$
[jp+w,(j+1)p-1]\times[(a+1)q,bq-1].
$$

Empty rectangles require no change. Its exterior $r$-boundary lies in the fixed strips or in the two matching blocks of rows, since $w,q\ge r$. Rectangles for distinct $j$ are separated by more than $r$. Thus one can make the replacements for any finite list of indices $j$ by the preceding splicing rule. Passing to the limit over all $j$ gives a point of $S$ by closedness. This limit is horizontally $p$-periodic and still has the fixed strips, hence belongs to $Y$. This proves the asserted replacement property in $Z$.

## Closing the last direction

A one-dimensional subshift with this replacement property is a topological Markov field and is sofic by [Chandgotia, Han, Marcus, Meyerovitch and Pavlov, Proposition 3.4 and the subsequent argument](https://arxiv.org/pdf/1112.4240#page=6). Here is the short consequence needed for existence of a periodic point.

For an admissible left-infinite past ending at index zero, call its follower set the collection of finite words that can immediately follow it. This is the intersection of the follower sets of its nonempty finite suffixes, by compactness. For any fixed length $n$, the follower set of an allowed word of length $n$ depends only on its two endpoint symbols. Indeed any occurrence of another word of equal length with those endpoints can be replaced by this word. There are thus at most $|B|^2$ such follower sets at each length, where $B$ is the alphabet of $Z$.

There are also at most $|B|^2$ distinct follower sets of left-infinite pasts. Otherwise choose $|B|^2+1$ pasts with different follower sets and a finite distinguishing word for each pair. For large enough common suffix length all the distinctions persist, since the intersections above are decreasing. This is impossible.

In any sequence of $Z$, two pasts ending at different indices therefore have the same follower set. The nonempty intervening word can be repeatedly appended to the first past. Indeed after an allowed word is appended the new follower set consists precisely of those words whose concatenation after the appended word lay in the old follower set. The intervening word returns this set to itself. Arbitrarily many repetitions are consequently admissible, so the doubly infinite periodic repetition lies in $Z$ by compactness and shift invariance.

Lifting the periodic sequence gives a point of $S$ with horizontal period $p$ and vertical period a positive multiple of $q$, containing the prescribed pattern. This proves density. A continuous shift-equivariant observation takes the compact support onto the support of its image law and preserves periods, proving the final assertion.

## Period bounds

In fact take $p=w+k$. When $k=0$ the strips cover the plane, so the second extension already has both periods. Otherwise the splicing argument works without change since the separation of successive gaps is determined by $w$. Only the $kq$ sites outside the fixed strip can vary in each block, so the effective alphabet has size at most $|A|^{kq}$ for source alphabet $A$. Among the first $|A|^{2kq}+1$ pasts two have the same follower set. Thus a horizontal period $w+k$ and a vertical period at most $(h+k)|A|^{2k(h+k)}$ suffice simultaneously.
