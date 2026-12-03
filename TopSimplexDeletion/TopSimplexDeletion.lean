import Mathlib.Algebra.BigOperators.GroupWithZero.Action
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.ZMod.Basic

/-!
# The complexity of deleting top simplices before extension

## Problem and classification

Fix $k\ge2$ and a finite $(k-1)$-connected simplicial target $Y$. Fix an eligible dimension $2\le d\le2k$. The input is a finite simplicial pair $A\subseteq X$ with $\dim X\le d$, a simplicial map $f:A\to Y$, and a nonnegative budget $b$. One may delete the open interiors of at most $b$ of the $d$-simplices of $X$ outside $A$. All their proper faces and all of $A$ remain. The question is whether $f$ extends continuously over the remaining subcomplex. Write $D_{d,Y}$ for the minimum cost, taking value $\infty$ if there is no feasible deletion set. The output for optimization is the deletion set or cost.

Let $G_d=\pi_{d-1}(Y)$. In dimension $2k$ also write
$$
\beta:\pi_k(Y)\times\pi_k(Y)\longrightarrow G_{2k}
$$
for the first Whitehead pairing.

| Target condition | Variable-budget decision |
|---|---|
| $G_d=0$ | In P. Every feasible instance has optimum zero. |
| $G_d\ne0$, and either $d<2k$ or $d=2k$ with $\beta\otimes\mathbb Q=0$ | NP-complete. |
| $d=2k$ and $\beta\otimes\mathbb Q\ne0$ | Computably enumerable complete under computable many-one reductions. |

For every $G_d\ne0$, approximating minimum deletion within any fixed factor $c>1$ is NP-hard, even on feasible instances of positive optimum. In the computably enumerable complete branch, there is no computable fixed-factor approximation on that same promise. For $d=0,1$, the connectedness of $Y$ lets every admissible input map extend. If the eligible dimension is fixed to $2k$ and the actual input has smaller dimension, there are no eligible simplices and ordinary stable-range extension decides that input. In particular, when $\pi_k(Y)\ne0$, the first NP-complete variable-budget deletion dimension is $k+1$, inside the ordinary stable range.

These are written topological and complexity proofs. Lean checks the exact algebraic equivalence for every selected subset in [TopSimplexDeletion.exactSubset](TopSimplexDeletion.lean).

## Feasibility and the upper bounds

Let $S=X^{(d-1)}$. The space after deleting all eligible simplices is $S\cup A$. A map on $S$ agreeing with $f$ on $S\cap A$ glues to $f$ on all of $A$, including any prescribed $d$-simplices. This shows that feasibility is equivalent to the ordinary relative extension problem for $S\cap A\subseteq S$. It is polynomial-time because $d-1\le2k-1$. If $G_d=0$, each additional $d$-simplex has nullhomotopic boundary under any such extension and fills independently. Thus the optimal deletion set is empty whenever extension on the skeleton is possible. [Čadek–Krčál–Matoušek–Vokřínek–Wagner, Theorem 1.4](https://arxiv.org/pdf/1211.3093#page=5)

For $d<2k$, ordinary extension on the retained subcomplex is in P by the same stable-range theorem. For $d=2k$ and $\beta\otimes\mathbb Q=0$, the ordinary extension decision is in NP by the finite congruence certificate in [OrdinaryExtensionInputs.md](OrdinaryExtensionInputs.md). Guessing the deletion set, checking its size, and supplying that ordinary-extension certificate proves the NP upper bound.

For every fixed $Y$ the budget question is computably enumerable. For each of the finitely many allowed deletion sets, enumerate simplicial maps from iterated barycentric subdivisions of the remaining subcomplex to $Y$. On a subdivided vertex in $A$, require its proposed image to be in the face of $Y$ that is the $f$-image of its carrier in $A$. This carrier condition makes the restriction homotopic to $f$: straight interpolation takes place inside the $f$-image of each carrier simplex. Homotopy extension then gives a map agreeing with $f$ exactly. Conversely, a simplicial approximation to any continuous extension satisfies this condition once the subdivision is fine enough. Dovetail these searches.

## Every nonzero obstruction group represents nearest codeword

Suppose $G_d\ne0$. This case has $d\ge3$. The homotopy group is finitely generated abelian. Choose a prime $p$ and a homomorphism $\lambda:G_d\to\mathbb F_p$ onto the additive group, using a free summand or a nontrivial finite cyclic summand. Fix $\gamma\in G_d$ with $\lambda(\gamma)=1$.

Consider an arbitrary system of linear equations over $\mathbb F_p$ with rows indexed by $e$,
$$
\sum_j a_{ej}\bar x_j=b_e.
$$
Take integer representatives of the coefficients and right sides between $0$ and $p-1$. On the source take a wedge of $(d-1)$-spheres, comprising one marked sphere with a fixed simplicial representative for $\gamma$, one sphere $\iota_j$ for each variable, and a private sphere $s_e$ for each row. For row $e$, attach a $d$-ball along the class
$$
g_e=\sum_j a_{ej}\iota_j-b_e\iota_\gamma-p s_e.
$$
The wedge is mapped by choosing any $x_j,y_e\in G_d$ on its unmarked summands. This row fills exactly when $\sum_j a_{ej}x_j-b_e\gamma=p y_e$. Applying $\lambda$ proves the projected row equation. Conversely, lift field labels to integers $r_j$ and set $x_j=r_j\gamma$. If a row holds, $\sum_j a_{ej}r_j-b_e$ is divisible by $p$. Its quotient times $\gamma$ is a valid $y_e$. The private variables are independent. Thus any selected set of rows can be filled exactly when those rows are jointly satisfiable.

For clarity, the cell construction has a polynomial-size simplicial realization with the same deletion cost. A fixed triangulated $(d-1)$-sphere maps simplicially to each wedge summand with degree $1$ or $-1$ to realize a signed term. Choose templates constant on two disjoint top simplices by first collapsing a ball to the basepoint and then taking a sufficiently fine simplicial approximation. Take connected sums along the constant simplices using orientation-reversing boundary identifications. Collapsing the seams gives the pinch map for addition in $\pi_{d-1}$. The bounds $d,p$ are fixed, so the simplicial attaching map takes size linear in the row representation plus a constant. A zero class may use a constant template.

For each simplicial attaching map $g_e:B_e\to W$, use the order complex of the union of the face posets of $B_e$ and its target subwedge, with a mixed relation $\tau_W\le\sigma_{B_e}$ when $\tau\subseteq g_e(\sigma)$. This cylinder retracts to the target subdivision by sending $\sigma$ to $g_e(\sigma)$. The inclusion composed with the retraction is pointwise below the identity, giving a homotopy relative to the target. Its restriction to the source is homotopic to $g_e$ under subdivision, since both maps are carried by its image simplices. For a mixed chain whose first source face has dimension $t$, the chain has at most $t+1$ target vertices and $d-t$ source vertices. The cylinder therefore has dimension at most $d$. Each chain is counted by its maximal source face and a bounded number of choices of subfaces and target chains, so its size is linear in the size of the attaching map. Adjoin a cone on the outer subdivided $(d-1)$-sphere. This is a PL $d$-ball, and the full cylinder and cone fill exactly when the composite with $g_e$ is nullhomotopic.

Use distinct gadget vertices for distinct rows. Their common part is in the wedge of dimension $d-1$. For a violated row, keep its cylinder and omit the interior of one $d$-simplex in its cone. Remove a point inside that open simplex and retract the punctured ball to its boundary, then restrict the retraction to the retained subcomplex. Thus any labeling violating $b$ rows gives a feasible set of $b$ deletions. Conversely, a feasible set of $b$ deletions touches at most $b$ row gadgets. Every untouched row equation holds for the projected labels of any extension. Given the deletion set alone, solve the untouched equations by Gaussian elimination, producing a label vector violating at most $b$ rows. This proves **exact equality of the two minimum counts**, without any restriction on which eligible simplex may be deleted.

To apply this to nearest codeword, write a nonempty affine space as $t+\operatorname{im}M$. The Hamming weight of $t+Mx$ is exactly the number of unsatisfied rows of $Mx=-t$. The nearest-codeword source has NP-hard gaps for every fixed factor over every fixed finite field. Choose a gap factor strictly above $c$ and use the exact count equality. The distinguished-coordinate construction gives positive optimum on all nonempty affine slices. If an empty slice is allowed in the source reduction, detect it by Gaussian elimination and reset its threshold to one and output a fixed collection of more than $c$ copies of the inconsistent row $0=1$. This also proves NP-hardness for the variable-budget decision. [Bhattiprolu–Guruswami–Ren, Theorem 4 and Proposition 13](https://eccc.weizmann.ac.il/report/2025/029/download/)

## The computably enumerable branch and positive-cost gaps

If $d=2k$ and $\beta\otimes\mathbb Q\ne0$, the adjoint-ring interpretation in [OrdinaryExtensionInputs.md](OrdinaryExtensionInputs.md) gives computably enumerable hardness for ordinary extension. Taking budget zero transfers it. This hardness holds even when feasibility of some deletion set is promised: run the polynomial-time skeleton test, and map an infeasible input to the exact linear gadget for the single inconsistent row $0=1$, whose deletion optimum is one. On feasible inputs the original budget-zero answer is unchanged.

To exclude a computable $c$-approximation on feasible inputs with positive optimum, take $K$ disjoint copies of a feasible budget-zero instance and add one fixed optimum-one instance, where $K+1>c$. The sum of deletion costs is one if the original optimum is zero and at least $K+1$ otherwise. A feasible $c$-approximate deletion set would distinguish the cases. The construction can make both the prescribed subcomplex and the whole source connected. Join components of the prescribed subcomplex by adding fresh paths to both $A$ and $X$, mapping each path into the connected target between its prescribed endpoints. For a source component that originally has empty prescribed subcomplex, adjoin an isolated marked point joined by a new unprescribed edge to that component. Any map on the component extends over that edge by a path, so its cost is unchanged. Join any remaining source components to their marked components by unprescribed edges. No eligible top simplices are added.

## Fixed budgets and recognition of the target classes

If the budget is a fixed integer rather than an input, enumerate all eligible deletion sets of size at most that integer. For $d<2k$ this is polynomial-time by stable extension. For $d=2k$ it is polynomial-time when $\beta=0$ integrally, by the suspension argument below. If $\beta$ is nonzero and torsion-valued, the ordinary extension problem is NP-complete, and if $\beta\otimes\mathbb Q\ne0$, it is computably enumerable complete. The [ordinary extension proofs](OrdinaryExtensionInputs.md) establish both claims. In either case take $b+1$ disjoint copies of the ordinary input. If the ordinary input fails to extend, every copy needs at least one deletion or has no feasible deletion set, so the budget $b$ cannot suffice. If it extends, no deletions are needed. The corresponding upper bounds already hold for variable budget.

For the ordinary algorithm when $\beta=0$, suspend the entire simplicial input pair by joining with a two-point complex. Suspension raises target connectivity and the source dimension by one, so the suspended problem is in the polynomial-time stable range. An ordinary extension gives a suspended extension. For the converse, assume $A$ is nonempty, since an unmarked input admits a constant map. The suspended extension fixes the two poles and adjoints to a map from $X$ into the space of paths between them in $\Sigma Y$. On $A$ it agrees with the meridian map $j$ composed with $f$. The meridian map from $Y$ to that path space induces the Freudenthal suspension homomorphisms and is $(2k-1)$-connected. Lift the adjoint over the $(2k-1)$-skeleton relative to the prescribed lower faces, up to homotopy in the path space, by using the mapping-path fibration of $j$. Every eligible top boundary is null after $j$ because the adjoint is defined on the whole simplex. The Whitehead kernel description and $\beta=0$ make $j$ injective on $\pi_{2k-1}$, so these boundaries are null in $Y$. Fill the top simplices and retain $f$ on any prescribed top simplices. [Kawamura, Theorem 2.1](https://www.impan.pl/shop/en/publication/transaction/download/product/88471#page=2) · [Čadek et al., Theorem 1.4](https://arxiv.org/pdf/1211.3093#page=5)

For fixed $k,d$, the class of an input target under the promised connectivity can itself be recognized in polynomial time, even though the complexity classification above fixes $Y$. The homotopy-group algorithm computes $G_d$. For $d=2k$, it also computes $\pi_{2k}(\Sigma Y)$. First suspension $G_{2k}\to\pi_{2k}(\Sigma Y)$ is onto, with kernel the subgroup generated by the first Whitehead products. Thus the kernel is infinite exactly when the free rank drops. When the ranks agree, the induced map on the free quotients is an isomorphism, so the torsion subgroups map onto one another. Equality of their orders is equivalent to a zero kernel. This recognizes all the branches in both budget conventions. [Čadek et al., Theorem 1.1](https://arxiv.org/pdf/1211.3093#page=3) · [Kawamura, Theorem 2.1](https://www.impan.pl/shop/en/publication/transaction/download/product/88471#page=2)

# Ordinary-extension inputs for the top-simplex deletion classification

Fix \(k\ge 2\), put \(D=2k\), and let \(Y\) be a fixed finite \((k-1)\)-connected simplicial complex. Write \(G=\pi_k(Y)\), \(A=\pi_{D-1}(Y)\), and \(\beta(x,y)=[x,y]\in A\). The input to ordinary extension is a finite simplicial pair \(S\subseteq X\) with \(\dim X\le D\) and a simplicial map \(f:S\to Y\). An extension is continuous and agrees with \(f\) on all of \(S\).

1. If \(\beta\) takes only torsion values, ordinary extension is in NP.
2. If \(\beta\) takes a nontorsion value, ordinary extension is computably enumerable complete under computable many-one reductions. Hard instances may use one fixed marked wedge of \(k\)-spheres with one fixed map to \(Y\).
3. If \(\beta\) is nonzero and takes only torsion values, ordinary extension is NP-complete.

For the deletion decision problem, the first statement gives the NP upper bound by guessing a set of eligible top simplices and running the ordinary-extension verifier on the remaining pair. The hardness statements apply at deletion budget zero and, by repeating the gadgets, at each fixed budget. The arguments use classical topology and arithmetic.

## The NP upper bound

### A comparison with a product of integral Eilenberg–Mac Lane spaces

The simply connected rational minimal Sullivan model has no generators below degree \(k\). The differential on generators through degree \(D-2\) vanishes, since a decomposable term has degree at least \(2k\). A differential on a generator of degree \(D-1\) is quadratic in degree-\(k\) generators, and this differential is dual to the rational Whitehead pairing. Torsion-valued \(\beta\) therefore implies that the rational Postnikov section through degree \(D-1\) is a product of Eilenberg–Mac Lane spaces. Choose rational cohomology classes in degrees \(2\le j<D\) giving the rational equivalence to that product. Pull back to \(Y\), clear denominators, and choose integral cocycle representatives. They define a simplicial map
\[
q:Y\longrightarrow B=\prod_{2\le j<D}K(L_j,j)
\]
in the cocycle model, where \(L_j\) is free abelian of rank \(\dim_{\mathbb Q}(\pi_j(Y)\otimes\mathbb Q)\). The map is a rational isomorphism on \(\pi_j\) for \(j<D\). In the cocycle model an \(n\)-simplex of \(K(L,j)\) is a normalized \(j\)-cocycle on \(\Delta^n\) with coefficients in \(L\), with the usual pullbacks as structure maps. [Manin, rational models and Whitehead products](https://arxiv.org/html/2007.10632v3#S2) · [Čadek et al., simplicial Postnikov models](https://arxiv.org/pdf/1211.3093)

The homotopy fiber of \(q\) is connected and has finite homotopy groups through degree \(D-1\). For those degrees, the long exact sequence expresses each of its groups using the kernel of a rational isomorphism on the corresponding finitely generated homotopy groups and the cokernel in the next degree. In the top case \(\pi_D(B)=0\). Replace \(q\) by a fibration and truncate the fibers at their \((D-1)\)-st Postnikov section. This gives an intermediate space \(P\to B\) with fiber \(F\), together with a \(D\)-connected map \(Y\to P\) over \(B\). Indeed the map of fibers is an isomorphism on homotopy groups below \(D\) and is surjective in degree \(D\). The fiber \(F\) has finitely many components and only finitely many nonzero homotopy groups, each finite.

### Finite cohomology descends through a congruence quotient

For \(m\ge1\), define \(B_m=\prod_{2\le j<D}K(L_j/mL_j,j)\). Reduction \(r_m:B\to B_m\) is a surjective map of simplicial abelian groups. Given a residue cocycle on a simplex, choose an integral cochain lift. Its coboundary is divisible by \(m\). Dividing by \(m\) gives a closed cochain in positive degree, which is exact on the simplex. Subtract \(m\) times a primitive to get an integral cocycle lift. The kernel identifies with \(B\) by multiplication by \(m\), giving a Kan fibration. If \(m\mid n\), the square from \(r_n\) to \(r_m\) is the identity on the total space \(B\), and the induced map on the two identified fibers \(B\) is multiplication by \(n/m\).

Let \(C\) be a finite abelian coefficient group and \(N\) a positive degree bound. Multiplication by a sufficiently divisible positive integer on \(B\) induces zero on \(H^i(B;C)\) for \(0<i\le N\). For \(C=\mathbb F_p\), the pullback by multiplication by \(p^a\) is the \(p^a\)-fold convolution power of the identity in the cohomology Hopf algebra of \(B\). Write the identity as the sum of the convolution unit and the projection onto positive degrees. In characteristic \(p\) its \(p^a\)-fold convolution power is the unit plus the \(p^a\)-fold convolution power of this projection. The latter vanishes in degrees below \(p^a\), as each nonzero tensor factor uses positive degree. The Künneth identification over \(\mathbb F_p\) applies since the integral Eilenberg–Mac Lane factors have finite type. For a finite \(p\)-primary group, filter by powers of \(p\). Vanishing on each elementary abelian quotient gives the asserted vanishing after composing sufficiently many multiplication maps, by exactness of the coefficient sequences. The primary decomposition gives the statement for arbitrary \(C\).

Use the cohomological Serre spectral sequences of the fibrations \(r_m\), with maps given by pullback along the refinement squares. The base \(B_m\) is simply connected, so the \(E_2\) terms have constant coefficients. Each positive fiber-degree row vanishes in the filtered colimit because a refinement can kill its fiber coefficient group. The bottom row is the colimit of \(H^*(B_m;C)\). Filtered colimits of abelian groups are exact, and in each fixed total degree the first-quadrant filtrations on the abutments are finite. Passing to the colimit thus leaves only the bottom row. On the abutments all maps are the identity on \(H^*(B;C)\). The edge map gives
\[
\varinjlim_{m\mid n} H^i(B_m;C)\ \xrightarrow{\;\cong\;}\ H^i(B;C)
\]
in every degree \(i\). In particular, a class at any initial modulus that pulls back to zero over \(B\) vanishes after some refinement, and every class over \(B\) is pulled back from some finite modulus.

### A degreewise finite Kan fibration over a finite modulus

The fibration \(P\to B\) with fiber \(F\) is classified up to fiber homotopy by a map \(c:B\to B\mathrm{hAut}(F)\), where \(\mathrm{hAut}(F)\) is the monoid of homotopy self-equivalences. The classifying space is a connected \(D\)-type with finite homotopy groups. Here is a finite model argument for that assertion. A minimal Kan model of \(F\) has finitely many vertices, one per component. For a fixed boundary of an \(i\)-simplex, the distinct homotopy classes of fillings relative to its boundary are bounded by the size of \(\pi_i\) in that component. Minimality allows at most one simplex for each such class. Induction gives finitely many simplices in every degree. Its \(D\)-coskeleton is still Kan and is equivalent to \(F\), since it leaves homotopy through degree \(D-1\) unchanged and kills the higher groups, which were already zero. Using this degreewise finite and \(D\)-coskeletal model, the self-mapping Kan space is degreewise finite. A simplex of the mapping space is a map \(F\times\Delta^i\to F\), determined by finite data through degree \(D\). That mapping space is a \((D-1)\)-type because the target is a \((D-1)\)-type. Its union of components of homotopy equivalences is grouplike, so delooping shifts the homotopy groups by one and gives the asserted classifying \(D\)-type. [May, Classification of Fibrations](https://www.math.uchicago.edu/~may/BOOKS/Classifying.pdf)

The map \(c\) lifts to the simply connected cover of the classifying space since \(B\) is simply connected. Descend that lift through the finite Postnikov tower of the cover. Suppose its \((i-1)\)-st stage has descended to \(B_m\). The obstruction in \(H^{i+1}(B_m;\pi_i)\) to lifting one stage further pulls back to zero over \(B\). Refine the modulus to kill it by the cohomology isomorphism above. The resulting lift over \(B_m\), pulled back to \(B\), can differ from the given lift by a class of \(H^i(B;\pi_i)\). After identifying the previous stages by a homotopy, this is the usual action on lifts of the principal Postnikov fibration. Descend that difference class after a further refinement and correct the lift at the finite modulus. The coefficient groups are finite and the bases at every step are simply connected. The induction ends at degree \(D\), yielding a map \(c_m:B_m\to B\mathrm{hAut}(F)\) with \(c_m r_m\simeq c\).

The fibration classified by \(c_m\) has a total space with finitely many components and finite homotopy groups, by the long exact sequence with fiber \(F\) and base \(B_m\). Its minimal Kan model \(E_0\) is degreewise finite by the same boundary argument. Choose a simplicial representative \(E_0\to B_m\) of the projection. Replace it by the simplicial mapping-path fibration
\[
E=E_0\times_{B_m,\mathrm{ev}_0}B_m^{\Delta^1}
\xrightarrow{\ \mathrm{ev}_1\ } B_m .
\]
The evaluation map to the two endpoints is a Kan fibration and \(E_0\) is Kan, so this is a Kan fibration with the same homotopy type over \(B_m\). It is degreewise finite because an \(n\)-simplex of \(B_m^{\Delta^1}\) is specified by a map from the finite simplicial set \(\Delta^n\times\Delta^1\) to the degreewise finite \(B_m\).

The pullback \(Q=B\times_{B_m}E\) realizes the original \(P\to B\) up to fiber homotopy. There is a \(D\)-connected map \(\eta:Y\to Q\) whose projection is exactly \(q\). To make it simplicial and exact over \(B\), first represent the comparison by a simplicial map into the Kan complex \(Q\). Its projection to \(B\) is homotopic to \(q\). The map of simplicial mapping spaces induced by the fibration \(Q\to B\) is a Kan fibration. Lift a path from its projection to \(q\). The final representative has the form \((q,e)\) with \(e:Y\to E\) and \(pe=r_mq\) as strict simplicial maps. The data \(m\), the finite tables for \(E\) and \(E\to B_m\) through degree \(D\), and \(q,e\) are fixed once \(Y,D\) are fixed.

### The certificate and literal boundary values

A map into \(Q\) extending \(\eta f\) lifts through the \(D\)-connected comparison \(Y\to Q\) relative to \(S\). More explicitly, replace the comparison by its mapping-path fibration. Its homotopy fiber is \((D-1)\)-connected, so the obstruction for each relative cell of dimension at most \(D\) vanishes. Start with the point \(f(s)\) and its constant path at each \(s\in S\). Projection of the lifted map to \(Y\) then equals \(f\) exactly on \(S\). In the other direction any extension into \(Y\) composes with \(\eta\). A continuous extension into the realization of the Kan complex \(Q\) exists precisely when there is a simplicial map \(X\to Q\) extending the literal simplicial map \(\eta f\). Maps into Kan targets represent the required homotopy classes, and \(\mathrm{Map}(X,Q)\to\mathrm{Map}(S,Q)\) is a Kan fibration, so a homotopy of the restriction to \(\eta f\) lifts and makes the restriction exact. For a map given only in the unordered abstract simplicial-complex convention, barycentric subdivision induces a map of face posets. Its realization and the original map lie in the same carrier simplices, hence are homotopic, and homotopy extension gives the same relative extension answer. Subdividing once has constant-factor size in the fixed source dimension.

The certificate guesses one \(E\)-simplex for each simplex of \(X\), testing compatibility on faces and agreement with \(ef\) on \(S\). Its projection specifies residue cocycles in \(B_m\). A lift to the pullback \(Q\) is equivalent to choosing integral cocycles in \(B\) with these residues and with restriction \(qf\). For each cochain coordinate write \(c=\widetilde r+m z\), where \(\widetilde r\) is a fixed integer representative of its forced residue and \(z\) is an integer unknown. The cocycle conditions and the prescribed boundary values form an integral linear system in the \(z\)'s. Polynomial-time integer linear feasibility, for example by Smith or Hermite normal form, completes the verifier. It uses \(O(|X|)\) finite labels, and its integral matrix has polynomial size. [Kannan and Bachem, polynomial-time integer matrix normal forms](https://doi.org/10.1137/0208040)

## Hardness from a nonzero Whitehead pairing

### Coding an adjoint ring with Whitehead equations

Use two copies of \(G\) as the domain of \(\beta\). Quotient each copy by the radical in its own slot to obtain \(M,N\), and write \(\bar\beta:M\times N\to A\) for the resulting separately nondegenerate pairing. Define the unital adjoint ring
\[
R=\{(P,Q)\in\operatorname{End}_{\mathbb Z}(M)
\times\operatorname{End}_{\mathbb Z}(N)^{\mathrm{op}}
\mid \bar\beta(Pu,v)=\bar\beta(u,Qv)\text{ for all }u,v\}.
\]
Its product is \((P_aP_b,Q_bQ_a)\). The unit is nonzero because the nonzero pairing makes both \(M\) and \(N\) nonzero. The additive group of \(R\) is finitely generated as a subgroup of the product of the two finitely generated endomorphism groups.

Choose cyclic decompositions for \(M,N\) with generators \(e_i,f_j\), and fix lifts of these generators to the relevant copies of \(G\). To represent a ring variable \(a\), use variables \(x_i^a,y_j^a\) in those copies of \(G\) to represent \(P_a e_i,Q_a f_j\). For a finite-order generator \(e_i\) of order \(d_i\), impose \(d_i\beta(x_i^a,f_j)=0\) for all \(j\). For a finite-order generator \(f_j\) of order \(d'_j\), impose \(d'_j\beta(e_i,y_j^a)=0\) for all \(i\). In a \(\beta\)-expression, \(e_i,f_j\) denote the fixed lifts. Nondegeneracy makes these the precise cyclic order conditions. Thus the assignments define endomorphisms on the quotients. Then the equations
\[
\beta(x_i^a,f_j)=\beta(e_i,y_j^a)\qquad\text{for all }i,j
\]
are precisely adjointness. Every element of \(R\) has a representation of this form, by choosing lifts.

An adjoint pair is determined by its left component because \(N\) has zero radical. Addition and equality can therefore be tested by the left images paired against the \(f_j\)'s. To impose \(ab=c\), require
\[
\beta(x_i^b,y_j^a)=\beta(x_i^c,f_j)\qquad\text{for all }i,j.
\]
The left side evaluates \(\bar\beta(P_aP_b e_i,f_j)\) by adjointness, so the tests give equality of the left components. Ring constants have fixed representatives by lifting their finitely many generator images. Writing ring expressions with auxiliary variables for addition and multiplication reduces every fixed-constant system of equations over \(R\) to a finite system of integer sums of \(\beta\)-values. Each gate uses a bounded number of tests and fixed coefficients. [Manin, bilinear equations in the extension problem](https://arxiv.org/html/2007.10632v3#S7)

### A finite field when the pairing is torsion-valued

If \(\beta\) takes only torsion values, its values lie in the finite torsion subgroup \(A_{\mathrm{tors}}\) of the finitely generated group \(A\). Pairing an element of \(M\) against a finite generating list of \(N\) injects \(M\) into a finite power of \(A_{\mathrm{tors}}\), by nondegeneracy. The same argument applies to \(N\). Thus \(M,N\) and \(R\) are finite. The center \(C=Z(R)\) is defined by commutation with a fixed finite additive generating set of \(R\). Since \(C\) has a nonzero identity, a maximal ideal \(I\) of \(C\) has finite field quotient \(C/I\). Name fixed additive generators of \(I\). Congruence modulo \(I\) is the equation \(x-y=\sum_\ell t_\ell z_\ell\) with existentially quantified \(z_\ell\in C\) and the named generators \(t_\ell\). This is exact because \(I\) is an ideal and it is additively generated by the \(t_\ell\). Operations in the field quotient can now be expressed by equations in \(R\).

Over any field the equation \(x^2=x\) restricts \(x\) to \(0,1\). On those values \(xy\) is AND and \(1-x\) is NOT. Encode a 3-SAT instance by idempotence for each Boolean variable and one equation per clause setting the product of the three false-literal indicators to zero. Then fold operations into arithmetic gates, interpret the gates over \(R\), and use the Whitehead equation representation. Every interpreted gate has fixed size. The topological realization below is polynomial size for these bounded equation templates. Therefore ordinary extension is NP-hard, and the NP verifier above gives NP-completeness.

### Integer arithmetic when the pairing has a nontorsion value

A nontorsion value of the pairing forces \(M,N\) to have positive free rank, since a torsion argument would give a torsion value by bilinearity. The unit of \(R\) has infinite additive order. The center \(C=Z(R)\), defined by commutation with the fixed additive generators of \(R\), has finitely generated additive group and the same unit. The algebra \(C\otimes_{\mathbb Z}\mathbb Q\) is a nonzero finite-dimensional commutative unital algebra. Choose a maximal ideal there and let \(I\) be its contraction to \(C\). The quotient \(C/I\) identifies with a subring \(T\) of the number field \(K\) obtained by taking the corresponding algebra quotient. Its image spans \(K\) over \(\mathbb Q\). Every element of \(T\) is integral, since multiplication by that element is an endomorphism of the finite-rank free abelian group \(T\) and satisfies its monic characteristic polynomial. Thus \(T\) is an order in \(K\).

The quotient \(T\) is interpreted by equations over \(C\). For fixed additive generators \(t_1,\ldots,t_r\) of \(I\), the formula
\[
u\equiv v\pmod I
\quad\Longleftrightarrow\quad
\exists z_1,\ldots,z_r\in C,\qquad u-v=\sum_{\ell=1}^r t_\ell z_\ell
\]
defines equality of representatives in the quotient. One direction uses that \(I\) is an ideal and the other that integer multiples of \(1\) are available. Ring operations on representatives, followed by this equality test, interpret ring equations in \(T\).

Choose a positive integer \(d\) with \(d\mathcal O_K\subseteq T\), using the finite index of the order in the full ring of integers. The subset \(d\mathcal O_K\) is an ideal of \(T\). Its membership is again defined by an existential equation using fixed additive generators. Encode \(a\in\mathcal O_K\) by \(da\in d\mathcal O_K\). Addition remains ordinary addition, multiplication is the relation \(s_a s_b=d s_c\) for \(c=ab\), and the element \(1\) is represented by \(d\). These are exact because \(T\) embeds in the characteristic-zero field \(K\). Thus polynomial systems over \(\mathcal O_K\) are interpreted by finite systems over \(T\), and then over \(R\), using fixed constants. Coefficients in these fixed rings have fixed representatives whenever they occur in an interpreting formula.

Koymans and Pagano prove that the integers are Diophantine in the ring of integers of every number field. Use their formula to restrict each variable of an integer Diophantine system inside \(\mathcal O_K\). The Davis–Putnam–Robinson–Matiyasevich theorem reduces every computably enumerable set to integer Diophantine solvability. Composing these explicit interpretations gives a computable many-one reduction to Whitehead equation systems. [Koymans and Pagano, Theorem 1.2](https://arxiv.org/pdf/2412.01768#page=2) · [Matiyasevich, Diophantineness of enumerable sets](https://www.mathnet.ru/eng/dan35274)

### Realizing and recognizing ordinary extension

Take a wedge of \(k\)-spheres with one for every Whitehead-system unknown and a fixed marked subwedge for the constant representatives. Fix a based map on the marked subwedge sending its spheres to the prescribed homotopy classes in \(G\). The free sphere maps range over all of \(G\). Attach one \(D\)-cell for each equation along the corresponding sum of Whitehead products of the source sphere inclusions. Naturality identifies each attaching class after mapping to \(Y\) with the corresponding sum of \(\beta\)-values in \(A\). A cell fills exactly when this class vanishes. Since the target is simply connected, based and free nullhomotopy give the same test. Once the wedge map is chosen, the cell-filling choices are independent. The resulting ordinary extension instance is affirmative exactly when the starting equation system is affirmative.

For simplicial realization, take simplicial approximations to the attaching maps \(g:B'\to W\), where \(B'\) is a triangulated \((D-1)\)-sphere and \(W\) is the appropriate subwedge. Use the order complex of the two face posets with mixed comparisons \(\tau_W\le \sigma_{B'}\) when \(\tau_W\subseteq g(\sigma_{B'})\). This contains the subdivisions of \(W\) and \(B'\). The map fixing the target and taking \(\sigma_{B'}\) to \(g(\sigma_{B'})\) retracts to the target and its composite with inclusion is pointwise below the identity, so there is a homotopy relative to the target. Its restriction to the source sphere represents \(g\) because both maps are carried by the same image simplices. A mixed chain with least source face \(\sigma\) uses at most \(\dim\sigma+1\) target faces and at most \(D-\dim\sigma\) source faces, giving dimension at most \(D\). Cone off that subdivided source sphere. A map on the subdivided wedge extends over this gadget exactly when the original attaching class is nullhomotopic. Choose the initial sphere triangulation fine enough to have a simplicial representative of each pinned class. After subdividing the wedge for the gadgets, precompose these marked representatives with the simplicial last-vertex map of the fixed sphere triangulation. This leaves the prescribed homotopy classes unchanged and gives a fixed marking map into the original target \(Y\). All equation templates have bounded arity and fixed coefficients. The reduction is computable, and the bounded templates give polynomial size in the finite field reduction. [Čadek et al., Whitehead-product realization of Diophantine systems](https://arxiv.org/pdf/1302.2370#page=18)

For computable enumerability, replace \(Y\) by the Kan complex \(\mathrm{Ex}^{\infty}Y=\varinjlim_n\mathrm{Ex}^nY\). A continuous extension exists precisely when the prescribed simplicial map to this target has a simplicial extension, using the same mapping-space lifting argument as above. Since the source pair is finite, any such extension and its agreement with the prescribed map occur at a finite stage. Enumerate all maps into each \(\mathrm{Ex}^nY\) and test exact agreement there. The stages are effective and degreewise finite, as an \(i\)-simplex of \(\mathrm{Ex}^nY\) is a simplicial map \(\operatorname{sd}^n\Delta^i\to Y\). This recognizes ordinary extension. For deletion one also enumerates the finitely many eligible deletion sets up to budget and dovetails these recognizers.

For any fixed deletion budget \(b\ge0\), attach \(b+1\) copies of each equation gadget to the same wedge and give all copies fresh non-wedge vertices. Every \(D\)-simplex lies in only one gadget because the wedge has dimension \(k<D\). At most \(b\) deletions therefore leave an intact copy of each equation gadget. An extension over the remainder has wedge values satisfying every equation, and a solution to the equations fills all copies at zero cost. This preserves NP-hardness in the nonzero torsion branch and computably enumerable hardness in the nontorsion branch at each fixed budget.
-/

open scoped BigOperators

namespace TopSimplexDeletion

/-- A prime-field linear system has the same feasible subsystems as the corresponding
additive equations with a private slack for each row. -/
theorem exactSubset {Equation Variable HomotopyGroup : Type}
    [Fintype Variable] [AddCommGroup HomotopyGroup] (p : ℕ)
    (project : HomotopyGroup →+ ZMod p) (mark : HomotopyGroup) (hmark : project mark = 1)
    (coeff : Equation → Variable → ℤ) (rhs : Equation → ℤ) (kept : Set Equation) :
    (∃ labels : Variable → HomotopyGroup, ∃ slack : Equation → HomotopyGroup,
      ∀ e ∈ kept, (∑ j, coeff e j • labels j) = rhs e • mark + (p : ℤ) • slack e) ↔
    (∃ labels : Variable → ZMod p,
      ∀ e ∈ kept, (∑ j, (coeff e j : ZMod p) * labels j) = (rhs e : ZMod p)) := by
  classical
  constructor
  · rintro ⟨labels, slack, h⟩
    refine ⟨fun j => project (labels j), fun e he => ?_⟩
    simpa [map_sum, map_zsmul, zsmul_eq_mul, hmark] using congrArg project (h e he)
  · rintro ⟨labels, h⟩
    choose lift hlift using fun j => ZMod.intCast_surjective (labels j)
    have divisible (e : Equation) (he : e ∈ kept) :
        (p : ℤ) ∣ ((∑ j, coeff e j * lift j) - rhs e) := by
      apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp
      push_cast
      simp_rw [hlift]
      exact sub_eq_zero.mpr (h e he)
    let slack (e : Equation) : ℤ := if he : e ∈ kept then (divisible e he).choose else 0
    refine ⟨fun j => lift j • mark, fun e => slack e • mark, fun e he => ?_⟩
    have hslack : (∑ j, coeff e j * lift j) - rhs e = (p : ℤ) * slack e := by
      simpa [slack, he] using (divisible e he).choose_spec
    have heq : (∑ j, coeff e j * lift j) = rhs e + (p : ℤ) * slack e :=
      (sub_eq_iff_eq_add.mp hslack).trans (add_comm _ _)
    let evaluate : ℤ →+ HomotopyGroup :=
      { toFun := fun q => q • mark
        map_zero' := zero_smul ℤ mark
        map_add' := fun a b => add_smul a b mark }
    have lifted := congrArg evaluate heq
    simp only [map_sum, map_add] at lifted
    change (∑ j, (coeff e j * lift j) • mark) =
      rhs e • mark + ((p : ℤ) * slack e) • mark at lifted
    simpa only [mul_smul] using lifted

end TopSimplexDeletion
