# A dimension-independent multiplier ideal theorem for products of projective spaces

Let $X=\prod_{i=1}^n\mathbf P^{m_i}$, all $m_i\ge1$, over an algebraically closed field of characteristic zero. Let $\mathfrak a\ne0$ be an ideal sheaf with $\mathfrak a(b)$ globally generated for a nonnegative multidegree $b$. Write $Z$ for the multiplier scheme at a rational exponent $c\ge0$ such that
$$
 c b_i<2\quad\text{in every block}.
$$
Let $J$ be its saturated multihomogeneous ideal. Intersect $Z$ with a product of general projective lines. Define $\Delta$ by the subsets of line factors onto which this intersection projects surjectively. For the empty intersection take the void family.

**Theorem.** This single simplicial complex determines the entire multigraded Hilbert function. In general coordinates, for any term order, let $u_i$ be the largest variable in block $i$. Then
$$
 \operatorname{in}(J)=
 \left(\prod_{i\in T} u_i:T\text{ a minimal nonface of }\Delta\right).
$$
In particular only **one variable per block** occurs in the initial generators, regardless of block dimensions. There is a universal Gröbner basis consisting of one equation up to scale in each indicated squarefree multidegree. The multiplier scheme is reduced and every component has codimension at most $n$.

The maximum number of jumps in this range is **exactly $2^n-1$** for every list of positive block dimensions when $b$ may vary, even for one equation. A single general product of lines detects every jump simultaneously. This extends the [line case](../MultiplierIdealComplex/README.md). The essential extra information comes from negative twists.

## General slices

Let $\Lambda$ be the set of vectors $0\le r_i\le m_i$ for which $Z$ meets a general product of linear subspaces of respective codimensions $r_i$. This is a downset by general flags. Write $P(a)=\chi(Z,\mathcal O_Z(a))$. We claim
$$
 P(a)=\sum_{r\in\Lambda}\prod_i \binom{a_i+r_i-1}{r_i}
 \tag{1}
$$
as a polynomial identity, with the factor for $r_i=0$ equal to one.

Indeed [Nadel vanishing](https://arxiv.org/abs/0901.0651) gives $H^j(X,\mathcal J(a))=0$ for all $j>0$ if
$$
 a_i+m_i+1>c b_i\quad\text{for every }i,
$$
where $\mathcal J$ is the multiplier ideal sheaf. On a log resolution the positivity is the sum of the pullback of this ample difference and $c$ times the globally generated moving part. Thus for $a\ge0$, $P(a)$ is the quotient Hilbert function by the restriction sequence. In particular $P(0)$ is one for nonempty $Z$ and zero otherwise.

On a general product slice the multiplier ideal restricts to the multiplier ideal of the restricted system. For clarity, take one general hyperplane at a time. Bertini gives a log resolution by restriction, transverse to every boundary stratum, with relative canonical divisor given by adjunction. Pushforward of the rounded resolution formula commutes with restriction by the hyperplane sequence and local vanishing. Factors reduced to points can be omitted. Thus the assertion about $P(0)$ holds on every general slice, including dimension zero.

Backward difference in $a_i$ gives the Euler characteristic on a general hyperplane slice in block $i$, by the divisor sequence avoiding associated components. Iterating shows that the mixed backward difference of orders $r$ at zero is the indicator of $\Lambda$. The polynomials $\binom{x+j-1}{j}$ have backward difference equal to the previous one and vanish at zero for $j>0$. This proves (1) by interpolation since the separate degrees are at most $m_i$.

## Why only two ranks per block matter

For $m_i\ge2$ set $a_i=-1,-2,\ldots,1-m_i$ and keep all other $a_j$ nonnegative. The same strict inequalities for vanishing hold. The ambient line bundle is acyclic by Künneth and has no sections, so $P(a)=0$. Group (1) by the indices outside block $i$. For each choice admitting extensions, the allowed $r_i$ run from zero through some $d$. Their combined factor is
$$
 \sum_{k=0}^d\binom{a_i+k-1}{k}=\binom{a_i+d}{d}.
$$
Independence of the other blocks' polynomial basis forces this factor to vanish at all $m_i-1$ indicated values. Hence $d\ge m_i-1$, also automatic for $m_i=1$.

Consequently $r\in\Lambda$ if and only if the set of blocks where $r_i=m_i$ belongs to $\Delta$. Indeed any smaller coordinate can be raised to $m_i-1$ without leaving the downset. Fixing these general lines and then general points in the full-rank blocks tests precisely dominance there, by general flags and properness.

Every component $C$ of $Z$ meets some general product slice of total codimension $\dim C$ in isolated points away from other components. To see this, cut successively in blocks with positive-dimensional projection of a remaining component until it has dimension zero. Equivalently expand the positive degree of $C$ under the Segre embedding by the multinomial theorem and choose a positive mixed degree. General cuts of this type miss every smaller-dimensional intersection of $C$ with another component by incidence dimension. Such an index must be maximal in $\Lambda$, since any strict extension would make the original general slice positive-dimensional, contradicting its having only constants as global functions in the presence of an isolated point. Thus $\dim C\ge\sum_i(m_i-1)$.

## Initial ideals and jumps

In degree $a_i\ge0$, the terms for $r_i<m_i$ combine to $\binom{a_i+m_i-1}{m_i-1}$, counting monomials avoiding $u_i$. The term for $r_i=m_i$ counts exactly those containing $u_i$. Hence (1) counts monomials whose set of blocks using $u_i$ is a face of $\Delta$. For a minimal nonface $T$, in degree $\mathbf 1_T$ exactly one monomial is lost, so the equation space is one-dimensional. In general coordinates each such equation has every possible coefficient nonzero, since prescribing any one coefficient amounts to evaluation at general vectors. Its leading monomial is therefore $\prod_{i\in T}u_i$ in every order. The Hilbert functions already agree, proving equality of the initial ideals. Squarefreeness implies radicality by reducing a purported nilpotent to normal form.

Strict enlargement of the schemes forces strict enlargement of the downsets by (1) and saturation, hence of the complexes. The full face is impossible since the multiplier ideal is generically the unit ideal. This proves the jump bound and finiteness, so general lines and coordinates can be chosen simultaneously for all schemes.

## Sharpness

Take one equation of multidegree $(b,\ldots,b)$ on a product of lines realizing a maximal chain by the [filtration construction](../UniversalMultiplierFiltration/README.md). Use the same equation in two independent linear forms from each larger block. On general lines each pair restricts to a basis, giving exactly the old equation up to changes of coordinates. Choose finitely many rational exponents witnessing the distinct ideals in the chain. At these exponents simultaneous general restriction forces at least as many distinct ideals upstairs. The upper bound just proved gives equality. The same lifting works for an arbitrary prescribed chain of projection complexes with no full face, since for each extra upstairs change general restriction would also detect that change. $\square$
