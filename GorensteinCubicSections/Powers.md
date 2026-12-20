# One algebra, every order of simultaneous powers

Let $A$ be a commutative associative unital algebra of length $L$ over a characteristic-zero field. For $r\ge2$ consider the vector-valued homogeneous form

$$
F_r(x)=x^r\in A.
$$

A simultaneous decomposition of length $s$ is $\sum_{j=1}^s a_j\ell_j(x)^r$, with $a_j\in A$ and linear forms $\ell_j$. Thus all $L$ output coordinates use one list of powers. Its polarization is the $r$-input product tensor.

**Theorem.** The following tests are equivalent for each $r$.

* The algebra has a split formal smoothing.
* $F_r$ admits a split formal approximation of length $L$ by simultaneous powers.
* The polarized product admits a split formal approximation by $L$ unrestricted simple tensors.

Here approximation means a sum over the Laurent series field whose coefficients as a tensor are regular with the required special value. The same equivalences hold for ordinary complex border rank and for real Euclidean split limits, using the corresponding meaning throughout. The threshold $L$ is minimal because fixing all but one input at the unit gives the identity.

In split coordinates $F_r$ is the list of coordinate powers, which proves the forward implication. Polarization gives unrestricted simple tensors. Contract $r-2$ inputs at the unit to obtain a length-$L$ approximation to multiplication. Write the approximating tensor as a family of matrices $T(x)$, with $e$ the fixed original unit. Then $T(e)$ is invertible over the power series ring. In a length-$L$ presentation this forces the output vectors and second-factor covectors to be bases and the first covectors nonzero at $e$ over the fraction field. Thus

$$
D(x)=T(e)^{-1}T(x),\qquad P(x)=D(x)e
$$

give diagonal operators in the second covector coordinates and a linear map $P$ reducing to the identity. The operators fill the diagonal algebra since $P$ is invertible. Transport its product by evaluation at $e$. The resulting table $D(P^{-1}x)y$ is regular with the desired reduction and is generically split. The same proof uses continuity and open invertibility for numerical limits.

## Exact preservation of the section ideal

For each family in [Sections](Sections.md) the map to $F_r$ is still affine-linear for every fixed $r$, since on writing $x=\alpha e+v$ with $v$ in the radical,

$$
x^r=\alpha^r e+r\alpha^{r-1}v+\binom r2\alpha^{r-2}v^2 .
$$

It remains injective by contraction. The prescribed ideal of the section is unchanged for both the reduced simultaneous border locus and the unrestricted rank-$L$ border locus of polarized tensors.

Indeed the polynomial map from arbitrary products to their iterated products, with fixed parenthesization and symmetrization in the inputs, sends split products to simultaneous powers of length $L$. Therefore every equation of either target pulls back into the smoothability ideal. Conversely near any family point contract at $e$ and apply the rational reconstruction above. This is regular on the open subset where the two inverses exist. It sends actual length-$L$ sums in that open subset to split products, hence their reduced closure there into the reduced smoothability locus. Its composite on the given algebras is the identity. Pulling back local equations gives the reverse ideal inclusion after localization. At points outside the locus the ideals are both locally the unit ideal by the equivalence. This proves global equality by localization.

Consequently every fixed order inherits the contact and degree bounds as well as the field-extension tests. Here increasing the order means taking more inputs in the same algebra. No assertion about cancellation of tensor products of algebras is needed.

For comparison, if $A$ has a functional $\lambda$ with $\lambda(xy)$ nondegenerate, the single form $\lambda(x^r)$ for $r\ge3$ suffices over $\mathbb C$. In split coordinates it is a weighted sum of powers. Conversely, polarize and contract to three inputs at the unit, then identify the last dual factor with $A$ by that pairing. This recovers multiplication. The constructed algebras generally lack such a pairing because their socle has dimension greater than one. Thus the results for lists of forms leave the single fully specified cubic question open.