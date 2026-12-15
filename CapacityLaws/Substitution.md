# Shannon capacity under arbitrary substitution and shared coordinates

A channel first accepts a tag. The tag specifies which additional input coordinates are available. If two different tags are confusable, the receiver may still distinguish inputs by comparing a coordinate present in both. What is the value of this extra comparison?

**It is zero in the asymptotic rate**, even with an arbitrary channel in parallel. The statement allows an arbitrary confusability graph on the tags, overlapping sets of coordinates, and different graphs in different coordinates. The proof gives an exact reduction on each class of words with the same total resource counts. It also gives a uniform error estimate for replacing an unrestricted channel by a single composition class.

## 1. Graphs and channels

All graphs are finite, simple and nonempty. Equal or adjacent vertices are confusable. A code is an independent set. Write $XY=X\boxtimes Y$ for the strong product, in which both components must be confusable. Use juxtaposition for products throughout, with one vertex as the empty product. Set

$$
\Theta(X)=\lim_{m\to\infty}\alpha(X^m)^{1/m}
         =\sup_{m\ge1}\alpha(X^m)^{1/m}.
$$

The equality follows by concatenating codes and taking logarithms. In particular $\Theta(X^n)=\Theta(X)^n$. Throughout, $Z$ can be any additional graph, including one vertex. All logarithms are natural.

Take a base graph $B$ on tags $i\in I$. Fix a finite list of slots $s$, each carrying a graph $X_{r(s)}$ from a finite list $X_1,\ldots,X_l$. The active slots at tag $i$ form a set $S_i$. An input consists of $i$ and a vertex in every active slot. Write

$$
b_{ir}=|\{s\in S_i:r(s)=r\}|,\qquad U_i=\prod_r X_r^{b_{ir}}.
$$

Consider two extreme graphs on these inputs.

* In $L=B[U_i:i\in I]$, equal tags use strong-product confusability in their fiber $U_i$. Distinct tags use just $B$. This is ordinary substitution.
* In $D$, the tags must be confusable in $B$ and the entries in every slot active at both tags must be confusable. An absent entry never distinguishes two inputs.

Allow **any** graph $F$ between these extremes, with $E(D)\subseteq E(F)\subseteq E(L)$. In particular, the receiver need not use the same comparison rule for every pair. The tags and alphabets stay fixed.

## 2. The constant-count theorem

**Theorem 1.** Suppose $b_{ir}=b_r$ independently of $i$ and put $U=\prod_r X_r^{b_r}$. For every $Z$,

$$
\Theta(FZ)=\Theta(BUZ).
$$

The equality includes the case where each tag uses a completely different set of slots. The same result holds if any subset of the tags is retained.

**Proof, from pooled coordinates to separated fibers.** Fix a code $C$ in $(BUZ)^m$. Write each word as $(x,u,z)$ with $x$ a tag word. For each possible $x$ fix a bijection matching the coordinates of $U^m$ to its active slots by graph index. It preserves strong-product confusability within that fiber.

Transmit $k$ independently chosen codewords in $k+1$ blocks of $m$ uses of $LZ$. In block $j$ put the current $x_j,z_j$ together with $u_{j-1}$ placed by the bijection for $x_j$. Use a fixed initial payload and fixed terminal tags and side word. Two different messages have a last differing codeword. Its tags or side word may distinguish immediately. Otherwise its payloads distinguish, and the following tags coincide, so the two payloads distinguish in the following block. Thus

$$
\alpha((LZ)^{m(k+1)})\ge |C|^k.
$$

Let $k$ grow, then take the supremum over $m$. This delay argument extends the one for ordinary lexicographic products in [Kripner, Rozhoň, Šámal, Šindelář and Zámečník](https://hexagonmath.org/2610.00268v1), following the question studied by [Sason](https://doi.org/10.3390/e28090994).

**Proof, from shared slots to pooled coordinates.** Now take a code $C$ in $(DZ)^m$. Regard a slot together with its position in the block as a site $t$. Let $p_t$ be the fraction of codewords using that site. For graph index $r$,

$$
\sum_{t:r(t)=r}p_t=mb_r.
$$

Choose $k$ codewords independently and uniformly. For each site set aside $\lceil kp_t+k^{2/3}\rceil$ places in a separate list of copies of its graph. With probability tending to one, every site is used at most as many times as there are places. Indeed each count has variance at most $k$, and there are only finitely many sites for fixed $m$. Keep just the tuples satisfying all these bounds.

Copy all tags and side words unchanged. For each site record its successive entries in order, skipping absences and filling the unused suffix with a fixed vertex. Compare two retained tuples at their **first** different codeword. A distinction in the tags or side words survives. Otherwise some site in this block distinguishes and is active on both sides. Its two entries occupy exactly the same place in their lists, since every earlier block coincides. This proves independence in the new graph. In particular no description of the occupied places is sent.

The lists for index $r$ use $kmb_r+O_m(k^{2/3}+1)$ places. An extra graph factor $Y$ can increase an independence number by at most $|V(Y)|$, by fixing its vertex. Hence

$$
(1-o(1))|C|^k
 \le \alpha((BUZ)^{mk})\exp(o(k)).
$$

Taking roots gives $|C|^{1/m}\le\Theta(BUZ)$. Taking the supremum and using the edge inclusions proves the theorem. $\square$

The two orders of comparison matter. The first difference aligns the lists. The last difference aligns the delayed payload. Neither step assumes that capacities multiply.

## 3. Arbitrary counts, arbitrary constraints on tag words

For $T\subseteq I^n$ nonempty let $B_n[T]$ be the graph induced by $T$ in $B^n$. Write $F_n[T]$ for the subgraph of $F^n$ over these tags, with all payloads allowed.

**Theorem 2.** If $\sum_{j=1}^n b_{x_j r}=a_r$ for every $x\in T$ and every $r$, then

$$
\Theta(F_n[T]Z)
=\Theta\left(B_n[T]\,Z\prod_r X_r^{a_r}\right).
\tag{1}
$$

**Proof.** Use $T$ as a single tag alphabet with base $B_n[T]$. The new slots are pairs of a position and an old slot. Their shared comparisons give exactly the restricted graph for $D^n$. Equal tag words have the prescribed fiber. For different tag words, confusability in $F^n$ requires confusability in $B^n$. Thus the restricted graph lies between the new extremes. Apply Theorem 1. $\square$

In particular (1) works for arbitrary substitution $B[G_i]$, by using one private slot of graph $G_i$ per tag. On the type class $T_c$ with multiplicities $c=(c_i)$ the pooled graph is $\prod_i G_i^{c_i}$.

**Theorem 3 (invariance of sharing).** For unrestricted counts and every $Z$,

$$
\Theta(FZ)=\Theta(LZ)
=\sup_{n\ge1}\ \max_{\sum_i c_i=n}
  \Theta\left(B_n[T_c]\, Z^n\prod_i U_i^{c_i}\right)^{1/n}.
\tag{2}
$$

The supremum is a limit as $n$ tends to infinity. The same formula holds if the maximum ranges over nonempty classes with fixed total vector $a$ instead, using $\prod_r X_r^{a_r}$.

**Proof.** Each term is bounded by both capacities by (1) and restriction. Split a largest length-$n$ code by type. One class retains at least a fraction $(n+1)^{-|I|}$. Its size is bounded by the capacity in (1) with $Z^n$ in place of $Z$. Taking roots proves both equalities and convergence. Grouping by the total vector only enlarges each available class. $\square$

Thus the number of slots of each kind at each tag suffices. How these slots are identified across tags can be changed freely. The constant-count conclusion concerns asymptotic rates. For example, let $B$ be a pentagon and $U$ another pentagon. Full sharing permits the five pairs $(i,2i)$ modulo five, whereas private slots give independence number four. Indeed both factors have independence number two, and a code in the private version can use at most two tags and two letters per tag.

## 4. A uniform cost for enforcing one composition

The convergence in (2) admits an estimate which does not depend on how quickly any independence numbers approach capacity. Write $d=|I|$, $M=\max_i |V(U_i)|$ and $Q_n$ for the maximum **before** taking the root in (2).

**Theorem 4.** For every $n\ge1$,

$$
Q_n\le \Theta(FZ)^n\le (n+1)^{3d}M^d Q_n .
\tag{3}
$$

In particular the loss in log rate is at most $d(3\log(n+1)+\log M)/n$, uniformly in $Z$. The quantities $Q_n$ themselves involve full capacities.

**Proof.** Fix a maximum code of length $kn$ and pass to one global type $p$ at cost at most $(kn+1)^d$. Set $c_i=\lfloor np_i\rfloor$, $s=\sum_i c_i$, $h=n-s<d$. Permute all $kn$ coordinates together, including the side channel. Prescribe counts $c$ in the first $s$ places of each block of length $n$. In the remaining $kh$ places prescribe a single fixed sequence of tags with counts $knp-kc$. Under a uniform permutation the probability of success for any word of type $p$ is

$$
\frac{\binom{s}{c}^{k}}{\binom{kn}{knp}}
\ \ge\ (n+1)^{-3dk}.
$$

Here are details of the bound. Put $J(v)=t\log t-\sum_i v_i\log v_i$ for a nonnegative vector of sum $t$, with $0\log 0=0$. The multinomial coefficient for integral counts $v$ lies between $\exp J(v)/(t+1)^d$ and $\exp J(v)$. For $t>0$ these counts maximize the multinomial probability at parameter $v/t$, by exchanging one unit from an excess coordinate to a deficient one. For $t=0$ the bounds agree. To pass from $c$ to $np$, increase each entry by less than one. An increment $u\in[0,1]$ increases the total term by at most $u(1+\log n)$ and the corresponding subtracted term by at least $u\log u$, by convexity. Hence the cost per entry in $J$ is at most $u(1+\log n-\log u)\le 1+\log n\le 2\log(n+1)$. Use $J(knp)=kJ(np)$.

Choose a permutation retaining at least this fraction. Fix all leftover payloads by pigeonholing at cost at most $M^{kh}$, leaving their side coordinates free. The fixed tags and payloads in those places can be replaced by one repeated input. Each block now has the same composition. The resulting code has size at most $Q_n^k$ by (1). Consequently

$$
\alpha((FZ)^{kn})\le(kn+1)^d(n+1)^{3dk} M^{kh} Q_n^k.
$$

Take $k$th roots and let $k$ tend to infinity. $\square$

## 5. Replacement in all finite expressions

Write $A\preceq C$ if $\Theta(AZ)\le\Theta(CZ)$ for every finite nonempty graph $Z$. Equality in both directions is denoted by $A\sim C$.

**Theorem 5.** The order $\preceq$ is the largest preorder contained in ordinary capacity comparison which is preserved under strong product with a fixed graph. It is also preserved under arbitrary simultaneous substitution into any fixed base graph, and under the shared-coordinate operations of Section 1 with fixed base and slot pattern.

**Proof.** A product with a fixed graph can be absorbed into the test $Z$. Conversely any preorder with the stated properties implies comparison after every such test. If $G_i\preceq H_i$ for all $i$, replace one factor at a time in

$$
B_n[T_c]\,Z^n\prod_i G_i^{c_i}.
$$

All remaining factors are legal tests. Apply (2) to get the desired comparison. The same proof applies to all slots after grouping them into fibers. $\square$

This gives a quantitative version. For two channels put

$$
R(A,C)=\sup_Z\frac{\Theta(AZ)}{\Theta(CZ)}.
$$

It is finite since $\Theta(AZ)\le |V(A)|\Theta(Z)$ by fixing all $A$ coordinates. For any two substitutions on $B$,

$$
R(B[G_i],B[H_i])\le \max_i R(G_i,H_i).
\tag{4}
$$

Indeed the factor lost at composition $c$ is at most $\prod_i R(G_i,H_i)^{c_i}$ before taking roots. The constant is sharp already for a one-vertex base. For strong products the bounds multiply. Thus the maximum of the two directed log ratios defines a pseudometric by the ratio triangle inequality. It descends to a metric on the classes modulo $\sim$. Every substitution into a fixed base is nonexpanding for the maximum metric on its fibers.

**Corollary.** Any finite nested expression built from fixed templates and channel leaves can be simplified by treating shared slots as private, recursively, even inside a larger expression. A common factor in the fibers can be pulled outside,

$$
 B[G_iY]\sim B[G_i]Y .
$$

Indeed the latter graph compares the $Y$ entries even for distinct confusable tags. It is the shared version with one common $Y$ slot and a private $G_i$ slot at each tag. This also proves $\big(B[G_i]\big)\big(C[H_j]\big)\sim (BC)[G_iH_j]$ by sharing according to the first and second tags respectively.

These conclusions concern the capacities of all parallel tests. They require neither multiplicativity of $\Theta$ nor a claim about lexicographic multiplicativity of every spectral point.
