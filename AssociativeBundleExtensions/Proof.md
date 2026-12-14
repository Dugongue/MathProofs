# Arbitrary associative algebras in the extensions of stable bundles on surfaces

*Research argument relying on the companion comparison results [1–4]. Independent verification is pending.*

## 1. Results

All modules are finite dimensional over $\mathbb C$ and are left modules unless indicated. The rationality assumptions below concern the coefficients of a presentation. No bound on the ranks of bundles is imposed.

**Theorem A.** Let $A$ be a finite-dimensional associative unital algebra over $\mathbb C$ obtained by extension of scalars from $\mathbb Q$. There is a smooth simply connected complete intersection surface $S$ with ample cotangent bundle and $\operatorname{Pic}(S)=\mathbb Z[\mathcal O_S(1)]$, a positive-rank Hilbert polynomial $Q$ and an exact fully faithful functor
$$
\Psi:A\text{-}\mathrm{mod}\longrightarrow\operatorname{Coh}(S).
$$
Its image is a Serre subcategory of the abelian category of Gieseker-semistable sheaves of reduced polynomial equal to that of $Q$, with zero included. It consists entirely of vector bundles. Simple modules correspond to slope-stable bundles, and
$$
P_{\Psi M}=(\dim M) Q.
$$
For every $d\ge1$, the **entire representation stack**, with its possibly nonreduced structure,
$$
[\operatorname{Rep}_d(A)/\mathrm{GL}_d]\ \hookrightarrow\
\mathcal M_S(dQ)
$$
is open and closed in the stack of Gieseker-semistable sheaves. It is saturated for S-equivalence. The same surface and functor work simultaneously for all $d$.

**Theorem B.** Let $A$ now be any finitely presented associative algebra with rational coefficients and an augmentation $\varepsilon:A\to\mathbb C$. Put $J=\ker\varepsilon$. On a surface as above there is a single slope-stable bundle $E$ whose category of iterated self-extensions is exactly equivalent to the category of modules killed by some $J^n$. In particular, on local Artinian associative $\mathbb C$-algebras $B$ with residue $\mathbb C$, the noncommutative deformations of $E$ with specified identification of the special fibre are classified by
$$
\operatorname{Hom}_{\mathrm{aug}}(A,B)/(1+\mathfrak m_B)
$$
where the action is by inner conjugation. Equivalently the source of these homomorphisms can be the $J$-adic completion with continuous maps. This includes every finite-dimensional local algebra defined over $\mathbb Q$ with rational residue field, as well as completions of finitely presented infinite-dimensional algebras.

For comparison, Orlov [5] realizes perfect categories of finite-dimensional differential graded algebras inside perfect categories of smooth projective schemes. Here the target consists of ordinary vector bundles on a surface and the comparison retains the full abelian extension category. No equivalence on higher derived Hom is asserted. Noncommutative deformation algebras of sheaves also appear in the study of flops [6]. The bundles here need no contraction geometry.

The proof has three steps. Elementary matrices encode associative multiplication in representations of a group. A polarization on a normal crossing surface makes all its local systems semistable and its irreducible local systems stable. The comparison results [1–4] transport these categories to bundles on smooth surfaces.

## 2. Associative multiplication in a group

Write $A=\mathbb C\langle x_1,\ldots,x_s\rangle/(p_1,\ldots,p_t)$, clearing denominators so the noncommutative polynomials have integer coefficients. In Theorem A one may take a presentation from a rational multiplication table and the unit relation. We construct a finitely presented group $\Gamma$ and an exact functor
$$
M\longmapsto V\otimes M,\qquad V=\mathbb C^3,
\tag{1}
$$
to its representations. For $i\ne j$ write $U_{ij}(b)=1+e_{ij}\otimes b$ with $e_{ij}$ the matrix units and $b$ an endomorphism of the multiplicity space. Use $[g,h]=ghg^{-1}h^{-1}$. Then
$$
U_{12}(b)U_{12}(c)=U_{12}(b+c),\qquad
[U_{12}(b),U_{23}(c)]=U_{13}(bc).
\tag{2}
$$

Include the finite signed permutation group $\Delta$ on three coordinates among the generators and relations, acting in (1) on $V$ only. Include generators $T,X_1,\ldots,X_s$, intended to act by $U_{12}(1),U_{12}(x_1),\ldots,U_{12}(x_s)$. Subscripts $ij$ on a generator mean conjugation by the unique permutation sending $(1,2)$ to $(i,j)$. Impose on each generator $Y$ in this list
$$
[Y,d]=1\quad(d\text{ diagonal in }\Delta,\ d_1=d_2),
\qquad
d_-Yd_-^{-1}=Y^{-1},\qquad d_-=\operatorname{diag}(-1,1,1).
$$
Add
$$
[T,T_{13}]=1,\qquad [T,T_{23}]=T_{13},\qquad [T,X_j]=1\quad(1\le j\le s).
$$
Finally form a word for each $p_i$ with intended value $U_{12}(p_i)$, using (2), permutations, inverses and $T$ for the unit. Require each such word to be the identity. This defines $\Gamma$ and gives the representations (1).

**Lemma.** The functor (1) is fully faithful with Serre image. In every dimension it gives an open and closed substack of the representation stack of $\Gamma$ in triple that dimension.

**Proof.** The signed diagonal matrices project onto the three coordinates by linear combinations, and permutations identify them. Thus all $\Delta$-maps are identity on $V$ tensored with a map of multiplicity spaces. Subrepresentations have the same description using subspaces. Commuting with the $X_j$ is exactly $A$-linearity. In families the condition of having just this $\Delta$-type is open and closed, by the isotypic idempotents of the finite group. Its multiplicity bundle is $\operatorname{Hom}_\Delta(V,-)$.

Here are open conditions around all the representations in (1). Each $Y$ has a block matrix by its diagonal commutations,
$$
Y=\begin{pmatrix}L&B&0\\ C&D&0\\0&0&H\end{pmatrix}.
$$
Require $L+1,H+1$ invertible for all $Y$ and $B$ invertible for $T$. Then $H=1$ since $H^2=1$. For $T$ the equality $TT_{13}=T_{13}T$ gives $LB=B$ and $CB=0$. Thus $L=1,C=0$, and the relation involving $d_-$ gives $D=1$. The commutator with $T_{23}$ gives $B^2=B$, hence $B=1$. For $X_j$ commutation with the now fixed $T$ gives $C=0,D=L$, and the relation involving $d_-$ gives $L^2=1$, hence $L=1$. This leaves exactly the free upper blocks of the $X_j$ subject to the equations $p_i=0$ by (2). The computation is valid over arbitrary commutative test algebras. These explicit block forms are also closed conditions on the indicated isotypic part. Extensions preserve all the open conditions by block triangularity in multiplicity spaces. This proves the lemma.

## 3. A balanced normal crossing surface

Choose a connected finite two-dimensional simplicial complex with fundamental group $\Gamma$, for instance by triangulating a finite presentation complex up to homotopy. By Kollár's construction [7] realize it as the dual complex of a projective simple normal crossing surface $W$ whose components $W_i$ are smooth rational surfaces and whose nonempty intersections are connected rational strata. One can start with planes in $\mathbf P^3$ in general position, blow up nonface triple points and then blow up the disjoint strict transforms of nonedge pair lines. Take the union of the final strict transforms of the planes. We allow further blowups at smooth points away from all double curves. These preserve the indicated properties.

A representation of $\Gamma$ gives a bundle $\mathcal F$ on $W$ trivial on each $W_i$. Choose a spanning tree, identify fibres along it and use constant gluing matrices along the remaining edges. The triangle relations give precisely the cocycle condition. This identifies the representation category with the category of bundles trivial on the components, including families with fibrewise trivial restrictions. Indeed on each component a family with trivial fibres is pulled back from its section bundle on the parameter space since $H^1(\mathcal O_{W_i})=0$ and evaluation is an isomorphism by base change. All overlap maps come from the parameter space by connected proper reduced intersections. The matching sections give a bundle on the union, since locally near any stratum the constant transition matrices can be made identities by the cocycle condition. Matching functions on the coordinate branches are functions on their union by the normal crossing local equations. These statements persist after base change over $\mathbb C$. In this identification all maps and exact sequences are the original ones.

The corresponding locus is open in the stack of coherent sheaves of fixed polynomial for bundles of that rank. Local freeness is open, and near a trivial restriction to any component the section bundle and evaluation argument still applies by $H^1(\mathcal O_{W_i})=0$ and properness. Extensions of two such bundles are again bundles, splitting on every component by this same vanishing.

We now choose a single polarization making these bundles Gieseker-semistable in **all ranks**, with stability for irreducible representations. Start from a very ample $H$ on $W$ and write
$$
P_{\mathcal O_{W_i}}(t)=a_it^2+b_it+O(1),
\qquad e_{ij}=\deg_H(W_i\cap W_j)
$$
with zero for missing edges. Choose a real $c$ so negative that
$$
2b_i-\sum_{j\ne i} e_{ij}-2ca_i>0
$$
for every $i$. For a large integer $m$, blow up $N_i$ distinct points on $W_i$ away from double curves, where $N_i$ is the nearest integer to $m$ times this last expression. Write $\pi$ for the blowup and $D$ for the sum of all its exceptional curves. The points can be chosen so
$$
H'=m\pi^*H-D
$$
is ample. On each component choose the points among the transverse intersections of two general curves from $|dH|$ there, with $d=O(\sqrt m)$ large enough to supply them. Every irreducible curve has intersection against at least one of these two divisors at least the sum of its multiplicities at the chosen points, by choosing a divisor not containing the curve. Thus $H'$ is positive on strict transforms and exceptional curves. Its square is positive on every component since $N_i=O(m)$, so ampleness follows by Nakai–Moishezon. Replace by a very ample power afterwards, which preserves the comparison of reduced polynomials.

Use the notation $W,W_i$ for the new surfaces. Before passing to a very ample power the new coefficients are
$$
a'_i=m^2a_i-N_i/2,\qquad b'_i=mb_i-N_i/2,\qquad e'_{ij}=me_{ij}
$$
by Riemann–Roch. Define
$$
\beta_i=b'_i-\tfrac12\sum_{j\ne i} e'_{ij},\qquad
\lambda=\frac{\sum_i\beta_i}{\sum_i a'_i}.
$$
We have $\beta_i=mc a_i+O(1)$ and $\lambda=c/m+O(1/m^2)$, so
$$
\left|\beta_i-\lambda a'_i\right|\le C
\tag{3}
$$
for a constant independent of $m$. For a bundle $\mathcal F$ glued from trivial bundles of rank $r$, its polynomial is $rP_{\mathcal O_W}$ by the alternating intersection sequence, and $\lambda$ is its ratio of linear to quadratic coefficients.

Let $\mathcal G\subset\mathcal F$ be a nonzero subsheaf and $r_i$ its generic ranks. The bundle is pure since $W$ is reduced and equidimensional. Project $\mathcal G$ onto its images in the separate trivial bundles and saturate each image there, calling the saturations $G_i$. Each $G_i$ has determinant degree at most zero by the injection of its determinant into a sum of copies of the structure sheaf, extended across finitely many points. A zero-rank saturation contributes zero. The coefficient of $t$ for $\mathcal G$ has the upper bound
$$
\begin{aligned}
b(\mathcal G)&\le \sum_i r_i b'_i
   -\sum_{i<j}\max(r_i,r_j)e'_{ij}\\
 &=\sum_i r_i\beta_i
   -\tfrac12\sum_{i<j}|r_i-r_j|e'_{ij}.
\end{aligned}
\tag{4}
$$
Indeed embed $\mathcal G$ in $\bigoplus G_i$ on the union. At the generic point of a double curve, the two saturated subspaces specialize with their full ranks in the common ambient fibre since their quotients are torsion-free over the respective discrete valuation rings. The map subtracting the two restrictions has rank at least the larger of the two ranks there and vanishes on $\mathcal G$. The cokernel of the embedding therefore has length at least this rank at that curve. All other divisorial losses also have nonnegative degree. On a smooth component the linear coefficient of $G_i$ is $r_i b'_i$ plus its determinant degree. This proves (4).

The quadratic coefficient of $\mathcal G$ is $\sum_i r_i a'_i$. Since the errors in (3) sum to zero, their weighted sum with weights $r_i$ is bounded above by
$$
C\,(\#\text{vertices})\sum_{\{i,j\}\text{ edge}}|r_i-r_j|
$$
by subtracting the smallest weight and using connectedness. Thus for large $m$, (4) gives strict inequality against $\lambda$ times the quadratic coefficient whenever the ranks are nonconstant. This choice is independent of $r$.

When the ranks are constant, equality in the linear comparison requires every $G_i$ to have determinant degree zero. Each such saturation is a constant subbundle. Indeed the determinant injection has a nonzero component with zero divisor by degree, so the Plücker coordinates are constant, and saturation gives the full constant bundle. Equality in (4) also requires the subspaces on the two sides of each edge to agree under the gluing, since otherwise the difference map has larger rank. They therefore define a subrepresentation, and $\mathcal G$ lies in the associated glued subbundle with quotient supported in dimension zero, by the equality of the two leading coefficients. The constant term of the reduced polynomial cannot increase, and equality forces $\mathcal G$ to be that whole glued subbundle.

This proves semistability, and identifies all subobjects of the same reduced polynomial exactly with subrepresentations. In particular irreducibles are stable, and the glued bundles are a Serre subcategory of the semistable category, with all extensions as above.

## 4. Transfer to a simply connected smooth surface

Combine §§2–3. In Theorem A the resulting objects on $W$ have polynomial $dP$ with $P=3P_{\mathcal O_W}$ for the final very ample polarization. Each stack image is open. It is saturated for S-equivalence because the simple factors are stable sheaves and the category is closed under extensions. It is closed as well. A finite-dimensional algebra has just finitely many simple modules up to isomorphism, so in each dimension the associated semisimple objects give finitely many closed complex points of the projective Simpson scheme. Their inverse image has exactly the indicated objects by saturation. This proves closedness of the open image and retains its scheme structure on atlases. In Theorem B take just the iterated extensions of the simple module $\mathbb C_\varepsilon$. A module is such an extension precisely when some power of $J$ annihilates it, by its radical filtration with respect to $J$. For this category we need only the exact fully faithful comparison and extension closure.

We detail why the same surface works in all dimensions. In either case the selected Serre category has only finitely many simple factors up to isomorphism. Write $\mathcal C$ for this category. First apply [1] to the projective scheme $W$, choosing the dimension of the hypersurface $H$ at least six. The functor of pullback to $W\times\mathbf P^1$ and pushforward to $H$ is exact, fully faithful and extension-closed. It preserves stability. The image has support dimension three, so has codimension at least two.

As in [4, §2], apply successive complete evaluation kernels on $H$ using the stability and comparison theorems of [2]. Choose the twists on the **finite list of simple factors**, uniformly at each step, imposing generation, higher cohomology vanishing, and vanishing of $\operatorname{Ext}^i(-,\mathcal O_H)$ for $0\le i\le2$ on their twists. Require stability of the transformed simples, Gieseker stability after the first step and slope stability thereafter. Vanishings and generation pass to every iterated extension. Kernel formation is exact on the category since sections of a quotient lift in each such sequence. All polynomials still scale by $d$, since replacing a polynomial $P'$ by
$$
P'(l)P_{\mathcal O_H}(t)-P'(t+l)
$$
at twist $l$ is linear. In particular the transformed extensions are semistable.

Full faithfulness and extension closure are the evaluation comparison of [2, §4]. In brief, writing $K$ for a transformed object, evaluation
$$
K\longrightarrow\operatorname{Hom}(K,\mathcal O_H)^\vee\otimes\mathcal O_H
$$
recovers the kernel inclusion, with cokernel the preceding twisted object and $\operatorname{Ext}^1(K,\mathcal O_H)=0$. For an extension of two such kernels the diagram of these maps is exact vertically and on the middle coefficient spaces. The induced cokernel is an extension of the preceding twisted objects, and its full section space agrees with the middle coefficient space by exactness on sections. This proves extension closure even for the category of Theorem B. In Theorem A the family inverse on an open neighbourhood of each image point in [2] gives openness for each $d$. Iterate at least $\dim H$ times to reach vector bundles.

Finally use the restriction comparison [3] by successive high-degree cuts to a simply connected surface of the asserted type. Stability after restriction is required only on the finitely many simple factors. As in [4], the uniform vanishings for pairs of factors at a cut of degree $l$ on $X$,
$$
H^i(X,E^\vee\otimes F(-l))=0,\qquad 0\le i\le2,
$$
extend to all pairs of objects by the two filtrations. The resulting Hom and $\operatorname{Ext}^1$ isomorphisms give full faithfulness and extension closure. Openness in Theorem A follows in each degree by the same restriction lemma, using injectivity on $\operatorname{Ext}^2$ for formal étaleness. At each step the stable factors remain stable of the common reduced polynomial, so all subobjects and quotients in the semistable category of that polynomial are also in the extension-closed image. In Theorem A the inverse image of the finitely many semisimple moduli points again gives closedness, by saturation. The family identifications of [1–4] give the stack claims over nonreduced bases. This proves Theorem A and the categorical assertion of Theorem B.

## 5. Noncommutative deformations

For Theorem B write $E=\Psi(\mathbb C_\varepsilon)$. A deformation over $B$ means a coherent sheaf $\mathcal E$ with commuting right $B$-action flat over $B$ and an identification $\mathcal E\otimes_B\mathbb C\simeq E$. Isomorphisms must respect this identification. Filtering the left regular module of $B$ by a composition series and applying the flat tensor functor shows that the underlying sheaf is an iterated extension of $E$. Thus it comes from an $A$-module $N$ killed by a power of $J$, and the right action transfers uniquely by full faithfulness.

Tensor products with finite left $B$-modules are computed by cokernels between finite sums. Exactness and full faithfulness therefore identify these tensor products and detect exactness. The resulting right $B$-module $N$ is flat, since exactness on finite left modules suffices over an Artinian algebra. It is free of rank one since $B$ is local and its reduction is identified with $\mathbb C$. Conversely any such bimodule gives a flat deformation by the same exactness argument.

Choose a right basis lifting the specified generator of the reduction. The left action is precisely an augmented homomorphism $A\to B$ by left multiplication on $B$. Every such map kills a power of $J$ since $\mathfrak m_B$ is nilpotent. Changing the lifted basis conjugates by $1+\mathfrak m_B$, giving exactly the claimed equivalence relation. This proves Theorem B.

For example $A=\mathbb C\langle x,y\rangle/(x^2,y^2,yx)$ allows $xy\ne0$. The object obtained from its left regular module is an iterated self-extension of a single slope-stable bundle, with endomorphism algebra $A^{\mathrm{op}}$. More generally in Theorem A the transform of the regular module has endomorphism algebra $A^{\mathrm{op}}$ and is a projective generator **within the indicated Serre subcategory**. This follows immediately from the exact equivalence.

## References

1. *All Hilbert schemes and Simpson moduli of a projective scheme inside one smooth hypersurface*, companion manuscript.
2. *All Simpson moduli of a projective scheme on one smooth hypersurface, using only vector bundles*, companion manuscript.
3. *Arbitrary projective schemes in stable bundle moduli on simply connected surfaces with ample cotangent bundle*, companion manuscript.
4. *The category of points of any projective scheme on a single smooth surface*, companion manuscript.
5. D. Orlov, [Finite-dimensional differential graded algebras and their geometric realizations](https://arxiv.org/abs/1907.08162).
6. W. Donovan and M. Wemyss, [Noncommutative deformations and flops](https://arxiv.org/abs/1309.0698).
7. J. Kollár, [Simple normal crossing varieties with prescribed dual complex](https://arxiv.org/abs/1301.1089), Theorem 1.
