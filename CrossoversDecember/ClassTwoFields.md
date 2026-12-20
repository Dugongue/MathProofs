# Exact local equivalence counts for number fields with normal closure of class at most two

Let $M(n)$ be the largest number of pairwise nonisomorphic degree $n$ number fields having isomorphic algebras over $\mathbb Q_v$ for every place $v$, subject to the normal closure of one field having Galois group nilpotent of class at most two.

**Theorem.** Write $d_p=v_p(n)$. Then

$$
M(n)=\prod_{p\mid n} p^{\lceil d_p/2\rceil\max(0,\lfloor d_p/2\rfloor-1)}.
$$

The same maximum holds when local agreement is required only away from a finite set of places. For example, in degree $2^{2k}$ the answer is $2^{k(k-1)}$ for $k\ge1$. The proof characterizes maximizing faithful transitive actions at every prime power degree $p^d$ with $d\ge4$.

## Reduction to almost conjugacy

Two subgroups of a finite group are almost conjugate if they meet each conjugacy class in the same number of elements. This is equivalent to equality of the permutation characters of their coset actions. Indeed, the value at $g$ is the number of conjugates of $g$ in the subgroup times $|C_G(g)|$ divided by the subgroup order. The character value at the identity determines that order.

Pass to a common finite Galois closure of two fields. Local agreement at almost all primes implies equal permutation characters by the Chebotarev density theorem applied to unramified primes. The kernel consists precisely of the elements with character value $n$. Thus both fields have the same normal closure in a fixed algebraic closure. Its Galois group $G$ acts faithfully on the cosets, so each corresponding subgroup is core-free, meaning that the intersection of its conjugates is trivial. Field isomorphism corresponds to conjugacy of subgroups.

Conversely, for any finite solvable group we may choose a Galois realization over $\mathbb Q$ with cyclic decomposition groups at every place, by Shafarevich's theorem in the form stated by [Kim and König, Theorem 5.1](https://arxiv.org/abs/1911.08742). Equal characters on a cyclic group imply isomorphic sets, since fixed point counts for all powers of a generator recover its cycle counts by divisor inversion. Thus almost conjugate subgroups in such a realization give local agreement everywhere.

A finite nilpotent group is the direct product of its Sylow subgroups, and every subgroup splits accordingly by taking powers isolating the prime components. Almost conjugacy and conjugacy both factor over these components, by the product description of conjugacy classes. The indices on the components are $p^{d_p}$. A component of index one is trivial by faithfulness. It suffices to solve the finite group problem for a $p$-group and then take products.

## The exact parameter space

Let $H\le G$ be core-free of index $p^d$, $d\ge1$, and put $Z=Z(G)$. We assume $[G,G]\le Z$. Then $H\cap Z=1$ and $[H,H]=1$. Every almost conjugate subgroup lies in $HZ=H\times Z$ and has the same image as $H$ modulo $Z$, because conjugation preserves every coset of $Z$. Thus it is the graph of a homomorphism $f:H\to Z$.

Use additive notation for the two abelian groups $H$ and $Z$. Conjugation by $g$ sends $(h,0)$ to $(h,u_g(h))$, with $u_g(h)=ghg^{-1}h^{-1}$ in the original group notation. The maps $u_g$ form a subgroup $U$ of $\operatorname{Hom}(H,Z)$, the image of a homomorphism from $G$ with kernel containing $HZ$. Put

$$
F=\{f\in\operatorname{Hom}(H,Z): f(h)\in U(h)\text{ for every }h\in H\},
\qquad U(h)=\{u(h):u\in U\}.
$$

A graph is almost conjugate to $H$ exactly when $f\in F$, since each coset $hZ$ contains one graph point and one point of $H$. Two graphs are conjugate exactly when their maps differ by an element of $U$. The count is therefore $|F/U|$. The maps in $U$ separate points of $H$, because their common kernel is $H\cap Z$.

Write $|Z|=p^s$, $|U|=p^a$, and $r=d-s$. Here $s\ge1$ and $a\le r$. Let $b$ be the number of cyclic factors in an elementary divisor decomposition of $Z$. For each projection $\lambda$ onto a cyclic factor, we have

$$
\lambda F=\lambda U.
$$

Indeed embed the cyclic factor in $\mathbb Q/\mathbb Z$. Every $\lambda f$ vanishes on the common kernel of $\lambda U$ by the defining condition on $F$. The annihilator of that common kernel is precisely $\lambda U$ by finite abelian duality. The same reasoning works for any homomorphism from $Z$ to a cyclic group.

Taking all $b$ projections together gives

$$
\log_p|F/U|\le a(b-1)\le r(s-1).
$$

The last expression is $r(d-1-r)$. For $d=2k$ it is at most $k(k-1)$, with possible maximizers $r=k-1,k$. For $d=2k+1$ it is at most $k^2$, with unique maximizer $r=k$.

## A strict loss in the unbalanced case

We show that if $s>r\ge1$, equality in the bound $r(s-1)$ is impossible. In fact for $s>r\ge2$ the loss is at least two.

First examine equality in $r(s-1)$ whenever $r\ge1$, $s\ge2$. Then $a=r$, $b=s$, so $Z$ is elementary abelian. Since $U$ separates points, $H$ is elementary abelian as well. Take coordinate maps $\lambda_i$ on $Z$ and put $D_i=\lambda_i U\subseteq H^*$. Each $D_i$ has dimension at most $r$. The space $F$ embeds by coordinates into $\prod_i D_i$. Equality forces all dimensions to be $r$ and $F$ to fill this product. For $i\ne j$ the sum of those two coordinates ranges over $D_i+D_j$, yet also equals $(\lambda_i+\lambda_j)U$, of dimension at most $r$. All the $D_i$ therefore agree. As $U$ separates points, this common space is $H^*$. Thus $\dim H=r$ and $F=\operatorname{Hom}(H,Z)$. This forces $U(h)=Z$ for every nonzero $h$, impossible when $s>r$.

Now assume $s>r\ge2$ and the loss is exactly one. Again $a=r$ and $b=s$, since decreasing either incurs a loss of at least two. Thus $\dim F=rs-1$. Either one $D_i$ has dimension $r-1$ and the others dimension $r$, with $F$ their full product, or all have dimension $r$ and $F$ is a hyperplane in their product.

In the first case taking sums of coordinates as before shows that the full-dimensional spaces all agree and contain the smaller space. In the second case projection of $F$ onto a pair of coordinates is surjective unless the defining linear equation is supported on that pair. It cannot be supported on one coordinate, as every coordinate projection is onto $D_i$. Thus at most one pair fails. The graph of surjective pairs is connected because $s\ge3$. Along every such pair the sum argument gives equality of the two spaces. In either case the span of all the $D_i$ has dimension $r$ and is $H^*$.

Choose a basis of $H$. The values of a map in $F$ on each of the $r$ basis elements lie in spaces of dimension at most $r$, because $\dim U=r$. Hence $\dim F\le r^2<rs-1$, a contradiction.

It follows that for odd $d=2k+1$ with $k\ge1$ the exponent is at most $k^2-1$, and for even $d=2k$ the upper bound remains $k(k-1)$. The case $d=1$ is immediate.

For clarity, if $d\ge4$ and the final bound is attained, then necessarily $r=\lceil d/2\rceil$ and $s=\lfloor d/2\rfloor$. In the odd case the other possibilities $r=k,k-1$ are excluded by the strict losses just proved. In the even case $r=k-1$ is excluded by the first loss. Equality in the coordinate argument then shows that $Z,H$ are elementary abelian of dimensions $s,r$, that $\dim U=r$, and that $U(h)=Z$ for every nonzero $h$. Conversely these conditions suffice, since every linear map is then allowed.

## Attainment

For $d\ge2$ take $r=\lceil d/2\rceil$, $s=\lfloor d/2\rfloor$, $E=\mathbb F_{p^r}$ and a surjective $\mathbb F_p$-linear map $\pi:E\to\mathbb F_p^s$. On $E\times E\times\mathbb F_p^s$ use the group law

$$
(x,y,z)(x',y',z')=(x+x',y+y',z+z'+\pi(xy')).
$$

This is the central quotient by $\ker\pi$ of the finite Heisenberg group. The graph construction in the unquotiented case is the twisted horizontal subgroup construction of [McReynolds, Section 2](https://arxiv.org/abs/math/0606540).

The center consists precisely of the last factor since multiplication by a nonzero field element is surjective. Take $H$ to be the first factor. Its conjugation maps are $x\mapsto-\pi(xy)$ as $y$ varies. They are distinct, and evaluation at any nonzero $x$ is onto the center. In particular $H$ is core-free. We obtain $p^{rs-r}$ conjugacy classes, exactly the desired number. For $d=1$ use the regular action of a cyclic group of order $p$. The direct product construction and the locally cyclic realization above finish the proof, including $n=1$ by the empty product. $\square$
