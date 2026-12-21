# Field permissions, plane dimensions and the least degree of success

Write $m_K(Y)$ for the largest vector dimension of a $K$-linear space on the affine cone over a hypersurface $Y$. We give three consequences of [the arithmetic plane spectrum](ArithmeticPlaneSpectrum.md). The first yields exact two-level behavior in all degrees above three. The second realizes monotone circuits of field permissions on a smooth cubic and recovers an optimization cost from field extension degrees. The third relates a plane decision question to the rational-point problem over a number field.

## 1. Exact two-level behavior from degree four on

**Proposition.** Let $X$ be a nonempty projective scheme over an infinite field $k$. For every integer $e\ge4$ and $r\ge1$ there are a smooth degree $e$ hypersurface $Y$ and an integer $f$ such that for every field extension $K/k$,
$$
                        m_K(Y)=f+r\,\mathbf1_{X(K)\ne\varnothing}.
$$

*Proof.* Embed $X$ by quadrics in $\mathbb P(M)$. On the space $V$ of $r$ rows in $M$ use all two-by-two minors and all the equations of $X$ separately on every row. The common linear spaces have dimension at most $r$ if $r\ge\dim M$, by the rank-one matrix classification. For arbitrary $r$ we enforce the stronger row-line condition by also requiring the rows to lie in a high Veronese cone. More precisely, first replace the embedding by its second Veronese and take all its defining quadrics on each row, including the minors on the symmetric matrix representing that row. The cone over this Veronese contains no linear subspace of dimension two. Indeed two independent symmetric rank-one matrices have independent image lines and their sum has rank two. This works over an algebraic closure and hence over every $K$.

A common linear space of row matrices projects on each row to dimension at most one and so has dimension at most $r$. If any member is nonzero its nonzero row gives a point of $X(K)$. Conversely a point gives the full $r$-space of row multiples.

Multiply every listed quadric by all monomials of degree $e-3$, producing a list $Q_i$ of degree $e-1$. On any subspace $P$ where one quadric restricts nontrivially, the span of the restrictions has dimension at least $\dim P$. Indeed it contains the product of that quadric with the full space of forms of degree $e-3$ on $P$, and multiplication by a nonzero polynomial is injective. Thus the maximum of $\dim P-\dim\operatorname{span}\{Q_i|_P\}$ is exactly $r$ or zero according to point existence.

Use $\sum a_i Q_i(v)$ with $f$ coefficient variables as in Section 1 of [the arithmetic construction](ArithmeticPlaneSpectrum.md). The maximum in the old space is $f$ plus this invariant by the same kernel argument. Add $f+\dim V$ new variables and general terms involving them. The smoothness proof by first jets is unchanged. In excluding $f$-planes leaving the old space the degree $e$ monomials involving a new direction are at least as numerous as the cubic ones, by multiplying the latter by a fixed monomial of degree $e-3$. Thus sufficiently large $f$ works simultaneously over all field extensions. $\square$

Disjoint lists add their increments by the projection and kernel argument of the arithmetic construction. In particular one can sum several field-existence indicators with any desired nonnegative integer weights using repeated copies.

## 2. A smooth cubic with a prescribed monotone permission rule

Let $k$ be infinite of characteristic different from two, and let $\alpha_1,\ldots,\alpha_n\in k^\times$ have linearly independent square classes. For any extension $K$ put
$$
                   S_K=\{i: \alpha_i\in K^{\times2}\}.
$$
Let $C$ be a monotone Boolean circuit of AND and OR gates which accepts the all-one input. Let $\tau$ be the minimum size of an accepted support. Fix $r\ge2$.

**Theorem.** There are a smooth cubic $Y$ and an integer $f$ with the following properties.

* $m_K(Y)=f+r$ exactly when $C(S_K)=1$.
* If $C(S_K)=0$, then $m_K(Y)=f+1$ exactly when adjoining the square root of a single missing $\alpha_i$ makes the circuit accept. Otherwise $m_K(Y)=f$.
* The least finite extension degree for the top value is $2^\tau$. If $\tau>0$, the least degree for the intermediate value is $2^{\tau-1}$.

Here adjoining one square root can make several inputs available if their square classes have become equal over $K$.

*Proof.* Use variables $b_i$ with $b_i^2=b_i$ and $x_i^2=\alpha_i b_i$. Each internal gate has its own Boolean variable, with AND imposed by $z=uv$ and OR by $z=u+v-uv$. Require output one. Homogenize using a scale variable and include the homogenized Boolean equations for every gate. At scale zero all Boolean variables vanish by their square equations, then every $x_i$ vanishes as well. Thus there is no projective point at infinity over any field. A point at scale one specifies an accepted subset of $S_K$, and every such subset yields a point. Monotonicity gives the claimed equivalence for the projective scheme $X$ of these equations.

Apply [the arithmetic plane spectrum](ArithmeticPlaneSpectrum.md) to $X$. If a quadratic extension first gives a point, at least one newly available $\alpha_i$ generates that extension by its square root. This proves both field tests.

For the degree claim recall the elementary independence calculation. Adjoining square roots of $s$ independent classes gives degree $2^s$. Inductively the products of the previously adjoined square roots give a basis with distinct sign characters under the independent sign changes. If an element of the extension has nonzero square in the base field, each sign change sends it to itself or its negative, so it belongs to one of these one-dimensional character spaces. Its square class is therefore a product of the old classes. This proves the next independent square root doubles the degree and supplies the next independent sign change.

Every field giving the top value contains such a multiquadratic subextension on an accepted support, and adjoining the roots on a minimum support suffices. This proves the first minimum. A field giving the intermediate value becomes successful on doubling, hence has degree at least $2^{\tau-1}$. Adjoin all but one root from a minimum support. The resulting field has this degree, cannot already be successful, and becomes successful after the last quadratic extension. This proves the second minimum. $\square$

For a graph on $n$ vertices take one OR per edge and an AND of the answers. The two minima are then determined by the minimum vertex cover size. Over $\mathbb Q$ one can use distinct primes, by parity of valuations.

## 3. Rational points and the geometric maximum

Fix a number field $k$. Consider the following promise problem. The input is a smooth cubic hypersurface over $k$ and the vector dimension $d$ of its largest geometric planes. Decide whether a $k$-plane of dimension $d$ exists. This problem is algorithmically equivalent for decidability to deciding whether an arbitrary finite polynomial system over $k$ has a $k$-solution.

One direction uses finitely many Grassmannian charts, requiring all coefficients of the cubic restricted to a graph to vanish. For the reverse implication, the construction in [Smooth cubic universality](SmoothCubicUniversality.md) takes a nonempty projective scheme to a smooth cubic whose largest-plane scheme is that scheme. [The arithmetic construction bounds](CubicArithmetic.md) explain how to obtain an effective choice by ideal tests for bad parameters. Thus the promised test would decide existence of a point on every smooth projective geometrically integral variety. [Poonen, Theorem 1.1](https://arxiv.org/pdf/0712.1782#page=1) then gives a decision procedure for arbitrary varieties over the number field. Nilpotents do not affect field-valued points. This last argument concerns decidability and does not assert a polynomial-time bound or settle Hilbert's tenth problem over $\mathbb Q$.
