# Prescribed determinants over finite fields of arbitrary size

Let $k=\mathbb F_q$ be explicitly represented. All tensors are dense, all dimensions are positive and the action is covariant. A comparison from $T$ to $U$ is a triple of invertible maps with $(g_1\otimes g_2\otimes g_3)T=U$. One may prescribe any nonzero determinant at each of any subset of the sites. The special linear problem prescribes one at every site.

**Theorem.** For each fixed $b$, comparison with prescribed determinants is decidable deterministically in time polynomial in the dense input length and $\log q$ on either of these classes.

1. Some one-site flattening has rank at most $b$.
2. On the local supports there is an ordered pair of sites, say $1,2$, for which the following test on the source succeeds. Write $A$ for the algebra of endomorphisms of site 1 transferable to site 2, and $B$ for its commutant in the full matrix algebra at site 1. Require
   $$
   \dim B\le b,\qquad \operatorname{Cent}(B)=A.
   $$

In the second class every local rank can grow. No bases of the hidden factors, radical restrictions, field factorization or transporter are supplied. The conclusion is a decision bound, with no witness construction asserted.

First compare the one-site ranks. Zero tensors are immediate. Restrict to the three local supports, using the original bases on sites of full rank. At every deficient site, any required determinant can be obtained by choosing an extension on a complement. Hence discard its determinant condition. We may now assume concision. The algebras below are found by linear equations.

## Pair actions and their determinants

For $i<j$ define

$$
E_{ij}=\{(a,c): a_iT=c_jT\}
\subseteq \operatorname{End}(V_i)\times\operatorname{End}(V_j)^{\mathrm{op}}.
$$

Concision makes both projections injective. Transferring two operators across the tensor reverses their order, so this is a unital algebra with the indicated opposite convention. Its units give exactly the stabilizers supported on these sites by $(a,c)\mapsto(a,c^{-1})$. Denote this embedding by $\iota_{ij}$. It is an isomorphism to that subgroup, with inverse obtained by reading the two matrices and inverting the second.

Use [Sections, Section 4](Sections.md) for its actions on $V_i$ and $V_j^*$, the second by transpose, negating the second determinant exponent to account for inversion. Write $\rho_{ij}$ for the resulting projection to a torus of dimension at most two, and $W_{ij}$ for the monomial map from that torus to the three determinant coordinates, with a one at the untouched site. We have

$$
\operatorname{dettuple}(\iota_{ij}(e))=W_{ij}(\rho_{ij}(e)).
$$

Only the integer columns of $W_{ij}$ are needed to write equations. Geometrically each $\rho_{ij}$ is a product projection with connected nonempty fiber. No such assertion is needed about $W_{ij}$.

## One small site

Suppose site 1 has dimension at most $b$. Use a variable matrix $P$ there, with invertibility imposed. At fixed $P$ write $M_s$ for the slices of $(P\otimes I\otimes I)T$ and $N_s$ for those of $U$. Solve

$$
Q M_s=N_s H\qquad\text{for all }s.
$$

An invertible solution gives the triple $g^0=(P,Q,H^{-\mathsf T})$. The solution space when such a solution exists is a free right module of rank one over the endomorphisms of the source matrix tuple. This algebra is $E_{23}$ with the second matrix transposed, since $P$ merely recombines the slices invertibly. Indeed composition with the inverse of any isomorphism identifies all homomorphisms with endomorphisms. The invertible solutions correspond to units.

Apply [the seven-parameter construction](Sections.md) to obtain the particular pair $(Q,H)$ as polynomials in $P$ and seven parameters. Impose its nonvanishing and equation tests. Add torus variables $z_{23}$ and impose on the prescribed sites the required values of

$$
\operatorname{dettuple}(g^0)\,W_{23}(z_{23}).
$$

Use inverse variables for nonzero denominators and torus coordinates. This is an affine chart with a bounded number of variables and polynomial degrees. Everything is over $k$.

**Why the chart works.** Write $X$ for the actual prescribed transporter variety. Over $\bar k$ take $X$ times the parameter affine space and retain the open set where the construction succeeds with $P=g_1$. This is open because at such $P$ an invertible solution is guaranteed, the rank is fixed and the linear equations hold automatically on the open rank test. It meets the fiber over every geometric $g\in X$ by the generic generator proof.

On this open set there is a unique $e_{23}$ such that $g=g^0\iota_{23}(e_{23})$. The factor and its inverse construction are regular. Thus the open set is precisely the chart with $z_{23}$ replaced by $e_{23}$ and $z_{23}=\rho_{23}(e_{23})$. By the product description of $\rho_{23}$, passing to the chart gives a bijection of geometric connected components. This correspondence commutes with Frobenius because the map does. Taking the open set did not change components either, since each component of $X$ is irreducible and the open set meets its product with affine space. The [component lemma and Lang's theorem](Components.md) now decide existence over $k$.

## An unbounded site with a small commutant

Here $A$ is the first projection of $E_{12}$. Form $A',B'$ for $U$. Reject if dimensions differ or the target fails the same double centralizer equality. Every transporter conjugates the source algebras to their target counterparts.

Use a variable algebra isomorphism $\alpha:B\to B'$, expressed by an invertible matrix of size at most $b$, with unit and multiplication equations. Find a particular invertible solution $P$ to

$$
P x=\alpha(x) P \qquad (x\text{ in a basis of }B)
$$

by the same seven-parameter construction, retaining its tests. If an invertible solution exists the right endomorphism algebra is $\operatorname{Cent}(B)=A$. Thus this application is valid although $P$ may be very large. Given $P$, apply the preceding slice construction with **seven more** parameters, obtaining $g^0$.

Adjoin torus variables for both pairs and impose the prescribed entries of

$$
\operatorname{dettuple}(g^0)\,W_{23}(z_{23})\,W_{12}(z_{12}).
$$

The number of variables is bounded in terms of $b$. Polynomial degrees remain polynomial under two successive substitutions.

For the lifting proof start with any geometric $g\in X$. It determines $\alpha$ by conjugation. On the nonempty open set of first parameter choices giving $P$, the matrix $P^{-1}g_1$ belongs to $A^\times$. It therefore specifies a **unique** $e_{12}\in E_{12}^\times$. The transporter $g\iota_{12}(e_{12})^{-1}$ now has first matrix $P$. Hence the second family succeeds on a nonempty open set and gives the unique factorization at those parameter values

$$
g=g^0\,\iota_{23}(e_{23})\,\iota_{12}(e_{12}).
$$

Conversely this formula reconstructs a transporter from the chart after replacing both torus variables by their unit-group lifts. It induces exactly the chosen $\alpha$ because the first projection of $\iota_{12}$ centralizes $B$. The inverse operations above are regular, using only matrix inversions on invertible loci and the linear inverse of the first projection onto $A$. These arguments identify the open parameter space over $X$ with the lifted chart on reduced geometric varieties. The two projections have connected product fibers after base change, proving the same Frobenius-equivariant component correspondence as before. This proves the theorem.

## Amplification and the scope of the result

For an example take **any** concise tensor $T_0$ of format $(b_0,n,m)$ with $b_0$ bounded and tensor it sitewise with a dimension-$d$ two-site diagonal on sites 1 and 2. The new format is $(db_0,dn,m)$. The first pair algebra on site 1 is $M_d(A_0)$ where $A_0$ is the original first pair image. This follows by comparing the two diagonal indices, which pairs each operator block on one side with the transposed-position block on the other. Its commutant is $I_d\otimes\operatorname{Cent}(A_0)$. Thus the second test applies whenever $A_0$ equals its bicommutant, in particular for scalar $A_0$. All three output dimensions can grow and the test survives arbitrary changes of basis.

For a concrete scalar example take two square slices $I,D$ with $D$ diagonal having at least three distinct entries. A transfer from the first site makes the second-site operator $aI+bD$ and requires $aD+bD^2$ in the span of $I,D$. Independence of $I,D,D^2$ forces $b=0$, giving only scalar transfers. One may take $n$ arbitrarily large over any field with at least three elements.

The test uses the determinant image of the actual paired stabilizers. Simply discarding an amplification could lose determinant information. There is no coprimality restriction on $d$ in this decision theorem.

Both classes yield a same-field many-one reduction to ordinary TI by outputting the scalar pair $(1,1)$ on acceptance and $(1,0)$ on rejection. For unrestricted formats the size of $\alpha$ or $P$ is unbounded. The fixed-variable bounds used in the component calculation then give no polynomial-time guarantee.
