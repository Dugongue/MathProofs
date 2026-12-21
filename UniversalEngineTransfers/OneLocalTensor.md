# One local tensor suffices for the entire point count

For a finite field $k=\mathbb F_q$ and a symmetric trilinear form $T$ on $k^N$ consider the number of all pairs of $k$-subspaces of dimensions $d,N-d$ with $T(U,V,k^N)=0$. The input specifies only the form and the dimensions.

**Theorem.** Over every finite field the number of solutions of any affine polynomial system can be recovered from a single such count with polynomial size and polynomial arithmetic overhead. The form can be required to satisfy all the following simultaneously.

1. It has a perfect contraction, so $N$ is the maximum possible dimension sum.
2. Its ordinary and symmetric geometric border ranks are $N$.
3. It is $T(a,b,c)=\theta(abc)$ for a smoothable **local** Gorenstein algebra of dimension $N$ with residue field $k$ and eighth power of its maximal ideal zero, where $\theta$ is nonzero on the socle.

By [the two local counts reduction, Sections 1–2](SingleRectangleCount.md), it suffices to recover ideal counts of specified dimensions for two smoothable local Gorenstein algebras $F$ and $F_t$. The first has the special form
$$
                F=E\otimes_k k[\epsilon]/(\epsilon^a),\qquad a=2\text{ or }3,
$$
with $E$ smoothable local Gorenstein. Both input algebras have radical of eighth power zero. We retain locality by a multiplicative polynomial invariant of connected sums and show how its entire coefficient table can be read from a single ideal count.

## 1. Connected sums and the radical modulo the socle

For any local Gorenstein algebra $A$ of dimension at least two with residue field $k$ fix a socle generator $s_A$. Set
$$
             R_A=\mathfrak m_A/ks_A,\qquad h_A=\dim R_A.
$$
Every nonzero proper ideal contains the socle, because multiplying a nonzero ideal by successive powers of the radical up to its last nonzero product reaches the socle. Thus nonzero proper ideals of dimension $d$ correspond to $A$-submodules of $R_A$ of dimension $d-1$.

For $A,C$ as above their connected sum $A\# C$ is the fiber product over $k$ modulo the line spanned by $(s_A,-s_C)$. This is the standard construction of [Ananthnarayan, Avramov and Moore](https://arxiv.org/abs/1005.1304). The two radicals multiply each other to zero and their socles are identified. The result is local Gorenstein since any element of its radical annihilating both radicals must come from the two socles. Radical nilpotence indices do not increase beyond their maximum. Moreover
$$
                  R_{A\# C}=R_A\oplus R_C,
$$
where the two radicals act separately.

A functional $\theta_A$ with $\theta_A(s_A)=1$ gives a perfect pairing $(u,v)\mapsto\theta_A(uv)$ on $A$, since every nonzero ideal meets the socle. The radical is orthogonal to the socle and their dimensions are complementary, so restriction induces a perfect pairing on $R_A$. All multiplication operators are self-adjoint for it.

## 2. A multiplicative invariant

For a submodule $D\subseteq R_A$ let $j(D)=\dim D$ and $u(D)=\dim D/\mathfrak m_A D$. Put
$$
 p_u(Y)=\prod_{i=0}^{u-1}(Y-q^i),\qquad
 Z_A(X,Y)=\sum_{D\subseteq R_A} X^{j(D)-u(D)}p_{u(D)}(Y),
$$
summing only over submodules. Since the $p_u$ are monic of distinct degrees, their coefficients in this basis record every joint count by $(j,u)$. Also $Z_A(X,1)=1$, since $D=\mathfrak m_A D$ implies $D=0$ by nilpotence.

**Lemma.** $Z_{A\# C}=Z_A Z_C$.

*Proof.* Let $D\subseteq R_A\oplus R_C$ have projections $D_1,D_2$. The radical times $D$ equals $\mathfrak m_A D_1\oplus\mathfrak m_C D_2$, by the separate actions. Thus with the two projections fixed one chooses exactly a subspace of the two top quotients which projects onto each. If their dimensions are $u,v$, such a subspace of codimension $r$ is the graph of an isomorphism between two dimension $r$ quotients, pulled back to the direct sum. The number of choices is
$$
 c_r=\begin{bmatrix}u\\r\end{bmatrix}_q
     \begin{bmatrix}v\\r\end{bmatrix}_q|\operatorname{GL}_r(k)|.
$$
The brackets count subspaces of the indicated codimension. The exponent of $X$ is additive and the new top dimension is $u+v-r$. The polynomial identity
$$
                   p_u(Y)p_v(Y)=\sum_r c_r p_{u+v-r}(Y)
$$
finishes the proof. Indeed evaluate at $Y=q^b$ for arbitrarily large $b$. The left counts two injections into $k^b$. The kernel of their combined map on the direct sum is the graph of an isomorphism between two $r$-dimensional subspaces, giving $c_r$ choices, and one injects its quotient. $\square$

## 3. Reading the whole polynomial from a single dimension

Let $A$ now be any such algebra with $h=h_A$. Enlarge by $M$ orthogonal directions $v_i$ with $v_i^2=s_A$ and all other products with radical vectors zero. Denote the algebra by $A[M]$. It is local Gorenstein and its radical modulo the socle is $R_A\oplus k^M$, the added summand killed by the whole radical. If $A$ is smoothable, so is $A[M]$. Change each added square to $s_A+\tau v_i$, splitting off $v_i/\tau+s_A/\tau^2$ as a field idempotent for $\tau\ne0$.

For $D\subseteq R_A$ write
$$
 s(D)=\dim\operatorname{Soc}(R_A/D),
$$
where the socle of a module is the subspace killed by the radical. A submodule of dimension $d$ in $R_A\oplus k^M$ with intersection $D$ in $R_A$ is the inverse image modulo $D$ of the graph of a linear map from a $(d-j(D))$-plane in $k^M$ to $\operatorname{Soc}(R_A/D)$. Therefore the number of dimension $d+1$ ideals of $A[M]$ is
$$
 C=\sum_{j=0}^h \begin{bmatrix}M\\d-j\end{bmatrix}_q C_j,\qquad
 C_j=\sum_{\dim D=j}q^{(d-j)s(D)}
$$
for $h<d\le M$.

Choose $d=h^2+h+3$ and $M=2d+h^2+dh+4$. Every $C_j$ is at most $q^{h^2+dh}$ by counting spanning matrices and using $s(D)\le h$. The successive Gaussian weights decrease with ratio
$$
 \frac{q^{M-b+1}-1}{q^b-1}>q^{M-2d+1},
      \qquad b=d,d-1,\ldots,d-h+1.
$$
Dividing by the current weight, the sum of all later contributions is bounded by $q^{h^2+dh}/(q^{M-2d+1}-1)<1$. Thus successive integer divisions and subtractions recover all $C_j$. Their base $q^{d-j}$ digits give the joint counts by $j,s$, since the number of submodules of any given dimension is at most $q^{h^2}<q^{d-j}$.

Orthogonal complement in $R_A$ bijects submodules with submodules. The dual of $R_A/D$ identifies with $D^\perp$. Under this duality the socle dimension of the former equals the top dimension of the latter, since the annihilator of $\mathfrak m_A D^\perp$ in $R_A/D$ is precisely its socle. Thus the digit counts give all pairs $(h-j,u(D^\perp))$ with their multiplicities, recovering $Z_A$.

## 4. Smoothability for the connected sums needed here

We need only the following special fact. If $C$ is smoothable local Gorenstein and $F=E\otimes k[\epsilon]/(\epsilon^a)$ as in the theorem, with $a=2$ or $3$, then $F\#C$ is smoothable. We do not assume smoothability of arbitrary connected sums.

Work over an algebraic closure. We may specialize split tables of $E$ while also keeping a chosen character and a line of corresponding eigenvectors. To justify this, retain the unit among the table coordinates and record projective lines $[\chi]\subset E^*$ and $[e]\subset E$ with
$$
 \chi(xy)\chi(1)=\chi(x)\chi(y),\qquad \chi(1)xe=\chi(x)e
$$
for all basis elements, extending by linearity. Take the closure of the split tables with these choices. Projection is closed because the two projective spaces are proper. Its image contains the given table by smoothability. Recording the unit does not change this conclusion, since it is recovered regularly near a unital table by solving the linear unit equations with a full-rank minor. The displayed equations force $\chi(1)\ne0$, since otherwise $\chi(x)^2=0$ for every $x$. Normalize it to one. At the local limit the character and its eigenline are unique, namely the residue character and the socle line. On a neighborhood choose a representative $e$ by a linear normalization nonzero on the limiting line.

On tensoring with $k[\epsilon]/(\epsilon^a)$ use the character given by $\chi$ and evaluation at zero, and the annihilated line generated by $e\otimes\epsilon^{a-1}$. The fiber product with $C$ and the quotient identifying this generator with $s_C$ vary regularly, since the residue kernel and the quotient by a nowhere zero line are vector bundles with local bases. At the limit we obtain $F\#C$, taking the corresponding normalization of the socle generator of $F$.

Over a split table the unchosen factors are ordinary copies of $k[\epsilon]/(\epsilon^a)$, which are smoothable by separating the roots of the defining polynomial. The chosen factor combines with $C$ by identifying a nonzero multiple of $\epsilon^{a-1}$ with $s_C$. For $a=2$ this leaves $C$. For $a=3$ it leaves $C$ with one additional direction whose square is a nonzero multiple $\gamma s_C$. This is smoothable by changing its square to $\gamma s_C+\tau u$ for the added direction $u$, as in Section 3. Thus all the split-table fibers are smoothable, and so is the limit.

## 5. Combining and separating the two inputs

Choose $H=\max(h_F,h_{F_t})+1$. For $L=F,F_t$ put
$$
                    Q_L(z)=Z_L(z,1+z^H).
$$
Each polynomial has constant term one and degree at most $(H+1)H$. The substitution is reversible on these individual polynomials. Indeed after expanding in powers of $Y-1$, the $X$-degree is less than $H$, so the coefficient blocks are disjoint.

Take $r=1+(H+1)H$ and let $A$ be the connected sum of $r$ copies of $F$ and one copy of $F_t$, adjoining one copy of $F$ at a time. It is smoothable by Section 4. Section 3 recovers $Z_A$ from one ideal count on $A[M]$. By Section 2 its substitution is $Q_F^r Q_{F_t}$. Since $\deg Q_{F_t}<r$, each irreducible multiplicity divided by $r$ and rounded down is exactly its multiplicity in $Q_F$. Normalizing by constant terms one recovers both polynomials. For a factorization-free implementation use the gcd of the polynomial and its derivatives through order $j$ over the rationals. Each factor of multiplicity $m$ has multiplicity $\max(m-j,0)$ in this gcd. Multiplying the successive gcd quotients at the positive multiples of $r$ therefore gives $Q_F$ up to a scalar.

Inverting the two substitutions recovers both joint submodule counts and hence both desired ideal counts, as required. All dimensions and polynomial degrees are polynomial in the input sizes. The digit operations use integers of polynomial bit length by the displayed bounds. Coefficients in the polynomial transformations have polynomial bit length by the products defining $p_u$, the subspace count bound and binomial expansion. Rational gcd operations have the same polynomial size control as in [the direct product argument](SingleRectangleCount.md).

Finally $A[M]$ is local Gorenstein, smoothable, and still has radical of eighth power zero. Take the perfect multiplication form $T(a,b,c)=\theta(abc)$ on it. The unit contraction forces any pair of vanishing planes with dimension sum $N$ to consist of a plane and its orthogonal complement. The trilinear condition then says exactly that the first plane is an ideal. Thus the one count from Section 3 uses dimensions $d+1,N-d-1$ with no extra conditions. The contraction gives the rank lower bound and the split degeneration gives the matching symmetric upper bound, as in [the rectangle construction](CountingOptimalPlanes.md). $\square$
