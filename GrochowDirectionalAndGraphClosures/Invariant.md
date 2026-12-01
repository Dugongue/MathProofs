# A separating invariant for the full fixed-slice action

Fix \(m\). There is a deterministic polynomial-bit-time algorithm which, on a pair \(X,Y\in\mathbb Q(i)^{n\times n\times m}\), either reports that their complex orbit closures under

\[
G=\mathrm{SL}_n(\mathbb C)\times\mathrm{SL}_n(\mathbb C)\times\mathrm{SL}_m(\mathbb C)
\]

intersect, or outputs an arithmetic circuit over \(\mathbb Q(i)\) for a polynomial \(G\)-invariant \(P\) with \(P(X)\ne P(Y)\). Its degree, circuit size and constant bit lengths are polynomial for fixed \(m\). The circuit computes an invariant on the entire tensor space, including inputs with nonclosed orbits. The proof uses the bounded Laurent representatives in [Directional.md](Directional.md) and the finite-jet decision method of the [fixed-slice orbit-closure proof](https://github.com/Dugongue/MathProofs/blob/bba4cd5/TensorIsomorphismFrontiers/OrbitClosure.md).

## Uniform degree witnesses for testing a parameter sample

Write \(H=\mathrm{SL}_n^2\), \(K=\mathrm{SL}_m\), and \(Q=V/\!/H\). Consider a sampled pair of Laurent arcs in the left-right quotient comparison. We first establish a polynomial bound \(D\) on the degree in tensor entries of every witness used to exclude unsuccessful samples. This bound is independent of the exponents of the arcs.

For two unequal regular quotient limits, obtain actual matrix tuples representing the two points over their common sampled number field using the Laurent representative algorithm. If one quotient point is zero, a nonzero blowup determinant at the other point suffices. If both are nonzero, use §1 of the fixed-slice proof on the block sum of the two constant tuples. Choose two consecutive common nonvanishing blowup sizes \(2n+2,2n+3\), with coefficient entries from the bounded integer range of that construction. For each chart, either the determinant values differ or they agree and are nonzero. In the latter case compare the simultaneous-conjugation chart tuples of \(n\times n\) blocks using paired word spans. A different trace is witnessed by an actual word of length at most \(2n^2\), because the paired algebra has dimension at most \(2n^2\). In characteristic zero, equality of all word traces implies equality of all conjugation invariants, by Newton identities and the matrix-invariant theorem. If both charts agree, the consecutive-power argument of the fixed-slice proof gives equality of the left-right quotient points. Thus one of the two charts produces either a blowup determinant or a trace word in the adjugate chart separating the points. Its degree is at most \(2n^3(2n+3)\). The certificate is defined using bounded integer matrix entries and an actual short word, so it has polynomial circuit size and coefficients of polynomial bit description independent of the sampled field. [Matrix invariant and adjugate chart comparison](https://arxiv.org/html/1801.02043)

For an arc with a pole, let \(a<0\) be the integer such that all blowup determinants of size \(d\) have valuation at least \(da\), with equality for at least one explicitly obtainable blowup, as computed by the adjacent convolution ranks. Substitute \(t=s^n\) and replace every slice \(X_i(s^n)\) by \(s^{-a}X_i(s^n)\). A blowup determinant of size \(d\) is homogeneous of degree \(dn\), so every such determinant on the new arc has nonnegative valuation, and one has valuation zero. Hence the new arc has a nonzero regular quotient limit. Obtain its matrix representative by the same Laurent representative algorithm. A blowup of size \(n+2\) at that constant tuple gives a nonzero determinant value there, with explicit bounded integer \(T_i\). This determinant is nonzero at the new limit, so its valuation on the original arc was \(da<0\). It is therefore an explicit pole witness of degree \(n(n+2)\). The adjusted Laurent interval has polynomial length in the magnitudes of the original exponents, keeping the bit bound.

In the rest of the algorithm use \(D=2n^3(2n+3)\). The two cases above give a sampled-point test and whenever it fails a witness of degree at most \(D\). The refinements use the vanishing of a negative Laurent coefficient in the pole case and equality of the constant coefficients in the unequal regular case. Their coefficients lie in \(\mathbb Q(i)\), even though the samples and matrix representatives may have been computed in a number field.

## Preserve the two full orbit closures in a polynomial-dimensional representation

In the original fixed-slice loop enumerate a weight box large enough to realize the sign patterns for all torus characters with coordinate magnitudes at most \(\max(mn^4,D)\). The box is polynomial for fixed \(m\), by the bounded-weight argument in the fixed-slice proof. The first bound permits the original \(H\)-quotient search. The additional bound will be used for a representation whose coordinates are constructed below. Run the refinement with the uniform degree witnesses just proved. If an orbit intersection is found, return that answer. Otherwise collect the witness invariants \(f_1,\ldots,f_s\) used in the infeasible systems for all pairs of weights. There are polynomially many, by the refinement dimension bound.

Let \(\mathcal P_D\) be the space of polynomials of total degree at most \(D\) in the \(m^2\) entries of a matrix \(R\). Define a map to \(W=(\mathcal P_D)^s\) by

\[
\Phi(Z)_j(R)=f_j(R\cdot Z).
\]

Here \(R\) acts linearly on the slice position even for singular \(R\). The coefficients in \(R\) are polynomial in the entries of \(Z\). They are \(H\)-invariants because the two actions commute. The map is \(K\)-equivariant for the linear action on each component \(F(R)\mapsto F(Rk)\) of \(k\in K\). In the monomial basis of \(\mathcal P_D\) the dimension of \(W\) is polynomial for fixed \(m\), and the entries of this linear action are polynomials of degree at most \(D\) in \(k\).

The \(K\)-orbit closures of \(\Phi(X)\) and \(\Phi(Y)\) are disjoint. Suppose they met. Relative Hilbert–Mumford in \(W\) would supply two diagonal degenerations, after initial constant changes and a final constant change on one side, with equal regular limits. All torus weights on \(W\) have coordinates of magnitude at most \(D\): right multiplication by a diagonal matrix scales the columns of \(R\), and each monomial has degree at most \(D\). Therefore the weight box used in the earlier run contains a pair producing those same limits. For this pair and its three constant changes, evaluate the \(j\)-th polynomial component of \(W\) at \(R=I\). Every \(f_j\) is then regular along both arcs and has the same constant coefficient there. It follows that these parameter values satisfy every equation in the recorded infeasible system for this pair of weights, a contradiction. The degree bound on the witnesses was fixed before the box was chosen, so the later formation of \(W\) cannot enlarge the needed character bound.

## Find a scalar separating invariant by linear algebra on the slice group

Let \(B\) be a polynomial upper bound for the generating degrees of \(\mathbb C[W]^K\). For example, Derksen's bounds give

\[
\sigma\le mD^{m^2-1},\qquad
B=\max\!\left(2,\left\lceil\tfrac38\dim(W)\bigl(mD^{m^2-1}\bigr)^2\right\rceil\right).
\]

The group is the hypersurface \(\det(R)=1\) in \(m^2\) variables, its dimension is \(m^2-1\), and the action matrix entries have degree at most \(D\). The action on \(W\) is faithful since the list of witnesses is nonempty on a negative run and linear coordinate functions occur in each copy of \(\mathcal P_D\). These are the parameters of the null-cone degree bound \(\sigma\). The invariant ring has dimension at most \(\dim W\). Thus some invariant of degree at most \(B\) separates the two compressed points. [Derksen, Theorem 1.1 and Proposition 1.2](https://doi.org/10.1090/S0002-9939-00-05698-7)

Use the degree filtration of \(\mathbb Q(i)[K]=\mathbb Q(i)[R]/(\det R-1)\), represented by polynomial residues of degree at most \(DB\). A degree-compatible leading monomial for \(\det R-1\) and ordinary division give an explicit basis. Its dimension is polynomial since there are \(m^2\) variables. Right translation preserves this filtered space. Compute the unique invariant linear functional \(\Lambda\) on it with \(\Lambda(1)=1\). It exists because the representation is completely reducible in characteristic zero and its right-translation invariants are exactly the constant functions. The functional is computable by linear equations over \(\mathbb Q(i)\): require invariance under the maps \(R\mapsto R(I+E_{ab})\) for every \(a\ne b\). This implies invariance for the integer powers \(R\mapsto R(I+jE_{ab})\). Since translated functions have polynomial dependence on \(j\), it implies invariance for all complex values of \(j\). These elementary one-parameter groups generate \(K\). The same definition for \(m=1\) just evaluates the only group element.

Put \(x=\Phi(X),y=\Phi(Y)\). For every coordinate \(w_j\) of \(W\) form the paired functions

\[
\bigl(w_j(R\cdot x),\, w_j(R\cdot y)\bigr)
\]

in the filtered coordinate algebra. Beginning with \((1,1)\), multiply the cumulative span by these coordinate pairs, one degree step at a time through \(B\). Retain an actual monomial for each independent vector added. This builds a basis of the paired orbit pullbacks of all monomials \(M\) of degree at most \(B\) in the coordinates of \(W\), using a polynomial-dimensional ambient space throughout. Evaluate \(\Lambda\) on each side of each basis vector and subtract. Some basis monomial gives a nonzero difference: if all differences were zero, the same would hold for the paired pullback of every polynomial of degree at most \(B\). In particular it would hold for a separating invariant of such degree, whose two orbit pullbacks are the unequal constant functions given by its values at \(x,y\).

Output the polynomial

\[
P(Z)=\Lambda_R\bigl(M(R\cdot\Phi(Z))\bigr)
\]

for a basis monomial with nonzero difference. This is invariant under the full group. For \(H\) use the invariance of all coefficients of \(\Phi\). For \(K\) use its equivariance and right-translation invariance of \(\Lambda\). Its evaluations at \(X,Y\) differ by construction.

## Circuit size and bit cost

Every \(f_j\) has a polynomial-size circuit built from determinant and adjugate polynomials and an explicit word of polynomial length. To compute all coefficients in \(R\) of \(f_j(R\cdot Z)\) in a circuit, interpolate at a rational grid of degree \(D\) in the fixed set of \(m^2\) variables. The required coefficient maps are fixed rational linear combinations of the evaluations. Next view \(\Lambda\) as a linear functional on ordinary polynomials of degree at most \(DB\) by residue reduction. Interpolation on a grid in the same \(m^2\) variables expresses that functional as a linear combination of evaluations on the grid. Thus the last formula gives a circuit using polynomially many evaluations of the monomial and of the coefficient functions of \(\Phi\). All interpolation systems have polynomial dimension and rational entries of polynomial bit length. Exact linear algebra gives their solution constants with polynomial bit bounds.

The paired pullback basis is computed using only bounded-length products of polynomials of polynomial degree and bit size in a fixed number of variables. Residue reduction by the fixed polynomial \(\det R-1\) and linear algebra preserve polynomial bit bounds on those products and dependence tests. The arithmetic circuit degree is at most \(DB\). This completes the deterministic full-group separation algorithm.
