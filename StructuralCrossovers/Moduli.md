# Low-genus curves on smooth hypersurfaces of fixed degree and dimension

These three informal deductions assume the manuscript results cited below. The common input is [Smooth hypersurfaces preserving all points, Theorem 1](../SmoothHypersurfacesPreserveAllPointsAndHaveUndecidableSolubility/Proof.md), including its external height hypothesis. We use the following form. For a fixed finitely generated field $F$ of characteristic zero, a projective support $W$ over $\mathbb Q$ can be included in a smooth hypersurface $H$ over $\mathbb Q$ so that

* $H(F)=W(F)$, also over each intermediate field,
* every geometric integral curve of geometric genus at most a prescribed $g$ in $H$ lies in $W$.

For bounded ambient dimension and equation degrees of the supports we may fix a common output dimension and sufficiently large common degree, with a computable construction nonuniform in these bounds. We take the degree large enough for ample canonical bundle. The products below use the embedding device of [Lines on complete intersections, proof of Theorem A](../LinesOnCompleteIntersections/Proof.md). We recover reduced loci only.

## 1. Universal isomorphism on the swept locus

For each fixed $g\ge0$, there is a computable sequence of smooth hypersurfaces over $\mathbb Q$ of one dimension and degree such that the following two tests on indices give the same universal computably enumerable equivalence relation over **every** characteristic-zero field.

* Ordinary isomorphism of the reduced schemes of lines.
* Ordinary isomorphism of the reduced loci swept by geometric curves of genus at most $g$.

The swept loci are smooth and connected. The geometric lines are pairwise disjoint. All rational points of the hypersurfaces lie on rational lines.

**Proof.** Use the [ordinary isomorphism theorem, Sections 1 and 5](../ManinGanzOrdinaryIsomorphism/Ordinary.md) for a universal computably enumerable equivalence relation. Write $V_i$ for its smooth geometrically integral fibres. They belong to one projective family of finite type, so their embeddings and equation degrees can be bounded uniformly. Indeed take a relative projective embedding and finitely many homogeneous ideal generators on each of finitely many affine base charts. Their specializations are effective after fixing the family constants, as in the cited construction.

Use $F=\mathbb Q$ and prescribe $W_i=V_i\times\mathbb P^1$ embedded by bidegree $(2,1)$. These embeddings still have bounded format by applying the same argument to the product family. All lines belong to $W_i$. Projection degrees on a line satisfy $2a+b=1$, so exactly the fibres occur. Their parameter map is a closed immersion, since in Plücker coordinates the two spanning vectors occupy disjoint blocks and their minors give the fourth Veronese coordinates of the base, with repetitions. Thus the reduced line scheme is $V_i$. The swept locus is $W_i$ since the fibres cover it. This also gives the assertion about rational points.

It remains to cancel the extra projective line for **unpolarized** isomorphisms. Each $V_i$ is birational to a product of K3 surfaces and an elliptic curve, so has a nonzero regular top form over an algebraic closure by birational invariance. Given an isomorphism of the products, compose with projection to $V_j$. This is a smooth surjection. Pull back a nonzero top form of $V_j$ geometrically. Every global differential form on $V_i\times\mathbb P^1$ comes from $V_i$ by the product splitting and the absence of regular one-forms on the line. Therefore the vertical tangent is killed by the differential of the composite wherever the target form is nonzero, since the differential is surjective there. By density this holds everywhere. In characteristic zero each fibre maps constantly. Evaluating at a fixed rational section gives the factorization over the original field, with equality checkable geometrically. Applying the same argument to the inverse gives inverse base isomorphisms. This proves both reductions. $\square$

## 2. Exact finite levels of the difference hierarchy

Fix $r\ge1$. For some fixed dimension and degree, the following problem on smooth rational hypersurface equations is complete under computable many-one reductions for the $r$-computably enumerable sets. Among degrees $1,\ldots,r$, do an odd number occur as degrees of embedded rational normal curves defined and split over $\mathbb Q$ on the hypersurface? Hardness holds even with a supplied split rational normal curve of degree $r+1$ and with all rational points covered by split rational normal curves of degree at most $r+1$.

Here an $r$-computably enumerable set has a computable binary approximation starting at zero and changing at most $r$ times on each input.

**Proof.** For each degree enumerate rational full-rank linear embeddings of the standard Veronese curve and check the defining equation by substitution. Toggling parity once for the first success in each degree gives the upper bound.

For any such approximation and input $x$, the $r$ predicates “at least $j$ changes occur on $x$” are uniformly computably enumerable. Reduce them to rational point existence on smooth hypersurfaces $B_j$ of a single fixed format using [Theorem 2 of the common input](../SmoothHypersurfacesPreserveAllPointsAndHaveUndecidableSolubility/Proof.md), which uses additional arithmetic results. In disjoint projective coordinate blocks place

$$
B_j\times\mathbb P^1\quad\text{by bidegree }(r+1,j),\qquad 1\le j\le r,
$$

and one standard rational normal curve of degree $r+1$. The disjoint union has bounded format by the finite product constructions in fixed projective families. Apply the common input with genus bound zero and $F=\mathbb Q$.

Every tested curve belongs to one block by irreducibility. In a product block its degree is $(r+1)a+jb$ for projection degrees $a,b$. A degree at most $r$ forces $a=0$. The embedded curve is then the entire fibre, so $b=1$ and its degree is exactly $j$. A split rational fibre supplies a rational point of $B_j$ by projection, and every rational base point supplies that fibre. The last block contributes no tested degree. Thus the observed parity is exactly the final bit of the approximation. The common input guarantees coverage of every rational point, and the last block provides the promised curve independently of all answers. $\square$

## 3. Local agreement of stable maps and globally independent motivic differences

Fix $g\ge0$. There are pairs of smooth hypersurfaces $H_i,H'_i$ over $\mathbb Q$, all of the same dimension and degree, with the following properties.

1. Over each completion the functors of positive-degree stable maps of connected curves of arithmetic genus at most $g$ agree up to equivalence on reduced finite-type bases, for every number of markings. Here one takes **all** positive degrees together, forgetting the degree label.
2. Write $S_i,S'_i$ for the reduced loci swept by geometric curves of genus at most $g$. Then $z_i=[S_i]-[S'_i]$ in the Grothendieck ring of varieties satisfy $z_i^2=\mathbb L z_i=0$, yet all squarefree monomials in the $z_i$ are integrally independent even modulo $\mathbb L=[\mathbb A^1]$. The two swept loci in each pair are not stably birational over $\mathbb Q$.

**Proof.** Take the surfaces $X_i,Y_i$ over $\mathbb Q$ from [Local isomorphism and global determinants, Sections 1–3](../EveryNumberFieldHasLocallyInvisibleMotivicNilpotentsOfAllOrders/Proof.md). They are pairwise locally isomorphic within each pair. Their differences $x_i$ have precisely the stated ring properties. They are products of genus-one curves with degree-five divisors, giving embeddings by complete linear systems in $\mathbb P^4$ by Riemann–Roch. These embeddings have one Hilbert polynomial, so the products with a projective line in the Segre embedding have bounded equation degrees by the finite-type Hilbert scheme and its universal family.

Apply the common input with $F=\mathbb Q$ to $X_i\times\mathbb P^1$ and $Y_i\times\mathbb P^1$. Again these are exactly the swept loci by the covering fibres. Every nonconstant component of a geometric stable map as stated has image in the swept locus. Indeed the genus of the normalization of that component is at most the arithmetic genus of the source by the nodal genus formula, and the genus of the normalized image is no larger by Riemann–Hurwitz. Contracted components also land there by connectedness and positive total degree. The confinement assertion holds over algebraically closed extensions as well, by descent of any contrary curve and its normalization data to a finitely generated field and embedding into the complex numbers.

For a family over a reduced finite-type base the total nodal curve is reduced by flatness and geometric reducedness of fibres. Hence the map factors uniquely through the closed swept locus, since the defining ideal vanishes at every geometric point. Conversely composing with that inclusion preserves stability and nonconstancy. These operations commute with base change among the stated bases and preserve arrows. Local isomorphisms of the surfaces now give the claimed equivalences. This argument makes no assertion about nonreduced deformation bases or equality of polarizations.

Finally $z_i=(1+\mathbb L)x_i=x_i$. Independence and the annihilations follow, and stable birationality would contradict nonvanishing modulo $\mathbb L$ for these smooth projective varieties. In particular the sum of any $m$ distinct differences has nilpotence index exactly $m+1$, since its $m$th power is $m!$ times their product. $\square$
