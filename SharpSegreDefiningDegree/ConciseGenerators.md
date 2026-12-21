# Many hard generators at a concise square-zero tuple

Work over $\mathbb C$. Let $q$ be a sufficiently large integer. In the variety of tensors of format $q\times q\times q$ of border rank at most $q$, there exists a point with all three flattening ranks $q$ where every polynomial generating family for the local ideal has
$$
      \exp(\Omega(q^{5/2}))
$$
linearly independent members of degree at least $2^{\Omega(\sqrt q)}$, each of border arithmetic circuit size at least
$$
      \exp(\Omega((\log q)^2/(\log\log q)^2)).
$$
The same holds for border cactus rank. For the closure of simultaneously diagonalizable $(q-1)$-tuples we obtain the same bounds at a tuple generating a commutative algebra of dimension $q$. Along an infinite sequence of $q$ the tuple consists of rank-one matrices whose pairwise products, including squares, are zero. In these dimensions one obtains the same generator bounds on an affine chart of the variety of reductions.

We use the [many generators argument](../OrbitAndSecantEquations/HardGenerators.md), including the arithmetic lower bound referenced there. We give the extra construction explicitly. The key is to add just **one** universal point to the witness section while leaving each varying branch single. Duplicating every branch would change the relevant Fitting ideal at their common intersection.

## 1. A default choice

Use the [Segre simultaneous output construction](../OrbitAndSecantEquations/SegreGenerators.md) with $k$ bits for subset sums $\beta$, array side $k^2$, and the additional branching program for $G_b(Z)$ of [Section 4](../OrbitAndSecantEquations/HardGenerators.md) with $n=\lfloor\sqrt k\rfloor$ independent bits. There are $M=k^4$ entries in each of $T,X,Y$.

Write $u$ for the anchor. Introduce an additional projective coordinate $v$ with $v^2=uv$. Run the entire previous construction using $v$ as its unit in place of $u$, and for each projective coordinate $p$ other than $u,v$ add the scalar check
$$
                            up=vp.
$$
The array check is now $A_{vv}T-A_{vz}X-A_{vo}Y$ with $z,o$ the subset sum and program output coordinates. There is no projective point at $u=0$, by the bit and gate square equations in order. At $u=1$, $v$ is idempotent. At $v=0$ all remaining coordinates are forced zero linearly, giving one reduced copy of the base. At $v=1$ the previous section is unchanged and consists of the disjoint branches
$$
                       T=\beta X+G_b(Z)Y.
$$
In the symmetric graph matrices with additional check blocks, the image of the $uu$ basis element is the constant rank-one matrix $H=E_{uu}$.

Order the remaining coordinate matrices $D_1,\ldots,D_l$ with $uv$ first. The difference of the normalized matrix of each varying witness and $H$ has coefficients $d_i$ in this basis with $d_1=1$. These coefficients are polynomial in the input $Z$, evaluated on the chosen bit strings, independently of $T,X,Y$. Change the basis to
$$
 C_i=D_i+\tau D_{i+1}\ (i<l),\qquad C_l=D_l.
$$
The new coefficients obey $c_1=1$, $c_i=d_i-\tau c_{i-1}$. At the parameter origin the leading coefficient in $\tau$ is $(-1)^{i-1}$ in degree $i-1$. Fix $\tau$ avoiding the finitely many roots over all branches and positions. Then on a dense open subset of every branch all these coefficients are nonzero.

Use [the two-sided lift](https://hexagonmath.org/pdf/2612.02199v1) as in the simultaneous output construction, now on the $C_i$. Column supports remain bounded except for at most six of size $O(k^2)$. The scalar equations $up=vp$ have separate $p$, and bounded fan-out is retained for all program gates except the unit, whose square occurs in just one basis matrix. Use a sufficiently large fixed lift parameter on the bounded supports and $O(k)$ on the exceptions. Factor using supported columns and a constant inclusion. This gives $q_0-2=\Theta(k^2)$ independent rank-one lifts. The square matrix side $a$ satisfies $2a<q_0$ by choosing the fixed lift parameter large enough, since each lift block adds $3\ell$ rows and $2\ell^2$ slices and there are $\Theta(k^2)$ blocks.

Write $W$ for their span together with $H$. Its relative rank-one section is the disjoint union of the $q_0-1$ constant or moving basis points and the indicated varying witness components. This follows from the same private block and pivot argument as in the simultaneous output construction. At general points of each branch the $q_0-1$ basis elements and its witness have a dependence with every coefficient nonzero. Indeed the witness minus $H$ is the combination of the $C_i$ with coefficients $c_i$, and each $C_i$ is the signed sum of all its private lifts.

## 2. From the dependence to border rank

Embed $W$ in the first $a$ rows and last $a$ columns of matrices of order $q_0$, and take its rank-one basis as slices together with $I_{q_0}$. The slices are independent and the identity ensures conciseness in the other two directions. The identity adds no rank-one points, even scheme-theoretically. At any corner pivot a minor involving a diagonal slot outside the corner rows and columns kills the identity coefficient.

For completeness, given $q_0$ rank-one points with the indicated dependence, absorb the dependence coefficients into the left factors. Write $U,V$ for the two $a\times q_0$ arrays of factors so that $UV^{\mathsf T}=0$. We can first assume both have full row rank. Indeed extend the two row spaces to mutually orthogonal spaces of dimension $a$, by extending first one inside the annihilator of the other and then the second in the new annihilator. Vary the arrays inside these spaces, using fixed linear combinations of the products to realize the original tuple in the limit. Full rank is dense there.

Take an invertible matrix $g$ with first $a$ rows $U$ and with the last $a$ columns of $g^{-1}$ equal to $V^{\mathsf T}$. To form its inverse take lifts of the standard basis under $U$ followed by a basis of its kernel ending in those columns. The projectors $g E_{jj}g^{-1}$ have precisely the given rank-one matrices in their corners. Conjugate by a diagonal matrix equal to $\epsilon^{-1}$ on the first $a$ coordinates, $\epsilon$ on the last $a$, and one elsewhere. Multiplying by $\epsilon^2$ retains just those corners in the limit. Use the desired combinations of these scaled projectors and keep the identity unchanged. This gives simultaneous diagonalizability in the limit and therefore border rank at most $q_0$. Closedness extends this from general points to each entire branch.

For any $q\ge q_0$ add $q-q_0$ disjoint one-dimensional summands with their own diagonal slices, replacing the first slice by $I_q$ by summing it with the new ones. The tuple with the identity removed generates exactly the span including the identity, of dimension $q$, by the multiplication rules. The rank-one section acquires just the extra diagonal points by minors between blocks. Take $k=\lfloor c\sqrt q\rfloor$ with $c$ sufficiently small for the assertion in every dimension.

## 3. The ideal and the chart

The module in [the Fitting proof](../OrbitAndSecantEquations/SecProduct.md) is now the sum of a free module of rank $q-1$ and one cyclic quotient by each branch ideal. Its $(q-1)$st Fitting ideal is the product of these ideals. This supplies property 2 of [the simultaneous lower bound](../OrbitAndSecantEquations/HardGenerators.md), and Section 2 above supplies property 1. The substitution of the slices is affine-linear. With $M=k^4$ and $D=2^{k+n}$ that proof gives the claimed bounds. For the tuple variety property 1 follows already from the projector construction. Adjoining the identity sends its closure into the border variety, so all the required equations for property 2 pull back as well.

Finally at $q=q_0$ take the span of the nonidentity tuple in traceless matrices, using the chart of the Grassmannian of $(q-1)$-planes given by any nonzero basis minor at the central tuple. The variety of reductions here means the closure of the conjugates of the traceless diagonal space. The spans at every branch lie in it. Indeed approximate by simultaneously diagonalizable independent tuples as above and subtract the scalar traces divided by $q$ before taking spans. Conversely a plane in this closure with its chart basis is a tuple in the simultaneous diagonalization closure, by regularity of taking that basis on the chart. For property 2, the chart basis can be changed back to the original tuple with a parameter-dependent invertible matrix. More explicitly, take an equation of the tuple variety and evaluate on arbitrary linear combinations of the chart basis with a matrix of indeterminates. All coefficients in those indeterminates vanish on the variety of reductions. Substituting back the matrix of the original tuple in the chart basis proves the required ideal containment.

Chart coordinates are rational with common denominator $\Delta$ nonzero at the origin, with numerator and denominator degrees at most $q$ and polynomial circuit cost by minors. Graph divisibility holds in this local ring since no branch is contained in the pole locus. A polynomial of degree $l$ on the chart pulling back nontrivially in the degree-$D$ quotient must have $ql\ge D$, by clearing $\Delta^l$. For the circuit conclusion let the border size be $s$. After substitution multiply the result by $\Delta^{2^s}$. This costs polynomial in $q+s$ even on limits. For a circuit ordered by its gates store each input with denominator $\Delta$ and the $i$th gate with denominator $\Delta^{2^i}$, supplying missing powers on the numerators by binary powering. The cleared polynomial depends linearly on the original polynomial of degree at most $2^s$, so this carries over to coefficientwise limits. Multiplying by this local unit preserves a nonzero degree-$D$ image, hence the same permanent extraction works. Polynomial overhead preserves the asserted form of the bound.
