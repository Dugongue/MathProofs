# One smooth cubic with universal rank loci in its Hessian

There is a smooth projective cubic over $\mathbb Q$, a linear space on it and a fixed rule for substituting matrices along that space with the following property. For every finitely presented affine scheme $S$ over $\mathbb Z$, **changing the matrix size alone** gives as the entire lowest permitted rank scheme
$$
 \operatorname{PGL}_n\times S_{\mathbb Q} .
$$
The same cubic and rule work integrally over $\mathbb Z[1/N]$ for a fixed nonzero $N$. Over every infinite field one can choose a smooth cubic for that field with the same substitution rule, including in characteristics two and three. Over a finite field the smooth member exists after some finite extension independent of $S$.

More precisely, let $F$ be the cubic and $H_F$ its full ordinary matrix of second partial derivatives, linear in the coordinates. At size $n$ substitute $3n$ by $3n$ matrices for its coordinates by the fixed affine rule below, producing an ordinary block matrix. There is a constant $b$ (possibly different in characteristic two) such that rank is at least $bn+1$ over every field in the indicated base. For $n$ encoding $S$, the minors imposing rank at most $bn+1$ cut out the displayed product over that base. All variables in the rule are free $n$ by $n$ matrices, with simultaneous change of basis acting on the group factor by left translation.

The conclusion concerns a prescribed matrix substitution in the Hessian tensor. It makes no assertion that ordinary scalar points of a fixed cubic have unbounded moduli. It is important that we use the whole Hessian after substitution, since the opposite block of a symmetric pencil generally represents reversed products.

## 1. Eliminating the reversed products

Use the fixed integral square pencil $M(X)$ of [the integral construction](Integral.md), of coefficient size $s$ and rank threshold $cn+1$. Put $X_0=I_n$. Write $E_{ab}$ for three by three matrix units with indices $0,1,2$. Choose coordinates
$$
 z_*,\quad z_i\ (0\le i\le r),\quad z_\diamond
$$
and make the following substitutions, writing $I=I_{3n}$,
$$
 Z_*=I,\qquad Z_i=I+E_{01}\otimes X_i,\qquad
 Z_\diamond=I+E_{12}\otimes I_n .
$$
Every one of the matrices is invertible over any base. Define a $2s$ by $2s$ homogeneous linear pencil
$$
 D(z)=
 \begin{pmatrix}
 0 & \sum_{i=0}^r M_i(z_i-z_*)\\
 I_s(z_\diamond-z_*) & I_s z_*
 \end{pmatrix}.
$$
After substitution its lower diagonal block is an identity of order $3sn$. Its Schur complement has just one nonzero layer position, $(0,2)$, containing $-M(X)$ up to index order. For the **scalar transpose** $D(z)^{\mathsf T}$ evaluated at the same matrices, the Schur complement vanishes identically because $E_{12}E_{01}=0$. These calculations use invertible row and column operations over the coordinate ring, and hold as identities of determinantal ideals.

## 2. A smooth completion fixing the calculation

Write $a,b'$ for two lists of $2s$ variables, $h$ for the number of $z$ coordinates, $y$ for $h$ more variables and $w$ for $\binom h2$ variables. Take
$$
 F=a^{\mathsf T}D(z)b'
   +\sum_i z_i^2 y_i
   +\sum_{i<j}z_i z_j w_{ij}
   +G(a,b',y,w),
$$
where the first sum includes $*$ and $\diamond$ and the second uses all unordered pairs. Here $G$ is any homogeneous cubic in the indicated variables. The plane of $z$ coordinates lies on the cubic and is smooth on it since the $y_i$ partials there are $z_i^2$.

Here is a smoothness argument valid in every characteristic. Work geometrically. Put $u=(a,b',y,w)$ with $l$ entries. On $u\ne0$, singularity requires vanishing of all $h$ derivatives in $z$. We claim their common locus in this projective open has dimension at most $l-1$. At $z=0$ this bound is automatic. At nonzero $z$ the map from $(y,w)$ to the gradient in $z$ of the quadratic part has rank $h$ in odd characteristic and image the annihilator of $z$ in characteristic two. To see this take $z$ to the first basis vector and use all quadrics. In odd characteristic we thus have $h$ independent conditions. In characteristic two there are $h-1$ and solvability also requires
$$
 a^{\mathsf T}D(z)b'=0 .
$$
This cuts one more dimension in $(z,a,b')$ because it is a nonzero polynomial, already from the lower diagonal block. Count on the affine cone and divide by scaling to obtain the claim.

At any such point use a nonzero $u$ coordinate as projective pivot. The value and $l-1$ first derivatives in the remaining $u$ coordinates vary arbitrarily with $G$, using the pivot cubed and the pivot squared times each remaining coordinate. Thus singularity including membership imposes $l$ independent affine conditions on $G$. The incidence of singular points has dimension strictly below the dimension of the parameter space. The smooth parameters form a nonempty open, with a rational choice over any infinite field and a choice over a finite extension of any finite field. Choose once over $\mathbb Q$ and clear denominators by localization. Properness of the projective singular locus over the base lets us remove finitely many more primes for smoothness. Include 2 among the inverted primes for this single integral version.

## 3. The remaining Hessian blocks

Set all $u$ directions to zero. The $a,b'$ part of the Hessian has off-diagonal blocks $D(z),D(z)^{\mathsf T}$ and zero diagonal blocks. It contributes $6sn$ unit pivots and the single remaining pencil $M(X)$ by §1. All couplings to the other coordinates vanish. The $z$ and $(y,w)$ part has the same off-diagonal shape, with one rectangular block sending a tuple $(v_i)$ of $3n$-columns to
$$
 (2Z_i v_i)_i,\qquad (Z_jv_i+Z_iv_j)_{i<j},
$$
and the other given by transposing the scalar pencil **before** substitution.

Outside characteristic two the square terms give split pivots of total size $3nh$ in each block. In characteristic two use first the pairs containing $*$, eliminating $v_i$ for $i\ne *$ by $v_i=Z_i v_*$. This gives $3n(h-1)$ pivots. The remaining map is the stack of commutators of the other $Z$'s. Only pairs with $\diamond$ can contribute, and these give $E_{02}\otimes X_i$. The term with $i=0$ supplies $n$ pivots, and all others factor through the same input layer, hence eliminate. For the opposite rectangular block transpose the whole evaluated matrix for rank-ideal purposes and repeat with $Z_i^{\mathsf T}$, giving the same count using the reversed layer.

Consequently the Hessian is equivalent by invertible operations, permutations and zero padding to the fixed pencil and an identity. We have
$$
 b=6s+c+
 \begin{cases}
 6h&\operatorname{char}\ne2,\\
 6(h-1)+2&\operatorname{char}=2 .
 \end{cases}
$$
The second formula holds over rings with $2=0$ and the first over rings with 2 invertible. This proves the assertion scheme-theoretically.

## 4. A fixed decision problem

For the chosen rational cubic the set of positive sizes attaining the lower bound **on integer matrix arguments** is computably enumerable complete, testing rank over $\mathbb Q$. The extra Hessian blocks always have the stated rational rank and the pivot operations in §1 are integral. All compared minors of the original integral pencil vanish in $\mathbb Q$ exactly when they vanish in $\mathbb Z$. By (1) of the integral construction, integral solutions exist exactly when $S(\mathbb Z)$ is nonempty. Apply the Davis–Putnam–Robinson–Matiyasevich theorem to integer polynomial equations, using four squares for nonnegative variables. Enumeration gives the upper bound. With rational matrix arguments the same test is computably many-one equivalent to Hilbert's tenth problem over $\mathbb Q$, by summing squares of the minors for the reverse reduction. Neither assertion uses a conjecture about rational decidability.
