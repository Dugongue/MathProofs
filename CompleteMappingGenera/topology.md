# Profinite twins in dimension six

**Review status.** The smooth transfer is proposed for review, particularly the adelic comparison and surgery steps. The finite-complex argument below is independent of those steps.

## A transfer theorem

Let $F_i$ be finitely many nonzero symmetric trilinear forms on rational vector spaces of the same dimension $n$. Assume they are similar over every finite completion of the rationals. Then there are closed, simply connected, **stably parallelizable smooth six-manifolds** $X_i$ with free integral homology, $b_2=n$, $b_3=0$ and rational cup cubics similar to $F_i$, such that

* their homotopy $p$-completions are equivalent for every prime $p$,
* the derived mapping spaces $\operatorname{Map}(X_i,T)$ agree up to equivalence for every space $T$ with finitely many components and finitely many nonzero homotopy groups, all finite,
* a continuous map of nonzero degree between two members requires rational similarity of the respective forms.

In particular, applying the theorem to the distinct classes of Theorem A gives $n^{(1/4+o(1))n}$ pairwise domination-incomparable manifolds indistinguishable by **all** these finite homotopy tests, including weighted and unweighted counts. The asymptotic is along the dimensions of Theorem A. This assertion concerns maps **from** the manifolds. Finite Postnikov reconstruction theorems with finite homotopy types as targets do not imply reconstruction here.

We give the arithmetic assembly argument explicitly because agreement of rationalized local cohomology rings by itself says nothing about integral completions of arbitrarily chosen realizations.

## Realizing the input

Choose a common positive integer multiple of the forms with integral entries divisible by six. For each resulting diagonal cubic, express it as a sum of terms $6abc$ with $a,b,c$ integral linear forms. Start with an oriented connected sum of one $(S^2)^3$ per term and $n$ copies of $S^2\times S^4$. On degree-two cohomology retain the graph of the linear forms on the last $n$ coordinates. To do so, perform framed surgery on disjoint embedded two-spheres representing a basis of the annihilator of that graph in integral homology. This annihilator is primitive by the graph description. Hurewicz and general position give the spheres. Their oriented rank-four normal bundles are trivial by stable triviality, and the stable framing extends across the handles since $\pi_2(SO)=0$.

The surgery trace has handles of index three from the original side and four from the new side. Consequently the degree-two classes on the new boundary identify with the graph, and the triple evaluations are preserved by bordism. The second homology is free of rank $n$, simple connectivity persists by codimension, and each surgery lowers the Euler characteristic by two. Thus $b_3=0$, and duality and universal coefficients give free homology. Call the results $M_i$ and fix $M=M_1$. The rational cohomology algebra is prescribed by the cubic since the pairing in degrees two and four is perfect. These manifolds are formal by Miller's formality theorem.

## Assembly over the finite adeles

Write $R=\prod_p\mathbb Z_p$ and $D=R\otimes\mathbb Q$. Write $\widehat M=\prod_p M^\wedge_p$, and use subscript $0$ for rationalization. We need a map
$$
 (M_i)_0 \longrightarrow (\widehat M)_0
$$
inducing isomorphisms on homotopy after extending the source groups from $\mathbb Q$ to $D$, using the natural $D$-module structure on the target groups.

First the cohomology algebras are isomorphic over $D$. Indeed the similarity scheme is a torsor for the similarity group. Away from finitely many primes it spreads out to a smooth torsor, with smooth identity component having geometrically connected fibres and finite étale component quotient. These assertions follow by spreading out the group, its geometric components over a finite splitting field, and the torsor identity, then shrinking the base. A local point gives a section of the component quotient over $\mathbb Z_p$ by properness. Its fibre has a residue-field point by Lang's theorem and hence an integral point by smoothness. Thus the local similarities may be chosen integral and invertible almost everywhere. Extend to the degree-four dual spaces using the top scalar and the perfect pairing.

Here are details of the rational homotopy comparison used to pass from this algebra isomorphism to the required map. They also explain why no unrestricted product of rationalizations is used.

For a simply connected finite complex $Y$, use a reduced free simplicial group $G$ modelling its loop space, with finitely many generators in each degree. Such a model can be built inductively by adjoining free simplicial generators in degree $j$ to hit generators on $\pi_j$ and in degree $j+1$ to kill generators of the kernel, using Moore cycle representatives and their chosen fillings in a loop group of $Y$. Each finite step has finitely generated homotopy groups because the classifying space of the partial free model is of finite CW type in each dimension (a free simplicial cell gives a classifying-space cell one degree higher). This construction starts in degree one. Put $G_c=G/\Gamma_{c+1}G$, and let $L_c$ be its degreewise rational Malcev Lie algebra. Write $L=\lim_c L_c$.

1. By Curtis connectivity, $G\to G_c$ is an isomorphism on homotopy in a range tending to infinity. Degreewise completion of $G_c$ at $p$ gives homotopy groups $\pi_j(G_c)\otimes\mathbb Z_p$. To see this, use its central series with free abelian layers of finite rank in each simplicial degree. Completion preserves these extensions by the basic commutator coordinates of free nilpotent groups (replace each integer coordinate by a $p$-adic integer). The abelian case follows by normalization and flatness, then the homotopy exact sequence proves the assertion inductively. The same proof with rational coordinates gives $\pi_j(\exp L_c)=\pi_j(G_c)\otimes\mathbb Q$.
2. The classifying space of $\lim_c\prod_p(G_c)^\wedge_p$, with completion here taken degreewise, models $\widehat Y$. Indeed each prime factor receives the map from $Y$ inducing the usual completion on all homotopy groups, hence models its completion by the simply connected finite-type completion theorem. The towers have surjective bonding maps and eventually constant homotopy groups in each degree, so there is no derived limit term.
3. Degreewise Malcev coordinates give a map from this product tower into $\exp(L_c\otimes D)$ at each stage. For fixed degree and class the coordinate changes are rational polynomials with bounded denominators, so integral tuples really do land in $D$. On homotopy this is scalar extension from $R$ to $D$, by the central series argument above, or by projection to every $\mathbb Q_p$. The target limit has rational homotopy groups and is connected as a simplicial group. Consequently
$$
 (\widehat Y)_0 \simeq B\exp\bigl(\lim_c(L_c\otimes D)\bigr).
$$
4. By Quillen's rational homotopy comparison, the normalized Lie algebra $NL$ models $Y$ over $\mathbb Q$. The normalized Lie algebra of the last limit receives the natural quasi-isomorphism from $(NL)\otimes D$, since in each homotopy degree the tower stabilizes. Here normalization uses the shuffle bracket. To verify that this normalized limit really models the space in the display, let $E=\lim_c(L_c\otimes D)$ and take a free connected simplicial group resolution $H\to\exp E$. Its map into each nilpotent stage extends by the universal property of rational Malcev completion, giving a map of simplicial Lie algebras from the completed Malcev Lie algebra of $H$ to $E$. The former models $B\exp E$ after normalization. The map induces an isomorphism on homotopy by Quillen's comparison (Part I, Proposition 3.2 and Theorem 3.4). Indeed exponentiation identifies the homotopy groups on the Lie and group sides, and the composite from $H$ is the chosen resolution, whose target already has rational homotopy groups. This argument avoids any finite-dimensionality requirement over $\mathbb Q$ on $D$.

By formality, $NL$ for each manifold is linked by rational quasi-isomorphisms to Quillen's free differential graded Lie construction on its reduced homology coalgebra, with differential from the reduced diagonal. These constructions commute with extension of scalars, including over $D$ because each vector space is extended from a field. The cohomology isomorphism above therefore yields a zigzag of Lie quasi-isomorphisms over $D$. Precompose with scalar extension from the rational model of $M_i$, then forget to rational Lie algebras. Quillen's equivalence gives the desired map with the asserted homotopy action.

## Finiteness and smooth realization

Let $P$ be the homotopy pullback of that map and $\widehat M\to(\widehat M)_0$. In each degree $j\ge2$, modulo the finite torsion of $\pi_j M$, the difference map on homotopy has the form
$$
 \mathbb Q^b\oplus R^b\longrightarrow D^b,\qquad (x,y)\longmapsto Ux-y,\quad U\in GL_b(D).
$$
It is surjective by density of the rationals in the finite adeles. The kernel projects onto the lattice $\mathbb Q^b\cap U^{-1}R^b$, whose completion is $U^{-1}R^b$ by the same density and whose rational span is full by clearing denominators. Restoring the finite torsion adds precisely that torsion to the kernel. The exact sequence now gives simple connectivity, finitely generated homotopy groups, rationalization $(M_i)_0$ and completions $M^\wedge_p$ for $P$. In particular its integral homology is finitely generated degreewise and agrees abstractly with that of $M$ by finite-coefficient comparison. Its fundamental generator gives integral duality since the pairings are perfect modulo every prime.

There is a finite six-dimensional model. Take a finite simply connected five-skeleton in a finite-type CW model, and attach six-cells along representatives of a basis of the relative sixth homology, free by the exact sequence. Relative Hurewicz supplies the maps of pairs. The resulting map is a homology equivalence between simply connected spaces.

The stable Hurewicz image in $H_6(P;\mathbb Z)$ contains a generator. Indeed the map $P\to M^\wedge_p$ and the completion map of $M$ are mod-$p$ equivalences, hence induce equivalences of their $p$-completed suspension spectra. The stable fundamental class of the framed $M$ therefore gives a lift of a $p$-adic unit times the generator for each prime. For finite complexes stable stems in each degree are finitely generated and completion tensors them with $\mathbb Z_p$. Thus the integral image has index one.

By Pontryagin–Thom this gives a degree-one map from a framed smooth six-manifold to $P$, i.e. a degree-one normal map with trivial stable target bundle (the stable collapse of degree one exhibits the trivial Spivak reduction). Simply connected smooth surgery has sole obstruction in $L_6(\mathbb Z)=\mathbb Z/2$. If needed add the constant map from the framed Kervaire-invariant-one manifold $S^3\times S^3$ with product Lie framing. This changes the Arf obstruction by one and preserves degree. Surgery now gives a homotopy equivalence from a stably parallelizable smooth manifold $X_i$. The framing persists because the normal bordism uses the fixed trivial bundle.

For a simply connected finite source, mapping into a simply connected finite Postnikov target splits over the primes by its primary decomposition and the universal property of completion. For a connected target with finite fundamental group, take the homotopy quotient of the mapping space into its universal cover by the deck group, since every map lifts. The comparisons for the cover are natural, hence equivariant. Disconnected targets are handled componentwise. Finally nonzero degree forces an injection on rational cohomology by duality, hence an isomorphism by the common Betti numbers, proving the asserted incomparability.

## An elementary six-complex variant

There is also a direct construction without surgery or adelic homotopy models. Choose lattices for the forms by transporting a fixed lattice along the local similarities at each prime, using the original lattice almost everywhere as above. The local lattices glue by intersection, by the same density argument. Take primitive integral representatives of the resulting rational lines of cubics. Local lattice isomorphisms then identify the primitive generators up to units.

Let $K=(\mathbb{C}P^\infty)^n$ with its product cells and $B=K^{(4)}$. There are natural identifications
$$
 H_6(K;\mathbb Z)=H_6(K,B;\mathbb Z)=\pi_6(K,B)=\pi_5(B)
$$
by relative Hurewicz and the homotopy sequence. Attach one six-cell to $B$ along the element dual to the prescribed triple evaluations in the monomial basis. The extension to $K$ shows that these are exactly the cup evaluations. For a local lattice change, approximate its matrix modulo increasing powers of $p$ by integer matrices inducing cellular self-maps of $K$. Their restrictions to $B$ admit a convergent subsequence in $[B,B^\wedge_p]$ by the inverse limit of finite Postnikov approximations with finite homotopy groups (the finite mapping sets have vanishing derived limit obstruction). On $\pi_5$ the limit carries the first attaching vector to a unit times the second by the displayed natural identifications. It therefore extends to the completed target complex. This map is invertible on mod-$p$ cohomology in degrees two and four by construction, and in degree six by primitivity and triple products. Thus the completions agree. Distinct rational similarity classes again preclude maps nonzero on top homology, since a possibly singular degree-two pullback would put a nonzero vector in the radical of the target cubic **when the cubics are concise**, as in Theorem A. This last nonzero-degree assertion for complexes requires concision.

## Exact size of the profinite fibre

For the degree-three forms in Theorem A, fix the tuple of homotopy completions just constructed. Among **all simply connected closed smooth six-manifolds** with that tuple, the number of rational homotopy types is exactly $C(q)$, even without requiring the competing manifolds to be stably parallelizable.

Indeed each completion determines the cohomology ring over $\mathbb Z_p$ by passage to the inverse limit of the rings with coefficients modulo $p^a$. Thus any competitor has the same Betti numbers and a rational cubic similar to the prescribed one over every $\mathbb Q_p$. The real condition is automatic here. The cubic is geometrically diagonal with nonzero coefficients by nonemptiness of the similarity scheme over a completion and hence over the algebraic closure. Its Hessian determinant over that closure is a nonzero scalar times the product of the independent diagonal coordinates. The resulting Galois set of hyperplanes is locally isomorphic at every finite place to that of the trace cubic. In a common finite splitting field the permutation characters therefore agree by Chebotarev. Complex conjugation fixes every hyperplane for the totally real trace algebra, so it does so for the competitor. In real coordinates cutting out these hyperplanes the competitor is diagonal, and every nonzero real coefficient is a cube. This proves real similarity.

Theorem A now gives at most $C(q)$ rational similarity classes. Each determines the rational cohomology algebra by duality and hence the rational homotopy type by formality. The transfer theorem realizes all of them in the same fibre.

## Background references

* E. B. Curtis, [Simplicial homotopy theory](https://math.mit.edu/~hrm/palestine/curtis-simplicial-homotopy.pdf), §7.
* D. Quillen, [Rational homotopy theory](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/quillen-rational.pdf), especially Part I, §§3–4 and Appendix A.
* D. Sullivan, [Geometric topology, Part I](https://people.math.rochester.edu/faculty/doug/otherpapers/sullivan-gtop.pdf), Chapter 3 on arithmetic squares and adele types.
* A. K. Bousfield and D. M. Kan, *Homotopy Limits, Completions and Localizations*, Lecture Notes in Mathematics 304, Chapter VI.
* T. J. Miller, *On the formality of $(k-1)$-connected compact manifolds of dimension less than or equal to $4k-2$*, Illinois J. Math. 23 (1979), 253–258.
* C. T. C. Wall, *Surgery on Compact Manifolds*, Chapters 1–5, and M. A. Kervaire and J. W. Milnor, *Groups of homotopy spheres I*, §4 on the framed surgery obstruction.
