# Irreducible linear groups containing a Siegel unipotent radical

Fix a finite field $k=\mathbb F_q$, of characteristic $p$, and an automorphism $\sigma$ of order one or two. Write $\bar a=\sigma(a)$, $k_0=k^\sigma$ and $A^*=\bar A^t$. For $V=k^{2r}$ in two blocks of length $r$ consider the group
$$
       N=\left\{\begin{pmatrix}1&A\\0&1\end{pmatrix}: A=A^*\right\}.
$$
We call any linear conjugate a Siegel radical of the corresponding type. For $\sigma=1$ this is the unipotent radical for a maximal totally isotropic subspace of a symplectic space. For $\sigma\ne1$ it is the analogous unitary group radical. Both descriptions use the form
$$
     \omega((x,y),(u,v))=x^*v-y^*u .
$$
Use alternating forms in the first case, including characteristic two, and skew-Hermitian forms in the second. The latter may equivalently be multiplied by a fixed nonzero scalar of trace zero to give Hermitian forms.

**Results.**

1. For $r\ge7$, an irreducible subgroup $G\le\operatorname{GL}(V)$ containing such a radical contains $\operatorname{SL}(V)$ or there is a form of the indicated type for which $G$ contains the special isometry group and lies in the similitude group. The form need not be supplied. We give an elementary proof using a transverse pair of radicals.
2. Given a $p$-subgroup of $\operatorname{GL}(V)$ by generators over fixed $k$, containment of some such radical is deterministically testable in polynomial time for every $r$. This includes recognition of a symmetric matrix space inside a larger additive space, up to independent left and right equivalence.

These facts allow unambiguous tensor comparison with some projected Sylow subgroups much smaller than the upper unitriangular groups in [Sylow modes](SylowModes.md). All arguments are over the given field. In the group statement, containing a radical means containing all the displayed matrices in some coordinates.

## 1. A transverse pair

Let $E$ be the first half of the coordinates. For every nonzero $v\in E$, the radical contains a transvection
$$
                  1+v\phi_v
$$
in which $\phi_v$ vanishes on $E$. Here $\phi_v(x,y)=v^*y$, identifying $v$ with its first block. These covectors are given by an invertible semilinear map $E\to\operatorname{ann}(E)$. Consequently the same statement holds for every subspace in the orbit of $E$ under $G$, with its conjugated radical.

Choose $F$ in the orbit minimizing $\dim(E\cap F)$ and put $D=E\cap F$. Suppose $D\ne0$, so $E+F$ is proper. If an orbit member $L$ is not contained in $E+F$, take $v\in L$ outside that sum. Acting on $F$ by the transvection at $v$ leaves its intersection with $E$ equal to $D\cap\ker\phi_v$. By minimality this must be $D$. The vectors of $L$ outside $E+F$ span $L$, so the corresponding covectors span $\operatorname{ann}(L)$. It follows that $D\subseteq L$.

Such an $L$ exists by irreducibility. If another orbit member $L'$ is contained in $E+F$, some one of the same covectors from $L$ does not vanish on $L'$, since otherwise $L'\subseteq L$. Its transvection takes $L'$ outside $E+F$ while fixing $D$ pointwise. Thus $L'$ also contains $D$. This makes the intersection of all orbit members nonzero and proper, impossible. Hence $V=E\oplus F$.

Use these summands as the coordinates, choosing bases to put the first radical in the displayed form. In fact the original radical consists of shears from $V/E$ into $E$, so the choice of a complement does not change the form of its matrices in corresponding quotient coordinates. In the new coordinates the opposite radical consists of lower shears with block
$$
                      B=Y K,\qquad Y=Y^*,
$$
for some invertible $K$. Indeed independent left and right changes of a self-adjoint matrix space have the indicated form, since $Y\mapsto CYC^*$ preserves the space bijectively.

## 2. Incompatible pairings

We first show that $G$ contains $\operatorname{SL}(V)$ unless $K$ is scalar with scalar in $k_0$.

### Nonscalar $K$

Take $v\in F$ that is not an eigenvector of $K^*$ in the chosen coordinates. Use the upper block $A=uu^*$ and the lower block $B=vv^*K$, with $v^*u=0$. Then $AB=0$. Commuting the lower shear with the upper gives the identity on $E$ and on $F$ the matrix
$$
                        1+v(v^*Ku)u^* .
$$
The occurring covectors $(v^*Ku)u^*$ span the annihilator of $v$ over $k$, because $v^*K$ is nonzero on $\ker v^*$ and the vectors there with nonzero value span it.

Moreover the group contains all $1+v\psi$ on $F$ for $\psi$ in a $k$-subspace of codimension at most two in $F^*$. Choose $u_0$ with $v^*u_0=0$ and $v^*Ku_0=1$. Subtract the covector obtained from $u_0$ from the one obtained from $u_0+w$, for $w\in\ker v^*\cap\ker(v^*K)$. The difference $w^*$ is realized by multiplying a shear with the inverse of another. This works even when only prime-field multiples of a general single shear are known.

The subgroup of $\operatorname{GL}(F)$ just produced, using all the noneigenvectors, acts irreducibly. If a nonzero invariant space misses a center $v$, all the occurring covectors there must vanish on that space, forcing it into $kv$, impossible. And the noneigenvectors span. Otherwise all vectors outside some hyperplane would be eigenvectors. Take a basis outside it. For $q>2$ some combination with both coefficients nonzero of any two basis vectors is still outside, forcing equal eigenvalues. For $q=2$ invertibility already forces the same eigenvalue.

We use the last argument of [Sylow modes, Section 2](SylowModes.md). In an irreducible group on a space of dimension $r$, if the group contains $1+v\psi$ for all $\psi$ in a $k$-subspace of codimension $d$ in the dual, with $v\ne0$ and $r>3d$, then the group contains the full special linear group. Indeed use all available $k$-lines of covectors at each vector in the orbit of $v$. Their common annihilators have dimension at most $d$. The hyperplane-intersection argument there forces these annihilators to be just the respective center lines. This supplies the elementary matrices in a basis from the orbit.

Thus we have $\operatorname{SL}(F)$ acting identically on $E$. This already gives $\operatorname{SL}(V)$. Conjugating the upper rank-one shears by this group allows every nonzero covector on $F$ for each center in $E$. In the lower shears one obtains every nonzero center in $F$ for each nonzero covector on $E$. The two sets of elementary matrices between the summands give all remaining ones by commutators.

### Scalar $K=\mu I$

For distinct indices $i,j,l$ use $A$ supported on the pair $i,j$ with $A_{ij}=a$, $A_{ji}=\bar a$, and $Y$ supported on $j,l$ with $Y_{jl}=b$, $Y_{lj}=\bar b$. The products $ABA,BAB$ vanish. The commutator of upper and lower shears acts on the two blocks by
$$
       (1+tE_{il},\,1-\alpha\bar t E_{li}),
       \qquad t=\mu ab,\qquad \alpha=\mu/\bar\mu.
$$
Here $E_{il}$ denotes an elementary matrix unit. All $t$ occur. Commuting these paired groups at positions $(i,j),(j,l)$ gives the displayed pairs with $\alpha^2$ in place of $\alpha$, by the three-index commutator identity. If $\alpha\ne1$ division of pairs with equal first components supplies the full elementary groups in $F$ alone. This gives $\operatorname{SL}(V)$ as before.

## 3. Consistent pairings and overgroups

Now $\mu\in k_0^\times$. Both opposite radicals have all self-adjoint blocks. They generate the special isometry group of $\omega$, meaning $\operatorname{Sp}_{2r}(k)$ or $\operatorname{SU}_{2r}(k/k_0)$ as appropriate. Here are details.

The groups lie in the isometry group and have determinant one. The paired elementary matrices from Section 2 give
$$
                     (C,C^{-*})\qquad C\in\operatorname{SL}_r(k),
$$
where $C^{-*}=(C^*)^{-1}$. The two shears at the same diagonal position generate the special linear group of degree two over $k_0$ on that pair of coordinates. In particular they give the signed interchange and all reciprocal scalings over $k_0$. Thus the generated group has all the indicated pairs with $\det C\in k_0^\times$.

It is transitive on the totally isotropic $r$-spaces. For such a space $L$, move its intersection with $E$ to the first $s$ coordinates of $E$. Its projection to $F$ must now be the span of the last $r-s$ coordinates there, by orthogonality and dimension. Modulo the intersection, the space is the graph of a self-adjoint map on these last coordinates by isotropy. Remove it by an upper shear and exchange the last pairs. Finally the stabilizer of $E$ in the special isometry group consists precisely of the displayed pairs with $\det C\in k_0^\times$ and the upper radical, by the block equations. In the alternating case the same block equations force determinant one on the entire isometry stabilizer of $E$, so the entire isometry group is special.

The special group acts transitively on nonzero isotropic vectors. It suffices to see this for the vectors lying in a totally isotropic $r$-space. Every isotropic vector does so. In fact for $(x,y)$ with $y\ne0$ one can solve $Ay=-x$ with $A=A^*$ because $y^*x\in k_0$. Change coordinates by congruence so that the prescribed column is the first one, where the sole condition is that the diagonal entry be fixed by $\sigma$. The upper shear now puts the vector in $F$.

The special group is generated by
$$
          t_{v,a}: z\longmapsto z+a v\omega(v,z),
        \qquad \omega(v,v)=0,\qquad a\in k_0.
$$
Indeed self-adjoint matrices are spanned over $k_0$ by the matrices $vv^*$, as seen by using a single coordinate or two coordinates and subtracting the diagonal terms. Thus these transvections generate the two opposite radicals.

### Overgroups in the alternating case

Suppose $G$ contains the symplectic group. For every nonzero $v$ the $k$-space of covectors $\phi$ with $\phi(v)=0$ and $1+s v\phi\in G$ for every $s\in k$ contains $k\omega(v,-)$. If it is larger then it is all of $\operatorname{ann}(v)$. Indeed the stabilizer of $v$ acts irreducibly on the quotient by that line, identified with $v^\perp/kv$, since it contains the full symplectic group on the complement of a hyperbolic pair through $v$. In this case transitivity gives all elementary matrices. Otherwise conjugation by each $g\in G$ preserves the assignment $v\mapsto k\omega(v,-)$. Thus for each $v$ the covector $\omega(gv,g-)$ is a multiple of $\omega(v,-)$. The multiple is independent of $v$ by linearity and nondegeneracy. Hence $G$ acts by similitudes.

### Overgroups in the unitary case

Suppose $G$ contains the special unitary group. We record two elementary form facts. A nondegenerate skew-Hermitian space over $k/k_0$ admits an orthogonal basis with any prescribed common nonzero diagonal entry of trace zero. Indeed multiply by a scalar to pass to a Hermitian form, split off nonisotropic lines and use surjectivity of the finite-field norm on nonzero scalars. A nonzero Hermitian form cannot vanish on all diagonals, by expanding on sums with arbitrary coefficients. Every such space of dimension at least two contains isotropic lines, by the norm argument on two orthogonal basis vectors. One can complete an isotropic vector to a hyperbolic pair, adjusting its partner by a multiple of the vector to kill the diagonal since $s\mapsto s-\bar s$ has image the trace-zero space.

In dimension at least three the special unitary group is transitive on nonzero isotropic vectors by matching hyperbolic pairs and their complements. The determinant of an isometry has norm one and may be corrected by scaling a nonisotropic line of the complement. Isotropic vectors span additively. Indeed every scalar multiple is isotropic, and relative to a fixed hyperbolic pair any vector in its orthogonal complement can be made isotropic by adding a suitable combination of the pair, by the trace-zero assertion. The natural space is therefore irreducible even over the prime field. From any nonzero vector in an invariant additive subgroup, a transvection difference supplies a nonzero isotropic vector, by the spanning property. The same holds for the dual by the form.

If some element of $G$ sends a nonzero isotropic vector to a nonisotropic $w$, conjugation supplies a nonidentity transvection $1+w\phi$ in $G$. All covectors giving such shears, together with zero, form an additive subgroup of $\operatorname{ann}(w)$ invariant under the special unitary group on $w^\perp$. Thus they give the whole annihilator by the preceding facts. The orbit of $w$ under $G$ spans by irreducibility, so $G$ contains $\operatorname{SL}(V)$.

Otherwise all isotropic vectors stay isotropic. For any $g\in G$ the pullback of $\omega$ by $g$ vanishes on the isotropic diagonals and thus on each entire summand $E,F$ by polarization. Write its cross term as $x^*Cy$. When $x^*y=0$, replacing $y$ by all scalar multiples shows $x^*Cy=0$, since every multiple would have to lie in $k_0$. Thus $Cy\in ky$ for every $y$, and $C$ is scalar. Taking $x=y$ a coordinate vector shows the scalar lies in $k_0$. This proves that $G$ acts by similitudes and finishes Result 1.

## 4. Normal subgroups in the special groups

We give a consequence needed for recovering a group from a Sylow subgroup. Write $J$ for the special group in either case. For $r\ge7$, if $J\le G$ and $G$ acts by similitudes, then every normal subgroup of $G$ is scalar or contains $J$.

First $J$ is perfect. In its abelianization the image of $t_{v,a}$ for nonzero isotropic $v$ depends only on $a$ by transitivity. Take three independent vectors $u_i$ in $E$. Write $v_I=\sum_{i\in I}u_i$. The identity
$$
           \sum_{I\subseteq\{1,2,3\}}(-1)^{|I|} v_I v_I^*=0
$$
follows by cancellation of each ordered pair contribution. These shears commute and multiply by adding their upper blocks. Therefore the image of $t_{v,a}$ to the power $\sum_{I\ne\varnothing}(-1)^{|I|}=-1$ is trivial, as required.

Next $J$ acts primitively on isotropic lines. Ordered pairs of distinct lines are classified by whether they are orthogonal. In the nonorthogonal case match a hyperbolic pair. In the orthogonal case extend to two hyperbolic pairs. For this take dual partners to the independent isotropic vectors and correct their mutual pairing and diagonal values by adding linear combinations of those vectors. The correction to the matrix of pairings of the partners has form $C^*-C$, which gives every alternating or skew-Hermitian matrix in the respective cases. Match the remaining complements in standard bases and correct the determinant in the unitary case as above. The graph of each type of pair is connected. For two nonorthogonal lines there is an isotropic line in the hyperbolic pair's complement. For two orthogonal lines the sum of their two hyperbolic partners spans a line nonorthogonal to both. Thus a nontrivial invariant equivalence identifies all lines. The kernel of the line action is scalar, by considering the lines in $E,F$ and lines spanned by sums of corresponding basis vectors.

If $M\triangleleft G$ is nonscalar then $[M,J]$ is nonscalar. Otherwise the transvections in $J$ commute with $M$ because conjugation to a scalar multiple must preserve eigenvalues. This would fix each isotropic center line under $M$. Now $[M,J]$ is normal in $J$ and transitive on isotropic lines by primitivity. The abelian transvection group at one line is normal in its line stabilizer. Thus all its $J$-conjugates have the same image modulo $[M,J]$, since $J$ is the product of $[M,J]$ with the line stabilizer. They generate $J$, so perfectness forces $J=[M,J]\le M$.

## 5. Recognizing the radical inside a given p-group

Let $P$ be a matrix $p$-group over $k$ in dimension $2r$. For any nonzero $y$, the vectors $Ay$ for $A=A^*$ span the entire first summand over $k$. For example use $A=vv^*$ for vectors $v$ with $v^*y\ne0$, which span. Consequently every invariant subspace of a Siegel radical is contained in its first summand or contains it. In particular that summand is its unique invariant $r$-space.

Compute any $P$-invariant complete flag by successive fixed vectors. Its $r$-space $E$ is forced to be the first summand of any Siegel radical in $P$. For $D=V/E$, compute the subgroup in $P$ acting trivially on $E$ and $D$. This uses unitriangular sifting and fixing basis vectors as in [Sylow modes](SylowModes.md), Sections 1 and 5. This subgroup consists of additive shears from $D$ to $E$. Take the largest $k_0$-space $\mathcal B$ of them, by intersecting the scalar translates for nonzero elements of $k_0$. Any desired radical lies in it.

In fixed bases the question becomes existence of an invertible $Z$ such that
$$
                        \{A Z:A=A^*\}\subseteq\mathcal B .
$$
This absorbs both basis changes as in Section 1. Take a basis $Y_1,\ldots,Y_l$ of the annihilator of $\mathcal B$ for the pairing
$$
   (Y,B)\longmapsto\operatorname{Tr}_{k/k_0}\operatorname{tr}(YB),
                   \qquad Y:E\to D,\quad B:D\to E .
$$
For the identity automorphism the field trace here is the identity map. Cycling the factors in the matrix trace shows that the condition is exactly
$$
  ZY_j\text{ alternating if }\sigma=1,\qquad
  ZY_j\text{ skew-Hermitian otherwise},\qquad 1\le j\le l.
$$
Indeed these are the annihilators of the self-adjoint matrices, by testing one diagonal position or one pair of off-diagonal positions. In the alternating case we always require zero diagonal.

### Solving the simultaneous equations with invertibility

Write $Z=X^*$, and use the representation $M$ of a two-vertex quiver with spaces $E,D$ and arrows $Y_j:E\to D$. Its dual $M^\dagger$ has the two conjugate dual spaces in reversed order with arrows $Y_j^*$. In bases we use the usual double dual identifications. The desired equations make
$$
                 \Phi=(X,-X^*):M\longrightarrow M^\dagger
$$
a morphism, since $Y_j^* X=-X^*Y_j$. Retain also the alternating diagonal conditions when applicable. Call such a morphism a form. The forms constitute a $k_0$-linear space and the task is to find one which is an isomorphism. They are closed under direct sums and under pullback by any morphism $h$ into $M$. Indeed for $h=(a,b)$ and source arrows $Y'_j$, the pulled back first matrix is $b^*Xa$ and
$$
                 (b^*Xa)^*Y'_j=a^*X^*Y_j a .
$$
Also $\Phi^\dagger=-\Phi$.

Decompose $M$ into indecomposables, grouping by isomorphism type and recording the dual types. Use the endomorphism algebra of the representation, obtained by linear equations. Idempotents in it split the representation by images and kernels. One may use the deterministic fixed-characteristic procedures for [primitive idempotents](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf#page=14) and [module isomorphism](https://ix.cs.uoregon.edu/~luks/ModIso.pdf). For module isomorphism represent the arrows and the two vertex idempotents by endomorphisms of the sum of the spaces. Duality preserves indecomposability.

We recall the local ring fact used below. An endomorphism of an indecomposable is invertible or nilpotent, by the kernel and image decomposition for a sufficiently high power. Thus nonunits belong to the Jacobson radical, since multiplying a nonunit on the left by any endomorphism still gives a nonunit and hence a nilpotent. In particular the nonunits are closed under addition. It follows that on an indecomposable isomorphic to its dual one can test for an invertible form just by testing a linear basis of the form space, after any fixed identification with the dual.

The exact test is as follows.

* Two distinct dual types must have equal multiplicities. Pair their copies.
* A self-dual type admitting an invertible form on one copy allows any multiplicity.
* Every other self-dual type must occur an even number of times. Pair its copies.

These conditions suffice. On a pair of mutually dual indecomposables $A,B$ choose an isomorphism $h:A\to B^\dagger$ and use the off-diagonal blocks $h,-h^\dagger$ with diagonal zero. This is an invertible form. In the alternating case the products with the arrows have zero diagonal because the arrows respect the direct summands. On single copies use the tested invertible forms.

To see necessity, the multiplicity condition on distinct dual types follows from Krull–Schmidt for any isomorphism $M\to M^\dagger$. Suppose there is an invertible form $\Phi$ and take a copy $A$ of a self-dual type without a one-copy invertible form. Some block of $\Phi$ from $A$ to the dual of another copy $B$ must be invertible. Indeed summing the products from the corresponding blocks of $\Phi^{-1}\Phi$ gives the identity of $A$, so at least one product is a unit by locality. The corresponding block is split injective and hence an isomorphism to its indecomposable target. The diagonal block cannot work by the one-copy assumption, so $B$ is a different copy of the same type.

On $A\oplus B$ both off-diagonal blocks of the form are now invertible by skew duality. Both diagonal blocks are nonunits after identification, by the one-copy assumption. The restriction is invertible, since after swapping rows and making identifications its reduction modulo the local radical is diagonal with invertible diagonal blocks. Equivalently use block elimination, in which the correction to the second invertible pivot belongs to the radical.

One can split off this pair orthogonally. With the restriction denoted by $D_1$ and the top right block against the remaining summands by $D_2$, replace the remaining summands by the graph of $-D_1^{-1}D_2$ into the pair. This is a graph of a morphism. The cross blocks vanish by construction and skew duality, and an invertible form remains on the other summands by pullback. Continuing forces even multiplicity. These arguments also apply to representations supported at just one vertex, since such indecomposables pair with the opposite vertex.

This proves the polynomial test and construction of $Z$ and completes Result 2.
