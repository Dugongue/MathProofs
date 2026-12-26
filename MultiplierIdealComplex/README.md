# Multiplier ideals on products of lines have squarefree initial ideals below the anticanonical bound

Work in characteristic zero over an algebraically closed field. Let $X=(\mathbf P^1)^n$ and $\mathfrak a$ a nonzero ideal sheaf such that $\mathfrak a(b_1,\ldots,b_n)$ is globally generated. Take $b_i\ge0$ and a nonnegative rational $c$ with
$$
 c b_i<2\qquad\text{for all }i.
$$
Let $\mathcal J=\mathcal J(X,\mathfrak a^c)$ and let $Z$ be its closed subscheme. Define a family of subsets
$$
 \Delta=\{S\subseteq [n]: Z\longrightarrow (\mathbf P^1)^S\text{ is surjective}\}.
$$
It is closed under subsets, and is void for empty $Z$.

**Theorem.** The scheme $Z$ is reduced. Its saturated multihomogeneous ideal $J$ in the polynomial ring with variable pairs $(x_i,y_i)$ satisfies the following.

* In every multidegree $a\ge0$ the quotient has dimension
$$
 \sum_{S\in\Delta}\prod_{i\in S} a_i .
$$
* For each minimal nonface $T$ there is a unique equation up to scalars in degree $\mathbf 1_T$. In general coordinates these equations form a universal Gröbner basis. For **every** term order, let $u_i$ be the larger variable of pair $i$. Then
$$
 \operatorname{in}(J)=\left(\prod_{i\in T}u_i:T\text{ a minimal nonface of }\Delta\right).
$$
Thus these multiplier ideals lie in the [Cartwright–Sturmfels class](https://arxiv.org/abs/2108.10115). A single general choice of coordinates works throughout the indicated exponent interval. Every strict change of multiplier ideal there adds at least one face, so there are at most $2^n-1$ jumps (the full set never occurs).

The hypotheses allow nonprincipal ideals, arbitrary base loci, and reducible or nonequidimensional $Z$. The bound is strict for a reason. On one line a point taken with multiplicity $b$ has nonreduced multiplier scheme at $c=2/b$.

## Vanishing and projection

We use [Nadel vanishing and the log resolution description of multiplier ideals](https://arxiv.org/abs/0901.0651). For every $a\ge0$,
$$
 H^j(X,\mathcal J(a))=0\qquad(j>0).
$$
Indeed the difference between $a-K_X$ and $c b$ has all coordinates strictly positive. On a log resolution with $\mathfrak a\mathcal O_Y=\mathcal O_Y(-F)$ the corresponding positivity is the sum of the pullback of this ample rational class and $c$ times the basepoint-free class $\pi^*b-F$, hence big and nef. Local vanishing and Kawamata–Viehweg vanishing give the displayed assertion. In particular restriction onto $H^0(Z,\mathcal O_Z(a))$ is surjective and higher cohomology there vanishes by the restriction sequence and Künneth. At $a=0$ the Euler characteristic of $\mathcal O_Z$ is one if $Z$ is nonempty and zero otherwise.

These facts apply unchanged to a general fiber obtained by fixing any subset of the coordinates. The restricted ideal has the same generation property in the remaining coordinates and is nonzero on the general fiber. The multiplier ideal restricts to the multiplier ideal there. Indeed a log resolution restricts to a log resolution on general fibers by generic smoothness applied to the resolution and its boundary strata. The relative canonical divisor restricts by adjunction, and the rounded divisor restricts with the same coefficients. Pushforward commutes with restriction over a dense open by generic base change (or restrict successively by general point divisors using local vanishing).

Now let $P(a)=\chi(\mathcal O_Z(a))$. Its backward difference in coordinate $i$ equals the Euler characteristic of the corresponding twist on the general fiber fixing $i$, by the exact sequence for a general point divisor avoiding the associated points. This difference is independent of $a_i$. Iterating in distinct coordinates and evaluating at zero gives one if the general fiber is nonempty, zero otherwise. Properness identifies this condition with surjectivity of that projection. Expanding successively by $P(a)=P(a|_{a_i=0})+a_i\Delta_i P(a)$, where $\Delta_i$ denotes backward difference in that coordinate, proves the dimension formula.

## The equations

For a minimal nonface $T$, the dimension formula in degree $\mathbf 1_T$ counts all subsets of $T$ except $T$ itself. Hence the kernel has dimension one. After independent general changes of basis in the pairs, each of the resulting equations has every coefficient on its support box nonzero. Indeed any single such coefficient amounts to evaluation on a tuple of basis vectors and is nonzero on a nonempty open. Intersect these finitely many opens. For any term order the leading term is now the product of the larger variables by multiplicativity.

The monomial ideal these products generate has precisely the stated quotient dimensions. The set of pairs in which the larger variable occurs must be a face, and in a pair of degree $a_i$ there are $a_i$ choices with that variable present and one with it absent. Initial ideals preserve multigraded dimensions, so the containment in the initial ideal is equality. A squarefree initial ideal implies radicality. Explicitly if a power of a polynomial lies in $J$, reduce the polynomial to normal form. A nonzero remainder would have leading monomial outside the initial ideal with a power inside it, impossible. Thus $J$ and its associated scheme are reduced.

As $c$ increases the schemes are nested. If their projection families coincide, the saturated ideals coincide by containment and equality of all component dimensions. There are finitely many families, proving both the jump bound and the simultaneous general-coordinate assertion.

## Consequences in affine space

For generators of individual degrees bounded by $b_i$, homogenize each to the common multidegree $b$ and use the ideal sheaf they generate. On the original affine chart this recovers the given multiplier ideal by locality. Thus below the stated bounds all affine multiplier ideals are radical, and every strict affine change forces a projective change. In particular the same jump bound applies.

For a uniform bound $b\ge2$ and no common nonconstant $b$th power, every component of the affine multiplier scheme of codimension $s$ requires
$$
 c\ge s/(bs-1).
$$
Indeed fix a coordinate transcendence basis on the component at general values. The remaining $s$ variables give a nonempty multiplier scheme by general restriction. Over the function field of the fixed coordinates the generators still have no common $b$th power by localization and separability, also after algebraic closure. Apply the [sharp gap theorem](../SharpLogCanonicalBox/README.md) on that geometric generic fiber, where the component still gives nonempty support by the same restriction argument.

In particular for $n\ge2$ and $c<(n-1)/(b(n-1)-1)$ the affine multiplier ideal is either the unit ideal or the maximal ideal of **one** point. Indeed the support is finite in the affine chart. Each such point is an isolated component of the projective scheme. Two isolated points, or one with any further component, would contradict the dimension one of global functions. This determines the entire first possible nontrivial ideal in that interval. $\square$
