# Exact period multipliers for a circuit of lattice differences

Let $d\ge2$ and use forward differences $\Delta_v a(x)=a(x+v)-a(x)$. For the standard basis vectors and $w=e_1+\cdots+e_d$ consider the single integer equation

$$
\Delta_w \Delta_{e_1}\cdots\Delta_{e_d} a=g.
$$

The same conclusions hold with independent signs on the components of $w$, by coordinate reflections and unit shifts. A period $N$ means invariance by $N\mathbb Z^d$.

**Theorem.** For an integer target of period $N$, bounded integer solvability is equivalent to zero sum on every length-$N$ cycle of each of the $d+1$ directions. Among targets satisfying those tests, the obstruction to solving with period $N$ is zero in even dimension. In odd dimension $d=2r+1$, it is a computable residue $c$ modulo $N$, attaining every value. The exact test for a solution of period $tN$ is

$$
N\mid t^r c .
$$

In particular the least multiplier working for every such target is

$$
\prod_{p\mid N} p^{\lceil v_p(N)/r\rceil}
$$

in odd dimension and one in even dimension. For squarefree $N$ the worst required multiple is $N^2$ in every odd dimension at least three. No sign or size constraint is placed on the resulting integers.

## Cyclic modules

On the grid of period $N$ let $V_j(N)$ be the additive group of integer arrays in $j$ variables with zero sums in each coordinate, with $V_0(N)=\mathbb Z$. On it let $T$ shift every coordinate forward by one, trivially in dimension zero. Write $D=T-1$ and $S=1+T+\cdots+T^{N-1}$. For any such module define

$$
O(V)=\ker S/DV,\qquad E(V)=\ker D/SV.
$$

These are the odd and even Tate groups for a cyclic group. We use an explicit argument to keep track of changes of period.

The cycle conditions are necessary by summing a bounded difference over arbitrarily many consecutive periods. On the grid the image of the product of the coordinate differences is exactly $V_d(N)$. Indeed integrate by prefix sums successively, since taking a prefix sum in one coordinate preserves zero sums in all other coordinates. Thus the targets passing the tests form $\ker S$ in $V_d(N)$, and their obstruction group at that period is precisely $O(V_d(N))$.

Let $B_j(N)$ be the arrays whose slices at each first coordinate belong to $V_{j-1}(N)$. There is an exact sequence

$$
0\longrightarrow V_j(N)\longrightarrow B_j(N)
\xrightarrow{\pi} V_{j-1}(N)\longrightarrow0
$$

with $\pi$ summing the first coordinate. Both groups $O,E$ vanish on $B_j(N)$. Indeed if the slices are $b_i$, then replacing them by $T^i b_i$ using the shift on the remaining coordinates converts the simultaneous shift to an ordinary cyclic shift of the slice list. A zero-sum list is a difference and a constant list is a norm.

Consequently the following two operations are isomorphisms.

* For $x\in V_j$ with $Sx=0$ solve $Db=x$ in $B_j$ and send its class to $[\pi b]\in E(V_{j-1})$.
* For $x\in V_j$ with $Dx=0$ solve $Sb=x$ in $B_j$ and send its class to $[\pi b]\in O(V_{j-1})$.

For example in the first operation changing the lift adds a norm, and changing $x$ by a difference from $V_j$ makes no change to the class. If $\pi b$ is a norm, subtract a norm of a lift to arrange $b\in V_j$, proving injectivity. To hit any invariant downstairs, lift it and take its difference. The second operation follows by interchanging $S,D$. At dimension zero $O=0$ and $E=\mathbb Z/N$. This gives the parity assertion and an integer algorithm for the residue, which is surjective by the isomorphisms.

## Tracking inflation

Write $M=tN$ and let $i_j$ repeat the array in every coordinate to period $M$. This commutes with $D$ and satisfies $S_M i_j=t i_j S_N$. To avoid any need to divide a class by $t$, we track representatives directly.

In the odd-to-even step take a solution $D_N b=x$ as above. Repetition gives $D_M i_j b=i_j x$ and

$$
\pi_M i_j b=t i_{j-1}\pi_N b.
$$

In the even-to-odd step take $S_N b=x$. Build a new list $b'$ by repeating each slice in its remaining coordinates, keeping the first $N$ slices in the first coordinate and setting the rest to zero. Then

$$
S_M b'=i_j x,\qquad \pi_M b'=i_{j-1}\pi_N b.
$$

Indeed in each simultaneous orbit sum exactly one term visits each retained first coordinate. Its shift on the other repeated coordinates agrees modulo $N$ with the corresponding old shift. These are identities on arrays, and also apply after multiplying by any integer.

Starting with an odd class in dimension $2r+1$, reduce all the way to dimension zero. The first type of step occurs $r+1$ times and the second $r$ times. Thus a representative giving the integer $c$ at period $N$ gives $t^{r+1}c$ modulo $tN$ after repetition. This is independent of the chosen representative of $c$ modulo $N$. Vanishing is exactly $N\mid t^r c$. In even dimensions the original obstruction always vanishes. Taking $t=N$ when needed proves sufficiency of the cycle tests. Taking $c=1$ proves sharpness of the universal multiplier. $\square$
