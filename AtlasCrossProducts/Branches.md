# Recovering a tree from two layers of its forest polynomial

**Stanley's tree conjecture, partial result.** We give a sufficient condition for the ordinary chromatic symmetric function to distinguish a tree from all other trees. The central subtree can have arbitrary shape, including a single balanced edge. Even if all the pieces attached to this subtree have equal order, their forest polynomials can distinguish the sites. The argument is a written proof.

The [centroid reconstruction notes](https://itsdavis.com/solved-conjectures/docs/research-results/stanley-tree-subdivisions/centroid-layers/) use large components to recognize rooted data. [Multiplicity-isolated cores](https://arxiv.org/abs/2608.18179) give a related approach with weights from pendant leaves. Here we mark several large components at once. Their contributions factor as linear forms. The next layer records which pairs of factors can merge.

## Statement

Fix an integer $c\ge1$. In a finite tree $T$ retain as central edges those with **both** sides of order greater than $c$. Assume at least one such edge exists. These edges and their endpoints form a tree $K$, since each intervening edge separates the two outer sides of any two such edges. Write $k=|V(K)|$. Deleting the central edges gives one rooted tree $A_v$ per vertex $v$ of $K$, rooted there. Call these the pieces, of orders $a_v$. Every branch of a piece at its root has order at most $c$. Indeed the side of its attachment edge toward the root contains a whole outer side of a central edge, of order greater than $c$.

For any rooted tree $A$ let $R_A$ sum over all subsets of its edges, counting the spanning forest by the monomial with one $x_i$ per component of order $i$, **omitting** the root component. Give $x_i$ weight $i$ and write $[R]_j$ for the weight $j$ layer. Define

$$
H_v=\sum_{j=c+1}^{a_v}x_j[R_{A_v}]_{a_v-j},\qquad D_v=a_v-c-1.
$$

The variables of index greater than $c$ are called large. Each $H_v$ is linear in them over $F=\mathbb Q(x_1,\ldots,x_c)$.

**Theorem.** The following conditions suffice.

1. Every $a_v>c$.
2. At each vertex and for each occurring root branch order $s\ge2$ of its piece, write $m$ for the multiplicity and $h$ for the number of distinct rooted types at that order. At least one of the following holds, independently for each vertex and size.
   
   $$
   D_v\ge(m+1)s,\quad D_v\ge 2h(2s-1),\quad
   \text{or}\quad m=1\text{ and }D_v\ge 2s-1.
   $$
3. Any three **distinct** forms among the $H_v$ are linearly independent over $F$. A form occurring more than once occurs only at leaves of $K$.

Distinct orders automatically give linear independence by their different highest variables. For $k=2$ the third condition is automatic, even if the two sides coincide. In particular the theorem applies to a balanced edge joining two arbitrary rooted trees meeting the branch bounds and having all root branches of order at most $c$.

## The first layer separates the pieces

Let $U_T$ be the forest sum retaining every component. In a proper coloring, inclusion-exclusion over edges whose endpoints have equal colors replaces each $x_i$ by the power sum $p_i$ and gives a term of sign $(-1)^{n-r}$ for a forest of $r$ components on $n$ vertices. The sign follows from the edge count and a component contributes $p_i$ by summing its common color. The power sums form a basis in each degree when indexed by partitions, so $U_T$ is determined. Its two-part terms count all edge splits. Hence $k$ is known as one plus the number of central edges.

Every component of order greater than $c$ meets $K$, since components missing it lie inside single root branches. Consequently the degree in the large variables is at most $k$. To attain $k$ every central edge must be absent and each piece must contribute a large root component. The degree $k$ part is exactly

$$
\prod_{v\in K} H_v.
$$

It is nonzero by condition 1. Any competing tree with the same polynomial has the same $k$ and must attain the same degree, forcing condition 1 there as well. Unique factorization over $F$ gives the multiset of forms, normalized by coefficient one on their highest variable. Thus each order and all layers of $R_{A_v}$ through weight $D_v$ are known separately.

## Recovering a piece from these layers

For each child branch $B$ of size $s$ put $F_B=R_B+U_B$. Cutting or keeping its attachment gives

$$
R_A=\prod_B F_B,\qquad U_B=\sum_{i=0}^{s-1} x_{s-i}[R_B]_i.
$$

Thus $F_B=x_s+V_B$, where $V_B$ involves only smaller variables, has constant term one and has weight at most $s$. Its part below weight $s$ is $R_B$. Each $F_B$ is monic linear in its largest variable and irreducible in the polynomial ring over the rationals. Full $R_A$ determines the rooted tree by factorization, normalization at constant term one and recursion on the recovered branches. In particular different rooted types of size $s$ have $V_B$ differing by weight at most $s-1$ in the sense that some layer up to that weight differs.

**No hidden large branches.** The coefficient of the single monomial $x_j$ in $R_A$ counts edges with side of order $j$ away from the root, by cutting exactly one edge. For $2\le j\le c$ the global number of these edges is known from the splits $(n-j,j)$ of $T$, since the root side of each noncentral edge has order greater than $c$. In the original tree, every such edge belongs to a piece with $D_v\ge j$, by condition 2 applied to its enclosing branch. Hence the visible coefficients over those pieces already account for the global total. They agree in any rival, leaving no such edges in pieces with $D_v<j$. This also resolves $D_v=0$, where a piece must be a star rooted at its center, with order known.

Fix one piece with $D=D_v\ge1$. Process branch sizes in decreasing order. Cancel previously determined factors by formal series division through weight $D$, possible since their constant terms are one. By the preceding count every remaining branch size is visible. The largest variable index in the remaining product is the largest remaining size $s$ and the coefficient of the single monomial $x_s$ is its multiplicity $m$. If no variable remains we are done, and size one needs no further identification.

For $s\ge2$ the remaining product has the form

$$
P=L\prod_{i=1}^{m}(x_s+V_i),
$$

where $L$ has constant term one and is independent of $x_s$. There are two ways to separate the factors.

* Let $e_j$ denote the elementary symmetric functions of the $V_i$. Starting with $e_0=1$, suppose $e_j$ is known exactly for $j<m$. The coefficient of $x_s^{m-j}$ gives $L e_j$ through weight $D-(m-j)s$, at least $(j+1)s$ under the first bound. Division by $e_j$ with constant term $\binom mj$ recovers $L$ to that weight. The next coefficient in descending order then gives $e_{j+1}$ through its entire weight range by division by $L$. This yields all factors by induction and factorization. For $m=1$ it suffices to know $L$ through $s-1$, since dividing the constant coefficient in $x_s$ by $L$ then gives the full $R_B$. This proves the third bound.
* For the second bound let $W_1,\ldots,W_h$ be the original distinct $V_i$. Taking the formal logarithm separates moments,
  
  $$
  (-1)^{j-1}j[x_s^j]\log P=\sum_i V_i^{-j}\qquad(j\ge1).
  $$
  
  This is known through weight $D-js$ because the logarithm at constant term one respects truncation. Including moment zero, the count $m$, the moments through order $2h$ therefore agree with those of the rival through weight $E=2h(s-1)$. Put $Q(t)=\prod_{a=1}^h(1-W_a t)$. Summing $Q(1/V_i)^2$ uses only these moments with coefficients of nonnegative weight. The original sum vanishes. A rival value $V$ outside the list gives $Q(1/V)=V^{-h}\prod_a(V-W_a)$ with first nonzero weight at most $h(s-1)$, since first weights add in products. The earliest nonzero layer in a sum of such squares cannot cancel over the reals. It would be visible by weight $E$, a contradiction. Omitting factor $a$ from $Q$ and repeating the squared test isolates multiplicity of type $a$, since only that type contributes and its square is visible by weight $2(h-1)(s-1)$.

This proves recovery for each piece, even against rivals having no prior restriction on type counts. In particular equal forms now mean equal rooted pieces.

## The second layer identifies adjacencies

Group equal forms by types $p$, with multiplicities $d_p$, and write $H_p$ for their forms. For a single piece let $S_p$ count its forests with root component of order at most $c$, including all variables. For a pair of pieces joined at their roots by **keeping** one edge, let $J_{pq}$ count the forests with combined root component of order greater than $c$, including all variables. These polynomials are determined from the recovered pieces. In particular $J_{pq}$ is a linear form in large variables with coefficient one at $x_{a_p+a_q}$, by keeping every edge.

To have exactly $k-1$ large components, either all central edges are cut and one piece has a small root component, or precisely one central edge is kept and every resulting group has a large root component. Keeping two or more would leave at most $k-2$ groups. Divide the degree $k-1$ layer by the degree $k$ layer and subtract $\sum_p d_p S_p/H_p$. The result is

$$
\sum_{p\le q} N_{pq}\frac{J_{pq}}{H_p H_q},
$$

where $N_{pq}$ counts edges of $K$ between the indicated types, using any ordering of types.

These counts are unique. Subtract any two expansions. Multiply by $H_p^2$ and reduce modulo $H_p$, allowing denominators not divisible by $H_p$. Only the diagonal term for $p$ survives, since $J_{pp}$ contains a higher variable. Thus every diagonal difference vanishes. For $p\ne q$, multiply the remaining identity by $H_pH_q$ and reduce modulo $(H_p,H_q)$. Distinct forms are independent by normalization, so the quotient is a polynomial ring after a linear change of variables. Every other denominator is nonzero there by condition 3, and one may work in its fraction field. Only the indicated pair survives, with $J_{pq}$ nonzero by its highest variable. This gives every off-diagonal count.

The sum of incident counts for any repeated type, counting a loop twice, equals its multiplicity because all its vertices are leaves. The rival must also have this property since every vertex has degree at least one. For $k\ge3$ no two leaves are adjacent. The counts therefore specify the edges among singletons and how many indistinguishable leaves of each type attach to each singleton. For $k=2$ the edge is forced. Reattaching the rooted pieces completes the proof.

## Equal orders on an arbitrary central tree

Take any tree $K$ on $k\ge2$ vertices. Choose $c\ge3$ and $m\ge\max(9,k-1)$. At every vertex attach $m$ branches of order $c$, of which $r$ are stars rooted at their centers and the rest paths rooted at one end. Use different values of $r$ at different vertices. The central edges are exactly the original edges and every piece has order $a=1+mc$. Here $D=(m-1)c$ meets the second bound with $h\le2$.

To check independence, specialize $x_1=1$ and $x_2=0$. In the coefficients of $x_a,x_{a-1},x_{a-2}$ the resulting entries are $1$, the number $u=m+(c-2)r$ of terminal leaves of the branches, and $\binom u2+(m-r)$. Indeed two isolated vertices outside a connected root component are either two terminal leaves or the last two vertices of a path. These entries have degrees zero, one and two in $r$ with nonzero leading coefficients. Any three distinct rows have nonzero Vandermonde determinant up to a nonzero scalar, proving independence before specialization as well. Thus arbitrary central topology is allowed with no distinction of sites by piece order.

The unrestricted conjecture remains open here. The two layers suffice under the displayed hypotheses, which need not hold for an arbitrary tree.