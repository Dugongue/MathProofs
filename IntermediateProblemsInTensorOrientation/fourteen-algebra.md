# Determinants from the involution of an alternating pencil

Work over $k=\mathbb F_3$. In an ordinary transporter diagram suppose the moving map on $X$ carries a space $\mathcal B$ of alternating forms onto the target space by transport of forms. The action on the labels of $\mathcal B$ is unrestricted. Require zero common radical, and retain any additional constraints of the original problem. For instance when a multiplier space transforms by $A\mapsto PAP^t$ use $X$ with map $P^{-t}$, which has the same determinant sign as $P$.

Let $R$ be the pointwise adjoint algebra
$$
R=\{a\in\operatorname{End}(X):\exists a^*,\quad B(ax,y)=B(x,a^*y)\text{ for every } B\in\mathcal B\}.
$$
The adjoint is unique. Alternation gives an involution. Write $J=\operatorname{rad}R$ and
$$
R/J=\prod_i M_{d_i}(E_i),\qquad
J^t X/J^{t+1}X=\bigoplus_i E_i^{d_i}\otimes_{E_i} E_i^{m_{ti}},
\qquad M_i=\sum_t m_{ti}.
$$
Use $i^*$ for the involution partner. On a fixed factor the involution is orthogonal, symplectic or unitary.

**Theorem.** Suppose
$$
M_i=M_{i^*}\quad(i\ne i^*),\qquad
M_i\text{ even on orthogonal factors}.
$$
The determinant sign on $X$ can be tested with polynomially many ordinary tensor decisions and $2^{O(b)}\operatorname{poly}(N)$ work and query size for input length $N$, where
$$
b=\max(\{m_{ti}:d_i\text{ odd}\}\cup\{0\}).
$$
There is **no cost in the exponent for any natural size $d_i$**, even for natural factors of odd total multiplicity. In particular all-even natural sizes give polynomial recovery with arbitrary radical, multiplicity and label dimensions. The two displayed hypotheses follow automatically from an invertible odd symmetric substitution, including a formal one. The algorithm checks them directly and never needs to construct a substitution, evaluate a Pfaffian on the original pencil or factor a polynomial on its labels.

Allow Las Vegas preprocessing for the finite algebra decomposition and field identifications. The work bound is in expectation. The result permits simultaneous signs on polynomially many such spaces for a fixed number of requested products, by keeping every marking in the same original comparison.

## Why the multiplicities have these parities

Suppose $\sum B_j\otimes Y_j$ is invertible for symmetric $Y_j$ of odd size $s$ over some extension. Pass to an algebraically closed overfield. The resulting nondegenerate alternating form on $X^{\oplus s}$ is invariant in the sense that the adjoint of $a$ is $a^*$, acting diagonally. Its module factors have multiplicities $sM_i$ at every split embedding of $E_i$. Indeed after scalar extension the nilpotent radical remains the radical since the finite centers are separable.

In any such module take a simple submodule $U$. If the restriction is nondegenerate, split it off orthogonally. Otherwise it is totally isotropic, since its radical is a submodule. In this case remove the two factors $U$ and its involution dual by passing to $U^\perp/U$; the top quotient by $U^\perp$ is that dual by the pairing. Induction pairs all exchanged types equally. A simple of orthogonal type cannot be a nondegenerate alternating summand, since its invariant bilinear forms are scalar multiples of a symmetric one by the matrix units. Its total multiplicity is therefore even. Odd $s$ gives the claims.

## Reading only scalar similitudes and small determinants

A transporter induces a star isomorphism on $R$ by conjugation, even though it can mix all labels. Compute $R$ by linear equations and its radical and matrix quotient by the finite algebra structure theorem [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495). Mark the evaluation of $R$ on $X$, its quotient and the center of the quotient. First match primitive central idempotents and the Frobenius conjugates of generators of their fields, using common field models. One may use generators of the maximal prime-power-degree subfields together instead. This is a polynomial list permuted by all genuine transporters. Match one entry at a time, testing each candidate image and keeping the earlier pins. For source automorphisms, stabilize each prefix and complete one representative per feasible next image. These transversals generate the projected permutation group. It suffices to test signs above the identity match, each projected generator and one attainable projected transporter: the first gives the kernel signs, the generators with arbitrary lift signs give the source image together with this kernel, and the transporter translates it. Failure of the original ordinary comparison gives the empty set.

Fix a match and align the block order and center maps. In the resulting coordinates an implementing matrix $P_i$ realizes the algebra isomorphism on factor $i$ by conjugation, and all corresponding layer maps are
$$
P_i\otimes C_{ti}.
$$
This follows by innerness over the aligned center and the commutant of the matrix units. The same $P_i$ works on every layer. Set $\eta_i(P)=\operatorname{Nm}_{E_i/k}(\det_{E_i}P)$. The desired sign, apart from recorded frame changes, is
$$
\prod_i \eta_i(P_i)^{M_i}\ \prod_{t,i}\eta_i(C_{ti})^{d_i}.
$$
All matrices here may be imposed existentially by the algebra action on natural modules and the tensor-product arrows on the layers. Their scalar ambiguities cancel in the formula.

We evaluate the first product without exterior powers on any natural module.

* For exchanged factors choose mutually dual models so the involution exchanges the two matrices and transposes them. Identify the partner center along the involution. Then $P_{i^*}=\lambda P_i^{-t}$ for some scalar, by the matrix commutant. As $M_i=M_{i^*}$, the contribution is $\operatorname{Nm}_{E_i/k}(\lambda)^{d_iM_i}$. Impose $P_i^tP_{i^*}=\lambda I$ by an evaluation pairing valued in a field line.
* For orthogonal factors the whole contribution is one.
* For symplectic factors write $H,H'$ for the alternating matrices defining the involutions. Then $P_i^tH'P_i=\lambda H$ by uniqueness up to scalar. The contribution is the norm of
$$
\left(\lambda^{d_i/2}\operatorname{Pf}(H)/\operatorname{Pf}(H')\right)^{M_i}.
$$
These are Pfaffians of two known nonsingular matrices, regardless of the polynomial complexity of the original pencil.
* For a unitary factor put $E=E_i$ with fixed subfield $E_0$ and conjugation denoted by a bar. Use Hermitian matrices for the two involutions. Here $\bar P_i^t H'P_i=\lambda H$ with $\lambda\in E_0^\times$. Taking determinants and then norm from $E_0$ gives the contribution
$$
\operatorname{Nm}_{E_0/k}\big((\lambda^{d_i}\det H/\det H')^{M_i}\big).
$$

The defining matrices are obtained by solving the adjoint equations on matrix units. On a fixed factor, composing the involution with transpose and the appropriate field involution gives an inner automorphism. Thus the solution matrix is nonsingular and unique up to scalar. In the unitary case one may solve also the linear Hermitian condition over $E_0$: the conjugate transpose of an intertwining matrix is proportional by a norm-one scalar, which can be corrected by scalar multiplication since $c\mapsto c/\bar c$ surjects onto the norm-one group of a finite field. Exchanged models are obtained by transporting one matrix-unit system by the involution with indices reversed.

In the second product only odd $d_i$ matter. Force $\det C_{ti}$ over $E_i$ by exterior multiplication in dimensions at most $2^b$. For all scalar calculations use line vertices over the specified fields, with linearity enforced by multiplication by a field basis. A line map is then multiplication by a scalar. The similitude equations are bilinear form arrows into such lines, using the indicated field inclusions for a fixed subfield and treating Hermitian forms as ground-field bilinear maps. Multiplication arrows multiply scalars, and linear Frobenius arrows force conjugates, so the norms have polynomial-size diagrams. Include the fixed determinant ratios from all basis changes. Pin only the final product on a ground-field line. Inclusions, projections, quotient maps and separate ports linked by identities pack into fixed signature by the construction in *Adaptive determinant recovery using normalizers* and [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135). Thus the tests read signs on true transporters without requiring arbitrary algebra isomorphisms to lift.

## Further cancellation and scope

One may leave the odd-size multiplicity matrices as auxiliary vertices instead. In the aligned diagram take the joint sign on those vertices by the first-moment method of *Joint signs from bounded-degree transporter equations*, multiplying by the scalar contributions above. Indeed their ground-field determinants are precisely $\eta_i(C_{ti})$. Every actual lift admits all the auxiliary maps and the product is independent of their scalar choices. Thus it is enough that the joint test on the enlarged diagram have logarithmic surviving size. This refinement can also be applied separately over each projected match.

For example take a fixed nondegenerate alternating form on $k^{2a}$ tensored with the whole symmetric space on $k^b$. The pointwise adjoint algebra is $M_{2a}(k)$ with symplectic involution acting on the first factor: taking the symmetric identity first fixes the adjoint, and comparison with every symmetric matrix forces commutation with all $I\otimes S$, which generate the second full matrix ring. Here $b$ can be arbitrarily large and odd. The sole natural size $2a$ can be arbitrarily large as well, yet the sign follows from a scalar similitude. This also applies with arbitrary constraints on the comparison. At the opposite extreme, a scalar pointwise algebra acting on a large space leaves its full multiplicity determinant unresolved. The theorem does not cover that case merely from odd symmetric nonvanishing.
