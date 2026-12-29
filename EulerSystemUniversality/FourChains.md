# Four is the first full block length admitting arbitrary matrix tuples

We ask for two endomorphisms whose entire pencil has one constant Jordan type, with **all blocks of one size**. We give an integral construction of size four preserving every simultaneous intertwiner and invariant submodule of an arbitrary input tuple. Four is optimal for such an encoding, even over $\mathbb C$. Indeed a simple pair with full blocks of size three is controlled by a single endomorphism and has dimension three over an algebraically closed field.

This improves both the block length and the multiplier for pairs in [Integral nilpotent pencils](ConstantPencils.md). For the connection with the anonymous project *gln* see [the three-puncture argument](UnipotentTriples.md) and the source files [Fuchs criterion](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/RiemannHilbert/FuchsCriterion.lean) and [local fundamental matrix](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/TameSystems/LocalFundamentalMatrix.lean). The construction itself uses only linear algebra.

## 1. The result

Let $R$ be any commutative ring and $V$ any finite free $R$-module. Fix $q\ge1$ and $n\ge1$ with $q\le 3n^2$. From any ordered $q$-tuple of endomorphisms on $V$ we construct $A,B$ on $V^{\oplus 8n}$ using fixed integer polynomials. For pairs and triples the multiplier is eight, the smallest possible for a full pencil of block length four.

1. For every $xR+yR=R$, the matrix $xA+yB$ is conjugate over $R$ to a direct sum of nilpotent blocks of size four. The matrix $(I+xA)(I-yB)^{-1}$ is conjugate to a direct sum of unipotent blocks of size four.
2. The simultaneous invariant submodules of $A,B$ are exactly the $8n$-fold repetitions of invariant submodules for the input tuple, including submodules which are not summands. The simultaneous intertwiners between outputs on two modules are precisely the $8n$-fold repetitions of intertwiners between inputs.
3. These correspondences hold also for the additive triple $A,B,-A-B$ and for the product-one triple $I+A,(I-B)^{-1},((I+A)(I-B)^{-1})^{-1}$. They commute with base change.

## 2. Two chains

Take a finite free module $L$, two invertible endomorphisms $U,W$ of $L$ and three arbitrary endomorphisms $X,Y,Z$ of $L$. Use the following operators on $L\oplus L$:
$$
 K=\begin{pmatrix}X&U\\Y&Z\end{pmatrix},\qquad
 R_0=\begin{pmatrix}0&0\\I&0\end{pmatrix},\qquad
 D=\begin{pmatrix}W&0\\0&0\end{pmatrix},\qquad
 E=\begin{pmatrix}0&0\\0&W\end{pmatrix}.
$$
Write $F=D+E$ and $H=R_0 D=E R_0$. Then $R_0^2=ED=0$ and $R_0 F=F R_0$. No commutation is required among the original five endomorphisms.

On four successive levels each equal to $L\oplus L$ take
$$
 A=\begin{pmatrix}
 0&0&0&0\\ I&0&0&0\\0&I&0&0\\0&0&I&0
 \end{pmatrix},
 \qquad
 B=\begin{pmatrix}
 0&E&-K&0\\
 0&-R_0&-F&K\\
 0&0&R_0&D\\
 0&0&0&0
 \end{pmatrix}.
 \tag{1}
$$
The main identity is a polynomial similarity. Put
$$
 S(t)=\begin{pmatrix}
 I&0&-tE&tK+t^2 H\\
 0&I&tR_0&tD\\
 0&0&I&0\\
 0&0&0&I
 \end{pmatrix}.
$$
By block multiplication
$$
 S(t)(A+tB)=A S(t).
 \tag{2}
$$
Indeed both sides have first block row zero and remaining rows equal to the first three rows of $S(t)$. The terms of degree two use $ER_0=R_0D=H$ and $ED=R_0^2=0$. Consequently $(xA+yB)^4=0$ as a polynomial identity by homogenization. Moreover $B^3$ has a single nonzero block at $(1,4)$, namely
$$
 -HK-KH=-\begin{pmatrix}U W&0\\ W X+Z W&W U\end{pmatrix}.
 \tag{3}
$$
To see this, the only possible nonzero blocks of $B^2$ are in its first row and last column since the middle two-by-two submatrix squares to zero. Its first row has blocks $-ER_0$ and $-EF-KR_0$ at positions two and three. Multiplication by the last column of $B$ gives (3). This block is invertible, so $B$ has full blocks of size four in every residue field.

## 3. Global conjugacy

Write $N=xA+yB$ for a unimodular pair. The kernel is globally free. Its parametrization by $v,w\in L$ gives the following four levels:
$$
 \begin{pmatrix}
 -xy Xv-y U w & -xy Yv-y Zw-y^2Wv\\
 -xy Wv&0\\
 0&0\\
 x^2 v& xw
 \end{pmatrix}.
 \tag{4}
$$
Substitution gives a map into the kernel. For completeness, reduce at any maximal ideal. If $x$ survives, (2) gives full chains and the last level in (4) has independent free parameters. If $x$ vanishes, $y$ survives and (3) gives full chains, while the first level of (4) has independent free parameters by invertibility of $U,W$. Thus (4) gives a basis of the kernel over every residue field after choosing bases of $L$.

Locally at each maximal ideal lift generating vectors of the residue-field chains. The lifted vectors and their first three images under $N$ form a basis since their determinant is a unit there. As $N^4=0$, these are genuine chains and the kernel commutes with reduction. Thus (4) is an isomorphism onto the kernel locally, hence globally, and $\operatorname{im}N^3=\ker N$ globally as well. Lift the free basis of (4) through $N^3$. These lifts and their three successive images form a global basis, since they do so over every residue field by independence of the last members of the chains. This proves conjugacy over $R$.

For $T=(I+xA)(I-yB)^{-1}-I=N(I-yB)^{-1}$ the resolvent is
$$
 (zI-T)^{-1}=(I-yB)\sum_{j=0}^3 z^{-j-1}
      \big(xA+(1+z)yB\big)^j
$$
because $(zI-T)(I-yB)=zI-(xA+(1+z)yB)$. Comparing coefficients of $z^{-4}$ and $z^{-5}$ at infinity gives
$$
 T^3=(I-yB)N^3,\qquad T^4=0 .
$$
Thus $\operatorname{im}T^3=(I-yB)\ker N=\ker T$, with the same freeness after all base changes. The preceding lifting argument applies. The inverse of $I+T$ has the same type since its difference from the identity is $-T(I+T)^{-1}$.

## 4. Recovering the inputs

We show that the unital algebra of the two chains contains all eight-by-eight matrix units and recovers $U,W,X,Y,Z$ in the corners. For an invertible square matrix, its inverse is a polynomial in that matrix by Cayley–Hamilton, as the constant coefficient of its characteristic polynomial is a unit. Likewise for a matrix supported on a diagonal corner and invertible there, both the corner identity and the corner inverse can be recovered using positive powers.

By (3), $B^3 A^3$ has the invertible block $-HK-KH$ at level $(1,1)$ and is otherwise zero. Its corner inverse times $B^3$ gives the level matrix unit $(1,4)$. Powers of $A$ on either side give every level matrix unit. We may now read and multiply arbitrary level blocks of $B$ in a single corner.

Write $e_{ij}$ for matrix units within a level. We obtain $e_{21}=R_0$ and $e_{11}=DF^{-1}$, hence $e_{22}$. The upper right corner of $K$ gives $e_{12}\otimes U$. Multiplying by $e_{21}$ recovers an invertible diagonal corner with entry $U$. Its corner inverse now gives $e_{12}$ by multiplying with the isolated upper right block. Thus all matrix units and all five original endomorphisms in them are recovered.

Take $L=V^{\oplus n}$, take $U$ to be the identity plus the upper shift on these copies, and $W$ the identity plus the lower shift. Subtracting the identities recovers the two shifts and hence all $n$-by-$n$ block matrix units. For example the product of their $(n-1)$st powers in this order gives the first diagonal unit. Place the $q$ input matrices in distinct entries across $X,Y,Z$, filling the unused entries with zeros.

The generated algebra therefore contains every $8n$-by-$8n$ matrix unit with identity entries on $V$ and has access to every input matrix in every corner. This proves the submodule assertion, since the reverse inclusion holds directly from the displayed formulas. For intertwiners take their graphs in the direct sum. Encoding a direct sum is the direct sum of encodings after regrouping the copies. An invariant graph is a repetition of an input invariant submodule, necessarily a graph since its first projection is an isomorphism. Conversely every repeated input intertwiner intertwines both shifts.

The product-one triple generates the same unital algebra, since inversion of a unipotent with fourth-power-zero difference from one is polynomial. The additive assertion is immediate.

## 5. Why three is too small

Let $k$ be algebraically closed. Suppose $A,B$ on a nonzero finite-dimensional space have no common nonzero proper invariant subspace, and every nonzero coefficient pair gives full nilpotent blocks of size three. Write the dimension as $3r$. Simplicity implies
$$
 \ker A\cap\ker B=0,\qquad \operatorname{im}A+\operatorname{im}B=k^{3r}.
$$
Thus $W=\operatorname{im}A\cap\operatorname{im}B$ has dimension $r$.

In the identity $(A+tB)^3=0$ the coefficient of $t$ is $A^2B+ABA+BA^2=0$. Multiplying on the right by $A^2$ gives $A^2BA^2=0$. Since $\operatorname{im} A^2=\ker A$ and $\ker A^2=\operatorname{im}A$, we obtain $B\ker A\subseteq W$. This has dimension $r$ by injectivity of $B$ on $\ker A$. Exchanging $A,B$ gives
$$
 B\ker A=W=A\ker B.
$$
For $w\in W$ define $u(w)\in\ker A$ and $v(w)\in\ker B$ by
$$
 Bu(w)=-w,\qquad Av(w)=w .
$$
These are linear isomorphisms onto the two kernels. The kernel of $A+B$ is exactly the space of $u(w)+v(w)$ by dimension. Moreover
$$
 AW\subseteq\ker A,\qquad BW\subseteq\ker B,\qquad (A+B)W\subseteq\ker(A+B).
$$
The first two follow from $W\subseteq\operatorname{im}A\cap\operatorname{im}B$ and the cubic identities. For the third use $w=(A+B)v(w)$ and $(A+B)^3=0$. Since the two kernels are disjoint, there is one endomorphism $M$ of $W$ with
$$
 Aw=u(Mw),\qquad Bw=v(Mw).
$$
This $M$ is injective by the common kernel condition. Now $W\cap\ker A=0$. If $w=u(s)+v(t)$ belongs to $W$, then $Aw=t\in W\cap\ker A=0$, forcing $w=0$. Thus the three spaces $\ker A,\ker B,W$ give a direct decomposition.

An eigenline of $M$ together with its two images under $u,v$ is an invariant three-dimensional space. Simplicity forces $r=1$. For block size two, $AB+BA=0$ makes $\ker A$ invariant under both generators, so simplicity is impossible. Block size one permits only the one-dimensional simple module. Therefore none of these smaller block lengths can encode arbitrary matrix tuples while preserving simplicity by repetitions. Indeed the two opposite shifts give simple input pairs in unbounded dimension.

## 6. Why eight copies are necessary

There is also a dimension obstruction, independent of simplicity. Consider a pencil over an algebraically closed field with all blocks of size $m$ and precisely $r$ blocks for each nonzero coefficient pair. On the projective line of directions let $\mathcal F_i$ be the kernel bundle of
$$
 (xA+yB)^i : \mathcal O^{mr}\longrightarrow \mathcal O(i)^{mr}.
$$
These are subbundles of ranks $ir$ for $0\le i\le m$, by constant rank. For $1\le i\le m$ the $(i-1)$st power gives isomorphisms
$$
 \mathcal F_i/\mathcal F_{i-1}\simeq\mathcal F_1(i-1)
$$
as is seen on every fibre by the full chains. Taking degrees and summing gives
$$
 0=m\deg\mathcal F_1+r m(m-1)/2.
$$
Thus if $m$ is even, $r$ is even. In particular for $m=4$ the output dimension is divisible by eight. Applying this to scalar inputs gives the lower bound for a fixed positive dimension multiplier. The argument applies to constructions over arbitrary rings required to work after base change, by taking an algebraically closed field as base.

## 7. Invariant planes and the three-puncture system

For any input rank $h$, the invariant subbundle functor at rank $8nh$ for the output is isomorphic to the input invariant subbundle functor at rank $h$. Local direct summands correspond under repetition, since a repeated quotient is locally projective exactly when the single quotient is. All identifications are natural on test rings. This gives the same assertion for flags. In particular one may take the initial tuple of [the projective scheme construction](InvariantPlanes.md).

In the connection $d-A\,dt/t-B\,dt/(t-1)$ all three residues have full blocks of size four. The proofs in [Three unipotent monodromies](UnipotentTriples.md) apply since the residues are nilpotent. Over $\mathbb C$ the monodromy algebra equals the residue algebra and the local monodromies have full unipotent blocks of size four. In every prime characteristic $p$, including two and three, each of $A,B$ is recovered from its logarithmic curvature value $D-D^p$ by summing the successive $p$-power iterates, which telescope for nilpotent $D$. This transfers the invariant-plane assertion to these tests. We do not identify the explicit product-one triple with the analytic monodromy matrices.

These are informal proofs.
