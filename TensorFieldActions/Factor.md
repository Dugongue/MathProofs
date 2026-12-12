# Tensor comparison from a restricted image of one extension-field label

**Research draft.** Fix $k=\mathbb F_q$ and $L\ge1$. Let $T,B:k^n\to M_n(k)$ be matrix pencils. Extend scalars to $E=\mathbb F_{q^d}$, presented explicitly. Given $v\in E^n$ whose coordinates span $E$ over $k$, and an $E$-subspace $U\le E^n$ of dimension at most $L$ on the target side, consider all invertible ground triples with
$$
                P T(x)=B(fx)Q,\qquad f(v)\in U .
$$

**Theorem.** There is a constant $d_0=d_0(q)$ and a deterministic polynomial-time test and listing algorithm for $d_0\le d\le n$. Upon source acceptance the list is exact for every target and every $U$. A uniform source passes simultaneously in every presentation, for every such $d,v$, except with probability at most $q^{-4n}$ for large $n$. Including all declined sources, exact listing takes polynomial mean bit time and polynomial working space with the maximum over presentations, constraints and targets inside the expectation.

For example, suppose a constraint on $f$ is to intertwine two given ground operators. If some source eigenvalue has degree $d\ge d_0$ and geometric multiplicity at most $L$, take $v$ to be any nonzero eigenvector over $E$, and $U$ the corresponding eigenspace on the target. Incompatible multiplicities rule out a match. The conjugate eigenvectors are independent because their eigenvalues are distinct, so the coordinates of $v$ span $E$. Check the entire operator constraint on the final list. The chosen primary component may be a proper summand and need not be semisimple. The comparison presupposes the operators and makes no distributional assertion about obtaining them. The eigenvalue can also be found by fixed-characteristic polynomial factorization. For example, take the square-free part by differentiation, gcds and recursive extraction of prime-characteristic roots, then split by a basis of the Frobenius-fixed subspace over $k$ as in [the simple-root algorithm, §3](Repeated.md). For irreducible factors of higher degree the fixed subspace still gives one independent constant per factor by the Chinese remainder theorem.

Another application is to two supplied ground label subspaces of the same fixed dimension $d\ge d_0$, requiring that one be sent onto the other. For a basis $x_1,\ldots,x_d$ of the first and a ground basis $\theta_1,\ldots,\theta_d$ of $E$, take $v=\sum_i\theta_i x_i$ and let $U$ be the scalar extension of the second. This is exactly the required condition for invertible ground $f$.

## 1. Extending a prescribed map on a large enough subspace

Write $F$ for entrywise $q$-power. The condition on $v$ means that the labels $v,Fv,\ldots,F^{d-1}v$ are independent over $E$, by the Moore determinant. Their span is the scalar extension of a $d$-space $D$ over $k$, explicitly obtained by expanding $v$ in a ground basis of $E$. Thus prescribing $f(v)=u$ determines $f|_D$ whenever a ground solution exists.

Consider the algebra of pairs $(R,S)$ over $k$ satisfying
$$
                      R T(x)=T(x) S\qquad(x\in D).
$$
We show that for all $D$ of dimension at least 20, at least one projection of this algebra consists only of scalars, with failure probability $q^{-\Omega(n)}$. The choice of projection may depend on $D$. It suffices to prove this for dimension exactly $c=20$, since enlarging $D$ only decreases the algebra.

Except with probability $q^{-\Omega(n)}$ there is no common inclusion $T(D)A\subseteq C$ with both spaces of the same dimension $4\le s\le n-4$. The probability is at most
$$
             16 q^{cn}\sum_{s=4}^{n-4} q^{-(c-2)s(n-s)}
$$
by counting bases for $D$, the two Grassmannians, and the $c$ independent uniform slices at a fixed basis. Thus for every polynomial in $(R,S)$ both component ranks are at most three or both at least $n-3$, by taking images or kernels as in [the small-rank endomorphism lemma, §2](Repeated.md). The same argument there by primary projections and powers gives a common scalar subtracted with both residual ranks at most three, unless the two dominant summands support a compatible field of degree $e>1$. The field count there with $c$ independent ground matrices gives an upper bound $q^{-(c-2)n^2/2+O_c(n)}$ after even the $q^{cn}$ choices. All these arguments apply over the ground field since the complementary dimensions are at most three.

If the residual second component has rank $a\ge2$, its image is mapped into the image of the first, of dimension $b\le3$, by every slice. The probability for some $D$ and these spaces is bounded by
$$
                 \sum_{a=2}^3\sum_{b=0}^3
                         q^{cn+(a+b)n-ca(n-b)}=q^{-\Omega(n)} .
$$
Use transposes to get the other bound as well. Thus both residual ranks are at most one.

Finally there is no $(c-1)$-dimensional label space whose slices have both a common nonzero left kernel vector and a common nonzero right kernel vector, with failure probability at most
$$
                    q^{(c-1)n+2n-(c-1)(2n-1)} .
$$
A residual pair with both components nonzero would have the form $(u w^{\mathsf t}, y z^{\mathsf t})$. The relation says that $w^{\mathsf t}T(x)=\lambda(x) z^{\mathsf t}$ and $T(x)y=\lambda(x)u$ with the same linear functional $\lambda$ on $D$, contradicting the last exclusion on $\ker\lambda$. Nor can one residual pair have just the first component nonzero and another just the second, by adding them. This proves the assertion for $c$-spaces and hence for every $d\ge c$.

Require also that the full pencil has only equal scalar endomorphisms in every orientation, except with probability $q^{-\Omega(n^2)}$ by the [eigenvalue-defect bound, §1](Repeated.md). All asserted algebra projection and full endomorphism tests for the given $D$ are linear algebra.

Given $u$, solve on $D$ the linear equations for $P,Q$ with $f|_D$ prescribed. If there is any invertible pair then composition with its inverse identifies the solution space with the endomorphism algebra just tested. The projection on the scalar side must therefore be a line spanned by an invertible matrix. Reject otherwise. For each nonzero value on that line, the full tensor with one mode map prescribed is again a linear problem in the other two maps after reorienting. For instance, with $P$ given write $P T(x)Q^{-1}=B(fx)$, linear in $Q^{-1}, f$. With $Q$ given use the original equation in $P,f$. By the full endomorphism tests such a space containing an invertible solution is a line. Check its nonzero values for invertibility and verify all equations including $f(v)=u$. This gives exact polynomial-time completion for every candidate.

## 2. Finding the restricted label image

Take $d_0\ge20$ sufficiently large for the [consecutive Frobenius block estimate](SingerFast.md). We use that estimate in the following form. Except with probability $q^{-\Omega_q(n^2)}$ uniformly over these $d,v$, the pairs intertwining
$$
                    T(F^iv),\qquad 1\le i\le4,
$$
over $E$ differ from a common scalar pair by matrices of ranks at most $K=\lfloor n/40\rfloor$. Shifting the block indices by one preserves the estimate by Frobenius.

We also need that all nonzero $x\in E^n$ have $\operatorname{rank}T(x)>2K$. For a fixed $x$ with coordinates spanning an $r$-space over $k$, the entries of $T(x)$ are independent uniform elements of that space. If the rank is at most $2K$, some $2K$ rows span all others. Conditional on the selected rows, each further row falls in their span with probability at most $q^{-r(n-2K)}$ by pivot coordinates. Counting $x$ by a basis of its coordinate space and its coefficients gives a simultaneous failure bound of
$$
             \sum_{d=d_0}^n\sum_{r=1}^d
             q^{r(d+n)}\binom n{2K} q^{-r(n-2K)^2}
                             =q^{-\Omega(n^2)} .
$$
Both rank conditions are preserved by the ground changes of basis when taken over all $v$.

Use the matrix $\mathcal M_{T,B}(u)$ for the linear map on pairs $(P,Q)$ over $E$ with five matrix components
$$
                       P T(F^iv)- B(F^iu)Q,\qquad 0\le i\le4 .
$$
Set $A=\mathcal M_{T,T}(v)$, $r=\operatorname{rank}A$. In addition to the tests in §1 require
$$
                    (-T(\Delta),0,0,0,0)\in\operatorname{im} A
                             \quad\Longrightarrow\quad\Delta=0
                         \qquad(\Delta\in E^n) .
$$
This linear test succeeds under the rank conditions. Indeed a pair producing that image intertwines all four positive-index slices, so its first component of output has rank at most $2K$ after subtracting a common scalar pair.

At a genuine solution $u_0=f(v)$, with pair $P_0,Q_0$, the matrix $\mathcal M_{T,B}(u_0)$ has rank $r$ by substituting $(P,Q)=(P_0 R,Q_0 S)$ and multiplying outputs on the left by $P_0^{-1}$. In these coordinates its derivative in an arbitrary direction $\Delta$ evaluated on the solution pair is
$$
                         (-T(f^{-1}\Delta),0,0,0,0)
$$
since all positive powers of Frobenius have zero derivative. The source test forces this variation to lie outside the image for every nonzero $\Delta$. In particular, parameterizing $u$ by coordinates on $U$, the differentials of the order-$(r+1)$ minors span the entire cotangent space at every genuine solution, by [the rank differential criterion, §5](Repeated.md).

There are at most $L$ variables and the entries have degree at most $q^4$. The [Vandermonde charts and simple-root procedure, §§3,6](Repeated.md) therefore produce a polynomial list containing every genuine candidate $u$. If the field has too few elements for the required grids, its size is bounded by a fixed polynomial in $n$, so enumerate $U$ directly. The zero subspace gives no invertible solution. Deduplicate candidate labels and apply §1 to each. Since a ground solution has only one $u$, this lists without repetitions and completes the proof.

The argument also permits an affine translate of $U$ by the same parameterization, testing the sole point directly in dimension zero. In particular one can prescribe all but a bounded number of extension-field coordinates of the image, in any basis.

## 3. Accounting for exceptions

With $c=20$ the leading costs from §1 have respective exponents bounded by $-52n+O(\log n)$, $-15n+O(1)$ and $-17n+O(1)$, besides the terms $q^{-\Omega(n^2)}$. Thus all sufficiently large $n$ have probability at most $q^{-4n}$ of any decline. All bounds control the union over supplied constraints and presentations. Bounded dimensions can use exhaustive search.

On decline call the [deterministic ordinary-tensor completion, §4](../TensorSpaceAndWidth/LowSpaceSearch.md), listing unrestricted maps and retaining precisely those meeting the supplied constraint. Its polynomial-space scan costs $q^{n+o(n)}$ and therefore contributes at most $q^{-3n+o(n)}$ in mean. The final simultaneous endomorphism search has negligible unconditional mean even when the scan is called on every input, by that same proof. Testing the extra constraint only contributes a polynomial factor. This proves the total mean assertion.
