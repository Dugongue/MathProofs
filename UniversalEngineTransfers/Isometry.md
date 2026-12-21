# Isometric realization of compact metric spaces by a fixed three-bit predicate

Use countably many binary sites and triples as in [Operation.md](Operation.md), with either convention at $1/2$. Compare two families of rules by

$$
d_\infty(f,g)=\sup_i \lambda\{p\in[0,1]:f_i(p)\ne g_i(p)\},
$$

where $\lambda$ is Lebesgue measure. In the construction all rules are thresholds, so distance zero identifies exactly the choices at ties.

**Theorem.** Every compact metric space of diameter at most one is isometric to such a quotient. The incidence graph can be planar and locally finite, with at most three designated triples per site and at most one common site for distinct triples. All tests are complementary pairs using $(1-AB)Z$ without negating its inputs.

The distance takes the supremum over all sites, including every auxiliary one. It uses no weights or additional choice of observed sites.

## Distance coordinates

Let $K$ be nonempty and let $(s_i)$ be a countable dense sequence in it, repeating points if necessary. Put $D_i(p)=d(p,s_i)$. The triangle inequality and density give

$$
\sup_i |D_i(p)-D_i(q)|=d(p,q).
$$

Use $a=1/32$, $b=1/16$ and a small positive dyadic $c<a/4$, to be chosen below. Encode

$$
x_i=a+cD_i(p).
$$

The image is compact in the product topology of $[a,b]^{\mathbb N}$, since the coordinate maps are continuous. It is therefore specified by excluding a countable union of basic open cylinders, each given by a finite conjunction of strict coordinate comparisons with dyadic endpoints in $[a,b]$. Use only nonempty conjunctions. The empty space can separately be imposed by a constant contradiction, for example $t=t^2$ at $t=1/4$.

## Local enforcement with uniform control of auxiliary variables

Use the positive arithmetic of [Operation.md](Operation.md) and the private units of [Cubic.md](Cubic.md). Bound each $x_i$ in $[a,b]$. The following constructions have unique auxiliary thresholds.

1. A reflection $\bar x=a+b-x$ is forced by $x+\bar x=a+b$. For a strict comparison $x>u$ use $z=(x+a+b-u)/2$, forming the sum with the constant $a+b-u$ before halving. For $x<v$ use $z=(\bar x+v)/2$. In both cases $z\in[a,b]$, and the comparison is equivalent to $z>(a+b)/2$.
2. To take the smaller of $x,y\in[a,b]$, impose
   $$
   l+m=x+y,\qquad lm=xy,\qquad l=mv,\qquad v\in[0,1].
   $$
   The first two equations identify the unordered pair by its quadratic polynomial. The last sorts it and fixes $v=l/m$. In particular $l,m\in[a,b]$ and both are nonexpansive in the maximum distance on the two inputs.
3. Combine the tests of a cylinder by repeated minima, and force the resulting minimum to be at most $(a+b)/2$ by the bound construction. This excludes precisely the requested cylinder.

In the sorting piece the factor $v$ is private and needs no further use. The other large factors used inside the arithmetic pieces likewise remain local. All transmitted quantities are in $(0,1/8]$, including sums before halving and products before equality. Generate every dyadic constant privately. A signal needed countably often can travel along a one-sided path of equalities, with separate occurrence ports attached, one per path vertex. Use finite paths for finite lists.

Every ordinary site is determined when the other sites are fixed. Thus the argument with closures in [Operation.md](Operation.md) applies to these countable systems too. Every solution is represented by actual rules with the supported tie choices there, and all threshold vectors are forced by the original $x_i$. No limiting division along an infinite path is needed, since any two sites on that path have a finite path between them.

There is an absolute constant $L$ such that all the thresholds so far vary by at most $L c\,d(p,q)$. Indeed the original signals vary by at most $c\,d(p,q)$, reflections and comparison quantities have the same bound, and every partial minimum and maximum has that bound regardless of the length of the conjunction. Sums and products in the displayed formulas have a bound twice as large. Divisions by $m$ and those in the input and final bounds have denominators at least $a$. Auxiliary sites internal to multiplication, equality, complementation or addition have fixed rational formulas. Their denominators are bounded away from zero uniformly, since the sum outputs are at most $1/4$ and complements used as divisors are at least $1/2$. For example the sum uses $q=y/(1-x)$, and the multiplication output $u$ uses $1/(2(1-u))$. These finitely many types of formulas are Lipschitz with an absolute bound on these ranges. Equality paths carry the original value unchanged. Arbitrarily long constructions of dyadics are constant as functions of $p$.

## Recovering the exact metric

At a separate copy of $x_i$ for each $\delta=2^{-j}$, $j\ge1$, attach one extra site $w_{ij}$ by

$$
c w_{ij}+e=(1-\delta)x_i,\qquad
e=(1-\delta)a-c\delta .
$$

Here $e>0$ is dyadic, and the constant $1-\delta$ is the complement of a small dyadic or is an ordinary half. Place the whole piece at its single attachment to the signal. In particular $w_{ij}$ itself is only a factor in the product $c w_{ij}$. These equations force

$$
w_{ij}=\delta+(1-\delta)D_i(p)\in(0,1].
$$

The two product outputs vary by at most $c\,d(p,q)$. The extra thresholds besides $w_{ij}$ therefore still obey the bound $L c\,d(p,q)$ after an absolute enlargement of $L$. In particular the only other nonconstant threshold in the triple multiplying $w_{ij}$ by $c$ is obtained from the *product* by the formula $1/(2(1-cw_{ij}))$. There is no duplication of $w_{ij}$ or division by $c$ elsewhere in the device.

## Planarity and completion of the proof

Use the incidence drawings and crossing construction of [Planar.md](Planar.md), with the units replaced as in [Cubic.md](Cubic.md). For countably many sites, first draw the locally finite graph of pieces and connecting edges so that a compact region meets just finitely many pieces and edges. To see this, exhaust the graph by finite sets, including at the next step all neighbors of the current set and the next enumerated vertex. Place each new finite layer in a successive annulus and draw the edges in the annuli of their two endpoint layers, which are equal or consecutive. Use generic finite polygonal arcs there. Thus each individual edge meets only finitely many crossings. Replacing the crossings in disjoint small disks and expanding the pieces gives the desired planar drawing. The large factor $w_{ij}$ and the private constants stay inside their local pieces.

Crossings transmit their two input values exactly. Their internal sum is at most $1/4$, so all their auxiliary threshold differences have the same absolute type of bound as above, independently of the number of crossings. The local intersection and incidence checks are those of [Cubic.md](Cubic.md).

Choose $c$ sufficiently small that $Lc\le1$ for the resulting absolute bound, which was independent of $c$ and of the cylinder list. Every threshold difference is then at most $d(p,q)$. Conversely the supremum over $i,j$ of the differences of $w_{ij}$ is

$$
\sup_{i,j}(1-2^{-j})|D_i(p)-D_i(q)|=d(p,q).
$$

The measure of disagreement of two threshold rules equals the difference of their thresholds in absolute value. This proves the isometry. The construction is an existence result from a compact space and its cylinder presentation, with no effectiveness assumption on that presentation.
