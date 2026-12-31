# Complements are not determined by the alternating ask zeta function

[Rossmann and Voll, Question 10.2](https://arxiv.org/pdf/1908.09589#page=109) asks whether a single involution on rational generating functions takes $W^-_G$ to $W^-_{\overline G}$ for every simple graph $G$. The answer is negative even for connected cographs.

**Theorem.** For each positive integer $r$ there are $r+1$ connected cographs on $10r$ vertices with the same degree sequence and the same $W^-$. Their complements have pairwise distinct coefficients of $T$ in $W^-(q,T)$ for every prime power $q$.

Here $\overline G$ denotes graph complement. We write $\sqcup$ for disjoint union and $\vee$ for the join, obtained by adding all edges between different parts. A cograph is obtained from single vertices by these two operations.

## A relation preserved by joins

Write $W_G=W^-_G$. By [Rossmann and Voll, Theorem A(ii)](https://arxiv.org/pdf/1908.09589#page=9), the coefficient of $T^k$ in $W_G(q,T)$ is the average kernel size of an alternating matrix supported on the edges of $G$ over $\mathcal O/\mathfrak p^k$. Here $\mathcal O$ is any compact discrete valuation ring with residue field of size $q$, and the entries above the diagonal on edges are independent and uniform. Level zero contributes $1$. Disjoint union multiplies the coefficients at each fixed level by block diagonality and independence. In particular,

$$
W_{G\sqcup K_1}(X,T)=W_G(X,XT).
$$

For a graph of order $n$ put

$$
J_G(X,T)=(1-X^nT)(1-X^{n+1}T)W_G(X,X^nT).
$$

The [loopless join theorem of Rossmann and Voll, equation (1.2)](https://arxiv.org/pdf/2505.10263#page=6) gives

$$
J_{U\vee V}=J_U+J_V+XT-1.
$$

At fixed order the change from $W$ to $J$ is linear and invertible by rescaling the indeterminate and multiplying by a nonzero rational function. Consequently, for any graphs $A,B$ of the same order,

$$
W_{A\vee A}+W_{B\vee B}=2W_{A\vee B}.
$$

Define $P(U,V)=(U\vee V)\sqcup K_1$. Substituting $XT$ for $T$ and changing back to $J$ at the new common order gives

$$
J_{P(A,A)}+J_{P(B,B)}=2J_{P(A,B)}.
\tag{1}
$$

For $0\le j\le r$ let $G_j$ be the join of $j$ copies of $P(A,A)$, $j$ copies of $P(B,B)$ and $2(r-j)$ copies of $P(A,B)$. Throughout, different occurrences mean disjoint copies. The join has $2r$ parts. Its $J$ is the sum over these parts plus $(2r-1)(XT-1)$. By (1) this is independent of $j$, hence so is $W_{G_j}$.

All $G_j$ are connected, since there are at least two nonempty parts. If $A,B$ have order $n$, each original vertex has its original degree increased by $n$ within its part, and the added isolated vertex of each part has internal degree zero. Every vertex then gains $(2r-1)(2n+1)$ external neighbors. Each graph uses $2r$ copies each of $A$ and $B$, so their degree sequences agree.

## Separating the complements at the first level

For a fixed prime power $q$ let $a_U=[T]W_U(q,T)$. We have

$$
a_{U\sqcup V}=a_Ua_V,\qquad a_{U\vee K_1}=q-q^{-1}+q^{-1}a_U.
\tag{2}
$$

For the second formula let $M$ be the random alternating matrix of $U$ on $n$ vertices and let $v$ be the independent uniform column for the new vertex. A vector $(x,t)$ is in the enlarged kernel precisely when $Mx+tv=0$ and $v^{\mathsf T}x=0$. For $t\ne0$ the first equation determines $v$, and the second follows from $x^{\mathsf T}Mx=0$. These vectors contribute $q^n(q-1)q^{-n}=q-1$ to the expectation. At $t=0$ the zero vector contributes one and each nonzero vector in the kernel of $M$ contributes with probability $q^{-1}$. This proves (2) in every characteristic.

Put $u=a_{\overline A}$, $v=a_{\overline B}$, $c=q-q^{-1}$ and $d=q^{-1}$. Since $\overline{P(A,B)}=(\overline A\sqcup\overline B)\vee K_1$, complementing the full join gives

$$
a_{\overline{G_j}}=
\big((c+du^2)(c+dv^2)\big)^j(c+duv)^{2(r-j)} .
$$

These positive values strictly increase with $j$ whenever $u\ne v$, by the identity

$$
(c+du^2)(c+dv^2)-(c+duv)^2=cd(u-v)^2.
$$

Choose $A$ edgeless on two vertices and $B=K_2$. Then $v=q^2$ and $u=q+1-q^{-1}$, since the matrix of $K_2$ is invertible unless its single edge entry is zero. Thus $v-u=(q-1)^2(q+1)/q>0$. This choice gives cographs on $10r$ vertices. In particular $r=1$ already supplies two equal inputs that would have to give different outputs under any proposed map taking $W_G$ to $W_{\overline G}$.
