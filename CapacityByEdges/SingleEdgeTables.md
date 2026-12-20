# Exact capacity tables under individual edge additions

## The table theorem

Write $X+Y$ for disjoint union, $X\vee Y$ for complete join, $XY$ for strong product and $E_r$ for an independent alphabet of size $r$. All quantities use multiplicative units. Recall that $\alpha(X)$ is the maximum size of a code, namely an independent set, and $\Theta(X)=\lim_{n\to\infty}\alpha(X^n)^{1/n}$ is the Shannon capacity. In a product, each pair of distinct words must have distinct nonadjacent entries in some coordinate.

Let $f:2^{[k]}\to\mathbb R_{\ge0}$ take real algebraic values. Consider the condition
$$
 0\le f(S)-f(S\cup\{i\})\le1
       \qquad(i\notin S). \tag{1}
$$

**Theorem.** Condition (1) is necessary and sufficient for the following realization. Given $0<\varepsilon<1$, for every sufficiently large order $N$ there is a graph with $k$ specified pairwise disjoint nonedges $e_i$. Write $A_S$ for the graph after adding precisely those $e_i$ with $i\in S$. There is one independent alphabet $I$ of size $r$ such that
$$
 N/r<1+\varepsilon,\qquad
 \alpha(A_S)=r,\qquad \Theta(A_S)=r+f(S)
 \quad(S\subseteq[k]).
$$
The construction has these additional properties, with positive constants $c_\varepsilon,C_\varepsilon$ independent of the table. Only the threshold for $N$ may depend on the table.

* Each $A_S$ has diameter two, minimum degree at least $c_\varepsilon N$, connected complement and no equal closed neighborhoods. In fact every two vertices have at least $c_\varepsilon N$ common neighbors.
* In any product of $n\ge1$ members, allowing repetitions, with $n\max_j f(S_j)\le c_\varepsilon r$, all codes larger than $r^n-c_\varepsilon r$ are exactly the subsets of $I^n$ of those sizes.
* If $f(S)>0$, the first $n$ with $\alpha(A_S^n)>r^n$ lies between $c_\varepsilon r/f(S)$ and $C_\varepsilon r/f(S)$. For $f(S)=0$ there is no such $n$.
* For every nonzero polynomial in the graphs using disjoint union and strong product with nonnegative integer coefficients, the capacity equals the same polynomial evaluated on their capacities.

In particular a single specified edge can erase **any prescribed real algebraic excess in $(0,1]$**, with the indicated delay, and can produce any algebraic drop in this range on top of a prescribed nonnegative algebraic residual excess. Taking $k=1$ and a nonconstant table answers the single-edge and order questions of [Ganz, *The arithmetic of Shannon capacity and the delay of zero-error gains*, version 1, Chapter 24](https://hexagonmath.org/pdf/2612.02558v1#page=97). His Theorem 6.1 uses bounded sets of edits for monotone tables. Here the coordinates are individual edges. The necessity of (1) for individual edits is elementary. Indeed adding edges can only remove codes. If $X'$ adds an edge with endpoint $v$ to $X$, partition a code on $X^n$ according to the positions equal to $v$. Its size is at most
$$
 \sum_{j=0}^n\binom nj \alpha((X-v)^j)\le (1+\Theta(X'))^n,
$$
using $\alpha(Z^j)\le\Theta(Z)^j$ and the evident convention for the empty graph. Thus $\Theta(X)\le1+\Theta(X')$ even without the added structural conditions.

The main idea for sufficiency is the identity
$$
 f(S)=\max_T\bigl(f(T)-|S\setminus T|\bigr). \tag{2}
$$
In fact $f(T)-|S\setminus T|\le f(T\cup S)\le f(S)$, and $T=S$ gives equality. Each branch will see the **same** pair of letters for a given edit, or neither letter. We prove the required strict packing bound by coupling the branch choices. Expanding to separate independent edit pairs in every branch would change the operation.

## Tools and attribution

We give the required ingredients, adapting the interpolation, partial words and characteristic-function estimates of Ganz §§2–3, 13, 17. Use the complementary graphs $G,H$ of [Mergen](https://www.gokhanmergen.com/agentic-information-theory/papers/shannon-union-antiflag.html) on the nonzero even vectors of $\mathbb F_2^7$. Adjacency of distinct vectors is dot product zero for $G$, one for $H$. Then
$$
 \alpha(G^aH^b)=\min(7^a9^b,9^a7^b)=63^{\min(a,b)}7^{|a-b|}. \tag{3}
$$
Here are details for convenience. Both have independent sets of size seven, given respectively by the complements of the coordinate vectors and the nonzero sums of a subset of the three disjoint pairs $e_1+e_2,e_3+e_4,e_5+e_6$. A $G,H$ pair has the diagonal code of size 63. On $G$ the binary Gram matrix of the vectors $\mathbf1+x$ has rank at most seven, diagonal one and zeros at nonedges between distinct vertices. Its powers restrict to identity matrices on codes. On $H$ the adjacency matrix $A$ has row sum 32 and $A^2=16I+16\mathbf J$ with $\mathbf J$ all ones, since the alternating form is nondegenerate. Hence $I+A/4\succeq\mathbf J/7$. Tensor powers and restriction to a code give the upper bound of seven per copy. Both graphs are vertex transitive by extension of a nonzero vector to a symplectic basis. A random translate of a seven-clique covers each letter with probability $1/9$. Restrict coordinates of either type independently to such cliques and project them away. The expected number retained gives each of the two bounds in (3).

In a partial code a position may be blank, and a distinction must occur at a position occupied by both words. Given a list of graphs $Z_i$ with $\alpha(\prod Z_i^{a_i})\le\prod t_i^{a_i}$ for all nonnegative integer exponents, one has
$$
 \sum_w\prod_{i\text{ occupied by }w}t_i^{-1}\le1. \tag{4}
$$
Indeed concatenate $l$ words and group by occupied counts $a_i$. For a class of size $D$, discard unused types, append blanks until each remaining type has $(l+1)a_i$ slots and put $U=\prod Z_i^{a_i}$. Concatenate $b$ such class elements and fill blanks in order with an arbitrary word from a maximum code in $U^{lb}$. Different strings retain distinctions and different fillings of one string distinguish. Thus $D^b\alpha(U^{lb})\le\alpha(U^{(l+1)b})$. Taking $b$th roots in the limit yields $D\le\Theta(U)\le\prod t_i^{a_i}$. There are at most $(l+1)^{\#\{i\}}$ classes. Sum their weighted sizes and take $l$th roots. Existence and the supremum formula for the capacity follow from supermultiplicativity.

## Common stationary polynomials

We need the following qualitative form of the arithmetic input. For any finite list $\xi_T$ of real algebraic numbers and every sufficiently large integer $R$ one can take a common $t\in(7.2,7.3)$ and graphs
$$
 X_T=E_{c_T}+wH+\sum_{j=1}^{b} v_{Tj}G^j
$$
with positive integral multiplicities. If $d$ denotes a summand's imbalance, equal to $0,-1,j$ respectively, give that summand price $1,63/t,t^j$ respectively. Write $h_T(d)$ for the total price of the summands of imbalance $d$. We can arrange
$$
 \sum_d h_T(d)=R+\xi_T,\qquad
 \sum_d d\,h_T(d)=0,\qquad c_T\ge R/3. \tag{5}
$$
The order is at most $C R$ for a numerical constant $C$. Each $h_T(-1),h_T(0),h_T(1)$ is at least $cR$ and $\sum_d |d|^3 h_T(d)\le C R$ for numerical $c,C>0$. Moreover $h_T(d)-h_U(d)=O_f(1)$ at each $d$, with the support fixed independently of $R$.

Here and below numerical constants may change in different estimates. We supply the construction to clarify the uniformity. In the field $K=\mathbb Q(\xi_T:T\subseteq[k])$ of degree $D$ choose a generator $\gamma$ with distinguished embedding close to $7.25$ and all others close to $-A$, for $A$ arbitrarily large. Indeed choose a rational linear combination of generators separating the embeddings, avoiding finitely many proper subspaces. On its power basis the matrix of embeddings is Vandermonde. Real coefficients interpolate all tuples respecting complex conjugation by uniqueness, and rational approximation gives the desired tuples with distinct entries. Write $\gamma=\beta/h$ with $\beta$ integral, $h\ge1$ integral, and let $m$ be the monic minimal polynomial of $\beta$. Choose $M$ arbitrarily large divisible by $h$ and by every denominator in the power basis expressions in $\beta$ for the $\xi_T$ and $1/m'(\beta)$. Put
$$
 N_0=Mh,\quad t=(1+M\beta)/N_0,\qquad
 g(X)=M^D m((N_0 X-1)/M).
$$
Then $g\in\mathbb Z[X]$, all its positive-degree coefficients are divisible by $N_0$ and $g(0)\equiv(-1)^D\bmod M$. Since every prime of $N_0$ divides $M$, Bézout and $g(t)=0$ give $1/N_0\in\mathbb Z[t]$. Thus $\beta,\xi_T,1/g'(t)$ all lie in $\mathbb Z[t]$, using $g'(t)=N_0M^{D-1}m'(\beta)$. Choose integer polynomials $B_T,C_T$ with $B_T(t)=\xi_T$, $C_T(t)=B'_T(t)/g'(t)$. Then $D_T=B_T-gC_T$ has value $\xi_T$ and derivative zero at $t$.

Write $g(X)^2/g(0)^2=(1-X/t)^2 Q(X)$. We may assume that the consecutive coefficients of $Q$, starting with 1, are positive and each at most $1/1000$ times its predecessor, up to its degree. This holds at the target tuple since there $Q=(1+X/A)^{2D-2}$ for sufficiently large $A$, persists in an open neighborhood, and the shift $1/N_0$ can be made arbitrarily small. Choose $b_0\ge1$ exceeding all degrees of $D_T$. For $L=Q\sum_{i=0}^{b_0}(X/1000)^i$ we have $L_0=1$ and $0<L_j\le L_{j-1}/500$ through its degree. Indeed the term with $i=0$ is bounded by $L_{j-1}/1000$ and the others by the same amount in sum. Now set
$$
 V(X)=63\cdot1000^{b_0} X^{-1}g(X)^2\sum_{i=0}^{b_0}(X/1000)^i
 =C_0/X-a+\sum_{j=1}^b p_j X^j .
$$
Here $63\mid C_0$, $a/C_0=2/t-L_1\in(1/4,1/3)$ and
$$
 \frac{p_j}{C_0}=\frac{L_{j-1}}{t^2}-\frac{2L_j}{t}+L_{j+1}
 \ \in\ [L_{j-1}/60,L_{j-1}/45],
$$
with missing coefficients zero. In particular $b\ge b_0$. The required Laurent polynomials are
$$
 R+D_T(X)+\lfloor R/(2a)\rfloor V(X).
$$
Read their constant, reciprocal and positive coefficients in the graph basis $1,63/X,X^j$. All stated coefficient properties follow since the $D_T$ are fixed, $\lfloor R/(2a)\rfloor C_0/R$ lies between 1 and 2 for large $R$, and both $\sum_{j\ge1}63^j500^{1-j}$ and $\sum_{j\ge1} j^3(7.3)^j500^{1-j}$ converge. The double zero of $V$ gives (5) by evaluating the value and logarithmic derivative.


## The graph with shared editable pairs

Use (5) simultaneously for $\xi_T=f(T)-2|[k]\setminus T|$ and one additional value $0$. Fix a sufficiently large integer $B$ depending on the table. Use (5) with $R=B$ to obtain the branches $X_T$. Write $h_T(d)$ for these branch prices from now on. At every later scale $R\gg B$ use the same $t$ and the polynomial for value zero at scale $R-B$ to obtain a common graph $C$ of price $R-B$. Denote its imbalance prices by $h_C(d)$. Taking a common large graph only once keeps the order bound independent of the number of branches.

Build $Z_S$ as follows.

* Completely join distinct branches $X_T$ to one another.
* Include $k$ separate pairs of letters. Pair $i$ has its internal edge precisely for $i\in S$, and has all edges to $X_T$ precisely for $i\in T$. Different pairs have no edges between them.

Let $q_i=2-\mathbf1_{i\in S}$, $Q_T=\sum_{i\notin T}q_i$ and $P=B+f(S)$. Identity (2) gives
$$
 \sum_d h_T(d)+Q_T=B+f(T)-|S\setminus T|\le P, \tag{6}
$$
with equality for $T=S$. The main graph and its outside alphabet are
$$
 J_S=E_R\vee Y_S,\qquad Y_S=C+Z_S,\qquad
 T_S=(R-B)+P=R+f(S).
$$
We use the name pure for $E_R$. The order of $J_S$ is at most $C_1 R$ for a numerical $C_1$ and all sufficiently large $R$ since $Z_S$ has fixed order. A useful induced subgraph of $Y_S$ is the sum of $C$, $X_S$ and $Q_S$ isolated vertices. Indeed the pairs indexed outside $S$ have no internal edges. This sum has price $T_S$, mean imbalance zero and the uniform moment and mass estimates of (5) after normalization.

## One coupled selection per coordinate

We establish two upper bounds for partial codes on $Y_{S_1},\ldots,Y_{S_n}$. For a word occupying positions $U$ let $r'=|U|$. With a numerical $\eta>0$ the bounds are
$$
 \sum_w\prod_{i\in U}T_{S_i}^{-1}\le1,\qquad
 \sum_w(1+\eta r'/n)\prod_{i\in U}T_{S_i}^{-1}\le1. \tag{7}
$$
The strict version is needed to control all $n$ through a constant times the delay. We first give the sampling rule and then the strict estimate.

At a coordinate with index set $S$, sample the common graph with probability $(R-B)/T_S$ and otherwise sample $Z_S$. In the common graph select one monomial at random proportionally to its price. In $Z_S$ the following events are disjoint.

1. For each $d\ne0$ use an event of probability $M_d=\max_T h_T(d)/P$. In this event select in branch $T$ each particular price-$h$ monomial of imbalance $d$ with probability $h/(PM_d)$, choosing at most one there. Empty events are omitted. The choices can be made independently in different branches.
2. For each pair $i$ use an event of probability $q_i/P$. If the pair is an edge select it as a clique, otherwise select one of its two letters uniformly.
3. Use a remaining event with the probability left over.

The remaining probability is at least $1/4$ by taking $B$ sufficiently large. In fact the nonzero price sums for one branch are at most $B+\xi_T-B/3$, the differences from their maxima are bounded independently of $B$ on a fixed finite support, and $\sum_i q_i\le2k$. The same argument using the third moments in (5), increasing $B$ as needed, gives $\sum_{d\ne0}|d|^3M_d\le C_2$ with numerical $C_2$.

Now in each branch $T$ where no monomial has been selected and no selected pair is nonadjacent to that branch, select each of its constant letters with probability
$$
 1/\left(P-Q_T-\sum_{d\ne0} h_T(d)\right).
$$
Make at most one such choice per branch. This is possible by (6) and the denominator is at least $c_T\ge B/3$. Conditional on the $Z_S$ side, each constant letter consequently has selection probability $1/P$. Other monomials have probability $h/P$, and each pair letter has probability $1/P$.

Retain partial words agreeing with the selections where occupied. Distinctions survive when each selected monomial is given its own product slots with all other slots blank. Indeed two selected letters in different branches, or in a selected pair and a selected branch, are adjacent. A selected pair alone is a clique. Constant letters and selected pair letters need no slots. Thus one may apply (4) with the two prices of (3) to this expanded partial code. Count a constant or pair letter as a monomial of price one and imbalance zero. For the full sampling rule the probability of retaining any specified letter in a monomial of price $h$ is $h/T_S$.

Put $u=\log(t/7)$, $v=\log(9/t)$ and
$$
 B_t(D)=\frac{v e^{uD}+u e^{-vD}}{u+v}.
$$
If $D$ is the total imbalance of a word's occupied letters, its two expected endpoint contributions averaged with coefficients $v/(u+v),u/(u+v)$ equal $B_t(D)\prod_{i\in U} T_{S_i}^{-1}$. This follows directly from the ratios of the price at $t$ to the prices at 7 and 9. We use independent sampling in different coordinates. By strict convexity, zero derivative at zero and $7.2<t<7.3$, $B_t(0)=1$ and $B_t(D)\ge1+\gamma$ for a numerical $\gamma>0$ at all nonzero integers. This proves the first bound of (7).

## Strictness despite overlapping pairs

For each coordinate and small real $z>0$ we will define a complex random variable $L$ on this same sampling space with the following uniform properties.
$$
 \mathbb E L=1,\qquad |L|\le1+C_3 z^2,\qquad
 \mathbb E[L\mid\text{letter retained}]
  =e^{izd}\,a\exp(i b),\quad a\ge1+c_3 z^2,\quad |b|\le C_3 z^3. \tag{8}
$$
Here $d$ is the letter's imbalance and $c_3,C_3>0$ are numerical. We give the details since overlap of the editable pairs prevents independent retention of entire branches.

Conditionally on the $Z_S$ side first define $L_0$ as $e^{izd}$ in event 1, one in event 2, and a constant in event 3 chosen so $\mathbb E L_0=1$ on this side. That constant is
$$
 1+\frac{\sum_{d\ne0}M_d(1-e^{izd})}{1-\sum_{d\ne0}M_d-\sum_i q_i/P}.
$$
Its real part is $1+O(z^2)$ and its imaginary part is $O(z)$ by the moment estimate and remaining probability, so $|L_0|\le1+Cz^2$. For a constant letter in branch $T$ the conditional average of $L_0$ on retention is
$$
 1+\frac{\sum_{d\ne0}h_T(d)(1-e^{izd})}
 {P-Q_T-\sum_{d\ne0}h_T(d)}.
$$
The real part is at least one and the imaginary part is $O(z^3)$ by (5) and $\lvert\sin y-y\rvert\le |y|^3/6$. For a nonconstant letter or a pair letter the conditional average is exactly $e^{izd}$. Take $L=(1+z^2)L_0$ on this side.

On the common side let $\phi(z)=\sum_d h_C(d)e^{izd}/(R-B)$ and set
$$
 L=\left(1-\frac{P}{R-B}z^2\right)e^{izd}/\phi(z)
$$
when the selected common monomial has imbalance $d$. The second moment of the common step is bounded above and below by numerical positive constants, its mean is zero and its absolute third moment is bounded. Hence $\phi(z)=1-\frac12\mathbb E d^2 z^2+O(|z|^3)$ uniformly. In particular $1/|\phi(z)|\ge1+c z^2$ and $|\arg\phi(z)|\le C z^3$ for sufficiently small $z$. Since $P/(R-B)$ can be made uniformly small, (8) follows on both sides, and the two conditional means average to one.

To finish the proof of (7), take $z=h/\sqrt n$ with a sufficiently small numerical $h>0$ and change the sampling law by the real density
$$
 1+\rho\left(\operatorname{Re}\prod_{i=1}^n L_i-1\right).
$$
The product has mean one and modulus at most $\exp(C_3h^2)\le2$. Choose fixed $\rho>0$ small enough that $(1-3\rho)(1+\gamma)\ge1+\gamma/2$. The density is positive. Conditional on retaining a word, the mean of the product is the product of the specified conditional means in (8). For $D=0$ its real part is at least
$$
 (1+c_3 z^2)^{r'}\cos(C_3 r' z^3)\ge 1+\tfrac12 c_3 r' z^2 .
$$
Indeed $(r')^2 z^6\le h^4 r'z^2$ and the modulus is bounded by two. At $D\ne0$ the factor $B_t(D)$ pays for any loss in the density. Applying the endpoint argument to this new law proves the second bound of (7).


## Early codes and exact asymptotic values

Fix a pure word $y\in E_R^n$, regarding alphabets as sets. Keep the words agreeing with $y$ on all their pure positions and erase those positions. Distinctions persist, giving a partial code in the outside alphabets. A word with $r'$ outside letters is retained for $R^{r'}$ choices of $y$. Summing the first bound of (7) yields
$$
 \sum_w\prod_{i\in U}R/T_{S_i}\le R^n.
$$
Since $R\le T_{S_i}$ this gives the unrestricted mixed upper bound $\alpha(\prod_i J_{S_i})\le\prod_i T_{S_i}$.

For the list bound put $F=\max_i f(S_i)$ and take $nF/R$ smaller than a numerical constant. Let $V$ be the set of missing pure words in the code. Each outside word forbids an entire box in $V$ of size $R^{r'}$, since any pure word agreeing off its outside positions would be confusable. For $y\in V$ let $d_y$ count the full coordinate lines in $V$ through $y$. Every retained word has $r'>0$, and all its occupied coordinates belong to those directions. If $d_y>0$, use the strict bound (7) on those $d_y$ positions. For $nF/R\le\min(1,\eta/4)$,
$$
 \sum_{\text{retained }w} R^{-r'}
 \le 1-\kappa/d_y
$$
for numerical $\kappa>0$, since $(1+F/R)^{r'}\le1+2r'F/R$ and one divides by $1+\eta r'/d_y$. With $d_y=0$ there are no retained words, giving a deficit of one. Summing counts each outside word once. The total loss from $R^n$ is therefore at least $\kappa\sum_{y\in V}(1+d_y)^{-1}$, reducing $\kappa$ if necessary. If any outside word occurs, $|V|\ge R$. For uniform $Z$ on $V$,
$$
 \mathbb E d_Z\,\log R\le\sum_i H(Z_i\mid Z_{-i})\le\log|V|
$$
by uniformity on full lines and the entropy chain rule. Jensen's inequality bounds the loss below by $\kappa|V|/(1+\log_R|V|)\ge\kappa R/2$ for $R\ge3$. This proves the list statement for $J_S$.

For the lower bounds use the induced sum of price $T_S$ identified after (6). Choose its labeled monomials independently, each with probability its price divided by $T_S$. The integer imbalances give a walk of mean zero with bounded absolute third moment and probabilities at $-1,0,1$ bounded below by a numerical constant. Write $p_j$ for the chance it is at zero after $j$ steps. Uniformly,
$$
 c/\sqrt j\le p_j\le C/\sqrt j\qquad(j\ge1).
$$
To see this, its characteristic function $\psi$ satisfies $|\psi(\theta)|\le e^{-c\theta^2}$ on $[-\pi,\pi]$ by expanding $|\psi|^2$ and keeping the contributions of the pair $0,1$ in $1-|\psi|^2$. Also $\psi(\theta)=1-\sigma^2\theta^2/2+O(|\theta|^3)$ uniformly with variance bounded above and below. In Fourier inversion for $\sqrt j\,p_j$ put $\theta=u/\sqrt j$. On bounded intervals the integrand differs from $e^{-\sigma^2u^2/2}$ by $o(1)$ uniformly, and the tail is bounded by a Gaussian integral. This gives both estimates at large $j$ and the mass at zero covers bounded $j$.

Every full sequence at zero sum supplies a code of size exactly the product of its prices by (3). Different summand sequences distinguish at a different label. Thus $\alpha(J_S^n)\ge T_S^n p_n$, proving capacity $T_S$. For the delay upper bound stop on the first visit to zero between $\lceil n/2\rceil$ and $n$, discarding failures. The expected number of visits in the window is at least $c\sqrt n$. Conditional on the first such visit, the expected number including it is at most $C\sqrt n$ by fresh increments. The success probability is bounded below by a numerical $c'>0$. Successful prefixes conflict in some common position, so we can take the full code on each prefix and fill its suffix arbitrarily by pure letters. This gives relative size at least $c'(T_S/R)^{n/2}$ compared with $R^n$. For $f(S)>0$ take $n=\lceil C'R/f(S)\rceil$ for a sufficiently large numerical $C'$, using $f(S)/R\le1$ for large scales.

## Order, connectivity and padding

We now pass to an arbitrary sufficiently large prescribed order $N$. Increase the numerical $C_1$ if necessary so $C_1\ge2$. Choose
$$
 R=\left\lfloor\frac{\varepsilon N}{8C_1}\right\rfloor,\qquad
 h=\lfloor\varepsilon N/8\rfloor,\qquad
 p=N-h-|J_S|.
$$
The order $|J_S|$ is independent of $S$. In particular $p\ge3N/4$. First form $D_S=J_S+E_p$ and put $r=R+p$. Then $N-r\le\varepsilon N/4$ gives $N/r<1+\varepsilon$. The pure alphabet $I$ is enlarged by all $p$ letters. A product code splits by positions using this padding and the specific padding letters there. Distinct such parts distinguish automatically. Pure maxima sum to $r^n$ and any outside word incurs the loss of at least $\kappa R/2$ in its part throughout the short interval. For a repeated graph a strict gain in the unpadded graph at any length gives a gain at the same length by using it in the part with no padding. The mixed upper bounds expand to $\prod_i(r+f(S_i))$. Capacities are $r+f(S)$ by the lower bound for disjoint sums given below.

Add $h$ vertices forming a clique. For each of the $N-h$ old vertices choose a distinct unordered pair of clique vertices to which it is **not** adjacent, and join it to all the others. Use first the $h$ consecutive pairs on a cycle of the clique vertices, then the pairs at cyclic distance two, and so on through complete distance classes and a final partial class. Since $(N-h)/h$ is bounded for fixed $\varepsilon$, these choices are available with distances less than $h/2$ for large $N$. Each new vertex misses only $O_\varepsilon(1)$ old vertices. The graph $A_S$ so obtained has at least $h-4$ common neighbors for every two distinct vertices, using the clique. The complement on old vertices is connected by the isolated padding in $D_S$, and every new vertex has a missing adjacency there. Closed neighborhoods of old vertices differ on the clique. New vertices have all clique vertices in their closed neighborhoods and differ from each other on the old vertices by the initial cycle. This proves the structural claims.

In a code every occurrence of a new vertex may be replaced by any padding letter adjacent to it. Old distinctions persist because the padding letter was isolated among old letters and cannot equal a nonneighbor of the replaced vertex. New vertices never supply a distinction against each other. Thus the mixed upper bounds are unchanged. If a new vertex occurs, first replace all other occurrences by fixed allowed choices and expand that single occurrence to **all** its allowed padding letters. They distinguish from one another and yield a code in the old graph enlarged by at least $p-O_\varepsilon(1)-1$ words. This proves the required linear loss also in this case. The old graphs are induced, so their capacity and strict-gain lower bounds persist. Since $R/r$ is bounded below by a positive constant depending only on $\varepsilon$, all estimates have the claimed uniformity.

Finally, capacities multiply from below by concatenating codes in equal powers. For disjoint sums use, for any $0<t_i<\Theta(X_i)$, constants $a_i>0$ with $\alpha(X_i^j)\ge a_i t_i^j$ for every $j\ge0$. Such constants exist by convergence of the roots. Expand the powers by summand sequences and concatenate codes after grouping equal summands, to obtain at least $(\prod_i a_i)(\sum_i t_i)^j$ words in the $j$th power. Taking roots and increasing the $t_i$ gives the sum lower bound. All reverse inequalities needed for graph polynomials follow by expanding the unrestricted mixed upper bounds. This completes the proof.

The algebraicity assumption is used for constructing the branch prices. No restriction on the arithmetic nature of general Shannon capacities is inferred. The threshold order in this proof may grow very rapidly with the table. The graph construction addresses single prescribed edges and uniform delay constants, leaving quantitative minimization of that threshold open.

