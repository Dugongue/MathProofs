# Unit moves on one cubic encode enumerable equivalence relations

Here is the construction used in [the nearest-point argument](Convex-sites.md) and [the capacity reduction](Capacity.md). All coordinates are integers. In the graph of zeros of a polynomial, an edge changes one coordinate by one in either direction.

**Theorem.** There exist a fixed polynomial of degree at most three in finitely many variables and computable marked zeros $m(n)$ for $n\ge 0$ with the following property. For each computably enumerable equivalence relation $E$ on the natural numbers there is an index $e$ such that
$$
 m(2^e(2a+1))\ \text{and}\ m(2^e(2b+1))
 \ \text{are connected exactly when}\ a\,E\,b .
$$
No marked point on that row connects to any other row.

## A cubic test with two fixed endpoints

Write $s(e,a)=2^e(2a+1)$. Enumerate programs that accept pairs of natural numbers. Let $R(A,B)$ hold for integers $A,B$ precisely when $A=s(e,a)$ and $B=s(e,b)$ for some $e,a,b$ such that program $e$ accepts $(a,b)$. This is a computably enumerable relation. By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www.scholarpedia.org/article/Matiyasevich_theorem) it has a representation by simultaneous integer equations $Q_i(A,B,z)=0$ of degree at most two. Indeed, use sums of four squares for natural variables including the inputs, and introduce one auxiliary variable for each addition or multiplication in a polynomial evaluation. Include one identically zero equation.

Let $r$ be the number of equations, $M=r+1$, and introduce a spare variable $z_0$ outside the equations. Put $S=z_0+\sum_j z_j$, $C_i=S+M Q_i$ for $1\le i\le r$, and $C_0=-\sum_{i=1}^r C_i$. For integer selectors $b_0,\ldots,b_r$ define
$$
 H(A,B,Z)=\sum_{i=0}^r \big(b_i(b_i-1)+4b_i C_i\big),\qquad Z=(b,z_0,z).
$$
Let $u$ and $v$ have all witness coordinates zero, with all selectors zero and all selectors one respectively. Both are zeros for every choice of the addresses $A,B$.

With addresses fixed, $u$ connects to $v$ inside $H=0$ exactly when $R(A,B)$ holds. For sufficiency move the witness coordinates to a solution while all selectors are zero, set $z_0$ to cancel their sum, switch the selectors one at a time, and restore the witness coordinates with all selectors one.

For necessity the selectors remain binary, since the first step leaving the binary range would make $H$ equal to two modulo four. When a nonempty proper subset of selectors is on, the selected sum of the $C_i$ is zero. Modulo $M$ it equals $hS$, where $h$ is the number of selected positive indices minus $r b_0$. Thus $0<|h|<M$. A unit step in any witness coordinate changes $S$ by one in absolute value, and cannot preserve this congruence. From the last all-zero selector state before the first all-one state, the witnesses therefore stay fixed during the entire crossing. Each selector switches at least once and each switch requires its $C_i$ to vanish. The dummy equation forces $S=0$, so every $Q_i$ vanishes.

## A single graph with variable addresses

Use two copies $A,A'$ and $B,B'$ of the respective addresses, two switch coordinates $s,t$ and the preceding $Z$. Define
$$
\begin{aligned}
 L&=(1-t)(A-A')^2+s(B-B')^2+(1-s)\|Z-u\|^2+t\|Z-v\|^2,\\
 F&=s(s-1)+t(t-1)+4t(1-s)+8\big(L+4H(A,B,Z)\big).
\end{aligned}
$$
This polynomial has degree at most three. Use the marked points
$$
 m(n)=(0,0,n,n,0,0,u),\quad d(n)=(1,1,0,0,n,n,v)
$$
in the order $(s,t,A,A',B,B',Z)$.

Starting at a mark, every reachable zero has switch pair $00,10$ or $11$, with $L=H=0$. To see the switch restriction, the pair $01$ gives four modulo eight, and the neighbors outside the binary square of the three allowed pairs give two or minus two modulo eight. Within the allowed pairs the equation is $L+4H=0$, with $L$ a sum of active squares. A switch move preserves $H$, so preserves $L=0$ from a state satisfying the assertion. A nonswitch move breaking an active equality would make $L=1$, impossible modulo four. This proves the assertion by induction.

In layer $00$, the pair $A=A'$ is locked, $Z=u$, and the two right addresses are free. In layer $11$ the reverse holds with $Z=v$. In layer $10$ both pairs are locked and $Z$ can move along the fiber $H=0$. Thus a crossing from left address $A$ to right address $B$ is possible exactly when $R(A,B)$ holds. More explicitly, the free addresses on either outside layer can be adjusted one unit at a time, and a walk returning to the same outside layer without visiting the other cannot change its locked address. Recording complete crossings therefore gives a walk in the bipartite graph with edges $R(A,B)$, and each such walk lifts.

On a row where the program accepts an equivalence relation, every edge stays in one equivalence class of that row. Conversely two equivalent left addresses have a common right neighbor by reflexivity and symmetry. The unique factorization of a positive integer into a power of two and an odd number prevents any other row from interfering. This proves the theorem.
