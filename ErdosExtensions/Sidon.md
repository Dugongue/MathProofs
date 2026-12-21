# A Sidon extension meeting every long progression quantitatively

A Sidon set has distinct unordered pair sums, allowing repetition. [Erdős 198](https://erdosproblems.ai/wiki/problems/additive_combinatorics/E0198/claims) records Baumgartner's qualitative construction and later solutions. We combine the greedy exclusion count with simultaneous control of translates.

**Theorem.** Every finite Sidon set of positive integers extends to an infinite Sidon set $A$ with absolute constants $c,C>0$ such that for all sufficiently large $N$ and every arithmetic progression $P\subset[1,N]$ of length $L\ge C N^{2/3}\log N$,

$$
|A\cap P|\ge c L N^{-2/3}.
$$

In particular all residue classes modulo every $m\le N^{1/3}/(2C\log N)$ simultaneously contain at least $cN^{1/3}/(2m)$ points up to $N$.

**Proof.** Take $\epsilon=1/100$. In each dyadic block $[M,2M)$ starting sufficiently far above the seed, make $\lfloor\epsilon M^{1/3}\rfloor$ successive uniform draws among points preserving the Sidon property and distinctness. The existing size $s$ is at most $6\epsilon M^{1/3}$ by geometric summation, including the seed. The forbidden values are existing points, midpoints and $b+c-a$ for existing $a,b,c$. Thus at most $s+s^2+s^3<M/2$ points are forbidden.

Fix a progression $P$ inside this block of length $L\ge K M^{2/3}\log M$, for a sufficiently large absolute $K$. Put $z=\epsilon L M^{-2/3}$. In the preceding and current blocks combined, any fixed translate of $P$ receives at most $16z$ draws except with probability at most $e^{-2z}$. Indeed each conditional hit probability is at most $4L/M$ and there are at most $2\epsilon M^{1/3}$ trials. For the count $X$, iterating conditional expectations gives $\mathbb E 2^X\le e^{8z}$, proving the bound. We consider blocks after the initial one.

Until any translate exceeds this bound, at most $2s^2(16z)$ forbidden triple values lie in $P$. Indeed $b+c-a\ge M$ forces $b$ or $c$ to be at least $M/2$, hence drawn in these two blocks. Fix the other two entries and use the translate bound. This costs at most $1152\epsilon^3 L$. Duplicates and midpoints cost at most $s+s^2=o(L)$. Thus each current draw hits $P$ with conditional probability at least $p=L/(2M)$ while the bounds hold.

Count every remaining trial as a hit after a violation, including one already present at the start of the block. For this modified count $Y$ over $k=\lfloor\epsilon M^{1/3}\rfloor$ trials, $\mathbb E e^{-Y}\le e^{-(1-e^{-1})kp}$ by conditioning. Hence $\Pr(Y<kp/2)\le e^{-kp/8}$, where $kp\ge z/4$ eventually. There are at most $M^3$ progressions and at most $4M+1$ relevant integer shifts each. The union of both failure probabilities is summable over dyadic $M$ for $K=10^5$. Almost surely all sufficiently late blocks therefore have at least $z/8$ actual hits in every qualifying progression.

Finally, with $H=\max P$ for an arbitrary progression in the theorem, at least half its points lie in $[H/2,H]$, intersecting at most two dyadic blocks. One block contains a subprogression of length at least $L/4$. Its scale tends to infinity and is at most $N$, so $C=4K$ and $c=\epsilon/32$ suffice. The residue statement follows by rounding down $N/m$.

Informal proof. No priority claim.
