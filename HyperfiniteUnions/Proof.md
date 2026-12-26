# Boundary distances and the union problem for hyperfinite equivalence relations

Let $X$ be a standard Borel space. An equivalence relation is hyperfinite if it is an increasing union of Borel equivalence relations with finite classes. The union problem asks whether every increasing union of hyperfinite Borel equivalence relations is hyperfinite. We give a positive criterion using only the distances from a point to the boundaries of finite classes. We also reduce the general problem to one explicit array on a fixed invariant $G_\delta$ set. The unrestricted problem remains open here.

Arbitrarily many boundaries may be present and may be arbitrarily far away. We count how many widely spaced residue intervals their distances meet at a point, without regard to the number, sizes or shapes of the finite classes. The bounds can depend on the point.

## 1. A test using ordinary graph distances

Suppose
$$
E=\bigcup_{m\ge1} E_m,\qquad E_m=\bigcup_{j\ge1} F_{m,j},
$$
where both indicated unions are increasing, and the $F_{m,j}$ are finite Borel equivalence relations. No monotonicity is required down the columns of the array.

Choose increasing locally finite Borel graphs $G_m$ with edges in $E_m$ whose union generates $E$. Such graphs always exist. Use, for example, the union of the off-diagonal pairs in $F_{i,j}$ with $i,j\le m$. For positive integer caps $c_m$ tending to infinity put
$$
u_{m,j}(x)=\min\{c_m,\operatorname{dist}_{G_m}(x,X\setminus [x]_{F_{m,j}})\}.
\tag{1}
$$
Distance to the empty set or to an unreachable set is infinite. Write $S_x$ for the set of all these positive integer values, ignoring multiplicities.

**Theorem 1.** Each of the following hypotheses suffices for hyperfiniteness of $E$.

* For some fixed $0\le b\le(\sqrt2-1)/2$, at every point $x$ there is an integer $C\ge2$ such that for all sufficiently large integers $s$ the following test passes. Put $L=\lceil Cs^b\rceil$. Reduce $S_x$ modulo $2sL$ into $[0,2sL)$. At least one of the $L$ intervals $[2si,2s(i+1))$, $0\le i<L$, is missed.
* At every point, $|S_x\bmod M|=O_x(M^{3-2\sqrt2})$ for all positive integers $M$.
* In the binary expansions of the integers in $S_x$, some fixed finite word depending on $x$ is absent from all expansions, even with arbitrarily many leading zeros.

The last hypothesis allows residue counts with growth exponents arbitrarily close to one. For example, forbidding a run of $l$ ones allows every binary word with every $l$th bit fixed to zero. No bound on the growth of graph balls is used.

For background see [Conley, Jackson, Marks, Seward and Tucker-Drob, Theorem 7.3](https://arxiv.org/abs/2009.06721) and [Grebík, Marks, Rozhoň and Shinko, Theorem C](https://arxiv.org/abs/2608.22565). We use the latter theorem to convert a quantitative coloring bound into hyperfiniteness.

## 2. A metric from marked finite classes

Keep the array $F_{m,j}$ and replace (1) by any Borel positive integer marks $u_{m,j}$ satisfying

* $S_x$ is unbounded at every point,
* for every $xEy$ there is a finite bound, uniform over the indices $m,j$, on
$$
D_{m,j}(x,y)=
\begin{cases}
|u_{m,j}(x)-u_{m,j}(y)|& xF_{m,j}y,\\
\max(u_{m,j}(x),u_{m,j}(y))&\text{otherwise}.
\end{cases}
\tag{2}
$$

These two requirements are automatic for (1). All distances to the indicated complements are Borel by testing finite paths using Lusin–Novikov. At fixed $m$ every finite $G_m$-ball about $x$ eventually lies in $[x]_{F_{m,j}}$, by finiteness and increasing exhaustion. Thus the cap is attained. For $xEy$ a single finite path joins them in every sufficiently late graph. If they are in the same finite class, distance to its complement changes by at most the length of the path. If in different classes, that length bounds both depths. Earlier rows are controlled by their finitely many caps.

Each (2) is a pseudometric. Put the height on the coordinate named by the class and zero on all other coordinates. Then (2) is the supremum distance between these vectors. Consequently
$$
\rho(x,y)=\max\left(\mathbf1_{x\ne y},\ \sup_{m,j}D_{m,j}(x,y)\right)
$$
is a Borel extended metric. Its finite-distance relation is exactly $E$, since pairs outside $E$ are separated in every index. Each ball of finite radius $r$ is finite. Choose just one index with $u_{m,j}(x)>r$. The whole ball must lie in the corresponding finite class. Taking the supremum of changes of the marks alone would lose this conclusion.

## 3. Coloring by a missing interval

At integer scale $s\ge1$ suppose for every $x$ at least one of $L$ consecutive intervals of length $2s$ is absent from $S_x$ modulo $M=2sL$. Color the point by the least such index. This is Borel. Consider any finite chain of one color with successive $\rho$-distances at most $s$. Fix an index $(m,j)$.

If the color is $i$, all its heights avoid every translate of $[2si,2s(i+1))$ by $M\mathbb Z$. Consecutive heights differ by at most $s$, even when the class changes. Hence all heights stay in one intervening gap of length at most $M$. If the class never changes, the endpoint value of (2) is at most $M$. If it changes, some height is at most $s$, so both endpoint heights are at most $M+s$. This proves that every monochromatic $s$-component has $\rho$-diameter at most $M+s$. The same proof works for equal interval widths between $2s$ and $4s$, with $M$ adjusted accordingly.

Use the dimension convention of Grebík, Marks, Rozhoň and Shinko, Definition 2.1 and the following Borel definition. A Borel coloring by $L$ colors with these component bounds witnesses Borel dimension at most $L-1$ at separation $s$ and diameter $M+s$. Apply their Theorem C to the constant sequence of locally finite metrics $\rho$. Its power bound gives hyperfiniteness if this dimension at $(s,C's^a)$ is $O(s^b)$ with $a\ge1$ and $ab\le1/4$. Integer estimates suffice by rounding up the scale and increasing the constant.

For the first hypothesis of Theorem 1 take $a=1+b$. Indeed $b(1+b)\le1/4$. Work separately on the countably many Borel domains given by $C$ and the starting scale. On each restriction the same chain bound holds. These conclusions combine because the saturation of a Borel set with hyperfinite restriction under a countable Borel relation has hyperfinite restriction. To see this choose a Borel map into that set within classes on its saturation, and number the countable fibres injectively by natural numbers using Lusin–Novikov. Pull back the increasing finite relations, at step $n$ leaving points numbered above $n$ as singletons. Finally split the countable cover by saturations into disjoint invariant Borel pieces.

For the second hypothesis put $\alpha=3-2\sqrt2$ and $b=\alpha/(1-\alpha)=(\sqrt2-1)/2$. If the residue bound is $K M^\alpha$, choosing $C$ large enough gives $K(2sL)^\alpha<L$ since $L\ge Cs^b$. This forces a missing interval.

For the third use the least power of two $w\ge2s$ as width and $L=2^l$ where $l$ is the length of the missing word. That word viewed as an interval index cannot occur modulo $wL$ since the index reads precisely the corresponding block of $l$ bits. Apply the same estimate with $b=0$, separating the countably many possible words. This proves Theorem 1 and its extension to marks satisfying Section 2. $\square$

**Corollary.** For any prescribed array of finite approximations as in Section 1, the union is hyperfinite exactly when there exist Borel marks satisfying Section 2 and the missing-word condition. One can even demand absence of the word $11$.

Indeed if $E=\bigcup_m H_m$ is an increasing finite exhaustion, put
$$
u_{m,j}(x)=
\begin{cases}
2^m & [x]_{H_m\cap E_m}\subseteq [x]_{F_{m,j}},\\
1 &\text{otherwise}.
\end{cases}
$$
These marks are Borel by countable-section projection. Every row eventually attains its larger value. For $xEy$, at all sufficiently large $m$ the two $H_m\cap E_m$-classes coincide. At each $j$, if either point receives the larger mark then both do and they are together in $F_{m,j}$. Otherwise (2) is at most one. The earlier rows are bounded, proving the converse. $\square$

This equivalence allows changes of the marks. In the direct sufficient test (1) the marks are specified outright and need no auxiliary exhaustion. A simple extension permits changing sizes drastically between coordinates. Apply any uniformly Lipschitz family of nondecreasing functions on the nonnegative integers, one per coordinate, fixing zero and taking positive integer values on positive integers, provided the new spectra remain unbounded at each point. The hypotheses of Section 2 persist by (2).

## 4. A single array for the general problem

**Theorem 2.** In the corollary it suffices to solve the marking problem for the single array below. The domain is an invariant $G_\delta$ subset of a compact zero-dimensional system. The ambient row approximations have class sizes at most $j$ at column $j$. All generators are involutions. Every increasing union of hyperfinite Borel relations embeds with its full row structure into this system.

Take the free product $\Gamma$ of groups of order two with generators $s_{m,i,k,a,b}$ for all positive integer indices. Let $\Gamma_{m,j}$ use row $m$ and $i,k,a,b\le j$, and let $\Gamma_m$ be its union over $j$.

Take the compact space of pairs $(L,\ell)$ where $L$ is a subgroup of $\Gamma$ and $\ell$ labels the cosets $hL$ by elements of $2^{\mathbb N}$. More precisely record the membership bits of $L$ and the labels at all words, imposing equality of labels at equal cosets. These conditions are closed in a countable product of Cantor cubes. The action of $g$ changes $L$ to $gLg^{-1}$ and replaces the label at $h$ by the old label at $hg$. The subgroup $L$ fixes its pair.

Restrict first to the closed invariant subspace $K$ where
$$
|\{\gamma hL : \gamma\in\Gamma_{m,j}\}|\le j
\quad\text{for every }h,m,j.
$$
Failure is witnessed by $j+1$ words and finitely many membership bits. On $K$ take the invariant $G_\delta$ set $Y$ specified by
$$
\forall h\in\Gamma,\quad\forall m\ge1,\quad\forall\gamma\in\Gamma_m\ \exists \eta\in\Gamma_{m+1}
\quad \gamma hL=\eta hL,
$$
where $h$ ranges over the whole group and only $\gamma$ is restricted to row $m$. Each fixed equality of cosets is clopen. On $Y$ take the orbit relations of $\Gamma_{m,j}$ for the array. Each has the size bound above, and the row relations increase by the condition defining $Y$ since $hLh^{-1}$ fixes the pair rooted at $h$. The union is the full orbit relation since the row subgroups together generate $\Gamma$.

To see universality, return to an arbitrary input array $F_{m,i}$ on $X$. Fix a Borel injection $e:X\to 2^{\mathbb N}$. Number each finite class of $F_{m,i}$ starting at one in lexicographic order of this code. The numbering is Borel by counting predecessors in finite sections. Let $s_{m,i,k,a,b}$ transpose positions $a,b$ in every such class of size $k$, acting identically elsewhere or when the indices are invalid. These involutions define a Borel action of the free product with row orbits exactly the $E_m$-classes.

The size bound for the first $j$ indices requires care since many transpositions are allowed. All supports in row $m$ used there are unions of finite classes of sizes at most $j$ from levels $i\le j$. Two intersecting such classes are nested by the increasing row exhaustion. Thus the maximal classes used are disjoint, and no word in the indicated generators can leave its maximal class. Outside their union the orbit is a singleton.

Map $x$ to its stabilizer and the labels $\ell_x(h)=e(hx)$. This is an equivariant Borel injection with image in $K$ by the size bound, and in $Y$ by increasing row orbits. The image is invariant and Borel by Lusin–Souslin. Row relations pull back exactly. A positive answer to the marking problem on $Y$ gives a finite exhaustion there by Section 3, hence one on every $X$ by restriction. The converse follows by applying the corollary on $Y$ itself. $\square$

The model can also be fixed inside one periodic matrix. Apply *One periodic matrix for every countable diagram, with strictly composable column maps* to the action of $\Gamma$ on $K$. This makes $K$ one fibre of a Gram entry of the fixed square lattice matrix for unit vectors in dimension three, with at most two nonzeros per row and seven per unit column. Each generator is a fixed involution of the column indices by strict composition. The same $G_\delta$ restriction and the finite row orbits are transported by the homeomorphism. This version of the test uses one specified action and one specified observation, independently of the input relation.

What remains for an affirmative solution is to obtain marks having the required gaps on this model. The automatic distance marks provide the bounded changes in (2), but the argument does not force gaps for them in general.
