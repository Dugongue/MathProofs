# Which input fields detect an obstruction?

At a binary site restrict the allowed laws to probabilities in $F\cap[0,1]$ for a subfield $F\subseteq\mathbb R$. Each deterministic rule selects a supported bit, with no regularity assumption. Use the same pair of inclusive tests on each designated triple as in [Operation.md](Operation.md). In other words, $001$ is forbidden at $(1-ab)z\le1/2$, and $110$ is forbidden at $(1-ab)z\ge1/2$.

Index coordinates by the odd primes and put

$$
k_p=\sqrt{\frac{p-1}{2p}},\qquad
F_S=\mathbb Q(k_p:p\in S).
$$

The space of subsets $S$ has the product topology on their indicator sequences. A family of subsets is downward closed if it contains every subset of each of its members.

**Theorem.** For any countable system of the indicated triples, the sets $S$ where rules on $F_S$ exist form a closed downward family. Every closed downward family occurs. For finite systems the exact class consists of the downward families depending on just finitely many coordinates.

The realizing systems can have planar incidence graph, at most three triples per site and at most one common site between distinct triples. Their real center equations have a unique solution. Under *strict* input comparisons they admit rules even on all real laws. The choice of field is detected entirely at equality.

## The upper restriction and an exact field test

Suppose first that $D\subseteq[0,1]$ is any dense set containing the endpoints. Closures of the two color classes of a rule on $D$ cover $[0,1]$, so they intersect. Independently choosing a point from each site's intersection gives a solution of

$$
(1-ab)z=1/2
$$

for every designated triple, by approximating the two forbidden patterns as in [Operation.md](Operation.md).

If the real equations have no solution then no such rules exist. Otherwise fix **any** solution. It suffices to assign supported labels to its centers that belong to $D$. On a triple with positive factors $a,b$ impose

$$
R(u,v,w):\quad w\in\{u,v\}
$$

on the three tie labels when all three centers belong to $D$. If a factor is zero, require label zero at the last center $z=1/2$ whenever that center is in $D$. These conditions are necessary by evaluating the original rules at these points, using zero for both input probabilities in the zero-factor case.

Conversely take the thresholds given by that solution and these labels wherever available. On $001$ the cost can only increase from its center value, and on $110$ it can only decrease. When both factors are positive the change is strict unless all three probabilities are exactly at the centers. With a zero factor, $001$ forces the corresponding probability zero and the last probability strictly above $1/2$, while $110$ makes both factors positive and the last probability at most $1/2$. This proves the criterion and also proves feasibility with strict comparisons whenever the equations have a solution.

For finite systems the criterion depends on membership of finitely many real numbers in the field. To specialize this to the fields $F_S$, note that the square classes of $k_p^2$ are independent over the rationals. In any nonempty finite product, the largest prime indexed occurs with valuation $-1$, since all earlier numerators and denominators have smaller prime factors.

For completeness, products of distinct $k_p$, including the empty product, form a rational basis on each finite list. Inductively the preceding extension has independent sign changes of its generators. If a new square root already belonged to it, every sign change would act on that root by a sign, since its square is rational. In the basis of products the simultaneous sign eigenspaces are one-dimensional, since different products have different characters. Thus the root would be a rational multiple of a preceding product, contrary to independence of square classes. The new quadratic extension doubles the basis and admits both signs of the new root independently of the earlier signs. This proves the assertion by induction. Every element of the full union has a unique finite expansion in these products. Membership in $F_S$ is exactly inclusion in $S$ of the indices appearing in that expansion. Elements outside the union never occur. This proves finite dependence and in particular $k_p\in F_S$ exactly for $p\in S$.

For countable systems the feasible family is the intersection of the feasible families of finite subsystems. Indeed on a fixed $F_S$ the space of all supported bit choices is a product of finite discrete sets. Each forbidden pattern at prescribed inputs cuts out a closed condition, so compactness gives the assertion. Each finite condition on $S$ is closed by finite dependence. Downward closure follows by restricting the law domain.

## A test for membership of one square root

Use the constants and signal cycles of [Ties.md](Ties.md). In particular at a half we can pin either label, and each pin has one available external use. For each bit $j$ all the rational centers $n/(n+1)$, $n\ge1$, can be privately forced with label $j$. Start with $1/2$ and use the present value and a fresh half as the two factors for the next last site. Indeed

$$
\frac{1}{2(1-\tfrac12\cdot n/(n+1))}=\frac{n+1}{n+2}.
$$

Both factors have label $j$, so $R$ forces that label at the next site.

For a prime $p$ and label $j$ make a cycle of sites $a_i,z_i$, indices cyclic modulo three. Use the designated triples

$$
(a_i,H_1,z_i),\qquad(a_{i+1},H_0,z_i)
$$

with private half pins $H_b$ of label $b$. The equations force all $a_i$ equal and all $z_i$ equal. Add a triple with factors $a_1,a_2$ and last site the pinned rational $p/(p+1)$ of label $j$. This forces

$$
a_i=k_p,\qquad z_i=\frac{1}{2-k_p}.
$$

Both numbers are in $F$ together or neither is. If present, the cycle of implications on labels reads

$$
\operatorname{label}(a_i)\le\operatorname{label}(z_i)
\le\operatorname{label}(a_{i+1}),
$$

so all labels coincide, and the square equation forces their common value $j$. If absent there are no tie conditions on these triples.

Now use two such cycles, one for each label. For a free Boolean signal $h$ carried at a half, attach one triple

$$
(a_3^{(0)},h,z_2^{(1)}),
$$

where superscripts denote the two cycles. Its equation is automatic. It forces the label at $h$ to be one when $k_p\in F$, and leaves it free otherwise. This is the required field test.

## Realizing a family

Let $\mathcal D$ be closed and downward. It is specified by forbidding inclusion of certain finite sets $M$. Indeed for $S\notin\mathcal D$ a basic neighborhood avoids $\mathcal D$. Take $M$ to be its coordinates specified as present. If some member of $\mathcal D$ contained $M$, then $M$ itself would belong to $\mathcal D$ and to the neighborhood, a contradiction. For a family depending on finitely many coordinates only finitely many $M$ are needed.

For each forbidden nonempty $M$ take one independent signal $h_p$ per $p\in M$ with its field test and require

$$
\bigvee_{p\in M}\neg h_p .
$$

The Boolean operations here concern the tie labels of rational centers. Use the planar gates of [Ties.md](Ties.md) in a tree. This condition can be met exactly when some $k_p$ in the list is absent from the field. If the empty set is forbidden use a constant rejecting circuit. Take the disjoint union of all the resulting finite systems. On $F_S$ feasibility is precisely $S\in\mathcal D$.

For the incidence bounds, place the square triple of each cycle in its interior with the private chain of constants. The private half pins can be attached in small sectors along the cycle. The connecting triple uses a spare exterior port from each of the two cycles and one separate occurrence port of the Boolean signal. The cycle triangles in the incidence description use consecutive half-step connections, so no cycle triple contains both $a_1$ and $a_2$. No pair of triples shares more than one site and no site has more than three uses. The diagram is planar by these attachments and the planar tree of gates. Disjoint finite components can be placed in disjoint disks escaping to infinity. All centers are fixed by the local equations independently of the tie labels, so the uniqueness and strict-comparison assertions follow.

For example, by taking just one forbidden singleton, an instance can succeed on *every* rational law and fail as soon as the relevant square root is present. This is different from the positive-gap phenomenon of [Precision.md](Precision.md), where a finite rational obstruction always exists.
