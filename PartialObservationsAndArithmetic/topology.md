# Smooth local sections, integral extension and triangular logarithms

These are written proofs. Only the closed six-manifold corollary uses a realization theorem from a recent preprint. No novelty claim is intended.

## A uniform extension theorem

Let $E$ be any computably enumerable subset of the nonnegative integers. There exists a fixed finite simply connected four-dimensional CW complex $K$ with two distinguished two-spheres in its two-skeleton such that a map on their wedge of degrees $(1,n)$ extends to $K$ with target $S^2$ exactly for $n\in E$, for $n\ge 0$.

The degree equations can simultaneously be chosen to have the following properties.

* In the chart of first degree 1 they define a smooth affine scheme over the parameter line $\mathbb A^1_{\mathbb Z}$.
* There are polynomial sections over $\mathbb Z[1/2]$ and $\mathbb Z[1/3]$. Each section admits a fixed triangular Jacobian minor with unit diagonal entries in its base ring. In particular every modulus admits compatible solutions obtained from a single profinite solution for each integer parameter.
* At every yes instance an integral solution has such a minor over $\mathbb Z$ itself.

Here smoothness concerns the equations in degree coordinates. It makes no assertion about the topology of a mapping space.

### Arithmetic proof

Use the Davis–Putnam–Robinson–Matiyasevich theorem and four squares to choose an integral polynomial $P(n,z)$ such that $n\in E$ exactly when some integral tuple $z$ makes $P=0$. Write

$$
A=(1+5P)u-1,\qquad B=2x-1,\qquad C=3y-1.
$$

Take two idempotents $s,t$ satisfying $s^2=s$, $t^2=t$. Set $a=(1-s)(1-t)$, $b=(1-s)t$, $c=s$. Impose

$$
aA+bB+cC=0.
$$

The coordinate ring splits by the two idempotents into four factors. The choices $(s,t)=(0,0),(0,1),(1,0),(1,1)$ give respectively charts $A=0,B=0,C=0,C=0$. On the first chart $1+5P$ is invertible and $u$ is its inverse. On the second, $2$ is invertible and $x=1/2$. On the last two, $3$ is invertible and $y=1/3$. Each chart is an open subscheme of affine space over the parameter line, proving smoothness.
Over the integers only the first chart can occur. The only unit congruent to 1 modulo 5 is 1, forcing $P=0$ and $u=1$. Conversely take any witness and set $u=1$, $x=y=0$ in that chart. For the two local sections take the second or third chart and set all free coordinates other than the parameter to zero. For each prime choose the second section except at 2, where the third works. Reduction in each prime power and the Chinese remainder theorem give the profinite assertion. The two sections need not agree on their overlap.

For precision about the minor, first evaluate $P$ and $1+5P$ by an arithmetic circuit, adding a fresh variable and one defining equation per gate. Likewise use gates for the weights $a,b,c$ and for $a(1+5P),2b,3c$ and finish with one quadratic equation

$$
[a(1+5P)]u+[2b]x+[3c]y=1,
$$

where brackets denote gate variables. All gate equations have unit derivative in their fresh output. In order, choose the columns of the two selectors, the successive gate outputs and finally $u,x$ or $y$ according to the chart. The square minor is lower triangular with diagonal $\pm1$ for selectors, 1 for gates and $1+5P,2$ or $3$ for the final pivot. This also proves the assertions about minors.

### Topological proof

Homogenize every equation to degree two with a common variable $h$. Use one two-sphere per variable including $h$ and $n$. For each resulting quadratic form attach a four-cell to the wedge by the sum of the following classes with the coefficients of the corresponding monomials.

* For a square use the Hopf map into that sphere.
* For a mixed term use the Whitehead product of the two inclusions.

Under a map to $S^2$ of degrees $d_i$, the Hopf invariant of the image of a Hopf summand is $d_i^2$, and the image of a product has Hopf invariant $2d_i d_j$ with consistent signs. Therefore double the square coefficients in the attaching map, leaving mixed coefficients unchanged. The obstruction in $\pi_3(S^2)=\mathbb Z$ is exactly twice the desired quadratic. Its vanishing is equivalent over the integers to the original equation. Each four-cell can then be filled independently. Fixing $h=1$ completes the proof. At 2 the smooth equations above are the divided equations, not a claim of smoothness for twice those equations modulo 2.

The same calculation in the localized homotopy groups of the sphere gives extensions into $S^2_{(p)}$ for every prime $p$, using the indicated sections. The obstruction calculation uses naturality of Whitehead products and the Hopf formula after localization, or follows by clearing the denominators of all degrees and postcomposing with the localized inverse of a degree map prime to $p$.

### Closed six-manifolds

Subject to [Ganz, Theorem 4.1](https://hexagonmath.org/pdf/2612.01531v1#page=15), the same degree prescription works on one closed smooth simply connected stably parallelizable six-manifold, with free homology and vanishing third homology. Apply the theorem to the homogenized quadratic forms. Projection of the spherical classes onto the variable coordinates gives precisely the solutions, including the stated localization version. Choose disjoint embedded representatives of the two dual homology basis elements by Hurewicz and general position in dimension six. Prescribed degrees on this pair are exactly the two coordinates, and homotopy extension converts a restriction up to homotopy into the prescribed maps.

For a complete computably enumerable set this rules out a decision procedure based only on the collection of local yes or no answers for this extension problem. The manifold itself is fixed. No impossibility conclusion about classifying manifolds follows.

## Exact dimensions and indices from triangular support

Here is a separate arithmetic consequence of the same type of minor. Let $m$ rational points of the split torus of dimension $d$ be the columns of an array $g_{ij}\in\mathbb Q^\times$. Take a prime $p$ at which all entries are units. Join row $i$ to column $j$ when $g_{ij}\ne\pm1$. Suppose a maximum matching of size $r$ is the unique perfect matching on its own endpoints. Then the analytic dimension of the closure of the generated subgroup is exactly $r$, simultaneously at every such prime.

In addition the symbolic rank and the rational matrix-space minimum

$$
\min_{U\le\mathbb Q^m}\left(m-\dim U+\dim\sum_q V_qU\right),
\qquad V_q=(v_q(g_{ij})),
$$

both equal $r$. Here $q$ ranges over the finite prime support and symbolic rank means rank of $\sum_q X_qV_q$ over the rational function field. In particular this gives an unconditional equality test on this family without algebraic independence of prime logarithms.

**Proof.** Take $k=p-1$ for odd $p$ and $k=2$ for $p=2$. The logarithm is an isomorphism between principal units $1+p^a\mathbb Z_p$ and $p^a\mathbb Z_p$ for $a=1$ at odd primes and $a=2$ at 2. All $k$th powers lie there. Their logarithms have exactly the indicated support since the only rational roots of unity are $\pm1$. The closure of their integral span is their $\mathbb Z_p$-span by density and compactness. Passing to powers has finite index and preserves dimension. Every minor larger than $r$ vanishes by the determinant expansion, while the selected minor has exactly one nonzero term. The identical argument works with the symbolic matrix.

For any $U$, extension of scalars to the function field bounds symbolic rank by the displayed objective, by considering $U$ and a complement. Conversely take a minimum vertex cover with row set $I$ and column set $J$. By König's theorem $|I|+|J|=r$. Take $U$ spanned by the columns outside $J$ in the domain. Every image lies in the coordinate space on $I$, proving the reverse inequality.

Projecting the subgroup generated by the selected $k$th powers onto the selected rows and taking closure gives exact index in the principal unit group on those rows of

$$
p^{\sum_{(i,j)\text{ matched}}(v_p(g_{ij}^{k}-1)-a)}.
$$

Indeed the logarithmic determinant is a signed product, and the logarithm preserves valuation of the displacement from 1 on this domain. Apply the lattice determinant formula. This index concerns the selected generators. Extra generators can lower it.

**Application to the degree equations.** At an indicated section evaluate the Jacobian in all unknowns except the fixed parameters, clearing denominators by row factors invertible at the chosen prime. Replace each integer entry $b_{ij}$ by $q_{ij}^{b_{ij}}$ with arbitrary primes $q_{ij}\ne p$. The chosen triangular minor meets all rows, hence gives the required maximum matching. The associated closure has full dimension even on integral instances with no solution. For odd $p$, if a common base $1+p$ is used in place of the primes, every pivot contributes zero to the index exponent by the binomial theorem. At 2 use base 5, which already lies in the logarithm domain, and take the original generators without squaring. Again the index is one. Thus each local section explicitly generates the entire principal unit group by closure in these coordinates. These tori are constructed from the equations and the chosen local points. They are auxiliary objects, and the statement does not identify them with an intrinsic invariant of the manifold.

For context, [Poonen's dimension question](https://arxiv.org/abs/0711.5028) concerns closures of finitely generated subgroups. [Ganz, Theorem 1.1](https://hexagonmath.org/pdf/2612.01545v1#page=2) states the factor two comparison for split tori and extends it to commutative affine groups over the rationals. The theorem above is a direct proof for a support condition, independent of that manuscript. Neither a count of rational points nor a general algorithm for solving integral extension problems follows from these dimension computations.

