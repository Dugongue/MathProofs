# Degree sets for a fixed product of 2-spheres

Call a subset $S\subseteq\mathbb Z^d$ **closed under integer scaling** if $mh\in S$ whenever $h\in S$ and $m\in\mathbb Z$. There is no additive closure requirement.

## 1. Integral quadratic projections without a divisibility threshold

**Lemma.** Suppose $\mathbb Z$ has an existential polynomial definition in $\mathbb Q$. For each $d\ge1$, the projections onto the first $d$ coordinates of the integral zero sets of finite systems of homogeneous integral quadratic forms are exactly the computably enumerable sets $S\subseteq\mathbb Z^d$ containing zero and closed under integer scaling. For fixed $d$ the numbers of variables and forms can be bounded independently of $S$.

The hypothesis is the result of [M. Bhargava and A. Burungale, *A Diophantine definition of the integers in the rationals*](https://arxiv.org/abs/2611.16130). The following argument uses its stated conclusion only.

First obtain an integer polynomial $P(x,w)$ such that a rational solution in the witness tuple $w$ forces $x\in\mathbb Z$, and every integer $x$ has **integer** witnesses. Indeed let $G(x,w)$ be a defining polynomial with denominators cleared. Put

$$
\Gamma(T)=(T^2-13)(T^2-17)(T^2-221).
$$

This has no rational root but has a root modulo every positive integer. At each odd prime away from $13,17$ at least one of the three units is a square modulo the prime, and lifts by Hensel's lemma. At $13$ use $17\equiv4$, at $17$ use $13\equiv8^2$, and at $2$ use $17\equiv1\bmod 8$. Apply the Chinese remainder theorem. If $e$ is the total degree in the witness variables, take

$$
P(x,W,T)=\Gamma(T)^e G(x,W/\Gamma(T)).
$$

At integer $x$ choose $T$ so that $\Gamma(T)$ is divisible by a common denominator of a rational witness and take $W=\Gamma(T)w$. Conversely divide in $\mathbb Q$.

Now let $S$ satisfy the three conditions. By the Davis–Putnam–Robinson–Matiyasevich theorem, membership $u\in S$ is expressed by polynomial equations with integral existential variables. One may work over the integers by representing nonnegative variables by sums of four squares, and signed inputs by differences of nonnegative variables. Append $P$ for every input and original witness variable. The resulting system has the following properties.

* Every rational solution has input in $S$.
* Each $u\in S$ gives an entirely integral solution.

Write the system as an arithmetic circuit of additions, multiplications, constants and equality tests with a variable for every wire. Homogenize all the wires with a common new coordinate $k$, taking the scaled input wires themselves as the requested output $h$. A constant $c$ becomes $ck$, multiplication $ab=c'$ becomes $AB=kC'$, and addition becomes $A+B=C'$. Square the differences in all linear equalities to make homogeneous quadratics. Finally include

$$
k Z_i=h_i^2\qquad(1\le i\le d).
$$

At $k=0$ these last equations force $h=0$. At any other integral solution all wires divided by $k$ give a rational solution, so $h/k\in S$ and therefore $h\in S$. Conversely every $h\in S$ lifts with $k=1$ and $Z_i=h_i^2$. This proves the hard implication. Enumeration, the all-zero solution and homogeneity give the converse.

For the uniform bounds, apply Diophantine representation once to the universal c.e. relation $(e,u)$ expressing membership of $u$ in the set of index $e$. Substitute the particular index as an integer constant. The number of circuit gates can be fixed since arbitrary integer constants are allowed. This proves the lemma.

## 2. Simultaneous restrictions

For a list of $d$ oriented embedded 2-spheres in $M$, consider the vectors of degrees of the restrictions of a single map $M\to S^2$. These sets are c.e. for compact smooth $M$ by finite triangulation and enumeration of simplicial approximations, or equivalently by evaluating the pullback class on fixed integral cycles. The zero vector occurs, and postcomposition gives closure under integer scaling.

For sufficiency use the theorem *Realization with a projection* of [D. Ganz, *Arithmetic and universality in six-dimensional topology*, v1](https://hexagonmath.org/pdf/2612.01531v1). For any finite system of homogeneous integral quadratic forms it provides a simply connected closed stably parallelizable six-manifold with free homology and $H_3=0$, with a basis of degree-two cohomology in which the projection of spherical classes onto the original coordinates is precisely the integral solution set. Here a class is spherical when it is pulled back from the oriented generator of $H^2(S^2;\mathbb Z)$. Use the system of Section 1 and the first $d$ dual homology classes. By Hurewicz these are represented by 2-spheres, and by general position the finite collection can be represented by disjoint embeddings in dimension six. Their restriction spectrum is exactly $S$.

This removes the large-common-divisor hypothesis in the realization problem with variable manifold. It makes no assertion that all the resulting sets can be realized by varying frames in one manifold.

## 3. A fixed target with three factors

Let $Y=(S^2)^3$, oriented by the indicated factor order. We show that for any finite list of integral homogeneous quadratic forms $Q_j(x,v)$, with $x$ a single coordinate and $v$ a tuple, one can realize the set

$$
S=\{x\in\mathbb Z : \exists v\in\mathbb Z^b,\ Q_j(x,v)=0\ \text{for every }j\}
$$

as $D(M,Y)$ for a closed simply connected smooth spin six-manifold $M$ with torsion-free homology, $H_3=0$ and $p_1=0$. This geometric step is independent of the arithmetic hypothesis in Section 1.

Use a free lattice with coordinates $(x,v,y,z,t_1,\ldots,t_m,h)$, where $m$ is the number of equations. Prescribe the diagonal of its symmetric triple form $\mu$ by

$$
\mu(u,u,u)=6F(u),\qquad
F=xyz+\sum_{j=1}^m t_j Q_j(x,v)+h\sum_{j=1}^m t_j^2.
$$

The last term will force every multiplier coordinate $t_j$ to vanish individually on every spherical class. This is important here because **three different classes** contribute to a mapping degree.

We use [C. T. C. Wall's realization theorem for spin six-manifolds](https://doi.org/10.1007/BF01389738), in the form stated in the smooth classification section of Ganz's paper. For free cohomology in degree two, $H_3=0$ and linear Pontryagin functional $p$, the conditions are

$$
\mu(u,u,w)\equiv\mu(u,w,w)\pmod 2,\qquad
p(u)\equiv4\mu(u,u,u)\pmod {24}.
$$

The form here is integral since coefficients of monomials in $6F$ are divided by $6,3,1$ respectively for three, two or one distinct indices. Entries with a repeated index are even. Hence both sides of the parity congruence vanish, since the terms with two different repeated-slot indices occur twice. The second congruence holds for $p=0$. Wall's theorem thus gives $M$ as claimed, with $p_1=0$ by duality.

Use the spin torsion-free criterion from [Ganz, section *Which classes are spherical in dimension six?*](https://hexagonmath.org/pdf/2612.01531v1). It says that $u$ is spherical exactly when $u^2=0$ and $p(u)$ is divisible by $48$. The second condition here is automatic. By duality and differentiation, $u^2=0$ exactly when $\nabla F(u)=0$, since $3\mu(u,u,w)=6\,dF_u(w)$.

The $h$ derivative gives $\sum t_j^2=0$, so $t=0$ over the integers. The $t$ derivatives now give precisely $Q_j(x,v)=0$. The other derivatives give $xy=xz=yz=0$ and no further constraints. Therefore the exact spherical classes are

$$
t=0,\qquad Q(x,v)=0,\qquad xy=xz=yz=0 .
$$

A map to $Y$ is a triple of independent maps to $S^2$, and its degree is the value of $\mu$ on their three pullback classes. All entries involving a multiplier coordinate vanish on such triples. The polarization of $6xyz$ is the sum of the six products assigning the three coordinates to distinct arguments. Each argument has at most one nonzero coordinate among $x,y,z$. Hence a nonzero value is a single product $x_1y_2z_3$ after permuting the classes, with $x_1\in S$. It belongs to $S$ by integer scaling. Conversely, for $x\in S$ take a solution $(x,v)$ extended by zeros and the two unit vectors in the $y,z$ directions. These are spherical and the triple evaluation is exactly $x$. Thus $D(M,Y)=S$.

## 4. Consequences and sharpness

For any fixed $r\ge3$, put $Y_r=(S^2)^r$. Necessarily $D(M,Y_r)$ contains zero and is closed under integer scaling by postcomposition on one factor. It is c.e. by enumerating simplicial approximations between finite triangulations and computing induced maps on top homology. Sections 1 and 3 give sufficiency for $r=3$ with uniformly bounded second Betti number.

For $r>3$ use $M\times(S^2)^{r-3}$. By Künneth, every square-zero degree-two class has nonzero component in at most one factor, treating $M$ as a single factor. Indeed two nonzero components would have nonzero doubled tensor product in a direct summand of degree four, since cohomology is free. A nonzero top evaluation must then use one class on each extra sphere and three on $M$. Restriction to $M$ shows that the latter three are spherical there. The degree is an integer multiple of an element of $S$, and taking products with identities recovers every element of $S$. This proves the assertion for all $r\ge3$.

In particular let $p_j$ be the $j$th prime and $K$ a c.e.-complete set. Taking

$$
S=\{0\}\cup\bigcup_{j\in K}p_j\mathbb Z
$$

gives one fixed pair with c.e.-complete degree set since $p_j\in S$ exactly for $j\in K$. In the same way every c.e. Turing degree occurs, by replacing $K$ by any c.e. set and using integer factorization for the reverse Turing reduction.

For comparison, any closed connected oriented smooth four-manifold admitting a nonzero-degree map to $S^2\times S^2$ admits one of degree two. Its unimodular intersection lattice modulo torsion has a nonzero isotropic vector from one of the two factors. Divide by its content to get a primitive isotropic vector $u$, and take $v$ pairing to one with $u$. Then $w=2v-(v\cdot v)u$ is isotropic and $u\cdot w=2$. Lift both vectors to integral cohomology. Their squares vanish because top cohomology is torsion-free. Each square-zero class $c$ on a four-complex is spherical. Indeed take a complex line bundle $L$ with first Chern class $c$. The rank-two bundle $L\oplus L^{-1}$ has trivial determinant and zero second Chern class, hence is trivial by the four-dimensional classification of $SU(2)$ bundles. Its first summand then defines a map to $\mathbb{CP}^1$ with the required class up to sign, corrected by a reflection. The product of the two maps has degree two. Thus even $3\mathbb Z$ is impossible for two factors. For one factor all degrees occur by collapsing a disk complement and composing with sphere self-maps.
