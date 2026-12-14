# Proper hat guessing on books

In $B_{k,n}$ the $k$ spine vertices form a clique. Each of the $n$ pages is adjacent to every spine vertex and to no page. In a proper coloring adjacent hats differ. Each player sees the ordered colors of the neighbors and simultaneously guesses their own color. A strategy wins if every proper coloring has at least one correct guess. Write $\operatorname{HGP}$ for the maximum winning palette size.

**Results.** We address [Zhai, §§9.1–9.2](https://arxiv.org/pdf/2607.25274#page=15) and give three cases of [Adriaensen et al., Problem 7.3](https://arxiv.org/pdf/2603.04909#page=10).

* Conjecture 9.1 is false. With two spines and six pages the value is **eight**. With seven pages it is at most nine. With eight or nine pages it is at most ten. The conjectured values are nine, ten, eleven and eleven. The least page count at which eleven colors are possible lies between **10 and 3076** inclusive.
* No full Cartesian box is extremal for any $k\ge3$. Put $m_k=1+\sum_{i=1}^k i^i$. The limiting value $C_k=\sup_{n\ge1}\operatorname{HGP}(B_{k,n})$ satisfies
$$
 m_k+2k\le C_k\le m_k+k^2\qquad(k\ge3).
$$
* We obtain $C_3=42$, $C_4=305$ and $C_5=3439$. The upper bounds are explicit. The matching lower bounds use an integer enumeration given below and in [check_books.py](Checks.md). We leave the exact value for $k\ge6$ and the exact two-spine stabilization point open.

## 1. A random palette obstruction

**Lemma.** If a strategy wins on $q$ colors, then for every $2\le t\le q-k$,
$$
 (q-t-k+1)(1-1/t)^{nt/(q-k)}\le k. \tag{1}
$$

Choose a uniform $t$-set $A$ from the $q$ colors. Conditional on $A$, color the pages independently and uniformly from $A$, obtaining a vector $z$. Consider only ordered spine tuples $x$ with distinct colors outside $A$, even if some colors in $A$ never occur on the pages. Such a tuple survives if every page guesses incorrectly on it.

Fix $x$ and condition on $A$ avoiding $x$. The page guesses depend only on $x$. The number $D$ of these guesses belonging to $A$, counted with multiplicity, has mean at most $nt/(q-k)$. Given $A$, the survival probability is $(1-1/t)^D$. Convexity and monotonic decrease bound its conditional average below by $(1-1/t)^{nt/(q-k)}$. Writing $(u)_j$ for a falling factorial, the expected number of survivors is at least
$$
 (q-t)_k (1-1/t)^{nt/(q-k)},
$$
since each $A$ has $(q-t)_k$ eligible tuples. Yet for each fixed $A,z$, each spine vertex can guess correctly on at most $(q-t)_{k-1}$ of them, one per possible view. Every survivor needs a correct spine guess. Division proves (1).

For $k=2,q=11,n=9,t=3$ the left side is $7(2/3)^3=56/27>2$. For $k=2,q=10,n=7,t=2$ it is $7/2^{7/4}>2$ since $7^4>2^{11}$. A win with more colors restricts to fewer by replacing guesses outside the smaller palette arbitrarily. A win with fewer pages extends to more by ignoring the extra pages.

Taking $t=\lfloor\sqrt q\rfloor$ in (1) yields $n\ge(1-o(1))q\log(q/k)$ along any family of wins with $q/k\to\infty$, since $-t\log(1-1/t)\to1$.

### Balanced page colors and the six-page value

Choose two ordered distinct colors uniformly, giving the first to a uniform $m$-subset of the page positions and the second to the other $b=n-m$ positions, where $1\le m\le b$. Put $v=q-k\ge b$ with $v\ge2$. We may suppose every page guesses outside the visible tuple, since guesses in that tuple cannot win. For a fixed eligible spine tuple, let $d$ be $n$ minus the number of distinct guesses. For a given split let $r,s$ be $m,b$ minus the numbers of distinct guesses in the respective groups. The number of ordered pairs of legal colors leaving the tuple surviving equals
$$
 (v-m+r)(v-b+s)-(v-n+d).
$$
The subtraction excludes equal pairs. Join the positions guessing each given color into a tree, yielding a forest with $d$ edges. Each edge has probability
$$
 \beta=\frac{m(m-1)+b(b-1)}{n(n-1)}
$$
of having both ends in one group. The count of such edges is at most $r+s$ by acyclicity within each color and each group. Thus the mean number of surviving pairs is at least
$$
 (v-m)(v-b)-(v-n)+((v-b)\beta-1)d. \tag{2}
$$
For $k=2,q=9,n=6,m=b=3$ this is at least $15$, since $\beta=2/5$. As in (1), divide by $v(v-1)=42$ and multiply by the number of eligible tuples. The expected number of survivors is at least $7\cdot6\cdot15/42=15$, above the capacity $2\cdot7=14$. Combining with [Zhai's eight-color construction, §6](https://arxiv.org/pdf/2607.25274) proves $\operatorname{HGP}(B_{2,6})=8$.

For $k=2,q=10,n=8,m=b=4$, (2) gives $16+5d/7$ out of $56$, while capacity is $16$ on $56$ eligible tuples. Thus a winning strategy with legal guesses would have to use all eight legal guesses on every tuple, and every balanced two-color page vector would leave exactly sixteen survivors.

## 2. Minimal obstructions and page budgets

We recall the guarding criterion of [Zhai, Theorems 3.6 and 3.8](https://arxiv.org/pdf/2607.25274#page=5) in a matching formulation. For a nonempty finite set $P$ of proper spine tuples let $N=|P|$, let $s$ count the different colors in its entries, and put $p_i=|\pi_i P|$ where $\pi_i$ deletes entry $i$. Call $P$ deficient if $N>\sum_i p_i$.

Fix the page vector $z$. On the proper spine tuples avoiding the colors of $z$ where all pages guess wrong, assign each tuple to one view $(i,\pi_i x)$ to prescribe a correct guess. Two different tuples cannot use the same view. Hall's marriage theorem gives a strategy for this vector precisely when no deficient subset remains. The spine players see $z$, so the choices for different vectors are independent.

A page guards $P$ when its guesses on $P$ include every color outside the support of $P$. If no page guards $P$, each page can choose a color outside the support missed by its guesses, leaving all of $P$ surviving. Conversely if all of $P$ survives, no page guards it. Thus the minimum number of pages needed, subject to having at least one, is a set cover problem. Its elements are the inclusion-minimal deficient sets on $q$ colors. Each possible page function covers the sets it guards. A deficient set with $N+s<q$ cannot be guarded. Otherwise one can guard that set with one dedicated page, assigning the $q-s$ missing colors to distinct tuples. Consequently
$$
 C_k=\min_{P\ {\rm deficient}}(N+s).
$$
Indeed for larger palettes an obstruction embeds, and at equality finitely many pages suffice. The minimum ranges over arbitrary finite alphabets. It suffices to consider inclusion-minimal deficient sets.

For such a minimal set,
$$
 \sum_i p_i=N-1,\qquad s\ge2k. \tag{3}
$$
Removing a tuple leaves at most as many tuples as views, proving the first assertion. Each view is shared by at most $s-k+1$ tuples. Thus $\sum_i p_i\ge kN/(s-k+1)$, proving the second. Moreover **each nonempty layer obtained by fixing one coordinate is deficient in the other coordinates** for $k\ge2$. Removing its $v$ tuples loses at least the sum of the layer's projection sizes in the remaining directions, since those views retain the fixed coordinate. At most $v-1$ views can be lost by minimality and (3). Every coordinate takes at least two values since a constant coordinate alone gives $N$ views.

## 3. The size threshold and a construction with shared colors

Let $\sigma_d(u)$ be the least sum of coordinate projection sizes of $u$ unrestricted points in dimension $d$. We recall why the first $u$ with $\sigma_d(u)<u$ is $m_d$. For $d=1$ every nonempty set projects to one point. For $d\ge2$ the Loomis–Whitney inequality and the arithmetic-geometric mean give $\sigma_d(u)\ge d u^{(d-1)/d}\ge u$ for $1\le u\le d^d$. By [Lev and Rudnev, Theorem 1 and (9)](https://arxiv.org/pdf/1610.02504#page=4), in the next layer
$$
 \sigma_d(d^d+v)=d^d+\sigma_{d-1}(v),\qquad 0\le v\le d^{d-1}.
$$
This is the initial segment consisting of a cube and a layer on one face. Since $m_{d-1}\le d^{d-1}$ by induction (use $(j+1)^j-j^j\ge j^{j-1}$), the threshold follows. The additional issue for proper tuples is the number of colors required.

Use $[d]=\{1,\ldots,d\}$ and define
$$
 P_1=[2],\qquad P_d=[d]^d\ \cup\ (\{d+1\}\times P_{d-1}).
$$
The new layer is contained over the old face, since $P_{d-1}\subseteq[d]^{d-1}$. Its contribution to the sum of projections is exactly the projection sum of $P_{d-1}$. The cube contributes $d^d$. Hence $|P_d|=m_d$ and its projection sum is $m_d-1$.

For $d\ge3$ assign the $d$ coordinates disjoint palettes of $d$ colors each for the cube. For the additional first-coordinate symbol use the color assigned to symbol $d$ of the **last** coordinate. It never occurs there in the new layer, since the last coordinate of $P_{d-1}$ is at most $d-1$. Relabeling is injective within each coordinate, so the projection counts are unchanged. This proves the upper bound. The size threshold and (3) give the lower bound.

A proper full product of sets with sizes $b_i$ requires disjoint palettes. If $\sum_i 1/b_i\ge1$, every subset has projection sum at least its size, since the projection in direction $i$ has fibers of size at most $b_i$. Otherwise the whole box is deficient, so its size is at least $m_k$, and Cauchy–Schwarz gives $\sum_i b_i>k^2$. Thus every non-coverable full box has strictly greater cost than our construction.

## 4. Counting colors that cannot be shared

In coordinate $i$ let $\ell$ be the number of different colors and let $v$ be the size of the layer using color $c$. Call this occurrence of $c$ heavy if $\ell v>(\ell-1)p_i$. **A color can be heavy in at most one coordinate.** Indeed if it occurs $w$ times in another coordinate $j$, those tuples project under $\pi_i$ outside the $v$ views of the layer, by properness. Each remaining view with $j$-entry $c$ accounts for at most $\ell-1$ choices of entry $i$. Hence
$$
 w\le(\ell-1)(p_i-v)<v
$$
when the first occurrence is heavy. Two heavy occurrences would give opposite strict inequalities.

Here is the finite lower-bound procedure, with all pruning rules. Use $f_1(0)=0$, $f_1(u)=1$ for $u>0$. Define $f_d(0)=0$ and
$$
 f_d(u)=\min_{v_1+\cdots+v_\ell=u}\left(\max_j v_j+\sum_j f_{d-1}(v_j)\right)
$$
over positive parts. Slicing in one direction shows by induction that $f_d$ lower bounds the projection sum. The projection omitting that coordinate contains the largest slice, and the others count separately by slice. The check computes this bound independently of the initial segment formula. For successive caps $i=1,2,\ldots$, maintain the minimum sum of costs over parts at most $i$. The update in increasing order of $u$ allows one more copy of $i$. Minimize the resulting cost plus $i$ over the caps. A loose cap cannot improve on the actual largest part.

For $N=m_k$ through $m_k+k^2-2k$ inclusive, the only sizes needing examination by (3), do the following.

1. List nonincreasing partitions of $N$ into at least two layer sizes $v_j\ge m_{k-1}$, by the layer lemma. For each list retain every integer
$$
 \max v_j\le p\le N-1-\sum_j f_{k-1}(v_j).
$$
Record $(p,g)$ where $g$ counts parts satisfying $\ell v_j>(\ell-1)p$. These are necessary possibilities for each coordinate by (3).
2. To prune a partial list charge the largest part once for $p$ and charge the costs already chosen. For remaining mass $u$ with cap $i$, add the lower bound $u\min_{m_{k-1}\le j\le i} f_{k-1}(j)/j$. Stop if this exceeds the remaining budget. Reducing the cap only raises this bound. Use integer cross multiplication.
3. Starting from total zero at cost zero, add a pair $k$ times, retaining the smallest sum of $g$ for each total of $p$. The entry at $N-1$ lower bounds $s$ by the heavy color lemma. Allowing incompatible choices in different coordinates only weakens this lower bound.

Here are the entries in increasing order of $N$. The last size is included as a check even though (3) suffices there.

| $k$ | $m_k$ | Lower bounds for $s$ | Minimum of $N$ plus the bound |
|---|---|---|---|
| 3 | 33 | 9, 10, 10, 10 | 42 |
| 4 | 289 | 16, 16, 16, 16, 16, 15, 14, 14, 14 | 305 |
| 5 | 3414 | 25 at all sixteen sizes | 3439 |

This proves the three exact values in conjunction with Section 3.

## 5. A finite upper bound for two-spine stabilization

Take $q=11,k=2$. We refine the random strategy in [Zhai, Theorem 4.5](https://arxiv.org/pdf/2607.25274#page=8). A random page independently guesses a uniform legal color on each ordered pair. A fixed minimal obstruction with $N$ tuples and $d=11-s$ missing colors is guarded with probability
$$
 p_{N,d}=9^{-N}\sum_{j=0}^d(-1)^j\binom dj(9-j)^N
$$
by inclusion-exclusion. Every missing color is legal everywhere on the obstruction.

Let $r,c$ be the numbers of rows and columns used. Then $N=r+c+1\le2s+1$. Also $N\ge6$ and $s\ge4$. Six tuples require sizes two and three in some order and the full rectangle, so $s=5$ and there are $2\binom{11}2\binom93=9240$ choices. If $N=7,s=4$ then sizes two and four are impossible since the two forbidden diagonal positions leave only six cells. Two triples are required with intersection of size two. All seven legal cells must occur, giving $\binom{11}4\cdot4\cdot3=3960$ choices. Thus $N\ge d$ throughout, and a six-cell rectangle proves $C_2=11$, recovering Zhai's value.

Take $M_{s,N}$ equal to those counts in the two cases and otherwise to $\binom{11}s\binom{s(s-1)}N$, an upper bound by choosing the support and cells. Full support is automatically guarded. After 2319 independent random pages the expected number still unguarded is at most
$$
 \sum_{s=4}^{10}\ \sum_{N=\max(6,11-s)}^{2s+1}
 M_{s,N}(1-p_{N,11-s})^{2319}
 \le 757.525646 .
$$
The check rounds each summand upward to a millionth using integer division. Some outcome leaves at most 757 obstructions. Give each a dedicated page as in Section 2, giving 3076 pages in total.

## 6. Exactly when averaging can refute a strategy

A potential discrepancy arises between failure of a particular bound and failure of an entire method. The following gives a precise test. Consider a relaxation in which only the **total** number of survivors for each page vector matters. For a vector using $t\le v=q-k$ different colors, divide that count by the total available capacity $k(q-t)_{k-1}$. The adversary wants a probability distribution on page vectors whose expected ratio exceeds one against **every** page strategy. Such a distribution rules out a win. We can omit vectors with $t>v$ since they have no eligible tuples.

**Proposition.** The largest guaranteed ratio in this test is the value of a finite matrix game. Its rows $a$ are partitions of $n$ into $t\le v$ positive page color multiplicities, and its columns $h$ are partitions of $n$ padded with zeros to length $v$, representing guess multiplicities on a single tuple. The entries are
$$
 R(a,h)=\frac{v-t+1}{k}\;\mathbb E_{u}
 \sum_{j=0}^n \frac{(-1)^j}{(n)_j}
 [X^j]\prod_{i=1}^t
 \sum_{b=0}^{\min(a_i,u_i)}
 \binom{a_i}b (u_i)_b X^b ,
$$
where $u$ is an ordered sample of $t$ entries from $h$ without replacement, sampling positions uniformly. In particular, a single row with every entry above one proves impossibility, while a column with every entry at most one proves no distribution can do so.

**Proof.** Averaging an adversary distribution over page and color permutations cannot decrease its minimum performance, since the strategy class is invariant under them. Such an averaged distribution is a mixture of uniform orbits indexed by $a$. Given a fixed eligible tuple, the orbit chooses distinct legal colors for its groups and permutes their positions uniformly. We may assume all guesses legal. To force $j$ matches in inclusion-exclusion, choose $b$ prescribed positions of each group and fill them from distinct matching guesses. This gives the coefficient divided by $(n)_j$. The number of eligible tuples divided by capacity gives the prefactor, using symmetry of the palette. The resulting overall expectation averages the column contributions over all spine tuples. For a given mixed row strategy each tuple's guess word can be chosen independently, since each page sees the whole tuple. In particular a minimizing column can be used on every tuple. This proves the claim.

[ratings.py](Checks.md) tests the column with parts as equal as possible and, when necessary, all columns against individual rows. The table gives exact values and upper bounds. For each of the three values above one, the indicated row has minimum equal to the balanced column maximum. For the other four rows of the table, the balanced column maximum alone gives the displayed upper bound.

| Colors | Pages | Maximizing multiplicities against the balanced column | Guaranteed ratio or upper bound |
|---|---|---|---|
| 8 | 5 | 3, 2 | at most 11/12 |
| 9 | 6 | 3, 3 | 15/14 |
| 9 | 7 | 4, 3 | at most 6/7 |
| 10 | 7 | 4, 3 | 19/16 |
| 10 | 8 | 4, 4 | at most 1 |
| 11 | 9 | 3, 3, 3 | 9/8 |
| 11 | 10 | 5, 5 | at most 80/81 |

A barrier here concerns one distribution independent of the strategy. Adapting the page vector to the strategy or counting over subsets of views can still prove impossibility. In the other direction, [eight.py](Checks.md) independently checks Zhai's lower bound for six pages. It uses guesses $x+\lambda(y-x)$ for all six $\lambda\ne0,1$ in $\mathbb F_8$, with polynomial basis modulo $X^3+X+1$. For every one of $8^6$ page vectors it matches the surviving pairs to distinct row or column views by augmenting paths, reusing the result for identical survivor sets.

### Additional rigidity for ten colors and eight pages

In the equality case of Section 1, fix two colors $a,b$. On the eight page positions form a directed multigraph with one arc per ordered spine tuple avoiding $a,b$. It runs from the slot guessing $a$ to the slot guessing $b$. The endpoints of each arc differ. Every directed cut from four slots to the other four has weight sixteen, since these are exactly the survivors when the first group wears $b$ and the second wears $a$. Comparing complementary cuts forces each vertex to have equal in- and outdegree $d_i$. Indeed each four-set has net degree zero and swapping one vertex shows all net degrees coincide.

Fix slot $i$ and color $a$. If that slot guesses $a$ on $f$ spine tuples, summing its outdegrees over $b\ne a$ gives $7f$. Summing the indegrees counts all $72$ ordered tuples avoiding $a$ except the $f$ guessing $a$, so $7f=72-f$ and $f=9$.

Write $w_{ij}$ for the sum of arc multiplicities in both directions. For any four-set $S$,
$$
 \sum_{i\in S}d_i-\sum_{\{i,j\}\subset S} w_{ij}=16.
$$
Swapping $i,j$ outside a fixed triple shows that the sum of $w_{ih}-w_{jh}$ over that triple is $d_i-d_j$. Varying the triple gives $w_{ih}-w_{jh}=(d_i-d_j)/3$ for each other $h$. By symmetry $w_{ij}=(d_i+d_j)/3+c$ for a common constant $c$. The total weight $56$ and $\sum d_i=56$ give $c=-8/3$. Integrality forces all degrees congruent to one modulo three. Since $d_i\le9$ and the average is seven, every $d_i=7$. Thus every two slots display each unordered color pair twice, and for each fixed slot the nine tuples guessing $a$ involve each other color exactly twice. These constraints are necessary. We do not infer existence from them.
