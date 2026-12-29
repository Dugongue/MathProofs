# Recovering all transporters while fixing the zeta function

Use [equation (1) of the plane construction](planes.md) with $P=p$. Fix the scheme presentation, the auxiliary coefficients and the tensor format. We work over the prime field unless specified. Scheme coefficients may also be taken over an arbitrary field of characteristic $p$, with the finite point assertions interpreted over finite fields of definition.

## 1. Lifting comparisons

Use the [comparison construction](comparison.md) with descent. Write $n_0=\dim E$. Choose a finite set of labels with a linear surjection $\mu:\mathbb F_p^b\to E$ such that preferred comparison lifts act by permutations on the labels, compatibly with identities and composition. For example take all vectors of $E$ as labels and send their basis elements to the vectors. No test of isomorphism is used to choose these labels. Put
$$
                         J(y)=P_T(\mu y).
$$
Apply the same permutation to each row of all four special blocks. The dot products, coordinate powers, coordinatewise products and elementary symmetric functions in the plane construction are preserved. The two terms involving $J$ transform exactly. This gives an ambient isomorphism of determinant one, since the permutation is repeated twelve times. On the prescribed plane scheme it induces the identity, as it preserves the full $A,B$ spaces and fixes $U,C$. These lifts respect composition.

## 2. Separating the comparison tensor intrinsically

Take full polarization and divide by the radical. It is an orthogonal direct sum of $S_T$ on $\mu y_2$ and a remaining tensor. Indeed every other occurrence of $y_2$ is in a Frobenius term, killed by polarization. Surjectivity and zero radical of $S_T$ give the stated quotient. In particular the negative copy on $x_2$ belongs to the remaining tensor. We force that remaining tensor to have no nonzero orthogonal summand of dimension at most $n_0$.

Write $D$ for the set of distinguished middle coordinates consisting of $I$ and all $D_{ij},D_*,D_0,D_1$. Besides the two safeguards in the plane construction make the following reservations. Choose $n_0+1$ different initial positions $l_u$ and a further initial position $k_0$, all outside the Hessian lists and the initial monomials used for the first safeguard. For every $i\in D$ choose $n_0+1$ distinct tail indices $b(i,t)$, disjoint between the lists. In $G_{b(i,t)}$ prescribe the coefficient of
$$
                    C_j C_{l_u} C_{k_0}^{p-2}
$$
for every $j,u$ to be $\delta_{ij}\delta_{tu}$. Repeated prescriptions of a coincident monomial are compatible since any nonzero one has a unique middle coordinate. Nonzero prescriptions are allowed by triangularity. This removes at most $O(|D|s(n_0+1)^2)$ potential free terms and is compatible with both safeguards.

Let $v$ lift a vector of a putative such small summand of the remainder. Each bilinear contraction with $v$ and $p-2$ further fixed vectors has rank at most $n_0$, since it factors through that summand in both free arguments. Testing on the two initial Hessian lists, with $p-2$ copies of the sum of the third list's unit vectors, gives $(p-2)!\,E(v_z)$ in the notation of the plane proof. Thus $v_z$ vanishes outside the initial indices. Testing on the tail $z_{b(i,t)}$ and $C_{l_u}$ axes, with $p-2$ copies of the $C_{k_0}$ axis, gives a diagonal matrix with diagonal $(p-2)!\,C_i(v)$. Hence all distinguished coordinates vanish on the summand. These same tests apply to radical vectors.

When $p=2$, test $v$ against $D_{3j}$ and any vector of the row $x_3$. The value is $A_j(v)$ paired with that vector. By orthogonality one may project the $D_{3j}$ argument into the small summand. The result is zero since all its distinguished coordinates vanish, and $x_3$ occurs in no other surviving term except terms with a distinguished coordinate. Thus every $A_j(v)=0$ in this case.

For every $p$, test $v$ with $p-1$ copies of $D_{2j}$ and a vector of $A_j$. This reads $(p-1)!\,x_2(v)$ paired with the vector. Project all $D_{2j}$ arguments to the small summand. The terms with a distinguished coordinate vanish. For $p=2$ the term $x_1 A_2 A_3$ summed by coordinates also vanishes by the preceding $A$ test on both summand arguments. For $p>2$ it carries a distinguished factor. Therefore $x_2(v)=0$.

Now the full restriction of the remainder to the summand is zero. Every possible term contains a noninitial $z$, a distinguished coordinate, or $x_2$, except for the cubic term just treated and terms with zero polarization. A nonzero orthogonal direct summand of a radical-free tensor cannot have zero restriction. This proves the assertion.

By the centroid argument of [the comparison note](comparison.md), the full small part is exactly the one comparison tensor. Every abstract isomorphism over any extension field therefore gives a similarity $h$ of multiplier $c$ with
$$
                         (\mu y_2)\circ g=h(\mu y_2).
$$
Here $g$ is an ambient representative with $F_{T'}\circ g=cF_T$ and we have suppressed $\mu$ in the subscript of $F$. The reconstruction decodes a comparison over the original finite field, even after geometric extension. Conversely Section 1 lifts every such comparison. The decoder and section respect composition. In the given coordinates reading $h$ only needs a linear section of $\mu$.

## 3. The other copy and the common kernel

There is a useful way to recover the second copy even though its polarization interacts with the rest. The map $r\mapsto \partial_r F_T$ is injective. Otherwise fewer than the ambient number of homogeneous positive-degree partials would have no common projective zero by smoothness and Euler's identity, contrary to the height bound.

Write $Y=\mu y_2$, $X=\mu x_2$. For a column $\ell$ let $r(\ell)$ be supported on $B_2$ with value $\mu^t\ell$. In $F_T(v+t r(\ell))$ the coefficients of $t,t^p$ are
$$
                      \ell^tY(v)^{[p]},\qquad
                      (\ell^{[p]})^t X(v).
$$
Here $\mu$ is defined over the prime field. Uniqueness by the first coefficient implies
$$
             g r(\ell)=r\big(c(h^{[p]})^{-t}\ell\big).
$$
Comparing the second coefficients gives
$$
                           X\circ g=c^{1-p} h^{[p^2]} X .             \tag{2}
$$
This argument does not require that the matrix $g$ be rational over the prime field.

Suppose now $g$ is an automorphism whose decoded map is the identity. For $\Delta=P_{T'}-P_T$, [equation (1) of the comparison note](comparison.md) gives $\Delta(hY)=c\Delta(Y)$. This polynomial has coefficients in $\mathbb F_p$, so the scalar for the second copy in (2) is
$$
                     c^{(1-p)(p+1)}c^{p^2}=c .
$$
The equation difference is $\Delta(Y)-\Delta(X)$. Hence the same projective matrix preserves every member of the format with multiplier $c$. The decoded map is still the identity, since all slot projections and normalizing scalar coordinates are fixed across the format. Thus the kernel $N$ is literally independent of the input tensor, as a subgroup of the ambient projective group. It can depend on the scheme, auxiliary choices, format and field of comparison.

Let $K$ be the original finite tensor field. For any comparison field $L$ extending the base (no embedding of $K$ is needed after scalar restriction), the conclusion on groups of points reads
$$
          \operatorname{Aut}_L(X_T)\simeq
                    N(L)\rtimes\operatorname{Aut}_K(T).
$$
For finite $L$, $\#\operatorname{Isom}_L(X_T,X_{T'})=|N(L)|\,\#\operatorname{Transp}_K(T,T')$, including the empty case. Indeed compose with the inverse of the preferred lift to reduce each fiber to the kernel. No efficient evaluation of $|N(L)|$ is assumed. These statements concern actual isomorphisms over fields. They make no assertion about an isomorphism of group schemes.

## 4. Exact cancellation in every finite extension

For any finite extension field $L$ over which the construction is defined, consider an additive character sum of $F_T$ using the absolute trace and multiplier $a\in L^\times$. Sum over $B_2$ first. Its only occurrences are
$$
                     x_2\cdot B_2^{[p]} + y_2^{[p]}\cdot B_2 .
$$
By trace adjunction the sum vanishes unless
$$
                  x_2=-a^{p-1}y_2^{[p^2]} .
$$
On that locus homogeneity, the prime-field coefficients and $(-1)^{p+1}=1$ in the field give
$$
                    aJ(x_2)=(aJ(y_2))^{p^2}.
$$
Thus their difference has trace zero. This cancellation is pointwise after the first sum, regardless of the other terms in $x_2$. It works for every homogeneous prime-field polynomial $J$ of degree $p+1$. All affine value distributions are independent of $T$ by character orthogonality. Removing zero and dividing by $|L|-1$ proves equality of the projective point counts. Applying this to every finite extension gives identical zeta functions.

Even the functors of points restricted to finite commutative algebras over a finite base field are noncanonically naturally isomorphic. Equal extension counts give equal numbers of closed points in each degree by Möbius inversion. Match these, choose residue field identifications over the base, and choose formal parameters at the matched points. Smoothness gives completed local rings isomorphic to power series rings over the respective residue fields, compatibly with the base, by formal étale coordinates and uniqueness of the finite separable residue lift. Maps from local finite algebras as test schemes factor through these completions at their unique closed image points. The selected isomorphisms transport them naturally. Decomposition into local factors extends the bijections to every finite algebra, since a homomorphism into a local factor selects a single source factor. This restricted statement does not identify the functors on arbitrary algebras.

## 5. Arbitrary finite groups

In place of tensor data use the algebra of functions on a finite group $G$ with named right translations, one per element. Every algebra automorphism permutes the primitive idempotents over every field extension. Those commuting with all right translations are exactly left translations, by evaluating at the identity. In particular the multiplicative structure and named maps already implement geometric descent. The section and decoder realize **any finite group as a split quotient** of the geometric automorphism group of a smooth hypersurface with the prescribed entire plane scheme. The section fixes that scheme pointwise, including over nonreduced test schemes. This leaves room for further automorphisms in the kernel.
