# Every affine scheme inside one orbit of irreducible cubics

Work over $\mathbb C$. We use the reduced closure of a single orbit, with its full vanishing ideal. After substitution we keep the resulting ideal without taking radicals. In fact the section will miss the boundary of the orbit altogether.

## A single group and two orbits

**Theorem.** Given an affine scheme of finite type, there is an affine-linear embedding into the space of cubics in $d$ variables and a fixed cubic $F$ such that the inverse image of $\overline{\mathrm{SL}_d\cdot F}$ is exactly the given scheme. Every cubic in the family is irreducible, concise and linear in each of three separate groups of variables. The whole family meets at most two $\mathrm{SL}_d$ orbits. The accepted orbit lies in the closure of the other when both occur.

The construction simultaneously works for the following objects, each with its own single reference object.

* The symmetric trilinear polarization of the cubic and an alternating three-form, both concise. Each allows the same special-linear map in all slots or independent special-linear maps.
* A two-step nilpotent Lie algebra whose center and derived algebra coincide and have dimension two, with a single determinant-one change of basis.

For each positive integer $k$ the same inverse-image ideal holds for the grouped $k$th tensor powers of each trilinear object, even allowing independent invertible maps on the three enlarged slots. For the cubic this means grouping its polarization and then, for the diagonal action, taking the corresponding cubic again. For a bracket we can either treat the output as a separate slot or use the usual change of basis on the bracket. At even powers the alternating form becomes symmetric and the powered bracket is a symmetric bilinear map, so its diagonal action means an ordinary change of basis on that map. The two-dimensional center assertion concerns one copy. Powered parameter maps are polynomial.

For equations given by a common acyclic network on $r$ vertices with $e$ affine-linear edges and any subset of output vertices, the dimension is at most $6r+4$ and the number of possibly nonzero coefficients is $O(r+e)$, before optional extra vertices for embedding. Arithmetic formulas give linear total size by joining paths in series for multiplication and in parallel for addition.

## The common pencil

Take $r\ge 1$ vertices in topological order and let $P$ be the weighted adjacency matrix. With source $s$ and $h$ output vertices let $L$ have their coordinate vectors as columns. The row of path sums is

$$
p=e_s^{\mathsf T}(I-P)^{-1}L.
$$

The inverse is a finite geometric sum. Any finite list of polynomials has such a presentation, by adjoining a common source to its formula networks. Write

$$
M=\begin{pmatrix}I-P&L\\ e_s^{\mathsf T}&0\end{pmatrix},
\qquad
M(z)=\begin{pmatrix}I_r&0\\0&z\end{pmatrix},
\qquad z\in\mathbb C^{1\times h}.
$$

Here $M$ has $r+1$ rows and $r+h$ columns. Invertible polynomial row and column operations carry $M$ to $M(-p)$. Indeed multiply its upper block row by $(I-P)^{-1}$, clear the lower left using that row and clear the upper right using the first $r$ columns. All operations and inverses have polynomial entries in the parameters.

Put $n=2r+h+1$ and split an $n$-space into parts of sizes $r+1,r+h$. For any matrix $M$ of the indicated size write

$$
A=A(M)=\begin{pmatrix}0&M\\0&0\end{pmatrix}.
$$

For $x,y$ of length $n$, scalar coordinates $a,b$, and $d=2n+2$ use the cubic

$$
F_M=a x^{\mathsf T}y+b x^{\mathsf T}Ay.
$$

For the alternating form use

$$
\omega_M=da\wedge\sum_i dx_i\wedge dy_i+
db\wedge\sum_{i,j} A_{ij}\,dx_i\wedge dy_j,
$$

where the differentials denote coordinate covectors. For the bracket take central basis vectors $e_a,e_b$ and set

$$
[e_{x_i},e_{y_j}]=\delta_{ij}e_a+A_{ij}e_b,
$$

extending by skew symmetry with other basis brackets zero. Centrality proves Jacobi. The identity pairing gives exactly the indicated center, and independence of $I,A$ gives the full two-dimensional derived algebra.

The cubic is irreducible because it is linear in the pair $a,b$ with relatively prime coefficients. The first coefficient is an irreducible bilinear polynomial of matrix rank $n>1$ and the second is nonzero and not proportional. The partials in $x,y$ are independent by their terms involving $a$, and the two remaining partials are independent of them and each other. This proves conciseness for the cubic and its polarization. The identical argument with contractions proves conciseness for the alternating form.

Every operation $M\mapsto U M V$ is implemented by similarity $A\mapsto S A S^{-1}$ with $S=\operatorname{diag}(U,V^{-1})$. On the variables use

$$
(a,b,x,y)\longmapsto (a,b,S^{\mathsf T}x,S^{-1}y).
$$

This map has determinant one. It realizes the substitution for all forms, and the corresponding change on the two input spaces realizes the bracket transformation since the center is fixed. Thus the normalizations above take place in one special-linear group. In the normalized family $M(z)$, all $z\ne0$ are equivalent by operations on the last $h$ columns. Take the reference object at $z=0$.

## Why the ideal on the normal family is exactly the origin

Write $T(z)$ for any of the polarization, alternating form or bracket tensor. For the last one use a covector on the output as the third input. In each case consider even the action of three independent general-linear groups. Let $i=r+1$ be the last coordinate of the first block of the $n$-space and $j=r+1+r+\ell$ for $1\le\ell\le h$ a residual coordinate of the second block. Read the coefficient in slots

$$
(e_b,e_{x_i},e_{y_j})
$$

for the forms, or $(e_{x_i},e_{y_j},e_b^*)$ for the bracket. This is a fixed nonzero multiple of $z_\ell$. At $z=0$ the value stays zero when **any one** of these three arguments is replaced by an arbitrary vector. Indeed row $i$ and column $j$ of $A(M(0))$ vanish, and $i\ne j$ makes the identity pairing zero. Hence every infinitesimal independent change of basis has zero in this coefficient. In contrast, the derivative along any nonzero row $z=tu$ has some such coefficient nonzero.

This argument survives every grouped power. In the other $k-1$ copies append to the three arguments a fixed triple on which $T(z)$ is constant and nonzero, using the $a$ coefficient of the identity pairing. The chosen coefficient of $T(z)^{\otimes k}$ is still a nonzero multiple of $z_\ell$. Replacing one entire grouped argument by an arbitrary vector still gives zero at the origin, by expanding it in pure tensors and using the first copy.

For clarity, in characteristic zero the tangent space of a linear algebraic group orbit at the reference point is the image of the differential of the action. The orbit is smooth and open in its reduced closure, so the closure has that very tangent space there. Here the differential consists of sums of the three single-slot changes just tested. The argument also excludes tangency for every smaller group indicated above. For the diagonal action on cubics we use the equivariant linear identification with symmetric trilinear forms.

No point $z\ne0$ lies in the reference orbit closure. If one did, transitivity on nonzero rows would put the entire line $tu$ through that point in the closure. Its derivative at zero would be tangent, a contradiction. Now let $J$ be the pullback of the closure ideal in $\mathbb C[z]$. Its only zero is the origin. Its tangent space there is zero by the same derivative test, so $J+\mathfrak m^2=\mathfrak m$ for the origin ideal $\mathfrak m$. Nakayama's lemma gives $J_{\mathfrak m}=\mathfrak m_{\mathfrak m}$, and away from the origin both are the unit ideal locally. Therefore $J=\mathfrak m$. This also proves the asserted strict orbit degeneration by taking $t$ to zero. The case $h=0$ just gives the constant normal family.

**An arbitrary nonzero auxiliary tensor.** Tensor each grouped power with any fixed nonzero three-tensor, allowing independent general-linear maps on the enlarged slots. Append to the test arguments a triple on which the auxiliary tensor evaluates nontrivially. The singled-out derivative is still nonzero and all single-slot changes still vanish there. The original equivalences extend by identities. Thus even this enlarged orbit closure has exactly the same inverse-image ideal.

## Substitution and transporters

The polynomial normalizations preserve the pulled-back ideal exactly. Indeed the action of a group on its reduced orbit closure restricts to a morphism into that closure. On the product with the parameter space, applying the parameter-dependent group element is an automorphism preserving the product with the closure, with inverse given by the inverse group element. Pulling back along the family before and after this automorphism therefore gives identical ideals. Substitution of $z=-p$ into $J$ gives $(p_1,\ldots,p_h)$, including all multiplicities. Locally on this section the object is in the orbit itself, since at every accepted point the normalization gives the reference object.

In fact the scheme of transporters from the reference object to the family is a product of the prescribed scheme with the reference stabilizer. Over the prescribed scheme the normalization and its inverse give a polynomial choice of transporter. Every other choice differs by a unique stabilizer element. Conversely the universal transporter forces the orbit-closure equations and hence all the $p_i$ even on nonreduced bases. This proves the product statement over all commutative complex algebras.

If the parameter map needs to be injective, add one unused vertex per parameter with an incoming edge from $s$ labeled by that parameter. Each parameter is then recovered linearly from a distinct $b x_i y_j$ coefficient or its counterpart. These vertices have no path to an output. Since $h\le r$, the stated dimension and sparsity follow directly from the displayed matrices.

For instance the equations $t_{i+1}-t_i^2$ for $0\le i<q$ and $t_q=0$ give a section with coordinate ring $\mathbb C[t_0]/(t_0^{2^q})$ in dimension $O(q)$. Its entire support lies in the smooth orbit. The nilpotence occurs in the intersection and persists through every positive grouped power.
