# One use of a channel can unlock every power of another

A finite list of finite graphs need not have a finitely generated set of schedules attaining Shannon capacity. In fact two channels suffice. For every $\varepsilon>0$ there are connected graphs $X,Y$ of diameter two with the same integer capacity $R$ such that, for every $n\ge1$,

$$
\alpha(Y^n)\le\varepsilon R^n,\qquad
\alpha(XY^n)=R^{n+1}.
$$

Every mixed product has the product of the capacities. One use of $X$ recovers an arbitrarily large factor in message count simultaneously at all lengths, even though $X$ already attains its own capacity. Theorem 1 realizes ideals of finitely generated monoids. Theorems 2 and 3 give quantitative control, including a uniform loss for every failed schedule of any upward closed activation rule.

## 1. Schedules and the general result

All graphs are finite, simple and nonempty. Juxtaposition denotes strong product. A code is a set of words in which each distinct pair has a position with distinct nonadjacent letters. Write $\alpha$ for its maximum size and $\Theta(F)=\lim_{n\to\infty}\alpha(F^n)^{1/n}$ for Shannon capacity. The limit equals the supremum by supermultiplicativity. The empty product has one vertex. For a schedule $n\in\mathbb N_0^s$ put $F(n)=\prod_i F_i^{n_i}$ and $|n|=\sum_i n_i$.

**Theorem 1.** Let $M\subseteq\mathbb N_0^s$ be any finitely generated additive monoid and $I\subseteq M$ any ideal, meaning $I+M\subseteq I$. For some connected diameter-two graphs and integer $R>1$,

$$
\Theta(F(n))=R^{|n|},\qquad
\alpha(F(n))=R^{|n|}\ \Longleftrightarrow\ n\in\{0\}\cup I.
$$

In particular every upward closed rule on nonzero schedules works. For example with three channels one can require either two uses of the first and three of the second, or five of the third. One can also require $(u,v)$ to satisfy $u>v$ by taking $M=\{u\ge v\}$ and $I=(1,0)+M$. As throughout, the zero schedule attains automatically.

If $M$ has generators $g_1,\ldots,g_d$, every ideal is a finite union of translates $a+M$. Indeed its inverse image in $\mathbb N_0^d$ under the generator map is upward closed and thus has finitely many minimal elements. To see finiteness, every infinite sequence of natural numbers has an infinite nondecreasing subsequence, and one can extract such subsequences successively in each coordinate. Every element dominates a minimal one by descent. We can take the translating elements nonzero for a proper ideal, use the empty list for the empty ideal, and handle $I=M$ directly.

## 2. Two prices for a graph

We use complementary symplectic graphs, following the approach of [Mergen](https://www.gokhanmergen.com/agentic-information-theory/papers/shannon-union-antiflag.html). On the nonzero even-weight vectors of length $2d+1$ over the binary field, $G_d$ joins distinct perpendicular vectors and $H_d$ joins pairs with dot product one. Write $q=2^d$, $a=2d+1$, $b=q-1$, $t=q^2-1$ with $d\ge3$. Each of the following rows bounds the code size in any product by the product of the indicated prices, even across dimensions.

| Bound | $G_d$ | $H_d$ |
|---|---:|---:|
| Binary | $a$ | $t/a$ |
| Real | $t/b$ | $b$ |

Indeed the binary matrix $1+u\cdot v$ is the Gram matrix of $\mathbf1+u$ and fits $G_d$, with diagonal one and zeros on distinguished pairs. Its tensor products restrict to identity matrices on codes. On $H_d$ the adjacency matrix $A$ has row sum $q^2/2$ and $A^2=(q^2/4)(I+J)$, where $J$ is all ones. The form on the even subspace is nondegenerate alternating, and distinct nonzero vectors give independent linear functionals. Checking constants and their orthogonal complement gives $I+2A/q\succeq J/b$. Tensor these positive semidefinite inequalities, restrict to a code and test on the all-ones vector.

To complete the binary bound restrict the $H_d$ positions independently to random cliques of size $a$, then project away those positions. The surviving code projects injectively to a code, and each letter survives with probability $a/t$. Such cliques come from $\mathbf1+e_i$ and uniform symplectic transformations, which act transitively by extension to a symplectic basis. For the real bound use random cliques in $G_d$ from a totally isotropic $d$-space minus zero. Finally $G_dH_d$ carries the diagonal code of size $t$, meeting both prices.

### Mixing parts

In a join, different parts are completely adjacent. Let each position offer a join of blocks, with positive prices $p(B)$ bounding every product of blocks including repetitions. For any code $C$ in the product of joins,

$$
\sum_{w\in C}\prod_i p(B_i(w))^{-1}\le1. \tag{1}
$$

Take $h$ copies of the code and group by counts $a_j$ of each block type, labeling parts separately when necessary. For a group of size $L$, allocate separate slots by position and type. Words specify only their chosen slots, and two distinct words have a distinction in a slot specified by both. Omit unused types and pad the slot counts to $c a_j$ for a common integer $c\ge2$. Put $U=\prod_j B_j^{a_j}$. Concatenate $l$ group words and fill the blanks in type order with a maximum code on $U^{(c-1)l}$. Equal outer choices have identical blank locations. Hence

$$
L^l\alpha(U^{(c-1)l})\le\alpha(U^{cl}).
$$

Taking roots and limits yields $L\le\Theta(U)\le\prod_j p(B_j)^{a_j}$. Thus each group contributes at most one to the $h$th power of the sum in (1). There are polynomially many groups in $h$, proving (1). Disjoint copies of a block multiply either price by the copy count, by partition into copy indices.

## 3. Testing finitely generated monoids

We first construct a family for any finitely generated monoid $T$ of schedules, including the zero monoid. A position offers ordinary choices labeled by vectors in $\mathbb Z^D$. Arrange that a choice in every position can sum to zero exactly on $T$. For every nonzero generator, list its channel occurrences. Give the first $l-1$ of its $l$ occurrences distinct fresh unit vectors and the last the negative of their sum. Offer each label in the indicated channel. Vanishing requires equal use counts for all occurrences of that generator, which proves the assertion. Reserve one further coordinate $e$ unused here.

For each coordinate choose a different dimension of the form $d=3j+1$, $j\ge1$, such that the numbers $r=(q+1)/a$ are multiplicatively independent. In fact take consecutive $j$ starting at one. By the classical Zsigmondy theorem applied to $2^{2d}-1$ there is a prime with order of $2$ equal to $2d$ since $2d\ge8$. It divides $q+1$ and exceeds $2d+1$ because the latter is composite. Thus it misses all earlier numerators and all denominators through that index. Use the largest index in a putative relation.

Implement a vector $v$ by taking two $G$ factors per positive unit and two $H$ factors per negative unit in their respective dimensions. The geometric mean price $P_v$ is rational since a pair of $G$ factors costs $at/b$ and a pair of $H$ factors costs $bt/a$. Choose an integer $B>1$ divisible by all reduced numerators of these prices and take $B/P_v$ disjoint copies. The resulting two prices are $B\exp(\mp z(v))$ with $z(v)=\sum_j v_j\log r_j$. Join the offered blocks. A zero sum pattern sends $B^{|n|}$ messages by the diagonals and copy indices.

Add one more option per position to guarantee capacity. In coordinate $e$ put $W=bG+aH$, with addition denoting disjoint union and coefficients denoting copies. The sums of the individual geometric mean prices in the two groups are both $\sqrt{abt}$. Expanding disjointly and using the geometric mean bound shows $\Theta(W^2)\le4abt$. At length $2l$ the equal-count patterns send $\binom{2l}{l}(abt)^l$ messages, giving equality in the limit. Take $B$ also divisible by $4abt$ and use $B/(4abt)$ copies of $W^2$ for the extra option. This option alone has capacity $B$.

Expand the extra option into its individual disjoint terms. Each has prices $p\exp(\mp z(v))$ where $p$ is its geometric mean price, $v$ equals $e,0,-e$ for $GG$, mixed, $HH$ respectively, and $\sum p=B$. Independently at each position keep just one such term at random with probability $p/B$, keeping all ordinary blocks. Apply (1) to the surviving code with each price system, average the inequalities and then take expectations. For extra terms the survival probability cancels the factor $1/p$, giving

$$
\sum_{w\in C}\cosh\left(z\left(\sum_i v_i(w)\right)\right)\le B^{|n|}.
$$

This proves the upper bound, also under every repetition, and equality forces every word to have zero vector sum. Equality also forces tightness for every selection in the averaging. Select a $GG$ term at every position. Some word must survive, and its reserved coordinate forces it to be entirely ordinary. This proves the finite generation construction.

## 4. From a finite test to an infinite set of generators

Replace each channel by a disjoint union of two tagged channels carrying bits zero and one. The preceding construction applies to any finitely generated monoid $T$ on the $2s$ tagged channels. At schedule $n$ the product splits into $2^{|n|}$ mutually distinguishable pieces. Its independence number is the sum of theirs. Thus it meets $(2B)^{|n|}$ exactly when **every** tagging passes the test $T$. The capacity is always $(2B)^{|n|}$ since each channel contains the same extra option in each tag and the upper bound applies to repetitions.

Use as $T$ the tagged schedules whose projection belongs to $M$ and whose total bit sum is even or whose projection belongs to $I$, with membership in $M$ required throughout. This monoid is finitely generated. Lift each generator of $M$ in every possible tagging. An even total can be generated by even lifts and pairs of odd lifts, by decomposing and distributing the tags. For schedules projecting into $a+M$, take a tagged copy of $a$ and allow it to absorb at most one odd lift. All remaining lifts can be grouped as before. These finitely many generators stay inside $T$ by the ideal property. When $I=M$ take all lifts directly.

Every positive-length schedule admits an odd tagging. Hence universal acceptance is precisely the rule in Theorem 1. Adding a universal vertex to each final graph preserves all product code sizes by replacing it with an old letter. The two tags guarantee nonadjacent vertices, so the diameter is two.

## 5. A uniform formula for the fraction of messages recovered

**Theorem 2.** Let $A_1,\ldots,A_s$ be any nonempty subsets of $\mathbb Z/k\mathbb Z$, $k\ge2$, and fix $\delta>0$. There are connected diameter-two graphs of common integer capacity $R$, again with multiplicative capacities, such that for every nonzero schedule, writing $f(n)=|n_1 A_1+\cdots+n_s A_s|/k$ with repeated sumsets,

$$
f(n)\le\frac{\alpha(F(n))}{R^{|n|}}
\le f(n)+\delta(1-f(n)).
$$

The same graphs work at all lengths. For $\delta<1$ the exact attaining schedules are those whose sumset covers the group, together with zero.

Use a single dimension $d$ sufficiently large that for $x=2^{\lfloor d/2\rfloor}$ both $x/a$ and $(q+1)/x$ exceed $2/\delta$ and one. Give $G,H$ intermediate prices $x,t/x$. At each channel take the disjoint union of $k$ tags $c=0,\ldots,k-1$. Within each tag make a join over $u\in A_i$ represented between zero and $k-1$ and $j\in\{-1,0,1\}$. Assign the integer

$$
v=c-u+kj.
$$

Use $G^v$ for $v\ge0$ and $H^{-v}$ otherwise. Take enough disjoint copies to bring every intermediate price to the same integer $B>1$, possible by clearing the finitely many reduced numerators as before.

For a fixed tagging a zero sum pattern exists exactly when the sum of the tags lies in the indicated sumset. Indeed after choosing representatives the required correction in multiples of $k$ has magnitude at most $|n|$ and can be distributed among the $j$ choices. Balanced patterns attain $B^{|n|}$ by diagonals. Conversely (1) at the intermediate prices bounds every code by this number, since geometric interpolation of the two product bounds is valid. Averaging (1) at the endpoints shows each word of total charge $z$ costs

$$
\tfrac12\left((x/a)^z+(x/(q+1))^z\right)
$$

against the budget $B^{|n|}$. This exceeds $1/\delta$ whenever $z\ne0$. Thus a failing tagging transmits at most $\delta B^{|n|}$ messages. Under uniform tags the sum is uniform whenever the schedule is nonempty. Summing gives the claimed bounds with $R=kB$. Since every repeated nonzero schedule has $f\ge1/k$, taking roots proves the capacity formula. Add universal vertices as in Theorem 1.

For the opening assertion take $A_X$ equal to the whole group and $A_Y=\{0\}$, and choose $1/k+\delta<\varepsilon$ with $\delta<1$. Each $(1,n)$ is indecomposable in the attaining monoid, since every nonzero attaining schedule uses $X$. This proves failure of finite generation.

More generally with $A_i=\{0,\ldots,w_i\}$ and $0\le w_i<k$, the fraction is within $\delta$ of

$$
\min\left(1,\frac{1+\sum_i w_i n_i}{k}\right).
$$

Thus arbitrary positive integral thresholds with nonnegative integral weights, with the entire growth curve below the threshold, are available by taking $k$ one larger than the threshold and truncating weights at the threshold.

## 6. Arbitrary activation rules with a uniform loss

**Theorem 3.** For any upward closed $U\subseteq\mathbb N_0^s$ and $0<\varepsilon<1$, graphs as in Theorem 2 exist such that every schedule in $U$ attains and

$$
\alpha(F(n))\le\varepsilon R^{|n|}\qquad (n\notin U,\ n\ne0).
$$

Here several distinct ways of unlocking full capacity are allowed. Remaining just one use short of every available route can cost an arbitrarily large factor.

Write $U$ as a finite conjunction of clauses, each a disjunction of thresholds $n_i\ge h_i$ with $h_i>0$ for $i$ in some nonempty set $J$. This follows by taking the minimal elements as in Section 1, expressing domination of at least one as a disjunction of conjunctions and distributing. Keep the smallest threshold for repeated tests on the same variable in a clause. For the empty or full rule use singleton or full sets respectively in Theorem 2, with $1/k+\delta<\varepsilon$.

For one clause take the grid

$$
D=\prod_{i\in J}\{1,\ldots,h_i\}.
$$

At each cell $d$ place a cyclic group of prime order $p_d$, using different primes throughout all clauses. On their product over this grid, let $A_i$ for $i\in J$ be the union of $h_i$ subgroups, one for each slice $d_i=j$. The subgroup allows arbitrary entries on its slice and requires zero elsewhere. For channels outside $J$ take the zero subgroup.

If any threshold is met, there are enough uses to take every slice in that direction and thus obtain the full group. If all tests fail, any choice of one slice per use misses a cell. Indeed in each direction pick a slice index never chosen. The cell at this tuple of indices belongs to none of the chosen slices. Every resulting sum therefore vanishes somewhere, so the density of the sumset is at most $\sum_{d\in D}1/p_d$. Choose primes so this is below $\varepsilon/2$ in each grid.

Take the Cartesian product of the sets for each channel across all clauses. Repeated sumsets factor exactly because choices in each grid are independent. The group is cyclic by the Chinese remainder theorem. Full density now corresponds to satisfying every clause, and failure of even one clause leaves density below $\varepsilon/2$. Theorem 2 with $\delta=\varepsilon/2$ proves the claim.

The proofs are informal. The first construction covers ideals in finitely generated monoids. Whether all sets of attaining schedules for finite graph families are semilinear is left open here.
