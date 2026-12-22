# Three fixed matrix directions give universal sections of the determinant orbit closure

Let $k\ge5$, $V=\operatorname{Mat}_k(\mathbb C)$, $F(X)=\det X$, and $Z=\overline{\operatorname{GL}(V)\cdot F}$ with its reduced structure. Let $m=k^2-3$.

**Theorem.** A deterministic rational affine-linear embedding of the moment variables
$$
 (q_1,\ldots,q_k)\in\bigoplus_{j=1}^k\operatorname{Sym}^j\mathbb C^m
$$
into degree-$k$ forms on $V$ pulls the ideal of $Z$ back to exactly
$$
                       (q_j-q_1^j:2\le j\le k).
$$
Every form of the family is concise. Every geometric point of the intersection lies in the actual determinant orbit. In particular every affine scheme presented by arbitrarily many equations of degree at most $k$ in at most $k^2-3$ variables is isomorphic to an affine-linear section, retaining nilpotents. The section can have length $k^{k^2-3}$ supported at a single smooth point of $Z$, by taking the individual $k$th powers of the variables as equations.

Compare [the circuit-size construction](../OrbitAndSecantEquations/DetSections.md) and [the invariant-variety construction](Powers.md). Here the number of variables is within three of the number of matrix entries and the directions are explicit. This is an algebraic realization. Expanding all moments can require exponentially many coordinates.

## 1. Regular identities for recovering a determinant

Write $I$ for the identity matrix. For a form $P$ with $P(I)\ne0$ take the formal Taylor series
$$
        g_P(X)=\log(P(I+X)/P(I)).
$$
Use derivatives at zero. Write $\tau=Dg_P$ and $h=-D^2g_P$. On the open set with $h$ nonsingular define a commutative bilinear product by
$$
       h(L_A B,C)=\tfrac12 D^3g_P(A,B,C).
$$
These tensors and operators are regular functions on this open chart. For $P(X)=\det(TX)$ with $T$ an invertible linear substitution, the normalized map $S:X\mapsto (T I)^{-1}(T X)$ is a unital linear isomorphism. Under $S$ the functional, pairing and product become
$$
     {\rm tr}(A),\qquad {\rm tr}(AB),\qquad L_A^0 B=(AB+BA)/2
$$
by expanding the logarithm. In particular
$$
 [L_A^0,L_B^0]=\tfrac14{\rm ad}_{[A,B]},\qquad
 {\rm ad}_D(X)=DX-XD .
$$
These commutators are derivations. Hence, writing $J=[L_A,L_B]$, the equations
$$
                 [J,L_C]=L_{JC}
$$
hold on the entire chart of $Z$ by density. Also $P$ can be recovered there from $P(I),\tau,L$ by taking the degree at most $k$ part of
$$
 P(I)\exp\left(\sum_{j=1}^k\frac{(-1)^{j+1}}j\,\tau(X^{\circ j})\right)
$$
for $P(I+X)$, where powers are formed by repeated left multiplication. This follows on the orbit by the trace-log identity, then on the chart by regularity. Thus these identities hold on points of the chart valued in arbitrary commutative complex algebras, even nonreduced ones. The general background is the determinant norm of the matrix Jordan algebra. Only the displayed elementary formulas are needed.

## 2. Three directions

Use cyclic subscripts from 1 through $k$. Write $E_{ij}$ for matrix units. Take
$$
 A=\sum_i E_{i,i+1},\qquad B=\sum_i b_i E_{i+1,i}+A^2 .
$$
Choose rational $b_i$ so that $b_i-b_{i-1}=2^i-k^{-1}\sum_{j=1}^k 2^j$, by cumulative summation. Then $D=[A,B]$ is diagonal with precisely these prescribed differences as entries. Every ordered difference of distinct diagonal entries is different, by the 2-adic valuation and sign of $2^i-2^j$.

**Rigidity.** At a point of $Z$ in the chart, suppose $P(I),\tau,h,L_A,L_B$ agree with those of $F$. Then $P=F$, also over any commutative complex algebra.

Indeed $4[L_A,L_B]={\rm ad}_D$ is known and is a derivation. Whenever $L_C=L_C^0$, we therefore know $L_{[D,C]}=L_{[D,C]}^0$. Iterating and interpolating at the distinct differences shows that all multiplications indexed by units $E_{i,i+1}$ and $E_{i,i+2}$ agree, by using $A$ and $B$ respectively. Commutators of the known multiplications, multiplied by four, now give the usual inner derivations for $E_{i,i+2}$ and $E_{i,i+3}$, from consecutive steps of lengths $1,1$ and $1,2$.

The directed graph of steps two and three modulo $k$ is strongly connected since these steps generate the cyclic group as a semigroup. Commuting inner derivations along simple paths gives all off-diagonal inner derivations. Opposite units then give the traceless diagonal ones. Thus the space of constant matrices $C$ with $L_C=L_C^0$ is closed under commutation by $\mathfrak{sl}_k$. It contains an off-diagonal unit, so contains $\mathfrak{sl}_k$ by simplicity. It contains $I$ as well since $L_I$ is the identity on the chart by density. The recovery formula finishes the proof. Only constant linear combinations and operator identities were used.

## 3. The section

Identify $\mathbb C^m$ with $U=\langle I,A,B\rangle^\perp\subset V^*$, the common annihilator. Put $q_0=1$ and write $F_j(X)=[t^j]\det(X+tA)$. Define
$$
                 P(X)=\sum_{j=0}^k q_j(X)F_j(X).
$$
Write $u=q_1$. On the graph of powers this gives $\det(X+u(X)A)$, a determinant in the actual orbit since $u(A)=0$. Thus the pulled-back ideal is contained in the graph ideal. Apply the inverse shear $X\mapsto X-u(X)A$ over the parameter ring. Since every moment is unchanged under this shear, binomial expansion gives
$$
 P'(X)=F(X)+\sum_{j=2}^k z_j(X)F_j(X),
 \qquad z_j=\sum_{i=0}^j\binom ji q_i(-u)^{j-i}.
$$
Indeed $F_i(X-uA)=\sum_{j\ge i}\binom ji(-u)^{j-i}F_j(X)$. The transformed and original families generate the same pulled-back ideal by group invariance, applying both inverse actions. The $z_j$ for $j\ge2$ are triangular coordinates for the graph ideal.

At $I$, each $z_j$ vanishes to order at least $j$. Moreover $F_2(I)=0$ since $\det(I+tA)$ has no terms of degrees 1 through $k-1$. For $C=A,B$ we have
$$
 DF_2(I)[C]=[t^2]\det(I+tA)\,{\rm tr}((I+tA)^{-1}C)
              ={\rm tr}(A^2 C)=0.
$$
The last equality uses that shifts of lengths three, one and four have zero trace for $k\ge5$. Consequently $P'-F$ vanishes through order two at $I$. Its third derivative vanishes whenever one argument is $A$ or $B$, since every factor from $U$ kills these directions and the remaining linear term of $F_2$ does also. The same agreements hold for the normalized logarithm. Hence the chart conditions hold throughout the transformed family and it has the rigidity data of Section 2. In particular the nonsingular logarithmic Hessian ensures concision, since an absent direction would be in its kernel. Concision is preserved by the shear.

Work modulo the pulled-back ideal. The universal $P'$ belongs to the chart over that quotient ring. By rigidity,
$$
                     \sum_{j=2}^k z_j(X)F_j(X)=0.
$$
Replace $X$ by $X+tA$. The $z_j$ are unchanged and $F_j(X+tA)$ has degree $k-j$ in $t$ with leading coefficient $\binom kj\det A\ne0$. Descending through the powers of $t$ forces all $z_j=0$, proving ideal equality. Exactly the same coefficient argument before the shear, starting at $j=1$, proves injectivity of the affine-linear parametrization.

Every polynomial system of the given degrees becomes affine-linear in the moments, using the multinomial constants in characteristic zero. Intersect with this additional affine space. If the affine constraints themselves are inconsistent, a single point of the family off the graph gives the empty scheme. The coordinate choices require only rational linear algebra on the three matrices, and the coefficient formulas above are deterministic. The statement concerns the actual scheme cut out by the restricted ideal of the reduced orbit closure.
