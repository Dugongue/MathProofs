# Constructive comparison on a vanishing triple in characteristic two

**Theorem.** Work over a fixed finite field $k$ of characteristic two. In the setting of [the pinned quotient lemma](Pinned.md), with vanishing triples and all three quotient maps prescribed, deterministic polynomial time without an oracle suffices to test feasibility, count comparisons, and give a witness for each attainable simultaneous determinant triple. This includes $k=\mathbb F_2$, where the determinant test itself is vacuous but feasibility, counts and search still have content.

This is a written proof. It supplies the even-characteristic part of the [constructive comparison algorithm](Constructive.md). The key is to measure errors in the actual images of symmetrization on radical powers. Using only membership of a symmetric error in a radical power would not justify a correction of that depth.

## 1. Setup and alternating errors

Use [Pinned, Sections 2–3](Pinned.md) including its simultaneous linear refinement of all four morphism spaces. Thus every true unitary comparison survives. Try to find a regular right generator $Q$ of the forward space, normalizing its augmentation to one, with the tests in [Constructive, Section 2](Constructive.md). As there, if a unitary comparison exists it identifies the forward space with the regular right module, so failure of any test rejects correctly. After success we must find a unit $b$ in the source endomorphism algebra $R$ with
$$
             \epsilon(b)=1,\qquad b^*D b=1,\qquad D=Q^*Q .
$$
Then $Qb$ is the desired unitary map. We also solve the source self problem $D=1$ to compute the group needed for counting and for correcting the top term.

Write $J$ for the radical, put $J^0=R$, and write
$$
  [z]=z+z^*,\qquad A_i=[J^i]=\{[z]:z\in J^i\}.
$$
Each $A_i$ is closed under $a\mapsto y^*ay$ for every $y\in R$. These are computable vector spaces. The involution preserves $J$ and the augmentation vanishes on $J$. Stabilization of the refinement gives
$$
 D-1\in A_0,\qquad x^*x-\epsilon(x)^2 1\in A_0\quad(x\in R).
 \tag{1}
$$
In particular $\delta_D(y)=y^*D y-1$ belongs to $A_0$ whenever $\epsilon(y)=1$. We use $\delta=\delta_1$.

The semisimple quotient has a distinguished scalar factor $k$ picked out by augmentation. Its identity is a central self-adjoint idempotent $\bar e$. There is a self-adjoint idempotent lift $e$ with $f=1-e\in A_0$. Indeed lift $1-\bar e$ arbitrarily to $x$, then $x^*x$ is a self-adjoint lift. Its idempotency error lies in $J$. Repeated squaring squares that error in characteristic two, so gives a self-adjoint idempotent $f$. Equation (1) for $f$ gives $f=f^*f\in A_0$. In particular $eRe=ke+eJe$ and both off-diagonal corners lie in $J$.

Two estimates will be used repeatedly. For $i\ge1$,
$$
 x\in J^i\ \Longrightarrow\ x^*x\in A_{2i-2},
 \qquad
 x\in fJ^i\ \Longrightarrow\ x^*x\in A_{2i}.
 \tag{2}
$$
For the first, write $x$ as a sum of products $u v$ with $u\in J$, $v\in J^{i-1}$. Every diagonal contribution $v^*u^*u v$ lies in $A_{2i-2}$ by (1). All cross pairs lie in $A_{2i}$. For the second estimate use $x^*x=x^* f x$ and $f\in A_0$.

If $\delta_D(y)\in A_i$ for $i\ge3$, find $x\in J^i$ with $[x]=\delta_D(y)$. Replacing $y$ by $y(1+x)$ gives error in $A_{i+1}$. In fact with $a=\delta_D(y)$ the error is
$$
 a+[x]+x^*x+[ax]+x^*a x .
 \tag{3}
$$
The last three terms belong respectively to $A_{2i-2},A_{2i},A_{3i}$. Thus arbitrary such maps lift all the way to exact isometries. Only the first two stages require more work.

## 2. The first stage

First require $\bar y^*\bar D\bar y=1$ in $R/J$, with augmentation one. For such a residue choose a block-diagonal lift $y=e+y_f$, $y_f\in fRf$. It is invertible, and $a=\delta_D(y)\in A_0\cap J$. By (3), multiplying on the right by $1+x$, $x\in J$, changes the error modulo $A_2$ by
$$
             \tau(x)=[x]+x^*x\pmod {A_2}.
$$
This is linear over $\mathbb F_2$ on $J/J^2$. Cross pairs lie in $A_2$ and (2) gives the assertion on $J^2$. In particular once a residue is known, finding a lift modulo $A_2$ is plain prime-field elimination.

We describe exactly which residues admit such a lift. Compression by $e,f$ splits every $A_i$ into its two diagonal parts and its paired off-diagonal part. The contribution of $x\in fJ$ to $\tau$ is $[x]$ alone. Thus $fJf$ can correct every element of $fA_1f$, and $fJe$ can correct every symmetric off-diagonal error in $J$. An element of $eJe$ contributes only in the $e$ block. An element of $eJf$ contributes a paired off-diagonal term and its square norm in the $f$ block. Additivity of $\tau$ shows that the necessary and sufficient remaining tests are the following.

* In the $e$ block require $eDe-e$ modulo $eA_2e$ to be in $\tau(eJe)$. This is independent of the residue.
* In the $f$ block form the spaces
$$
 B=\frac{fA_0 f\cap J}{fA_1 f},
 \qquad
 B_0=\{x^*x+fA_1f:x\in eJf\}.
$$
Require the class of $f a f$ in $B$ to belong to $B_0$.

Here $B_0$ is a $k$-subspace by additivity modulo $fA_1 f$ and surjectivity of squaring on $k$. It is stable under $a\mapsto z^*a z$ for $z\in fRf$, since $xz\in eJf$.

### 2.1. Reading the second test as ordinary form isometry

Put $S=fRf/fJf$ and write $\operatorname{Sym}(S)$ for its self-adjoint space. There is a surjective linear map
$$
  \operatorname{Sym}(S)/[S]\ \longrightarrow\ B/B_0,
  \qquad s\longmapsto[\tilde s]\pmod{fA_1 f,\ B_0}
  \tag{4}
$$
using any lift to $fRf$. A change of lift contributes only $fA_1f$, and a symmetrized element of $S$ can be lifted self-adjointly. Surjectivity follows since $fA_0 f=[fRf]$. The kernel is stable under every congruence $s\mapsto z^*s z$ over $S$, by lifting $z$ and using the stability of $B_0$.

Decompose the semisimple algebra into matrix algebras over finite extensions by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). The involution pairs some factors and fixes the others. On a paired orbit every symmetric element is a symmetrization, using its first component. On a fixed factor with nontrivial action on the center the same follows by multiplying a symmetric element by a central element of relative trace one. On a fixed factor $M_n(F)$ with trivial center action write $z^*=H^{-1}z^t H$ by aligning matrix units. The involution implies $H^t=cH$ with $c^2=1$, hence $H$ is symmetric. Also $H$ is alternating since the identity is a symmetrization by $f\in A_0$.

On such a factor $\operatorname{Sym}(S)/[S]$ is the space of diagonals of symmetric matrices $Hs$ over $F$. Indeed a symmetric matrix with zero diagonal is a sum of a matrix and its transpose. The congruence action on these diagonals is by $z^t$ with the entries squared. Every nonzero diagonal can be sent to every diagonal by some matrix $z$ because $F$ is perfect. By using the central factor idempotents, the kernel of (4) therefore consists of a direct sum of entire factors of this diagonal space. Compute it by linear algebra.

Choose $h_D,h\in fRf$ with $[h_D]=fDf$ and $[h]=f$, possible by (1). The class tested in the $f$ block is the image under (4) of
$$
              \bar y_f^* \bar h_D \bar y_f-\bar h.
$$
This element is symmetric by the residual isometry equation. Thus on each diagonal space surviving (4) one must impose exactly
$$
     Q_D(\bar y_f v)=Q_1(v),\qquad
     Q_D(v)=v^t H\bar h_D v,\qquad Q_1(v)=v^t H\bar h v .
$$
These quadratic forms are nonsingular because their polar matrices are $H\bar D$ and $H$ on the factor. Their comparison implies the requisite polar comparison. The diagonal test is valid also over the two-element field, as a diagonal coefficient can be read off at a basis vector.

On the other factors impose just the residual isometry. This gives an alternating-form comparison on each remaining factor of trivial center action, a Hermitian comparison in the nontrivial case, and one free invertible component with the other determined on an exchanged pair. For the Hermitian case use an adjoint matrix scaled to be Hermitian, as in [the finite-field calculation](Residue.md).

Consequently the first stage consists of the separate $e$ test and independent comparisons on these classical spaces. Reject on failure. Otherwise find one residue and lift it modulo $A_2$ by solving the equation for $\tau$. For $D=1$ use $h_D=h$. The residual group $L$ arising at this stage is the product of general linear, unitary, symplectic and nonsingular quadratic isometry groups just described. This group is only the image at the first stage. The next stage may impose a further restriction.

## 3. The second stage

Set
$$
 \Gamma=\{g\in R^\times:\epsilon(g)=1,\ \delta(g)\in A_2\},
 \qquad K=\Gamma\cap(1+J).
$$
This is a group and the solutions modulo $A_2$ form a right coset $y\Gamma$, using the identity
$$
          \delta_D(yg)=g^*\delta_D(y)g+\delta(g)
 \tag{5}
$$
and stability of $A_2$ under invertible congruences. Reduction maps $\Gamma$ onto $L$ with kernel $K$. One can lift any point of $L$ by the $\tau$ calculation. Also $K$ contains $1+J^2$, and its image under $1+x\mapsto x+J^2$ is exactly $\ker\tau$. For a generating set of $K$ lift any prime-field basis of this kernel and adjoin $1+x$ for lifts of prime-field bases of $J^i/J^{i+1}$ for all $i\ge2$. Successive removal of the first nonzero layers proves generation.

For $y$ a solution modulo $A_2$ put
$$
 \beta_D(y)=e\delta_D(y)e\pmod{eA_3e}\ \in E=eA_2e/eA_3e,\qquad
 \beta=\beta_1 .
$$
Then $\beta_D(yg)=\beta_D(y)+\beta(g)$ for $g\in\Gamma$. In fact $ge=e+r$ with $r\in J$ since the augmentation is one and $\bar e$ picks out just the augmentation factor. Compress (5) and note that for $a\in A_2$ the cross pair $[e a r]$ lies in $A_3$ and $r^*a r\in A_4$. In particular $\beta$ is an additive homomorphism on $\Gamma$.

The vanishing of $\beta_D(y)$ is exactly what is needed to correct $y$ by a factor $1+x$ with $x\in fJ^2$ to attain error in $A_3$. Indeed if $a=[v]\in A_2$ with $v\in J^2$, take $x=fvf+fve+fv^*e$. Then $[x]=a-eae$ and all higher terms in (3) lie in $A_4$ by (2). Conversely any such correction leaves $\beta_D$ unchanged. Once the error is in $A_3$, Section 1 gives an exact lift. Both corrections keep the residue modulo $J^2$.

Compute the image $C=\beta(K)$ on the generators above. It is a prime-field space. Lifting a residue and evaluating $\beta$ modulo $C$ now gives a computable homomorphism
$$
          \phi:L\longrightarrow E/C .
$$
It follows that the **exact** residual image of the unitary group of augmentation one is $L_0=\ker\phi$. To lift a point of $L_0$, lift it first to $\Gamma$, use the generators of $K$ to cancel $\beta$, and then perform the corrections just proved.

For a pair $D$ take the first-stage solution $y$. There is a true solution exactly when $-\beta_D(y)$ belongs to $\beta(\Gamma)$. To compute this image, use the generators of $K$ and lifts of a list in $L$ detecting all homomorphisms to elementary abelian two-groups, supplied by [Orthogonal](Orthogonal.md) with zero constraint. These values span $\beta(\Gamma)$ since they already span $C$ and project onto $\phi(L)$. Solve a prime-field system, multiply $y$ on the right by the corresponding product, and apply the exact corrections. Necessity follows from (5) since any true solution belongs to $y\Gamma$.

**Simplification when $q>2$.** In fact $\phi$ vanishes in that case. For a single residual factor other than a symplectic group, take its map and the identity elsewhere. In the self case one can lift this map to the first stage while fixing $e$ on both sides. Indeed the factor imposes a quadratic comparison, or has zero symmetric quotient in (4). In either case the tested symmetric class is zero already in $\operatorname{Sym}(S)/[S]$ before (4). Thus the lift error in the $f$ block is in $fA_1f$ and a correction using $fJf$ alone suffices. This gives $\beta=0$. On a symplectic factor all nonidentity transvections are conjugate and their parameter is additive. If the field has more than two elements, adding distinct nonzero parameters shows their common additive image is zero. They generate the factor. The general procedure above includes the two-element field.

## 4. Counting and generating the radical kernel

Let $\mathcal U$ be the exact unitary group of augmentation one and let $K_i=\mathcal U\cap(1+J^i)$ for $i\ge1$. The layer $K_i/K_{i+1}$ embeds into $J^i/J^{i+1}$ by subtracting one, since products reduce to addition. Here are its exact images $P_i$ and lifts of bases over $\mathbb F_2$.

* For $i=1$ calculate the simultaneous additive image on $K$ of
$$
            g\longmapsto(g-1+J^2,\ \beta(g)).
$$
Use the generating set in Section 3. Intersect this image with the subspace having zero second component and project to the first component. The result is $P_1$. Indeed every true unitary in $1+J$ belongs to $K$ with $\beta=0$. Conversely products realizing the intersection admit the exact corrections of Section 3 with no change modulo $J^2$.
* For $i\ge2$ take
$$
 P_i=\{x+J^{i+1}:x\in J^i,\ [x]+x^*x\in A_{i+1}\}.
$$
This is the kernel of a well-defined prime-field linear map to $A_i/A_{i+1}$. Indeed (2) gives $x^*x\in A_i$, cross pairs lie in $A_{2i}$, and the square norm of an element of $J^{i+1}$ lies in $A_{2i}$. Necessity follows by reducing a true unitary. Every such $1+x$ lifts by Section 1 since $i+1\ge3$, retaining the same layer.

Taking these lifts of bases for all layers gives generators of $K_1$ by successive elimination, and its order is $\prod_{i\ge1}|P_i|$. This argument uses no enumeration of a radical layer or of the image of an additive map.

## 5. Returning to the tensors

The [finite group calculation](Orthogonal.md) gives $|L_0|$ and a list in $L_0$ sufficient for all elementary abelian two-group images and joint determinant norm monomials. Evaluate $\phi$ as in Section 3 whenever needed. Take exact unitary lifts of this list and the generators of $K_1$. Solve for shears for all these elements and for the cross comparison found above. Include a prime-field basis of the shear kernel $\ker\Phi_T$ in the source self case, using [Pinned, Section 2](Pinned.md).

The group $G$ of comparisons of the source to itself modulo pure top terms has order
$$
            |G|=q^{\dim_k\ker\Phi_T}\, |L_0|\,\prod_{i\ge1}|P_i|.
$$
The entries projecting to the identity contain generators of the kernel of $G\to L_0$ by the radical and shear calculations. The other entries need only the image guarantees on $L_0$.

For completeness, the pure top displacement $\Delta(g)=T\circ g-T$ is additive on $G$ because every such top form is fixed under $G$. Its image modulo the image of the kernel is an elementary abelian two-group image of $L_0$. The determinant triple $\eta(g)$ is trivial on that kernel and is given by products of norms of residual determinants by [Pinned, Section 4](Pinned.md). Thus evaluation on our list spans the first image over $\mathbb F_2$ and generates the second as a group. These images are independent. The powers $g^{1-q}$ and $g^q$ separate them.

For a comparison $F$ modulo top terms, $T'\circ F-T$ is a pure top form. Cancel it by the computed additive image, rejecting if impossible. Products of powers preserving just the determinant then realize all tuples in $\eta(F)\eta(G)$, with determinants restored to the original bases. Each tuple occurs
$$
                 |G|/(|\Delta(G)|\,|\eta(G)|)
$$
times by the homomorphism formula. This proves the theorem, including the case of zero-dimensional spaces. When $q=2$, $\eta(G)$ is trivial and the additive step still applies without change.

The number of radical layers and all linear-system dimensions are polynomial in the input size. All residue computations use the fixed-characteristic algorithms cited above. No oracle has been used. The arguments of [Constructive, Section 5](Constructive.md) now give the same search and counting consequences in both characteristics.
