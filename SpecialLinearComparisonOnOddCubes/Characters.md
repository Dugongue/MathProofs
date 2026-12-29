# Encoding an arbitrary determinant character in the remaining quotient

Let $k=\mathbb F_q$, $e=q-1$, $c=\operatorname{lcm}(2,e)$. We use bilinear input notation
$$
 T:X_1\times X_2\to X_3,\qquad
 T'(\alpha_1 x_1,\alpha_2 x_2)=\alpha_3 T(x_1,x_2)
$$
with positive dimensions $n_i$ and matching formats. Fix any weights $w_i$ modulo $e$. We encode the character
$$
 \psi(\alpha)=\prod_{i=1}^3(\det\alpha_i)^{w_i}.
$$
For covariant input conventions negate the first two weights. The field of the constructed tensors is the original field.

**Theorem.** There is a transformation to pairs of unmarked cubes of side $n=m(m-c)$ with $m\equiv1\pmod{2c}$. It preserves ordinary comparability, including the empty transporter case. The exact set of $\chi=\det f\det g/\det h$ on output transporters equals the exact set of $\psi$ on input transporters. Moreover:

* All three paired endomorphism algebras are scalar, even geometrically. The output contraction space has an invertible member. Its normalized algebra has square-zero radical and quotient $M_m(k)\times M_m(k)$, with multiplicities $1,m-1-c$ on the two displayed pieces of the domain filtration.
* The [intrinsic quotient](Comparison.md) $W$ has dimension linear in the sum of the input dimensions for fixed field. The whole character is realized on $W$. For any fixed $\epsilon>0$ we can require $\dim W\le n^\epsilon$.
* The cubes lie in the geometric null cone. Within each geometric GL orbit there is only one geometric SL orbit. Over $k$, one can have the maximum $q-1$ rational SL orbits inside one rational GL orbit.

The size and construction time are polynomial in $q$ and the dense input size for a fixed padding exponent. In particular they are polynomial for every fixed field, or for fields of polynomially bounded cardinality. A bound polynomial in $\log q$ for general $q$ is not asserted.

## 1. A matrix space whose labels carry the character

Choose $1\le a_i\le e$ with $a_i\equiv w_i\pmod e$. Take as label space $W_0$ the direct sum of $a_i$ copies of each $X_i$ and $b$ copies of $k$. Choose $1\le b\le 2c^2$ so that
$$
 N_0=\dim W_0=b+\sum_i a_i n_i\equiv c\pmod{2c^2}.
$$
Write $x_i$ and $t$ for the first copies. One rectangular block of a matrix linear in the label is
$$
 G_T=\begin{pmatrix}
 t I_{X_2}&x_2\\
 T(x_1,-)&x_3
 \end{pmatrix}.
 \tag{1}
$$
For $t\ne0$ its rank is $n_2$ exactly when $x_3=t^{-1}T(x_1,x_2)$. This follows by eliminating the first block.

We specify additional diagonal blocks in disjoint rows and columns. Number the $s=a_1+a_2+a_3+b$ copies by $p=1,\ldots,s$. In each of the four groups join every later copy to its first by an edge. Let $d_p$ be the degree at position $p$. Put $M=4s$ and $C=n_2+2$.

* For the label column $v_p$ at position $p$, include $C(M+p-d_p)$ copies of the one-column matrix $v_p$.
* For each edge $pr$, include $C$ copies of the column $v_p-v_r$.

Together with (1) these give an injective linear matrix presentation of $W_0$. Call its space $D_0(T)$. Every nonzero label has rank at least two. The formal minors span all quadratics on the label space. Indeed any two coordinate forms, even identical ones, occur in separate column blocks, giving their product as a minor.

An equivalence by invertible row and column maps preserves every matrix rank. The rank modulo $C$ gives the rank of (1). The quotient after division by $C$ is the number of nonzero marker columns divided by $C$, namely
$$
 \sum_{p:v_p\ne0}(M+p-d_p)+\#\{pr:v_p\ne v_r\}.
$$
For support exactly $\{p\}$ this equals $M+p$. For two or more active positions it exceeds $M+s$, by $d_p\le s-1$. Thus the induced linear map preserves the individual coordinate spaces. For support exactly two adjacent positions $p,r$, the score is $2M+p+r-2$ for equal entries and $2M+p+r-1$ otherwise. It follows that the maps on all copies in one group agree. Denote them by $f_i$ and the common scalar on the last group by $\lambda$.

Apply (1) at $t=1,x_3=T(x_1,x_2)$ and at its image. It gives
$$
 T'(f_1 x_1,f_2 x_2)=\lambda f_3 T(x_1,x_2).
$$
Hence $\alpha_i=\lambda^{-1} f_i$ compare the original tensors. The determinant on $W_0$ is
$$
 \lambda^{N_0}\prod_i(\det\alpha_i)^{a_i}=\psi(\alpha),
$$
since $e\mid N_0$. Conversely every such comparison lifts, taking $\lambda=1$. Indeed the transformed (1) equals
$$
 \operatorname{diag}(\alpha_2,\alpha_3)\,G_T\,
 \operatorname{diag}(\alpha_2^{-1},1),
$$
and each marker column is transformed by its own group map. Independent row and column operations realize these on the entire block matrix.

## 2. A large rectangle with determinant one

Use $m\equiv1\pmod{2c}$ sufficiently large and put $l=(m-N_0/c)/2$. Then $l$ is positive and divisible by $c$. Add a full $2c$ by $l$ rectangle in new row and column supports to $D_0(T)$. The resulting matrix space
$$
 D=(U_1\otimes Q_1)\oplus D_0(T)
$$
has dimension $cm$. If the row and column counts of the first construction are $a,b'$ then $a+b'+2c+l<m$ for sufficiently large $m$. For example choose $m>8(a+b'+2c+N_0+5)$ in the required congruence class. Embed in $U\otimes Q$ with both spaces of dimension $m$. We may use the allocated row and column spaces even if a support is smaller.

By [the quadratic test](Comparison.md), the full rectangle is precisely $D_1$, with determinant one on every comparison in product bases. Its two supports are intrinsic. Passing to $U/U_1$ and $Q/Q_1$ gives the original matrix space $D_0(T)$ with possible zero padding. Taking its minimal supports and extending back to the original dimensions removes that padding without changing the label map. Thus every comparison of the larger spaces induces a row and column equivalence of $D_0$ with exactly the same determinant on labels. The converse follows by identity on the rectangle. In particular $W=D/D_1$ carries exactly the desired determinant even if a comparison mixes chosen complements with the rectangle.

## 3. Passing to unmarked cubes

Use [the kernel construction](Kernel.md) with this $D$, $r=m-1-c$ and the following $F$. Reserve complements of the allocated supports, of dimensions at least $m/4$ for the above choice of $m$. Choose a nonzero vector $z$ in the spare part of $Q$. Choose $r$ independent elementary tensors
$$
 u_i\otimes\eta_i\otimes\theta_i
$$
on the spare part of $U$ and two copies of the dual spare part of $Q$, with both forms vanishing on $z$. Extend the forms by zero on the allocated columns. Increasing $m$ by a constant if needed, there are at least $(m/4)(m/4-1)^2\ge r$ available elementary tensors. Take
$$
 F(y\otimes\rho,x)=
 \pi\left(\sum_{i=1}^r \rho_i\eta_i(y)\theta_i(x)u_i\otimes z\right)
$$
in the chosen basis of $R^*$. For every nonzero $\rho$ this is nonzero even after projection to $U\otimes(Q/Q_0)$, with $Q_0$ the allocated column space. A contraction on $U$ making it nonzero has output in a line. A nonzero projected shear has output span of dimension at least $\dim(Q/Q_0)-1>1$, as in [the comparison proof](Comparison.md). The stronger nonsplitting condition follows, proving scalarity of all paired endomorphism algebras.

Every transporter induces a product map on $D$ by the kernel theorem. Conversely each original comparison admits the blockwise lift of Sections 1 and 2, extended identically on spare coordinates. This fixes the formula for $F$, so $L=I_R$ gives the required lift to the cubes. Take the rectangle product basis followed by the matrix images of the ordered labels, and the compatible quotient bases of the kernel theorem. They can be chosen by ordinary basis extension and one rescaling. In these output coordinates
$$
 \chi=d_D(\det P\det S)^{-c}=\det(W\longrightarrow W')=\psi(\alpha)
$$
as sets of possible values. The equality is for actual comparisons, including when there are several different determinant values. Also $n=m(m-c)\equiv1\pmod e$. Central corrections give the special-linear conclusion.

All marker counts are polynomial in $q$ and the input dimensions. Increasing $m$ to meet $m(m-c)\ge N_0^{1/\epsilon}$ costs polynomial size for any fixed $\epsilon>0$ and does not change $W$. This proves the stated padding bound. Such padding gives no lower bound on reductions for intermediate dimensions.

## 4. Rational splitting inside one geometric orbit

Let $a_0$ be the allocated row dimension including the rectangle. For $t\ne0$ scale the allocated rows by $t$, fixing spare rows, and take $S=L=1$. This gives a one-parameter stabilizer $\rho(t)$ of the cube before imposing determinant conditions. It scales $D$ by $t$ and fixes the spare extension. Formula (3) of the kernel theorem gives
$$
 \chi(\rho(t))=t^{c(m-a_0)} .
$$
Over the algebraic closure this power is surjective on nonzero scalars. Together with central corrections, which also have all needed roots there, this proves coincidence of the geometric GL and SL orbits on points.

Write the determinant exponents of the three components as $w_f',w_g',w_h'$. Replacing each component $\rho_i(t)$ by $t^{-w_i'}\rho_i(t^n)$ gives a one-parameter subgroup of the three special-linear groups. In the action $hA(f^{-1}-,g^{-1}-)$ it takes the tensor to $t^{c(m-a_0)}A$. The exponent is positive, proving the null-cone assertion.

Over $k$ the same exponent is a multiple of $q-1$. For an example take all input weights zero. Every rational stabilizer has $\chi=1$ by the exact image theorem, while the central maps realize its whole determinant kernel. Changing one basis coordinate of the cube through $k^\times$ now gives $q-1$ distinct rational SL orbits in a single rational GL orbit. There cannot be more by central correction. At $q=3$ this gives two rational answers even though the entire geometric GL orbit is a single geometric SL orbit.

## 5. Consequence for the open problem

The determinant triples from an ordinary comparison form the empty set or a coset of a subgroup of $(k^\times)^3$. A nonempty coset contains the identity if and only if every character has one in its image. Indeed any nonidentity element of the quotient survives a map to a cyclic group of order dividing $e$, by the structure theorem for finite abelian groups. Include the trivial character or check ordinary equivalence first. This is the character argument also used in [unit-side character normalization](../SLCharacterNormalization/Proof.md).

Consequently arbitrary SL comparison over a fixed field reduces to a constant conjunction of these special cases. Over $\mathbb F_3$ seven nontrivial characters suffice, with an empty transporter set rejected by every test. For a single odd cube comparison over $\mathbb F_3$ just the one product character is required. One can first query ordinary TI and thereafter use only ordinarily equivalent pairs. The transformation preserves this promise.

A one-instance ordinary TI reduction for the unrestricted residual determinant test on this family would imply the full reverse reduction over each fixed field where it works. A constant conjunction can be combined using the order-three tensor-system theorem cited in [the comparison proof](Comparison.md). Conversely the general SL problem includes these instances. This equivalence locates the unsolved step. The rank markers make the label groups intrinsic, but inside each large group the same original change of basis remains free. The small-quotient theorem gives no polynomial bound for the exterior table on these unrestricted labels.
