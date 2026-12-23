# Delayed coding gains and the exact price of an auxiliary channel

A channel is a nonempty finite simple graph whose edges are distinguishable pairs. A code is a clique. Let $A\vee B$ denote the product on pairs with adjacency in at least one coordinate, and $A\times B$ the product requiring adjacency in both. Write $M_m(A)=\omega(A^{\vee m})$ and $\Theta(A)=\sup_{m\ge1}M_m(A)^{1/m}$. A graph homomorphism preserves a code injectively. All quantities used below are therefore unchanged by replacing a graph by another admitting homomorphisms in both directions, including inside either product.

We take three external inputs from Truth Mines. Contribution 404, *Prove finite-fold Diophantine representation over all totally real integer rings*, is used over the ordinary integers, addressing the finite-fold question of [Ganz, Remark 11.11](https://hexagonmath.org/pdf/2612.00860v1#page=161). Contributions 626 and 704 are stated where used. All computability assertions concern exact mathematical functions on natural numbers.

## Theorem 1. Computable block optima with unbounded delay

Fix any integer $k\ge2$. A single integer polynomial of total degree at most four with parameter $n$ gives finite nonempty alphabets $A_n$ consisting of **all** integral solutions in each natural fiber. The hypersurface is smooth over the parameter line with geometrically integral fibers. Adjacency is positivity of a fixed symmetric integral bilinear form on the coordinates.

For every $n$ one has $M_1(A_n)=k$. The function $(n,m)\mapsto M_m(A_n)$ is computable, yet

$$
\{n \mid \Theta(A_n)>k\}
$$

is many-one complete among computably enumerable sets. There is no total computable upper bound in $n$ on the first strict gain $M_m(A_n)>k^m$ on the positive instances. The same assertions hold for any prescribed computably enumerable noncomputable set in place of the complete set, with completeness replaced by equality to that set.

**Circle graphs.** Write $E_q$ for the graph on $p=kq+1$ cyclic sites with adjacency at circular step distance at least $q$. The $k$ sites $0,q,\ldots,(k-1)q$ form a clique. Every cyclic interval of $q$ consecutive sites is independent. A random such interval contains any given vertex with probability $q/p$. Thus for any auxiliary graph $H$

$$
k^m\omega(H)\le\omega(E_q^{\vee m}\vee H)
\le (k+1/q)^m\omega(H). \tag{1}
$$

Indeed restricting each circle coordinate independently to one such interval leaves a clique projecting injectively into a clique of $H$. Take expectations. The lower bound uses the product of cliques. Contribution 626, *Prove strict growth of fraction graph capacity above every integer*, gives $\Theta(E_q)>k$ because $p>kq$. For $q\ge2$ the one-use clique number is exactly $k$ by (1).

**Delayed selection.** Let $C$ be the required set, with a fixed effective enumeration. Take any fixed integer $Q\ge2$. At every parameter start with the $k$ sites at ordinary integer positions $0,\ldots,k-1$. If $n$ first appears at stage $s\ge1$ add the mesh $j/q$ for $0\le j\le kq$ with

$$
q=Q+(k+1)^{2s}.
$$

In the enlarged set take edges at ordinary absolute distance in $[1,k-1+1/q]$. This gives precisely $E_q$ up to repeated sites. The initial sites alone always form $K_k$.

For every $m\le s$, the mean value estimate

$$
(k+1/q)^m-k^m\le m(k+1)^{m-1}/q<1
$$

forces equality to $k^m$ in (1) with a singleton auxiliary. To determine a given finite-block optimum it therefore suffices to inspect the first $m$ enumeration stages. If an entry is seen, the resulting graph is explicitly finite and its clique number decidable by finite search. Otherwise the optimum is $k^m$. This proves computability without requiring any algorithm to list the full integral fiber. A computable bound on the first strict gain would decide $C$ by the finite-block tests. The strict gain criterion follows from contribution 626 and the definition of capacity.

**Fixed bilinear test.** Represent the initial positions by triples $(a,b,t)=(i,1,0)$ and the new ones by $(j,q,1)$. For two triples $(a,b,t),(c,d,u)$ put

$$
D=ad-bc,\quad B=bd,\quad
L=(k-1)B+t(1-u)d+u(1-t)b+tu(b+d)/2 .
$$

The integer $L$ on these pairs is $B$ times the required upper distance cutoff, using $k-1$ when both are initial. Thus positivity of

$$
(D^2-B^2)(L^2-D^2)+1
$$

gives exactly the declared edges, including both boundary distances. Clear denominators by a positive factor and take the monomials in each triple up to the required degree as designated coordinates, including the constant one. Symmetry makes the coefficient matrix symmetric. These label lists are uniformly computably enumerable.

**Integral realization.** For completeness, apply contribution 404 to the relation of parameter and designated label, obtaining a polynomial equation with finite witness sets. Introduce uniquely specified gate values for intermediate sums and products to obtain quadratic equations $f_j(y,w)=0$, with $y$ a copy of the tuple $x$ of parameter and label, and $w$ the witnesses and gate values. Use $u=1+2t'$ and the quadratic list

$$
h=(u^2 f_j(y/u,w/u),\ z-u^2,\ u y_i-x_i z)_{j,i}
$$

where the first entries are expanded polynomially. Take the single equation

$$
(u^4-1)/8+\sum h_l^2+\sum_{i=1}^6 v_i^2=0.
$$

Its coefficients are integral after expansion. At integral points all terms are nonnegative since $u$ is odd. Thus $u=\pm1$, $z=1$, $v=0$, and division of $y,w$ by $u$ recovers precisely the desired data. Each witness lifts twice. Distinct lifts of one label are indistinguishable, and projection and choice of representatives give homomorphisms both ways.

In characteristic two the first term reduces to $t'+(t')^2$, the list is independent of $t'$, and shifting $v_1$ by $t'$ allows elimination of $t'$. In other characteristics multiplication by eight gives a weighted homogeneous expression equal to one in coordinates $u,y,w,z,v$, of weights $1,1,1,2,2$ respectively with $x$ fixed. The weighted Euler identity proves relative smoothness even with just the parameter fixed. Over an algebraic closure the six squares give three hyperbolic pairs. The equation is primitive and linear in one member of the first pair since the other pairs ensure the constant coefficient is coprime to its partner. This proves geometric integrality. ∎

## Theorem 2. Exact cost of beating the baseline

Write $L(A)=\sup_H\omega(A\vee H)/\omega(H)$ over nonempty finite graphs. For the same family, $L(A_n)$ is a uniformly computable real. On a positive instance with denominator $q$ it equals $k+1/q$, and the **minimum** $\omega(H)$ permitting a strict gain above $k$ is exactly $q$. On negative instances $L(A_n)=k$. Moreover the function

$$
(n,H)\longmapsto M_m(A_n\vee H)
$$

is computable uniformly in $m$ and the explicit finite graph $H$.

**Proof.** The upper bound follows from (1). If $\omega(H)<q$ then rounding gives no gain. Take $H$ the complement of $E_q$. Its clique number is $q$, since an independent set of $E_q$ has $k$ pairwise disjoint translates by $0,q,\ldots,(k-1)q$ and the interval construction attains the resulting bound. The diagonal in $E_q\vee H$ is a clique of size $kq+1$, proving both sharpness claims. For $K_k$ the ratio is always exactly $k$ by partition into $k$ copies of $H$.

The uncertainty in the ratio after $s$ stages without entry is at most $1/(Q+(k+1)^{2s})$. For the block assertion apply (1) with auxiliary $H^{\vee m}$. After enough stages the difference between its two bounds is less than one, since it is bounded by $m(k+1)^{m-1}|V(H)|^m/q$. Thus an entry seen by that stage determines an explicit graph, and later entry cannot change this optimum. ∎

In particular even a finite suite of tests chosen effectively from $n$, allowing auxiliary alphabets and arbitrary block lengths, cannot always detect a positive case by a strict gain. Such a suite would decide the noncomputable set. The least auxiliary clique budget and the first unaided block length are both unbounded by any computable function of the parameter on positive cases.

## Theorem 3. Uniform categorical loss together with arbitrarily delayed gain

For $k=6$ one can choose the family and one fixed graph $G$ with $\Theta(G)>6$ so that for a single $\delta>0$

$$
\Theta(G\times A_n)\le6-\delta
$$

at **every** parameter. In particular the two factor capacities are both strictly above six precisely on the complete set of Theorem 1, while the product stays uniformly below six. Along entries of increasing first appearance time the smaller factor capacity approaches six from above.

**Proof.** Contribution 704, *Disprove Hedetniemi’s rule for Shannon OR-capacity at exactly six*, provides $G$ with $\Theta(G)>6$ and $c=\Theta(G\times K_6)<6$. Choose the constant $Q$ large enough that $(1+1/(6Q))c<6$.

For any positive instance delete a uniformly random site of $E_q$. The remaining $6q$ consecutive sites split into six independent intervals of size $q$, yielding a homomorphism to $K_6$. In an $m$-use code for $G\times E_q$ delete independently in each circle coordinate. Every word survives with probability $(6q/(6q+1))^m$. The surviving code maps injectively to an $m$-use code for $G\times K_6$ because the color maps preserve adjacency in the second factor and the first factor remains unchanged. Hence

$$
M_m(G\times E_q)\le (1+1/(6q))^m M_m(G\times K_6).
$$

Taking roots and suprema gives the assertion with $\delta=6-(1+1/(6Q))c$. For negative instances the product has capacity exactly $c$. Finally (1) bounds the positive capacity above by $6+1/q$, giving the limit. ∎
