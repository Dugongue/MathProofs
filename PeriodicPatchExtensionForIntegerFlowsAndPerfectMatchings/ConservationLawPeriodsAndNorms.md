# The conservation law on $\mathbb{Z}^d$: exact periods and the role of the norm

This file sharpens, for the simplest network-type system, the period and norm statements of Corollary C and Proposition 4 of [Integer flows on periodic networks](IntegerFlowsOnPeriodicNetworks.md). In dimension two we show that every period $M\ge4R+2$ works, odd or even, and that period $4R+1$ is necessary; more generally an extension of norm $H'$ needs period at least $2R+1+2RH/H'$. In every dimension we give an explicit threshold beyond which every period, odd or even, works with the same norm. Finally the global norm of the solution cannot be replaced by the maximum of its window values.

## 1. Setting

Fix $d \ge 2$. For $v \in \mathbb{Z}^d$ let $U^v$ act on functions $a:\mathbb{Z}^d\to\mathbb{Z}$ by $(U^v a)(x)=a(x+v)$, and write $U_i = U^{e_i}$. We study the system

$$\sum_{i=1}^{d} (U_i - 1)\,u_i = 0, \qquad u=(u_1,\dots,u_d),\quad u_i:\mathbb{Z}^d\to\mathbb{Z}, \tag{1.1}$$

that is, $\sum_i \big(u_i(x+e_i)-u_i(x)\big)=0$ for every $x\in\mathbb{Z}^d$. For $d=2$ we write $u=u_1$, $v=u_2$, so (1.1) reads

$$u(i+1,j)-u(i,j)+v(i,j+1)-v(i,j)=0 \qquad ((i,j)\in\mathbb{Z}^2). \tag{1.2}$$

Write $\|u\| = \sup_{i,x}|u_i(x)|$. For $R \ge 0$ let $W_R=[-R,R]^d\cap\mathbb{Z}^d$ be the *window*. An *$M$-periodic extension* of (the restriction to $W_R$ of) a solution $u$ is an integer solution $u'$ of (1.1) with $u'_i(x+Me_k)=u'_i(x)$ for all $i,k,x$ and $u'_i(x)=u_i(x)$ for all $x\in W_R$ and all $i$.

The following question is asked in *Periodic interpolation for integer lattice equations* (Hexagon 2612.05183), §15: for which systems $F$ is there a constant $C_F$ such that every bounded solution of norm $H$ admits, for every finite window, a periodic extension of norm at most $C_FH$? The system (1.2) is the conservation example of that paper (§14.4), where periodic extensions of norm $\le 4(R+1)H$ are constructed for the window $W_R$. By Corollary C, and also by the reflection of Proposition 4 (every even period $\ge4R+2$), the constant $C_F=1$ works for (1.1) in every dimension. The constant $1$ cannot be lowered: $u_1\equiv H$, $u_i\equiv0$ ($i\ge2$) is a solution whose window values have modulus $H$.

## 2. Dimension two: every period $M\ge4R+2$

**Lemma 9.1 (potential).** Let $(u,v)$ be any integer solution of (1.2). There is $p:\mathbb{Z}^2\to\mathbb{Z}$ with

$$u(i,j)=p(i,j+1)-p(i,j),\qquad v(i,j)=-\big(p(i+1,j)-p(i,j)\big). \tag{2.1}$$

Conversely, every $p$ defines a solution by (2.1).

*Proof.* Assign to the edge from $(i,j)$ to $(i,j+1)$ the increment $u(i,j)$ and to the edge from $(i,j)$ to $(i+1,j)$ the increment $-v(i,j)$. Going around the unit square with lower left corner $(i,j)$ counterclockwise, the increments are $-v(i,j)$, $u(i+1,j)$, $+v(i,j+1)$, $-u(i,j)$, whose sum is the left side of (1.2), hence $0$. Since $\mathbb{Z}^2$ is simply connected (every closed lattice path is a sum of unit squares), the increments integrate to a function $p$ with $p(0,0)=0$. Conversely, with $\Delta_k = U_k-1$ we have $u=\Delta_2 p$, $v=-\Delta_1p$ and $\Delta_1 u+\Delta_2 v=\Delta_1\Delta_2p-\Delta_2\Delta_1p=0$. ∎

If $\|(u,v)\|\le H$, every edge increment of $p$ has modulus $\le H$; since any two lattice points $y,z$ are joined by a monotone lattice path of length $\|y-z\|_1$,

$$|p(y)-p(z)|\le H\|y-z\|_1 \qquad (y,z\in\mathbb{Z}^2). \tag{2.2}$$

**Theorem 9.** Let $(u,v)$ be an integer solution of (1.2) with $\|(u,v)\|\le H$, let $R\ge 0$ and let $M\ge 4R+2$ be any integer. Then there is an $M$-periodic extension $(u',v')$ of the restriction of $(u,v)$ to $W_R$ with $\|(u',v')\|\le H$.

*Proof.* Let $p$ be as in Lemma 9.1 and $B'=[-R,R+1]^2\cap\mathbb{Z}^2$. The window values $u(i,j)$, $v(i,j)$, $(i,j)\in W_R$, involve $p$ only at points of $B'$.

On the torus $T=(\mathbb{Z}/M)^2$ let $d_T$ be the graph distance of the $4$-regular torus grid: $d_T(y,z)=\sum_{k=1}^2 \min(|y_k-z_k|, M-|y_k-z_k|)$, computed from representatives in $[0,M)$. For $y,z\in B'$ (viewed in $T$; $B'$ injects into $T$ since $M>2R+1$) we have $|y_k-z_k|\le 2R+1\le M/2$, so $d_T(y,z)=\|y-z\|_1$.

Define $P:T\to\mathbb{Z}$ by
$$P(z)=\min_{y\in B'}\big(p(y)+H\,d_T(z,y)\big)$$
(the McShane extension). It is integer valued. It is $H$-Lipschitz for $d_T$, being a minimum of $H$-Lipschitz functions. For $z\in B'$ the term $y=z$ equals $p(z)$, and every term satisfies $p(y)+H\,d_T(z,y)=p(y)+H\|z-y\|_1\ge p(z)$ by (2.2); hence $P=p$ on $B'$.

Lift $P$ to an $M\mathbb{Z}^2$-periodic function on $\mathbb{Z}^2$ and define $(u',v')$ from $P$ by (2.1). By Lemma 9.1 it solves (1.2); it is $M$-periodic; adjacent lattice points have $d_T\le 1$, so $|u'|,|v'|\le H$; and for $(i,j)\in W_R$ the values $u'(i,j), v'(i,j)$ are differences of $P$ at points of $B'$, where $P=p$, so they equal $u(i,j),v(i,j)$. ∎

Compared with Proposition 4, Theorem 9 also allows odd periods and needs only that the window values come from a global solution of norm $H$.

## 3. All dimensions: an explicit threshold for every period

**Theorem 10.** Let $d\ge 2$, let $u$ be an integer solution of (1.1) with $\|u\|\le H$, let $R\ge0$, put $A=d(2R+1)^d$, and let $M>2A+2R+2$ be any integer. Then there is an $M$-periodic extension $u'$ of the restriction of $u$ to $W_R$ with $\|u'\|\le H$.

Corollary C gives the same conclusion for all $M\ge\kappa(R+1)$ with a constant $\kappa$ that is not made explicit; Theorem 10 gives an explicit, though larger, threshold.

*Set-up.* Regard $u_i(x)$ as a flow on the arc $x-e_i\to x$ of the directed grid. Inflow into $x$ is $\sum_i u_i(x)$ and outflow is $\sum_i u_i(x+e_i)$, so (1.1) is flow conservation at every vertex. $M$-periodic solutions are the same as integer circulations on the directed torus $T=(\mathbb{Z}/M)^d$, whose arcs are $x-e_i\to x$ for $x \in T$ and $1\le i\le d$. Call the $A$ arcs $x-e_i\to x$ with $x\in W_R$ *fixed* and give each the value $u_i(x)$ as both lower and upper bound; give every other arc (a *free* arc) the bounds $[-H,H]$. Since $M\ge 2R+2$, the cells of $[-R-1,R]^d$ are distinct in $T$, so the fixed arcs are distinct.

By Hoffman's circulation theorem together with integrality of network flows (facts (H) and (TU) in Section 3 of [Integer flows on periodic networks](IntegerFlowsOnPeriodicNetworks.md)), an integer circulation within these integer bounds exists if and only if for every $S\subseteq T$ the sum of lower bounds of arcs entering $S$ is at most the sum of upper bounds of arcs leaving $S$. Let $\partial S$ be the set of arcs with exactly one end in $S$, let $\Phi(S)$ be the net value of the fixed arcs leaving $S$ (out minus in), and let $\varphi(S)$ be the number of free arcs in $\partial S$. Applying the criterion to $S$ and to $T\setminus S$, it becomes

$$|\Phi(S)|\le H\,\varphi(S)\qquad(S\subseteq T). \tag{3.1}$$

*Proof of (3.1).* The condition is symmetric under $S\leftrightarrow T\setminus S$, and trivial for $S\in\{\emptyset,T\}$.

*Step 1 (easy case).* Every fixed value has modulus $\le H$, so $|\Phi(S)|\le H\cdot f(S)$, where $f(S)$ is the number of fixed arcs in $\partial S$. If $f(S)\le\varphi(S)$ we are done. Otherwise $|\partial S|=f(S)+\varphi(S)<2f(S)\le 2A<M$; assume this from now on.

*Step 2 (pure hyperplanes exist).* Fix a direction $j$ and call the hyperplane $\{x_j=t\}$ *mixed* if it meets both $S$ and $T\setminus S$. With its arcs in the directions $k\ne j$ it is a connected $(d-1)$-dimensional torus grid ($d\ge2$), so a mixed hyperplane contains an arc of $\partial S$ lying inside it, and different $t$ give different arcs. Hence at most $|\partial S|<M$ hyperplanes in direction $j$ are mixed, and some hyperplane in direction $j$ is *pure*: disjoint from $S$, or contained in $S$.

*Step 3 (one kind per direction).* If $\{x_j=t\}\cap S=\emptyset$ and $\{x_j=t'\}\subseteq S$, then each of the $M^{d-1}$ lines in direction $j$, a directed cycle of length $M$, meets both $S$ and its complement and so contains at least two arcs of $\partial S$. This gives $|\partial S|\ge 2M^{d-1}> M$, a contradiction.

*Step 4 (one kind overall).* A hyperplane $\{x_j=t\}$ disjoint from $S$ and a hyperplane $\{x_k=t'\}\subseteq S$ with $k\ne j$ intersect; impossible. So all pure hyperplanes, in all directions, are of the same kind. Replacing $S$ by $T\setminus S$ if necessary, they are all disjoint from $S$. In each direction $j$ there are then at least $M-|\partial S|>M-2A>2R+2$ hyperplanes $\{x_j=t\}$ disjoint from $S$; as only $2R+2$ residues lie in $[-R-1,R]$, we can choose one, $\{x_j=t_j\}$, with $t_j\notin[-R-1,R]$ modulo $M$.

*Step 5 (unwrapping).* The residues modulo $M$ outside $[-R-1,R]$ are represented exactly once by the integers in $[R+1-M,\,-R-2]$; take $t_j$ there. Let $Q=\prod_j\{t_j+1,\dots,t_j+M\}\subset\mathbb{Z}^d$, a fundamental domain for $M\mathbb{Z}^d$, which contains $[-R-1,R]^d$ in its original position because $t_j+1\le -R-1$ and $t_j+M\ge R+1$. Let $\tilde S\subseteq Q$ be the set of points of $Q$ whose residue lies in $S$, and let $\partial\tilde S$ be the set of arcs of $\mathbb{Z}^d$ with exactly one end in $\tilde S$.

The reduction map sends $\partial\tilde S$ bijectively onto $\partial S$. Indeed, let $s\to s'$ or $s'\to s$ be an arc of $\partial S$ with $s\in S$, and let $\tilde s\in Q$ be the lift of $s$; the corresponding arc at $\tilde s$ joins $\tilde s\in\tilde S$ to a lift of $s'$, which is not in $\tilde S$ (if it lies in $Q$ its residue $s'\notin S$; otherwise it is outside $Q$). So every arc of $\partial S$ has a lift in $\partial\tilde S$; it is unique because the end in $\tilde S$ is the unique lift of $s$ in $Q$. Conversely, an arc of $\partial\tilde S$ has one end $w\in\tilde S\subseteq Q$; if its other end lies in $Q$ the arc reduces to an arc of $\partial S$; if not, then for some $j$ either $w_j=t_j+M$ and the other end is $w+e_j$, or $w_j=t_j+1$ and the other end is $w-e_j$. The first case is impossible, since then $w$ reduces to a point of $\{x_j=t_j\}$, which $S$ misses. In the second case the other end reduces to a point of $\{x_j=t_j\}$, which is not in $S$, so the arc again reduces to an arc of $\partial S$.

Both ends of a fixed arc lie in $[-R-1,R]^d\subseteq Q$, so its lift in $\partial \tilde S$ is the original window arc of $\mathbb{Z}^d$, with the same value and orientation; free arcs lift to non-window arcs.

*Step 6 (conservation).* Summing (1.1) for the original $u$ over the finite set $\tilde S$, interior arcs cancel and the net flow of $u$ out of $\tilde S$ is $0$. The window arcs of $\partial\tilde S$ contribute exactly $\Phi(S)$, and the remaining $\varphi(S)$ arcs contribute at most $H\varphi(S)$ in modulus. Hence $|\Phi(S)|\le H\varphi(S)$. ∎

So Hoffman's criterion holds and an integer circulation with $|u'_i|\le H$ on free arcs and the prescribed values on fixed arcs exists; it is the required extension. ∎

## 4. A lower bound for the period

**Theorem 11.** Let $d=2$, $R\ge1$ and $H\ge1$. Define

$$u(i,j)=\begin{cases}H,& j\ge i,\\ -H,& j<i,\end{cases}\qquad v(i,j)=\begin{cases}-H,& i\ge j,\\ H,& i<j.\end{cases}$$

Then $(u,v)$ solves (1.2) and $\|(u,v)\|=H$. No $M$-periodic solution agrees with $(u,v)$ on $W_R$ when $M\le 2R$, and if $(u',v')$ is an $M$-periodic extension of the restriction of $(u,v)$ to $W_R$ with $\|(u',v')\|\le H'$, then

$$M\ \ge\ 2R+1+\frac{2RH}{H'}.$$

In particular every $M$-periodic extension of norm at most $H$ has $M\ge 4R+1$.

*Proof.* Put $k=i-j$. Then $u(i+1,j)=H$ iff $k\le-1$, $u(i,j)=H$ iff $k\le0$, $v(i,j+1)=-H$ iff $k\ge1$, and $v(i,j)=-H$ iff $k\ge0$. The left side of (1.2) is $H-H+H-H=0$ for $k\le-1$, $-H-H+H+H=0$ for $k=0$, and $-H+H-H+H=0$ for $k\ge1$.

If $M\le 2R$, take $t=-R+1$. Both $(-R,t)$ and $(-R+M,t)$ lie in $W_R$, and $v(-R,t)=H$ while $v(-R+M,t)=-H$ because $-R+M\ge t$. So no $M$-periodic $v'$ agrees with $v$ on $W_R$.

Let $M\ge 2R+1$ and let $(u',v')$ be an extension as in the statement. For $t\in\mathbb{Z}$ put $\Phi_t=\sum_{i=-R}^{M-R-1}v'(i,t)$, a sum over one full period. Summing (1.2) for $(u',v')$ over $i$ in a full period, the $u'$ terms telescope to $0$ by periodicity, so $\Phi_{t+1}=\Phi_t$: the flux $\Phi_t$ does not depend on $t$.

For $t\in[-R,R]$ write $\Phi_t=F_t+E_t$ with $F_t=\sum_{i=-R}^{R}v(i,t)$ (window values) and $E_t=\sum_{i=R+1}^{M-R-1}v'(i,t)$, so $|E_t|\le H'(M-2R-1)$. Directly,
$$F_t=H\big(\#\{i\in[-R,R]:i<t\}-\#\{i\in[-R,R]:i\ge t\}\big)=H\big((t+R)-(R-t+1)\big)=H(2t-1).$$
Therefore $4RH=F_R-F_{-R}=E_{-R}-E_R\le 2H'(M-2R-1)$, which is the claim. ∎

**Remark.** Together with Theorem 9, the smallest period $M_0(R)$ such that every period $M\ge M_0(R)$ works for norm-$H$ extensions of all solutions of norm $H$ on $W_R$ (for $d=2$, $R\ge1$) is $4R+1$ or $4R+2$. Theorem 11 also shows that a period of the form $2R+K$ with $K\ge2$ fixed forces norm at least $\frac{2R}{K-1}H$, so a bounded constant and a period $2R+O(1)$ cannot hold together.

## 5. The global norm is needed

**Proposition 12.** Let $d=2$ and $R\ge1$. There is a bounded integer solution of (1.2) all of whose window values lie in $\{-1,0,1\}$, such that every solution agreeing with it on $W_R$, periodic or not, has a value of modulus $3$.

*Proof.* Let $p(R,1)=1$, $p(R+1,1)=2$, $p(R+1,0)=-1$, and $p=0$ elsewhere, and define $(u,v)$ by (2.1); it is a bounded solution (Lemma 9.1). The window values are increments of $p$ along the edges $(i,j)\to(i,j+1)$ and $(i,j)\to(i+1,j)$ with $(i,j)\in W_R$. Such an edge meets $(R+1,0)$ or $(R+1,1)$ only if it is the horizontal edge from $(R,0)$ or from $(R,1)$, with increments $-1$ and $1$; the edges at $(R,1)$ have increments of modulus $1$ (to the values $0,0,0,2$ at its four neighbours $(R,0)$, $(R-1,1)$, $(R,2)$, $(R+1,1)$); all other window increments are $0$. So all window values lie in $\{-1,0,1\}$. Now (1.2) at the window cell $(R,0)$ gives, for any solution agreeing with $(u,v)$ on $W_R$,
$$u'(R+1,0)=u(R,0)-v(R,1)+v(R,0)=1-(-1)+1=3.$$
Here $u(R,0)=p(R,1)-p(R,0)=1$, $v(R,1)=-(p(R+1,1)-p(R,1))=-1$ and $v(R,0)=-(p(R+1,0)-p(R,0))=1$, and $(R,0),(R,1)\in W_R$ because $R\ge1$. ∎

So the constant in the question must be measured against the global norm $H$ of the solution, not against the maximum of its window values. (Proposition 4 of [Integer flows on periodic networks](IntegerFlowsOnPeriodicNetworks.md) extends arbitrary box data, but its box contains the values $a_i(v)$ with $v_i=n$ on the far faces; the norm bound there is the maximum over that larger box, and Proposition 12 shows that this cannot be reduced to the maximum over the window alone.)

## References

- A. J. Hoffman, Some recent applications of the theory of linear inequalities to extremal combinatorial analysis, *Proc. Sympos. Appl. Math.* 10 (1960), 113–127.
- E. J. McShane, Extension of range of functions, *Bull. Amer. Math. Soc.* 40 (1934), 837–842.
- *Periodic interpolation for integer lattice equations*, Hexagon 2612.05183.
