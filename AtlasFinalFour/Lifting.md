# A finite positive-kernel test for the Humphreys–Verma problem

Let $G$ be simple and simply connected over an algebraically closed field of characteristic $p>0$, with maximal torus $T$ and Borel $B=TU$. Use the roots of $U$ as positive roots. Write $G_s,U_s$ for Frobenius kernels. Fix a restricted dominant weight $\lambda$ and the projective cover $Q=Q_1(\lambda)$ for $G_1$. Equip it with the usual normalized $G_1T$-structure $\widehat Q_1(\lambda)$.

The point of the reduction below is that the extension need only be constructed on **one finite positive kernel**. A rational action on the full Borel, a system of compatible actions of all higher kernels, and negative divided powers above the first kernel are unnecessary as inputs.

Let $h$ be the Coxeter number, and let $b=1,2,3$ for simply laced, doubly laced and triply laced systems respectively. Set $q=p^s$ with $s\ge1$. A sufficient bound is

$$
(2-b/p)q>2(p-1)(h-1). \tag{1}
$$

For $G=\mathrm{SL}_n$ one can replace (1) by

$$
q>(p-1)(n-1). \tag{2}
$$

**Theorem.** Under either applicable bound, the projective cover lifts to $G$ if and only if its normalized $G_1T$-structure extends to $G_1TU_s$. On the fixed underlying vector space, each such prescribed extension extends uniquely to $G$. Moreover an isomorphism between two such prescribed actions intertwines their global extensions.

In particular for $\mathrm{SL}_n$ and $p\ge n-2$ it suffices to use $s=2$, since $(p-1)(n-1)\le p^2-1$. For any simply laced system the same depth works at $p\ge h-1$ by (1), and for doubly laced systems at $p\ge h$. The bound applies in small characteristics by increasing $s$. At $p=2$ in type $A$ it suffices to use the smallest power of two strictly exceeding $n-1$.

## The linear comparison

Write $D=TU_s$. Suppose $V$ is a finite dimensional rational $G$-module with the following weight exclusion. No $T$-weight of $V$ is of either form

$$
q\gamma,\qquad
qp^j\alpha+p^i\beta,
\tag{3}
$$

where $\gamma$ is a nonzero sum of positive roots, $\alpha,\beta$ are positive roots, $j\ge0$ and $0\le i<s$. Then restriction $H^m(G,V)\to H^m(D,V)$ is an isomorphism for $m=0,1$ and injective for $m=2$. Cohomology is rational group scheme cohomology.

Indeed restriction from $G$ to $B$ is an isomorphism in all degrees by induction from $B$, the tensor identity and the vanishing of higher cohomology of the structure sheaf of $G/B$. Since $T$ is diagonalizable we need only compare the $T$-invariants for $U$ and $U_s$. Use the Lyndon–Hochschild–Serre spectral sequence

$$
H^a(U/U_s,H^c(U_s,V))^T\Longrightarrow H^{a+c}(U,V)^T .
$$

The terms $(1,0)$ and $(2,0)$ vanish by the first exclusion. In fact all positive-degree normalized cochains of the quotient with coefficients in $V^{U_s}$ have weights of the form $\nu-q\gamma$ with $\nu$ a weight of $V$. In ordered root coordinates the quotient is the Frobenius twist, and each augmentation-ideal monomial has weight a negative nonzero sum of $q$ times positive roots.

For $(1,1)$ use two elementary facts. For trivial coefficients, degree-one cohomology consists of homomorphisms to the additive group. Restriction to the ordered root factors is injective on these homomorphisms since the multiplication map of the factors is an isomorphism of schemes onto the unipotent group, also for the truncated kernels. An additive polynomial on a root kernel is a sum of powers $x^{p^i}$ with $0\le i<s$. This follows by comparing the mixed terms of each degree less than $q$ in the additivity equation. On a root group of the quotient the exponents are arbitrary $p^j$ in its twisted coordinate. Hence the possible weights in degree one are respectively $-p^i\beta$ and $-qp^j\alpha$.

Secondly, a finite dimensional rational $TU$-module has a filtration by characters, by triangularization. Applying it to $V$ and using the long exact sequences bounds the weights of $H^1(U_s,V)$ by $\nu-p^i\beta$. This cohomology is finite dimensional and is a rational module for $T\ltimes(U/U_s)$ since inner action is trivial on cohomology. Filtering again gives the second exclusion for $(1,1)$. The edge maps now give the claimed comparison. In particular the filtration on total degree two has no positive-column pieces. This proves injectivity without requiring surjectivity in degree two.

## Why the test applies to the obstruction modules

Use the extension construction of Parshall–Scott as described in [1, §2]. There is an extension

$$
1\longrightarrow 1+J\longrightarrow G^\diamond\longrightarrow G\longrightarrow1,
\qquad J=\operatorname{rad}\operatorname{End}_{G_1}(Q),
$$

acting on $Q$, with canonical normal copy of $G_1$ centralized by $1+J$. One concrete description takes the pairs $(g,f)$ where $f$ intertwines the $G_1$-action with its conjugate by $g$ and acts on the simple socle by the prescribed action of $g$ on $L(\lambda)$. Indeed the normalized variety section of [1, §2] gives such an intertwiner, and every other one differs by a $G_1$-automorphism acting identically on the socle. These automorphisms are exactly $1+J$, since the restriction of the local endomorphism algebra to the simple socle has kernel its radical. The section identifies the fibers with $1+J$ also scheme-theoretically. In the normalized construction by projection from the tilting module the distinguished socle is the rational $L(\lambda)$, so the projection agrees there with its action.

Use the filtration $1+J^a$, whose successive quotients $V_a=J^a/J^{a+1}$ are vector groups central relative to the kernel and rational $G$-modules by conjugation [1, Proposition 2.3]. Their weights occur in the normalized torus action on $\operatorname{End}_{G_1}(Q)$. By [1, Proposition 3.2], for every such weight $\nu$ and Weyl group element $w$,

$$
w\nu\le2(p-1)\rho
$$

in the root ordering. The source states the inequality with a minus sign on the left. Apply $-w_0$, which permutes the simple roots and fixes $\rho$, and vary $w$. In particular $|\langle\nu,\alpha^\vee\rangle|\le2(p-1)(h-1)$ for every root $\alpha$, by moving its coroot or the negative coroot to a dominant coroot and bounding its height by that of the highest coroot.

For nonzero $\gamma$ in the root lattice, write it as a shortest sum of roots allowing both signs. No two summands have negative inner product, since they would cancel or add to a root by the root string property. Thus pairing with the coroot of any summand gives at least two. This excludes $q\gamma$ under (1). For the other candidate in (3) its pairing with $\alpha^\vee$ is at least $2q-bq/p$, since positive roots cannot be opposites. This proves the other exclusion.

In type $A_{n-1}$ use zero-sum coordinates. The Weyl orbit inequalities bound the absolute value of every coordinate by $(p-1)(n-1)$, by placing that coordinate first or last. A nonzero root lattice vector has a coordinate of absolute value at least one. In $qp^j\alpha+p^i\beta$ at least one endpoint of the directed difference $\alpha=e_u-e_v$ retains absolute value at least $q$, since $\beta$ cannot cancel at both endpoints. This proves (2).

## Matching a prescribed action through the filtration

Suppose a section over $D$ is given. Start with the identity section modulo $1+J$ over $G$. Inductively take a section modulo $1+J^a$ over $G$ agreeing with the given section over $D$ at this level. Its pullback extension at the next level has kernel $V_a$. The class in $H^2(G,V_a)$ restricts to zero by the given lift over $D$, hence is zero by the comparison. A section therefore exists at the next level. Here the usual vector-extension classification uses regular cochains, since a vector-group torsor over an affine base has a regular section.

The difference on $D$ between the chosen section and the desired one is a 1-cocycle in $V_a$. Lift its cohomology class by surjectivity in degree one, then correct by a coboundary of the same vector in $V_a$ to lift the actual cocycle. Translating the chosen section by this global cocycle restores exact agreement. Nilpotence of $J$ finishes the induction.

Two global sections agreeing on $D$ coincide. Indeed at the first level where they could differ, their difference is a cocycle zero on $D$. By degree-one injectivity it is the coboundary of a vector fixed by $D$. Degree-zero comparison makes that vector $G$-fixed, so the cocycle is zero. This gives literal uniqueness, and also the intertwining assertion by transporting one global action along the prescribed isomorphism and applying uniqueness.

An extension of the normalized action to $G_1TU_s$ gives just such a section over $D$. On the socle it has the specified action since the ratio of the two intertwiners there is a scalar character, trivial on $T$ by normalization and on $U_s$ since a unipotent kernel has no nontrivial characters. On $U_1$ and $T_1$ it is the canonical lift. The resulting global section also agrees with the canonical copy on negative first root kernels. Indeed conjugate the positive ones by representatives of Weyl reflections, using normality of the canonical copy and its isomorphic projection onto $G_1$. These kernels and $T_1$ generate $G_1$ by the big cell at the identity. Thus the global section gives the required action on $Q$ and agrees with the prescribed action on $G_1TU_s$.

Conversely a global lift has canonical socle action, since $G$ has no nontrivial characters. Its section restricts to a torus section conjugate by $1+J$ to the normalized one. This follows by the same filtration and $H^1(T,V_a)=0$. Conjugating and restricting gives the required extension. This proves the theorem.

## Scope

The test can also be used with the actual weight set in (3) in place of the uniform estimates. The only extra action to find beyond $G_1T$ consists of finitely many divided powers on positive root groups of orders below $q$, subject to the group scheme relations, the torus weights, and compatibility with conjugation on $G_1$. The result is a finite lifting criterion. It does not prove the existence of these compatible operators in every rank.

## References

1. P. Sobaje, [On Liftings of Projective Indecomposable $G_{(1)}$-Modules](https://arxiv.org/abs/1506.06115), §§2–3, especially Propositions 2.3 and 3.2.
2. B. Parshall and L. Scott, [Forced gradings and the Humphreys–Verma conjecture](https://arxiv.org/abs/1212.0021).
3. J. C. Jantzen, *Representations of Algebraic Groups*, second edition, Parts I–II, for rational cohomology, induction and Frobenius kernels.
