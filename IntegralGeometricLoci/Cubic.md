# Full Hessian rank loci over the integers

## Three choices of ambient cubic

For a polynomial $F$ of degree three, let $H_F$ denote its **entire ordinary Hessian**. Compute second partials first, then replace the scalar coordinates in the resulting affine linear entries by matrices, sending the constant $1$ to the identity. Write $I_j$ for the ideal of $j$-rowed minors.

The following three statements have the same output. For every finitely presented affine scheme $S$ over $\mathbb Z$, there is a positive size $n$ such that the prescribed determinantal scheme of the substituted Hessian is
$$
 \operatorname{PGL}_n\times S. \tag{1}
$$
The isomorphism is over $\mathbb Z$, compatible with every base change. Simultaneous change of basis acts by left translation on the first factor. The available choices are as follows.

1. **Projective cubic with a marked plane.** One fixed integral homogeneous cubic, smooth projectively over $\mathbb Q$ and smooth along the marked plane over $\mathbb Z$, works with a single rank threshold formula in **every** characteristic, including over mixed-characteristic rings. No primes are inverted in (1). Each nonconstant substitution uses just one free matrix in one off-diagonal block of a unipotent matrix. The nonzero substituted coordinates all belong to the plane.
2. **Smooth affine cubic.** One fixed affine cubic smooth over $\mathbb Z$ works with the same simple substitutions in the remaining coordinates. Its affine hypersurface is even isomorphic to affine space. The Hessian is taken in the specified embedding.
3. **Plane cubics with a more general substitution.** Two projectively smooth plane cubics over the covering principal opens $D(431),D(433)$ of $\operatorname{Spec}\mathbb Z$ have *identical* substituted Hessians over the overlap. The matrix and its determinantal scheme descend literally over $\mathbb Z$. Alternatively, one smooth projective plane cubic works over the ring of integers of a real quadratic field, with the same descent of the matrix. This version puts an entire affine pencil into a single matrix coordinate.

The matrix size varies in all three assertions. These are schemes in spaces of matrix arguments. They are neither singular loci of the smooth hypersurfaces nor fixed finite-dimensional moduli spaces independent of $n$. In (1) taking the quotient by the displayed smooth group recovers $S$ exactly. No assertion of a projective cubic smooth over all of $\mathbb Z$ is needed.

## 1. An integral identity for an arbitrary pencil

Fix square integer matrices $M_0,\ldots,M_r$ of size $s$ and put
$$
 M=M(X)=\sum_{i=0}^r M_i\otimes X_i,\qquad X_0=I_n.
$$
Work first over the polynomial ring over $\mathbb Z$ on the entries of $X_1,\dots,X_r$. We will obtain $M$ as the only residual block after invertible operations on a Hessian, up to identity and zero blocks. The result is independent of the choice of pencil.

Use $h=r+4$ coordinates $z$ with indices $*,0,\ldots,r,\diamond,\triangle$. With $E_{ab}$ the three by three matrix units indexed from zero and $I=I_{3n}$, prescribe
$$
 Z_*=I,\quad Z_i=I+E_{01}\otimes X_i,\quad
 Z_\diamond=I+E_{12}\otimes I_n,\quad
 Z_\triangle=I+E_{20}\otimes I_n .
$$
The last coordinate closes a directed triangle. It will make the rank independent of the residue characteristic.

Set
$$
 D(z)=\begin{pmatrix}
 0 & \sum_{i=0}^r M_i(z_i-z_*)\\
 (z_\diamond-z_*)I_s & z_* I_s
 \end{pmatrix}.
$$
Use two columns $a,b$ of $2s$ variables, one $y_i$ per $z$ coordinate and one $w_{ij}$ per unordered pair of distinct coordinates. Write $u=(a,b,y,w)$. For any cubic form $G(u)$ take
$$
 F_G=a^{\mathsf T}D(z)b+\sum_i z_i^2 y_i+
       \sum_{i<j}z_i z_j w_{ij}+G(u).
$$
Substitute zero for $u$ and the indicated $Z$ for $z$. The plane $u=0$ lies on $F_G=0$ and is in the relative smooth locus because the derivatives in $y_i$ there are $z_i^2$.

**Claim.** The full substituted Hessian of $F_G$ is equivalent over the polynomial ring to
$$
 \operatorname{diag}(I_{(6s+6h)n},M,0). \tag{2}
$$

Indeed its $(a,b)$ part has off-diagonal blocks $D(z)$ and $D(z)^{\mathsf T}$, transposing the *scalar* pencil before substitution. Each has an identity pivot of size $3sn$. In the first Schur complement the product $E_{01}E_{12}=E_{02}$ leaves precisely $-M$ in one layer, up to permutations. The other Schur complement vanishes by $E_{12}E_{01}=0$. The two blocks are separated by a column permutation. All couplings to other variables vanish on this plane.

The remaining Hessian has two off-diagonal rectangular blocks. One sends a tuple of $3n$-columns $v_i$ to
$$
 (2Z_i v_i)_i,\qquad (Z_jv_i+Z_iv_j)_{i<j}.
$$
The pairs containing $*$ give identity pivots eliminating $v_i$ for all $i\ne *$ by $v_i=-Z_i v_*$. The star square gives $2v_*$. Each remaining pair gives $-(Z_jZ_i+Z_iZ_j)v_*$. Adding $Z_iZ_j$ times the star square yields $[Z_i,Z_j]v_*$, without division. The three ordered pairs $(0,\diamond),(\diamond,\triangle),(\triangle,0)$ thus supply, up to signs,
$$
 E_{02}\otimes I_n,\qquad E_{10}\otimes I_n,\qquad E_{21}\otimes I_n.
$$
Together these contain a row permutation of $I_{3n}$. Hence this rectangular block reduces to $3nh$ identity pivots and zeros. For the other block, transpose the evaluated rectangular matrix and use the same argument with $Z_i^{\mathsf T}$. The commutators are the negatives of the transposes above, again containing a row permutation of the identity when stacked. Transposing the reduction back gives the second $3nh$ pivots. This proves (2), including in rings where $2$ is a nonzero zero divisor.

The extra coordinate is significant for the substitution of [the earlier Hessian construction](../CubicTensorTransfers/Polar.md). With only the first two directions, in characteristic two all surviving commutators are supported in one layer. Closing the triangle supplies the two missing layers in both orientations.

## 2. Smoothness and the rank threshold

Choose $G$ with integer coefficients such that $F_G$ is projectively smooth over $\mathbb Q$. Here is an existence argument. Work over an algebraic closure of $\mathbb Q$, writing $l$ for the length of $u$. Off the plane $u=0$, the locus of vanishing of the $h$ derivatives in $z$ has dimension at most $l-1$. This is automatic at $z=0$. For $z\ne0$ these derivatives impose $h$ independent affine conditions on $(y,w)$, since gradients of all quadrics at a nonzero vector span the dual space in characteristic zero. On a chart with one $u$ coordinate equal to one, the free cubic $G$ can assign the value and all $l-1$ first derivatives in the other $u$ directions arbitrarily, using the pivot cubed and its square times each of the other coordinates. Therefore the singular incidence has dimension at most $\dim\{G\}-1$. A nonempty open of smooth choices exists, and integer tuples are Zariski dense. For this one choice, projective smoothness holds off finitely many primes by properness. The integral matrix identity (2) uses no smoothness assumption on the rest of the projective fibre.

For the everywhere smooth affine version, take $G=0$ and set $z_*=1$ in the polynomial *before* taking the Hessian. The equation now solves uniquely for $y_*$, with coefficient one. The full affine Hessian omits just the $z_*$ row and column. Each of the two rectangular blocks now has $3n(h-1)$ unit pivots immediately from the pairs containing $*$. The calculation for $(a,b)$ is unchanged. Thus in (2) replace $6s+6h$ by $6s+6(h-1)$. This uses a different completion and makes no smoothness claim at infinity.

For both versions, if the identity block has size $Ln$, then for every $k\ge0$ the exact equality
$$
 I_{Ln+k+1}(H)=I_{k+1}(M)
$$
follows by expansion along the identity block and adjoining all its rows and columns to each minor of $M$. Now choose the fixed integral pencil of [the integral minimum-rank theorem](../CubicTensorTransfers/Integral.md). The input from that theorem is that for one constant $c$ we have $\operatorname{rank} M\ge k=cn+1$ at every field point in every size, and, for the sizes encoding $S$, the subscheme defined by $I_{k+1}(M)$ is (1). Consequently the bound $(L+c)n+1$ on the Hessian rank holds from below everywhere over fields. The locus at that bound is (1) for those sizes. If the input has no points over a field, the bound cannot be attained over that field.

## 3. Identical Hessians from two smooth plane cubics

For a parameter $d$ consider
$$
 C_d: \qquad f_d=xyz+xz^2+d x^3+y^3=0.
$$
This is a smooth projective plane cubic whenever $d(432d-1)$ is a unit. In any geometric fibre the only point with $x=0$ is $[0:0:1]$, smooth by the $x$ derivative. On $x=1$ a singular point would have $y=-2z$ and $z+12z^2=0$. The case $z=0$ forces $d=0$. Otherwise $12$ is invertible, $z=-1/12$, and the equation forces $d=1/432$. This proves the assertion by the relative Jacobian criterion. In particular $d=1$ and $-1$ work respectively over $D(431)$ and $D(433)$, which cover the base.

For an alternative take a root $d$ of $d^2-432d+1=0$. The discriminant $432^2-4$ lies strictly between $431^2$ and $432^2$, so $d$ belongs to a real quadratic field. Both $d$ and $432d-1=d^2$ are units in its ring of integers. This gives one projectively smooth model there.

At the matrix substitution $(x,y,z)=(0,0,M)$ the entire Hessian is
$$
 H=\begin{pmatrix}0&1&2\\1&0&0\\2&0&0\end{pmatrix}
 \otimes M\ \sim\ \operatorname{diag}(M,M,0).
$$
This equality of matrices before reduction is independent of $d$. The substitution is along the affine cone of the marked point. It does not require a singular matrix $M$ to serve as an invertible projective coordinate.

If $I_k(M)$ is the unit ideal, then
$$
 I_{2k+1}(H)= I_{k+1}(M).
$$
Indeed each surviving minor has at least $k+1$ rows in one of the two copies, giving one inclusion. Conversely every product of a $k$-minor and a $(k+1)$-minor occurs by taking those minors in separate copies. For the above fixed integral pencil $I_k(M)$ is the unit ideal already over the polynomial ring over $\mathbb Z$, since a proper ideal would give a residue field violating the lower bound. Thus rank at most $2cn+2$ gives (1) with no exceptional characteristic. It is the substituted Hessian and its rank scheme that are identical on the cover. No gluing of the underlying projective curves is asserted.

## 4. Singularities and their meaning

For any point $s\in S$ take $(1,s)$ in (1). Around the identity of $\operatorname{PGL}_n$, normalize the first matrix entry to one and invert the determinant. This identifies an open with an open of affine $(n^2-1)$-space over $\mathbb Z$. The completed local ring at $(1,s)$ is therefore
$$
 \widehat{\mathcal O}_{S,s}[[t_1,\ldots,t_{n^2-1}]].
$$
This holds also at mixed-characteristic points and for nonreduced $S$. Every finite-type scheme over $\mathbb Z$ has an affine neighbourhood at each point to which the argument applies. Thus all such local singularity types occur up to smooth factors among these matrix rank loci. The source of the singularities is the determinantal condition on varying matrix arguments of fixed polynomials. In particular the affine example shows how little the abstract isomorphism type of a smooth host alone can tell us about these loci.
