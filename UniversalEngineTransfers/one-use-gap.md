# A quantitative order bound from a one-use code gap

Let $G$ be a graph with specified maximum independent set $I$ of size $R$, and put $m=|V(G)\setminus I|>0$. Suppose every independent set meeting the outside has size at most $R-d$, where $d\ge0$ is an integer. Write $\kappa_3(G)$ for the fractional packing relaxation imposing clique inequalities only on singletons, edges and triangles.

**Theorem.**
$$
\Theta(G)\le\kappa(G)\le\kappa_3(G)
\le R+\tfrac12\max(0,m-2d-2).
$$

In particular, $m\le2d+2$ certifies $\alpha(G^n)=R^n$ for every $n$, already using the triangle relaxation. This gives a sufficient test for exact capacity even when there are more outside vertices than the one-use deficit. A gain $\Delta=\Theta(G)-R>0$ requires
$$
|V(G)|\ge R+2d+2+\lceil 2\Delta\rceil.
$$

**Proof.** For an outside set $S$ let $N_I(S)$ be its neighborhood in $I$. If $S$ is independent and nonempty then
$$
|N_I(S)|\ge d+|S|,
\tag{1}
$$
because $S\cup(I\setminus N_I(S))$ is an independent set meeting the outside.

Take a feasible packing and write $x_v$ for its outside weights and $1-z_a$ for its weights on $a\in I$. The edge and triangle inequalities imply
$$
z_a\ge x_v\quad(a\sim v),\qquad
z_a\ge x_v+x_w\quad(a\sim v,\ a\sim w,\ v\sim w).
$$
The objective is $R+\sum x_v-\sum z_a$. Let $M$ be the largest weight of an outside singleton or sum on an outside edge. Then $M\le1$. The result is immediate if $M=0$. Otherwise divide all $x_v,z_a$ by $M$ for the next argument, keeping the same notation. The outside singleton and edge maximum is now one, and the displayed inequalities still hold.

For $0<t<1/2$ define
$$
S=\{v:x_v>1-t\},\quad B=\{v:x_v<t\},\quad
C=\{v:t<x_v<1-t\},\quad Z_u=\{a:z_a>u\}.
$$
Ignore the finitely many thresholds where equality occurs. The outside count at the two thresholds $t,1-t$ is $m-|B|+|S|$.

If $S$ is empty, an outside edge $vw$ has sum one. Both weights exceed $t$. The union of the two neighborhoods lies in $Z_t$ and their intersection in $Z_{1-t}$. Therefore
$$
|Z_t|+|Z_{1-t}|\ge |N_I(v)|+|N_I(w)|\ge2d+2.
$$

If $S$ is nonempty it is independent by the outside edge bound. We have $|Z_{1-t}|\ge d+|S|$ by (1). When $C$ is nonempty, any of its vertices can be adjoined to $S$ while preserving independence since the two weights across such a pair sum to more than one. Then $|Z_t|\ge d+|S|+1$. In this case
$$
|Z_t|+|Z_{1-t}|\ge2d+2+|S|-|B|.
$$
When $C$ is empty, $|Z_t|+|Z_{1-t}|\ge2d+2|S|$. The outside count at the two thresholds is exactly $2|S|$, so this case contributes no positive excess.

In all cases the excess of the outside count over $|Z_t|+|Z_{1-t}|$ is at most $\max(0,m-2d-2)$. Integrate over $0<t<1/2$. All normalized outside weights lie in $[0,1]$. If some normalized $z_a$ exceed one the integral counts only their truncations, which only increases the estimated excess. Multiplication by $M\le1$ proves the bound. Finally a fractional clique cover of $G$ of cost $\kappa(G)$ gives a fractional clique cover of each strong power by product cliques with product weights. This bounds the code sizes from above. The pure product codes give the matching lower bound when $m\le2d+2$.

## Limits of the packing test

The coefficient two in this sufficient condition cannot be increased if the certificate is required to be $\kappa(G)=R$. Indeed triangle-free graphs $F$ of arbitrarily large order $m$ with $\alpha(F)=o(m)$ exist by a direct probabilistic argument. On $n$ vertices take edge probability $n^{-3/4}$. The expected number of triangles is $O(n^{3/4})$. For $k=\lceil n^{7/8}\rceil$, the expected number of independent $k$-sets is at most $\binom nk\exp(-n^{-3/4}k(k-1)/2)=o(1)$. Deleting one vertex from each triangle of a suitable realization gives the assertion with $m=n-o(n)$.

Completely join such $F$ to an independent set of size $R=\lfloor(m-1)/2\rfloor$. Then $d=R-\alpha(F)$ is the exact one-use gap, $m/d\to2$, and assigning weight $1/2$ on $F$ and zero on the pure side gives $\kappa(G)\ge m/2>R$. This example makes no claim of a strict Shannon-capacity gain. It delineates the scope of the packing certificate.
