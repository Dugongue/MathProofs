# Exact matching on two-sided vertex expanders

## Claims and prerequisites

Consider a bipartite multigraph with $n$ vertices per side. On **both** sides suppose that
$$
 |N(S)|\ge (1+\alpha)|S|\qquad (|S|\le n/2),
 \qquad 0<\alpha\le 1.
$$
An expansion lower bound is supplied. We use deterministic ordinary matching, minimum-cost assignment, minimum cut and the following theorem as a black box.

* [Y. Cong, *A deterministic quasipolynomial algorithm for bipartite Exact Matching*, Theorem 1](https://hexagonmath.org/pdf/2612.10078v1) gives search for one prescribed red count on a bipartite multigraph in time $\exp((\log(2N))^{O(1)})$ in input length $N$.

All claims invoking that theorem depend on its correctness. It is used only on compressed instances or on graphs already within the same size bound. For context see also [Y. Ryuzaki, *A Combinatorial Subexponential Algorithm for Bipartite Exact Matching*](https://hexagonmath.org/2612.04953v1) for the expander setting. The proofs below do not require that algorithm.

For every fixed $\alpha>0$ and fixed $c$ we obtain the following deterministic polynomial-time results, including witnesses.

1. For arbitrary edge labels modulo $m\le (\log(2n))^c$, find a perfect matching with any prescribed label sum or decide that none exists.
2. For red and blue edges write $a,b$ for the minimum and maximum attainable counts. For an explicit margin $R=O_\alpha(\log^3(2n))$, every target in $[a+R,b-R]$ is decidable. No lower bound on $(b-a)/n$ is required.
3. If $b-a\le(\log(2n))^c$, the entire spectrum is computable. More generally this holds whenever the edge labels, after subtraction of row and column potentials, are polynomially bounded in $\log(2n)$ and are supported on edges incident to a supplied set of $\operatorname{polylog}(2n)$ vertices.

We first check for a perfect matching, handling empty instances directly. The constants in the polylogarithms are independent of the input. Section 5 extends these claims to larger parameter ranges and arbitrary finite abelian groups, including simultaneous modular quotas. No result here covers all endpoint targets on all expanders.

## 1. Compressing changes supported at designated vertices

**Compression lemma.** Suppose $t$ designated vertices meet every edge whose label is nonzero. There are at most $q$ distinct labels, including zero. The labels can be formal symbols with a distinguished neutral symbol. In polynomial time we can replace the graph by a bipartite multigraph of size polynomial in $1+t+q+1/\alpha$, preserving exactly the attainable multisets of nonneutral labels of perfect matchings. A witness in the new graph lifts by ordinary bipartite matching. Size here counts vertices and edges with the symbols as indices. Copies of a parallel edge with identical label may be discarded.

In particular the full graph can provide the expansion. No expansion hypothesis is imposed on the neutral edges alone.

**Proof.** Write $X$ for the designated vertices. Call all other vertices regular. A pattern first chooses disjoint edges inside $X$, and removes their endpoints. Each other designated vertex chooses one label and may use just its edges of that label to regular neighbors. Remove the other edges incident to designated vertices. The regular edges remain. These choices fix all labels of interest. We preserve feasibility simultaneously for every pattern, without enumerating patterns.

Put $h=t+\lceil t/\alpha\rceil+2$. A class of edges from one designated vertex to regular neighbors with a fixed label is short if it has at most $h$ distinct neighbors. On each side form a set $Q$ containing all designated vertices there and all regular vertices there that occur in any short class. Its size is at most $u=t+tqh$. Use the original graph as the output if $n\le 10(u+1)(h+1)$. We now assume the opposite.

For one pattern suppose that the remaining balanced graph has no perfect matching. If its order per side is $n'$, a deficient set of size at most $(n'+1)/2$ exists on one side. In fact an inclusion-minimal deficient set of size $s$ has $s-1$ neighbors, and the complement of those neighbors is deficient on the other side and has size $n'-s+1$. Take an inclusion-minimal deficient set $C$ within the smaller choice. Let $R$ be its regular vertices. Throughout the proof $N$ without a subscript denotes **original** neighbors.

Only designated opposite neighbors can be lost by $R$. If $|R|>n/2$, apply expansion to $\lfloor n/2\rfloor$ vertices of $R$. Even on losing $t$ neighbors their neighborhood exceeds $(n+1)/2-1$ by the size assumption, a contradiction. Otherwise expansion gives
$$
 (1+\alpha)|R|\le |C|-1+|X_{\rm opposite}|\le |R|+t-1.
$$
This also holds for $R=\varnothing$ when a deficiency exists. Thus $|C|\le h$. Every designated vertex of $C$ must have chosen a short class. In particular its surviving neighbors lie in the opposite $Q$.

We find a small set containing $R$ independent of the pattern. On the shore of $C$ maximize
$$
 F(S)=(1-3u/n)|S|-|N(S)\setminus Q|
$$
over sets of regular vertices, with $Q$ on the opposite shore. This is a minimum cut with source capacities $1-3u/n$ to the regular vertices, unit sink capacities from vertices outside $Q$ on the opposite side, and capacity $2n+1$ on the intervening original arcs. Use any maximizer $S_*$. If $u=0$ all costs are neutral and a one-edge neutral instance suffices. Otherwise $F(S)<0$ for $|S|>n/2$ by ordinary Hall in the original graph. For $|S|\le n/2$, expansion gives $F(S)\le u-\alpha|S|$. Consequently
$$
 |S_*|\le u/\alpha,\qquad |N(S_*)|\le |S_*|+u .
$$

To see that $R\subseteq S_*$ take any $U\subsetneq R$ and omit one vertex $v\in R\setminus U$. By minimal deficiency, $C\setminus\{v\}$ can be matched onto **all** $|C|-1$ pattern neighbors of $C$. Every vertex of
$$
 (N(R)\setminus Q)\setminus N(U)
$$
is one of these neighbors, and can only be covered by $R\setminus(U\cup\{v\})$. Here we used the short-class property of the designated vertices of $C$. Thus $F(R)-F(U)\ge 1-3u|R|/n>0$. The function $F$ is supermodular by submodularity of neighborhood size. If $R$ were not contained in $S_*$, applying this strict inequality at $U=R\cap S_*$ would give $F(R\cup S_*)>F(S_*)$, impossible.

Run these cuts for both shores. Keep both maximizers and all original neighbors of these maximizers. Also keep both sets $Q$ without taking any further neighborhoods. Denote the retained sets by $K_L,K_R$. They have size polynomial in the stated parameters. Add new vertices on each side to give both sides order $2(|K_L|+|K_R|)+2$. Use all original edges between retained vertices. Join the new vertices across the shores completely by neutral edges. Each retained regular vertex having an original neighbor outside the retained sets gets neutral edges to all new opposite vertices. Each retained designated vertex gets edges to all new opposite vertices for each class having an original neighbor outside the retained sets, with the label of that class. No other edges are added.

An original matching gives a compressed matching for the same pattern by replacing edges from retained vertices to outside by distinct new neighbors and completing the new-to-new edges. Conversely, for any infeasible original pattern the deficient set $C$ above is entirely retained. Its regular vertices have all original neighbors retained, and its designated vertices chose short classes whose regular neighbors were all retained. It thus has precisely the same pattern neighbors and stays deficient. From a compressed matching read the pattern and solve the corresponding original ordinary matching problem. This proves the lemma. $\square$

**Using the lemma.** For integer labels of absolute value at most $M$ with $M,t,1/\alpha$ polylogarithmic, the compressed graph is of polylogarithmic size after discarding duplicate edges. Add $M$ to each compressed edge, accounting for the fixed shift in the total. Replace an edge of resulting weight $w$ by a path of length $2w+1$ with fresh internal vertices. Color exactly $w$ odd-positioned edges red and everything else blue. A perfect matching either takes the odd positions, covering both old endpoints, or the even positions, covering neither. The replacement realizes the desired count. The graph has polylogarithmic encoding length after relabeling. Testing all possible compressed totals via Cong takes $\exp((\log\log(3n))^{O(1)})$ time apart from polynomial work in the original input. For modular labels use representatives in $[0,m-1]$ and test the corresponding totals. Potential adjustments change every matching total by the same computable amount.

## 2. Short connections and local improvements

For a reference matching $B$, identify row $i$ with its matched column $B(i)$. The edge from row $i$ to column $B(j)$ is an arc $i\to j$. The reference loops are available. Both directed in-neighborhoods and out-neighborhoods expand by the stated factor on sets up to half the order. A directed simple cycle exchanges the indicated rows simultaneously, with parallel alternatives allowed as loops. For edge labels $c$, give an arc the gain $c(i,B(j))-c(i,B(i))$, using the actual edges in a multigraph.

Set
$$
 s=\left\lceil\log_{1+\alpha/2}(2n)\right\rceil+1,\quad
 D=4s,\quad L=2D+1,\quad A(f)=\lceil 2f/\alpha\rceil+1.
$$
One may round $\alpha$ down to a dyadic lower bound within a factor two and use rational comparisons of powers.

**Connections.** Delete $f$ positions in the reference digraph. If $n>4A(f)^2$, all but at most $2A(f)$ of the surviving vertices have directed distance at most $D$ to one another in both directions in the surviving graph. Call these vertices good. Paths may pass through other surviving vertices. For $f=0$ every vertex is good without the size condition.

Indeed, a ball of size at least $A(f)$ grows by a factor at least $1+\alpha/2$ while it has at most half the vertices. Thus a start whose out-ball after $2s$ steps has size at most $n/2$ has an out-ball of size less than $A(f)$ after $s$ steps. If $A(f)$ such starts existed, their union of $s$-step out-balls would have size at most $A(f)^2$, although expansion from the whole set of starts makes it exceed $n/2$. Apply the same argument to in-balls. Suitable out-balls and in-balls intersect. For $f=0$ growth starts at a singleton. The good vertices are found by ordinary distances.

**Shortening a modular witness.** For any fixed matching $B$ and any matching $W$ one can deterministically preserve the label sum of $W$ modulo $m$ while reducing its number of row discrepancies from $B$ to at most
$$
 H(m)=(D+2)mL+4A(mL),
$$
provided $n>4A(mL)^2$. Discrepancies count distinct edges even for parallel alternatives. For $m=1$ the same argument, without a size condition, gives a chain from any matching to $B$ in which each step flips a single cycle of at most $L$ rows.

To prove this, at the current $W$ give an added arc in row $i$ score equal to the increase in the indicator of using the exact edge $B(i)$. Greedily collect disjoint simple cycles of at most $L$ rows with strictly positive total score. After some have been found let $F$ be their rows and $f=|F|\le mL$. The arcs of $B$ in $W$ coordinates form a permutation, with nontrivial parallel changes included. On each cycle made of discrepancies, a cycle of length at most $D+1$ disjoint from $F$ already improves the score. Otherwise consider starting vertices of consecutive segments of $D+1$ arcs on longer cycles. At most $(D+2)f$ starts in total either belong to short cycles meeting $F$ or have their segment meet $F$. At most $4A(f)$ further starts have a surviving but nongood endpoint, since both the start and the endpoint maps are injective. With more than $H(m)$ discrepancies there is an eligible segment unless an improving short cycle was already found. Close that segment by a path of at most $D$ arcs in the surviving digraph. Its score is positive since every segment arc gains one and every return arc loses at most one. Decomposing the closed walk gives an improving simple cycle of length at most $L$ avoiding $F$.

Thus if needed we obtain $m$ disjoint improvements. Some nonempty consecutive sublist has gain zero modulo $m$ by comparing the $m+1$ prefix sums. Flip that sublist. This reduces discrepancies strictly, and repetition takes at most $n$ iterations. For the chain claim simply use $F=\varnothing$, when there are no bad endpoints and any nonzero discrepancy gives an improving cycle. $\square$

## 3. Reducing modular matching to compressed instances

We give a common observation for integer and modular gains. Starting from any fixed matching $B$, greedily find disjoint cycles of length at most $L$ having nonzero gain in the chosen group. At each search use paths with length and accumulated gain as extra states, starting at every surviving vertex. In the integer application gains per arc are in $\{-1,0,1\}$, so only $[-L,L]$ is needed. A nonzero closed walk splits into simple cycles of which at least one has nonzero gain. Delete the rows of the cycle found and continue until the desired number is reached or the search fails.

If the search fails after deleting a set $F$ of $f$ positions, apply the connections lemma to the remainder. Assume $n>4A(f)^2$. Take a good root and paths of length at most $D$ from it to each good vertex $i$, with gains $p_i$. Set other $p_i$ to zero. For a good-to-good arc $i\to j$,
$$
  p_i+c(i,B(j))-c(i,B(i))-p_j=0 .
$$
Indeed, close the root path through this arc and the root path to $j$ by the same short return. Both walks have length at most $L$, so both have gain zero. This argument uses walks entirely outside $F$ but permits nongood intermediate positions. Thus the adjusted labels on the left have total on any matching $M$ equal to $c(M)-c(B)$, and are supported at the rows and matched columns of at most $f+2A(f)$ exceptional positions. In the integer case their magnitudes are at most $2D+1$.

**Modular algorithm.** Reduce to the case of a positive integer $m$, and use ordinary matching at $m=1$. Fix any reference matching $B$. Greedily seek
$$
  m\big(H(m)+m+1\big)
$$
disjoint cycles with nonzero gain modulo $m$. If the search fails then $f$ is polylogarithmic and the preceding observation and compression lemma solve the problem. If the specified number is reached then some nonzero gain $d$ occurs at least $H(m)+m+1$ times among the disjoint cycles. Set $g=\gcd(m,d)<m$. Recurse on the original graph for the requested label sum modulo $g$. Failure implies impossibility modulo $m$. On success shorten the answer toward $B$ preserving its label sum modulo $g$. It now differs at at most $H(g)\le H(m)$ positions. At least $m$ of the selected cycles of gain $d$ are untouched and hence are available with exactly the same gains in this matching. Flipping a suitable number from $0$ to $m/g-1$ realizes the requested residue modulo $m$, since $d$ generates the subgroup of multiples of $g$.

There is just one recursive call with modulus at most half as large. All greedy packing, adjustment and recovery steps are polynomial. Whenever a size condition $n>4A(f)^2$ or $n>4A(mL)^2$ needed above fails, the original order is itself bounded by a polynomial in $m,1/\alpha,\log(2n)$. Reduce labels to residues and discard duplicate edges, then use the same weighted version of Cong directly on that instance. This justifies the claimed running time without requiring an unspecified size threshold.

This argument also gives the following useful output specification. For any supplied reference matching, if the residue is feasible, the answer can be shortened toward that reference to within $H(m)$ discrepancies under the shortening lemma's size condition.

**Narrow spectrum.** For integer red counts and any $B$, every family of disjoint nonzero-gain cycles contains at most $b-a$ members. Indeed, flipping just the positive ones and just the negative ones gives two matchings differing in count by the sum of the absolute gains. Thus when $b-a$ is polylogarithmic a maximal family of short nonzero-gain cycles always permits integer compression by the preceding observation, or the original graph is itself small. This gives the entire spectrum.

## 4. Interior exact matching without a spread assumption

Define explicit parameters
$$
 H=H(L),\quad R=H+L^2+2L+2,\quad
 J=R+H+L^2+2,\quad
 T=(L+1)J+H+2L+2 .
$$
We decide every $k$ satisfying $a+R\le k\le b-R$. In fact the proof uses only the displayed bounds on short gains, lengths and discrepancies. For fixed $\alpha$, $D,L=O_\alpha(\log(2n))$ and $R=O_\alpha(\log^3(2n))$.

Construct the chain of short flips from a minimum matching to a maximum matching using Section 2. Counts may go down, but the absolute size of each step is at most $L$. Stop at the first matching of count at least $k+R$, and start at the last preceding matching of count at most $k-R$. Discard both ends of this subchain. Its first remaining matching has count at most $k-R+L$, and its last has count at least $k+R-L$. Every remaining count lies strictly between $k-R$ and $k+R$. The subchain has remaining matchings since $R>L$.

At each remaining reference matching $B$, greedily seek $2LT$ disjoint nonzero short exchanges with integer gains. If this fails, integer compression as in Section 3 solves the full problem because fewer than $2L^2T$ positions were deleted. Otherwise at least $T$ disjoint cycles have the same signed gain in $[-L,L]\setminus\{0\}$. Record one such family and its sign. As before a failed size assumption with these polylogarithmic parameters is handled by direct solution of the small instance.

If the first sign is positive, take that first matching $B$ with gain $p>0$. Decide the desired count modulo $p$ on the original graph. A negative answer rules out an exact witness. Otherwise shorten the returned matching $W$ toward $B$, obtaining at most $H$ discrepancies. Then
$$
  0< R-L-H \le k-c(W)\le R+H,\qquad
  k-c(W)\equiv 0\pmod p.
$$
At most $H$ recorded cycles have been touched. Flip $(k-c(W))/p$ of the remaining ones to obtain the target. The case where the last sign is negative uses the last matching and the reverse inequalities, or equivalently interchanges the two colors.

In the remaining case the first sign is negative and the last sign is positive. There must be adjacent recorded matchings with signs negative then positive. Use the positive one as $B$ and denote its recorded gain by $p$. At least $T-L$ of the preceding matching's recorded cycles of gain $-q<0$ survive unchanged at $B$, since one step changes at most $L$ rows. Each family is internally disjoint. Cycles of different families may intersect.

Again solve modulo $p$ and shorten to $W$. Put $\Delta=k-c(W)$, so $|\Delta|\le R+H$ and $p$ divides $\Delta$. For $\Delta\ge0$ just use $\Delta/p$ positive cycles. Otherwise choose $u$ to be the least nonnegative multiple of $p$ satisfying $uq\ge -\Delta$, and let $v=(\Delta+uq)/p$. Then $0\le u,v\le J$ since $u<-\Delta/q+p$ and $0\le v<q$. Flip $u$ available negative cycles, then $v$ available positive cycles. There are enough because shortening touches at most $H$ members of either family and each chosen negative cycle meets at most $L$ members of the positive family. Specifically $T-L-H\ge J$ and $T-H-LJ\ge J$. The resulting change is $-uq+vp=\Delta$.

All affirmative outputs are explicit perfect matchings. Negative answers come only from the full compressed spectrum or from impossibility modulo a divisor test that every exact witness must pass. This completes the proof. $\square$

## 5. Further range and simultaneous modular quotas

Put $\ell=\log\log(16n)$. The bounds called polylogarithmic in statements 1 and 3, and the bound on $1/\alpha$ throughout, can all be increased to $\exp(O(\ell^c))$ for any fixed $c\ge1$. In statement 2 use the explicit formula for $R$ when $\alpha$ varies. Moreover in statement 1 the label group can be any finite abelian group $G$ of order $m$ within the enlarged bound, given by its addition table with a specified identity. Thus one may prescribe several modular sums when the product of the moduli meets this bound.

Here are the algorithmic details. In Section 2 the shortening argument uses only equality of two prefix sums among $m+1$ of them. In Section 3 the nonzero closed-walk search uses the elements of $G$ as gain states. If a nonzero gain $d$ is repeated sufficiently often, recurse in the quotient by the cyclic subgroup generated by $d$, constructing cosets by the addition table. This quotient has order at most $m/2$. Shortening preserves the quotient sum. The remaining error in $G$ is then an integer multiple of $d$ obtainable using at most $m-1$ surviving copies. The connections and potential arguments use only addition and subtraction in the group.

For the compressed instance of side size $n'$ choose a generating list $z_1,\ldots,z_r$ by repeatedly adding an element outside the current subgroup. Each step at least doubles subgroup size, so $r\le\log_2 m$. Express every element as $\sum_j d_j z_j$ with $0\le d_j<m$, by enumerating the subgroup and the translates by multiples of the new generator at each step. Use canonical choices of these expressions. If $m=1$ no encoding is needed. Otherwise each edge receives nonnegative integer weight
$$
 w=\sum_{j=1}^r d_j(1+n'm)^{j-1}.
$$
There are no carries in a sum of $n'$ weights. Its digits determine the sum in $G$ whether or not the generators are independent. Test all totals up to $(1+n'm)^r$ and accept any witness whose digits give the requested group element. This uses the weighted path replacement in Section 1.

Every graph on which the external quasipolynomial theorem is used has side size, label range and edge count bounded by $\exp(\ell^{O(1)})$ even after the digit and path conversions. Indeed before the conversions these quantities are bounded by fixed polynomials in the parameters, $\log(2n)$ and $1/\alpha$, and the digit exponent $r$ is $\ell^{O(1)}$. Reindex all vertices when forming these inputs. A quasipolynomial in $\exp(\ell^{O(1)})$ is still $\exp(\ell^{O(1)})$, hence polynomial in $n$. This also covers the number of tested totals, and all other steps have polynomial bit complexity.

## Scope

The shortening argument uses expansion in both directions, and the label compression lemma uses the same expansion for small Hall deficiencies on either shore. The endpoint margin remains significant when one endpoint is near the desired quota and the other is distant. These arguments do not prove deterministic polynomial time for unrestricted bipartite Exact Matching.
