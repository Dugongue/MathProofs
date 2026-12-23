# The multiplicative Merino–Welsh inequality with subdivisions

Let $G$ be a connected loopless bridgeless multigraph. Write $A,C,\tau$ for the numbers of acyclic orientations, strongly connected orientations and spanning trees. Put $\rho=AC/\tau^2$. A series class consists of all edges belonging to exactly the same cycles as a given edge, counting digons as cycles. The two edges at a degree-two vertex belong to the same class.

Call a degree-two vertex exceptional if its series class has size two and it does not have two distinct neighbours both of degree three. Write $b$ for the number of exceptional vertices.

**Theorem.** With $\beta=16/17$ we have
$$
\rho(G)\ge\beta^{\max(0,b-2)}.
$$
Consequently the multiplicative Merino–Welsh inequality holds for $b\le 2$, including every subdivision of a bridgeless loopless cubic graph and every graph obtained from a loopless bridgeless graph of minimum degree three by subdividing selected edges at least twice each. It implies $\max(A,C)\ge\tau$ in these cases. The unrestricted question remains open here.

We use [Jungang Chen, The multiplicative Merino–Welsh inequality for graphs of minimum degree at least three](https://arxiv.org/abs/2612.32558), specifically Theorem 3 with the exponent counting **all** degree-two vertices, Lemma 6 on terminal identification and Lemma 8 on series classes.

## Series deletion

Induct on the number of edges to prove $\rho(G)\ge\beta^b$. A singleton has ratio one. If every degree-two vertex is exceptional, Chen's Theorem 3 applies. Otherwise choose a nonexceptional degree-two vertex $v$ with class $S$ of size $h$. Its neighbours are distinct since two parallel edges at $v$ would form their own class of size two.

Removing $S$ leaves $h$ connected bridgeless components $H_i$ arranged cyclically by the removed edges. Indeed after deleting one class edge the others are precisely the bridges, each separating the ends of the deleted edge. Each component has two attachment vertices, possibly equal. Denote its counts by $A_i,C_i,\tau_i$ and let $C'_i$ be the strong count after identifying these terminals, with two orientation choices per resulting loop. For coincident terminals set $C'_i=C_i$. Put
$$
g_i=A_i(C_i+C'_i)/\tau_i^2\ge 2\rho(H_i).
$$
The inequality follows by projecting strong orientations. For $e\in S$, Chen's Lemma 8 gives
$$
A(G-e)C(G)/\tau(G-e)^2=\prod_i g_i .
$$
Indeed the bridges give $2^{h-1}$ choices in an acyclic orientation and are mandatory in a tree. In a strong orientation orient the class coherently in either direction. For each component the internal orientation must be strong after adding a directed return edge between its terminals. There are $(C_i+C'_i)/2$ choices by deletion–contraction and reversal, also valid for coincident terminals.

All other series classes persist inside the components, possibly enlarged. Every remaining edge lies on a remaining cycle and every former class mate must be on that cycle. A previously nonexceptional degree-two vertex outside the removed class stays nonexceptional. Indeed if a cubic neighbour drops in degree, it now has degree two by bridgelessness, extending the series class through that neighbour. The extra edge is distinct from the original two since the original neighbours were distinct. Thus only the attachment vertices can newly count towards the exponent, at most two per nonsingleton component.

## Suppression

For an edge $e$ incident to $v$, put $F=G/e$, suppressing $v$. This preserves all other degrees, introduces no loops and preserves the cycles with $e$ omitted from their edge sets. Thus outside $S$ no previously nonexceptional degree-two vertex becomes exceptional. Also $C(F)=C(G)$ since the path must be coherently oriented. By deletion–contraction,
$$
A(G)=A(F)+A(G-e),\qquad \tau(G)=\tau(F)+\tau(G-e).
$$
We have $A(F)\le A(G-e)$ by lifting an acyclic orientation through the identification. Hence $a=A(F)/A(G)\le1/2$. Whenever $b(F)\le b$, it suffices to show
$$
\prod_i g_i\ge (3+2\sqrt2)\beta^b. \tag{1}
$$
Indeed
$$
C(G)(\sqrt{A(G)}-\sqrt{A(F)})^2
=C(G)A(G-e)\frac{1-\sqrt a}{1+\sqrt a}
\ge\beta^b\tau(G-e)^2.
$$
Taking square roots and adding the induction inequality for $F$ gives the result.

If $h\ge4$, or if $h=3$ and $v$ is the only degree-two vertex incident with $S$, suppression gives $b(F)\le b$. At least one component is a singleton. Induction and the attachment count give
$$
\prod_i g_i\ge 2^h\beta^{b+2(h-1)}.
$$
This implies (1) since $8\beta^4>3+2\sqrt2$ and $2\beta^2>1$.

## Three edges with two internal vertices

If $h=3$ and at least two components are singletons, the graph is a connected bridgeless graph $H$ with a three-edge path attached at terminals $x,y$. When these coincide the graph is a one-vertex union with a triangle. Its ratio is $4\rho(H)/3$, sufficient since $b(H)\le b+1$.

Otherwise shorten the path to one edge, giving $J$ with $b(J)\le b$. Write $A_H,C_H,\tau_H$ for the counts on $H$, and $C'_H$ as above. Then
$$
C(G)=C(J)=C_H+C'_H,\quad
A(G)=6A_H+A(J),\quad
\tau(G)=2\tau_H+\tau(J).
$$
The six incoherent orientations allow any acyclic orientation of $H$. A tree can omit one path edge in three ways when its restriction spans $H$ as a tree. The choices using the entire path correspond to trees of $J$ using the shortened edge. Since $A(J)\le2A_H$, we have $A(J)/A(G)\le1/4$. Thus
$$
C(G)(\sqrt{A(G)}-\sqrt{A(J)})^2\ge 2 A_H(C_H+C'_H).
$$
It suffices that $A_H(C_H+C'_H)\ge2\beta^b\tau_H^2$, by adding the square-root inequality for $J$. This follows from induction when $b(H)\le b$. Otherwise at least one terminal has degree two in $H$. Chen's Lemma 6(1) gives $C'_H\ge2C_H$, so induction suffices again since $3\beta^2>2$ and $b(H)\le b+2$.

## Two edges between cubic neighbours

Now $h=2$ and $v$ has distinct cubic neighbours $x,y$. Suppression gives $b(F)\le b$. The two components are the singleton $v$ and a graph $H$ in which both terminals have degree two. If $x,y$ are nonadjacent and $H-\{x,y\}$ is connected, Chen's Lemma 6(2) gives $C'_H\ge3C_H$. The product in (1) is at least $8\beta^{b+2}$, sufficient.

In all remaining cases $C'_H\ge2C_H$ by Lemma 6(1). When $x,y$ are adjacent, either $H$ is a digon, with ratio one, or their incident edges belong to a common class of size at least three. When they are nonadjacent and their deletion disconnects $H$, each remaining component has at least two edges to the terminals by bridgelessness. There are exactly two components with two edges each. Connectivity forces one edge to each terminal from both components. Every cycle using any of the four edges uses all four. Thus in either case apart from the digon neither terminal is exceptional in $H$, giving $\rho(H)\ge\beta^b$. This holds for the digon as well. The product in (1) is therefore at least $6\beta^b$. This finishes the induction.

## Recovering two powers

Use Chen's one-vertex union argument. If $b=1$, identify the exceptional vertices of two copies. If $b\ge2$, choose two distinct exceptional vertices and join $t$ copies in a chain by identifying the second in each copy with the first in the next. Each identification removes two exceptional vertices without changing the status of any other vertex. In particular a degree-two neighbour of an identified vertex could not previously have relied on it as a cubic neighbour. Cycles remain within individual copies. All three counts multiply, so in the chain case $\rho(G)^t\ge\beta^{t(b-2)+2}$. Taking roots and passing to the limit proves the stated improvement.
