# Decidability of integral tensor restriction with two binary sides

**Theorem.** Given arbitrary integral tensors $S,T$ of formats $2\times2\times m$ and $2\times2\times k$, one can decide whether $S$ restricts to $T$ by three integral linear maps. Neither tensor needs to be concise. The algorithm is uniform in both trailing dimensions and both lists of entries. In particular this includes the integral unit and $W$ targets on these input formats.

Here the two binary sides must correspond. The statement gives no running time bound. We use the decision algorithm for a [single quadratic equation in integers](https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/abs/how-to-solve-a-quadratic-equation-in-integers/8A32C96D9C99FD9389B240556129893C), also with linear congruences by substitution. For one equal-rank case we use the [integral cube isomorphism algorithm](../TensorProofComplexityRestrictionAndIsomorphism/Cubes.md). The main step treats **strict containment** between a plane and a hyperplane of matrices.

## 1. Reduction to lattice containment

Write $L,P$ for the integral spans of the last-mode slices of $S,T$. The question is precisely whether
$$
                        P\subseteq A L B
$$
for two integral two-by-two matrices $A,B$. The last map chooses arbitrary combinations independently.

First assume both binary flattenings of $T$ have rank two over $\mathbb Q$. Then both $A,B$ must have rank two. The columns of $P$ span a full lattice contained in $A\mathbb Z^2$, and its transposed rows likewise constrain $B^t\mathbb Z^2$. Only finitely many intermediate lattices between either span and $\mathbb Z^2$ occur, effectively enumerable in a finite quotient. Fix bases for those two image lattices, remove their matrices from the left and right of $P$ by rational inversion, and reject this choice if an entry is nonintegral. What remains is a finite list of tests of the form
$$
                    X P Y\subseteq L,\qquad X,Y\in GL_2(\mathbb Z),
                    \tag{1}
$$
using $P$ now for the transformed lattice. Indeed all other choices of bases differ by unimodular factors, and their inverses range over the same group.

Write $p=\operatorname{rank}P$, $l=\operatorname{rank}L$. Reject $p>l$. For $l=4$ the condition is finite modulo any positive $m_0$ with $m_0\operatorname{Mat}_2(\mathbb Z)\subseteq L$. Throughout the proof the actual residue image of $GL_2(\mathbb Z)$ at any modulus can be obtained by closing the elementary generators, swaps and sign changes in the finite matrix group, retaining a lift of each element. These generate by the Euclidean algorithm.

## 2. One-dimensional and equal-rank cases

For $p=1$ take a generator $D$ of $P$. It is nonsingular by full binary supports. Its two-sided unimodular orbit is specified by the gcd $c>0$ of its entries and $|\det D|$, by Smith normal form. Form the lattice
$$
 L'=\{Z\in\operatorname{Mat}_2(\mathbb Z): c Z\in L\}
$$
by linear congruences. We need an element of $L'$ of determinant $\pm|\det D|/c^2$ with primitive entries. Only primes dividing this nonzero right side could divide every entry. Test primitive residues at those primes and solve one quadratic equation per sign and admissible residue class in lattice coordinates.

For $p=l$ let $\operatorname{sat}P$ denote its rational span intersected with the integral matrix space. The index of the image of $P$ in $L$ must be
$$
               [\operatorname{sat}P:P]/[\operatorname{sat}L:L].
$$
Indeed their saturations agree after transformation and the action on integral matrices is unimodular. Reject a noninteger ratio. Enumerate all sublattices of $L$ of that index by Hermite bases. At $p=l=2$, equality with each such lattice up to two-sided unimodular action is exactly integral cube isomorphism on the two basis slices, since the third unimodular map changes the basis. The preceding cube algorithm decides this branch. Rank three will be included directly in §3.

## 3. A hyperplane on the source side

Suppose $l=3$ and $p=2$ or $3$. Let $N$ be a primitive integral normal to $L$ for the entrywise pairing, so $\operatorname{sat}L=N^\perp$ in integral matrices. Choose $m_0\ge1$ killing $\operatorname{sat}L/L$. Enumerate the residues of $X,Y$ modulo $m_0$ as in §1. Require $XPY$ modulo $m_0$ to lie in the reduction of $L$. Within these residues the remaining condition is exactly
$$
              X^t N Y^t\in H=P^\perp\cap\operatorname{Mat}_2(\mathbb Z).
              \tag{2}
$$
Indeed (2) supplies membership in the saturation. If a difference between two members of the saturation is divisible by $m_0$ entrywise, it belongs to $m_0\operatorname{sat}L$ by saturation. This proves the sufficiency of the residue test.

The normal lattice $H$ is saturated of rank one or two. We treat a nonsingular and a singular source normal separately.

**Nonsingular normal.** Put $D=|\det N|$. Refine the residues of $X,Y$ to residues modulo $m_0D$ with actual lifts $X_0,Y_0$. Put $Z_0=X_0^t N Y_0^t$. Ask for $Z\in H$ satisfying
$$
            \det Z=\pm D,\qquad Z\equiv Z_0\pmod {m_0D}.
            \tag{3}
$$
This is a quadratic equation with congruences in at most two variables. Any genuine solution to (2) is detected. Conversely $C=Z_0^{-1}Z$ is integral and congruent to identity modulo $m_0$ by the adjugate formula. It has determinant $\pm1$. Taking $X=X_0$ and $Y^t=Y_0^t C$ gives (2) while preserving the required initial residues. This explains the extra determinant factor in the modulus.

**Singular normal.** Here $N$ has rank one. If $H$ has rank two, the determinant on $H$ is not identically zero. Otherwise all matrices of $H$ would share a common image line or a common row line over $\mathbb Q$, since the sum of two rank-one matrices with independent factors on both sides is nonsingular. Their common orthogonal plane $P_{\mathbb Q}$ would then have a deficient binary support. In the rank-one case an identically zero determinant on $H$ gives just one projective candidate, which we include directly.

Thus for rank two solve a nonzero homogeneous binary quadratic for its rational projective zeros. For rank one take the single line if singular and no candidates otherwise. Each rational line gives exactly two primitive integral candidates $Z$ since a transformed $N$ is primitive. Write $N=ab^t$ and $Z=cd^t$ with primitive vectors by Smith form. The remaining requirement is
$$
                 X^t a=\pm c,\qquad Y b=\pm d
$$
with matching signs and the two initial residue conditions. These are finite tests. Complete each primitive vector to a unimodular basis. In the adapted bases, maps taking the first vector to the prescribed signed vector have first column $(1,0)^t$ and second column $(h,\epsilon)^t$ with $\epsilon=\pm1$. Enumerate $h$ modulo $m_0$. This resolves (2) and finishes all full-support cases.

## 4. A deficient binary target support

The zero target is immediate. Otherwise, permuting the binary sides if necessary, a unimodular change on one side puts the target on a primitive coordinate line. This is possible by saturation. Projecting onto the line and including it back shows that the problem is equivalent to obtaining a given integral matrix $D$ of size $2\times k$ from a contraction $M(x,y)=xS_1+yS_2$ of size $2\times m$ by arbitrary integral left and right maps. Here the slices are taken along the deficient mode. We may require $\gcd(x,y)=1$ by transferring any common factor to one of the other maps.

If $D$ has rank one, Smith form reduces the task to obtaining a single nonzero integer $d$. This is possible precisely when the gcd of the input entries divides $d$, interpreting the zero input separately. Indeed a contraction attaining that gcd as entry content is available by Smith form of the first flattening. Smith form again gives two vectors evaluating that matrix to its content. Scale the result and include the appropriate coordinate axes.

Otherwise let $d_1\mid d_2$ be the positive invariant factors of $D$. We need $M$ of rank two with positive invariant factors $s_1\mid s_2$ satisfying $s_i\mid d_i$ for both $i$. This suffices by diagonal scaling. For necessity the first divisibility follows by entry content. For the second, reduce modulo $s_2$. The image of the resulting target map must lie in a cyclic module generated by the first Smith column after left multiplication. If $p^a\mid s_2$ but $p^a\nmid d_2$, reduction modulo $p^a$ would give a sum of two nonzero cyclic $p$-groups in the target image, impossible in a cyclic module. Hence the assertion.

Enumerate the finitely many possible $s_i$. The gcd of the order-two minors must be $\delta=s_1s_2>0$. Subject to this equality, testing entry content exactly $s_1$ requires only congruences at primes dividing $\delta$, since the square of the content divides $\delta$. Exact valuation $a$ of a list gcd at a prime is checked modulo the $(a+1)$-st power.

Discard identically zero minors and reject an empty list. Write the minors as $g f_i$ where $g\in\mathbb Z[x,y]$ is their homogeneous gcd including content and $f_i$ have no common factor over $\mathbb Q$. For a primitive pair $(x,y)$ the gcd of the $f_i(x,y)$ divides a fixed effectively obtainable integer $B>0$. Indeed the dehomogenized lists on each of the two standard charts have gcd one. Clearing denominators in univariate Bézout identities and homogenizing gives nonzero integer multiples of powers of $x$ and $y$ in the homogeneous ideal. The product of the two integers works since the coordinates are coprime.

For each positive divisor $b$ of both $B$ and $\delta$, impose by congruences at primes dividing $B$ that the residual gcd be exactly $b$ on primitive pairs. It remains to solve
$$
                    g(x,y)=\pm\delta/b
$$
with the accumulated congruences and primitivity. When $g$ has positive degree, any common prime divisor of the coordinates divides the nonzero right side. Thus finitely many further residue tests impose primitivity, and only a linear or quadratic equation remains. When $g$ is constant, check the constant and retain a residue pair modulo the combined modulus $M_0$ precisely if no prime divisor of $M_0$ divides both residues. Such a pair has a primitive lift. Choose any nonzero lift of the first coordinate, then choose the second by CRT avoiding every prime divisor of the first that does not divide $M_0$. This completes the algorithm. $\square$

## 5. Scope

The plane-to-hyperplane step involves only binary quadratic equations, and the equal-plane step uses integral cube isomorphism. For the full theorem the highest-dimensional quadratic representation test enters with a single nonsingular generator of the target lattice. The two binary **input** sides are essential to this proof. Allowing arbitrary larger sides would also require selecting their integral compressions.
