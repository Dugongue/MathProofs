# Stretched-exponential delay for ordinary Shannon capacity

**Theorem.** There exists an absolute $c>0$ such that, for every sufficiently large graph order $N$, put

$$
L=\left\lfloor\exp\!\left(c\,\frac{(N\log\log N)^{1/3}}{\log N}\right)\right\rfloor .
$$

There are connected diameter-two graphs on the same $N$ labels, with a common independent set $I$ of size $R=\lfloor N/2\rfloor$, satisfying all of the following.

* At least $L$ distinct rational capacities lie strictly between $R$ and $R+1/L$. They have a common squarefree reduced denominator $K>L$.
* One further graph has capacity exactly $R$. For each positive-gap graph three specified edge additions also suffice to bring the capacity down to $R$.
* In **every** product of $j\le L$ members, with repetitions allowed, the unique maximum code is $I^j$. In particular every one of the first $L$ independence numbers is exactly $R^j$ at length $j$.
* Capacities multiply on all products of the family and add on disjoint unions of those products. For every positive gap $\Delta=\Theta(G)-R$ in this family the first improving length has order $R/\Delta$, with absolute comparison constants.

Thus even full knowledge of the optimizing words in all the indicated tests cannot determine whether there is any improvement over one use. The conclusion concerns exact determination, with small absolute gaps. For related work see [Alon and Lubetzky](https://arxiv.org/abs/cs/0608021) and the [initial powers note](https://itsdavis.com/solved-conjectures/results/shannon-capacity/initial-powers/).

The proof combines the [grid certificates](Grid.md) with the [late return and partial code estimates](Returns.md). The arithmetic step uses smaller auxiliary primes to realize every residue modulo one.

## 1. All residues with a common denominator

Let $x$ be large, $\mathcal P$ the primes in $(x/2,x]$ and $K=\prod_{p\in\mathcal P}p$. By the [prime number theorem](https://mathworld.wolfram.com/PrimeNumberTheorem.html), $\log K$ has order $x$. Take $\mathcal Q$ to consist of the odd primes at most $3\log x$. Then $Q=\prod_{q\in\mathcal Q}q>x$ for large $x$. Write $l=|\mathcal Q|$. The prime sets are disjoint.

For each integer $0\le h<K$ we construct a disjoint union of odd grid blocks whose capacity is congruent to $h/K$ modulo one. Each block $B_k$ contributes $1/k$ modulo one. For a rational number whose denominator divides $KQ$, its residue at a prime $p\mid KQ$ will mean the reduction modulo $p$ after multiplication by $p$. This is well defined because $KQ$ is squarefree. Equality of all these residues is equivalent to equality modulo one.

For each large prime $p\in\mathcal P$ write $u_p$ for the desired residue. Choose an integer $0\le z<p$ with

$$
l+z/Q\equiv u_p\pmod p.
$$

By the Chinese remainder theorem choose $0\le a_q<q$ for all $q\in\mathcal Q$ such that

$$
\sum_{q\in\mathcal Q}a_q/q=z/Q+b
$$

with $b$ integral. Indeed choose $a_q(Q/q)\equiv z\bmod q$. Since $0\le z/Q<1$ and the sum is in $[0,l)$, we have $0\le b<l$. Take $a_q$ copies of $B_{pq}$ for each $q$, and $l-b$ copies of $B_p$. Their residue at $p$ is precisely $u_p$, and they have zero residue at every other large prime. After all these steps cancel the residual contribution at each small prime $q$ with at most $q-1$ copies of $B_q$. This leaves all large-prime residues intact.

The blocks have order $4(k+1)^2$. The total order is at most

$$
O\left(\sum_{p\in\mathcal P}p^2
  \left(l+\sum_{q\in\mathcal Q}q^3\right)
  +\sum_{q\in\mathcal Q}q^3\right)
=O\left(\frac{x^3(\log x)^3}{\log\log x}\right),
$$

using the prime number theorem at both scales. In particular $M$, any integer upper bound of this last order on the number of vertices, also bounds the capacity. Add isolated vertices to obtain a graph $F_h$ of capacity exactly $M+h/K$ and order at most $2M$. For $h=0$ one can simply take $E_M$.

## 2. Hiding all the answers together

Take

$$
x=\epsilon\, (N\log\log N)^{1/3}/\log N
$$

with $\epsilon>0$ sufficiently small and fixed. As in [Returns](Returns.md) put $Y=63G+64H$. Choose $M=\lfloor N/(10|V(Y)|)\rfloor$. For sufficiently small $\epsilon$ and large $N$ the preceding order bound before isolated padding is below $M/1000$. Put $R_0=1008M$. For $0<h\le\sqrt K$ coprime to $K$ take

$$
J_h=E_{R_0}\vee (Y\boxtimes F_h).
$$

The capacity is $R_0+1008h/K$, of reduced denominator $K$ since the primes are large. We may use all prime $h$ between $\sqrt K/2$ and $\sqrt K$, which exceed $x$ and supply $\exp(\Omega(x))$ choices. The relative excess $\delta_h=1008h/(KR_0)$ has reciprocal at least $M\sqrt K$. This dominates $\Theta(F_h)\log(2+m_h)$ uniformly, where $m_h$ counts grid blocks, since $m_h\le2M$. Thus the first improving length is bounded above and below by absolute multiples of $R_0K/(1008h)$, and the initial uniqueness theorem holds jointly through $L$ for a sufficiently small choice of $c$. Also $1008/\sqrt K<1/L$ and at least $L$ choices exist. As comparison take $E_{R_0}$.

## 3. Equalizing the labels and orders

Add $R-R_0$ isolated vertices by disjoint union to each graph. A product now splits into disjoint parts according to the positions using these extra vertices and their specified values. On each remaining product the uniqueness conclusion holds for short lengths. The union of the optimal codes is exactly the product of the enlarged independent sides. Including an independent graph as a factor simply partitions a code by its independent letters. Label all independent sides identically.

For a single graph, after adjoining $s$ isolated vertices its $n$th independence number becomes

$$
\sum_{j=0}^n\binom nj s^{n-j}\alpha(J_h^j).
$$

The first strict improvement is therefore unchanged, and capacity increases by $s$ by the union argument in [Grid](Grid.md). Since $R_0$ is a fixed positive fraction of $R$ up to rounding, the asserted first-length estimate follows. The same disjoint expansion gives exact capacity arithmetic on products and their sums. For the upper bound expand all powers into mixed products and apply the product bound in [Returns](Returns.md) to each part. For the lower bound concatenate codes and use the disjoint union lower bound from the grid proof.

The order so far is at most $R+2M|V(Y)|<N$. Pad to $N$ with universal vertices adjacent also to one another. Replacing any universal symbol by any old letter preserves all previous distinctions, so no code size can increase in any product. If a maximum short code used such a symbol, replacing that occurrence in two different ways while keeping all other replacements fixed would give two distinct maximum codes on the old alphabets. The two corresponding words cannot coincide with a different word of the code because each distinction is preserved. This contradicts uniqueness. Padding gives connectivity and diameter two.

## 4. Erasing the whole gain with three edges

The slack in the choice of $M$ ensures each $F_h$ contains an isolated letter before taking its product with $Y$. Thus $Y\boxtimes F_h$ has a bare $H$ component. In that component let $C$ be the clique of seven vectors $\mathbf1+e_i$. Their first three members sum to a vector $v$ outside $C$ and nonzero, pairing to zero with those three and one with the other four. Insert the three missing edges from $v$ to $C$. The resulting graph $Z$ contains an eight-clique $B=C\cup\{v\}$.

We give a fractional clique cover of $Z$ of weight $9-1/210$. Write $\mathcal T$ for the symplectic orbit of $C$, $h_0$ for the number of members through any vertex, and $A$ for the adjacency matrix of $H$. Then

$$
D=\frac1{h_0}\sum_{Q\in\mathcal T}\chi_Q\chi_Q^{\mathsf T}
=I+\frac3{16}A\succeq\frac14 I .
$$

Indeed ordered adjacent pairs are transitive by extension of a symplectic pair to a basis. The six neighbors per clique are spread over 32 neighbors. The spectral estimate follows from $A^2=16I+16J$ as in [Returns](Returns.md).

Give $B$ weight $\eta=1/30$ and each $Q$ weight $(1-\eta\chi_Q^{\mathsf T}D^{-1}\chi_B)/h_0$. These are nonnegative by $\|D^{-1}\|\le4$ and $4\sqrt{7\cdot8}<30$. The coverage vector is $\mathbf1-\eta D D^{-1}\chi_B+\eta\chi_B=\mathbf1$. Summing the coverages gives the stated total weight. Normalize the weights to obtain random cliques.

Expand $Y\boxtimes F_h$ over its summands before the edits. Use the binary and real bounds on each product of summands, taking their weighted geometric mean with binary weight $\theta=\log(9/8)/\log(9/7)$. As in [Returns](Returns.md), the unedited prices are $8$ for $G$ and $63/8$ for $H$, times the corresponding grid prices if present. The edited bare copy can use binary-side clique price $9-1/210$ and the same real bound seven as before, since adding edges only removes zero constraints. Its interpolated price is therefore

$$
(63/8)(1-1/1890)^\theta .
$$

Summing over component patterns in every power gives a capacity loss of at least $(63/8)\theta/1890$ inside $Y\boxtimes F_h$. This fixed positive amount exceeds the gap $1008h/K$ for large $N$.

For any graph $W$ of capacity at most $R_0$, the join $E_{R_0}\vee W$ has capacity exactly $R_0$. Apply the partial word inequality (1) of [Returns](Returns.md) with price $R_0$ at each $W$ position and sum over words on the independent side as in its Section 4. Thus after the three edits our full graph has capacity exactly $R$. Throughout, the independent side survives and adding edges can only remove codes. All stated initial maximum codes remain unique.

In particular one of the three single-edge steps loses at least $\Delta/3$. Also, the graph immediately before the first strict decrease has precisely the original rational capacity and a single edge whose insertion strictly decreases it. These two existential choices need not coincide.
