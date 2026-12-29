# A quadratic range for three simultaneous determinants

We extend *A large classical projection on a largest tensor mode* to a range in which the selected mode can be much smaller than either of the other two. The outcome is a normal form, a recognition procedure by linear algebra, and the full joint determinant profile.

Let $K=\mathbf F_q$, $q>2$, and $0\ne T\in X\otimes Y\otimes Z$ with $n=\dim X$. Suppose the projected stabilizer on $X$ contains a natural special linear, symplectic, odd-characteristic special orthogonal, or special unitary group. In even-characteristic orthogonal type assume containment of the commutator group for a quadratic form with perfect polar form. The forms need not be given. Write $y,z$ for the dimensions of the supports of $T$ in $Y,Z$.

**Theorem.** For all sufficiently large $n$, suppose
$$
 \max(y,z)\ \le\ n^2/300 .
$$
Then on its supports, up to choices of bases, $T$ has the following form for some based spaces $U,W$ of dimensions $a,b$.
$$
 Y=U\oplus(X^*\otimes W^*),\qquad
 Z=W\oplus(X^*\otimes U^*).
$$
With $e_i,u_j,w_k$ the indicated bases and a star denoting dual bases,
$$
 T=\sum_{i,j}e_i\otimes u_j\otimes(e_i^*\otimes u_j^*)
  +\sum_{i,k}e_i\otimes(e_i^*\otimes w_k^*)\otimes w_k .
 \tag{1}
$$
In particular the projection on $X$ is actually the full linear group. Both $a$ and $b$ may grow. For example taking both equal to $\lfloor n/400\rfloor$ eventually gives two other modes strictly larger than $n$ within the bound.

On this entire promise, simultaneous prescription of all three determinants on raw inputs over a fixed field is decidable in deterministic polynomial time. In fact the proof gives an unconditional recognition and profile result for (1), even outside this dimension range. In particular a single ordinary comparison suffices. The constant in the range is chosen for convenience.

## 1. Compressing the two other spaces

Replace $Y,Z$ by their supports. Restriction and extension by identity show the projection on $X$ is unchanged. The support on $X$ is full by irreducibility, also proved below. Set $D=\max(y,z)$. In special linear type put $r=n$, and otherwise let $r$ be the Witt index, so $r\ge n/3$ in the range used. In particular $D\le 3r^2/100$.

We detail the changes to Sections 1–3 of *A large classical projection on a largest tensor mode*. For every Witt frame take the subgroup acting by $\operatorname{SL}_r(K)$ on one half and by the paired action on the other. In linear type use the whole special linear group. The lift and weight lemma of *Exact largest dimension for finite-field determinant attachments* still applies since the dimensions are polynomial in $r$ and hence below $\binom r{\lceil r/3\rceil}$ at large $r$. The lifted diagonal weights on $Y,Z$ each have a representative supported on fewer than $\lceil r/3\rceil$ indices, unique because zero occupies a strict majority. A support of size at least two would require a permutation orbit of at least $\binom r2>D$. Thus every nonzero weight is supported on just one coordinate. All such weight spaces on a fixed index together have dimension at most $D/r$ in each of the two modes, since conjugation permutes the indices transitively.

Consequently a slice by a first-half coordinate has rank at most $2D/r$. Indeed the three weights must sum to zero modulo constant vectors, and fewer than $r$ positions occur, so at least one remaining weight uses that coordinate. Vary the frame and use the two-singular-vector decomposition from the preceding result. Every rational slice has rank at most $4D/r$. The grid multiplicity bound for a nonzero generic minor then gives geometric rank at most $4qD/((q-1)r)\le 6D/r$.

The bordering minors at a slice of maximum geometric rank give a pair of row and column spaces covering every slice. As in Section 2 of that result, minimize the sum of dimensions of such a pair and then the first dimension. Taking intersection on one side and sum on the other preserves the covering condition. The two opposite choices together preserve the sum of costs. Thus the extremal pair is unique, is invariant under the whole stabilizer, and descends by Frobenius to $K$. Denote it by $U\le Y,W\le Z$. We have
$$
 T\in X\otimes(U\otimes Z+Y\otimes W),\qquad
 a+b=\dim U+\dim W\le12D/r\le0.36r .
 \tag{2}
$$

Let $N$ be the kernel of the stabilizer action on $U$ and $W$, and $P$ its projection to $X$. The index of $P$ in the projected stabilizer is at most $q^{a^2+b^2}$. In each of the above special linear groups take the elementary abelian subgroup given by the upper right rectangular block with sides $\lfloor r/2\rfloor,\lceil r/2\rceil$. Its order $q^{\lfloor r^2/4\rfloor}$ exceeds that index. Thus $P$ contains a nonzero such block. Commuting with an elementary matrix of the first diagonal block adding a nonzero row to another gives a nonzero rank-one block in $P$, by normality. 
Its conjugates generate the special linear group, since every nonidentity transvection is conjugate to it inside that group for $r\ge3$. A general linear conjugator can have its determinant corrected on a spare coordinate. This applies in every frame. The matrix-unit argument in Section 3 of the preceding result now gives absolute irreducibility of $X$ under $P$. In particular $X$ has no nonzero fixed vectors.

## 2. Splitting the tensor

The projection modulo $W$ defines an injection
$$
 (Z/W)^*\longrightarrow X\otimes U .
$$
Indeed (2) puts the image there and concision on $Z$ gives injectivity. The image is an $N$-submodule, hence has the form $X\otimes U_0$ with $U_0\le U$. To see this, the ambient module is a direct sum of the simple $X$, since $U$ is pointwise fixed. Every submodule of a semisimple module is a sum of simple modules. Each inclusion of a copy of $X$ has scalar components by absolute irreducibility. Similarly $(Y/U)^*$ identifies with $X\otimes W_0$ for $W_0\le W$.

Choose complements to $U,W$ and identify them with $X^*\otimes W_0^*$ and $X^*\otimes U_0^*$ respectively by duality. The off-diagonal pieces of $T$ are now the two sums in (1) with $U_0,W_0$ in place of $U,W$. There is an additional term $C\in X\otimes U\otimes W$. Its image in
$$
 X\otimes (U/U_0)\otimes(W/W_0)
$$
is zero. Indeed project the entire tensor to $X\otimes(Y/U_0)\otimes(Z/W_0)$. Both off-diagonal terms vanish and the surviving image lies in the displayed subspace. It is fixed by $N$, which fixes both small quotients pointwise and has no fixed vectors on $X$.

Hence $C$ is a sum of terms in $X\otimes U_0\otimes W$ and $X\otimes U\otimes W_0$. An arbitrary shear from $X^*\otimes U_0^*$ to $W$ on the $Z$ side adds an arbitrary term of the first kind through the first off-diagonal piece. The other shear on $Y$ similarly supplies the second kind. Neither affects the other off-diagonal piece or the old core, so both together remove $C$. Now concision forces $U_0=U,W_0=W$. This proves (1).

## 3. Recognition without any group data

For $n\ge2$, recognition of (1) needs no construction of the geometric compression pair. For a nonzero covector $x\in X^*$ the $Y$-support of the slice is $U\oplus(K x\otimes W^*)$, and the $Z$-support is $W\oplus(K x\otimes U^*)$. Intersect the two supports on each side for any two independent coordinate covectors. This gives $U$ and $W$ in every copy of (1).

Check the tensor containment in (2) and that the two contraction maps of Section 2 are isomorphisms onto $X\otimes U$ and $X\otimes W$, respectively. Choose bases and complements using these identifications, then remove the core by a shear as above. These steps construct actual frames by linear algebra. Failure of a check excludes (1). Conversely the recovered frames exhibit it. Compare only equal dimensions and equal support dimensions. The two intrinsic dimensions are fixed by $y=a+nb$, $z=b+na$. Thus the same test also works on an arbitrary target once the source has the required form.

## 4. Joint profile

In the model the three independent invertible maps on $X,U,W$ have determinants $t,u,v$. On $Y/U$ and $Z/W$ the maps are forced to be the tensor products of the corresponding dual inverse actions by Section 2. Conversely take those quotient maps on the displayed complements and the specified maps on $X,U,W$. This preserves (1). Upper triangular off-diagonal entries do not affect the determinants. Consequently the exact simultaneous profile is
$$
 \left(t,\ u\, t^{-b}v^{-n},\ v\,t^{-a}u^{-n}\right),
 \qquad t,u,v\in K^\times ,
 \tag{3}
$$
with $u=1$ if $a=0$ and $v=1$ if $b=0$.

For a comparison between copies, multiply each coordinate of (3) by the determinant of the target frame divided by that of the source frame, taking a frame to map model coordinates to the input. Extend frames to full ambient bases first. An unused complementary dimension frees the determinant in that role by arbitrary scaling on the complement, so drop the corresponding equation. These adjustments and (3) test arbitrary prescribed triples. The all-zero tensor case is separate, requiring the target zero and determinant one on any zero spaces.

At fixed $q$ the remaining scalar choices have bounded size. Even for variable represented fields, membership in (3) with frame adjustments takes polynomial time in the explicit lengths. Use integer Smith reduction on the exponent matrix, deleting fixed-one variables. Unimodular operations are invertible monomial substitutions on the equations and unknowns. A zero row requires right side one. For a diagonal entry $s>0$ and right side $c$ use $c^{(q-1)/\gcd(s,q-1)}=1$, exact by cyclicity. This requires no choice of a multiplicative generator. The matrix has bounded shape and polynomially bounded entries.

For the promised result at fixed $q$, dimensions $n$ below the constant threshold have bounded support dimensions by the hypothesis. Compare on the supports directly and apply the same complement rule. The positive and negative decisions may of course be encoded by fixed ordinary comparisons.

## 5. The order of the dimension bound

Quadratic growth is the correct scale for the normal form, without a claim on the optimal constant. Take the tensor of the exterior product
$$
 X^*\times X^*\longrightarrow\bigwedge^2 X^* .
$$
Its projected stabilizer on $X$ is full linear by naturality. The other supports have dimensions $n$ and $\binom n2$. If it had (1), the first dimension would require $a+nb=n$. Thus either $a=n,b=0$ or $a=0,b=1$. The second dimension would then be $n^2$ or $1$, both impossible for $n\ge3$. This shows why a proof covering arbitrary auxiliary dimensions must permit more than (1). It is no lower bound on the general decision reduction.
