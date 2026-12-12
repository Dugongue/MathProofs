# Lifting pinned comparisons in characteristic two by successive defect maps

This proof addresses the radical step in [Constructive](Constructive.md) over each fixed finite field $k$ of characteristic two. It uses the simultaneous linear refinement of [Pinned, Section 3](Pinned.md). All algorithms below are deterministic and polynomial in explicit size.

## 1. Statement

Let $R$ be a finite-dimensional unital $k$-algebra with $k$-linear involution $*$ and involution-preserving augmentation $\epsilon:R\to k$. Write $J$ for its Jacobson radical and
$$
 \operatorname{Alt}(R)=\{a+a^*:a\in R\},\qquad
 \operatorname{Sym}(R)=\{a:a=a^*\}.
$$
Assume
$$
 x^*x-\epsilon(x)^2 1\in\operatorname{Alt}(R)\quad(x\in R). \tag{1}
$$
Given a self-adjoint unit $D$ of augmentation one, we solve
$$
 b^*Db=1,\qquad \epsilon(b)=1. \tag{2}
$$
For the self equation $D=1$ we compute the order of the unitary group $G$ of augmentation one, an adapted generating list for its kernel on $R/J$, its exact image there, and a lift of any element of that image. Thus [Residue](Residue.md) and [Orthogonal](Orthogonal.md) supply the lists for all elementary abelian two-group images and norm determinants needed by Constructive. The top-term correction and counting argument then applies unchanged.

The residual groups need not all lift in their entirety. On a fixed symplectic factor there is a single quadratic refinement $Q$ computed at the outset. The image at each radical level is either the entire symplectic group or the entire orthogonal group of $Q$. Different factors act independently.

To apply the result, first perform [Pinned, Sections 2 and 3](Pinned.md). Then try the regular-module construction of [Constructive, Section 2](Constructive.md), requiring an invertible morphism of augmentation one with its inverse in the reverse space. This test is necessary even after refinement because actual unitary morphisms and their inverses survive. It identifies the comparison equation with (2) for $D$ the adjoint times that morphism. The argument below does not assume feasibility.

**Connection to the shorter proof.** The additive homomorphism $\phi$ of [Even, Section 3](Even.md) actually vanishes also for $q=2$. In the notation there, on a symplectic factor without an imposed quadratic condition take the subgroup preserving the particular quadratic refinement defined by $\bar h$. As in the other orthogonal factors the obstruction then vanishes in the symmetric quotient before (4), so a first-stage lift fixing $e$ on both sides is possible and gives zero $\beta$. This subgroup contains a symmetry along a vector of length one. Such a vector exists by nondegeneracy of the polar form and rescaling. All nonidentity symplectic transvections are conjugate, and they generate the symplectic group. Hence $\phi$ vanishes on this factor too. Thus $L_0=L$ in that proof. The additive test on the cross comparison is still needed.

## 2. Unconditionally liftable subgroups

Use the explicit semisimple quotient $\bar R=R/J$ and its involution as in Residue. The augmentation selects a fixed $k$ factor. Every other fixed factor with trivial field involution is symplectic. Indeed lift the identity of that factor supported there alone and apply (1). In the factor this gives $I=x+x^*$, so its symmetric Gram matrix $H=Hx+x^tH$ has zero diagonal. The other possibilities are exchanged pairs and factors with nontrivial field involution, called Hermitian factors.

Consider one orbit of factors other than the augmentation. Lift its residual identity to a self-adjoint idempotent $e$. Start with an arbitrary lift $b$ and raise $b^*b$ to a sufficiently large power of two. The initial idempotency error is in $J$, and each squaring squares the error. In $S=eRe$ we can solve
$$
 w+w^*=e.
$$
Indeed $\epsilon(e)=0$ and (1) for $x=e$ gives a solution after multiplying on both sides by $e$. Write bars for residues in $S/eJe$.

* For an exchanged pair choose $\bar w=(I,0)$. On a Hermitian factor take a central scalar with relative trace one. These choices are possible since the difference from any first choice of $\bar w$ is self-adjoint and every self-adjoint residue on such an orbit is alternating. In the Hermitian case multiply by a central scalar of trace one to see this. Adjust $w$ by a lifted alternating element. Every residual isometry then preserves $\bar w$ by congruence.
* On a symplectic factor $M_n(E)$ take any such $w$. For the residual alternating form $B$ put
$$
 Q(v)=B(v,\bar w v).
$$
Its polar form is $B$. In this factor a matrix $a$ is alternating in the algebra sense exactly when $B(v,av)=0$ for all $v$. Indeed multiplying by the Gram matrix identifies $a=x+x^*$ with a symmetric matrix with zero diagonal, and these are exactly sums of a matrix and its transpose. Thus the residual isometries preserving $\bar w$ modulo alternating elements are exactly $\mathrm O(Q)$.

Every indicated residual element lifts to a full isometry, supported on this orbit modulo $J$. In the corner lift it to an arbitrary unit $y$ and seek $y^*wy-w\in\operatorname{Alt}(S)$. Initially write $y^*wy=w+c+a$ with $c$ alternating and $a\in eJe$ by lifting an alternating witness. If $a\in eJ^t e$, replace $y$ by $y(e+a)$. The contribution of $c$ remains alternating under congruence. Modulo $eJ^{2t}e$ the new discrepancy apart from that term is
$$
 a+a^* w+w a=a^* w+w^* a,
$$
which is alternating. Repetition gives an exact solution. Adding its adjoint equation yields $y^*y=e$. Extend by $1-e$ outside the corner. This proof needs no simultaneous choice of the different idempotents.

## 3. One extension and its kernel

Let $R_t=R/J^t$ for $t\ge1$, and let $G_t$ be its unitary group of augmentation one. Write $K_t$ for the kernel on $\bar R$ and $H_t$ for the image there. At $t=1$, $K_1$ is trivial and $H_1$ is the product in Residue. Solve (2) first in $\bar R$ by that same calculation. Reject on failure.

At one step put $I=J^t/J^{t+1}$ inside $R_{t+1}$. It has square zero and is annihilated by $J$ on either side. Put
$$
 C=\operatorname{Sym}(I)/\operatorname{Alt}(I)
$$
with the same formulas for the two spaces as for $R$. For $g\in G_t$ choose a lift $y$ and define
$$
 e(g)=[y^*y-1]\in C .
$$
This use of $e(g)$ is independent of the corner idempotents of Section 2. Replacing $y$ by $y(1+a)$ with $a\in I$ adds $a+a^*$ to its raw error. Hence $e(g)$ is well-defined and vanishes exactly for liftable elements. Every lift on success is found by a linear correction, with kernel $1+\operatorname{Sym}(I)$. Use the left action
$$
 g\cdot c=(\bar g^{-1})^* c\,\bar g^{-1}.
$$
Then
$$
 e(gh)=e(h)+h^{-1}\cdot e(g).
$$
In particular $e$ is additive on $K_t$. Its image $L=e(K_t)$ is an $\mathbb F_2$-space stable under $H_t$, by conjugation. In $C/L$ there is a left crossed homomorphism
$$
 d:H_t\longrightarrow C/L,\qquad
 d(\bar g)=e(g^{-1})\bmod L,\qquad
 d(ab)=d(a)+a\cdot d(b). \tag{3}
$$
This follows from the displayed rule and the trivial action of $K_t$. Its zero set is precisely $H_{t+1}$, since multiplying a trial lift by an element of $K_t$ can cancel any error class in $L$.

Maintain generators $s_1,\ldots,s_h$ of $K_t$ in a chain whose successive suffix subgroups have index two. Every element has a unique expression $s_1^{a_1}\cdots s_h^{a_h}$ with binary exponents. Compute $L$ by the images of this list. To obtain generators of the next kernel, take a row echelon basis of relations among these images, pivoting at the **earliest** nonzero index of each row. For each row lift its ordered word by a linear correction. Append lifts $1+a$ for a prime-field basis of $\operatorname{Sym}(I)$. The resulting list has the same suffix property. Indeed in the old kernel of $e$ the first nonzero exponent of any word is a pivot by echelon form. Multiplying by the inverse pivot word removes that exponent and preserves all earlier zeros in the index-two chain. Thus these words give one generator per nontrivial successive quotient of the induced chain. Appending the new kernel supplies the remaining quotients. In particular
$$
 |K_{t+1}|=|K_t|\; 2^{\dim_{\mathbb F_2}\operatorname{Sym}(I)-\dim_{\mathbb F_2}L}.
$$

We can evaluate (3) on any supplied element of $H_t$. Lift from the first level in succession using the stored kernel lists and images at earlier levels. At each step cancel the current error class using a binary linear combination of the known images and then correct the raw error linearly. This requires no search in the residual group.

## 4. The possible obstruction modules

Inductively suppose $H_t$ is a product of the full exchanged and Hermitian groups, and for each symplectic factor either $\mathrm{Sp}(B)$ or $\mathrm O(Q)$ as in Section 2. Call the factors still listed as full symplectic groups active. On the product of all other factors and all the indicated $\mathrm O(Q)$ groups, $d$ vanishes by the actual lifts of Section 2.

As an $\mathbb F_2$-module for the product of the active factors, $C/L$ is a direct sum of trivial modules and copies of the natural additive modules of individual active symplectic groups. We prove this first for $C$ using the $\bar R$-bimodule $I$. No effective construction of the decomposition will be necessary.

Use the central factor idempotents to write $I=\bigoplus_{i,j} e_i I e_j$, where the $e_i$ are now in $\bar R$. The involution takes the $ij$ component to the $j^*i^*$ component. A pair of distinct exchanged components contributes zero to $C$, since every self-adjoint element there is a sum with its adjoint. Thus a contribution involving an active factor can come only from its own diagonal component $M$.

Write $A=M_n(E)$ for that factor. Decompose $M$ into pieces on which right multiplication by $a\in E$ is left multiplication by $\alpha(a)$ for a field automorphism $\alpha$ of $E/k$. This is the decomposition for $E\otimes_k E$, obtained by factoring the separable minimal polynomial of a field generator over $E$. The adjoint exchanges $\alpha$ with $\alpha^{-1}$. Distinct exchanged pieces again contribute zero. On a piece with $\alpha$ of order two every self-adjoint $x$ is $(b x)+(b x)^*$ with $b+\alpha(b)=1$. Thus only the central piece remains.

As an $A$-bimodule this central piece is $A\otimes_E P$, where $P$ is the space commuting with all matrix units. Multiplication realizes this isomorphism. Indeed the $11$ corner identifies with $P$ by $z\mapsto\sum_i E_{i1} z E_{1i}$, and the matrix units identify all other corners with the $11$ corner. The adjoint on the tensor product acts as the two adjoints, the one on $P$ being an $E$-linear involution. A basis of $P$ splits into fixed vectors and exchanged pairs by the Jordan form of an involution in characteristic two. Only fixed singletons contribute. They give copies of
$$
 \operatorname{Sym}(A)/\operatorname{Alt}(A).
$$
Map the class of $a$ to the vector $v_a$ with
$$
 B(v_a,x)^2=B(x,a x).
$$
The right side is the square of a linear functional since the associated matrix is symmetric and the field is perfect. Its kernel as a function of $a$ is precisely $\operatorname{Alt}(A)$ and arbitrary functionals occur by specifying diagonal entries. This is an additive isomorphism to the natural module, equivariant for the action in Section 3 by direct substitution.

Each such natural module is simple over $\mathbb F_2$ since its group is transitive on nonzero vectors. A quotient of a direct sum of simple modules is a direct sum of copies of the same simple types. This proves the assertion for $C/L$, even though $L$ may be only prime-field linear.

## 5. A crossed homomorphism calculation

Let $V$ be a nonzero symplectic space over a finite field $E$ of characteristic two, with polar form $B$ and chosen quadratic refinement $Q$. Write $S=\mathrm{Sp}(B)$. Define $d_Q:S\to V$ by
$$
 B(d_Q(g),x)^2=Q(g^{-1}x)+Q(x).
$$
It is a left crossed homomorphism, vanishing exactly on $\mathrm O(Q)$. For $v\ne0$ write $\tau_v(x)=x+B(x,v)v$. These elements generate $S$ by [Residue, Section 4](Residue.md) since parameters can be absorbed by square roots. They form one conjugacy class, and
$$
 d_Q(\tau_v)=\sqrt{1+Q(v)}\,v.
$$

**Claim.** Any left crossed homomorphism $f:S\to V$ vanishing on $\mathrm O(Q)$ is $\lambda d_Q$ for some $\lambda\in E$. Any homomorphism into a trivial additive module vanishing on $\mathrm O(Q)$ is zero.

For the trivial case, all $\tau_v$ are conjugate and one lies in $\mathrm O(Q)$ by choosing a vector of length one. Such a vector exists by nonzero polarization and scaling. For the natural case, the involution identity for $\tau_v$ gives $B(f(\tau_v),v)=0$. For $w$ perpendicular to and independent of $v$, commutation of the two transvections gives
$$
 B(f(\tau_v),w)w=B(f(\tau_w),v)v .
$$
Both sides vanish. Thus $f(\tau_v)=c_v v$ for a scalar $c_v$, also in dimension two. It is zero on unit vectors and $c_v$ is constant on each $\mathrm O(Q)$ orbit by conjugation. Applying the crossed rule to $\tau_w\tau_v\tau_w$ gives
$$
 c_{v+B(v,w)w}=c_v+B(v,w)c_w. \tag{4}
$$

Suppose a nonzero singular vector $w$ exists. Such vectors are conjugate by extending to hyperbolic pairs and matching their complements. Nonzero vectors of each fixed nonzero length are conjugate as well. Here are elementary details for the latter assertion. Equal-length vectors with nonzero pairing are interchanged by the symmetry in their difference, meaning the transvection in that difference scaled to length one. For independent orthogonal vectors of this length over $|E|>2$, choose a trial intermediate vector pairing nontrivially and differently with the two. Adding a multiple of their singular sum adjusts its length arbitrarily and keeps both pairings. For $|E|=2$ the only nonzero length is one, where $c_v=0$ already, so no transitivity at that length is needed. The hyperbolic cancellation used for singular vectors follows also from the elementary form reduction below.

For any $t\ne0$ choose $v$ with $B(v,w)=t$ and $Q(v)=1$, adjusting a vector of that pairing by a multiple of $w$. The vector $v+tw$ has length $1+t^2$ and coefficient $t c_w$ by (4). As $t$ varies these lengths cover all values except one. Together with the unit-vector case this gives exactly $f=c_w d_Q$ on the generators.

For completeness, every nonsingular quadratic form in this characteristic is an orthogonal sum of hyperbolic planes with at most one anisotropic plane. Split into symplectic pairs. A plane containing a nonzero singular vector is hyperbolic by adjusting a partner. Otherwise normalize a first length to one. Changing the partner by a multiple of the first changes its length by $a^2+a$, whose image is the absolute-trace-zero space. An anisotropic plane therefore has standard polynomial $x^2+xy+\nu y^2$ with $\nu$ of absolute trace one. The sum of $(-1)^{\operatorname{Tr}Q}$ over a hyperbolic plane is $|E|$ and over this anisotropic plane is $-|E|$, by summing first over $x$ and using $\operatorname{Tr}(x^2)=\operatorname{Tr}(x)$. Two anisotropic planes contain a singular vector by adding their first basis elements. Splitting off the resulting hyperbolic pair leaves a hyperbolic complement by the product of these sums. This proves the classification and cancellation. All steps are constructive by linear equations over the prime field and finite-field square roots, including testing a plane for a singular vector by $a^2+a$.

It remains to prove the claim when $Q$ is an anisotropic plane. For $|E|=2$ every nonzero vector is a unit and $f=0$. Otherwise take a symplectic basis $e_1,e_2$ and diagonal torus $T$ of matrices $\operatorname{diag}(a,a^{-1})$. Subtract a crossed homomorphism $g\mapsto z+g z$ to make the result zero on $T$, using $z=\sum_{h\in T} f(h)$ and the odd order of $T$. Call the result $f_0$. It vanishes on the basis swap because the swap normalizes $T$ and $T$ has no nonzero fixed vector. Conjugation shows that the coefficients of $f_0$ on $\tau_{a e_i}$ for $a\ne0$ are all one common scalar $\lambda$. These elementary matrices generate the symplectic group in dimension two by row reduction. Thus $f_0=\lambda d_{Q_0}$ for $Q_0(x,y)=xy$. The difference $Q+Q_0$ is the square of a linear functional, so $d_Q+d_{Q_0}$ has form $g\mapsto u+gu$. Consequently $f+\lambda d_Q$ has that form and vanishes on $\mathrm O(Q)$. The latter group has no nonzero fixed vector since its unit transvections include the directions of every nonzero vector by anisotropy. Hence this last crossed homomorphism vanishes, proving the claim.

## 6. Recognition and solution of the obstruction equation

Apply the claim of Section 5 to the restriction of (3) to each active factor. In every simple component of Section 4 on which this factor acts trivially the restriction vanishes. In a natural component for this factor the restriction is a scalar multiple of $d_{Q_i}$. The other factors are generated separately, and each active factor acts trivially on the natural components of every different active factor. Since the inactive factors have zero defect, in the original coordinates we have
$$
 d(g)=\sum_{i\text{ active}} F_i\, d_{Q_i}(g_i), \tag{5}
$$
where $F_i:V_i\to C/L$ is prime-field linear and either zero or injective. The nonzero images are in direct sum because they occupy disjoint families of simple components. Thus $H_{t+1}$ is obtained from $H_t$ by changing exactly the active factors with nonzero $F_i$ to $\mathrm O(Q_i)$. This proves the induction assertion without assuming a priori that liftability is independent across factors.

Here is a way to compute (5) using only evaluations of (3). If $d_{Q_i}$ vanishes identically, take $F_i=0$. This case occurs only for the anisotropic plane over two elements. Otherwise find a transvection $h$ in this factor with $w=d_{Q_i}(h)\ne0$ by using a nonzero singular vector or scaling in the anisotropic plane. For every member $v$ of a prime-field basis choose $a$ in the factor sending $w$ to $v$. One or two transvections suffice as in Residue. The crossed identity gives
$$
 d_{Q_i}(ah)+d_{Q_i}(a)=v.
$$
Therefore $F_i(v)=d(ah)+d(a)$, with the arguments supported on this factor. This reconstructs all required linear maps in polynomial time, independently of the decomposition in Section 4.

Given a target $c\in C/L$, solve $d(g)=c$. By linear equations first test that $c$ is in the sum of the nonzero images in (5) and read the unique required $v_i=d_{Q_i}(g_i)$ there. Take identity in the other factors. The remaining task at each such $i$ is
$$
 Q_i(g_i^{-1}x)=Q_i(x)+B_i(v_i,x)^2 .
$$
These are two nonsingular quadratic forms with identical polar form. The plane reduction in Section 5 decides equivalence and constructs an isometry, necessarily symplectic. Failure in any of these tests is equivalent to failure of the obstruction equation.

## 7. Transport and counting

Suppose $x$ is a solution of (2) at level $t$, lifted arbitrarily to $R_{t+1}$. Put
$$
 c=[x^*D x-1]\bmod L\in C/L .
$$
A solution at the next level exists exactly when $d(g)=c$ is solvable in $H_t$. Indeed a new solution must equal $x y^{-1}$ with $y$ a lift of some member of $G_t$, because $x$ and the new solution both solve (2) modulo $J^t$. This requires $y^*y=x^*D x$. The residual element used in (3) is $\bar y^{-1}$, proving necessity. Conversely solve for $g$ by Section 6 and lift $g^{-1}$ to $G_t$ by the stored kernel procedure. Its error class matches that of $x$ modulo $L$. Multiply on the right by a suitable element of $K_t$ so the two error classes in $C$ coincide. Correct the remaining alternating difference by a factor $1+a$ for $a\in I$ using linear equations. Then $x y^{-1}$ solves (2) at level $t+1$. Thus no choice of an earlier comparison can block the lifting of a feasible pair.

The number of levels is at most $1+\dim_k R$ by nilpotence. The kernel lists have length at most $\dim_{\mathbb F_2}J$. At each level the evaluation algorithm of Section 3 passes once through stored data at earlier levels, with linear operations and polynomially many matrix products. It never recomputes the earlier obstruction maps recursively. At the last level multiply the order from Section 3 by the orders of the residual factors. For the orthogonal factors in dimension $2n$ over $E$ the order is the symplectic order divided by
$$
 \big(|E|^{2n}\pm |E|^n\big)/2
$$
with plus for the split type and minus otherwise. Indeed relative to the split form $Q_0$, all refinements are $Q_0+B(v,-)^2$, and by the character sum in Section 5 the type changes exactly when $\operatorname{Tr}Q_0(v)=1$. Translation by $v$ proves the character sum assertion for each refinement. Counting the two kinds of vectors gives these orbit sizes by the classification.

This gives the order and lift algorithms of Section 1. In particular the determinant norms on all orthogonal factors are trivial because their symplectic groups are generated by transvections. Any homomorphism into an elementary abelian two-group, after quotienting by the image of the kernel, factors through the computed residual product. This is the precise input needed for the top-term correction in Constructive.
