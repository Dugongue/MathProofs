# Algebraic points and local multiplicities of logarithmic Chabauty conditions

**Conditional research proof.** The arithmetic input is the assertion of Kun He and Wenjie Jian, [Waldschmidt's Rank Conjecture and Algebraic Independence of p-adic Abelian Logarithms, Theorem 1.2](https://hexagonmath.org/pdf/2612.08419v1). We use the assertion over the algebraic numbers as stated in Section 1.1. This manuscript depends on further recent results. We do not independently establish those inputs. The last extension uses their stronger Theorem 1.3.

The starting point is the generic matrix rank bound in [D. Ganz, Computing bounds for p-adic closures of rational points, Theorem 1.1](https://hexagonmath.org/abs/2612.01545v1). We retain the generic column space, its variation with additional points and its intersections with formal germs of algebraic subvarieties.

## Incidence theorem

Let $k=\overline{\mathbb Q}$, let $A/k$ be an abelian variety and let $\Gamma\subset A(k)$ be finitely generated. For each embedding $\iota:k\to\mathbb C_p$ put
$$
U_\iota=\operatorname{span}_{\mathbb C_p}\log_\iota\Gamma,\qquad
S_\iota=\{P\in A(k):\log_\iota P\in U_\iota\}.
$$
Write $A(k)_{\mathbb Q}$ for the quotient by torsion, a rational vector space by divisibility. Under the independence assertion the following hold simultaneously at every prime and embedding.

1. The groups $S_\iota$ coincide. Modulo torsion their common value is
$$
H(k)_{\mathbb Q}+W,
$$
where $H$ is the largest abelian subvariety whose tangent space lies in $U_\iota$, and $W$ is a finite-dimensional rational subspace of $\operatorname{End}^0(A)\Gamma$. Both come from finite linear identities after choosing a simple decomposition and the point relations. The sum need not be direct.
2. For any closed $X\subset A$ over $k$ and any algebraic point of $X$ in this locus, the entire Hilbert–Samuel function of the formal intersection with $\log_\iota^{-1}U_\iota$ is independent of the prime and embedding. This includes dimension, multiplicity and length at isolated intersections.
3. If the image of $X$ in $A/H$ contains no translate of a positive-dimensional abelian subvariety, all its algebraic solutions lie in finitely many fixed fibres of $A\to A/H$. In particular there are only finitely many if the restriction to $X$ has finite fibres.

The conclusions concern algebraic points and completed local rings there. They do not assert equality of all local analytic solution sets.

### Proof

Work up to isogeny. Write $A=\prod_i B_i^{m_i}$ with pairwise nonisogenous simple factors and division algebras $D_i=\operatorname{End}^0 B_i$. This preserves rationalized points and Lie spaces, and the resulting subvarieties can be transported by isogeny. Choose a left $D_i$-basis $Q_{i1},\ldots,Q_{in_i}$ of the span of the $B_i$-coordinates of the generators $\gamma_j$, taking representatives modulo torsion. Write $c_{ijh}\in D_i^{m_i}$ for the column of coefficients of $Q_{ih}$ in $\gamma_j$.

The tuple of all $Q_{ih}$ generates a Zariski-dense cyclic group in $\prod_i B_i^{n_i}$. Otherwise quotient by the identity component of its closure and project up to isogeny to a simple factor. The resulting nonzero homomorphism kills a multiple of the tuple and contradicts independence. This also works after any finite basis enlargement.

In algebraic tangent bases introduce independent vector variables $x_{ih}\in\operatorname{Lie}B_i$ and let $M(x)$ have columns
$$
\left(\sum_h dc_{ijh}\,x_{ih}\right)_i.
$$
Let $F=k(x)$ and $U=\operatorname{im}_F M$. He–Jian's assertion makes substitution $x_{ih}=\log_\iota Q_{ih}$ an embedding of $F$ into $\mathbb C_p$. All linear identities, nonzero minors and augmented ranks therefore specialize exactly. The empty tuple requires no independence input.

Take $H$ to be the sum of the images of all homomorphisms $v:B_i\to A$ such that $dv(\operatorname{Lie}B_i)_F\subset U$. The sum is a finite sum by dimension. Testing this condition on rational homomorphisms amounts to projecting to the cokernel, clearing denominators and comparing polynomial coefficients. In rational coordinates on the homomorphism space these are finitely many rational linear conditions after expanding algebraic constants in a number field basis. Every abelian subvariety is generated up to isogeny by such simple images if its tangent space is contained in the specialized span, proving maximality. Let $W$ consist of points modulo torsion in the original coordinate spans with symbolic logarithm in $U$. This is another finite linear test. The product of these coordinate spans is exactly the endomorphism span of $\Gamma$, by the matrix units in the simple blocks.

For an arbitrary $P$, extend the bases by independent points to accommodate its coordinates. Its symbolic logarithm has the form
$$
w(x)+\sum_{i,l}dv_{il}\,y_{il},
$$
where $v_{il}$ are rational homomorphisms and $y_{il}$ fresh vector variables. In the cokernel of $M$ the constant and linear terms in the new variables vanish separately. The constant condition gives a point of $W$. The linear ones force all new images into $H$ after clearing denominators. Conversely both summands satisfy the required incidence by construction and functoriality. This proves (1). The finite-rank Mordell–Lang theorem applied to the quotient proves (3), since the image of $X$ is closed by properness.


For (2), return to the original $A$. Translate the point to zero and take algebraic local coordinates $z$. The formal logarithm $\lambda(z)$ has coefficients in $k$ and linear term the identity, by formal integration of invariant differentials in characteristic zero. It gives the Taylor expansion of the analytic logarithm after subtraction of the value at the point. That value disappears under every annihilator by (1). Choose a matrix $R(x)$ over $F$ with kernel $U$, transported to the original Lie space. If $I$ is the translated formal ideal of $X$, define
$$
\mathcal R=F[[z]]/(I,R(x)\lambda(z)).
$$
Modulo every power of the maximal ideal this is a finite presentation by coefficient matrices over $F$. At each embedding the actual truncated local ring is obtained by scalar extension, since the analytic logarithm is additive under translation and the specialized rows span the entire annihilator. Thus every truncated dimension is unchanged. This proves (2) without comparing analytic convergence radii.

### A simple-factor consequence

Suppose $A$ is simple over $k$ with $\operatorname{End}^0 A=\mathbb Q$, dimension $g$, and $\Gamma$ has rank $r<g$. A basis of $\Gamma$ modulo torsion gives a generic $g$ by $r$ matrix. Thus
$$
S_\iota=\Gamma^{\mathrm{div}}=\{P\mid \exists n>0,\ nP\in\Gamma\}.
$$
Indeed $H=0$ by simplicity and $W$ equals the rational span of the generators. For every proper closed $X\subset A$ the algebraic points in the logarithmic locus are therefore a single finite set across all primes. This includes every embedded curve in dimension at least two. Finiteness uses finite-rank Mordell–Lang, with no effectivity assertion about listing that set.

More locally, at a smooth algebraic solution on a $d$-dimensional $X$ the tangent intersection has dimension $\max(0,r+d-g)$. This holds simultaneously for all algebraic tangent spaces, since the matrix has independent entries over $k$. When $r+d\le g$ the local intersection is a reduced point by Nakayama's lemma. When $r+d>g$ the annihilating equations have independent differentials on $X$, so the germ is smooth of dimension $r+d-g$.

Even at a singular solution of local dimension $d$ with $r+d\le g$, the local length is at most the Hilbert–Samuel multiplicity of $X$ **if the local ring is Cohen–Macaulay**, with equality when $r+d=g$. In fact the generic $r$-plane misses the projectivized tangent cone, of dimension $d-1$. Choose $d$ linear combinations of the annihilating equations whose initial linear forms still avoid that cone jointly, by successive general hyperplane sections. Their ideal $J$ in the completed local ring is a reduction of the maximal ideal $\mathfrak m$: in the associated graded ring the quotient by those forms vanishes in large degrees, giving $\mathfrak m^{n+1}=J\mathfrak m^n$ by Nakayama for large $n$. Thus the parameter ideal has the same multiplicity as $\mathfrak m$ by the inclusions $\mathfrak m^{n+c}\subset J^n\subset\mathfrak m^n$ for fixed sufficiently large $c$. Its colength equals that multiplicity by Cohen–Macaulayness. Adding the remaining equations only decreases length. In the equality case choose a basis of the annihilator so there are no further equations. Dimension zero follows directly from finite length.

## A maximal-rank argument beyond trivial endomorphisms

Suppose $A$ is geometrically simple and has a tangent basis in which every element of $\operatorname{End}^0 A$ acts by a matrix over $\mathbb Q$. This holds, for example, when $A$ and all its geometric endomorphisms are defined over $\mathbb Q$. The points themselves can be arbitrary algebraic points. Under the same independence assertion, for every $\Gamma$ of rank $r<g$ we still have $S_\iota=\Gamma^{\mathrm{div}}$. Also the preceding smooth tangent formula holds for tangent spaces rational in that basis.

Indeed take any $s$ rationally independent points modulo torsion and the resulting linear matrix space of symbolic columns. For any nonzero rational vector $u$ of length $s$, evaluation $T\mapsto Tu$ from that rational matrix space surjects onto $\mathbb Q^g$. Some coefficient of the combined point is a nonzero endomorphism up to isogeny and therefore acts invertibly. This persists after any rational surjection to $\mathbb Q^b$. A maximal-rank rational matrix in the projected space must have rank $\min(b,s)$. Otherwise choose a nonzero rational kernel vector and a second matrix sending it outside the first image. Perturbing by a rational multiple of the second matrix increases rank, as the exterior product on the kernel vector and a set mapping to an image basis has nonzero first derivative. This is the determinant argument of He–Jian Section 2. Specialize at the independent logarithms. Apply the result first to generators and an extra independent point, then to projection modulo the tangent space.


## Extension to vector extensions

Assume now [He–Jian, Theorem 1.3](https://hexagonmath.org/pdf/2612.08419v1) on universal vector extensions. Let $G$ over $k$ be an extension of an abelian variety by a vector group. For any tuple $P=(P_1,\ldots,P_m)$ in $G(k)$ let $J$ be the identity component of the closure in the Zariski topology of $\mathbb ZP$ in $G^m$.

**Projective genericity.** Every homogeneous polynomial with algebraic coefficients in the joint logarithm coordinates vanishes at the tuple if and only if it vanishes identically on $\operatorname{Lie}J$. In particular:
 
* The logarithm matrix has exactly the generic rank on $\operatorname{Lie}J$ at every prime. For $G/\mathbb Q$ and rational generators, the analytic dimension of the closure therefore attains the generic bound of Ganz.
* Membership of an algebraic point in the logarithmic span is prime-independent, by applying the assertion to the enlarged tuple. The Hilbert–Samuel conclusion (2) also persists. The decomposition in (1) was asserted only for abelian varieties.

To prove this multiply the tuple by a positive integer killing the component group. Its cyclic group is then dense in $J$, and homogeneous vanishing is unchanged. The projection of $J$ to the abelian quotient is an abelian subvariety $B$ with vector kernel $V$, since algebraic subgroups of a vector group in characteristic zero are vector subspaces. The universal vector extension $B^\natural$ has a map $\phi$ to $J$ over $B$ by the universal pushout property. Choose an algebraic lift $Q$ to $B^\natural$ of the projected tuple. The multiplied tuple is $\phi(Q)+v$ with $v\in V(k)$. Its logarithm is generic on
$$
v+d\phi(\operatorname{Lie} B^\natural)
$$
by Theorem 1.3, or is simply $v$ for $B=0$. The quotient of $J$ by $\phi(B^\natural)$ is vectorial and the image of $v$ generates it densely, so it has dimension at most one. The affine space displayed thus spans $\operatorname{Lie}J$, and its scalar multiples are Zariski dense there. This proves the homogeneous assertion. The analytic dimension statement follows by taking a sufficiently small logarithm lattice neighborhood. More explicitly, the logarithm is locally an isomorphism and the global logarithm on the group of rational local points is obtained by multiplying into that neighborhood. Such a multiple exists for each point by compactness of the abelian quotient and contraction by powers of $p$ in the vector kernel. A common multiple of the finite generating set then lies in the neighborhood, where closure amounts to taking its $\mathbb Z_p$-span. The original closure is a finite union of translates.

For the local multiplicity assertion choose independent columns and an invertible pivot minor for the generic matrix on $\operatorname{Lie}J$. The normalized graph matrix describing its column space consists of ratios of minors of the same degree. Every algebraic identity among these entries therefore specializes faithfully by clearing homogeneous denominators. The formal proof of (2) works over their generated field. Rank zero uses the entire annihilator without normalization.

The underlying classical inputs are Poincaré complete reducibility, the finite-rank Mordell–Lang theorem for abelian varieties (Faltings, McQuillan), and the universal property of vector extensions (Mazur–Messing, *Universal Extensions and One Dimensional Crystalline Cohomology*). Neither torus factors nor mixed logarithmic height coordinates are included.
