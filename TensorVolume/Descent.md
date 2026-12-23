# Detecting a geometric component defined over the ground field

## Lemma

Over an explicitly presented finite field $K=\mathbb F_q$, let a locally closed set in a **fixed** number of variables be given by polynomial equations and inequations. In deterministic time polynomial in the number of polynomials, their maximum degree and $\log q$, one can determine its dimension and whether some geometric irreducible component of maximum dimension is fixed by $q$-Frobenius. The empty set is reported separately. Use a polynomial basis presentation with characteristic and irreducible modulus supplied.

All components here refer to the underlying reduced sets. A fixed component need not have a rational point for a general input to this lemma. [The transporter application](Slices.md) uses a separate descent argument.

## 1. Generic coordinate projections

Make the set affine by adding one variable inverse to the product of all inequations. This graph is isomorphic to the locally closed set. Try coordinate subsets in decreasing cardinality. For a subset $t=(t_1,\ldots,t_d)$ treat these coordinates as indeterminates and form the generic fiber algebra $A$ over $F=K(t)$, using the remaining coordinates and the original graph equations. Test whether the ideal is proper.

The first cardinality with a proper ideal is the dimension. Indeed a component dominates this coordinate space exactly when its selected functions are algebraically independent. Some subset of its coordinate generators is a transcendence basis. Localization at nonzero polynomials in $t$ detects precisely the dominating components. This argument works after extension of constants to an algebraic closure $\bar K$, since extension to $\bar K(t)$ is faithfully flat. At maximum cardinality every nonempty fiber algebra is finite dimensional over $F$, and its geometric components over $\bar K(t)$ in this paragraph mean its minimal primes after extending the **constants** to $\bar K$. They correspond bijectively to dominating geometric components of the graph, compatibly with Frobenius on the constants. Try all subsets of this cardinality.

### Polynomial arithmetic in this step

We spell out the fixed-variable bounds to distinguish this procedure from factoring multivariate polynomials. The following elementary form of Hermann's ideal membership bound suffices. A solvable polynomial linear system in a fixed number of variables has a polynomial-degree solution in terms of the matrix sizes and input degree, including the right side. To see it, work over an infinite extension for the degree proof. Choose a maximal nonsingular minor of rank $r$ over the fraction field, omitting the trivial rank-zero case. Its rows suffice by consistency. After a linear change of variables its determinant $\Delta$ is monic up to a scalar in the last variable, of degree there equal to its total degree. The adjugate expresses the pivot unknowns as affine functions of the free unknowns divided by $\Delta$. All numerator coefficients and $\Delta$ have degree at most $(r+1)$ times the input degree.

Reduce the free unknowns modulo $\Delta$ in the last variable, which preserves divisibility of the pivot numerators. For constant $\Delta$ simply use zero free unknowns. Otherwise impose zero remainder of each numerator, treating the coefficients of the reduced unknowns as variables over the smaller polynomial ring. This is a linear system of polynomial size and degree since monic division by $\Delta$ does not increase total degree. Induct on the number of variables, ending with linear algebra, then divide the recovered numerators. The degree bound survives the inverse change of variables. Existence with that bound descends by ordinary linear algebra on coefficients. This proof gives polynomial bounds at each fixed recursion depth.

Apply this to membership of one and to relations among bounded-degree monomials in the quotient. For the latter, a uniform membership bound for every linear combination allows its scalar coefficients to be unknowns in the same linear system. In a zero-dimensional quotient of dimension $b$, monomials through degree $b-1$ span, since equality of successive spans makes the space stable under the generators. The affine Bézout bound with multiplicity gives $b\le D^v$ for equations of degree at most $D\ge1$ in $v$ remaining variables. Indeed over an infinite algebraically closed extension choose $v$ generic linear combinations successively cutting down all positive-dimensional components, then apply the isolated intersection bound and pass to the quotient. Thus a basis and multiplication table are obtainable by linear algebra. The exceptional case $v=0$ is immediate.

All systems over $K(t)$ here have polynomial size and coefficient degree. Entries of reduced solutions can be formed by minors, with polynomial numerator and denominator degrees. Dense arithmetic is polynomial in fixed variable count. Determinants over polynomial rings may throughout be formed by division-free characteristic polynomial algorithms. These arguments also give a fixed-variable geometric emptiness test over any field by the weak Nullstellensatz.

## 2. A finite étale algebra

Write $p$ for the characteristic. Replace $A$ by a finite étale $F$-algebra $S$ with the same component labels after constant extension.

* If $p>b$, use the quotient by the radical of the trace pairing of the regular representation. Over an algebraic closure of $F$, each local factor contributes its length times its residue trace pairing. Each length is nonzero in the field. The quotient therefore becomes one copy of the field per local factor.
* If $p\le b$, use the $F$-span of $a^{p^e}$ for $a\in A$ with $p^e$ the first such power at least $b$. It suffices to power a basis by additivity and semilinearity. The span is a subalgebra. Over an algebraic closure it becomes the span of the primitive local idempotents, since the power kills the local nilpotents and the extended basis powers still span all powers there. Here $p^e\le b^2$.

In both cases the induced map on points over an algebraic closure of $F$ is bijective and equivariant. Orbits under automorphisms fixing $\bar K(t)$ give the primes after constant extension, even for inseparable factors. Thus the desired Frobenius permutation is preserved. Powers and products of polynomial length in a fixed multiplication table have polynomial degrees after clearing a common denominator, as expansion uses at most one structure constant per multiplication in each term.

## 3. Recovering the entire constant algebra

Let $C$ be the elements of $S$ algebraic over $K$. We construct $C$ without factoring. For $d=0$ take $C=S$. Otherwise scale a basis $e_i$ of $S$ by a common polynomial denominator so its multiplication table is polynomial. Write $D_0$ for a bound on the total degrees in that table. The trace Gram matrix $G$ is invertible by separability.

If $a\in C$, then each $\operatorname{Tr}_{S/F}(ae_i)$ is a polynomial of degree at most $D_0$. Indeed, at any finite prime divisor the eigenvalues of multiplication by $e_i$ are integral by the characteristic polynomial. At the total-degree valuation $v(f/g)=\deg g-\deg f$ their valuations are at least $-D_0$, by scaling the matrix by $t_1^{-D_0}$. The eigenvalues of $a$ are constants and have nonnegative valuation for all these extensions. Sum the products over the embeddings of the étale algebra. A rational function without finite divisorial poles is polynomial, and the last valuation bounds its degree.

Consequently $C$ is contained in the finite-dimensional $K$-space

$$
W=\left\{\sum_i a_i e_i\ \middle|\ (a_i)_i=G^{-1}u,\quad
u_i\in K[t],\quad\deg u_i\le D_0\right\}.
$$

The space has polynomial dimension and a common denominator $\det G$. Take a polynomial bound $M$ for degrees of numerators and denominators of characteristic polynomial coefficients of multiplication by any element of $W$. For example if after clearing the common denominator the matrix entries and the denominator have degree at most $H$, take $M=(\dim_F S)(H+1)$ by the minor expansion.

**Small characteristic, $p\le M$.** Start with $W$ and repeatedly replace the current space $U$ by $\{a\in U:a^p\in U\}$. Compute each preimage by powering the current basis and solving a semilinear system over $K$, clearing denominators and applying inverse Frobenius to scalar coefficients. Keep each new basis in the original coordinates of $W$. Since $p$ is polynomially bounded, all degree bounds stay polynomial. The chain retains $C$ and stabilizes within $\dim_K W$ strict steps. Every element of the stable space has all iterated powers in a finite set, so satisfies a nonzero polynomial over $K$. This proves equality.

**Large characteristic, $p>M$.** Extend each partial derivative of $F$ to $S$. The extension exists uniquely by separability, as seen by differentiating a separable minimal polynomial in each field factor. Compute it without identifying the factors by solving the linear Leibniz equations on products of basis elements with differentiated structure constants. Solve over $K$ for the common kernel on $W$, clearing rational denominators. Constants are in the kernel. Conversely, if all derivatives of $a$ vanish, so do those of the coefficients of its characteristic polynomial, by extending to a separable splitting field and differentiating its conjugates. A reduced rational fraction of numerator and denominator degrees below $p$ with all derivatives zero is constant. Indeed coprimality implies each polynomial divides each of its own partial derivatives, forcing those derivatives to be zero, and the degree bound then forces constant polynomials. Cayley–Hamilton gives $a\in C$.

## 4. The final test

In a field factor $L$ of $S$, the algebraic constants form a finite field $K_L$. The factors above $L$ after extension to $\bar K(t)$ correspond to embeddings of $K_L$ into $\bar K$. Indeed $L$ is linearly disjoint over $K_L$ from each finite constant extension since that extension is Galois with trivial intersection over $K_L$. Passing to the union gives the assertion. Frobenius permutes these embeddings transitively. A fixed label occurs precisely when $K_L=K$.

In the computed product $C$ take the quotient by the ideal generated by $a^q-a$ on a $K$-basis of $C$. This quotient is nonzero precisely when a factor is $K$, since the map is $K$-linear and every nonzero element of a field generates its unit ideal. Multiplication tables over $K$ suffice, and powering here takes $O(\log q)$ multiplications. Accept if any maximum-cardinality coordinate choice passes. This completes the lemma.
