# Characteristic two beyond the Gram matrix

These are research notes on geometric points and rational functions. They concern the **reduced** groups preserving standard symmetric bilinear forms over an algebraically closed field $k$ of characteristic two. They do not treat the groups of quadratic forms. No priority claim is intended.

## Three conclusions

* An augmented kernel classifies orbits and their entire closure order on the full-algebra locus. For even ambient dimension the permitted Grassmannians can have deleted subspaces.
* In format $2\times 3\times 6$ a single trace fiber consists of an affine plane's worth of closed orbits. **All polynomial invariants agree on them.** Even the two full-algebra conditions of [Ganz, equations (3)–(6)](https://hexagonmath.org/2612.03146v1) hold throughout this fiber.
* Write $L$ for the rational invariant field and $B$ for the field of the trace words below. Then

$$
L^2\subset B\subset L,\qquad [L:B]=2^{\min(ab,c)+a+b-2}.
$$

The degree calculation distinguishes geometric separation on a dense open set from generation of rational invariants.

## Setup and alignment

Let $2\le a\le b\le c$, $n=ab$, $m=\min(n,c)$, $W=k^a\otimes k^b$, $V=k^c$. Write $w_i$ for the all-ones vector of length $i$. In the action $F\mapsto QF(P\otimes R)^{-1}$ each factor is an isometry of the dot product. Every isometry fixes $w_i$ because $x^tx=(w_i^tx)^2$. Set

$$
D=F^t F,\qquad T_j=\operatorname{Tr}_a(D^j)\quad(1\le j\le m).
$$

Take the traces $\tau$ of words up to length $2n^2-1$ in $D,I_a\otimes T_j$. Work on $U$ where these letters generate $\operatorname{Mat}_n$ and the $T_j$ generate $\operatorname{Mat}_b$. Equivalently, the latter condition holds and the $a$ by $a$ blocks obtained by fixing two $b$ indices generate $\operatorname{Mat}_a$. Indeed multiplication by second-factor matrix units isolates each block, and all letters lie in the block algebra tensored with $\operatorname{Mat}_b$.

For density take slices $B_i$ of size $c$ by $b$, with $B_1$ having columns $x_j e_j$, $B_2=(e_1+\cdots+e_b)e_1^t$, and $B_i=t e_{i-1}e_1^t$ for $3\le i\le a$. At $t=0$, $T_1$ is diagonal with distinct entries for generic $x_j$ and $T_2$ has all off-diagonal entries $x_jx_\ell$ nonzero. Thus the two generate the full algebra by spectral projection, also for generic $t$. The block with both $b$ indices equal to 2 is $x_2^2 E_{11}$. First columns of blocks with indices $(1,j)$ span $k^a$ by independence of $x_1e_1,e_1+\cdots+e_b,te_2,\ldots,te_{a-1}$ for nonzero parameters. Using $E_{11}$ and transposes gives every matrix unit. Both generation conditions are open by word minors.

Here are alignment details including the ring version needed below. In a trace fiber meeting $U$, choose a word basis through length $n^2-1$ by successive span growth. Its trace pairing is invertible by duality of matrix units. Pairing each left product by one letter with every basis element therefore recovers all left multiplication matrices. Equal traces give an algebra isomorphism carrying letters to letters. This works over any local $k$-algebra whenever the chosen trace determinant is a unit on the first side, since it is then a unit on both. A matrix algebra automorphism is inner there. The first diagonal matrix unit maps to an idempotent with free rank-one image (the images of all diagonal units split the free module into isomorphic summands). Applying the images of the first-column units to a generator gives the required basis.

The second-factor subalgebra is preserved, since the same words in $T_j$ span on both sides over fields and, over local rings, we use points where both have a unit basis minor. Restriction followed by taking the commutant factors the conjugator as $H=P\otimes R$. Symmetry of every letter implies $H^tH$ is an invertible scalar, hence so are $P^tP,R^tR$ by the tensor identity. The multipliers are squares of the sums of entries of the respective first columns, even over rings. Divide by these units to normalize to isometries. Over fields there is exactly one such product isometry since the commutant is scalar and $z^2=1$ forces $z=1$. Over rings, entrywise squares of the normalized matrices fix the ones vectors, by squaring the column sums. This distinction is used below.

On the reduced trace fiber the unique normalized product aligner from a fixed $D$ to a varying Gram matrix is regular. Its projective class is the one-dimensional kernel of the linear intertwiner equations, locally given by minors. Divide a local representative by its first column sum to obtain the unique isometry. Hence one can replace a varying $F$ by $FH$ to align to the fixed Gram matrix regularly on the fiber.

## Reduction to symplectic geometry

Put $w=w_c$, $\lambda=w^tF$. Its entries are the unique square roots of the diagonal of $D$. The canonical-vector issue in bilinear Witt extension is classical, see [Dummit and Voight, appendix with Foote on symmetric bilinear forms](https://arxiv.org/abs/1702.00092). The following change of form also controls degenerations.

* For odd $c$, $V=kw\perp w^\perp$. The second summand is symplectic of dimension $h=c-1$ and the isometry group acts as its full symplectic group. Use $E=W$, $A=F+w\lambda$ with image in $w^\perp$, and alternating Gram $M=D+\lambda^t\lambda$.
* For even $c$ take the symplectic form $J=I+ww^t$ on $V$, of dimension $h=c$. It is alternating and $J^2=I$. The isometry group equals the symplectic stabilizer of $w$, since $Jw=w$. Use $E=W\oplus ke$, $A=[F,w]$ and

$$
 M=A^tJA=\begin{pmatrix}D+\lambda^t\lambda&\lambda^t\\ \lambda&0\end{pmatrix}.
$$

These group identifications hold on reduced varieties. The symplectic group is smooth, and its nonzero-vector stabilizer is smooth since a nonzero vector can locally be extended to a symplectic basis by choosing a partner with unit pairing and projecting the remaining vectors to the complement. In particular the equations $Q^tQ=I,\ Q^tw=w$ cut out the reduced group, also for tangent calculations.

### Orbit poset

For a fixed aligned Gram matrix let $N=\ker M$ and $r=\operatorname{rank}M$. The orbit set is exactly

$$
\left\{K\subseteq N : \quad 2\dim(N/K)\le h-r,\qquad
 e\notin K\text{ if }c\text{ is even}\right\}.
$$

The parameter is $\ker A$. The orbit of $K'$ lies in the closure of that of $K$ precisely when $K\subseteq K'$.

Indeed a complement of $N$ maps to a nondegenerate symplectic subspace and $N/K$ maps to a totally isotropic space in its complement. Hyperbolic bases give both necessity and sufficiency of the dimension bound. In even dimension the nonzero image of $e$ can be sent to $w$ by a symplectic transformation. In both cases one recovers an $F$ with Gram $D$ by reversing the displayed formulas. Maps with the same kernel and Gram give an isometry on their images extending by completion of hyperbolic bases. In even dimension it fixes $w$. Regular alignment proves necessity of kernel inclusion under specialization.

For sufficiency, choose a complement of $N$ containing $e$ if $e\notin N$ in the even case. When $e\in N$, choose a basis for $N/K$ adapted to $K'/K$ with the class of $e$ among the unselected vectors, possible since $e\notin K'$. Extend the isotropic basis to hyperbolic pairs orthogonal to the nondegenerate summand. Multiply the selected vectors by $z$ and their partners by $z^{-1}$, fixing the remaining basis. This fixes $w$ in the even case. The limit at zero has kernel $K'$.

Consequently there is a unique closed orbit except when $c$ is even and $\lambda=0$. In that case the closed orbits are the hyperplanes of $N$ avoiding $e$, parametrized by the affine space $(\ker D)^*$ via $K=\{x+f(x)e:x\in\ker D\}$. A given orbit specializes to every such hyperplane containing its kernel.

### Why polynomial invariants cannot repair the failure

In even dimension every polynomial on the space of $F$ invariant under the middle isometry group extends to a symplectic invariant on pairs $(F,v)$ with restriction at $v=w$ equal to the original polynomial. For $v\ne0$ choose $g\in\operatorname{Sp}(J)$ sending $w$ to $v$ and evaluate the original polynomial on $g^{-1}F$. This is well defined by stabilizer invariance and regular by local symplectic basis completion. The missing locus $v=0$ has codimension $c\ge2$. A rational function regular off this locus is polynomial, since any irreducible denominator after cancellation would give a pole along a divisor. Invariance extends by density.

For the unrestricted symplectic action on pairs the same hyperbolic degeneration kills the whole radical image, including $v$ if needed. Thus equal alternating Gram matrices imply equality of these polynomial values. In odd dimension the direct symplectic splitting gives the same conclusion at fixed $\lambda$. After alignment, **every trace fiber meeting $U$ is a fiber of all polynomial invariants on geometric points**. This argument does not assume finite generation or separation for a nonreductive group.

### A small fiber consisting entirely of closed orbits

In format $(a,b,c)=(2,3,6)$ let $D$ be the adjacency matrix of the cycle $1,2,4,5,6,1$ with vertex 3 isolated, ordering coordinates first by the $a$-index. This alternating matrix has rank four since its kernel is spanned by the isolated vertex and the sum on the cycle. Here $T_1=E_{23}+E_{32}$ and $T_2=E_{13}+E_{31}$ generate all matrix units by products and squares. Blocks $(1,3),(3,1)$ on the $b$ indices are $E_{12},E_{21}$ of size two. Hence the full-algebra tests hold. Now $h=6,r=4$ and $N=\ker D\oplus ke$. Exactly one radical direction must survive, so every admissible kernel is a hyperplane avoiding $e$. There are precisely an affine plane's worth of closed orbits. Representatives vary algebraically by fixing an embedding of a symplectic complement of $\ker D$ into a symplectic four-space orthogonal to $w$, and mapping $x\in\ker D$ to $f(x)w$.

## Exact inseparability of trace coordinates

Let $E_0=k(F)$, $B=k(\tau)$, and $L=E_0^{O_a\times O_c\times O_b}$ for the reduced groups. We first give polynomial coordinates generating $L$ as a field.

Choose a matrix $Y$ whose columns are words in the $T_j$ applied to $w_b$, forming a basis generically. Such words exist by full generation. For columns $y_i$ form

$$
C_{ij}=(I_a\otimes y_i)^t D(I_a\otimes y_j).
$$

They span the same space as the blocks of $D$. Choose $X$ with columns words in the $C_{ij}$ applied to $w_a$, again a basis generically. Then $X,Y$ transform by left multiplication by $P,R$. Set $Z=X\otimes Y$. Take the following entries as $\sigma$:

$$
 X^tX,\quad w_a^tX,\quad Y^tY,\quad w_b^tY,\quad
 Z^tDZ,\quad \lambda Z .
$$

They are invariant. Equality on the open set where $X,Y$ are invertible identifies the two frames by isometries and hence aligns $D,\lambda$. The generic aligned maps are in one orbit. In fact if $c\le n$ the generic $F$ is surjective and $\ker F=\ker D$, so the induced map of images is an isometry. If $c>n$ the image is generically nondegenerate with nonalternating complement, an open condition witnessed by the coordinate inclusion. Complements of this kind are isometric. To see this, split off normalized lines until an alternating space remains, then absorb each hyperbolic pair $u,v$ using a unit line $d$ via the orthonormal triple $d+u,d+v,d+u+v$.

Put $g_i=i(i-1)/2$, $d=\max(c-n,0)$. The dimension of this generic orbit is

$$
o=g_a+g_b+g_c-g_d .
$$

Indeed the reduced isometry group in size $i$ has dimension $g_i$ by the symplectic descriptions, and the product stabilizer on the domain is trivial by alignment. The middle stabilizer fixes the image pointwise. At a generic point it is trivial for surjections and the complement isometry group otherwise.

The differential kernel of $\sigma$ also has dimension $o$. For a variation annihilating $\sigma$, the matrices $\dot X X^{-1},\dot Y Y^{-1}$ are symmetric and kill their respective ones vectors. These are exactly the Lie algebra conditions for the reduced groups. Subtract the corresponding orbit variations to arrange $\dot X=\dot Y=0$. Writing $V=\dot F$, the remaining conditions are

$$
 F^tV+V^tF=0,\qquad w^tV=0.
$$

For a surjection the first forces $V$ to vanish on $\ker F$, giving $V=SF$ for symmetric $S$ with $Sw=0$. For an injection with nondegenerate image $I$, decompose $w=u+v$ along $I\perp I^\perp$, with $v\ne0$ by nonalternation of the complement. The map $Fx\mapsto Vx$ has blocks $A,C$ with $A$ self-adjoint and $Au+C^*v=0$, using adjoints for the two restrictions. Complete it to a self-adjoint operator by adjoining $C^*$ and a self-adjoint block $H$ with $Hv=Cu$. Such a block exists by prescribing one row of a symmetric bilinear form in a basis beginning with $v$. This gives $Sw=0$ as required. The tangent stabilizer has dimension $g_d$ since the frames fix the two domain factors infinitesimally and the remaining complement block kills $v$. Thus the orbit directions have dimension $o$.

By the generic fiber dimension theorem $k(\sigma)$ has transcendence degree $cn-o$. The differential rank just computed equals that number, so $E_0/k(\sigma)$ is separably generated by the differential criterion over the perfect field $k$. Consequently $E_0\otimes_{k(\sigma)} E_0$ is reduced. For $f\in L$, $f\otimes1-1\otimes f$ vanishes at all field points after algebraic closure by the generic single-orbit assertion (both maps from the field $E_0$ are injective). Hence the difference is zero. Expanding in a vector space basis containing $1$ gives $f\in k(\sigma)$. This proves $L=k(\sigma)$.

### Height at most one

Localize $E_0\otimes_B E_0$ at any prime. The two generic matrices have the same traces there, and alignment over a local ring gives normalized $P,R$ conjugating their Gram matrices. Apply entrywise squaring to these identities. The squared factors now fix the ones vectors and the squared $\lambda$ entries are the diagonals of the original Gram matrices. In detail, writing $H=P\otimes R$ and $D'=HDH^t$,

$$
 (\lambda'_i)^2=\sum_j H_{ij}^2\lambda_j^2 .
$$

Consequently the squared frame matrices transform by the squared factors and the squared $\sigma$ entries agree, by the same polynomial identities as over fields. This holds at every localization, hence in the tensor product itself. The same vector space basis argument gives $L^2\subseteq B$.

### Degree

For the differential of the traces, use alignment over the dual numbers. The domain variations are now induced by arbitrary symmetric matrices $A,B_1$ of sizes $a,b$, with no ones-vector condition. They act on $D$ by commutator with $A\otimes I+I\otimes B_1$. Conversely all such variations occur by dual-number isometries. The kernel on these pairs consists exactly of the two scalar directions. Indeed a vanishing variation of $D$ fixes every letter, so the combined operator commutes with a full algebra and is scalar. Each summand must then be scalar. Thus these variations of $D$ contribute $g_a+a+g_b+b-2$ dimensions.

The fiber directions $\dot D=0$ have dimension $c(c+1)/2$ for a surjection, by the symmetric-operator argument above without the ones constraint. For an injection they have dimension $n(n+1)/2+n(c-n)$ by the free lower block and self-adjoint upper block. In either case this equals $g_c-g_d+m$. Therefore

$$
\operatorname{rank}(d\tau)=cn-o-(m+a+b-2).
$$

Since $E_0/L$ is separably generated, this is also the rank of the trace differentials inside $\Omega_{L/k}$. Thus $\dim_L\Omega_{L/B}=m+a+b-2$. In an exponent-one finite extension of characteristic two this dimension is the base-two logarithm of the degree. Indeed adjoin generators successively outside the preceding field, each with square in the base. Every step is quadratic, and the square relations present the extension by dimension count, imposing no differential relations. Finiteness here follows from finite generation of $L$ and $L^2\subseteq B$. This proves the degree formula.

## Scope

The poset statements concern orbits of geometric points. The field formula is generic. It does not describe the full scheme structure of special fibers. The polynomial-invariant collision uses nonreductivity of a reduced bilinear isometry group in characteristic two and does not assert anything analogous for reductive quadratic orthogonal groups. None of these arguments uses a finite-field acceptance estimate.
