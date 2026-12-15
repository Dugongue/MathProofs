# Degenerations of cubic forms and algebras of nilpotency class two

**Written proof for independent review.** Given two objects on the same coordinate space, can invertible changes of basis carry the first arbitrarily close to the second? Use the full general linear group, with one change of basis for the whole object. For polynomials the action is linear substitution. For a bilinear law $\mu$ the transformed law is $g\mu(g^{-1}-,g^{-1}-)$.

**Theorem.** Each of the following orbit closure membership problems is NP-hard over the complex numbers and $\exists\mathbb R$-complete over the reals. Inputs are dense with rational coefficients. Closures are Euclidean, equivalently Zariski for the complex orbits. Reductions are deterministic polynomial-time many-one reductions.

1. Homogeneous forms of any fixed degree $d\ge3$. For cubics both forms can be required to be absolutely irreducible. The same hardness and real completeness hold for **exact linear substitution** allowing a singular matrix.
2. Lie algebras of nilpotency class two, even from a direct sum of $r$ three-dimensional Heisenberg algebras to a law with derived algebra of dimension $r$.
3. Commutative associative algebras with all triple products zero, even from the law $e_i^2=f_i$ with all other products zero on a basis of $2r$ vectors, to a law with square of dimension $r$.
4. Unital commutative local algebras, even with both Hilbert functions $(1,r,r)$ and source the unitization in part 3.
5. Alternating forms of any fixed degree $d\ge3$, both for orbit closure membership and for exact pullback by a possibly singular linear map.

In all cases the source depends only on the size parameter. In the real reductions **every** target belongs to the corresponding complex orbit closure, even when the real answer is negative. The problem concerns containment. For example, all positive-degree forms have zero in their orbit closures, making pairwise intersection automatic.

Any singular endomorphism is a limit of invertible ones, so an exact linear substitution or pullback of forms in the same format always gives orbit closure membership.

The proof develops the slice method of David Ganz, [Complex Tensor Border Rank Is NP-Hard](https://hexagonmath.org/2612.02001v1). For three independent changes of basis on tensors see [Bläser, Ikenmeyer, Lysikov, Pandey and Schreyer](https://doi.org/10.1137/1.9781611976465.152). The issue for a single change of basis is that it can mix all the designated spaces, even in an unbounded sequence. We first prove how to recover those spaces for cubics.

## 1. Recovering a family of quadrics from a cubic

Fix $r\ge5$. Let $Q=(Q_1,\ldots,Q_r)$ be independent quadrics on an $r$-dimensional space $X$, with some linear combination of matrix rank at least five. Allow unused coordinates. Call $Q$ admissible if it is a limit of tuples
$$
 B(\ell_1^2,\ldots,\ell_r^2)^{\mathsf T},
 \qquad B\in{\rm GL}_r,
$$
with the $\ell_i$ linear coordinates on $X$. All limits and linear maps here use the chosen field, real or complex. Put $p=r+1$, take $y,x$ of length $r$, $t$ of length $p$, and $s$ an $r\times p$ matrix of variables. Define
$$
 F_Q=y^{\mathsf T}(Q(x)+st),\qquad F_*=\sum_i y_i(x_i^2+\sum_j s_{ij}t_j).
$$
Both are absolutely irreducible. As a polynomial in the $y_i$ each is linear with relatively prime coefficients. Indeed a divisor common to the first two coefficients is independent of the first row of $s$, so it divides all $t_j$ by comparing coefficients in that row.

**Claim.** $F_Q$ belongs to the orbit closure of $F_*$ if and only if $Q$ is admissible. For sufficiency substitute $x_i\mapsto\ell_i$, $y\mapsto B^{\mathsf T}y$, $s\mapsto B^{-1}s$. This also gives exact substitution if the tuple has the displayed representation with dependent $\ell_i$.

For necessity, write $D=\{y=0\}$ and $E=\{y=t=0\}$ as spaces of directions. In the cubic $F_Q$ the directions with directional derivative of matrix rank at most $2r$ are exactly $D$. Directions in $D$ give sums of $r$ products with the $y_i$. Outside $D$ the restriction of the derivative to the $s,t$ variables alone is $a^{\mathsf T}st$ for $a\ne0$, of rank $2p$. This test also applies to $F_*$.

Suppose substituted copies of $F_*$ converge to $F_Q$. The corresponding inverse images of $D,E$ have a common subsequential limit $D',E'$ by compactness of the flag variety. Derivative rank bounds are closed, so $D'=D$ by dimension. On any subspace $L$ in $D$, restrict **all** first derivatives to $L$. Their joint support dimension means the codimension in $L$ of the common radical of their polar bilinear forms. This is the rank of the matrix obtained by vertically stacking the symmetric matrices of the restricted coordinate derivatives. On the transported copies of $E$ the bound is $r$, since the source restrictions use just $x$. Hence this bound holds on $E'$ by taking convergent bases.

We show it forces $E'=E$. Write $b=\dim t(E')$. Then $J=E'\cap E$ has codimension $b$ in $E$. The restricted quadrics are spanned by
$$
 R_i=Q_i(x)+s_i t,
$$
where $s_i$ denotes row $i$. Map $v\in E'$ to the tuple of functionals on $E'$ obtained by polarizing the $R_i$ against $v$. On pure $s$ directions in $J$ its image has dimension at least $rb-b$, because arbitrary rows can prescribe all $r$ functionals on $t(E')$ and the pure $s$ space loses at most $b$ dimensions in $J$. These images vanish on $J$. If $b\ge2$ this already exceeds $r$. If $b=1$, the image after restricting the functionals further to $J$ has dimension at least three. Indeed on $E$ a combination has rank at least five, and restriction to a hyperplane loses at most two. This adds at least three to $r-1$, again impossible. Thus $b=0$.

The converging flags may now be aligned with $D,E$ by changes tending to the identity, by completing convergent adapted bases. The resulting substitutions preserve the flag. Their $y$ outputs are invertible linear functions of $y$ alone and their $t$ outputs vanish on $E$. Take the $y$ derivatives restricted to $E$ and then to the pure $x$ space. They give invertible mixtures of $r$ squares of linear forms on $X$, converging to $Q$. The linear forms can be perturbed to independent ones with arbitrarily small change in each tuple, by density and continuity for each fixed mixing matrix. This proves the claim.

For degree $d>3$ multiply source and target by $w^{d-3}$ in one extra variable. A convergent sequence of substituted products with nonzero limit gives projective limits of the substituted linear form and cubic separately along a subsequence. Multiplication is continuous on projective spaces of forms, since a product of nonzero polynomials is nonzero. Unique factorization and irreducibility of $F_Q$ force the limiting cubic factor to be $[F_Q]$. Rescale the cubic representatives to converge to $F_Q$ and restrict to $w=0$. The resulting cubics come from possibly singular substitutions of $F_*$, since every real or complex scalar has a cube root. Approximate each substitution by invertible ones. The reverse implication follows by leaving $w$ unchanged.

## 2. Recovering the products of an algebra

Identify quadrics with their symmetric matrices $M_i$. On $X\oplus Z$, where $Z$ has basis $f_i$, use the product
$$
 xx'=\sum_i (x^{\mathsf T} M_i x')f_i,\qquad Z(X\oplus Z)=0.
$$
Triple products vanish and independence gives square $Z$. The tuple of coordinate squares gives the source in part 3. Admissibility suffices for degeneration by separate invertible changes on $X,Z$. Conversely, even after an arbitrary change of basis, restriction of inputs to $X$ and projection of the output to $Z$ give a mixture of $r$ squares. Singular mixing and input matrices can be perturbed as before. Thus degeneration is equivalent to admissibility.

Adjoining a unit preserves both directions. Each algebra so obtained has nilpotent maximal ideal $X\oplus Z$, residue field the ground field, and the stated Hilbert function. In a converging sequence of unital laws the radical hyperplanes converge, since each is the kernel of $v\mapsto{\rm tr}(L_v)$, with $L_v$ left multiplication. Indeed this trace is the dimension times the residue scalar. Align the hyperplanes by changes tending to the identity and restrict to them. This gives degeneration of the original nonunital laws. Conversely extend the original changes by the identity on the unit.

For Lie algebras use two copies of $X$ and center containing $Z$, with bracket represented by the alternating matrices
$$
 A(M_i)=\begin{pmatrix}0&M_i\\-M_i^{\mathsf T}&0\end{pmatrix}.
$$
The output lies in $Z$, with all brackets against $Z$ zero. This verifies Jacobi and the derived dimension. Coordinate squares give precisely the stated Heisenberg sum. Admissibility suffices by using the same input transformations on both copies. For necessity, any transformed source restricted to the two input copies and projected to $Z$ gives a tuple of mixtures of $r$ decomposable alternating forms, since pullback preserves wedges. We will only need to exclude limits of these mixtures in the negative cases.

### Alternating trilinear forms

Write $\alpha_i$ for the two-form represented by $A(M_i)$ on two copies of $X$ with coordinates $x,x'$. Put $a=2r+2$ and $p=a+1$. Use $a$ coordinates $y_i$, $p$ coordinates $t_j$ and $ap$ coordinates $s_{ij}$. Extend $\alpha_i$ by zero for $r<i\le a$. The target is
$$
 \Omega=\sum_{i=1}^a y_i\wedge\left(\alpha_i+\sum_{j=1}^p s_{ij}\wedge t_j\right).
$$
The source replaces the first $r$ two-forms by $x_i\wedge x'_i$. In a positive instance write $Q=B(\ell_i^2)_i$. Substitute $\ell_i$ on both copies, using $B^{\mathsf T}$ on the first $r$ coordinates of $y$ and $B^{-1}$ on the first $r$ rows of $s$. This gives the target exactly and hence also in the orbit closure.

The proof of recovery in Section 1 applies with the following details. Contractions of rank at most $2a$ identify $D=\{y=0\}$, because a nonzero $y$ component gives rank $2p$ already on the $s,t$ block. The contractions restricted to $E=\{y=t=0\}$ in the source have joint support dimension at most $2r$. For a limiting $E'$ in $D$ with $b=\dim t(E')>0$, pure $s$ vectors in $E'\cap E$ give an image of dimension at least $(a-1)b$ under the stacked matrices of the restricted contractions. Indeed $E'\cap E$ has codimension $b$ in $E$ and each of the $a$ rows can originally prescribe any functional on $t(E')$. This exceeds $2r$, so $E'=E$. Align the flags, contract with the first $r$ coordinate vectors of $y$ and restrict to the two copies of $X$. The marker terms disappear since the substituted $t$ and $y$ vanish on $E$. The result expresses the target tuple as a limit of mixtures of $r$ decomposable alternating forms. Section 3 excludes this on negative instances.

For higher degree take the exterior product with the volume form of $d-3$ fresh coordinates in both objects. To see why no unwanted degeneration appears, the covectors $\lambda$ on the original space satisfying $\lambda\wedge\Omega=0$ are exactly zero. For each coordinate of $\lambda$ choose a triple $y_i,s_{ij},t_j$ avoiding that coordinate. If it is an $s$ coordinate choose a different row and column from its own. On the resulting four coordinates the only term of $\Omega$ is the chosen triple, so the wedge reads out that coefficient up to sign. Thus on the enlarged space the wedge kernel consists exactly of the fresh covectors, for source and target alike. In a convergent sequence of pullbacks by invertible maps these kernels converge by constant rank. Align them by changes tending to the identity. The substitutions now preserve the fresh covector space, and wedging with its volume form discards fresh components of the remaining covectors. Consequently the target trilinear form is a limit of invertible substitutions of the source trilinear form times nonzero scalars. Absorb each scalar by cube roots. Exact positive pullbacks extend by the identity.

## 3. The finite-section obstruction

Write $W=\langle M_1,\ldots,M_r\rangle$. Suppose it contains fewer than $r$ projective squares, all with zero projective tangent in the square section. That is, in a normalized matrix chart the linear equations of $W$ and the rank-one equations together have zero infinitesimal variation there. Then $Q$ is inadmissible and the Lie degeneration also fails.

Indeed the projective decomposable alternating forms in $A(W)$ correspond to exactly these squares. Rank of $A(M)$ equals twice rank of $M$. The same tangent test holds because the four-index Pfaffians with two indices in each half restrict to signed two-rowed minors of $M$. Symmetry identifies a normalized rank-one matrix with a square even to first order, by using its pivot column and row at a nonzero diagonal pivot.

For either limit of mixtures the output tuples are eventually independent. Their spans converge by a nonzero minor and have a basis of $r$ squares or wedges respectively. Take simultaneous projective limits of those basis points. They belong to the limiting section by closedness, so two must coincide. Normalize the colliding representatives at a common pivot and divide their nonzero difference by its norm. A subsequential unit limit lies in the limiting span with pivot zero. It kills the differentials of all the minors or Pfaffians, since the difference of a quadratic at two points equals its differential at their midpoint on their difference. This contradicts the tangent test.

## 4. Completing a section by independent squares

We give the construction to make explicit why all unwanted projective limits are excluded. Start with homogeneous quadrics in $m$ coordinates, one called $u$. Linearize products as symmetric matrix entries and let $A$ be the resulting kernel. Assume the entry $M_{uu}$ is nonzero as a functional on $A$. Let $K$ be its kernel there. We enlarge $A$ by independent squares spanning a space $B$ whose intersection with the original matrix block is exactly $K$. In $W_0=A+B$ the only squares involving auxiliary coordinates will be the specified points, with zero projective tangent.

For each rational basis matrix $M$ of $K$ use a separate auxiliary block as follows. Put $l=m+4$. Take three parts indexed by integers modulo $l$ and triangles
$$
 (a,b,a+b+\epsilon),\qquad \epsilon=0,1.
$$
Index coordinates by the vertices, edges and triangles. A flag is a vertex in an edge in a triangle. Let $y_f$ have ones on these three faces and zeros elsewhere. Give each flag sign $\sigma_f$ equal to $(-1)^\epsilon$ times the sign of the permutation recording the order in which the three parts enter. Write $Y$ for the column matrix and $J$ for the diagonal of signs.

Each comparable pair of distinct faces occurs twice with opposite signs. This follows by changing the missing choice, including switching triangles across a fixed edge. Each single face also has balanced signs by grouping with a second face of fixed different size. Thus $YJY^{\mathsf T}=0$. The relation on the squares is unique up to scale, since vanishing at each comparable pair forces opposite coefficients, and the adjacency graph of flags sharing two faces is connected. Adjacent swaps connect each triangle's six flags. Switching from a type zero triangle to type one across the first two vertices and back across the first and third increments $b$, and using the second and third instead increments $a$.

The only projective squares in this auxiliary span are the listed ones. Coordinates are grouped by face size. Within a group all off-diagonal entries vanish. The differences of group sums annihilate every column, hence annihilate any square matrix in the span on the left. Consequently its vector has one nonzero coordinate in each group with equal value. Incomparable pairs have zero entry, which forces a flag. At a normalized flag the within-group products kill all first-order changes of unused coordinates and the group sums kill the rest.

There are $2N=12l^2$ flags and $3l+5l^2$ faces. For the form $J$ the row space $U$ of $Y$ is totally isotropic, with $N-\dim U\ge m$. We need an $m$-row matrix $P$ satisfying
$$
 PJY^{\mathsf T}=0,\qquad PJP^{\mathsf T}=M.
$$
Pair positive and negative positions arbitrarily and let $H$ consist of vectors equal on paired positions. Then $H=H^\perp$. The image of $H\cap U^\perp$ in $U^\perp/U$ has dimension $N-\dim U$, by subtracting the rank $\dim U-\dim(U\cap H)$ of the pairing with $U$ and then $\dim(U\cap H)$. Take $m$ independent such classes and lift to rows $P_0$. By nondegeneracy on the quotient take dual rows $P_1$ in $U^\perp$. Replace $P_1$ by $P_1-\frac12(P_1JP_1^{\mathsf T})P_0$ so its self-pairing vanishes. Then $P=P_0+\frac12 MP_1$ works.

Use the squares of $(P_f,y_f)$ for columns $P_f$, padding other blocks by zero. Their signed sum is $M$ on the original block alone. Conversely, killing every auxiliary diagonal block forces coefficients in each block proportional to its unique relation, also killing the mixed entries. Independence of the prescribed matrices gives independence of all lifted squares and the desired intersection. A square using an auxiliary coordinate uses only one block by the cross-block zeros. Its auxiliary part normalizes to $y_f$, and the mixed entries are determined by the auxiliary blocks by the relation calculation. They force the original vector part to be $P_f$. The same argument kills infinitesimal changes, first in the auxiliary blocks and then at the mixed entries. These conclusions hold in $W_0$ since adding $A$ affects only the original block.

Thus $\dim W_0=\dim B+1$. A solution with $u=1$ supplies the one missing square, while absence of any nonzero solution leaves just the isolated auxiliary points. Append five independent one-dimensional diagonal blocks to the space, taking their direct sum with $W_0$. This preserves the deficit or the square basis, since cross-block zeros also kill tangent directions into other blocks. It supplies a combination of rank five.

To ensure the space dimension is at least the matrix size, before the construction add $m_0$ fresh variables to an initial system of size $m_0\ge2$. Constrain each new variable only by its square being zero. They vanish on every solution, and the cross-entries with the initial coordinates are free in $K$. With $m=2m_0$ this gives $\dim K\ge m_0^2$ and
$$
 m+(3l+5l^2)\dim K\le 1+12l^2\dim K.
$$
Pad matrices by zero rows and columns to their space dimension $r$ without creating points or tangent directions. All operations have polynomial bit cost by minor bounds for a constant number of successive stages of rational linear algebra. Even the dense arrays of fixed degree have polynomial size.

## 5. Starting systems and complexity

Over the complex numbers reduce [graph three-colorability](https://doi.org/10.1016/0304-3975(76)90059-1). Use three coordinates $x_{vc}$ for each vertex and impose
$$
 x_{vc}^2=u x_{vc},\qquad
 u\sum_c x_{vc}=u^2,\qquad x_{vc} x_{wc}=0\quad(vw\text{ an edge}).
$$
At $u=0$ everything vanishes and at $u=1$ these are exactly proper colorings. The linearized system permits $M_{uu}=1$ by setting the $ux$ and $xx$ diagonal entries to $1/3$ and distinct $x$ cross-entries to zero.

Over the reals use [ETR-INV, Abrahamsen, Adamaszek and Miltzow, Theorem 7](https://arxiv.org/pdf/1704.06969). Its equations are $x=1$, $x+y=z$, $xy=1$ on $[1/2,2]$. Add equations $x-1/2=a^2$, $2-x=b^2$ for each variable, with separate slack variables. Homogenize this quadratic system to degree two using $v$. Denote all original and slack coordinates by $q$ of length $k$. Impose also
$$
 v^2=uv,\qquad h^2=uv-u^2,\qquad
 q^{\mathsf T}q+c^2=4(k+1)u^2.
$$
At $u=1$ real solutions require $v=1$ and every feasible assignment lifts since each coordinate of $q$ has absolute value at most two. At $u=0$ no nonzero real solution exists. At $u=1$ a complex solution always exists with $q=0,v=0,h=i,c=2\sqrt{k+1}$. This ensures the linearized functional is nonzero over the rationals by invariance of rank under field extension.

On positive instances choose the square basis. Expressing the quadrics in that basis gives the exact substitution in Section 1, and perturbing the linear forms gives admissibility. Negative instances are excluded by Section 3 even for unrestricted degenerations. For complex orbits the sequence criterion is valid by [Chevalley's theorem](https://stacks.math.columbia.edu/tag/054K) and Euclidean density of a nonempty Zariski open in an irreducible complex variety.

Finally exact real substitution or pullback is existential. For each real orbit question write polynomial equations for the substitution and inverse matrices, including their inverse identities, and the output coefficients. The distance from this graph to the plane fixing only the output to the target equals the infimum of the output error. Both sets have polynomial-size descriptions, so the distance-zero test is in $\exists\mathbb R$ by Schaefer and Štefankovič, as recorded in [Schaefer, Cardinal and Miltzow, A40](https://arxiv.org/pdf/2407.18006). This proves real completeness. No membership in NP over the complex numbers or formal verification is claimed.
