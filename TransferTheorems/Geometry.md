# Selection, obstruction cones and companions

The three proofs below are informal deductions assuming the linked manuscript results. Each uses a different geometric object. In particular, ordinary smoothability in the first proof is a condition at each point of a parameter space.

## 1. A fixed affine family with local holomorphic solutions and analytically complete global selection

There exist a fixed integer $L$ and a rational affine-linear embedding

$$
\mu(e,u_1,u_2,v_1,v_2,y)
$$

into length-$L$ multiplication tables, with $y$ of fixed finite dimension. All the tables are commutative unital local algebras with radical cube zero. Set $u_j=z_j$ and $v_j=\exp(2\pi i z_j)$. The set of natural numbers $e$ for which an **entire** vector $y$ on $\mathbb C^2$ makes the resulting algebra complex-smoothable at every point is $\Sigma^1_1$-complete. For every input, such selections exist locally near every point, even on every open Euclidean ball of radius $1/3$. On some positive input no entire selection has hyperarithmetical Taylor coefficients.

**Proof.** Use the system $\Phi_e$ in the [proof of Theorem A on entire functions](../HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete/Paper.md). We detail why the dimensions and polynomial list can be fixed. Take one uniformly computable family of rooted trees whose path-existence set is $\Sigma^1_1$-complete, including a tree with a path but no hyperarithmetical path. One may append a designated Kleene tree to a complete family, and adjoining a new root preserves path existence. Apply the integer Diophantine representation theorem once to the joint successor relation on triples $(e,a,b)$, rejecting negative codes. Thus the polynomial called $P_e$ there is the specialization of one polynomial $P(e,a,b,w)$ with a fixed number of witnesses. The other equations in (a)–(e) use fixed formulas and fixed ideal membership tests, expanded by their witnesses. Finite disjunctions of equation systems over this integral domain can be encoded by idempotent selectors. Consequently one fixed list

$$
f_i(e,u_1,u_2,v_1,v_2,x)=0
$$

with integer coefficients suffices. Its entire solutions are equivalent to paths by the cited proof. Its distinguished function evaluated at $(0,n)$ gives the successive integer path codes. Hyperarithmetical Taylor coefficients suffice to recover them hyperarithmetically, since limits of the convergent partial sums can be computed with a jump of the coefficient oracle, followed by rounding.

Add three idempotents $b_0,b_1,b_2$ summing to one and impose

$$
b_0 f_i=0,\qquad b_1(s^2-u_1)=0,\qquad b_2(t^2-u_1+1)=0.
$$

Use $y=(x,b_0,b_1,b_2,s,t)$. On any ball of radius $1/3$ the projection to $z_1$ is a disc missing at least one of $0,1$. The corresponding square root exists holomorphically there, giving a selection by setting that selector to one and unused variables to zero. On all of $\mathbb C^2$ the selectors are constant by connectedness. Neither square root exists globally, since restricting to $z_2=0$ would give a square with a simple zero. Thus every global solution chooses the original system, and every original solution extends.

Apply [scheme-theoretic linear sections of the smoothable locus](../UniversalSmoothability/Sections.md) to this fixed polynomial list with **all** parameters treated as coordinates. Its parameter recurrences and the [rational pencil](../UniversalSmoothability/Pencil.md) use rational coefficients for these equations. The preimage of the smoothable locus is exactly the specified zero set. Taking holomorphic selections therefore gives the assertions, including the upper bound by equivalence with path existence. No common smoothing parameter or holomorphic family of degenerations is required. $\square$

## 2. Fourth-order tests for deformations of stable bundles

On every smooth connected projective complex fourfold with any ample polarization there is a slope-stable bundle whose moduli germ has the following properties.

* Every tangent vector lifts to order three. The vectors lifting to order four are exactly the first derivatives of formal arcs.
* Divide this latter cone by its maximal vector space of translation symmetries and projectivize. The resulting variety admits a rational model with a marked conic. On the real conic, existence of a geodesic ray of real lines is complete analytic under continuous reductions from Baire space. On a computable sequence of rational marks the rational and real tests coincide and are $\Sigma^1_1$-complete.

Here order $j$ means maps from $\operatorname{Spec}\mathbb C[t]/(t^{j+1})$ to the moduli germ at the chosen point. The rational model is for the resulting projective variety. No descent of the bundle or the fourfold is asserted.

**Proof.** Take the smooth quartic $Q=0$ and conic of the [quartic geodesic theorem](../AnalyticallyCompleteGeodesicsOnOneQuartic/README.md). Use the vertex of its homogeneous affine cone, with denominators cleared, in the [stable bundle universality theorem](../StableBundlesOnFourfolds/Proof.md). This gives a moduli point of the same singularity type up to smooth equivalence. Ranks and Hilbert polynomials are allowed to vary.

At complex closed points a smooth morphism gives a power series extension on completed local rings, by étale coordinates for the smooth morphism. Thus a zigzag of smooth equivalences gives isomorphic completed local rings after adding finitely many formal variables on each side, by successively carrying the extra variables along. A completed local isomorphism identifies tangent spaces linearly and transports both finite lifts and formal arcs. Adding $a$ variables takes each set of liftable vectors to its product with $\mathbb C^a$, since those variables can have arbitrary linear terms.

At the vertex substitute $tv+t^2w+\cdots$ in $Q$. There are no terms below degree four, and the degree-four term is $Q(v)$. When it vanishes the straight arc $tv$ is a solution to all orders. Thus the first assertion survives both stabilization and cancellation of free coordinates.

For the second assertion the translation space of a cone $C$ is the set of $w$ with $C+w=C$. It is a vector subspace by dilation invariance and addition, and taking the product with a vector space adds exactly that whole factor to the translation space. The quartic cone has trivial translation space. Indeed its unique singular point is the vertex, by projective smoothness, and any translation preserving the cone preserves this point. It follows that the quotient cone for the bundle is linearly isomorphic to the original quartic cone. Projectivization and transport of the given rational model yield the stated ray tests, with distance measured by the shortest chain of lines over the indicated field. $\square$

## 3. Universal local isomorphism with infinitely many global classes in each fibre

There is a computable array of concise rational cubics $C_{i,n}$ in one fixed number of variables. Write $D_{i,n}$ for the projective scheme cut out by the two-rowed minors of the Hessian matrix of $C_{i,n}$. For a fixed universal computably enumerable equivalence relation $T$ on the natural numbers, these schemes satisfy

$$
D_{i,n}\simeq D_{j,m}\text{ over every completion of }\mathbb Q
\quad\Longleftrightarrow\quad i\,T\,j,
$$

$$
D_{i,n}\simeq D_{j,m}\text{ over }\mathbb Q
\quad\Longleftrightarrow\quad i\,T\,j\ \text{and}\ n=m.
$$

The second formula holds over every odd-degree extension of $\mathbb Q$ as well. All isomorphisms here are abstract scheme isomorphisms. No polarization is included.

**Proof.** Use $V_i$ from [ordinary isomorphism, Sections 1 and 5](../ManinGanzOrdinaryIsomorphism/Ordinary.md) realizing $T$ over all characteristic-zero fields, and the sixfolds $B_n=X_{2^n}$ of the [companion theorem, Sections 1 and 5](../ManinGanzSixfold/Sixfold.md). The $B_n$ are mutually isomorphic over each completion and pairwise nonisomorphic over every odd-degree extension, including degree one. The dimensions of the geometrically integral $V_i$ and $B_n$ differ since the first is congruent to one modulo six.

Present $V_i\sqcup B_n$ by a fixed format of homogeneous quadrics. To see uniformity, both families are projective over finite-type parameter spaces. Take projective embeddings on finitely many base charts and homogeneous generators there. Pad the ambient spaces and put the two components into disjoint coordinate blocks, including the mixed coordinate products among the equations. The defining degrees are bounded. Choose a common Veronese degree $b$ at least the maximum degree. Multiply each defining equation by all monomials bringing its degree up to $b$ and use the resulting linear equations in Veronese coordinates. These preserve the scheme on each coordinate chart by division by a nonzero coordinate power. The Veronese relations themselves are generated by quadrics, since exchanging factors between two degree-$b$ monomials connects all groupings of any fixed product. Multiply the linear equations by every coordinate to obtain quadrics with the same projective scheme, then pad the list with zeros. These operations are effective with the fixed rational family data as constants.

Apply the [rank-one Hessian scheme theorem](../GorensteinCubicSections/Hessians.md) with its [rational frame](../GorensteinCubicSections/Frame.md) and the full fixed label array. Its cubic has the form $\sum t_a Q_a(x,x)$ and its projective Hessian scheme is the prescribed scheme disjoint from a fixed number of reduced rational points. The extra directions are rational because they are the private squares and extra square in the rational construction. The scheme identifications are given by those coordinates and the original quadratic block, so they persist under base extension.

Any abstract isomorphism must match the unique components of each of the two positive dimensions. Conversely a pair of component isomorphisms extends by matching the rational points. The two displayed equivalences now follow from the respective field statements for $V_i$ and $B_n$. In particular fixing $i$ gives infinitely many global classes in a single local class, while fixing $n$ already gives universality. This concerns the Hessian schemes, without claiming local equivalence of the cubics themselves. $\square$
