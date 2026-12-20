# Recovering a commuting extension through a limit

Use the [normal form](Configurations.md) with $d\ge5$. Call it saturated when the map $B \colon \operatorname{Sym}^2 F\to E$ given by $e_i e_j\mapsto B_{ij}$ has rank $q=d(d+1)/2-1$. Its kernel is then exactly the inverse metric line by trace normalization.

**Recovery theorem.** Suppose a list $A_i$ admits a saturated commuting self-adjoint extension of the displayed normal form. If the associated algebra is smoothable, that very extension is a limit of simultaneously diagonalizable tuples.

The proof is local at the specified extension. No nondegeneracy of the metric on the image of $B$ is needed.

## 1. The commutator model

Identify skew-adjoint endomorphisms of $E$ with bivectors by raising the input index with $Q_0$. Use $u\wedge v=uv^t-vu^t$ in matrix coordinates. Taking the $E$ block of commutation gives the bivectors

$$
C_{ij}=(A_j A_i-A_i A_j)Q_0^{-1}
=\sum_{ab}G^{ab} B_{ia}\wedge B_{jb}.
$$

Put $U_G=\ker(G \colon \operatorname{Sym}^2 F\to\mathbb C)$, where $G$ contracts two indices. On this space form the model bivectors

$$
c_{ij}=\sum_{ab}G^{ab}(e_i e_a)\wedge(e_j e_b).
$$

Products here denote symmetrized tensors with averaging. Contraction against $G$ gives zero by symmetry, so these bivectors do lie on $U_G$. In a $G$-orthonormal basis identify $U_G$ with traceless symmetric matrices. With the Frobenius pairing $\operatorname{tr}(XY)$, the map $c_{ij}$ acts as half the commutator action of $K_{ij}=E_{ij}-E_{ji}$, by multiplying out the two symmetrized products. Write $H_0$ for twice this pairing, transported by the metric in arbitrary coordinates. Then $c_{ij}H_0$ is the full rotation action.

The images of the model bivectors span $U_G$. Indeed a traceless symmetric matrix commuting with every rotation generator is zero, as seen by comparing its entries, and the action is skew for the pairing. Thus in the saturated case the common span $U$ of the images of $C_{ij}$ equals $B(U_G)$, of dimension $q$. In any extension the dimension is at most $q$. Along the diagonal extensions supplied by smoothability the dimension must eventually equal $q$ by an open minor. Their spaces $U$ converge in local basis charts. Regard each $C_{ij}$ as a bivector on this space, without using a restricted metric.

## 2. Recovering the metric

Solve the homogeneous linear equations in a symmetric form $P$ on $U$ and a symmetric matrix $g$ on the index space

$$
C_{ij}P C_{kl}-C_{kl}P C_{ij}
=g_{jk}C_{il}-g_{ik}C_{jl}-g_{jl}C_{ik}+g_{il}C_{jk}.
$$

There is a solution given by $g=G$ and $P$ the transport of $H_0$ by $B|_{U_G}$, by the rotation bracket. We prove that the solution space is a line. Change coordinates to the model with $G=I$ and identify duals by the Frobenius pairing. Common factors of two are handled by writing $P=2P'$ so the equations use the full rotation operators and $P'$.

If $g=0$, write $X,Y$ for any two rotation actions. Then $Y P' Xv=0$ whenever $Yv=0$. For distinct $i,k,j$, take $v=E_{kk}-I/d$ and $X$ the action of $K_{ik}$. Then $Xv=S_{ik}=E_{ik}+E_{ki}$. Taking $Y$ from $K_{ij}$ gives $Y P' S_{ik}=0$. Interchanging $i,k$ gives the analogous vanishing for $K_{kj}$. These generators for all $j$ outside the pair generate the full rotation algebra by brackets. Hence $P'S_{ik}=0$. Rotating the basis also gives the diagonal differences, so $P'=0$.

For a general solution average it under simultaneous coordinate sign changes. This retains the diagonal of $g$ and makes $g$ diagonal. The averaged $P'$ acts by a scalar $p_{jl}$ on each $S_{jl}$ because the sign characters are distinct and nontrivial. Apply the equation for the pairs $ij,jk$ to $S_{il}$ with four distinct indices. The $jk$ action kills $S_{il}$, the $ij$ action sends it to $-S_{jl}$, and the $jk$ action sends $S_{jl}$ to $-S_{kl}$. Hence $p_{jl}=g_{jj}$. Interchanging $j,l$ shows all diagonal entries of the original $g$ equal. The argument works in every orthonormal basis by multilinearity, so rotations through 45 degrees show every off-diagonal entry vanishes. Subtracting a multiple of the model solution finishes the proof.

Consequently the solution line varies continuously along the approximants by a nonzero minor. Normalize one nonzero entry of $G$ to its limiting value. This is achieved by scaling $h$ as in the normal form.

## 3. Recovering the traceless columns

The isomorphism $T=B|_{U_G}$ satisfies

$$
(C_{ij}P)T=T(c_{ij}H_0),\qquad C_{ij}=T c_{ij}T^t.
$$

The first system alone determines a line. Indeed an endomorphism commuting with the rotation actions commutes with plane rotations by exponentiation. Even sign changes distinguish all off-diagonal lines for $d\ge5$, and signed permutations of determinant one carry them to one another. Thus the endomorphism acts by the same scalar on all these lines. Plane rotations also span the diagonal differences from them. This proves the assertion since one intertwining isomorphism already exists.

Use local bases of $U_G$ and $U$ and normalize a nonzero entry of the intertwiner. Its line varies continuously by the same minor argument. The second equation determines the remaining scale up to sign by a nonzero bivector entry. Choose the square root near the specified limiting value, using the remaining sign of $h$. Extend $T$ by zero on the inverse metric line. This recovers all $B_{ij}$ continuously along the approximants.

## 4. The remaining coefficients

The $E$ component of commutation on $e_k$ gives

$$
A_i B_{jk}-A_j B_{ik}+ B_i H_{jk}-B_j H_{ik}
+G_{jk}r_i-G_{ik}r_j=0.
$$

This linear system in the symmetric cubic $H$ and the $r_i$ is injective on differences of solutions. Work with $G=I$. For distinct indices a homogeneous solution satisfies $B_i H_{jk}=B_j H_{ik}$. The two images intersect only on the line of $B_{ij}$, since the kernel of $B$ is the identity line and a diagonal position outside $i,j$ rules out a nonzero identity multiple. Each $B_i$ is injective for the same reason. Thus $H_{jk}$ is a multiple of $e_j$ and, by interchanging $j,k$, of $e_k$. Hence it vanishes for $j\ne k$. This holds in every orthonormal basis. Full symmetry first leaves only pure diagonal entries, then a plane rotation forces these to vanish too. Taking $j=k\ne i$ gives $r_i=0$.

The $F$ component on $e_k$ now has only $b$ unknown. Its homogeneous equation is

$$
b_{jk}e_i+G_{jk}b_i-b_{ik}e_j-G_{ik}b_j=0.
$$

Contracting the output with the index $i$ gives $(d-2)b_{jk}+G_{jk}\operatorname{tr}_G b=0$, whose trace forces $b=0$. Finally the $F$ component on $f$ has homogeneous equation $c_j e_i-c_i e_j=0$, also injective.

All these linear systems have actual solutions on the approximants. Nonzero full-column minors at the limit force convergence to the specified coefficients. Thus after changes of basis the simultaneously diagonalizable extensions converge in every block to the given extension, as claimed.