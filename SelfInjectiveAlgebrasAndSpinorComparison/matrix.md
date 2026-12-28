# Two orthogonal characters on one matrix algebra

Throughout this note $k=\mathbb F_3$. We use a nonsingular symmetric **bilinear** form $B$ and take the spinor norm of a reflection in $x$ to be the square class of $B(x,x)$. This is a sign over $k$. Changing to $B(x,x)/2$ affects the character off the special orthogonal group only. Write $\theta$ for this convention and $\Omega$ for the simultaneous kernel of determinant and spinor norm. All groups act on rational points.

## 1. Results

In a multiplication tensor comparison $T(xy)=R(x)S(y)$ put the orthogonal condition on $R$ alone. The other two maps are general linear. We strengthen [the matrix algebra and scalar factor construction](../FrobeniusMultiplicationAndSpecialOrthogonalComparison/matrix.md) by recovering all the auxiliary spaces from the metric on the **matrix block itself**.

**Theorem 1.** On $M_d(k)$ for odd $d$, special orthogonal comparison of multiplication tensors is equivalent to ordinary TI. Requiring $R\in\Omega$ instead gives a problem at least as hard as unrestricted special-linear TI under deterministic polynomial-time Turing reductions. On the explicit subfamily in Section 5 the latter equivalence holds in both directions, given the construction data.

**Theorem 2.** On $M_d(k)\times k$ one can realize an arbitrary orthogonal comparison with both characters transmitted by the same first map. In particular special orthogonal comparison still has its full power even when before using the scalar factor all first maps are already forced up to an overall sign and the original comparison. The construction has an exact common lift count.

These are statements about particular comparison groups. The second character in Theorem 1 is essential to the proof. It does not give a reduction to determinant alone.

### Sign conventions and elementary facts

For an isometry between two spaces presented in different frames, we specify isometries from a common reference to those spaces and take the character of the resulting endomorphism. The choices in the construction are explicit. For a fixed orthogonal group, one can factor an isometry into reflections by matching a nonsingular orthogonal basis one vector at a time using the difference or sum of two equal-norm vectors. At least one of these has nonzero norm, and a second reflection corrects a minus sign.

For completeness the reflection product rule is well defined. In the Clifford algebra with $x^2=B(x,x)$, conjugation by a nonsingular vector with an extra minus sign is its reflection. The squarefree ordered monomials in an orthogonal basis are a basis. Spanning follows by anticommutation and independence follows from the usual action by exterior multiplication plus contraction on the exterior algebra, since the ordered monomials applied to one give the exterior basis. Products representing the same isometry have the same parity by determinant and differ by an even element commuting with all vectors. An even element commuting with every basis vector is scalar, as conjugation by a basis vector negates just those even monomials containing it. Reversing the order of a product and multiplying by the original gives the product of the vector norms. Multiplication by a scalar changes this by a square. This proves the rule, including multiplicativity.

An isometry stabilizing a totally isotropic subspace $E$ acts there by some $D$, on its opposite quotient by $D^{-t}$ in paired bases and on $E^\perp/E$ by some $C$. Thus
$$
               \det R=\det C,\qquad \theta(R)=(\det D)\theta(C).       \tag{1}
$$
Indeed the remaining triangular kernel has odd order. On a hyperbolic pair the product of reflections in $e+tf,e+f$ scales the axes by $t^{-1},t$ and has spinor class $t$. Elementary additions have odd order. These generate the required linear action together with diagonal maps. This proves (1), also for two matched spaces using compatible Witt frames.

## 2. The metric

Start with an even-dimensional nonsingular symmetric space $(X,H_X)$ of dimension $n\ge4$, in common coordinates, and a symmetric trilinear table $C$ on it. Assume that the slices of $C$ are linearly independent and their span does not contain $H_X$. Both conditions will be supplied in the applications. Denote a simultaneous isometry of $H_X,C$ to the second input by $h$.

Put $d=2n+1$. Give $U=ku\perp X\perp P$ a form $H$ with $u$ of norm one and $P$ of dimension $n$. On $V=kv\perp(Y\oplus Z)$ take $J$ with $v$ of norm one, $Y,Z$ totally isotropic copies of $X$ paired by $H_X$. The space $P$ needs a nonsingular alternating form $\omega$ and a vector $p$ such that the common isometries of $H_P,\omega$ fixing $p$ are trivial. We also require a specific cancellation for the metric below.

Write $r=n/2$. Take $P=k[t]/((1+t^2)^r)$ with involution $t\mapsto-t$, and use $p=1$. Write $a=1+t^2$. The basis $a^i,t a^i$ for $0\le i<r$ follows from successive degrees. Let $\ell$ be $-2^r$ times the coefficient of $a^{r-1}$, with all odd basis terms ignored. Set
$$
            H_P(x,y)=\ell(\bar x y),\qquad
            \omega(x,y)=H_P(x,ty).
$$
The functional is invariant under the involution. The first form is nonsingular since any nonzero ideal contains $(a^{r-1})$ and $\ell$ does not vanish there. Multiplication by $t$ is invertible and skew-adjoint, so the second form is nonsingular alternating. A common isometry commutes with $t$, hence is determined by its image of $1$. Finally
$$
 H_P(p,(I+t)^{-1}p)=\ell((1-t)/(2-a))=-1                         \tag{2}
$$
by the truncated geometric series. Here $I+t$ denotes multiplication by $1+t$.

Use $M_d(k)=U\otimes V$ in matrix coordinates. Write $u^*,v^*$ for the coordinate functionals and $p^\flat=H_P(p,-)$. All forms are extended by zero outside their indicated summands. The notation $A(b,c;y,z)$ in the next display means evaluation on matrix arguments $b\otimes y,c\otimes z$. Define forms alternating in the first pair and alternating in the second pair by the following entries, extending by these alternations and zero elsewhere. Variables $x,y,z$ lie in the indicated copies of $X$.
$$
 \begin{aligned}
 A_1(u,x;v,y)&=H_X(x,y),\\
 A_2(b,c;y,z)&=\omega(b,c)H_X(y,z) &&(b,c\in P),\\
 A_3(b,x;y,z)&=(u^*+p^\flat)(b) C(x,y,z) &&(b\in ku\oplus P).
 \end{aligned}
$$
Here $y\in Y,z\in Z$ and $x\in X$. The matrix metric is
$$
                          B=H\otimes J+A_1+A_2+A_3 .
$$
All four terms are symmetric as pairings of matrices. One can separate $H\otimes J$ from the other terms by averaging under interchange of the two $U$ inputs.

The space $U\otimes Z$ is totally isotropic and $U\otimes v$ is perpendicular to it with restriction $H$. The cross matrix of $U\otimes Y$ with $U\otimes Z$ is invertible. In the split $(ku\oplus P)\oplus X$ its first diagonal block is $K\otimes H_X$ where $K=\operatorname{diag}(1,H_P+\omega)$, and the second is $H_X\otimes H_X$. The two off-diagonal blocks factor on the first side through the column and row of the covector $w=u^*+p^\flat$. In column notation $w^t K^{-1} w=0$ by (2). Hence the Schur complement is the original second diagonal block. This proves nondegeneracy independently of $C$.

## 3. Recovering every first map

By the unit identities every isotopy of a unital multiplication is
$$
                  R=L_a\phi,\qquad S=R_b\phi,\qquad T=L_aR_b\phi ,
$$
where $a,b$ are units and $\phi$ is an algebra isomorphism. Indeed $T(x)=R(x)b=aS(x)$ with $a=R(1), b=S(1)$ forces invertible multiplication operators. Cancelling the units gives the assertion. Every automorphism of $M_d(k)$ is inner by transport of matrix units. Thus its allowed first maps are all $G\otimes L$ in matrix coordinates. Each determines $a,\phi$ uniquely and leaves $b$ free.

Isometry of the symmetric-symmetric part forces $G,L$ to preserve their metrics up to reciprocal multipliers. The odd dimension forces both multipliers to be one by determinants over $k$. It remains to use $A=A_1+A_2+A_3$. No scalar summand or marked vector is used in the following argument.

**The second factor.** Regard the contractions on the $U$ side as skew operators of $V$ by $J$. Each preserves $Z$. The list includes the operators corresponding to $v^*\wedge \lambda$ for every covector $\lambda$ on $Y$, using $u-b,x$ for any $b\in P$ with $p^\flat(b)=1$. This makes $w(u-b)=0$, so the $A_3$ contribution vanishes. Every totally isotropic invariant subspace lies in $Z$. Indeed a vector with nonzero $Y$ component is sent by one of these operators to a vector with nonzero $v$ component and zero $Y$ component, which is nonsingular. An isotropic vector of $kv+Z$ already lies in $Z$. Thus $Z$ is intrinsic. The map $L$ acts on the middle line by a sign $\delta$, on $V/Z^\perp$ by $f$ and on $Z$ by its inverse adjoint with respect to $H_X$.

**The first factor.** Take all contractions on a $Y,Z$ pair, intrinsically on $V/Z^\perp,Z$ since the alternating terms vanish on $Z^\perp,Z$. These span precisely
$$
            k\omega\ \oplus\ (w\wedge X^*).
$$
Indeed the coefficient functions are $H_X$ and the independent slices of $C$, independent together by hypothesis. Within this space the forms of rank at most two are exactly the second summand. A nonzero coefficient on $\omega$ already has rank $n$ on $P$. Moreover the rank-$n$ forms are exactly the nonzero multiples of $\omega$. Adding $w\wedge x^*$ with $x^*\ne0$ increases that rank to $n+2$. Restrict to $P$ and eliminate its nonsingular block. The cross terms give no correction since they use one covector on $P$ and the inverse alternating matrix is skew. The remaining $u^*\wedge x^*$ has rank two. Consequently $G$ preserves $P$ by taking the perpendicular to the radical of $\omega$. It also preserves the line of $w$, obtained as the common intersection of the supporting two-planes in the covector space of all nonzero rank-two forms. Projecting the metric dual of this line to $P$ and its perpendicular shows that $G$ carries $p,u$ by the same sign $\epsilon$. It preserves $X$ with a map $g$.

Testing on $P,P,Y,Z$ forces exact preservation of $\omega$ because the paired action of $L$ on its two opposite subquotients preserves $H_X$ between them. Hence $G|_P=\epsilon I$ by cyclicity. Testing on $P,P$ and all of $V$ shows that $L$ preserves the alternating form with cross block $H_X$ between $Y,Z$ and radical $kv$. Thus it preserves $kv$. Together with $J$, this also separates $Y,Z$ by the two distinct eigenvalues of the alternating form relative to $J$ there. There is no shear.

The $u,X,v,Y$ entries now give $f=\epsilon\delta g$, using orthogonality of $g$. In particular the same $f$ acts on $Z$. The $u,X,Y,Z$ entries give precisely that $h=\epsilon g$ transports $C$ and preserves $H_X$. Conversely the formulas satisfy every entry. Thus on the full matrix algebra all the first maps are exactly
$$
                R=\alpha R_h,\qquad
 R_h=(1\oplus h\oplus I_P)\otimes(1\oplus h\oplus h),
                   \qquad \alpha=\pm1.                           \tag{3}
$$
The two choices of simultaneous signs on $G,L$ realizing a given first map are not counted twice. Indeed $\alpha$ is read off from $u\otimes v$, and then $h$ is read off from $X\otimes v$.

## 4. Reading the two characters

In choosing frames on the two sides, match $E=U\otimes Z$ in its given coordinates and use the displayed $U\otimes v$ as middle space. Complete to paired Witt frames by solving the duality equations and subtracting half the Gram matrix of the resulting partner vectors in the isotropic directions, first making the partners perpendicular to the middle. The abstract Gram matrix in these frames is common. Formula (1) applies to the cross map.

On $E$ the determinant of $R_h$ is $(\det h)^{n+d}=\det h$. On the middle its map is $1\oplus h\oplus I_P$. Hence
$$
                 \det R_h=\det h,\qquad
                 \theta(R_h)=(\det h)\theta(h).                   \tag{4}
$$
The two signs determine the two original characters. Multiplication by $-I$ on this odd-dimensional matrix algebra changes the first sign, and multiplies the second by the known discriminant of $B$. In particular asking only for positive determinant is equivalent to asking for any comparison. This last assertion holds on **all** odd degree full matrix algebras, by negating the first and output maps. Ordinary TI suffices by naming the metric.

To keep both characters free of this choice, use $M_d(k)\times k$ with metric
$$
              ((x,s),(y,t))\longmapsto
              B(x+s m_0,y+t m_0)+\xi st,\qquad m_0=u\otimes v .
$$
Take $\xi=\pm1$ making the determinant a square. The two simple algebra blocks cannot permute. The cross term forces the scalar entry of the first map to be exactly $\alpha$ in (3). Use the shear $(x,s)\mapsto(x+s m_0,s)$ to choose frames, and then the preceding Witt coordinates. The whole dimension is even and the discriminant is square, so simultaneous negation contributes neither character. Formula (4) now holds on every lift. Each $h$ has exactly $2|(M_d(k)\times k)^\times|$ full comparison lifts before any character requirement. This proves the transmission statement.

For an arbitrary diagram with one measured orthogonal space, use [the polarizable construction, Sections 2–4](../FrobeniusMultiplicationAndSpecialOrthogonalComparison/circuits.md). In each hyperbolic family choose an even number of copies, enlarging the scalar family by two at a time to achieve the required nonzero dimension modulo three. Formula (1) makes their total spinor contribution trivial. The three copies of the original metric contribute precisely the original determinant and spinor norm, and the fixed markers contribute neither. Both inputs use common metric frames. Thus an arbitrary request for the two original characters can be made on this one multiplication tensor by (4), keeping the exact lift factor since the simultaneous trilinear construction is bijective. This proves Theorem 2.

## 5. A special-linear problem using the second character

Use [the local-algebra sign reduction](../IntermediateProblemsInTensorOrientation/fourteen-signs.md) and [the common symmetric table construction](../DeterminantInformationFromClassicalTensorComparisons/twelve-oracles.md). They give the following starting problem equivalent under constant-query polynomial-time reductions to unrestricted special-linear TI. Given a concise symmetric trilinear table $D$ on a based space $W$, test for a simultaneous linear comparison of positive determinant. The specific tables can be taken on $A\oplus A\oplus A^*$ for even-dimensional commutative local algebras $A$ with scalar residue field, by symmetrizing the block $(x,y,\lambda)\mapsto\lambda(xy)$. The cited centroid argument recovers $A$ and proves equality of attainable determinant sets. Conversely a determinant on one diagram space reduces to special-linear TI.

Take $X=W\oplus W^*$ hyperbolic and let $C$ be $D$ pulled back by projection onto $W$. In this application $C$ has a radical, so we must check the argument of Section 3 with care. The common radical is exactly $W^*$. The span of the $Y,Z$ contractions on the first side is now $k\omega\oplus(w\wedge W^*)$, where here the covectors on $W$ are extended by zero on the second summand. Indeed $H_X$ is outside the span of these slices and the remaining slices span the full covector space on $W$ by conciseness. The proof of Section 3 needs only that this covector space has dimension at least two. The rank tests and the intersection of the supporting planes are unchanged. The $u,X,v,Y$ entries use the full nonsingular $H_X$ and still force the full map $f$. Thus (3) and (4) hold without any additional choices of first maps.

Every $h$ preserves the radical $W^*$ and induces on the quotient an ordinary comparison $g$ of $D$. Conversely all such $g$ extend by the hyperbolic action, with arbitrary allowed skew shear. By (1),
$$
                  \det h=1,\qquad \theta(h)=\det g .
$$
There are $3^{\binom{\dim W}{2}}$ such $h$ for each $g$ by counting skew matrices. On $M_d(k)$ alone the requirement $\det R=1$ now forces $\alpha=1$ in (3). The extra requirement $\theta(R)=1$ is **exactly** $\det g=1$. The number of lifts per successful $g$ is the skew factor times $|\mathrm{GL}_d(k)|$, since the remaining right unit is free. This gives the upper-endpoint hardness of Theorem 1, and the reverse reduction on this family given its data. The first metric for the matrix algebra alone may also be made the identity by multiplying both metrics by the same scalar in odd dimension to get square discriminant, then using the same final coordinate change on their common Witt model. Such scaling does not affect the spinor norm on determinant-one maps.

Finally the ordinary lower bound for determinant-only comparison in Theorem 1 follows by using the trilinear diagram construction with an extra fixed measured line beside an arbitrary ordinary TI input. Equations (3) and (4) give equivalence of ordinary feasibility, and $\alpha$ can always supply the desired determinant. This finishes the proof.

**Scope.** It would be incorrect to discard the spinor condition in the special-linear reduction. On that very family every ordinary simultaneous comparison has a positive first-mode lift regardless of its input determinant. The argument also makes no claim that a general spinor request on an arbitrary tensor reduces to special-linear TI.
