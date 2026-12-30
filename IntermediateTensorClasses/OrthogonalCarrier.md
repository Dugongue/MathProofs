# An orthogonal determinant and local algebras with one-dimensional socle

Work over $k=\mathbf F_3$. Use $P_j$ for three-tensor comparison with determinant one on the first $j$ factors. Let $Q$ denote comparison of based spaces with arbitrary linked tensor data of bounded order, a designated nonsingular symmetric bilinear form on one role $V$, and determinant one required on $V$. The form must be transported exactly.

Write $T_1$ for the raw comparison of [Socle dimension, §1](SocleDimension.md). Require the first sign when both tensors are isotopic to multiplication of commutative local unital algebras with residue $k$ and socle dimension one. Otherwise use ordinary comparison. In $T_1[s]$ add to the activation test that $J^s\ne0$ and $J^{s+1}=0$ for the radical $J$, with $J^0=R$. For $L7$ add instead the condition $s=3e$ with $e=\dim J/J^2\ge2$. These conventions identify $T_1$ with the earlier $L5$ and $T_1[3]$ with $L6$.

**Theorem.** With deterministic polynomial-time many-one equivalence, for each fixed $s$,
$$
\begin{aligned}
 T_1[s]&\equiv P_0 &&(0\le s\le3),\\
 T_1[s]&\equiv T_1\equiv L7\equiv Q &&(s\ge4).
\end{aligned}
$$
Also $P_0\le Q\le P_1$. Thus the problem of eliminating the sign for all such local algebras is already present in a symmetric four-linear form, even in characteristic three. The theorem gives no separation of the endpoints. We include the low-degree and length-changing arguments for continuity with the earlier local-algebra reductions.

## 1. From a Frobenius algebra to an orthogonal determinant

Use the recognition, frame correction and isotopy calculation of [Socle dimension, §1](SocleDimension.md). In the active case only even algebra dimension $N$ needs attention. Write $S=\operatorname{Ann}(J)$ and take a linear functional $\ell$ nonzero on $S$. Then $B(x,y)=\ell(xy)$ is nonsingular. Every nonzero ideal meets $S$, by taking the last nonzero product with radical powers. Consequently the radical of $B$ is zero.

For any unital isomorphism $\phi:R\to R'$ there is a unique $u$ such that $\ell'\phi=\ell(u\,{-})$ by nonsingularity. It is a unit since the functional is nonzero on $S$. Write $\lambda$ for its residue. The group $1+J$ has odd order, so take $v\in 1+J$ with $v^2=\lambda/u$. The map $h(x)=\phi(vx)$ has
$$
             h(ax)=\phi(a)h(x),\qquad B'(hx,hy)=\lambda B(x,y).
$$
Conversely any invertible module map satisfying the first identity is of this form for some unit $v$. Its determinant is $\det\phi$ since $N$ is even.

Use a regular module role carrying $h$, separate from the algebra role carrying $\phi$. Include the module action and the pairing into a free one-dimensional role to allow a similarity factor. On the exterior square of the module the induced pairing is nonsingular, as it is the exterior square of the identification with the dual. Its multiplier is one, and
$$
                  \det(\bigwedge^2h)=(\det h)^{N-1}=\det\phi .
$$
Include the exterior product map so the induced action is forced. This gives a $Q$ instance. Any known sign shift from raw frames is absorbed by changing the target basis of the designated role in every datum. A pinned line serves for an ordinary branch. The upper bound on $Q$ uses [three-character packing](../DeterminantCharacterReductions/ThreeCharacters.md), and its lower bound uses a pinned role.

## 2. Short radicals

For $s=0$ the algebra has dimension one. For $s=1$ it is the dual numbers and reflecting the radical changes the sign. For $s=2$ one has $J^2=S$ and there exists $x\in J$ with $x^2\ne0$ by polarization. Here and below, if $xJ\subseteq S$, $xJ^2=0$ and $x^2\ne0$, write
$$
                J=kx\oplus\ker(x\cdot:J\to S).
$$
The second summand contains $J^2$ and annihilates $x$. Reflecting $x$ while fixing that summand and $1$ is an algebra automorphism.

For $s=3$ put $D=J^2$. Then $D^2=0$ and $A=\operatorname{Ann}(D)=D^\perp$ for the pairing above, since $aD$ is an ideal. We have $D\subseteq A\subseteq J$ and $AJ\subseteq S$. Multiplication on $A/D$ with values in $S$ is nonsingular by double orthogonality. If $A\ne D$ use the same reflection. If $A=D$, take paired bases on $D,R/D$ for $B$. In these frames any isomorphism has determinant $\lambda^{\dim D}$, since the matrix of its pulled-back pairing on these two layers differs by multiplication by $u$ on $D$. That operator has determinant $\lambda^{\dim D}$ by the radical filtration. Normalize the socle generator by $\ell=1$ on it. The scalar on this generator is exactly $\lambda$. Thus any necessary sign is either fixed or imposed by marking a socle vector with the required target sign. Include all frame changes. Incompatible invariant dimensions give a negative instance.

These tests use standard linear algebra and ordinary tensor comparison. The default branch with a nonsquare format gives the reverse reduction to every $T_1[s]$.

## 3. A cubic subspace for linked data

For the converse assume $n=\dim V$ is even and at least two, adjoining pinned orthogonal lines as necessary and retaining the original role by inclusion. We use ordinary symmetric powers. Symmetric multilinear forms will mean **linear functionals on symmetric powers**, with no factorial division.

Present the linked data as linear arrows, vectors and bilinear maps on named spaces. Tensor product roles with their canonical bilinear maps and dual roles with perfect evaluation pairings suffice for this conversion. Pin the scalar role. Make both inputs of any bilinear map distinct by adding a copy tied by an identity arrow, and likewise separate the ends of a linear loop. Omit zero spaces after the corresponding format checks. Call the role spaces $X_i$. Include a new line $kz$ and a distinct line $kt_f$ for each operation. Write $X$ for the sum of all these spaces including the new lines.

Take in $\operatorname{Sym}^3 X$ the sum of the following subspaces, using a different tag for each operation.
$$
\begin{array}{ll}
t_f(xy-zf(x,y)) & \text{for a bilinear map, spanned over its inputs},\\
t_f^2(x-f(x)) & \text{for a linear map, spanned over its input},\\
k\,t_f^2(z-v) & \text{for a vector }v .
\end{array}
$$
Under maps preserving the individual spaces, equality of these subspaces is precisely transport of the data by the original role maps divided by the scalar $a$ on $z$. Indeed the graph projections to the input monomials are isomorphisms, and the tag degrees separate the graphs. In particular the determinant on $V$ is unchanged since $n$ is even.

To force the individual spaces, index **all** summands of $X$ by $i$, including the new lines. Put $D=\dim X$. Give each summand a private space $B_i$ of dimension greater than $D$, with the intervals $[\dim B_i,\dim B_i+D]$ pairwise disjoint, using consecutive multiples of $D+1$. Let $W=X\oplus\bigoplus B_i$. Add all $(\operatorname{Sym}^2 X_i)B_i$ to the graphs to obtain $H_0\le\operatorname{Sym}^3 W$.

For $w\ne0$ examine the dimension of $\{v:w^2v\in H_0\}$. If $w$ has a private component, the terms of private degrees three and two successively force the private and original parts of $v$ to vanish. If $w\in X$ has more than one nonzero component, its square has a mixed term and the private component of $v$ must vanish. The dimension is at most $D$. For $0\ne w\in X_i$ precisely $B_i$ is allowed in the private part, so the dimension lies in the indicated interval. The same test works in a larger space with unused variables, since a nonzero product using such a variable has positive degree in the extra variables. Thus every $X_i$ is recovered. Restriction to $\operatorname{Sym}^3 X$ recovers the graphs. The common polynomial divisor of $H_0$ is a unit by the presence of private monomials on disjoint sets of variables. Any transporter of the named system extends to this construction by the identity on added spaces, using the forced maps on any tied copies.

## 4. Embedding the form in every even degree at least four

Fix $s=2r$ with $r\ge2$. Add distinct new variables $p,q,z_0,z_1$ and a space $Z$ of dimension $\dim W+8$. Set
$$
 U=kp\oplus kq\oplus W\oplus kz_0\oplus kz_1\oplus Z,\qquad
 K=kp^r+p^{r-1}V+kq^r\ \le\operatorname{Sym}^r U .
$$
Define
$$
 H=K\operatorname{Sym}^{r-1}U+z_0^{2r-4}H_0+E
 \ \le\operatorname{Sym}^{2r-1}U,\qquad
 E=\begin{cases}0&r=2,\\ k(p+q)z_1^{2r-2}&r\ge3.\end{cases}
$$
Two observations will be used repeatedly.
* Every monomial in $H$ has at most $r-1$ factors from $Z$.
* The space of $b\in\operatorname{Sym}^rU$ with $b\operatorname{Sym}^{r-1}U\subseteq H$ is exactly $K$. Indeed multiply by a fixed variable in $Z$ to the power $r-1$. The portion involving $Z$ must belong to the monomial ideal generated by $K$, in a basis containing a basis of $V$. None of its generators uses $Z$, so $b\in K$.

Let $Y=(\operatorname{Sym}^{2r-1}U/H)^*$ and $L=U\oplus Y$. Define $F$ on $\operatorname{Sym}^{2r}L$ as follows.

1. On one $Y$ factor use evaluation on the remaining product modulo $H$. On two or more use zero.
2. On pure $U$ monomials put
$$
 F(p^{2r})=F(q^{2r})=1,\qquad F(p^{2r-2}vw)=B_V(v,w)\quad(v,w\in V),
$$
where $B_V$ is the designated form. Set all other basis monomial values to zero.

This functional is concise in degree one and recovers $Y$ intrinsically. Indeed for $x\in Y$ the map $y\mapsto F(xy\,{-})$ on $L$ has rank at most $\dim U$. A nonzero such $x$ has nonzero contraction by the definition of $Y$. If $x=u+\eta$ with $0\ne u\in U$, restrict $y$ to $Y$ and the remaining product to $\operatorname{Sym}^{2r-2}Z$. The transposed map is injective there, since $b\mapsto ub\bmod H$ is injective by the first observation and the polynomial ring has no zero divisors. Its rank exceeds $\dim U$ by the choice of $Z$.

Suppose $f:L\to L'$ carries $F$ to $F'$ up to a multiplier $\lambda$, with $F'f^{\otimes 2r}=\lambda F$. It preserves $Y$ and induces $g$ on $U=L/Y$. Evaluation against $Y$ recovers $H$, and hence $K$. The pairing on $K$ induced by $F$ is well defined independently of lifts of $U$ to $L$. Replacing one factor by a vector of $Y$ leaves the other element of $K$ intact, so evaluation is zero by the definition of $H$. The pairing has matrix $\operatorname{diag}(1,B_V,1)$ in the indicated decomposition.

The line $kp$ is the unique line $kw$ with $\dim(w^{r-1}U\cap K)>1$. For $w$ with nonzero $q$ coordinate, reduce $w^{r-1}v$ modulo $p$. The image must lie on the $q^r$ line and multiplication modulo $p$ is injective on $U/kp$. The possible kernel vector $v=p$ is excluded by the $pq^{r-1}$ term. For $w$ independent of $p$ with zero $q$ coordinate the product has no $q^r$ term, so divisibility by $p$ forces $v\in kp$. At $p$ the dimension is $n+1$.

Consequently $gp=\alpha p'$ and $\lambda=\alpha^{2r}=1$. In $K$ the elements divisible by $p$ form $kp^r+p^{r-1}V$. Orthogonal complementation inside this subspace recovers $p^{r-1}V$ from $p^r$, and complementation of the whole subspace inside $K$ recovers $kq^r$. Thus $gV=V'$, $gq=\beta q'$, and $g|_V$ is an isometry, using $\alpha^{2r-2}=1$. Here a linear form whose $r$th power lies on the $q^r$ line is proportional to $q$ by divisibility, including when three divides $r$.

For $r\ge3$ we also have $\alpha=\beta$. In the polynomial ring let $I=(p,q)$. The image of $H\cap I$ in $I/I^2$ is exactly the line generated by $(p+q)z_1^{2r-2}$, since $K\subset I^2$ and the term using $H_0$ contains neither variable. Its image under $g$ has coefficients $\alpha,\beta$ times the same nonzero power of $gz_1$ modulo $I'$. This proves equality.

Now reduce $H$ modulo $I$. It gives $z_0^{2r-4}H_0$. For $r>2$ the common divisor recovers the $z_0$ line, so division recovers $H_0$ up to a harmless overall scalar. For $r=2$ it is already $H_0$. Section 3 recovers the named data and the action on $V$ divided by the scalar on $z$. This division retains the isometry and determinant. Conversely a comparison of the original system extends by Section 3, the identity on all further variables of $U$, and the inverse dual of the induced quotient map on $Y$. It carries $F$ exactly.

## 5. The determinant on the algebra

Regard $F$ as specifying the algebra
$$
 R(F)_i=\operatorname{Sym}^i L/
 \{b:F(b\operatorname{Sym}^{2r-i}L)=0\},\qquad 0\le i\le 2r,
$$
with higher powers killed. The kernels form a homogeneous ideal by multiplication. The algebra is generated in degree one, has perfect pairings in complementary degrees, and has socle exactly its top line. In fact every nonzero lower homogeneous element has nonzero product with a positive degree element, and the socle is graded. Use top coordinate $F$ and degree-one space $L$. The radical powers are the sums of grades from the given degree on. An ungraded isomorphism induces an isomorphism of these graded algebras, hence a similarity of $F$ with multiplier its scalar on top. Conversely such a similarity gives a graded isomorphism by the definitions. The determinant of any algebra isomorphism is that of its associated graded map.

Here is the middle degree calculation. Before quotienting, products with at least two $Y$ factors are killed. The space of terms $M_0=Y\operatorname{Sym}^{r-1}U$ is totally isotropic and the annihilator of $M_0$ in $\operatorname{Sym}^rU$ is precisely $K$, by Section 4. The restriction to $K$ is nonsingular. Hence a radical vector has pure $U$ projection in $K$, and pairing with $K$ then forces that projection to be zero. In the middle quotient the image $M$ of $M_0$ has
$$
               M^\perp/M\simeq K,\qquad R(F)_r/M^\perp\simeq M^* .
$$
Both identifications respect the induced maps, including maps with a shear from $U$ to $Y$. In particular the middle dimension is $2\dim M+n+2$, even. The other grades come in pairs, so the total dimension is even.

Use dual frames on opposite grades. In the middle use any basis on $M$, the displayed basis on $K$ with the given frame of $V$, and lifts of the dual basis of $M$ in that order. These choices use only linear algebra. Since the multiplier is one, all dual contributions cancel. The determinant left on $K$ is
$$
             (\alpha\beta)^r\,\alpha^{(r-1)n}\det(g|_V)=\det(g|_V).
$$
Indeed $n$ is even and either $r$ is even or $\alpha=\beta$. In the multiplication tensor the unit factors are neutral by even dimension. This proves the equivalence with $Q$ for every fixed even $s\ge4$. All symmetric powers used here have bounded degree for fixed $s$, so the constructions have polynomial size and time. Distinct intrinsic dimensions at the two ends yield a fixed negative instance.

## 6. Odd lengths and the tangent condition

Start with the degree-four construction. Write $J$ for its radical and $\omega$ for its specified socle generator. For odd $s\ge5$ attach $b$ strings of powers $t_i,\ldots,t_i^{s-1}$, retaining the old unit and declaring
$$
       t_i^s=\omega,\qquad t_iJ=0,\qquad t_it_j=0\quad(i\ne j).
$$
Products past the top vanish. These rules are associative since all mixed products involving the common top and a radical vector vanish. The socle stays $k\omega$, as multiplication by each $t_i$ detects every component on its string. The new radical $D$ satisfies $D^s=k\omega$ and $D^{s+1}=0$. The dimension stays even and the tangent dimension increases by $b$.

In $D/D^2$ the old tangent is exactly the locus with zero $(s-1)$st power modulo $D^s$. Indeed $J^{s-1}\subseteq k\omega$ and the separate string coefficients are detected independently. On the quotient by this old tangent the $b$ string generators are carried by a monomial matrix. Distinct images have zero product, so their linear string supports are disjoint by looking at the coefficients of each $(t_j')^2$. Invertibility makes the supports singletons.

For any old radical element its image has string components only in the highest pretop powers. To see this, multiply by the images of the $t_i$. On each string one of these has order one, so any nonzero component of order less than $s-1$ would give a nonzero product below the common top. Projection onto the old radical therefore gives a multiplicative map $J\to J'$ carrying the top isomorphically. Its kernel is zero, since any nonzero ideal meets the socle. Equal dimensions give an isomorphism after adjoining the unit. In particular it fixes the specified top by Section 4. If $\nu_i$ is the leading string coefficient of the image of $t_i$, taking $s$th powers now gives $\nu_i^s=1$, hence $\nu_i=1$.

For the determinant, factor out the fixed top. In the decomposition into the old radical modulo top and the string space, the lower left block has image in the highest pretop powers. The upper right block vanishes there because $(J')^{s-1}\subseteq k\omega'$. Writing the four blocks in row order as $A,B,C,D_0$, elimination gives $D_0-CA^{-1}B$. The correction has image in the highest pretop layer and vanishes there. Thus the string block remains triangular by increasing powers and its diagonal layers are the same permutation $s-1$ times, giving determinant one. The remaining determinant is precisely the old one. Every old isomorphism extends by fixing the strings in their given order.

Take $b=1$ for fixed odd $s$. For $L7$ take $b=1$ or $2$ so the new tangent dimension $e$ is odd, and use $s=3e$. This length is polynomial since only the degree-four algebra is formed by symmetric powers. The strings preserve both the sign and its realizability, proving all asserted lower bounds. $\square$

**Remaining question.** These equivalences permit replacing the whole one-dimensional socle problem by $Q$ or by its degree-four realization. They do not supply a reduction $Q\le P_0$ or $P_1\le Q$.
