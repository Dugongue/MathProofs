# Finite étale classes in the stack ring and dimension completion

Let $k$ have characteristic zero, $R=K_0(\mathrm{Var}_k)$ and $L=[\mathbb A^1_k]$. Consider
$$
S=R[L^{-1},(L^n-1)^{-1}:n\ge1],\qquad
\widehat M=\widehat{R[L^{-1}]}
$$
with the dimension completion. The first is the ring of stacks with affine stabilizers by [Ekedahl](https://arxiv.org/abs/0903.3143). It maps to the second by geometric series.

Fix a finite Galois extension with group $G$. Send its Burnside ring $B(G)$ to either target by finite étale schemes. Call a subgroup hypoelementary if for some prime $p$ it has a normal $p$-subgroup with cyclic quotient of order prime to $p$. Write $C$ for the kernel of all cyclic marks and $J$ for the kernel of all hypoelementary marks. A mark $m_H$ counts points fixed by $H$.

**Theorem.** In the image of $B(G)$ in either target the nilradical and the additive torsion subgroup both equal the image of $J$. Moreover
$$
CJ=0,\qquad J^2=0,\qquad |G|J=0
$$
in both targets. After inverting $|G|$ the image algebra is a product of copies of $\mathbb Z[1/|G|]$, one for each conjugacy class of hypoelementary subgroups. Over $\mathbb Q$ as ground field there are two degree-96 étale schemes whose difference has exact additive order two and square zero in both targets.

Thus rational Artin characters alone miss part of the reduced image, and even all modular permutation modules together can miss genuine torsion. Here nilradical refers to the subring of finite étale classes. We make no assertion that the example has square zero before stack localization.

## 1. What modular cohomology detects


Write a virtual set as $X-Y$. For each $p$ use the [split cohomology construction](../ModularArtinMarks/Proof.md) with coefficients $\mathbb F_p$. On smooth projective varieties it records the graded Galois module, imposing only direct sum relations. The blowup and projective bundle decompositions give Bittner's relation and $L$ maps to $Ut^2$ for an invertible Tate class $U$. The degree bound by twice virtual dimension extends the map continuously to the integral completion with values in Laurent series in $t^{-1}$ over the split ring. It therefore applies also to $S$. Thus equality in any target implies equality of the split permutation classes. By Krull–Schmidt the split group is free abelian on indecomposables, and inflation preserves all morphisms. This gives the actual module isomorphisms.

For completeness the criterion in marks follows from [Bouc and Thévenaz, Proposition 2.18](https://www.lamfa.u-picardie.fr/bouc/both-idem.pdf). Over a sufficiently large finite splitting field of characteristic $p$ the species of the $p$-permutation ring take the Brauer character of a prime-to-$p$ element $s$ of $N_G(P)/P$ on the Brauer quotient for a $p$-subgroup $P$. For a permutation module the quotient has basis the $P$-fixed points, since other orbit sums are transfers. The lifted trace of $s$ counts fixed basis elements, by the sum of roots of unity on each cycle. This is the mark at the inverse image of $\langle s\rangle$ in $N_G(P)$, giving precisely the indicated subgroups. The species separate split classes by the cited proposition and torsion freeness. Isomorphism over the finite splitting field descends by restriction of scalars and Krull–Schmidt cancellation of repeated copies.


In particular $X-Y\in J$ precisely when the permutation modules are isomorphic for every prime characteristic. Every element mapping to torsion or a nilpotent must lie in $J$, since the marks just obtained take integer values and are multiplicative on finite sets.

## 2. Coefficient extraction

Suppose $\sum_{j=0}^a c_j L^j=0$ in $R$ with $c_j$ coming from $B(G)$. Then **each** $c_j$ vanishes in $S$.

Indeed use the additive operations
$$
\psi_b(X)=[u^b]\frac{u\,\sigma'_u(X)}{\sigma_u(X)},\qquad
\sigma_u(X)=\sum_{n\ge0}[\operatorname{Sym}^n X]u^n .
$$
The series is multiplicative under cutting and pasting by stratification according to the length on the closed part, extending from quasi-projective varieties by stratification. The logarithmic derivative requires no division by integers. We have
$$
\psi_b(L^j X)=L^{jb}\psi_b(X).
$$
For one affine coordinate the projection of the symmetric power to $\operatorname{Sym}^n X$ is a vector bundle of rank $n$ on each multiplicity stratum. After ordering the distinct support points, monic polynomial coefficients give affine coordinates on the symmetric powers of the line. Descent permutes blocks of equal multiplicities linearly. This proves the shift, iterated for $j$ coordinates.

For a finite set $X$ the mark of $\sigma_u(X)$ at $H$ is $\prod_{O\in H\backslash X}(1-u^{|O|})^{-1}$ by counting invariant multisets. Thus $\psi_b(X)=X$ in the Burnside ring whenever $b$ is coprime to $|G|$, by the logarithmic derivative and injectivity of all marks. Apply the operations in $R$ with $b=1+i|G|$ for $0\le i\le a$. The resulting equations in $S$ have unknowns $L^j c_j$ and Vandermonde nodes $L^{j|G|}$. All their pairwise differences are units, proving extraction.


For a finite $G$-set $S$ let $T_S$ be the restriction of scalars of the multiplicative group from its étale algebra. Its character lattice is the integral permutation lattice. Its class is obtained by evaluating a polynomial $P_S(z)\in B(G)[z]$ at $L$, with
$$
m_H(P_S)=\prod_{O\in H\backslash S}(z^{|O|}-1)
$$
for every subgroup $H$, where $m_H$ denotes the mark. See [Rökaeus on the classes of these tori](https://arxiv.org/abs/0708.4396). Here is the recursion proving the formula. In the affine space with permuted coordinates stratify by the support $T\subseteq S$ of the nonzero coordinates. For each orbit of proper supports subtract from $z^{|S|}$ the polynomial of $T$ for its stabilizer induced additively up to $G$. The stratum has precisely this class by descent over the stabilizer field, viewed over $k$ by composition. The empty support contributes one when $S$ is nonempty, and $P_\varnothing=1$. At the mark $H$ the recursion sums over $H$-stable supports, by the fixed-coset formula for induction. These supports are unions of $H$-orbits, so the formula follows by expanding the product of $1+(z^{|O|}-1)$.

The coefficient of $z^{|S|-1}$ is $-[S]$ by counting singleton orbits at every mark (here $S$ locally denotes a nonempty permutation set). Consequently **integrally isomorphic permutation lattices give equal étale classes in the stack ring**. Indeed the associated tori are isomorphic by descent of the monomial isomorphism, so apply extraction to the difference of their polynomials.

## 3. A product of two differences

Take $X-Y\in C$ and $A-B\in J$. We claim that
$$
(X\times A)\sqcup(Y\times B),\qquad
(X\times B)\sqcup(Y\times A)
$$
have integrally isomorphic permutation lattices.

Identify the rational permutation spaces for $X,Y$ with $V$ and those for $A,B$ with $W$, using equality of characters. At every prime $p$ choose an equivariant isomorphism $g_p$ of the lattices for $A,B$ over $\mathbb Z_p$. It exists because a modular isomorphism lifts by lifting its entries constantly on each orbit of pairs, retaining a unit determinant. On $(V\otimes W)^{\oplus2}$ the local matrix
$$
\operatorname{diag}(H_p,H_p^{-1}),\qquad H_p=1_V\otimes g_p
$$
carries the first lattice to the second. This matrix is a product of elementary matrices over the local equivariant endomorphism algebra. Indeed it equals $w(H_p)w(-1)$ for $w(h)=e_{12}(h)e_{21}(-h^{-1})e_{12}(h)$.

Outside finitely many primes the two copies in both lattices are the same reference lattice for $X\times A$. At the exceptional primes approximate the entries of the elementary word simultaneously by elements of the integral equivariant endomorphism ring of that reference lattice with those primes inverted. This is possible in an integral basis by clearing denominators and Chinese remaindering, since equivariance is a system of integral linear equations and the lattice spans the rational algebra. Carrying one full lattice onto another is an open condition locally. The approximating word is automatically an integral automorphism of the reference lattice elsewhere. Hence the rational isomorphism identifies the integral lattices globally.

By Section 2 this gives $CJ=0$ and hence $J^2=0$ in the targets. For $H\le G$ the rational primitive mark idempotent is
$$
e_H=\frac1{|N_G(H)|}\sum_{K\le H}|K|\mu(K,H)[G/K],
$$
where $\mu$ is the subgroup Möbius function, by fixed-coset counting and inversion. Thus $|G|$ times the sum of the idempotents for noncyclic conjugacy classes belongs to $C$ integrally. It multiplies every element of $J$ by $|G|$. This proves the torsion bound. Section 1 and the same idempotent formula prove all the classification assertions.

In particular the rational kernel is the same whether rationalizing before or after completion. For completion after rationalizing the upper bound still follows from the same cohomology with rationalized split group. The same kernel occurs over $\mathbb Q(L)$ by inverting nonzero scalar polynomials, since their realizations have invertible leading coefficients and the stack relations still hold.

## 4. A nonzero class of order two

Use the solvable group
$$
G=(C_5\times C_7)\rtimes P,\quad P=\langle\sigma\rangle=C_4,
$$
where $\sigma$ acts by multiplication by two and minus one, respectively. It occurs over $\mathbb Q$ by Shafarevich's solvable inverse Galois theorem. Write $U,V$ for the two affine sets on $\mathbb F_5,\mathbb F_7$ with the respective translations and indicated linear actions. Let $W=P/P^2$ inflated to $G$. Put
$$
D=(U-1)(V-1)(2-W).
$$
Expansion gives two sets of size $96$ each. The only nonzero mark is the full mark, equal to two. Indeed subgroups projecting into $P^2$ fix both points of $W$. A subgroup surjecting onto $P$ contains a conjugate of $P$ by Sylow theory, and after conjugation has exactly one fixed point on each affine set for which it lacks the translation factor. The group is not hypoelementary. Its Sylow two-subgroup is not normal, and quotienting by either odd Sylow subgroup leaves a noncyclic group. Thus $D\in J$. As $D^2=2D$ by marks, its image has order dividing two.

We give an integral detector to prove nonvanishing. Let $L_0=\mathbb Q(\zeta_{35})$ and identify $P$ with the subgroup of its Galois group given by the same multipliers on the roots of orders five and seven. Put $F=L_0^P$, $E=L_0^{P^2}$. Use the $G$-lattice $M=\mathcal O_{L_0}$, with translations acting by multiplication by the respective roots of unity and $P$ acting by field automorphisms. These actions are $\mathcal O_F$-linear. Inflate via the chosen Galois quotient of $\Gamma=\operatorname{Gal}(\overline{\mathbb Q}/\mathbb Q)$.

On a smooth projective variety $Z$ over $\mathbb Q$ take
$$
\sum_i [\operatorname{Hom}_\Gamma(\operatorname{Num}^i(Z_{\overline{\mathbb Q}}),M)]t^i
$$
in the split group of finite projective $\mathcal O_F$-modules with a polynomial variable. Here numerical cycles use integral coefficients modulo the radical of intersection with complementary cycles. These groups are finite free over $\mathbb Z$. Indeed the ranks of all finite pairing matrices are bounded by the dimension of the corresponding adic cohomology via cycle classes. A maximal nonsingular minor therefore gives finitely many complementary tests embedding the quotient into a finite free group. The Hom modules are finite torsion-free over the Dedekind ring, hence projective.

The blowup and projective bundle decompositions of integral Chow groups descend to numerical groups since the decompositions and inverses are given by correspondences, which preserve numerical triviality by adjunction. They are equivariant. Thus Bittner's presentation gives an additive invariant shifting by $t$ under multiplication by $L$, and the degree bound by dimension as in Section 1 gives a continuous additive invariant on the completion with Laurent series values. On $G/H$ it is $[M^H]$ by evaluation at the base point. All terms in $D$ except $2[G/P]-[G/P^2]$ have stabilizers containing a nontrivial translation and give zero. The value is therefore
$$
2[\mathcal O_F]-[\mathcal O_E].
$$

The quadratic extension $E/F$ is unramified at finite places. In the cyclotomic extension the inertia groups at five and seven intersect $P$ in $P^2$ and the trivial subgroup, respectively. Also $E=F(\sqrt{-7})$ and $F$ contains $K=\mathbb Q(\sqrt{-35})$ with $[F:K]=3$, because $\sigma$ reverses the signs of both $\sqrt5$ and $\sqrt{-7}$ by the quadratic characters.

For the nonidentity $\tau$ of $E/F$, the map $x\mapsto(x-\tau x)/\sqrt{-7}$ identifies $\mathcal O_E/\mathcal O_F$ with a fractional ideal $I$ in $F$. Locally a quadratic étale algebra admits an element with unit conjugate difference, by separability in the residue field or by the split idempotents. Hence $I\mathcal O_E=(\sqrt{-7})^{-1}\mathcal O_E$ and $I^2=(7)^{-1}$ in $F$. Its norm to $K$ is $\mathfrak p_7^{-3}$ since $(7)=\mathfrak p_7^2$ in $K$. This is nonprincipal. A generator of $\mathfrak p_7$ would have norm seven whereas any nonrational integer in $K$ has norm at least $35/4$, and rational integers have square norm. Thus $I$ is nonprincipal and the determinant class of $\mathcal O_E$ over $\mathcal O_F$ is nontrivial. The detected difference is nonzero, proving exact order two in both targets.
