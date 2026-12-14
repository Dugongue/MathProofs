# Entire Brill–Noether loci and their morphisms

## 1. Generalized Brill–Noether universality

Fix a smooth connected polarized complex projective surface $(S,A)$. Choose a line bundle $L$ of least positive $A$-degree $h$, meaning a positive generator of the degree subgroup. The class $L$ can be fixed once for the surface.

**Theorem.** Every finite diagram of projective complex schemes, including specified closed relations on finite products, can be realized simultaneously as follows.

* There is one slope-stable bundle $G$ on $S$ with determinant $L$. The objects, graph schemes, relations and finite limits in [the simultaneous theorem](Diagrams.md) occur as **entire** generalized Brill–Noether loci
$$
 \mathcal B_d=\{R\in M_d\mid\operatorname{Hom}_S(G,R)\ne0\}
$$
with their determinantal scheme structures in the projective moduli spaces $M_d$ of semistable sheaves of the indicated Hilbert polynomials. Each is also an entire ordinary Quot scheme of $G$.
* Every target on these loci is a slope-stable vector bundle of determinant $L$. The Hom space has dimension exactly one and every nonzero map is surjective. A flag projection between any two loci is read from the intrinsic determinantal incidence $\operatorname{Hom}(R_1,R_2)\ne0$, with no chosen maps from $G$ needed to define this incidence. On it all nonzero maps are surjective and unique up to scalar.
* In particular for a diagram indexed by a finite poset there is one locus per object, and **every structure map is itself given by a full Hom incidence**. For general diagrams use graph loci and the inverses of graph isomorphisms. This method permits parallel arrows and self-maps.
* The same statements hold relatively with a varying source bundle over any affine complex base and finitely presented projective input. They persist under arbitrary base change. A separate trivial-determinant version uses Gieseker stability with four fixed slope factors.

Here a locus with its full scheme structure may be nonreduced everywhere. Knowing the dimensions of all the Hom spaces on closed points would not, by itself, prove the theorem.

### Proof

Use [Diagrams.md](Diagrams.md), [Quot.md](Quot.md) and [Slope.md](Slope.md). They produce the matrices of size $n$ and the single bundle $G$ of rank $g=3n+2$. Put $R_d=P_G-dP$ with $P=P_B+P_{\mathcal O_S}$ as in those files, and write $r_d=g-3d$. A label $d$ measures the coefficient rank in the **kernel**. The target polynomial is $R_d$. Every semistable sheaf in $M_d$ is torsion-free by purity and has degree $h$ by its Hilbert polynomial. Gieseker semistability implies slope semistability. A smaller positive rank $a$ cannot have degree $a h/r_d$ because degrees are multiples of $h$. Thus all targets in the ambient moduli are stable. We use the usual projective moduli and stable scalar gerbe of [Simpson, Part I](https://www.numdam.org/articles/10.1007/BF02698887/) and Huybrechts–Lehn, *The Geometry of Moduli Spaces of Sheaves*, §§4.3–4.6. Universal sheaves exist étale locally and differ by base line twists. This suffices even when $h$ is not relatively prime to $r_d$.

Over such a chart, the derived pushforward of $G^\vee\otimes\mathcal R$ for the universal target has locally a finite locally free model $C^0\to C^1\to C^2$ compatible with base change. Indeed the family is flat, the projection is smooth projective of relative dimension two, and one can first work over the finite-type matrix base and then pull back. Equivalently apply perfect pushforward and cancel split terms outside the fibre amplitude. Define the locus by the size-$\operatorname{rk}C^0$ minors of the first differential. The ideal is independent of presentation: locally split off unit entries in differentials, reducing over a local ring to minimal complexes, which are isomorphic for quasi-isomorphic perfect complexes by reduction to the residue field and Nakayama. Adding split two-term identity complexes preserves the ideal. Base line twists preserve it too, so it descends.

By [Slope.md](Slope.md) every nonzero map at a geometric point surjects and spans its Hom space. In particular the target is locally free there. Near each point of the locus split off an invertible minor of size $\operatorname{rk}C^0-1$. After cancellation the first differential has source a line, and its entries generate the determinantal ideal. On the resulting closed scheme the Hom kernel is a line compatible with arbitrary further pullback. Evaluation from $G$ tensored with this line surjects onto the universal family by the fibre criterion. Twist the target by the inverse line. This produces a canonical quotient of $G$ which is unchanged by base line twists, so the local maps to Quot descend.

Conversely on any test scheme a family of quotients gives a fibrewise nonzero map to the universal family up to base twist. In the cancelled complex its coordinate trivializes the initial line up to that twist. Hence every entry of the first differential vanishes on the test scheme. The resulting map factors through $\mathcal B_d$ and evaluation recovers the quotient. This proves the isomorphism of schemes, including when the polynomial permits other determinants in $M_d$. In the trivial-determinant construction use instead [StableSource.md](StableSource.md), which proves the identical conditions on all maps and all geometric points.

Now work on $\mathcal B_{d_1}\times\mathcal B_{d_2}$ over the common base, using the universal quotients $q_i:G\to Q_i$ with kernels $F_i$. Precomposition by $q_1$ injects $\operatorname{Hom}(Q_1,Q_2)$ into $\operatorname{Hom}(G,Q_2)$ on each fibre. The latter is a line spanned by $q_2$. The corresponding relative Hom sheaf is trivial with generator $q_2$ universally: the section spans a direct summand in degree zero and the differential on a complement is fibrewise injective, hence locally split injective. Thus fibrewise nonzero maps $Q_1\to Q_2$ locally normalize uniquely to maps whose composites with $q_1$ are $q_2$. They exist exactly when $F_1\subset F_2$. The same cancelled-column calculation for the two quotient bundles shows that local existence of a fibrewise nonzero map represents the determinantal condition even over nilpotents. This identifies the **whole incidence scheme** with the flag scheme. Normalized maps compose by uniqueness. For a flag projection the graph runs from the larger kernel label to the smaller, while the quotient map between the two corresponding target bundles runs from the smaller kernel to the larger. This accounts for the order of the two Hom arguments.

## 2. Smooth ambient moduli and arbitrarily negative expected dimension

Specialize to $S=\mathbf P^2$, $A=L=\mathcal O(1)$. Every nonempty ambient $M_d$ is smooth and fine. The determinant of derived restriction of a universal sheaf to a fixed point has scalar weight $r_d$. The ratio of determinants of cohomology after and before twisting by $A$ has weight $1+r_d(\chi(\mathcal O(1))-\chi(\mathcal O))$. Thus a line of weight one exists on the stable gerbe and untwisting gives descent. Smoothness follows from $\operatorname{Ext}^2(R,R)=0$ by Serre duality and slope stability since $K=-3A$. The dimension is $1-\chi(R,R)$, with $\chi(U,V)$ the alternating Ext sum. For background see [Coskun, Huizenga and Nuer, survey](https://bpb-us-e1.wpmucdn.com/sites.psu.edu/dist/1/167257/files/2023/06/SurveyBNnewstead.pdf).

For a fixed finite diagram we can require $0<d<n$ at every chosen label by including a dummy active line variable of ambient dimension one and an inactive anchor. Now $r=r_d<g$ and $\operatorname{Ext}^2(G,R)=0$ throughout $M_d$, since $\mu(R)> \mu(G(-3))$. Thus the Hom condition comes from a two-term complex. The ordinary expected codimension for a one-dimensional kernel is $1-\chi(G,R)$ once $\chi(G,R)\le0$. The expected dimension is
$$
 \chi(G,R)-\chi(R,R).
$$
Increase the number $N$ of points in [the construction of $J$](Slope.md), keeping $n,d,B$ and all incidence data fixed. Both $c_2(G)$ and $c_2(R)$ equal $N$ plus constants independent of $N$. Riemann–Roch gives
$$
 \chi(G,R)=-(g+r)N+O(1),\qquad
 \chi(R,R)=-2rN+O(1).
$$
Hence the expected dimension is $-3dN+O(1)$. It tends to minus infinity simultaneously for all these labels, while the schemes and their incidence maps remain exactly as prescribed. This is the expected dimension of the **Hom condition** inside smooth moduli. The ambient moduli spaces themselves have growing positive dimension.

In particular arbitrary projective schemes occur as entire determinantal loci of this kind on the projective plane with no point admitting a second independent map. No generality of the testing bundle $G$ is asserted. It is constructed specifically for the diagram.

## 3. A small family with every collision order

This example avoids the large matrix sizes in the general diagram proof. Over the affine coefficient space of monic degree-$q$ polynomials, $q\ge2$, write
$$
 f(z)=z^q+a_{q-1}z^{q-1}+\cdots+a_0.
$$
Take $T=0$ and $D(v_0,\ldots,v_{q-1})=(v_1,\ldots,v_{q-1},-\sum a_i v_i)$. An invariant line has a scalar $z$ for the action of $D$. Its first coordinate never vanishes on a geometric fibre since $v_{i+1}=zv_i$ would force the zero vector. Thus over every test scheme the first coordinate trivializes the line, giving the unique vector $(1,z,\ldots,z^{q-1})$. The last equation is exactly $f(z)=0$, with no reduction. Hence the universal root scheme is the whole relative Quot and Hom locus with source rank $3q+2$ and target rank $3q-1$.

On $\mathbf P^2$ take both determinants equal to $\mathcal O(1)$. For $q=2$ and $f=z^2$ the full Hom locus for a source of rank eight against targets of rank five is a single double point. More generally restricting to $f=z^q-u$ gives the length-$q$ collision at zero. Over the full complement of the discriminant the roots have symmetric monodromy: choose distinct ordered real roots and exchange adjacent ones along opposite semicircles, then pass to coefficients. These loops give all adjacent transpositions. Thus arbitrary collision order and full permutation monodromy occur with both surface and target moduli space fixed for each $q$, solely by varying the testing bundle.
