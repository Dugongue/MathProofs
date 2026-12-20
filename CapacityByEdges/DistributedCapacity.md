# Distributed capacity with disjoint private edges

## A zero-error channel that computes a Boolean function

A public graph has designated, pairwise disjoint pairs of nonedges. Each bit of a distributed input adds exactly one of its two nonedges, according to that bit. All other adjacencies stay public and fixed. We use the capacity in multiplicative units, $\Theta(A)=\lim_n\alpha(A^n)^{1/n}$, where $\alpha$ is maximum independent-set size and powers are strong. A code in a product must distinguish each pair at some common coordinate by distinct nonadjacent letters.

**Theorem.** Every Boolean function $b$ of $l\ge1$ input bits has such a representation with $N=O(2^{l/2})$ letters. If $b$ has a nondeterministic read-once branching program of size $s$, one can instead take $N=O(l+s)$. Here the program is an acyclic directed graph with a source and sink, arcs labeled by literals or freely traversable, accepting if there is an enabled source-to-sink path. No source-to-sink path queries a bit twice. Size counts vertices and arcs. For either bound one may also enlarge the construction to any larger scale up to a constant factor in the resulting order. There are a public independent alphabet $I$ of size $R=\Omega(N)$ and a public rational $0<\Delta<1$ such that, simultaneously for all inputs $z$,
$$
  \Theta(A_z)=R+\Delta b(z),\qquad
  e^{-C N^{1/4}}\le\Delta\le e^{-c N^{1/4}}. \tag{1}
$$
For any $j\le cN/\Delta$, **the entire lists of codes of size greater than $R^j-cN$ in all mixed products of $j$ input graphs coincide**. They are exactly the subsets of $I^j$ of those sizes. For a positive input the first power improving on $R^j$ is at most $CN/\Delta$, whereas a negative input never improves. The constants are numerical.

Consequently for any ownership partition of the bits, the communication cost of determining the capacity on these promised inputs is exactly that of computing $b$. The same holds for estimating the capacity to additive error strictly less than $\Delta/2$, including in any randomized model with a fixed permitted probability of error and public knowledge of the two levels. The reductions just recode the final answer. The uniform early lists can be provided for free without changing the cost. This is a communication assertion for distributed edge inputs under the promise. No algorithmic hardness of evaluating a publicly supplied finite graph is assumed.

In particular there are $N$-letter examples requiring $\Omega(N)$ classical bits even with public randomness and error $1/3$. The elementary exponent $1/4$ in (1) is chosen for a short arithmetic construction. The underlying method of pairing complementary alphabets and delaying the first gain comes from [Ganz, *The arithmetic of Shannon capacity and the delay of zero-error gains*, §§2, 13–17](https://hexagonmath.org/pdf/2612.02558v1). We supply the details, together with the distributed input construction.

## A small graph with matching clique and code sizes

First produce a graph $Z_z$ with an independent set and a partition into cliques of the same size $a+b(z)$, for a public integer $a$. In what follows a **slot** is an explicitly specified clique. A new slot contributes one to the initial count.

For every literal $u$ make a two-vertex slot $F_u,T_u$ and a separate singleton $g_u$. Add the edge $g_u T_u$ exactly when the literal is false. The two possible edges for one bit have distinct endpoints. These are all private edges. Other vertices may require a literal, meaning that they are joined to $F_u$. All vertices requiring the same literal will form a clique. The following rule will be used repeatedly. At a true literal the input slots are covered by two cliques $\{g_u\}$ and $\{F_u,T_u\}$. At a false literal use $\{g_u,T_u\}$ and $F_u$ together with assigned vertices requiring that literal. For an independent set take $g_u$ and the token matching the truth value.

For arbitrary $b$, split the bits into groups of sizes $\lfloor l/2\rfloor,\lceil l/2\rceil$ independently of the parties. Make one clique of candidate assignments for each group. A candidate requires every literal in its assignment. Join a left candidate and a right candidate exactly when their joint assignment gives zero. Every wrong candidate can be assigned to one of its false literals and thereby covered. The two correct candidates need one or two further cliques according as $b(z)$ is zero or one. Taking both correct candidates when possible, and just one otherwise, gives an independent set matching this cover together with the input tokens. Thus $a=4l+1$. The number of vertices is $6l+2^{\lfloor l/2\rfloor}+2^{\lceil l/2\rceil}$. The order bound is optimal up to constants for worst-case Boolean functions. Indeed on at most $N$ labeled vertices there are at most $N2^{N^2}N^{4l}$ choices of graph and input edges, and at most two choices of which of two distinct levels means one. Comparing with $2^{2^l}$ gives $N=\Omega(2^{l/2})$ for some functions.

For a read-once branching program assume distinct source and sink, no arcs into the source or out of the sink. Add a free initial or final arc if needed. At each state make a slot of its outgoing arc vertices and a default vertex $F_v$, omitting the default at the source and including a success vertex at the sink. Each arc vertex requires its literal when labeled. Join it to the default of its head. Make arcs with the same head a clique and also arcs requiring the same literal a clique. Use no further edges. A successful path selects its arcs and the success vertex, defaults elsewhere, and the indicated input tokens. This is independent by acyclicity and the read-once property. It meets every slot. On rejection take all defaults and input tokens, missing just the source slot.

To see the matching rejection cover, mark states from which the sink is reachable along enabled arcs. The source is unmarked. Use the ordinary slot clique at each marked state. For arcs leaving unmarked states, assign disabled arcs to a false literal. Every remaining one has an unmarked head. Group these arcs by head with the corresponding default. These are cliques, and there is no default needed at the source. This saves exactly one slot. Empty source slots cause no difficulty on rejection. Here $a=4l+|V|-1$ with $V$ the set of program states.

As a further option, for a bipartite graph $B$ with deletable edges take the line graph and attach a private singleton to each designated edge-vertex. Turn on the pendant edge precisely when deleting that edge of $B$. The common size of a maximum code and a minimum clique partition is the number of private singletons plus the maximum matching size in the undeleted graph. Indeed take all singletons and a maximum matching. For the partition put each deleted edge-vertex with its singleton, and partition the remaining edge-vertices into stars using a minimum vertex cover, invoking the bipartite matching theorem. This variant uses one physical edge for each deletion and gives arbitrary integral levels within the range of the matching number.

## Two alphabet calculations

For reference, a partial word may use blanks. Only positions occupied in both words can distinguish. Given graphs with positive prices $t_i$ bounding every mixed power by $\alpha(\prod_i X_i^{a_i})\le\prod_i t_i^{a_i}$, every partial code satisfies
$$
 \sum_w\prod_{i\text{ occupied}}t_i^{-1}\le1. \tag{2}
$$
To see this, concatenate $h$ members, grouping by the vector of occupied counts $a_i$. For a class of size $D$ put $U=\prod_i X_i^{a_i}$. Delete unused types and add blanks to reach $(h+1)a_i$ positions of each other type. For $j$ consecutive class members fill the blanks in order from a maximum code on $U^{hj}$. All existing distinctions persist. Hence $D^j\alpha(U^{hj})\le\alpha(U^{(h+1)j})$. Taking roots in the limit gives $D\le\Theta(U)\le\prod_i t_i^{a_i}$. Sum the weighted contributions of the polynomially many classes and take $h$th roots. This proves (2), using only supermultiplicativity for existence of the limit.

The two types of prices used below bound independence multiplicatively within each type.

* A binary price is a rank upper bound on a matrix over $\mathbb F_2$ with diagonal one and zeros at distinct nonadjacent pairs.
* A real price $t$ means there is a real symmetric matrix $C$ with the same entry constraints and $tC\succeq\mathbf J$ in positive semidefinite order, $\mathbf J$ all ones.

Tensor products of the matrices restrict to identity matrices on codes. This proves the rank bound and, in the real case, testing on the all-ones vector proves the price bound. For either calculation a random clique covering each vertex with probability at least $1/t$ also gives price $t$. Choose the cliques independently and project away those coordinates on the surviving words. They retain all distinctions. This applies to each $Z_z$ at its price $a+b(z)$.

Use [Mergen's pair](https://www.gokhanmergen.com/agentic-information-theory/papers/shannon-union-antiflag.html) $G,H$ on the 63 nonzero vectors in the even-weight part of $\mathbb F_2^7$. Adjacency of distinct letters is dot product zero and one respectively. Their binary prices are $7,9$, their real prices $9,7$ including the random clique rule. Indeed the binary Gram matrix of $\mathbf1+x$ fits $G$ in dimension seven. For $H$ the adjacency matrix $A$ has row sum 32 and $A^2=16I+16\mathbf J$ by nondegeneracy of the alternating form, so $I+A/4\succeq\mathbf J/7$. Each graph has a seven-clique, using the nonzero span elements of three disjoint coordinate pairs for $G$ and the vectors $\mathbf1+e_i$ for $H$. Uniform translates suffice by transitivity of the symplectic group. In a $G,H$ pair all 63 diagonal words form a code. Write $Y=63G+64H$ with disjoint repetitions.

We also recall the grid of Ganz, Theorem 14.2. For odd $k\ge3$ set $\ell=k+1$. In an $\ell$ by $\ell$ square take the $2\ell^2$ labels given by a row or a column with one point omitted. On these labels take the complementary graphs $P_k,D_k$ of disjointness and intersection. They have prices, in both calculations,
$$
 p_k=2k,\qquad d_k=\ell^2/k=k+2+1/k.
$$
For $D_k$ take all labels through a uniformly random point, a clique. The same labels at a fixed point form an independent set of size $p_k$ in $P_k$. Diagonal words in the pair give $2\ell^2=p_k d_k$ words.

For the real price on $P_k$, index each direction by omitted point. Let $R_1,R_2$ be the same-row and same-column matrices on points, including diagonal. Put $H_a=R_a/k-I$, $Z=I+(k/2-1)\mathbf J$. Use the two-by-two block matrix with blocks
$$
 C_{ab}=\mathbf J/(2k)+(-1)^{a+b}H_a Z H_b .
$$
Its excess over the constant matrix is positive semidefinite by congruence. The diagonal blocks equal $I+(k-1)(\mathbf J-R_a)/k^2$. For intersecting labels in opposite directions their omitted points differ in row and column. There $H_1 H_2$ has entry $1/k^2$ and $H_1 Z H_2$ entry $1/(2k)$, yielding the required zero.

For the binary price take two orthogonal real copies of a $k$-dimensional space with vector families $u_j,w_i$ each having Gram matrix $\ell I-\mathbf J$. At omitted point $(i,j)$ use $u_j+w_i/\sqrt k$ for a row and $w_i-u_j/\sqrt k$ for a column. Divide the Gram matrix by $\ell$, then multiply columns belonging to column labels by $\sqrt k$ and corresponding rows by $1/\sqrt k$. The block of entries at a pair of points is
$$
 \begin{pmatrix}q+(r-1)/k&r-q\\(r-q)/k&r+(q-1)/k\end{pmatrix},
 \qquad r=\mathbf1_{i=i'},\quad q=\mathbf1_{j=j'} .
$$
The diagonal and required zeros are immediate. All minors larger than $2k$ vanish over $\mathbb Z[1/k]$ by construction. Reduction modulo two gives the claim.


## A small public separation of the two levels

Let $M$ be any sufficiently large integer at least the order of $Z_z$ and let $L=\lfloor M^{1/4}\rfloor$. For the odd integers $3\le k\le L$ put
$$
 K=\operatorname{lcm}_{k} k,\qquad \Delta=1/K.
$$
Then $\log K=\Theta(L)$. Indeed the central binomial coefficient $\binom{2m}m$ divides $\operatorname{lcm}(1,\ldots,2m)$ since each power of a prime contributes at most one to the valuation in the factorial formula. Take $2m\le L$ maximal and discard the power of two of size at most $L$. Conversely $\operatorname{lcm}(1,\ldots,2m)$ divides $\operatorname{lcm}(1,\ldots,m)\binom{2m}m$ because a prime power in $(m,2m]$ contributes one. Iteration on powers of two gives the upper bound.

Since $\gcd_k(K/k)=1$, Bézout followed by coefficient reduction modulo $k$ supplies $0\le m_k<k$ with $\sum_k m_k/k\equiv\Delta\bmod1$. Take $F=\sum_k m_k(P_k+D_k)$, of order $O(L^4)$ and total price $\lambda=\sum_k m_k(p_k+d_k)=B+\Delta$ for an integer $B\ge0$. All sums of graphs are disjoint unions. Define
$$
 X_z=MY+F+Z_z,\qquad R=1008M+B+a+1,\qquad
 A_z=E_R\vee X_z .
$$
Here $\vee$ joins every cross pair. The total price
$$
 T_z=1008M+\lambda+a+b(z)=R+\Delta+b(z)-1
$$
uses price 8 on $G$ and $63/8$ on $H$. Both $N$ and $R$ are of order $M$. The graph is connected of diameter two. It has precisely the designated changes of adjacency.

### Strict upper bound

We verify the common early lists directly. In each outside graph $X_z$, choose a summand with probability proportional to its price at $T_z$, treating $Z_z$ as a single summand. A sign $D_i$ is attached to the choice, $+1$ for $G$, $-1$ for $H$ and zero otherwise. Each nonzero sign has probability $504M/T_z$, uniformly bounded below. For a partial code on $j$ such outside graphs, retain all words agreeing with selected summands at occupied positions. Apply (2) with binary and real prices separately and average with weights $v/(u+v),u/(u+v)$ where $u=\log(8/7),v=\log(9/8)$. Under independent sampling the contribution of a word occupying $U$ is
$$
 B(D)\prod_{i\in U}T_{z_i}^{-1},\qquad
 B(D)=\frac{v e^{uD}+u e^{-vD}}{u+v},\qquad D=\sum_{i\in U}D_i
$$
with the signs fixed by that word. The formula follows by dividing each summand price by its two endpoint prices. We have $B(0)=1$ and $B(D)\ge1+\gamma$ at every nonzero integer for a numerical $\gamma>0$, by strict convexity and $B'(0)=0$.

Take $x=h/\sqrt j$ with a small fixed $h>0$. Write $\phi_i(x)=\mathbb E e^{ixD_i}=1-(1008M/T_{z_i})(1-\cos x)$. Change the sampling density to
$$
 1+\rho\left(\operatorname{Re}\prod_i \frac{e^{ixD_i}}{\phi_i(x)}-1\right),
$$
where the product takes the full fraction in each coordinate. Its expectation is one and the product has modulus at most two for small $h$. Choose $\rho>0$ with $(1-3\rho)(1+\gamma)\ge1+\gamma/2$. This is a positive density. Conditional on retaining a particular word, only the factors indexed by $U$ remain in the average of the product. When $D=0$ the resulting real part is at least $1+c|U|/j$ since $1-\phi_i(x)\ge c' x^2$ uniformly. At nonzero balance the slack in $B(D)$ suffices. Thus for a numerical $\eta>0$ the weighted bound is
$$
 \sum_w(1+\eta |U|/j)\prod_{i\in U} T_{z_i}^{-1}\le1. \tag{3}
$$

Fix a pure word $y\in I^j$ with $I=E_R$. Keep words of the full code agreeing at every pure position with $y$ and erase those pure positions. Distinctions survive. Each word with outside positions $U$ survives for $R^{|U|}$ choices of $y$, so summing (3) without its strict factor proves the unrestricted upper bound $\prod_i\max(R,T_{z_i})$.

Let $V$ be the missing pure words. Every outside word forbids a whole box in $V$ of size $R^{|U|}$, by varying pure letters at its occupied positions. For $y\in V$ let $d_y$ count the full lines through it in $V$ along coordinate directions. Every retained word occupies a nonempty subset of these directions. Apply (3) on these $d_y$ coordinates. For $j\Delta/R\le\min(1,\eta/4)$ the ratio
$$
 \frac{(1+\Delta/R)^{|U|}}{1+\eta |U|/d_y}
 \le \frac{1+2|U|\Delta/R}{1+\eta |U|/d_y}
 \le 1-\kappa/d_y
$$
for a numerical $\kappa>0$ when $d_y>0$. Hence the sum of $R^{-|U|}$ over retained words is at most $1-\kappa/(1+d_y)$, also valid for $d_y=0$ by decreasing $\kappa$. Summing over $V$ counts every outside word once. For uniform $W$ on nonempty $V$, the conditional entropy on a full line is $\log R$, so
$$
 (\mathbb E d_W)\log R\le\sum_i H(W_i\mid W_{-i})\le\log|V|.
$$
By Jensen the total deficit is at least $\kappa |V|/(1+\log_R|V|)$. Any outside word forces $|V|\ge R$, giving the claimed linear loss. Negative inputs attain their upper bound by pure words.

### Achieving the positive level and the first strict gain

For a fixed positive input draw summands independently with the price probabilities above. Call a prefix usable if the sign sum is zero and, for each grid with $m_k>0$, the count of $P_k$ is at least that of $D_k$. Its indicated summands have a product code of size equal to the product of their prices. Pair opposite signs by diagonal codes, pair $D_k$ with $P_k$ the same way, use $p_k$ independent letters for remaining $P_k$ and a maximum code in every $Z_z$. Different summand labels in a common position distinguish automatically.

For a prefix of length $t$, the probability of any grid failure is at most $L\exp(-c t/M)$. Indeed for each active $k$ count a step $+1$ on $P_k$, $-1$ on $D_k$, zero otherwise. The chance of a nonzero step is at least $c/M$ and conditionally its negative probability is at most $8/17$ since $d_k/p_k\le8/9$. For a small fixed $h>0$ its negative exponential moment $\mathbb E e^{-h\,\mathrm{step}}$ is at most $1-c'/M$. Apply Markov's inequality and a union bound.

The sign walk has $\Pr(S_t=0)=O(t^{-1/2})$ for all $t\ge1$ and $\Pr(S_t=0)\ge c/\sqrt t$ for even $t$. This follows by conditioning on the number of nonzero signs, binomial with parameter bounded below. Its lower tail below half its mean is exponentially small by the same exponential moment argument. For even $t$ its parity is even with probability at least $1/2$. Use the central binomial estimate on even counts. Consequently at all sufficiently large even powers the usable full patterns alone give at least $cT_z^t/\sqrt t$ words. This suffices for $\Theta(A_z)=T_z$.

For a block of length $n$ stop at the first zero sign sum in $[\lceil n/2\rceil,n]$. Its probability is at least a numerical constant because the expected number of visits is $\Omega(\sqrt n)$ while the conditional expected count given the first visit is $O(\sqrt n)$ by fresh increments. At $n=\lceil C R/\Delta\rceil$ the chance that any prefix in the window fails a grid condition is at most $nL e^{-cn/(2M)}=o(1)$. Keep successful usable prefixes. They cannot be proper prefixes of one another and distinguish in some common position. Fill the rest by free pure letters. The total size divided by $R^n$ is at least $c'(1+\Delta/R)^{n/2}>1$ for large enough numerical $C$. This proves the two-sided delay and (1).

## Linear communication despite common lists

Let Alice and Bob hold $x,y\in\{0,1\}^m$ and use $b(x,y)=\sum_i x_i y_i\bmod2$. A branching program reading $x_i,y_i$ successively stores the parity and one pending bit, so has $O(m)$ vertices and arcs. Choose the construction at $M=\Theta(m)$, obtaining $N=\Theta(m)$. Any classical protocol communicating at most $q$ bits with public coins and worst-case success probability at least $2/3$ has $q\ge m-O(1)$. Here is the usual discrepancy argument. Fix coins achieving average success at least $2/3$ under uniform inputs. Send the output bit if necessary to make it public. Its deterministic transcript partitions the input into at most $2^{q+1}$ rectangles because each transmitted bit restricts only the sender's side of the current rectangle. The sign matrix $H_{xy}=(-1)^{b(x,y)}$ satisfies $HH^\top=2^m I$, by cancellation of every nontrivial character. The absolute sum on any rectangle $U\times V$ is at most $2^{m/2}\sqrt{|U||V|}$, the Hadamard matrix inequality known as Lindsey's lemma. The rectangle areas sum to $2^{2m}$. Cauchy–Schwarz bounds the sum of their square roots by $2^{(q+1)/2}2^m$. Agreement requires correlation at least $1/3$, so $2^{(q+1-m)/2}\ge1/3$. Conversely, sending one input and the answer costs at most $m+1$ bits. These bounds apply even if the common short-code lists are part of the public input.

