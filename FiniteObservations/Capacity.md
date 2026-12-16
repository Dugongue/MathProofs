# How hard is the effect of moving one endpoint?

## 1. A restricted decision problem

Write $\Theta(X)=\lim_n\alpha(X^n)^{1/n}$ for the Shannon capacity of a nonempty finite simple graph. Products are strong products. A code is an independent set, so every pair of words differs in some position by distinct nonadjacent letters. Concatenation and padding imply that the limit equals the supremum over positive lengths. Write $+$ for disjoint union, $mX$ for $m$ copies, $E_r$ for $r$ isolated letters and $\vee$ for the join which adds all edges between parts.

Fix **any** total computable positive integer functions $h,w$ with $w(N)=o(N)$. There is no growth restriction on $h$. For example one can prescribe a tower of $N$ exponentials and allow a deficit of $\lceil N/\lceil\log_2(2+N)\rceil\rceil$ messages.

Consider ordered pairs $J_+,J_-$ on the same $N$ labeled vertices, with a specified common independent set $I$ of size $R\ge N/5$. Impose the following finite conditions.

* Both graphs are connected of diameter two with the same degree multiset. The change deletes one edge and inserts another with a common endpoint.
* The counts of all induced isomorphism types through $\lfloor N/5\rfloor$ vertices agree, even with each member of $I$ individually marked.
* In every mixed product of length $1\le n\le h(N)$, **all** codes of size greater than $R^n-w(N)$ are exactly the subsets of $I^n$ of those sizes.

Call the two promised alternatives zero and unit respectively,
$$
 \Theta(J_+)=\Theta(J_-)=R,\qquad
 \Theta(J_+)=\Theta(J_-)+1,\quad \Theta(J_-)\ge R.
$$
The input includes both full graphs. Let computation of a real invariant mean a uniform algorithm producing rational approximations within any specified positive rational error.

**Theorem 1.** The following are equivalent.

1. Shannon capacity is computable on finite graphs.
2. The two alternatives are decidable under the promise.
3. There is a procedure that halts on zero instances and never halts on unit instances. It may behave arbitrarily elsewhere.

These equivalences hold even on the particular family of path transfers below. The deck conclusion automatically extends to mixed products of every length when comparing products of equal length. The code conclusion persists after any coordinatewise deletions outside $I$.

**Theorem 2.** For each such $w$, capacity is computable if and only if there exists **some** computable $h$ excluding every unit instance under these finite conditions. Equivalently, noncomputability would force unit instances of arbitrarily large order passing the tests for **every** prescribed computable $h$.

The quantifiers matter. [Alon and Lubetzky](https://arxiv.org/abs/cs/0608021) investigate early independence numbers. The [initial powers reduction](https://itsdavis.com/solved-conjectures/results/shannon-capacity/initial-powers/) relates effectiveness to delayed growth. Here the decision concerns a change between two graphs after a prescribed finite experiment, with a fixed additive separation and the entire list of nearly optimal codes available. Neither theorem settles the underlying computability question. [Delayed examples](Delay.md) give unconditional unit instances for a linear horizon and dense fractional changes with longer delays.

## 2. An inequality for partially specified words

Suppose types $B_j$ of graphs have positive prices $p_j$ satisfying
$$
 \alpha(\prod B_j^{a_j})\le\prod p_j^{a_j}
$$
for every nonnegative integer vector $a$. Fix a finite array of slots of specified types. Each word may leave arbitrary slots blank. Require each pair to be distinguished in a slot filled by both. Then
$$
 \sum_{\text{words }v}\prod_j p_j^{-a_j(v)}\le 1, \tag{1}
$$
where $a_j(v)$ counts filled slots of type $j$.

Concatenate $k$ independently chosen words. Group by total counts $a$. For one class of size $M$, discard unused types and append blanks so that each retained type has $b a_j$ slots for some common integer $b\ge2$. Put $U=\prod B_j^{a_j}$. Concatenate $l$ copies of the class and fill the remaining slots, in order within each type, by an optimal code on $U^{(b-1)l}$. Different outer words remain distinguished. Equal outer words have identical holes. Consequently
$$
 M^l\alpha(U^{(b-1)l})\le\alpha(U^{bl}).
$$
Taking roots and limits gives $M\le\Theta(U)\le\prod p_j^{a_j}$. An all-blank class has size at most one. The $k$th power of the sum in (1) is at most the number of classes, polynomial in $k$. Take roots again.

In particular $\Theta(E_R\vee X)=\max(R,T)$ for $T=\Theta(X)$. Give each position separate slots for $I=E_R$ and $X$. The price pair $(R,T)$ works by slicing at the independent letters. Apply (1) for the upper bound and take either part for the lower bound.

**Deficit lemma.** If $T\le R-w$ with $w>0$, a code in $(E_R\vee X)^n$ containing an outside letter has size at most $R^n-w$.

For each $y\in I^n$ keep words agreeing with $y$ at every pure position of the word. Erase pure letters. The remaining partial words satisfy (1) with price $T$. If an outside word survives, the pure word $y$ cannot belong to the code, and the sum of $R^{-s}$ for surviving words with $s$ occupied slots is at most $T/R$. Otherwise it is at most one. Summing over $y$ counts each word once since it survives for exactly $R^s$ choices. One outside word affects at least $R$ choices, giving the assertion.

More generally a graph with a partition into $\alpha$ cliques can be inserted as an auxiliary factor. Partition the code into those $\alpha$ slices and project each injectively. The upper bound becomes $\alpha R^n-w$ if any outside letter occurs in the original positions. The pure maximum is $\alpha R^n$. This argument also applies to any finite product of such factors.

## 3. The change of two adjacency bits

Let $P_j$ denote a path on $j$ vertices. Set
$$
 U_+=2P_{2s+1},\qquad U_-=P_{2s}+P_{2s+2},\qquad B=2s+2,\quad s\ge1 .
$$
Transfer the last vertex of the first path to the end of the second. The unmarked path pairs have the same degree multiset and decks through $2s+1$. Indeed a connected type of order $j$ in that range can only be a path and has count $4s+2-2(j-1)$. To infer disconnected counts multiply the counts for one component and the remaining pattern. Group by the union of the two subsets. Overlaps have smaller order. Extra edges between disjoint subsets give fewer components. The target has positive coefficient given by the multiplicity of the chosen component. Induction on order and then component count proves equality. See also [Spinoza and West](https://dwest.web.illinois.edu/pubs/krecon.pdf).

Disjoint unions and joins with common marked graphs preserve this equality by splitting the sample. For products, order the sampled words and specify in each coordinate their equality partition and the labeled marked induced type on the distinct entries. Counts of these coordinate records are determined by the decks and multiply. Keep only records giving distinct words, read adjacency and marks from them, then forget the ordering. This proves the assertion for products with no extra cross-coordinate label comparisons.

Each path has an independent set of alternate letters and a partition into equally many cliques by pairing consecutive letters. Mapping cliques to symbols and symbols back to independent letters preserves all distinctions in each direction. Thus $U_+$ and $U_-$ can be replaced by $E_B$ and $E_{B-1}$ in any product calculation. The minus graph maps into the plus graph preserving distinctions and keeping outside letters outside.

For an arbitrary $g$-vertex graph $G$, choose integers $m\ge1$, $m\le L\le mg$, and put
$$
 s=mg,\quad R=L+B,\qquad J_\pm=E_R\vee(mG+U_\pm).
$$
Here $N=R+5s+2\le8s+4$, so the size and deck conditions hold. Both graphs have diameter two. For $r\ge1$,
$$
 \Theta(mG+E_r)=m\Theta(G)+r.
$$
Indeed expand at length $n$ into summands $\binom nk m^k r^{n-k}\alpha(G^k)$. Bound the last factor above by $\Theta(G)^k$ and below by $c_\epsilon(\Theta(G)-\epsilon)^k$ for all $k$, using the limit and a positive constant for the finitely many exceptions. The join formula now gives
$$
 \boxed{\Theta(J_+)-\Theta(J_-)=\min(1,\max(0,m\Theta(G)-L)).} \tag{2}
$$

Even large random samples can have similar laws. For $u\ge2$ uniform omissions, the total variation distance of the marked induced types is $O(N/u^2)$. Write $a=2s+1$ and find the first $2\le i\le a-1$ with letter $i$ on path one and $i+1$ on path two both omitted. Exchange the tails strictly after those letters. This gives the minus lengths without changing sampled edges. The first successful index is preserved, so this injection of successful deletion sets couples the uniform samples with at least that success probability. The number of successful pairs has mean $(a-2)u(u-1)/(N(N-1))$ and variance at most its mean by nonpositive covariance of disjoint pair indicators. Apply Chebyshev.

## 4. Proofs of the equivalences

Computability gives a decision by approximating both capacities within $1/8$. A decision gives the stated one-sided procedure. For the converse it suffices to separate $\Theta(G)\le a$ from $\Theta(G)\ge b$ for rationals $1\le a<b\le g$, tolerating either answer strictly between. Repeatedly take the two trisection points of the current interval and retain the corresponding two thirds. A singleton initial interval needs no query.

Search through multiples $m$ making $L=m(a+b)/2$ integral until
$$
 m(b-a)/2\ge\max(1,w(N)).
$$
The search terminates since $N=O_g(m)$ and $w$ is sublinear. In the low case the plus outside price is at most $R-w(N)$. The deficit lemma and the map from minus to plus give every finite code test, at **all** lengths. Both capacities are $R$. In the high case (2) gives the full unit change.

Run the finite tests by exhaustive enumeration. A failure forces the high answer under the original promise. Otherwise dovetail the one-sided procedure on this pair with enumeration of lengths satisfying $\alpha(G^n)>a^n$. Return low for the first procedure and high for the second. In the intermediate open interval the second search always terminates if the first does not. This last point is necessary because the constructed pair there may violate the promise. This proves Theorem 1.

If a computable horizon excludes unit instances, the constant low answer suffices after the finite tests. Conversely assume capacity computable. At each order $N$, for every labeled graph find a length with $\alpha(X^n)^{1/n}>\Theta(X)-1/2$ by dovetailing strict comparisons using approximations. Take the maximum of the finitely many found lengths. A unit instance would have plus capacity at least $R+1$ and hence fail a test. Finitely many exceptional orders could be removed by enlarging the horizon by a fixed constant, since there are finitely many pairs at those orders and every unit pair eventually improves. This proves Theorem 2.
