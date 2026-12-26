# Polynomial interpolation with a fixed symmetric block

Let $F$ be any field. Prescribe symmetric matrices at distinct parameters in $F$, all with the same principal block $A$. How small can the rank of a polynomial path through them be if that block must stay constant? Rank here means rank over $F(t)$, so the bound persists at every geometric point. We give the exact minimum, a local-global principle for it, and a degree bound that also works for prescribed jets. All forms are bilinear, including in characteristic two. Totally isotropic means that the entire restricted pairing vanishes.

## Coordinates

By one constant change of basis on the fixed coordinates write $A=D\oplus 0_U$ with $D$ invertible of order $s$. This uses a complement to the radical. In the order given by the nonsingular part, $U$ and the free coordinates, write

$$
L=\begin{pmatrix}D&0&X\\0&0&Y\\X^T&Y^T&Z\end{pmatrix},
\qquad
H=\begin{pmatrix}0&Y\\Y^T&Z-X^TD^{-1}X\end{pmatrix}.
$$

The residual space has dimension $N$, the order of $H$. Subtracting the projections onto the first summand gives rank $s+\operatorname{rank}H$. Empty blocks are allowed. Conversely $X$ and any symmetric $H$ vanishing on $U\times U$ determine a completion.

## Theorem 1. Exact minimum

At each of $m\ge 1$ distinct parameters let $h_i$ be the rank of $H_i$, and let $W_i$ be its nonsingular quotient by its radical. Write $I_i$ for the image of $U$ in $W_i$, of dimension $k_i=\operatorname{rank}Y_i$. Let $w_i$ be the greatest dimension of a totally isotropic subspace of $W_i$ containing $I_i$. Set $K=\max_i k_i$. The least possible rank is

$$
s+q_*,\qquad q_*=\max_i\left(h_i+\max(0,K-w_i)\right).
$$

It is attained in entrywise degree at most $3(m-1)$. The same minimum holds for rational paths regular at the prescribed parameters.

**Lower bound.** Let the generic residual rank be $q$. Over $F(t)$ the sum of the radical and $U$ is totally isotropic of dimension $N-q+g$, where $g$ is the generic rank of $Y$. By minors $g\ge K$. Specialize this subspace at each parameter without losing dimension. Indeed, in a column basis select a nonzero maximal minor of least order there and normalize the corresponding rows to the identity. By Cramer's rule every entry is regular. The specialized columns are independent and still span a space containing $U$, since the coefficients of each constant vector in $U$ are its selected coordinates. Isotropy persists. Projection to $W_i$ loses at most $N-h_i$ dimensions. Thus $w_i\ge h_i-q+K$, and also $q\ge h_i$.

**Construction.** Put $q=q_*$. Extend $W_i$ by a zero form of dimension $q-h_i$. In this padded space there is a totally isotropic $K$-plane containing $I_i$. Indeed extend $I_i$ inside a space realizing $w_i$, then use the new radical as necessary. Choose coordinates taking the plane to the first $K$ positions. Write $P_i$ for the quotient map followed by inclusion in the padded space in these coordinates and $B_i$ for its form. Then

$$
H_i=P_i^T B_i P_i,\qquad P_i U\subseteq F^K,\qquad (B_i)_{[K],[K]}=0.
$$

Interpolate $P_i,B_i,X_i$ separately in degrees below $m$. The displayed linear constraints and symmetry persist identically. Hence $P^TBP$ vanishes on $U\times U$ and has rank at most $q$. Restoring the quadratic term and changing coordinates back gives the claimed degree and rank. The construction and lower bound also show $q_*\le N$.

If $A\ne 0$ and two prescribed values differ, homogenization at the actual maximum degree gives a nonconstant morphism from the projective line to the projective symmetric determinantal locus. A nonzero constant entry prevents a finite base point and a leading coefficient prevents one at infinity.

**Sharp cost.** Put $h=\max_i h_i$. Since $I_i\subseteq I_i^\perp$, we have $K\le\lfloor h/2\rfloor$. The worst possible residual rank is $h+\lfloor h/2\rfloor$. Over the reals take $A=0$ of order $K=\lfloor h/2\rfloor$ and $h$ free sites. At zero take $0_K\oplus 1_h$ with $1_h$ the identity. At one pair the fixed sites with the first $K$ free sites by hyperbolic planes and place the identity on the remaining free sites. Both ranks are $h$, while $w_0=0$. For $h=2$ the minimum is 3. In contrast, equal cross ranks always allow the maximum endpoint rank.

**The degree factor 3 is necessary already for two values.** Over the rationals prescribe $\operatorname{diag}(1,0)$ and $\operatorname{diag}(0,2)$ at zero and one with empty fixed block and rank bound 1. Any polynomial solution is $c vv^T$ with $v$ a primitive polynomial column and $c$ polynomial. Indeed clear denominators and divide out the gcd from a generator of the generic column line. Symmetry gives the factorization over the fraction field and a polynomial left inverse of $v$ shows that $c$ is polynomial. The column line changes, so some entry of $v$ has degree at least one. The ratio $c(1)/c(0)$ is twice a nonzero rational square, so $c$ cannot be constant. A diagonal entry has degree at least 3. Taking $v=(1-t,t)^T$ and $c=1+t$ attains it.

## Theorem 2. Local-global interpolation

Over a number field the minimum in Theorem 1 equals the maximum of the minima over all completions, including the archimedean ones. In particular local rational paths of arbitrary degrees and rank at most $r$ imply one global polynomial path of rank at most $r$ and degree at most $3(m-1)$.

Indeed $w_i-k_i$ is the maximal totally isotropic dimension of the nonsingular form on $I_i^\perp/I_i$ by inverse image. For any nonsingular form over a number field this dimension is the minimum of its local values. To see this, if all local values are positive, the Hasse–Minkowski theorem gives an isotropic line globally. Split off a hyperbolic plane by pairing a generator with a dual vector and subtracting half the latter's norm times the generator. Removing this plane decreases every isotropic index by exactly one. In fact adjoining the line increases the attainable dimension by one, and any isotropic subspace intersects the line's orthogonal in codimension at most one. Projecting that intersection modulo the line loses another dimension only when the line was contained in the subspace, in which case intersection lost none. Induction proves the assertion. The formula now follows by taking the maximum over pairs of indices and places.

The arithmetic input is the classical [Hasse–Minkowski theorem](https://www.bprim.org/sites/default/files/sri.pdf) for quadratic forms.

## Theorem 3. Degree compression for arbitrary jets

Let $f\in F[t]$ be monic of degree $m\ge 1$, with repeated factors allowed. Prescribe one symmetric completion over $R=F[t]/(f)$ with constant fixed block $A$. For $0\le q\le N$, a polynomial lift with fixed block and rank at most $s+q$ exists exactly when there is a flag

$$
C\subseteq M\subseteq R^N
$$

spanned by initial segments of a single basis of lengths $N-q$ and $N-q+k$ for some $0\le k\le q$, with $HC=0$, $U_R\subseteq M$, and $H$ zero on $M\times M$. Whenever a lift exists there is one in degree at most $3(m-1)$.

**Proof.** From a lift choose a generic $(N-q)$-plane in the residual radical and add $U$ to obtain the second space. Intersect both spaces with $F[t]^N$. Each intersection has full expected rank by clearing denominators and is saturated since the original space is defined over the fraction field. The successive quotients are finitely generated torsion-free modules over a principal ideal domain, hence free. Lifting bases gives a single adapted basis. Reduction modulo $f$ preserves that basis and all required containments.

Conversely project along $C$ in this basis to the last $q$ coordinates. The form descends by $HC=0$, giving $H=P^TBP$ over $R$ with $P U_R$ in the first $k$ slots and the corresponding square of $B$ zero. Take the unique representatives of degree below $m$ for $P,B,X$. The zero blocks and symmetry survive exactly. Reconstruct as in Theorem 1. This proves the degree bound even for inseparable moduli. Over finite fields it also gives a terminating decision procedure by finite enumeration.

These assertions concern the fixed-block family. They do not decide rational-curve existence on arbitrary linear sections or general hypersurfaces.
