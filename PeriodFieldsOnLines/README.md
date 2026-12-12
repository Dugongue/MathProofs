# Full elliptic period fields on families of lines

For algebraic $t$, take elliptic curves of invariants $t$ and $t+1/2$. What is the smallest transcendence degree of their **joint full period field**? Under the period assertion below the answer is four. Such parameters are dense in the complex plane, even though the two functions satisfy no fixed modular correspondence. We give an argument that computes the entire closed locus for each transcendence-degree bound on much more general families.

## The quantity being bounded

Fix $m\ge1$. For $y\in\overline{\mathbf Q}^{\,m}$ take a product $A_y$ of elliptic curves with the indicated $j$-invariants over a common number field. Write

$$
p(y)=\operatorname{trdeg}_{\overline{\mathbf Q}}\overline{\mathbf Q}(P_{A_y}),
$$

where $P_{A_y}$ is the entire de Rham to Betti comparison matrix on $H^1$ in algebraic de Rham and rational Betti bases. The matrix includes the second-kind data as well as holomorphic periods. Its field over $\overline{\mathbf Q}$ is independent of these bases and the algebraic models.

The proof is informal and uses two hypotheses from the December 12 OpenAI release.

* The equality of this transcendence degree with $\dim\operatorname{MT}(A_y)$ is the **Periods** assertion in [*The Mumford–Tate conjecture for abelian varieties*, §6.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-Mumford-Tate-conjecture-for-abelian-varieties-December-11-2026/paper.pdf). Its lower bound uses the comparison in Theorem 1.1 together with the [period orbit bound, Theorem 7.3](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Monodromy-and-algebraic-relations-among-periods-December-11-2026/paper.pdf).
* For the finite effective description we assume [*Effective Zilber–Pink for mixed Shimura varieties*, Theorem 1.2](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/paper.pdf) on the fixed modular power $Y(1)^m$, with the fixed presentation data of §6.3.

Let $r(y)$ count non-CM isogeny classes among the factors, and let $c(y)$ count distinct imaginary quadratic endomorphism fields among the CM factors. Two CM elliptic curves are isogenous over $\mathbf C$ precisely when these fields agree. Their lattices up to homothety are then commensurable in that field. By [Kreutz, Shen and Vial, Proposition 7.13](https://www.math.uni-bielefeld.de/~vial/dRBclasses.pdf#page=27), the Hodge group has one $\mathrm{SL}_2$ per non-CM isogeny class and one one-dimensional norm-one torus per CM class. Weight scalars add one dimension to obtain the Mumford–Tate group. Hence the first hypothesis gives

$$
p(y)=1+3r(y)+c(y). \tag{1}
$$

## Exact closure in the complex topology

Let $Y\subseteq Y(1)^m=\mathbf A^m$ be locally closed over $\overline{\mathbf Q}$. Write $S_Z$ for the special closure of an irreducible relatively closed $Z\subseteq Y$, and $\delta(Z)=\dim S_Z-\dim Z$. An optimum has strictly smaller defect than every strictly larger irreducible relatively closed subset of $Y$. Write $\mathcal O(Y)$ for the list of optima.

A special subvariety is a product, after grouping coordinates, of fixed CM entries and independent one-dimensional modular blocks. Coordinates in each block are mutually isogenous. This is the [modular description in Aslanyan, Eterović and Fowler, §2.1](https://arxiv.org/abs/2509.03160). In particular $\delta(\{y\})=r(y)$, since the fixed CM entries can be prescribed and precisely one variable block is needed per remaining isogeny class. A coordinate constant on $Z$ at a non-CM value still belongs to a variable block of $S_Z$.

Let $c_Z$ count the distinct imaginary quadratic fields of the **fixed CM entries of $S_Z$**. Set

$$
b(Z)=1+\max\{1,\,3\delta(Z)+c_Z\}.
$$

**Theorem.** For each integer $B$ the relative complex Euclidean closure satisfies

$$
\overline{\{y\in Y(\overline{\mathbf Q})\mid p(y)\le B\}}^{\,\mathrm{an}}
=\bigcup_{\substack{Z\in\mathcal O(Y)\\ b(Z)\le B}}Z(\mathbf C). \tag{2}
$$

In particular it equals the relative Zariski closure. The least attainable value on a nonempty $Y$ is the minimum of $b(Z)$ over the list. For irreducible $Y$ the least bound giving a dense set is $b(Y)$.

**Containment.** Starting at $\{y\}$, enlarge whenever possible without increasing defect. The process reaches an optimum $Z$ by increasing dimension. Then $\delta(Z)\le r(y)$ and $c_Z\le c(y)$. Also $3r(y)+c(y)\ge1$ since $m\ge1$. Thus $b(Z)\le p(y)$. The list is finite by the second hypothesis, giving a relatively closed union.

**Density when the defect is zero.** Here $Z$ is open in its special closure. If fixed CM coordinates occur, choose one of their fields, and otherwise choose any imaginary quadratic field. In every modular block, specialize one coordinate to CM with that field. Such values are analytically dense since the intersection of the field with the upper half-plane is dense and $j$ is continuous and surjective. A nonconstant projection of a modular curve is open on its smooth locus, which suffices for density. Other entries of the block are algebraic and have the same CM field. The product of these choices gives $p(y)\le b(Z)$. This includes a zero-dimensional special closure.

**Density when the defect is positive.** Write $s=\dim S_Z$, $d=\dim Z<s$. Every optimum here is defined over $\overline{\mathbf Q}$ by the listing hypothesis. If $d=0$, the point itself suffices by (1). Otherwise choose $d$ algebraically independent coordinates on $Z$ from distinct blocks and one further coordinate from a remaining block, called the anchor. We show that algebraic points where **all $d$ selected entries are isogenous to the anchor** are analytically dense in $Z$. This avoids paying for a new CM field.

Work at a smooth point of a dense open where the $d$ chosen coordinates are local holomorphic coordinates and avoid the branch values $0,1728$ of $j$. If the anchor varies, exclude its branch values too. Take local holomorphic lifts $\tau_1,\ldots,\tau_d$ of the independent coordinates to the upper half-plane. They are again coordinates. Write $u(\tau)$ for a local lift of the anchor, using a constant lift for a constant anchor. At the chosen base point $\tau^0$, choose real positive-determinant Möbius transformations $g_i$ carrying $u(\tau^0)$ to $\tau_i^0$. The local equations

$$
\tau_i-g_i u(\tau)=0,\qquad 1\le i\le d,
$$

use $g_i u$ to mean the fractional linear action. Their Jacobian determinant at the base point is

$$
1-\sum_{i=1}^d g_i'(u(\tau^0))\,\partial_i u(\tau^0)
$$

by the rank-one determinant formula. The stabilizer of a point in the upper half-plane acts on its tangent line by all unit rotations. Precomposing each $g_i$ by rotations fixing the anchor therefore lets us make this determinant nonzero. Indeed the average over the phases is one.

The implicit function theorem now gives nearby solutions for all sufficiently close real matrices. Approximate each $g_i$ by positive-determinant rational matrices. The corresponding solutions lie arbitrarily close to the base point and the selected entries are isogenous to the anchor, by commensurability of the associated lattices. Each such solution lies on the intersection of $Z$ with finitely many modular equations of suitable levels, all defined over $\overline{\mathbf Q}$. Algebraic points are analytically dense on every such intersection. To see this, pass on each component to a dense smooth open with an étale projection onto affine space of the same dimension. Local inverses lift nearby algebraic coordinates to algebraic points because the fibers are zero-dimensional. The smooth opens are analytically dense in their components. This argument works even at intersections of modular branches.

At these algebraic points every selected block has joined the anchor's isogeny class. At most $s-d$ blocks remain to account for besides the fixed entries, each costing at most three in (1). Thus $p(y)\le b(Z)$. This proves (2). For irreducible $Y$ a finite union of proper closed subsets cannot be dense, giving the last assertion. $\square$

## Computation and line configurations

The listed special closures give the constant CM coordinates by projection. Their endomorphism fields are computable, for instance by enumerating imaginary quadratic orders and testing the corresponding class polynomials at the known CM values. Formula (2) therefore computes the closure with no numerical test on periods.

For any algebraic configuration space $T$ over $\overline{\mathbf Q}$ with regular observation map $f:T\to Y(1)^m$, the source closure can also be computed. On each irreducible piece $U$ form $Y=\overline{f(U)}$ algebraically and compute the union $D$ in (2). If $D=Y$, the required points are dense in $U$ by the following argument. On a dense smooth open the dominant map is a submersion to the smooth part of $Y$ in characteristic zero. Every sufficiently small neighborhood there maps onto a neighborhood. Choose an algebraic target satisfying the bound, then an algebraic point arbitrarily close to the chosen lift in its fiber by the étale argument above. If $D\ne Y$, recurse on the irreducible components of the proper relatively closed subset $U\cap f^{-1}(D)$. Dimension drops, and this subset contains all solutions. Rational functions are treated on their domains of definition.

In particular $T$ can specify tuples of distinct lines satisfying algebraic constraints and $f$ can record ratios of Plücker forms. Conversely every locally closed modular family occurs on a chart of a full line scheme of a smooth hypersurface, by applying [Ganz, Theorem 2.1](https://hexagonmath.org/2612.00619v1) to its projective closure $W$. In the Segre–Veronese coordinates of that construction a line has two separate blocks carrying the degree-$a$ monomials of $z\in W$. The ratio of two cross-block minors with products $z_i z_0^{2a-1}$ and $z_0^{2a}$ is $z_i/z_0$. This realizes the modular values directly on the lines.

**The opening example.** The graph of $t\mapsto t+1/2$ has special closure the whole modular plane. Both coordinates vary, equality fails, and a higher-level cyclic modular correspondence has degree greater than one over the first coordinate and is irreducible. Thus $s=2$, $d=1$, $c_Z=0$. The positive-defect density proof gives a dense set of algebraic pairs with $p\le4$. Both coordinates cannot be CM, since the difference of two algebraic integers cannot be $1/2$. Hence $p\ge4$ at every algebraic pair. The minimum four and its analytic density in this example require only the period hypothesis.
