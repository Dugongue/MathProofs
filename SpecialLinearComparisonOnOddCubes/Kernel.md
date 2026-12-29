# Recovering the determinant on a kernel of a bilinear map

We work with ordered modes. Write $A:V\times X\to Y$ and compare by
$$
 A'(fv,gx)=h A(v,x).
$$
Set $\chi=\det f\det g/\det h$. For covariant tensor coordinates the determinant product is $\chi^{-1}$. This change of convention preserves the determinant-one question. Over a finite field $k$ with $e=|k|-1$, if all sides are $n$ and $\gcd(n,e)=1$, the central maps $(aI,bI,abI)$ let us prescribe $\det f,\det g$ independently while preserving $\chi$. Consequently the existence of a transporter with $\chi=1$ is equivalent to SL comparison. Over $\mathbb F_3$ this applies to all odd sides.

## 1. The family

Take $U,Q$ of dimension $m\ge5$, let $R$ have dimension $r=m-1-c\ge2$, and take
$$
 D\subseteq U_0\otimes Q_0\subset U\otimes Q,\qquad
 \dim D=cm,\qquad \dim U_0+\dim Q_0<m.
$$
Here $c$ is a nonnegative integer. The minimal supports $U_0,Q_0$ are obtained by contractions, and can be used throughout. Write $\pi$ for the quotient by $D$. Form
$$
 V=U\oplus\operatorname{Hom}(R,Q),\quad
 X=Q\oplus(U\otimes R),\quad Y=(U\otimes Q)/D .
$$
All three dimensions equal $n=m(m-c)$. For any bilinear $F: \operatorname{Hom}(R,Q)\times Q\to Y$, put
$$
 A((u,B),(x,T))=\pi\big(u\otimes x+(1\otimes B)T\big)+F(B,x).
 \tag{1}
$$
Use the following nonsplitting condition. There do not exist linear $a: \operatorname{Hom}(R,Q)\to U$ and $b:Q\to U\otimes R$ satisfying
$$
 F(B,x)=\pi\big(a(B)\otimes x+(1\otimes B)b(x)\big)
 \quad\text{for all }B,x.
 \tag{2}
$$
Call the right sides shears. Membership in this linear space is unchanged by scalar extension.

**Theorem.** The raw tensor of (1) determines $U\subset V$, $K=U\otimes R\subset X$, $Q=X/K$ and $D\subset U\otimes Q$. They are recoverable in deterministic polynomial time over explicitly presented finite fields. For every transporter, let $P$ and $S$ act on $U$ and $Q$ respectively and write $d_D$ for the determinant of the induced map on $D$ in chosen bases. In compatible bases,
$$
 \boxed{\displaystyle \chi=d_D(\det P\det S)^{-c}.} \tag{3}
$$
In particular if $e\mid c$ the only determinant to measure is on $D$. When $D=0$ the formula gives the constant one in compatible bases over every field.

## 2. Why the first summand is intrinsic

Contract the output against $Z\in D^\perp$, viewed as a matrix with pairing $u^tZx$. The resulting matrix $V\to X^*$ has the form
$$
 M(Z)=\begin{pmatrix}Z^t&H(Z)\\0&Z\otimes I_r\end{pmatrix}.
$$
Arrange the two support index sets disjointly. Thus $I_m\in D^\perp$, and some index $j$ lies outside both sets. Normalize the space on the left by $M(I_m)^{-1}$ and generate a unital algebra $E$ on $V$. This algebra is independent of the invertible normalizing member. Indeed the relative change belongs to the normalized space, and its inverse belongs to the generated algebra by Cayley-Hamilton. Interchanging the two choices gives equality. Changing endpoint coordinates therefore only conjugates $E$ on $V$.

Projection to the two diagonal blocks, suppressing repetitions, has image $M_m(k)\times M_m(k)$. Both projections are onto since the units $E_{ij},E_{ji}$ for every $i$ are available and their products generate all matrix units. The product of the images of $E_{ij},E_{ji}$, for $i\ne j$, has diagonal pair $(E_{jj},E_{ii})$. Subtracting the image of $E_{jj}$ gives a nonzero element supported on the second factor. Simplicity and surjectivity now give the product. The kernel is strictly upper block triangular and square-zero, hence equals the Jacobson radical $J$.

If $J=0$, semisimplicity gives an invariant complement to $U$ in $V$. This complement is the graph of a map from $\operatorname{Hom}(R,Q)$ to $U$. All $M(Z)$ carry it into its image under $M(I_m)$, itself a graph over the lower block of $X^*$. Write the first graph as $(-a(B),B)$ and the second as $(b^*\xi,\xi)$. Pairing with $(x,0)$ gives
$$
 \langle Z,F(B,x)\rangle-a(B)^tZx
 =\langle Z,\pi((1\otimes B)b(x))\rangle.
$$
This is precisely (2), since $D^\perp$ separates $Y$. Conversely (2) gives these graphs. Thus $J\ne0$ under our hypothesis, and $0\ne JV\subseteq U$. The first matrix factor acts simply on $U$, so $JV=U$. All arguments hold over any extension field.

## 3. Recovering the rest of the spaces

The common kernel of $A(U,-)$ is $K$ because $U_0$ is proper. The induced bilinear map $U\times Q\to Y$ gives $\pi$, hence $D$. The following linear space of maps $j:U\to K$ recovers $R$. For each $\bar B\in V/U$ require that there exist $x_{\bar B}\in Q$ with
$$
 A(\bar B,j(u))=\pi(u\otimes x_{\bar B})\quad (u\in U).
 \tag{4}
$$
Here evaluation against $K$ makes the lift of $\bar B$ irrelevant. The value $x_{\bar B}$ is unique. It suffices to use a basis of $V/U$.

In the given model write $j(u)=\sum J_i(u)\otimes r_i$ in a basis of $R$. Test a $B$ sending just $r_i$ to a vector outside $Q_0$. Project the output onto $U\otimes(Q/Q_0)$ and apply a functional taking the chosen vector to one. This forces $J_i$ scalar. Every $j(u)=u\otimes z$ works. Evaluation therefore identifies $U\otimes R$ with $K$, and (4) identifies $V/U$ with $\operatorname{Hom}(R,Q)$. These constructions commute with transport.

Consequently, for some $L:R\to R'$ invertible, the diagonal maps on the two input filtrations are
$$
 P,\quad B\mapsto SBL^{-1},\qquad
 S,\quad P\otimes L.
$$
Also $h$ is induced by $P\otimes S$, carrying $D$ onto $D'$. Put $p=\det P$, $s=\det S$, $l=\det L$. Use the displayed summand orders and fixed tensor basis orders. Choose quotient bases so that the basis of $D$ followed by lifts of the basis of $Y$ has determinant one relative to the product basis. Then
$$
 \det f=p s^r l^{-m},\qquad
 \det g=s p^r l^m,\qquad
 \det h=(ps)^m/d_D.
$$
This proves (3). To restore original coordinates let $b_A$ be the product of the two input frame determinants divided by the output frame determinant, each frame listing the adapted basis in original coordinates. In the original bases multiply (3) by $b_{A'}/b_A$. Arbitrary choices of splittings and of these bases are allowed.

The remaining comparison equation is useful. In target variables $B'=SBL^{-1},x'=Sx$ the difference
$$
 hF(B,x)-F'(B',x')
$$
must be a target shear in $B',x'$. Conversely any such decomposition supplies the off-diagonal parts of $f,g$ by substitution in (1). In particular it suffices to extend maps on the supports of $D$ by identity on spare coordinates when $F$ is fixed and uses only those spare coordinates.

## 4. Polynomial recovery from coordinates

An invertible scalar contraction exists in the proof. Finding one by enumeration would not justify a polynomial bound. Apply [Ivanyos, Qiao and Subrahmanyam, Theorem 1.5 and Section 5.2](https://arxiv.org/pdf/1512.03531) to the space of output contractions. It has full noncommutative rank. Over a sufficiently large finite extension $k'/k$ this gives an invertible member of its tensor product with $M_d(k')$ for polynomially bounded $d$. When enlargement is necessary, polynomial cardinality suffices, so even enumerating monic polynomials for the extension and testing irreducibility costs polynomial time.

Generate the normalized algebra of this enlarged space. By independence of the normalizer it is what one obtains using $M(I_m)\otimes I_d$ in model coordinates. Thus it is $E_{k'}\otimes M_d(k')$, since the normalized base space contains identity. The diagonal quotient is still a product of two full matrix algebras and the kernel is still square-zero. The radical image is $U_{k'}\otimes(k')^d$. Projecting to one copy and descending by reduced row echelon form recovers $U$.

For clarity, the radical here needs only linear algebra and coefficients of univariate determinants. On the regular module of the enlarged algebra $H$, let the two simple multiplicities be $m_i$. Start with $I_0=H$. In characteristic $p_0$, let $I_j$ be the preimage of the factors with $p_0^j\mid m_i$, with zero projection to the others. For $z\in I_j$ the inverse $p_0^j$-power of the coefficient of $t^{p_0^j}$ in the regular determinant of $1+tz$ is
$$
 \sum_{p_0^j\mid m_i}(m_i/p_0^j)\operatorname{tr}(z_i).
$$
This follows by multiplying on a composition series and using Frobenius. Taking the left kernel of this functional on products $xy$ for $x\in I_j,y\in H$ gives $I_{j+1}$ by the nondegenerate matrix trace pairing. At $p_0^j>\dim H$ we have the radical. The same procedure on general finite-field algebras uses the field trace, as detailed in [One flag, Section 5](../DeterminantsAndTensorCancellation/OneFlag.md).

Finish with (4) and ordinary linear algebra. If recognition is desired, verify dimensions, descent, the quotient and evaluation identifications, the support inequality, (1) in recovered coordinates and failure of (2). Failed recovery checks can reject membership. For fixed $c$ the side determines $m$ uniquely. No promise about another input is required to reject an incompatible target.

## 5. Scalar paired endomorphisms

Here is a stronger condition useful in both applications. For each nonzero $\rho\in R^*$ suppose the restriction
$$
 (y,x)\longmapsto F(y\otimes\rho,x)
$$
is not of the form $\pi(a(y)\otimes x+b(x)\otimes y)$ for linear maps $a,b:Q\to U$. This condition implies nonsplitting. In fact it also implies that **all three paired endomorphism algebras are scalar**, even after extending the field. The condition says that a linear map from $R^*$ to a quotient is injective and so survives extension.

For the two inputs the algebra consists of pairs $C,E_1$ with $A(Cv,x)=A(v,E_1x)$. By the invertible contraction it identifies with the commutant of the normalized algebra in Section 2. The radical, as a bimodule over the diagonal quotient, is a subspace of the upper block
$\operatorname{Hom}(Q\otimes R^*,U)$. If proper, multiplication on both sides by matrix units shows that it annihilates $Q\otimes k\rho$ for some nonzero $\rho$. Indeed a matrix bimodule here consists of arbitrary matrices with entries in one common subspace of $R$. The invariant subspace $U\oplus(Q\otimes k\rho)$ would then be a module over the semisimple quotient. The complement argument of Section 2 on this subspace contradicts the stronger condition. Thus the full upper block occurs, and the algebra is the full block triangular algebra with diagonal blocks as in Section 2. Its commutant is scalar, by commuting first with the diagonal idempotents and then with every upper block.

For the other pairs, an endomorphism identity such as $h_0A(v,x)=A(v,g_0x)$ gives a transporter $(1,1+t g_0,1+t h_0)$ over $k(t)$. In Section 3 the fixed first input forces $P=1$ and $SBL^{-1}=B$ for all $B$. Hence $S,L$ are the same scalar. The output action is scalar and the second input action is then scalar because the second input kernel is zero. With the second input fixed one obtains $S=1$, $P\otimes L=1$, and the same conclusion for the first input. To see the kernel assertions directly, test first against $U$ or $K$ and then against all $B$ or all $x$, using the two proper supports of $D$. Comparing coefficients of $t$ finishes the proof. Scalar paired endomorphisms do not imply that all simultaneous stabilizers are scalar.
