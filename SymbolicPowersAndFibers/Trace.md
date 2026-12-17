# Trace equations, multiplicities and embedded rank strata

## Result

Over an algebraically closed field of characteristic two take $2\le a\le b\le c$, $n=ab$, and standard dot products. Fix a tensor in the full-algebra open of [the quotient calculation](Quotient.md). Let $D=F^tF$ be its **ordinary** Gram, $r=\operatorname{rank}D$. In this file $r$ is not the augmented rank. Let $T$ be the scheme fiber of the traces of all words of length at most $2n^2-1$ in

```math
 D,\quad I_a\otimes\operatorname{Tr}_a D^i\quad(1\le i\le\min(n,c)).
```

Set

```math
 d=a+b-2,\quad l=n-r,\quad h=c-r,\quad
 J=\min(l,\lfloor h/2\rfloor),\qquad L=r+J.
```


* The reduction of $T$ is exactly the scheme fiber of all polynomial invariants. It is irreducible. Every nilpotent in $T$ has square zero, although their **ideal** $\mathcal N$ can have large nonzero powers.
* At a point of flattening rank $r+j$, $0\le j\le J$, the largest integer $m$ with $(\mathcal N^m)_x\ne0$ is

```math
 d+\min(n,c-j).
```

* The generic length of $T$ along its reduction is

```math
 2^{d+L}
 \begin{cases}
 1+n-L & h-2J=1,\\
 1 & \text{otherwise}.
 \end{cases}
```

* When $J>0$ and $n>c-J$, the trace fiber has embedded associated primes. In fact for each $0\le j<J$ with $c-j\le n$, the closure of the rank-$(r+j)$ stratum is an embedded associated subvariety. These need not be isolated points. In every other case the fiber has no embedded primes. The assertion in the embedded case gives a list of forced primes, without asserting it is exhaustive.

## 1. Scheme splitting

For size $i$ put

```math
 B_i=\{P:P^tP=I,\ w_i^tP e_1=1\}
```

as a scheme, allowing nonreduced points. This normalization removes scalar isometries; no group structure on this slice is required. Then

```math
 T\simeq B_a\times B_b\times Z_D,\qquad
 Z_D=\{A:A^tA=D\}.
```


Here are details. Choose a word basis at the original point, including the identity, through length $n^2-1$ by successive span growth. In the coordinate ring of the trace fiber the determinant of the trace pairing of these words is the same field unit, so the words still form a basis. Left multiplication by every letter has the same matrix by pairing against the basis. Thus there is a unique algebra automorphism taking the original letters to the new ones. It preserves the second-factor subalgebra: the images of the original second-factor basis words lie there and the trace of the full algebra need not restrict perfectly there, but the module inclusion has a left inverse by the full basis change and both modules have rank $b^2$. Hence the inclusion is equality.

Locally a matrix algebra automorphism is conjugation, by choosing a generator of the first rank-one idempotent image and transporting it by the first column of matrix units. Applying this on the second factor and then taking its commutant factors the conjugator as $P\otimes R$. All letters are symmetric, so its transpose times itself is scalar by full generation. Hence each factor is a similitude, with multiplier the square of the sum of entries of its first column. These sums are units. Divide by them to obtain $P\in B_a,R\in B_b$. Uniqueness holds over local rings since two product conjugators differ by a scalar and each normalized factor has first column sum one. Thus the choices glue. If $F'$ is the varying tensor, $F'(P\otimes R)$ now has fixed Gram $D$. Conversely take $A(P\otimes R)^t$; equivariance recovers that product conjugator. Both constructions work on the scheme itself.

The row $w_i^tP$ has first coordinate one and all other coordinates of square one. Over the ring with those free square relations one can choose an orthogonal matrix with precisely that row of column sums. Indeed apply the local frame construction of [Quotient](Quotient.md) to the pair $(I,l')$, where $l'$ is this universal row. The ring is local, the row has norm $i\bmod 2$, and the basis completion uses unit pivots. More explicitly in odd dimension split off the unit dual vector and complete its alternating perpendicular. In even dimension complete the dual vector for $I+(l')^tl'$ to a symplectic basis and match to the standard marked basis. Thus $B_i$ is the product of $G_i$ and $i-1$ square-zero variables with no other relations.

On $Z_D$ set $\delta=w_c^tA-\lambda_0$, with $\lambda_0$ the row of square roots of the diagonal of $D$. Each entry has square zero. Imposing $\delta=0$ gives the intermediate scheme fiber in [Fibers](Fibers.md), reduced and irreducible. Together with the reduced frame factors it gives exactly the full invariant fiber by the frame product there. Alternatively, the full invariant fiber lies in the trace fiber, is reduced, and has all its geometric points by the splitting. This identifies the nilradical generators globally on the product, proving the square assertion.

## 2. Local model for fixed ordinary Gram

Use a fixed domain basis adapted to the radical and choose $j$ independent images of radical basis vectors at the point. By changing the radical basis arrange the remaining columns to vanish there. In a neighborhood the first $q=r+j$ columns $U$ are independent and have fixed Gram $D_1$, consisting of an invertible block of size $r$ and a zero block of size $j$. Denote the last $j$ of these columns by $R$ and their span by the same letter.

First impose just the off-diagonal equations on $U$. Their differentials together with those of $w_c^tU$ are independent. Indeed $U^t\dot U$ is arbitrary and the off-diagonal differentials are its symmetrization. If $w_c$ lies outside the span, the extra row can be prescribed independently. Otherwise write $w_c=Uu$ with $u\ne0$. On the symmetric kernel the row is $u^t S$ with $S$ arbitrary symmetric, again surjective by choosing coordinates beginning with $u$. This also covers $q=0$ with no equations. The Jacobian criterion therefore gives, in completed local coordinates, a power series ring in smooth parameters and $q$ variables $\delta_i$ with just $\delta_i^2=0$ after imposing the diagonal equations. These are the first $q$ column-sum deviations.

Each remaining column lies in $\langle U\rangle^\perp$. This free summand has radical $R$ and quotient of rank

```math
 e=c-r-2j.
```

This works over the local ring: first split off the invertible block, choose dual partners for the independent isotropic columns of $R$, then remove their nonsingular paired span. Partners need not themselves be isotropic. Thus the remaining columns have free coefficients along $R$ and residual columns $Y$ in a nonsingular symmetric space of size $e$, with sole remaining equations $Y^t B Y=0$ for its possibly varying Gram $B$. Every remaining column-sum deviation is a combination of the first deviations and of the entries of the single row $w_c^t$ restricted to this residual space, applied to $Y$.

In particular, modulo the first deviations the remaining linear expressions are combinations of the $e$ entries in each column of $Y$, but those entries need not have square zero. The following argument gives the sharper product bound needed here.

## 3. Products of deviations

In the local model, subtract the free $R$ contributions to the remaining deviations. The resulting quantities are $l_0 y_i$ for a row $l_0$ on the residual space, with $l_0(v)^2=B(v,v)$ for all vectors $v$. Each has square zero. Any product of more than $e$ of them vanishes. We give a multilinear proof valid over the local ring, including when the residual form is alternating on the residue field.

For vectors $y_1,\ldots,y_m$ pairwise orthogonal, consider the matrix of the bilinear form $B+l_0^tl_0$ on them. It is alternating and its off-diagonal entries are $l_0(y_i)l_0(y_j)$. In even size its Pfaffian is the product of these values, since the number of perfect matchings is odd. In odd size border the matrix by the row of values and its transpose, obtaining the same product as Pfaffian. Both expressions are alternating multilinear functions of the $m$ vectors on the free space of rank $e$ (in the odd case use the augmented form on one extra dimension with fixed last vector). Hence they vanish for $m>e$. This argument uses no division by a factorial.

There are $n-q$ remaining deviations. Thus the largest possible nonvanishing power for $Z_D$ is at most

```math
 q+\min(e,n-q)=\min(n,c-j).
```

If $e=0$, the product of the first $q$ deviations survives by setting the remaining columns to zero. If the residual form on the residue field is nonalternating, it has an orthonormal basis. Lift it and orthogonalize by unit pivots, without needing square roots. On each lifted basis vector the column-sum functional is a unit. Assign the first $\min(e,n-q)$ residual columns to those distinct basis vectors multiplied by independent square-zero variables and set all other free columns and coefficients to zero. This satisfies every equation and the product of the selected deviations times all first $q$ deviations is nonzero in the resulting truncated polynomial extension of the completed base. This proves equality there.

The remaining points follow by specialization. For $e>0$ the residual form is alternating exactly when $w_c$ is in the span of $U$, by the column-sum formula. In that case $e$ is even and positive. Choose an isotropic vector $z$ perpendicular to that span and outside it, using the residual alternating space. Perturb the embedding of the span by $v\mapsto v+t f(v)z$, where $f(w_c)=1$. The Gram and rank are unchanged and for $t\ne0$ the new span excludes $w_c$. Support of a coherent ideal is closed, so the lower bound holds at the original point too. The independent normalized frame variables add exactly $d$ to the maximum power.

## 4. Rank strata, generic length and embedded primes

For fixed ordinary Gram the maximum radical-image dimension is $J$. Indeed an isotropic subspace in a nonsingular $h$-space has dimension at most $\lfloor h/2\rfloor$, and that dimension is attained for both alternating and nonalternating forms over this field. For the latter use disjoint pairs of orthonormal vectors and their sums. A nonsingular part of dimension $r$ embeds since the given Gram is attained.

Each rank stratum is irreducible. Move its kernel by the general linear group of the domain radical, fixing a complement. At fixed kernel, embeddings whose image excludes $w_c$ form a single orbit by marked Witt extension. To see this, adjoin $w_c$ to the image isometry, using preservation of column sums, and apply symplectic extension with $I+w_c w_c^t$ in even dimension, or project to $w_c^\perp$ in odd dimension after splitting the fixed line. The acting group is connected. For $e>0$ these embeddings are dense by the perturbation above. For $e=0$ the image necessarily contains $w_c$ and the embeddings may have different preimages of that vector. At this maximal rank irreducibility follows instead from openness in the already irreducible reduction. Every smaller rank is in the closure of each higher rank by extending an isotropic space in its nonsingular ambient complement, scaling the extra images down to zero. Such extension follows by taking the nonsingular perpendicular quotient and choosing isotropic vectors there. Consequently a rank cutoff defines an irreducible closed set.

At $j=J$ either there are no remaining columns or $e=0,1$. When $e=0$ the remaining coefficients are free. When $e=1$ the residual equations are precisely all pairwise products of the $n-L$ scalar coordinates, including squares, since $B$ is a unit. The generic length formula follows from the free smooth parameters, the $d+L$ separate square-zero variables and this last square-zero ideal of vector-space dimension $n-L$. Equivalently on this open stratum the completed local ring is a smooth power series factor times the indicated finite local algebra; its reduction is smooth and the length is read by the nilpotent filtration.

For every $j<J$ with $c-j\le n$, the support of $\mathcal N^{d+c-j}$ is exactly the rank cutoff $r+j$. Its generic prime is associated to this ideal as a module, hence associated to the ring. It is embedded since the reduction is irreducible of strictly larger dimension. Such a $j$ exists precisely when $J>0$ and $n>c-J$.

If $J=0$ all points have the maximal-rank local model, Cohen–Macaulay even in the residual square-zero case. Otherwise suppose $n\le c-J$. At maximal rank the number of ordinary Gram equations equals the codimension. Indeed when $L=n$ their independent-column count is $\binom{n+1}2$. When $L<n$, the inequality implies $n-L\le h-2J\le1$, hence exactly one residual scalar with its square equation. The $L$ independent columns impose $\binom{L+1}2$ equations, the cross terms impose $L$ more and the remaining square one. Since the reduction is irreducible the same codimension holds throughout the affine ambient space along the fiber. The Gram equations therefore form a local complete intersection everywhere, excluding embedded primes. The smooth and independent truncated frame factors preserve this conclusion.
