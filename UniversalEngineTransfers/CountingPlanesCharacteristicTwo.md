# Counting optimal zero rectangles in characteristic two

This note completes [Counting all optimal zero rectangles](CountingOptimalPlanes.md) over finite fields of characteristic two. Squaring in a commutative algebra is additive in that characteristic, so we use cubes. We obtain an arithmetic reduction of polynomial size to counts of all optimal rectangles of specified dimensions in symmetric trilinear forms with both geometric border ranks equal to the ambient dimension. The forms come from smoothable local Gorenstein algebras whose radical has eighth power zero.

Throughout $k=\mathbb F_q$ has characteristic two. All dimensions are over $k$.

## 1. Equations of the form $\sum a_{ij}X_i^2 X_j$

An arbitrary affine system reduces to quadrics by adjoining variables for intermediate products. For each variable $Y_i$ introduce $X_i$ with $Y_i=X_i^2$. This gives a bijection on $k$-points by bijectivity of Frobenius. Introduce a scale $Z$ and impose $Z^2Y_i=X_i^2Z$. Replace each quadratic term $Y_iY_j$ by $X_i^2Y_j$, each linear term $Y_i$ by $Z^2Y_i$, and constants by multiples of $Z^3$. On $Z=1$ these are the desired equations. Subtracting the count on $Z=0$ from the total and dividing by $q-1$ gives the affine count. Both systems now have the form
$$
       \gamma(x)=\sum_{i,j}a_{ij}x_i^2x_j=0,\qquad x\in V,\quad a_{ij}\in W.
$$

## 2. A smoothable algebra carrying these cubes

For each term use a separate block with degree-one vectors $u,v$, degree-two vectors $u^2,uv$ and products
$$
 u^3=v^2=0,\qquad u^2v=a_{ij}\in W .
$$
The space $W$ is common to all blocks and annihilates the radical. Distinct blocks multiply to zero. Add for each input coordinate a separate block with vectors $p,p^2$ and $p^3=0$. Adjoin a unit and denote the resulting algebra by $A$. It has a grading $k\oplus P\oplus Q\oplus W$ in degrees zero through three. The embedding $V\to P$ takes the values $x_i,x_j$ on the pair $u,v$ for term $(i,j)$ and $x_i$ on the corresponding spare vector $p$. Its ordinary cube in $A$ is precisely $\gamma(x)$, and its square in $Q$ is nonzero for every nonzero $x$ because of the spare blocks.

We verify geometric smoothability directly. In a pair block deform the relations to
$$
 u^3=\tau u^2,\qquad u^2v=a_{ij}+\tau uv,\qquad v^2=0.
$$
This gives associative tables on the same basis. For example the two reductions of $u^3v$ both give $\tau a_{ij}+\tau^2uv$, and those of $u^2v^2$ both give zero. For $\tau\ne0$ the idempotent $e=u^2/\tau^2$ separates the dual number factor spanned by $e,ev$. In the other factor the remaining vectors $(1-e)u,(1-e)v$ have zero squares and product $-a_{ij}/\tau$. These assertions also verify the multiplication by direct substitution. A spare block splits by setting $p^3=\tau p^2$, leaving a square-zero vector in the residual factor. After all splittings the residual products are given by one hyperbolic plane per pair block, each multiplied by its designated vector of $W$, and zero products for spare vectors.

Over an algebraic closure each hyperbolic symmetric matrix is a limit of diagonalizable symmetric matrices under congruence. Indeed the open set of matrices with nonzero leading principal minors is dense and successive pivots diagonalize each such matrix. In the diagonal case each remaining radical generator $u$ has square $a\in W$ and all other radical products with it vanish. Change the square to $a+\tau u$ to split off the idempotent $u/\tau+a/\tau^2$. The residual square-zero algebra on $W$ is smoothable by deforming basis squares to $\tau$ times the corresponding basis vectors. This proves the claim by closedness of the geometric orbit closure.

## 3. A Gorenstein algebra in which cube-zero elements recover the count

Take the trivial extension $C=A\oplus A^*$ with $(a,f)(b,g)=(ab,ag+bf)$, where $(ag)(x)=g(ax)$. As in [Smoothable Gorenstein targets](SmoothableProbes.md), this is smoothable since the operation is polynomial and split tables give products of dual number algebras. It is graded with layers
$$
 k,\quad H=P\oplus W^*,\quad Q\oplus Q^*,\quad H^*,\quad ks
$$
where $s$ is the residue functional. The pairing into $ks$ is perfect between complementary degrees. Take a basis $\rho_i$ of the annihilator of $V$ in $H^*$.

For each $i$ add two separate pairs of vectors $u,v$, using fresh vectors unrelated to the earlier blocks. For each pair with $\rho=\rho_i$ add $\rho(h)\rho(h')u$ to the original product of $h,h'\in H$, and impose
$$
 hu=\rho(h)v,\qquad hv=\rho(h)\rho,\qquad
 u^2=\rho,\quad uv=s,\quad v^2=0 .
$$
All unspecified radical products with a new vector vanish. Products of old vectors not both in $H$ are unchanged. Denote this algebra by $E$. The coefficient of $s$ gives the previous perfect pairing plus the new hyperbolic pairs. Products of two radical elements belong to old degrees at least two plus the new pairs, products of three to old degrees at least three plus new $v$'s, products of four to $H^*+ks$, products of five to $ks$, and products of six vanish. Thus $E$ is local Gorenstein once associativity is checked.

For associativity and smoothability together, replace for each new pair
$$
 hv=\rho(h)(\rho+\tau u),\quad u^2=\rho+\tau u,\quad
 uv=s+\tau v,\quad v^2=\tau\rho+\tau^2u .
$$
Keep $hu=\rho(h)v$ and the modified $hh'$ unchanged. When $\tau\ne0$ set
$$
 e=u/\tau+\rho/\tau^2,\qquad f=v/\tau+s/\tau^2.
$$
Then $e^2=e$, $ef=f$, $f^2=\tau e$, $he=\rho(h)f$, $hf=\tau\rho(h)e$. The different pairs give mutually annihilating two-dimensional factors. Replacing $h$ by $h-\sum \rho(h)f$ places it in the complement, where the extra contribution to each product $hh'$ from a pair is $-\rho(h)\rho(h')\rho/\tau$. These contributions cancel since each $\rho$ is used twice. The residual algebra is therefore exactly $C$, with unit $1-\sum e$. This verifies associativity generically and hence at zero by polynomial identities. The separated factors are geometrically dual numbers in characteristic two. Thus $E$ is smoothable.

A cube-zero element has residue zero. If its $H$-component is $h$, its cube has coordinate $\rho(h)^3$ at each newly added $v$ with label $\rho$. Hence $h\in V$. Conversely write a radical element with this property as $h+y$, with $y$ in the remaining radical directions. Then
$$
              (h+y)^3=\gamma(h)+h^2y.
$$
Indeed $y^2$ lies in the span of the $\rho_i$ and $s$, which annihilate both $V$ and $y$. The last term $h^2y$ is in $ks$ and is a nonzero linear functional of $y$ whenever $h\ne0$, by the spare blocks and the perfect pairing in old degree two. Thus if $L$ counts the zeros of $\gamma$ and $a=\dim E-1-\dim H$, the total cube-zero count is
$$
                       q^a+(L-1)q^{a-1}.
$$
One may add a spare block if the variable list is empty. This recovers $L$.

## 4. Turning cube-zero counts into unrestricted ideal counts

Write $n=\dim E$, $B=k[\epsilon]/(\epsilon^2)$,
$$
 F=E[\epsilon]/(\epsilon^3),\qquad
 J=\mathfrak m_E F+\epsilon^2 F,\qquad F/J=B.
$$
An ideal $I$ of dimension $2n$ gives a quotient of dimension $n$. The map from $E$ to this quotient is an isomorphism exactly when $I$ is not contained in $J$. Indeed modulo $\mathfrak m_E$ its image ideal in $k[\epsilon]/(\epsilon^3)$ must then be $(\epsilon)$, so the unit generates the quotient over $E$ by nilpotence, and dimensions agree. Conversely an isomorphism forces that image ideal. Thus the count outside $J$ is the count of evaluations of $\epsilon$ at a cube-zero element of $E$.

As in the polynomial lemma of [Counting all optimal zero rectangles](CountingOptimalPlanes.md), extend $F$ by $M_t=(B^2)^t$ with action via $F/J$. For each pair let its basis product be $\epsilon s\in J$, extended $B$-bilinearly using the identification $B\simeq k\epsilon s+k\epsilon^2 s$ by multiplication by $\epsilon s$. Squares of basis vectors and mixed products between pairs vanish. This is associative since $J$ annihilates $M_t$ and the pairing is balanced. It is local Gorenstein since the coefficient of $\epsilon^2 s$ gives a perfect pairing on $F$ and each added pair. Products of eight radical elements vanish, since the old radical has eighth power zero and any term with added factors either vanishes or uses at most two of them and at most one additional $\epsilon$.

The extended algebra is smoothable. Deform $\epsilon^3=0$ to $\epsilon^2(\epsilon-\tau)=0$, replacing the basis pairing by $(\epsilon-\tau)s$. This is a balanced multiplication annihilated by $\epsilon^2$ and $\mathfrak m_E$, and the pairing values still annihilate $M_t$. For $\tau\ne0$ the factor at $\epsilon=\tau$ is $E$. The remaining factor over $\epsilon^2=0$ has the pairing scaled by the unit $\epsilon-\tau$ of $B$. Rescaling one vector of each pair over $B$ identifies it with the tensor product of $B$ and $E$ enlarged by ordinary hyperbolic pairs valued in $ks$. This latter enlargement is smoothable by the diagonal specialization in Section 2. Products and tensor products preserve smoothability, giving the assertion.

The proof of the polynomial lemma in the preceding note uses only the quotient $B$, the orthogonal pairing into $J$, and the dimension of the ideals being counted. Apply it with ideal dimension $2n$. The total counts for $2n+1\le t\le6n+1$ interpolate a polynomial in $q^t$ of degree at most $4n$ whose value at one counts exactly the original ideals contained in $J$. Subtracting from the total count in $F$ gives the cube-zero count. The dimensions and the number of requested counts are polynomial in the original input length. The same arithmetic size argument and the same bijection with zero rectangles via the perfect multiplication pairing as in the preceding note finish the proof. $\square$
