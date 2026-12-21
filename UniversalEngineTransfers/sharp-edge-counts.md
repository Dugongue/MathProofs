# Sharp edge counts for prescribed Shannon-capacity losses

This answers the edge-operation question in Chapter 24 of [David Ganz, *The arithmetic of Shannon capacity and the delay of zero-error gains*](https://hexagonmath.org/pdf/2612.02558v1). Every real algebraic loss in $[0,1]$ can be prescribed using one specified edge, with the same near-optimal code conclusion as in Theorem 6.1 there. More generally, each operation in a finite monotone table can use the least possible number of edges, simultaneously. The edges can all have disjoint endpoints.

The proof uses the symplectic pair, common algebraic interpolation and tilted partial-code estimate of Chapters 2, 3 and 5 of that paper. We give the details below. The new ingredient is a construction sharing the same editable pair of vertices across many alternatives. A partition of the vertices after editing proves an exact upper bound, and a single alternative attains it.

## 1. Statement

All graphs are finite and simple. Write $+$ for disjoint union, juxtaposition for strong product, $\vee$ for complete join and $E_r$ for an edgeless graph of order $r$. Let $\alpha$ be independence number and $\Theta(X)=\lim_j\alpha(X^j)^{1/j}$ be Shannon capacity.

Let $f$ be a function on the subsets of $[s]$ taking nonnegative real algebraic values and decreasing under inclusion in the weak sense. Put

$$
k_i=\left\lceil\max_{A\subseteq[s]\setminus\{i\}}
\big(f(A)-f(A\cup\{i\})\big)\right\rceil.
$$

**Theorem.** There are constants $C,b>0$ depending only on $f$ such that for all integers $L\ge1$, $n\ge CL$, $N\ge n+CL$, there is a graph of order $N$ with an independent set $I$ of size $n$ and a matching of missing edges partitioned into sets $D_i$ of size exactly $k_i$. Write $F_D$ for the graph after adding any subset $D$ of those missing edges. Put $d_i=|D\cap D_i|$. Then

$$
\alpha(F_D)=n,\qquad
\Theta(F_D)=n+\max_{A\subseteq[s]}\left(f(A)-\sum_{i\notin A}d_i\right).
\tag{1}
$$

In particular, completing the operations in $S$ gives capacity $n+f(S)$. Every nonzero polynomial in the edited graphs, with nonnegative integer coefficients and the graph operations $+$ and strong product, evaluates on their capacities exactly. Every edited graph is connected of diameter two. In any product of $1\le j\le L$ edited graphs, with arbitrary repetitions and partial edits, the codes of size greater than $n^j-bL$ are precisely all subsets of $I^j$ of those sizes.

Each $k_i$ is optimal even without the order, code and diameter requirements. Adding an edge cannot increase capacity and decreases it by at most one. Indeed the graph before addition is bounded above by deleting all incident edges at one endpoint, giving the graph with that endpoint removed plus a singleton. The latter has capacity one plus the capacity of the remaining graph, by expanding powers according to the singleton positions and using the binomial theorem. The remaining graph is induced after the edit. Telescoping proves the lower bound. For an unchanged operation one may take no edges, or increase any $k_i$ in the construction below.

## 2. The two basic graphs and their prices

Take the 63 nonzero even-weight vectors in $\mathbb F_2^7$. The dot product restricted to the even-weight space is nondegenerate and alternating. Join distinct orthogonal vectors in $G$, and let $H=\overline G$. Each graph has an independent set of size seven and a clique of size seven. For one set take the seven vectors with exactly one zero. For the other use the nonzero vectors of the span of three vectors supported on disjoint pairs. Both graphs are vertex transitive since any nonzero vector extends to a symplectic basis. Thus in either graph a random translate of a seven-clique contains each vertex with probability $1/9$.

The matrix $1+x\cdot y$ over $\mathbb F_2$ has rank at most seven, diagonal ones and zeros on distinct nonadjacent pairs of $G$. Tensor powers bound $\alpha(G^a)\le7^a$. For $H$ let $A$ be its adjacency matrix. Then $A$ has row sum 32 and $A^2=16I+16J$ with $J$ all ones, by counting solutions to one or two independent linear equations. Hence $I+A/4$ is positive semidefinite, with diagonal ones and row sum nine. Its unit Gram vectors are orthogonal on distinct nonadjacent pairs. Their normalized sum has squared inner product $1/7$ with each vector. Tensor powers and Bessel's inequality give $\alpha(H^a)\le7^a$.

In mixed powers, randomly restrict each $H$ position to a seven-clique. Survivors must distinguish in the $G$ positions. Taking expectations gives $\alpha(G^aH^b)\le7^a9^b$, and reversing roles gives $9^a7^b$. The diagonal code in $GH$ has size 63, and unpaired positions admit seven letters, so

$$
\alpha(G^aH^b)=\min(7^a9^b,9^a7^b).
\tag{2}
$$

A partial word may leave positions blank. Two such words must distinguish in some position specified by both. For a partial code on a fixed layout of elementary $G,H$ positions, writing $a,b$ for each word's specified counts, one has

$$
\sum 7^{-a}9^{-b}\le1,\qquad \sum9^{-a}7^{-b}\le1 .
\tag{3}
$$

For the first inequality use the random clique tests on specified $H$ letters, and freely fill blank $G$ positions of survivors from a seven-letter independent set. If the layout has $a_0$ such positions in total this gives a code of size $\sum_{\rm survivors}7^{a_0-a}\le7^{a_0}$. Take expectations and reverse roles for the other inequality.

Fix $7<t<9$. Give $G,H$ prices $t,63/t$ respectively, and a singleton price one. Hölder interpolation of (3) bounds the sum of reciprocal specified prices by one. This bound extends to arbitrary expressions with prices multiplied on strong products, added on disjoint sums and maximized on joins. For a product split an occupied coordinate into both factor positions. For a join give each alternative its own slot and occupy only the chosen one. This keeps all distinctions and can only increase the reciprocal weight. For a disjoint sum randomly choose a summand with probability proportional to price, retaining words matching the choice wherever this position is specified. On survivors all distinctions persist after the summand tag is removed. The expected reciprocal weight is unchanged. Repeating these reductions proves the bound. It applies to full words and arbitrary powers, so prices upper bound capacity. Deleting graph edges to pass to an easier code problem is valid for such upper bounds.

## 3. Stationary branches at a common price

We detail the arithmetic needed for a finite list of algebraic values $\xi_A=f(A)$. For some $t\in(7,9)$ there are positive integers $a,w,m$, eventually positive integers $v_{Aj}(q)$ affine in the integer $q$, and integers $c_A$ such that

$$
P_A(x)=c_A+\sum_{j=1}^m v_{Aj}(q)x^j+qw\,63/x,
\qquad P_A(t)=aq+\xi_A,\quad P_A'(t)=0.
\tag{4}
$$

The constants $c_A$ may have either sign.

Let $K=\mathbb Q(\xi_A:A\subseteq[s])$ have degree $d$. Choose a generator $\gamma$ with its given embedding near a fixed $\tau\in(7,9)$ and all other conjugates near a large negative real number $-B$. Indeed a primitive element separates the embeddings, and the Vandermonde matrix of its powers identifies the real linear combinations with all conjugation-compatible tuples. Rational approximation gives density, and avoiding coordinate equalities ensures a generator. For $B$ large, the coefficients of $(X-\tau)^2(1+X/B)^{2d-2}$ are all positive except the negative linear coefficient. In degree $j\ge2$ the leading term in $1/B$ is $\binom{2d-2}{j-2}B^{-(j-2)}$. Thus the square of the minimal polynomial of $\gamma$ has the same strict signs if the approximations are close enough.

Write $\gamma=\beta/h$ with $\beta$ an algebraic integer and $h>0$ integral, and let $p$ be the monic minimal polynomial of $\beta$. Take $M$ large and divisible by $h$ and the denominators expressing all $\xi_A$ and $1/p'(\beta)$ in the power basis. Set $D=Mh$,
$$
t=(1+M\beta)/D,\qquad g(X)=M^d p((DX-1)/M).
$$
The small common translation preserves the strict signs of $g^2$ and keeps $t$ in the interval. All positive-degree coefficients of $g$ are multiples of $D$, and $g(0)\equiv(-1)^d\pmod M$ is coprime to $D$. Thus $g(t)=0$ and Bézout give $1/D\in\mathbb Z[t]$. This ring contains $\beta$, all $\xi_A$ and $1/g'(t)$ since $g'(t)=DM^{d-1}p'(\beta)$.

Pick integer polynomials $B_A,C_A$ with $B_A(t)=\xi_A$ and $C_A(t)=B_A'(t)/g'(t)$. Then $D_A=B_A-gC_A$ has value $\xi_A$ and zero derivative at $t$. Multiply $g^2$ by $(1+uX)^v$ with $v$ large enough to reach degree strictly above all the $D_A$, then choose a small positive rational $u$. The signs in the previous degrees persist and in every higher degree the lowest power of $u$ comes from the positive leading coefficient of $g^2$. Dividing by $X$ and clearing denominators with an extra factor 63 gives
$$
V(X)=-a+\sum_{j=1}^m v_j X^j+w\,63/X
$$
with all $a,v_j,w$ positive integers and $V(t)=V'(t)=0$. Now $P_A=D_A+q(V+a)$ proves (4).

A branch with price expression as in (4), with its constant term adjusted to a nonnegative integer, is a disjoint sum of the indicated copies of the singleton, $G^j$ and $H$. Its capacity equals its price at $t$. For the lower bound expand a large power by summand labels, choosing labels independently with probabilities proportional to their prices at $t$. The integer increment of a label is $0,j,-1$ respectively. The derivative condition gives mean zero. For a label pattern of length $l$ and total increment $S_l$, equation (2) gives the code size divided by the pattern's price as $\min((7/t)^{S_l},(9/t)^{S_l})$. Summing over the disjoint patterns gives the expected ratio. With probability tending to one $|S_l|\le l^{2/3}$ by the variance bound, so its $l$th root tends to one. This gives the claim. The same exactness survives disjoint sums and products of graphs already attaining their prices, provided their mixed products obey the price upper bounds. For the lower bounds use products of codes, and for sums expand by positions and use $\alpha(X^r)\ge c_x x^r$ for each fixed $0<x<\Theta(X)$ and all $r\ge0$, then take $x$ up to capacity.

## 4. Sharing the editable pairs

Choose a fixed integer $B_0>0$ so large that
$$
h_A=c_A+B_0-2\sum_{i\notin A}k_i\ge2\sum_{i\in A}k_i
$$
for each $A$. Set $R=aq+B_0$. Form branches $X_A$ from (4) with constant term $h_A$ in place of $c_A$. Their exact prices are $R+f(A)-2\sum_{i\notin A}k_i$.

Completely join every two distinct branches. For each $i$ add $k_i$ private pairs of vertices with no edges initially within or between pairs. Join each pair of index $i$ completely to every branch $X_A$ with $i\in A$, leaving it disjoint from the other branches. The missing internal edges of these pairs are precisely the designated edits. Call the resulting graph after edits $Z_D$, and form $J_D=E_R\vee Z_D$.

A pair has price $w=2$ if unedited and $w=1$ if edited. For a fixed branch $A$ the induced subgraph consisting of it and all pairs of indices outside $A$ is a disjoint sum, of capacity

$$
R+f(A)-\sum_{i\notin A}d_i .
$$

For the matching upper bound give each pair its own group. In that group place also $w$ of the isolated singleton summands from each branch adjacent to this pair, using different summands for different groups. There are enough by the choice of $h_A$. Each group is a complete join of graphs of price $w$. The vertices left over form the complete join of the residual branches. Discard edges between groups and between the groups and the residual graph. Adding the group prices and the largest residual price gives exactly
$$
R+\max_A\left(f(A)-\sum_{i\notin A}d_i\right).
$$
The term $A=[s]$ ensures this is at least $R$, so adjoining the outer $E_R$ by complete join does not change the bound. The upper comparison is by the price rules of Section 2, valid for all mixed products, and the lower comparison is by the indicated induced graphs. This proves exactness also for nonnegative graph polynomials. For completed operations $S$, telescoping the definition of $k_i$ gives $f(A)-\sum_{i\in S\setminus A} k_i\le f(A\cup S)\le f(S)$, with equality in the required maximum at $A=S$.

## 5. A finite-length bound without isolated summands

To analyze all partial edits it suffices to upper bound codes before any edges are added. In the outside graph remove all edges incident to singleton summands of the branches and to the designated pairs. The easier outside graph is
$$
E_D+\bigvee_A X_A^*,
$$
where here $D=\sum_A h_A+2\sum_i k_i$ is a fixed integer independent of $q$, and $X_A^*$ retains only the $G^j,H$ summands. Empty $E_D$ may be omitted. Denote the prices of these remaining branches by $T_A$. They satisfy $T_A=R+O(1)$ and their increments have weighted mean zero. We first establish a uniform estimate for partial codes on $l$ such branch positions, without the isolated letters.

For a word with $r$ specified positions let $T_\nu$ denote the price at position $\nu$. There is $\epsilon>0$ depending only on $t,m$ such that
$$
\sum_{\rm words}(1+\epsilon r/l)\prod_{\nu\ \rm specified} T_\nu^{-1}\le1 .
\tag{5}
$$
To prove this, sample a summand independently in each position with probability proportional to price. Retain matching words. Put $u=\log(t/7), v=\log(9/t)$ and $\lambda=v/(u+v)$. Average the two left sides in (3) with coefficients $\lambda,1-\lambda$. A word of increment sum $d$ contributes in expectation its reciprocal branch price product times
$$
B(d)=\lambda e^{ud}+(1-\lambda)e^{-vd}.
$$
This function is strictly convex, with $B(0)=1$, $B'(0)=0$, so $B(d)\ge1+\gamma$ for all nonzero integers $d$, for some fixed $\gamma>0$.

Change the sampling law by the density
$$
1+\beta\left(\operatorname{Re}\prod_{\nu=1}^l(1+izD_\nu)-1\right),
\qquad z=1/(10m\sqrt l),
$$
where $D_\nu$ is the selected label's increment and $\beta>0$ is a sufficiently small fixed constant. The mean is one by the zero means of the increments, and the modulus of the product is at most $e^{1/200}<2$. Conditional on matching a word, the expectation of the density is the same expression restricted to the specified positions. For $d\ne0$ the resulting multiplier including $B(d)$ is at least $(1+\gamma)(1-3\beta)>1+\gamma/2$.

When $d=0$, put $A=\sum_{\rm specified}z^2D_\nu^2$. Then $rz^2\le A\le1/100$ since all increments are nonzero. The modulus of the restricted product is at least $\exp(A/4)$, using $\log(1+x)\ge x/2$ for $0\le x\le1$. Its argument modulo $2\pi$ has a representative of absolute value at most $A/30$, since the linear terms cancel and $|\arctan x-x|\le |x|^3/3$. Its real part is therefore at least $(1+A/4)(1-A^2/1800)\ge1+A/5$. This proves (5) with $\epsilon=\min(\gamma/2,\beta/(500m^2),1)$.

Now consider a partial code on $d$ physical positions in the easier outside graph. Resolve each join into $2^s$ separate slots as in Section 2. To handle the $D$ isolated letters, first sample independently at each physical position the joined part with probability $1-2D/R$, or each isolated letter with probability $2/R$. Retain matching words, erasing the matched isolated letters. Distinctions between survivors occur at real branch positions because all matched isolated choices agree. Use (5) on the expanded branch slots with length $2^s d$, including unused slots, and set $\eta=\epsilon/2^s$.

A word with $r$ real letters and $b$ isolated letters thus contributes at least
$$
R^{-(r+b)} 2^b(1+\eta r/d)(1-C_0/R)^r
$$
in expectation, for a constant $C_0$ depending only on the fixed data, since $T_A=R+O(1)$. If $C_0 d/R\le\eta/4$, then $(1+\eta r/d)(1-C_0/R)^r\ge1+\eta r/(2d)$ by Bernoulli's inequality. Since $2^b\ge1+b$, the partial code satisfies
$$
\sum_w R^{-|S(w)|}(1+\eta |S(w)|/(2d))\le1,
\tag{6}
$$
where $S(w)$ is its support. The bound applies whenever $1\le d\le L$ by choosing $q=q_0L$ with a sufficiently large fixed integer $q_0$.

## 6. The near-optimal codes and order

Take a code in any product of $j\le L$ edited graphs $J_D$. Write $Z$ for the missing pure words in $E_R^j$. An outside word with $h$ outside positions forbids the whole subcube of $R^h$ pure words agreeing at its other positions. At each $y\in Z$ keep the outside words whose forbidden subcube contains $y$ and erase the pure coordinates. These form a partial code on the outside graph since a pure letter cannot distinguish an outside letter. Sum (6) over $y\in Z$ with $d=j$. Each outside word contributes at least $1+\eta/(2j)$. Thus if some outside word has $h\ge2$, the deficit from $R^j$ is at least
$$
|Z|\frac{\eta}{2j+\eta}\ge R^2\frac{\eta}{2j+\eta}\ge\eta R/3,
$$
taking $R\ge L$. If all outside words have one outside position, distinct forbidden lines are disjoint. Two intersecting lines in different directions would give two partial words with disjoint singleton supports at the intersection, which is impossible. On a single forbidden line the replacing words form a code on one outside position, of size at most $R/(1+\eta/2)$ by (6) with $d=1$. Each such line therefore incurs deficit at least $\eta R/3$. This proves the uniform loss whenever any outside word occurs.

Adjoin $n-R$ isolated vertices by disjoint union, taking $C$ sufficiently large that $n\ge R$. The capacity increases by $n-R$, and the mixed polynomial equality is preserved. At each finite length partition by the positions and identities of the new isolated letters. The pure maxima in the parts sum to $n^j$ by the binomial theorem. An outside occurrence in any part incurs the same deficit there. All branches have order $O(L)$ since their multiplicities are affine in $q=q_0L$ and their constituent graphs are fixed. Thus the order is $n+O(L)$ before final padding.

Increase $C$ to allow at least one universal vertex and pad to order $N$ by adding mutually adjacent universal vertices. They cannot distinguish any pair, so replacing their occurrences by old letters preserves all distinctions. In particular a code using one can be sent to a code of the same size using an outside branch letter. This gives the same loss, and also preserves all mixed independence numbers, hence the capacity conclusions by expansion of graph polynomials. The universal vertex gives diameter two because $I$ has at least two vertices. Taking $b>0$ with $bL\le\eta R/3$ proves the theorem.
