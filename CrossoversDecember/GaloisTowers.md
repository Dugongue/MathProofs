# Local equivalence along towers of Galois extensions

Consider number fields of degree $n$ over $\mathbb Q$ which can be reached in at most $\ell$ successive Galois extensions. The steps are Galois over their respective predecessors. The full extension need not be Galois. Let $T_\ell(n)$ be the greatest size of a family of pairwise nonisomorphic such fields whose algebras over $\mathbb Q_v$ agree up to isomorphism for every place $v$.

**Theorem 1.** For every prime $p$ and $k\ge1$,

$$
T_2(p^{2k})=p^{k(k-1)},\qquad p^{k^2-1}\le T_2(p^{2k+1})<p^{k^2}.
$$

There is no hypothesis on the nilpotency class of the normal closure. For arbitrary $n\ge2$,

$$
T_2(n)\le 4\cdot 2^{(\log_2 n-1)^2/4}.
$$

**Theorem 2.** At degree $p^d$ the bound $p^{d(d-1)/2}$ holds for arbitrary tower length.

Every assertion also holds for agreement away from finitely many places. The degree $p^d$ bound for arbitrary length applies in particular to fields with a $p$-group as Galois group of their normal closure.

## From fields to actions

In a common Galois closure, the subgroups fixing the fields have the same permutation character on their cosets. This follows from Chebotarev, since local agreement gives equal fixed point counts for unramified Frobenius elements. The action kernels coincide, being the locus where the common character equals $n$. Hence we may work in a single group $G$ acting faithfully on each coset set. Field isomorphism corresponds to subgroup conjugacy.

A tower gives a chain

$$
G=K_0\triangleright K_1\triangleright\cdots\triangleright K_j=H
$$

in which each subgroup is normal in the preceding one. Conversely a chain gives a tower. For prime power degrees, such a chain implies that $G$ is a $p$-group. Indeed a normal subgroup $K_1$ of $p$-power index has $p$-group quotient by the core of $H$ inside $K_1$ by induction. Intersecting the $G$-conjugates of that core embeds $K_1$ modulo the resulting intersection into a product of $p$-groups. This intersection is the core of $H$ in $G$, which is trivial. Conversely in a finite $p$-group every subgroup admits such a chain by the normalizer condition, and we can refine it to steps of index $p$.

## Counting a normal step

Fix a complex representation $V$ of $G$ of dimension $n$ realizing the common character. Fix a subgroup $K$ of index $t$ in $G$. We bound the choices of $L\triangleleft K$ of index $m$ for which $\mathbb C[K/L]$ embeds in $V|_K$. This is necessary for a step of a tower since $H\le L$ and the coset module of $K/L$ embeds in that of $K/H$ by summing over fibers.

Draw an irreducible representation of $K$ with probability equal to its dimension times its multiplicity in $V|_K$, divided by $n$. For each eligible $L$ this distribution dominates $m/n$ times Plancherel measure on $K/L$ inflated to $K$, since in the regular module multiplicity equals dimension.

For a group of order $m$, $b=\lfloor\log_2 m\rfloor$ independent Plancherel draws have common kernel trivial with probability greater than $1/4$. Indeed if the current common kernel has size $u>1$, the probability of no decrease is $1/u$ by the sum of squares of dimensions on the quotient. A strict decrease at least halves $u$. With $a=\lfloor\log_2 u\rfloor$, induction on $a$ gives probability at least $\prod_{i=1}^a(1-2^{-i})$ of reaching the identity in $a$ draws. The first two factors give $3/8$ and the remaining product is at least $1-\sum_{i\ge3}2^{-i}=3/4$.

## Two steps in arbitrary degree

For a tower of length at most two the normal closure $A$ of $H$ **inside the group** is a subgroup in which $H$ is normal. Indeed $A$ is contained in any normal subgroup of $G$ containing $H$, including the intermediate subgroup of the tower. Moreover $A$ is common to all candidates. The support where the coset character is positive is precisely the union of the conjugates of $H$ and generates $A$.

Put $t=[G:A]$ and $m=[A:H]$, so $n=tm$. If $m=1$ then $H=A$ is unique. Otherwise apply the sampling argument at $K=A$. We can save one factor of $t$ by allowing conjugacy. In fact $V|_A$ is a sum of the $t$ regular quotient modules for $A/H^g$, indexed by the cosets of $A$ in $G$. Draw each sample independently by first choosing a uniform coset, then drawing from that quotient's Plancherel distribution. This realizes exactly the prescribed common distribution for any candidate $H$.

With probability $t^{1-b}$ all $b$ choices of coset agree. Conditional on this event the common kernel recovers a conjugate of $H$ with probability greater than $1/4$. Distinct conjugacy classes have disjoint recovery events in the space of sampled irreducibles, so there are at most $4t^{b-1}$ classes. Using

$$
(\log_2 m-1)\log_2 t\le(\log_2 n-1)^2/4
$$

gives the arbitrary degree bound.

## A flag argument for two steps in prime power degree

Now let $G$ be a $p$-group, $t=p^r$, $m=p^s$, $r+s=d$. Assume $s\ge1$. Choose a chain

$$
1=A_0<A_1<\cdots<A_a=A
$$

of $G$-normal subgroups with successive indices $p$. Such a chain exists by successively choosing a central subgroup of order $p$ inside a nontrivial normal subgroup in the quotient. Conjugation acts trivially on each successive factor.

In $A/H$ the images of this chain increase at $s$ distinct indices $i$. At each such index choose an irreducible complex representation of $A/H$ trivial on the image of $A_{i-1}$ and nontrivial on that of $A_i$, using the regular representation of the corresponding quotient. Regard these as irreducibles $\rho_1,\ldots,\rho_s$ of $A$.

For any candidate $H'$, some conjugate of each $\rho_j$ kills $H'$, by comparing the two descriptions of $V|_A$ as sums of regular quotient modules. The intersection of their kernels is exactly $H'$. Indeed at each of the $s$ chosen steps that intersection cannot gain a factor of $p$ along the flag, because the corresponding conjugated representation still detects that step. Its index in $A$ is therefore at least $p^s$. Since it contains $H'$, equality holds.

We can specify these conjugates by $s$ elements of $P=G/A$, acting on isomorphism classes of irreducibles. Up to simultaneous conjugation one specified position can be fixed to the identity. Thus the number of classes is at most

$$
p^{r(s-1)}.
$$

## Why equality requires $s\le r$ when $r>0$

Suppose $s>r\ge1$ and equality holds. For every allowed choice of $\rho_j$ as above, and any fixed position normalized to the identity, the tuples of elements of $P$ must map bijectively onto the classes by kernel intersection. In particular **every** tuple, even before normalization, gives a valid subgroup. For each candidate $H'$ and each $j$ there is exactly one $g\in P$ for which $g\rho_j$ kills $H'$. Otherwise keep the other entries fixed, normalize at a different position, and obtain different tuples for the same class. It follows too that the stabilizer of $H'$ in $P$ is trivial.

First $A/H$ is elementary abelian. To see this, the chosen representations of $A/H$ have trivial common kernel. In a finite $p$-group this can be tested on the central subgroup of elements killed by $p$, since any nontrivial normal subgroup meets that subgroup nontrivially. Each irreducible restricts there by a scalar character, by Schur's lemma. If that elementary abelian subgroup had rank less than $s$, some representation could be omitted while retaining trivial common kernel, by choosing a basis of the character space. Varying just that omitted entry by conjugation would then yield the same kernel intersection $H$, since every tuple gives a subgroup of the same order. This contradicts the uniqueness just proved. Hence the central elementary abelian subgroup has order $p^s$. Since $H$ is core-free, $A$ embeds in a product of conjugates of $A/H$, so $A$ itself is elementary abelian.

Write $D=H^\perp$ in the linear dual of $A$ over $\mathbb F_p$, identified with the character group by choosing a primitive $p$th root of unity. Use the increasing dual flag of annihilators of the $A_i$ in reverse order. Choose an adapted basis $x_1,\ldots,x_s$ of $D$, one vector at each increasing step of $D$ along this flag. Each $x_j$ has a pivot, its first nonzero step in the flag. Conjugation preserves the pivot and the vector modulo the preceding step. Every nonzero vector of $D$ can be used in such a basis. These bases give allowable choices of the representations above.

Consequently every nonzero vector of $D$ has a free $P$-orbit meeting each candidate annihilator $D'=(H')^\perp$ once. Distinct nonzero vectors of $D$ have disjoint orbits. Any independent choices of $y_i\in P x_i$ form a basis of a candidate $D'$, by the tuple argument.

For $1\le j\le s$ let $S_j$ be the union of the orbits of

$$
x_j+\operatorname{span}(x_1,\ldots,x_{j-1}),
$$

so $|S_j|=p^{r+j-1}$. For each $i<j$, $S_j$ is invariant under translation by every member of $P x_i$. Indeed, take any $y\in S_j$ and $z\in P x_i$. Replace $x_j$ in the adapted basis by the vector in its indicated affine space whose orbit contains $y$. Independent conjugations place $y,z$ together in some $D'$. Every nonzero vector of $D'$ belongs to an orbit from $D$, since the distinct orbits already account for $p^s-1$ points there. The pivot and leading coefficient of $y+z$ force it to belong to $S_j$.

In particular the span $L$ of $P x_1$ has dimension at least $r+1$ because the orbit has size $p^r$ in an affine hyperplane of $L$ with prescribed nonzero leading coefficient. Since $S_2$ is invariant under $L$ and has size $p^{r+1}$, equality holds. Let $W$ be the kernel on $L$ of this leading coefficient. It has dimension $r$, is $P$-invariant, and $S_1=x_1+W$. For $j\ge2$ the translation invariance gives

$$
S_j=x_j+W+\operatorname{span}(x_1,\ldots,x_{j-1})
$$

because the right side is contained in $S_j$ and already has the required cardinality. Here $W$ is disjoint from $D$ except at zero by the pivots.

All $D'$ are thus complements of $W$ in $W+D$, by their adapted bases. There are $p^{rs}$ actual $D'$ since each class has $p^r$ members. This is the number of all complements by the graph description, so **every complement occurs**. Each orbit $P x$ for $0\ne x\in D$ projects to a single point modulo $W$. Otherwise two orbit points have different projections, necessarily linearly independent as their leading coefficients agree and are nonzero. They could then be extended to a complement containing both, a contradiction. Thus for any nonidentity $g\in P$ the linear map $g-1$ sends $D$ into $W$ injectively by freeness. This contradicts $s>r$.

The stated prime power upper bounds follow. For $d=2k$ the maximum of $r(d-1-r)$ is $k(k-1)$. For $d=2k+1$, $k\ge1$, the unique numerical maximizer is $r=k,s=k+1$ with value $k^2$. The strict argument excludes equality there.

## Attainment and lower bounds

Take $d\ge2$, $r=\lceil d/2\rceil$, $s=\lfloor d/2\rfloor$, $E=\mathbb F_{p^r}$, and a surjective linear map $\pi:E\to\mathbb F_p^s$. Form the group

$$
(x,y,z)(x',y',z')=(x+x',y+y',z+z'+\pi(xy'))
$$

on $E\times E\times\mathbb F_p^s$. This is a central quotient of a finite Heisenberg group. The unquotiented graph construction is the twisted horizontal subgroup construction of [McReynolds, Section 2](https://arxiv.org/abs/math/0606540).

Take all subgroups $(x,0,f(x))$ with $f:E\to\mathbb F_p^s$ linear. They are normal inside the abelian normal subgroup $y=0$. For each nonzero $x$ all $(x,0,z)$ are conjugate as $z$ varies, since multiplication by $x$ is invertible. Thus the graphs meet every conjugacy class in equal numbers, which gives equal permutation characters by counting cosets fixed by each group element. Conjugation changes $f$ by a map $x\mapsto-\pi(xy)$ for some $y\in E$, giving exactly $p^r$ distinct translates. There are $p^{r(s-1)}$ conjugacy classes of graphs.

By Shafarevich's theorem as stated in [Kim and König, Theorem 5.1](https://arxiv.org/abs/1911.08742), this solvable group has a Galois realization over $\mathbb Q$ with every decomposition group cyclic. Equal characters on a cyclic group give isomorphic sets by divisor inversion on the counts for powers of a generator. Hence the fixed fields are locally isomorphic everywhere. Degree $p$ itself only gives the single class in a family since each such tower reduces to a Galois extension.

## Arbitrary length in prime power degree

Induct on $d$, starting with the trivial action. Choose a central subgroup $Z$ of $G$ of order $p$. It intersects every stabilizer $H$ trivially by faithfulness. In $V$ the $Z$-invariants are the coset module for $HZ$ since $Z$-orbits are exactly the fibers of $G/H\to G/HZ$. This common module has dimension $p^{d-1}$. Its kernel is common to all the subgroups $HZ$, and passing to the quotient gives faithful actions of a smaller $p$-group. By induction the number of conjugacy classes of possibilities for $HZ$ is at most $p^{(d-1)(d-2)/2}$.

Fix one such subgroup $K=HZ$, moving representatives by conjugation. It is a direct product $H\times Z$. Fix a nontrivial complex linear character $\lambda$ of $Z$. Each possible $H$ determines a distinct linear character of $K$ by extending $\lambda$ trivially over $H$, since its kernel in $K$ recovers $H$. It occurs in $V|_K$ by the coset orbit $K/H$. All such characters occur inside the same $\lambda$-eigenspace for $Z$, of dimension $p^{d-1}$ by freeness on cosets. This gives a factor at most $p^{d-1}$, completing induction. $\square$

