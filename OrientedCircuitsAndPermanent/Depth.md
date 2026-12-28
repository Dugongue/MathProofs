# Sharp orbit bounds and depth

Work with the [circuit model](README.md) and [group estimates](Groups.md). Write $B=B_n$, $h=\lfloor n/2\rfloor$, $T=\sqrt{n\log n}$. Assume a root expression fixed by $A_n$ and moved by an odd permutation. Inputs have bounded supports. Let $M$ cap the largest $A_n$-orbit of expressions.

**Theorem.** The largest orbit is at least $(2-o(1))B$ and the expression count at least $(1-o(1))2^n$. If $M\ge2B$ and $\log(M/B)/\log n\to a<\infty$, depth is at least
$$
 (I(a)-o(1))T,\qquad I(a)=\int_0^\infty\frac{dx}{1+\lfloor a+2x^2\rfloor}.
$$
For $M=2B e^L$, $\log n\le L=o(n)$, depth is
$$
 \Omega\left(\sqrt{n/L}\log(en/L)+\log^* n\right).
$$
All are sharp separately for unrestricted gates on row tuples computing determinant in characteristic different from two. The leading constant concerns minimum depth at the stated cap. We impose no simultaneous total-size budget there.

## Descent

A witness $W$ fixes an expression under $A_W$ but not $S_W$. Start with all letters. At any witnessed gate some child has no odd fixer supported in $W$. Otherwise every child's $A_W$-orbit equals its $S_W$-orbit and the multiplicities for each wire label give full invariance. A leaf cannot have a witness exceeding its support size by two, by swapping two unused letters.

At threshold $b$ start with a witness of size at least $b$ and descend while a child has any witness that large. At the stopping gate choose the child above and apply the central cut to its $A_n$ stabilizer. A supported block of size at least $n-b+2$ must act symmetrically by stopping, yet meets $W$ in two or more points. This is impossible. Of the two remaining blocks at least one meets $W$ in two or more points since only $o(n)$ letters are omitted. That block is a new witness. We may continue at the child at any threshold no larger than this new size. All descents concatenate on one path.

With $M\le C2^n$ the first cut thus forces sizes $b-1,n-b+1$ and a witness on the smaller block. The larger acts symmetrically. An element odd on both would give an odd fixer on the smaller by canceling its larger component. Thus the stabilizer in $A_n$ is exactly the product of the two alternating groups. Starting at $h$ and decrementing through $h-\lfloor T/5\rfloor$ gives disjoint orbits of sizes $2\binom n{b-1}$. The first gives the orbit bound. Their sum is $(1-o(1))2^n$ by binomial symmetry, variance $n/4$ and $B=o(2^n)$. Larger maximum orbits already suffice.

With the second cut a step costs one edge or more and permits the next threshold $b-1-\lfloor a+2x^2\rfloor$ for $x=(h-b)/T$. On any fixed compact subinterval avoiding jumps, decrement by that fixed step. To join intervals use the next interval's starting threshold once the step lands in the intervening gap. This gives the integral lower bound by summing lengths divided by steps, shrinking excluded neighborhoods and letting the right endpoint tend to infinity. The third cut similarly gives at least $\lfloor\sqrt{nL}/(1+2R)\rfloor$ steps.

For the additional iterated logarithm, descend directly from each witness of size $b$ to a child without an odd fixer there. Its stabilizer inside $A_W$ has index at most $M$. The final group estimate gives a new witness of size $p$ with $n/p\le\exp(Cn/b)$, or the same inequality with terminal $p=1$. At a leaf the witness is bounded. Starting at $n/b=1$, reaching a constant multiple of $n$ takes $\Omega(\log^* n)$ steps since each step increases iterated logarithm by a bounded amount. Taking the maximum yields the sum up to constants.

## Constructions

Totally order row values arbitrarily. For a subset of size $k\ge2$ an orientation is an ordering modulo even reordering. Return its multiset of values and the sorting sign relative to the orientation, zero for ties. Singletons have one order. To combine disjoint ordered pieces concatenate representatives, multiply signs and the shuffle sign merging the sorted lists, returning zero on any tie. This computes the sign for the concatenation. At the top take all ordered complementary halves of sizes $h,n-h$ with orientations concatenating to the standard orientation. Each pair gets one combining gate. These number $2B$ and all return the same result. The invariant output can evaluate any $A_n$-invariant function from this result since a tie allows parity correction. Row collection uses fixed column ports and adds one level.

For ordinary oriented subsets use two ordered ports at size two. Otherwise take all one-letter deletions, each oriented by placing the omitted letter last before deletion. This is well defined because the remaining size is at least two. Summing child multisets and dividing multiplicities by $k-1$ recovers the parent. On distinct values the child missing the largest value gives the sign. These rules are equivariant. All oriented subsets through $\lceil n/2\rceil$ and the top gates cost $(1+o(1))2^n$ plus row inputs, with maximum orbit at most $2B$.

For the leading constant use a different encoding at each size $k$ through $\lceil n/2\rceil$. Put
$$
 r(k)=\min\left(k-2,\left\lfloor\frac{\log(M/(2\binom nk))}{\log n}\right\rfloor\right).
$$
An encoding consists of an oriented core of size $k-r(k)$ followed by an ordered list of the other $r(k)$ letters. The number at size $k$ is at most $2\binom nk n^{r(k)}\le M$. Read the trailing letters directly by ports. Compute the core by the deletion rule using **all** encodings of each prescribed oriented deletion, each represented equally often. Normalize multiset counts by that common redundancy as well. Append the trailing values by the shuffle rule within the same gate. Core size two uses direct ports. Supply ordinary unmarked halves to the top by one extra level pooling all encodings for each orientation.

Thus the recursive step drops $1+r(k)$ until termination. On compact intervals of $x=(h-k)/T$ off the jumps Stirling gives exactly the step in the integral eventually. The finitely many excluded neighborhoods cost at most their length times $T$ plus bounded rounding. For distance $D=h-k\ge XT$, the product formula for binomial ratios gives $\log(B/\binom nk)\ge D^2/(n+1)$. Until the terminal cap binds the step is at least a constant times $D^2/(n\log n)$. Dyadic shells $[D,2D)$ therefore cost $O(n\log n/D+1)$ each, summing to $O(T/X+\log n)$. This proves the matching constant.

For the broader range, when $n/8<k\le\lceil n/2\rceil$ set
$$
 U=L+(n/2-k)^2/n,\qquad
 s=\min(\lfloor k/2\rfloor,\max(1,\lfloor cU/\log(en/U)\rfloor)).
$$
Use ordinary deletion for $s=1$. Otherwise use a helper for every ordered split of sizes $k-s,s$ with oriented pieces concatenating to the desired orientation. Pool identical results. Across all parents of this size there are at most $4\binom nk\binom ks$ helpers. For small absolute $c$, $s\log(en/s)\le U/4$ when $s\ge2$, by substitution. The binomial ratio bound above (with rounding error $O(1)$) absorbs this cost within $M$. Along any branch the size drops by at least $s$. Within distance $\sqrt{nL}$ this costs $O(\sqrt{n/L}\log(en/L))$ levels. Subsequent dyadic shells at distance $D$ cost $O(1+(n/D)\log(en^2/D^2))$ each by the same step formula. Their sum fits the same bound.

For $2\le k\le n/8$ use $d=\min(k,\lfloor\exp(n/(5k))\rfloor)$ ordered parts with prescribed sizes differing by at most one. Combine all compatible orientations as before, allowing all singleton orders. The count of helpers is at most $\binom nk d^k2^d<2^n$ since $H(1/8)+1/5+(\log2)/8<\log2$ for binary entropy in nats. Until the singleton split, $x=n/k\ge8$ grows to at least $xd/2$ each step. This takes $O(\log^* n)$ steps since for large $x$ two steps exceed $\exp(x)$. All constructions preserve even permutations and need only arbitrary multiset operations.
