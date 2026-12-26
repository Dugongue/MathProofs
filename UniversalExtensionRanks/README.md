# Rank under every rational compression of a universal vector extension

Informal conditional proof. We assume [He and Jian, Theorem 1.3](https://hexagonmath.org/pdf/2612.08419v1), the algebraic independence assertion for the logarithm of an algebraic lift of a cyclically dense point. Its recent external dependencies are not proved here. We combine the generic-rank method of [Ganz, Theorem 1.1](https://hexagonmath.org/abs/2612.01545v1) and the [logarithmic incidence argument](../LogarithmicIncidence/README.md) with the rational structure of the full universal extension.

## A sharp threshold without an endomorphism restriction

Let $k=\overline{\mathbb Q}$, let $A/k$ be simple of dimension $g>0$, and put $G=A^\natural$, its universal vector extension, of dimension $n=2g$. Write $\pi:G\to A$ for projection. There is one algebraic tangent basis depending only on $A$ with the following property.

Choose any points $P_1,\ldots,P_m\in G(k)$ whose projections are rationally independent modulo torsion. For any prime and embedding $k\hookrightarrow\mathbb C_p$ put $M=(\log P_1,\ldots,\log P_m)$ in this basis.

* For every full row rank rational $b$ by $n$ matrix $L$ and full column rank rational $m$ by $s$ matrix $R$,
$$
\operatorname{rank}(LMR)=\min(b,s).
$$
* For $m<n$ the algebraic logarithmic incidence locus is exactly the division hull
$$
\{P\in G(k)\mid \log P\in\operatorname{im}_{\mathbb C_p} M\}
=\{P\in G(k)\mid [a]P\in\textstyle\sum_j\mathbb Z P_j\text{ for some }a>0\}.
$$
The logarithmic span contains no nonzero algebraic tangent vector. For $m\ge n$ every point passes.
* Below the threshold, every closed irreducible algebraic curve in $G$ has only finitely many algebraic points in that locus. At every smooth such point the analytic intersection is isolated and reduced. The finite set is the same at every prime and embedding.

### Why the full tangent representation is rational

Write $D=\operatorname{End}^0 A$. The $D$-action extends functorially to $G$ up to isogeny. Over the complex numbers the period lattice of $G$ maps isomorphically to that of $A$ by the contractible vector kernel. Its $2g$ generators span the full tangent space over $\mathbb C$, as follows also from the de Rham realization of the universal extension.

Here is a direct verification. A linear form vanishing on all periods would descend to a holomorphic homomorphism $G(\mathbb C)\to\mathbb C$. If its restriction to the vector kernel is nonzero, pushing the extension out along this linear restriction gives a holomorphically split extension by the additive group. Indeed the homomorphism supplies a retraction on the pushout. The splitting from the projective variety $A$ is algebraic by GAGA applied to its graph in a projective compactification. This contradicts the defining isomorphism from the dual of the vector kernel to $\operatorname{Ext}^1(A,\mathbb G_a)$ for the universal extension. If the restriction is zero, the homomorphism descends to the compact base and vanishes.

In a period basis the endomorphism matrices are rational. To obtain an **algebraic** basis, impose the intertwining equations between the algebraic tangent matrices and these rational matrices for a rational basis of $D$. They are linear over $k$ and have an invertible complex solution. The determinant is thus nonzero somewhere on the solution space over the infinite field $k$. Fix such a basis. Every nonzero element of $D$ acts invertibly since $D$ is a division algebra.

### Symbolic rank and affine perturbations

Choose a left $D$-basis $Q_h$ of the span of the projected points modulo torsion, and algebraic lifts $\widetilde Q_h$. Write $c_{jh}\in D$ for the coefficients expressing $\pi P_j$. In the chosen basis the symbolic logarithm columns are
$$
M_j(x)=\sum_h dc_{jh}\,x_h+v_j,\qquad v_j\in\operatorname{Lie}(\ker\pi)(k).
$$
Indeed clear denominators and kill projected torsion. The resulting differences of lifts lie in a vector group where logarithm is the identity. The tuple of $Q_h$ generates a dense cyclic group in the product: otherwise the quotient by the connected closure would yield by complete reducibility a nonzero homomorphism to $A$ killing a multiple of the tuple. This contradicts $D$-independence. The assumed theorem on the product makes all coordinates of the substituted $x_h=\log\widetilde Q_h$ algebraically independent over the algebraic constants.

Write $M_0$ for the homogeneous part. For any nonzero $u\in\mathbb Q^s$, the linear map $x\mapsto LM_0(x)Ru$ surjects onto $\mathbb Q^b$. At least one combined endomorphism is nonzero by rational independence of the projections, and its matrix is invertible. A rational matrix $T$ of maximal rank in this projected matrix space has full possible rank. Otherwise choose a nonzero rational kernel vector $u$ and a second matrix $Y$ sending it outside $\operatorname{im}T$. Evaluate $T+tY$ on vectors mapping to an image basis and on $u$. Their exterior product has nonzero linear coefficient, contradicting maximality for some rational $t$. The nonzero maximal minor survives the constant perturbation by its highest homogeneous part and then the actual logarithm substitution by independence. This proves the first assertion.


### Algebraic tangent directions and points

Suppose $m<n$. The algebraic constant vectors $w$ for which $[M_0(x),w]$ has rank at most $m$ identically form a linear subspace defined over the rationals by comparing coefficients. If nonzero, it contains a nonzero rational vector. Projection modulo that rational line would drop rank, impossible by the compression theorem for the homogeneous part. If a nonzero algebraic vector belonged to the actual span, the augmented minors would vanish identically for $M(x)$ and hence by taking degree $m$ terms for $M_0(x)$, also impossible.

If a further algebraic point has independent projection, augment the list to contradict the rank assertion. Otherwise subtract an integral combination of the old lifts from a positive multiple to obtain a vertical point. If the new logarithm was in the span, this vertical logarithm is an algebraic vector in it and must be zero. This proves division-hull membership. The reverse implication follows by additivity.

An algebraic tangent line to a smooth curve at a solution, translated to the identity, cannot lie in the logarithmic span. Thus some annihilating logarithmic equation has nonzero derivative there. This proves reducedness and isolation. The [uniform division descent theorem, curve consequence](../UniformDivisionDescent/README.md) proves finiteness since projection is injective on the generated group. If the curve is a group translate, its connected direction must be vertical: a nonvertical one-dimensional subgroup would project onto $A$ by simplicity, forcing $g=1$ and an isogeny splitting the universal extension after pullback. Pullback by an isogeny is invertible on extension classes up to rational scalars by a quasi-inverse, contradicting the nontrivial universal class. On a vertical translate there is at most one point since projection is injective on the division hull. This also handles the elliptic case without a bound on the degrees of the algebraic solutions.

## General incidence structure for vector extensions

For any extension $G'$ of an abelian variety $A'$ by a vector group $V$ over $k$, take an arbitrary finitely generated $\Gamma\subset G'(k)$. Under the same independence hypothesis its algebraic logarithmic incidence group modulo torsion equals
$$
H(k)_{\mathbb Q}+W,
$$
where $H$ is the largest connected algebraic subgroup whose Lie algebra is contained in the logarithmic span, and $W$ is a finite-dimensional rational vector space of points modulo torsion. Both can be chosen independently of prime and embedding. The notation $(-)_{\mathbb Q}$ means tensoring over the integers with the rationals. The following proof explains why the vertical kernel must be included.

Decompose $A'$ up to isogeny into powers of pairwise nonisogenous simple $B_i$. For each rational homomorphism $f:B_i\to A'$ there is a canonical rational lift $\phi_f:B_i^\natural\to G'$ over $f$, by pullback and the universal pushout property. Uniqueness follows because there is no nonzero homomorphism $B_i^\natural\to V$ by universality. Choose independent projected bases over the simple endomorphism algebras as in the [abelian incidence proof](../LogarithmicIncidence/README.md) and arbitrary algebraic lifts to the respective universal vector extensions. The generator matrix has columns consisting of sums of $d\phi_f x_{ih}$ plus algebraic vertical constants. As above the variables specialize independently. Let $U$ denote the column space over the rational function field in these variables.

Include in $H$ the vertical linear space of constant vectors of $\operatorname{Lie}V$ lying in $U$ and every image of a $\phi_f$ whose differential image is contained in $U$, clearing denominators. Their sum is attained by a finite sum by dimension and has Lie space in $U$. These containment tests agree exactly after each specialization by the minor criterion. Conversely a connected subgroup with Lie space in the specialized span has a vector kernel and an abelian quotient inside $A'$. The universal lifts of its simple quotient factors land in the subgroup by uniqueness, and generate it together with its vector kernel up to isogeny. This proves maximality.

For any extra point enlarge the projected bases and use fresh lift variables $y_{il}$. The symbolic column has the form
$$
w(x)+v+\sum_{i,l}d\phi_{il}y_{il}
$$
with $v$ an algebraic vertical constant. Vanishing in the cokernel of $U$ forces the images of each new differential into $U$ separately. Subtract the corresponding fresh lifts modulo torsion, which are in $H$. The remaining points project into the old coordinate spans, a finite-dimensional rational space. Among these remaining points satisfying the incidence, the kernel of projection modulo torsion is precisely the vertical space included above: multiply away any projected torsion and use that logarithm on $V$ is the identity. Choosing representatives of a rational basis of the remaining projected image gives $W$. The tests use polynomial identities over $k$ only, so the same choices work everywhere. This proves the formula without imposing independence on the projected generators.

## A consequence for simultaneous observations

For $1\le m\le n$ each nonzero column combination over $\mathbb C_p$ has coordinates spanning at least $n-m+1$ rational dimensions. Otherwise $m$ independent rational rows would annihilate it. Equality is achieved by requiring $m-1$ coordinates to vanish. More generally the same assertion with parameters $b,s$ holds for every $LMR$ with $s\le b$ by further rational row compression.

At each fixed prime, take a finite local field containing the entries for a finite menu of such observations, with valuation ring $\mathcal O$, uniformizer $\varpi$ and residue field $\kappa$. After common scaling to integral matrices, a uniform input in $(\mathcal O/\varpi^a)^s$ produces a uniform image of log size
$$
\min(b,s)\,a\log_2|\kappa|+O(1).
$$
Indeed each nonzero Smith entry of valuation $e$ contributes $\max(0,a-e)$ residue digits. If $b\ge s$, increasing input and observation precision by the largest Smith valuation in the menu recovers the original $a$ input digits from any one observation. The bounded loss can depend on the prime and menu.

For independent keys of this form, the [one-encoder network](../OneEncoderBit/README.md) has weighted key costs determined by the vector of these minimum ranks after normalization by $a\log_2|\kappa|$. For a key instance of positive weighted cost $\beta$ at that vector, the maximal normalized precision per use at the full non-key corner is $(28-\delta/3)/\beta$ at deletion and $28/\beta$ with one joint bit. This follows by padding the key lengths within bounded errors and applying the exact weighted regions. The [finite-group converse](../GroupFibreConverse/README.md) applies to the actual image groups, including different observation maps at different vertices. These inputs use local coefficient lattices. No assertion that all local coefficients arise from algebraic points is required.
