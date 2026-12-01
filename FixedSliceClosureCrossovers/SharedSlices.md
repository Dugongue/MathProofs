# Simultaneous orbit closures with a shared slice action

Fix a positive integer \(m\). The input is two ordered lists of Gaussian-rational matrix tuples

\[
X=(X^{(1)},\ldots,X^{(a)}),\qquad
Y=(Y^{(1)},\ldots,Y^{(a)}),\qquad
X^{(j)},Y^{(j)}\in \operatorname{Mat}_{n_j,n_j}(\mathbb Q(i))^m .
\]

Both the number of components and their side lengths are unrestricted. Take a separate left-right special-linear action on each component and one \(\mathrm{SL}_m(\mathbb C)\) acting on the slice position of every component simultaneously.

**Theorem.** Intersection of the two joint orbit closures for this action is decidable in deterministic polynomial bit time.

The algorithm also works for a fixed product \(K=\prod_\ell \mathrm{SL}_{d_\ell}(\mathbb C)\) acting on the slice position in component \(j\) by a specified representation \(\rho_j:K\to\mathrm{GL}_{m_j}(\mathbb C)\). Here the \(m_j\) may grow. Require the entries of each \(\rho_j\) to be given as explicit dense Gaussian-rational polynomials in the group matrix coordinates, with degree bounded polynomially in the input length. The dimensions \(d_\ell\) and number of factors are fixed. The left-right actions are still independent, and the group element of \(K\) is shared by all components. This covers, for example, different explicit symmetric powers of a fixed slice action on different components.

The proof uses the prescribed-size rank witnesses, quotient-arc tests, and finite refinement argument of the fixed-slice algorithm. [Fixed-slice orbit-closure algorithm, §§1–4](https://github.com/Dugongue/MathProofs/blob/bba4cd5018dd35452c56e414a7f0dcc5bf19f694/TensorIsomorphismFrontiers/OrbitClosure.md)

## A product quotient with one group acting

Write \(H_j=\mathrm{SL}_{n_j}\times\mathrm{SL}_{n_j}\) and \(Q_j=V_j/\!/H_j\) for the left-right affine quotient of the \(j\)-th tuple space. Taking the quotient by the product of the independently acting groups gives \(\prod_j Q_j\). The full orbit closures intersect exactly when the two projected points have intersecting \(K\)-orbit closures there, since

\[
\mathbb C\!\left[\prod_j V_j\right]^{(\prod_j H_j)\times K}
=\mathbb C\!\left[\prod_j Q_j\right]^K .
\]

For each factor use the space of all \(H_j\)-invariants of degree at most \(\beta_j=m_j n_j^4\). This space is stable under invertible slice changes, and its evaluation coordinates embed \(Q_j\) as a closed equivariant subvariety since those invariants generate its coordinate ring. The direct sum of these spaces gives such an embedding for the product quotient. Its coordinates will only be used to justify degree and weight bounds.

In the common \(\mathrm{SL}_m\) case all the torus weights of the resulting product embedding have representatives with each coordinate bounded in absolute value by \(\max_j\beta_j\). For the general representations take \(D_j\) to be the largest degree of an entry of \(\rho_j\). Restricting an entry to the diagonal torus gives a Laurent polynomial whose exponents in the diagonal coordinates have magnitude at most \(D_j\), using independent coordinates after eliminating one diagonal entry per special-linear factor. In the polynomial action on homogeneous degree at most \(\beta_j\), the exponent bound is at most \(D_j\beta_j\). One can read this bound using evaluation and the dual of the induced action, since the weights of the dual have opposite signs. Thus the whole product embedding still has a polynomial weight bound with a fixed number of weight coordinates.

## One shared pair of arcs

Use relative Hilbert–Mumford on the product quotient to reach the unique closed orbit in each projected orbit closure. A common diagonal one-parameter subgroup acts on all components of a given input. Its limits in the embedding are controlled by the signs of its pairings with the bounded torus weights. As in the fixed-slice algorithm, for each sign pattern replace the subgroup weights by an integer vector of polynomial size with the same signs. This follows from the rational polyhedron of the corresponding sign conditions and a vertex with bounded fixed-size determinants. Enumerate the resulting polynomial box of weight vectors. Include one sum-zero condition per special-linear factor.

Fix a pair of such diagonal subgroups \(\lambda,\mu\). One seeks \(g,h,u\in K\), the same three parameters for the entire list, such that in every component the arcs

\[
\rho_j(\lambda(t)g)\cdot X^{(j)},\qquad
\rho_j(u\mu(t)h)\cdot Y^{(j)}
\]

have regular and equal limits in \(Q_j\). Necessity follows because the two closed orbits in the product agree, so the same final rotation \(u\) aligns every component. Sufficiency follows because the common limit in the product belongs to both projected orbit closures. The Laurent exponents of the actual matrix tuple arcs are polynomially bounded by the weights and the degrees of the supplied representations.

## Joint refinement

Start with the equations saying \(g,h,u\in K\), with a fixed number of unknown matrix coordinates. Use the fixed-dimensional algebraic sampling procedure of the original proof to find a candidate over an explicit number field, or certify infeasibility. At such a sample, test the component arc pairs separately. Check quotient regularity with the two convolution ranks. For a pair with regular limits, use the two coprime determinant charts and the induced trace-word computation to compare them. Each component can use its own polynomial prescribed blowup bound. The size, coefficient bounds, and Laurent degrees are polynomial uniformly in the whole list length.

Accept if all components pass. If a component fails, its separator gives either a negative Laurent coefficient or a difference of constant coefficients. Append the equation that this coefficient vanishes after the symbolic substitutions in that component. Every feasible joint solution satisfies the appended equation, and the current sample violates it. Therefore every appended polynomial is linearly independent of the previously appended polynomials over \(\mathbb Q(i)\).

There is one polynomial upper bound on degree and coefficient bit length for all these polynomials. The original bounds for the jet dimensions and for witness invariants remain polynomial here. The supplied representation polynomials are of polynomial degree in a fixed number of variables, so substitution and Laurent coefficient extraction preserve these bounds. The number of independent equations is bounded by the dimension of this polynomial space, which is polynomial because the parameter count is fixed. Hence each weight pair terminates in polynomial time. Trying all weight pairs yields the theorem.

Shared comparison can distinguish lists whose componentwise closures all intersect. For example, take \(m=2\), two components with \(n_j=1\), and the ordered vectors \((e_1,e_2)\) and \((e_1,2e_2)\) in the two lists. Each corresponding component pair has the same \(\mathrm{SL}_2\)-orbit. The determinant of the two vectors is invariant under the shared action and has values one and two, so the joint orbit closures are disjoint.
