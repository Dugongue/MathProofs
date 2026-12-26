# Canonical minimal complexes and diagrams modulo homotopy

Let $A$ be a finite-dimensional associative unital algebra over the finite field $F$ of order $q$. All modules are finite-dimensional left modules. Complexes are cochain complexes with explicit consecutive degree ranges. We study finite ordered systems of bounded complexes with marked homotopy classes of chain maps, including maps to fixed shifts, and marked linear subspaces of such classes. A comparison uses one coefficient isomorphism and homotopy equivalences of all complexes compatible with the same movement on $A$. The marked data are compared in the homotopy category. We also give a separate construction for perfect objects compared in the derived category.

The reduction to minimal complexes is valid for arbitrary module terms. One only needs to examine a **linear basis** of the reverse maps to find a cancellable summand. Testing the ordinary trace alone would miss some cases in positive characteristic.

## 1. A nilpotence test for a left ideal

**Lemma 1.** Let $E\subseteq\operatorname{End}_F(V)$ be a finite-dimensional unital matrix algebra and let $L$ be a left ideal. If every member of one vector-space basis of $L$ acts nilpotently, then $L$ is contained in the Jacobson radical of $E$. This holds over any field.

*Proof.* Extend scalars to an algebraic closure. The extended matrix algebra acts faithfully since scalar extension preserves the inclusion. Modulo its radical it is a product of full matrix algebras by the Artin–Wedderburn theorem. Take a composition series of the extended $V$ as a module, and let $m_j$ count the occurrences of the natural module for component $j$. Each $m_j$ is positive. In fact the ideal annihilating all composition factors acts strictly down the series, so is nilpotent by faithfulness and contained in the radical. This excludes a missing component.

The image of the extended $L$ in the product is the product of its component left ideals $L_j$, by multiplication by the central idempotents of the quotient. If some $L_j$ is nonzero it contains a matrix of nonzero trace. Left multiply a matrix with a nonzero entry by a suitable matrix unit. For $x$ in the extended ideal,
$$
 \det(1+t x\mid V)=\prod_j\det(1+t x_j)^{m_j}
$$
by the composition series. Suppose at least one $L_j$ is nonzero. In characteristic $p>0$ put $h=\min_{L_j\ne0}v_p(m_j)$. The coefficient of $t^{p^h}$ in the product is
$$
 \sum_{L_j\ne0,\ v_p(m_j)=h}(m_j/p^h)
                 \operatorname{tr}(x_j)^{p^h}.
$$
This follows by the Frobenius identity, since lower positive powers have zero coefficients on every active factor. In characteristic zero use the linear coefficient $\sum m_j\operatorname{tr}(x_j)$. In either case the displayed function is additive and homogeneous of a fixed positive degree. It is nonzero on the extended ideal by independent choice of the component of minimum valuation and the trace observation. It must therefore be nonzero on a member of any basis extended from $F$. This contradicts nilpotence of the basis matrices.

Thus the extended left ideal is contained in the radical. For $x\in L$ and $y\in E$ the matrix $yx$ is nilpotent, so $1-yx$ is invertible already in $E$ by a finite geometric sum. The Jacobson radical criterion proves the claim. $\square$

## 2. Removing contractible terms

For $d:M\to N$ a module map, call it radical when $g d$ is in the radical of $\operatorname{End}_A(M)$ for every $g:N\to M$. These maps are stable under composition on either side. Indeed the equivalent criterion is invertibility of $1-gd$ for every $g$. One can interchange $1-uv$ and $1-vu$ using the usual rectangular inverse formula, and right composition follows. Sums of radical maps are radical by the defining endomorphism-ideal test.

**Theorem 2.** For any bounded complex $X$ a deterministic polynomial-time procedure splits off a direct sum of contractible two-term complexes until all differentials are radical. Denote the residual complex by $X_{\min}$. Every homotopy equivalence between such residual complexes is a chain isomorphism. In particular the term dimensions and all indecomposable summand multiplicities in $X_{\min}$ are intrinsic minima up to homotopy.

*Proof.* At $d:X^i\to X^{i+1}$ take a basis of $\operatorname{Hom}_A(X^{i+1},X^i)$ by linear equations. Test the composites $g d$ for nilpotence. Their span is a left ideal of $\operatorname{End}_A(X^i)$, since postcomposition of $g$ by any endomorphism is again a reverse map. A spanning list consisting of nilpotents contains a basis of nilpotents, so Lemma 1 detects the radical condition exactly.

For a nonnilpotent composite choose $m$ large enough for the images and kernels of powers of $gd$ and $dg$ to stabilize. On the corresponding Fitting decompositions $d$ carries each source part into its target part. It maps $\operatorname{im}(gd)^m$ isomorphically onto $\operatorname{im}(dg)^m$. Injectivity follows from invertibility of $gd$ there, and surjectivity follows by taking the expression $(dg)^{m+1}=d(gd)^m g$. This summand is nonzero. The preceding differential lands in the complementary kernel part since $d$ kills its image, and the next differential vanishes on the split target. Thus the two images give a contractible direct summand, and projections and inclusions are explicit homotopy equivalences. Continue until all differentials pass. The total dimension decreases at every cancellation.

If two chain maps on a minimal complex are homotopic, their difference in each term is a sum of maps factoring through a radical differential and hence lies in the radical of the term endomorphism algebra. For a homotopy equivalence and its homotopy inverse, both composites are therefore invertible in every term. The equivalence is a chain isomorphism. Any homotopy equivalent bounded complex splits into this same residual isomorphism class and contractible summands. This gives the stated minimality by Krull–Schmidt. $\square$

## 3. Canonization of the homotopy diagram

We use the two coefficient regimes of [moving algebra modules](../MovingAlgebraModules/README.md). One may fix a split basic algebra with a chosen complete primitive idempotent system and require the identity action on coefficients. Alternatively allow unmarked isomorphisms of split basic algebras, or of algebras with a split semisimple quotient presentation as there. In the latter cases write $p,R$ for the color multiplicity and local socle parameters in [socle corner canonization](../SocleCornerCanonization/README.md).

Define $b$ by taking for each term of every **minimal** complex the smaller of its maximum simple multiplicity in the head and its maximum simple multiplicity in the socle, then the maximum of these numbers and one. These are composition multiplicities of the semisimple head or socle.

**Theorem 3.** There is deterministic canonization of the homotopy diagram, with witnesses and generators of the full group of symmetries modulo homotopy, in time
$$
 q^{O(p^4R+p b^2)}N^{O(1)}
$$
for moving coefficients, and $q^{O(b^2)}N^{O(1)}$ for fixed coefficients. The total sizes and multiplicities of contractible summands enter only through the polynomial in the input length $N$.

*Proof.* Reduce the terms by Theorem 2 and transport every marked map by the projection on its target and inclusion on its source. This induces isomorphisms of Hom spaces modulo homotopy, so linear subspaces can be transported by spanning lists.

Normalize the coefficient algebra, minimal terms and differentials as an ordered module diagram by [moving algebra modules, Sections 2–5](../MovingAlgebraModules/README.md). Retain its underlying group on the coefficient corner and the module covers, with the kernels of the covers and arrows already normalized. We recall the structural features needed here. Each term is presented by a projective cover of the module or of its dual right module, choosing the smaller maximum multiplicity. Every simultaneous equivalence lifts. There are invariant flags on these covers with factor image orders at most $q^{O(p^2R+p b^2)}$, or $q^{O(b^2)}$ in the fixed case. Subspaces and quotients inherit flags with no larger factor images. A direct sum uses concatenation, a dual uses reversal and a tensor product of two such representations uses the lexicographic flag with at most the product of the two image orders.

For a pair of normalized complexes $X,Y$ form the Hom complex
$$
 C^j=\bigoplus_i\operatorname{Hom}_A(X^i,Y^{i+j}),\qquad
 \partial u=d_Yu-(-1)^j u d_X.
$$
The chain symmetry group acts by simultaneous transport on each $C^j$, preserving the linear differential. The action is $F$-linear even for moving coefficient algebras. Its representations are invariant subspaces of sums of two-factor tensor products. Thus
$$
 H^j(C)=\ker\partial_j/\operatorname{im}\partial_{j-1}
$$
inherits the same small-image property. This space is the space of maps to the $j$th shift modulo homotopy. The standard sign convention for the differential on a shift gives this identification.

Normalize the marked classes and subspaces successively in these quotients by the vector and subspace operations of the cited module argument. Use deterministic bases for kernels, boundaries and quotient representatives on the canonical complex. If the initial group generators or flags arose from input choices, reconstruct them deterministically on this canonical complex before normalizing the marked data. This is possible by rerunning the cover procedure and transporting the resulting actions back to that fixed complex. The faithful group on covers is retained throughout. In the matrix-coefficient case, restriction to the basic corner and replication are inverse on Hom spaces and commute with $\partial$, so the quotient calculations may all be done there.

By Theorem 2 every equivalence on the reduced diagram is a tuple of chain isomorphisms satisfying precisely the indicated quotient constraints. The normalizations therefore give a canonical minimal diagram with witnesses. Return the final generators via their induced chain isomorphisms and pass to homotopy classes. This projection is onto. Inner adjustments act trivially on the transported Hom spaces and give their usual additional generators. Compose through the recorded projections and inclusions to obtain representatives on the original complexes. No faithful permutation action on the set of homotopy classes is required. $\square$

## 4. Perfect complexes with arbitrary input terms

Suppose now that $A$ is split basic. Regard the input complexes and marked maps in the derived category of $A$-modules. Each object is promised perfect, meaning isomorphic there to a bounded complex of finitely generated projectives. Input marks are actual chain maps, possibly into shifts, and spans of their derived classes.

**Theorem 4.** The bounds of Theorem 3 hold for derived comparison of this data after adjoining the total written size of the minimal projective complexes to $N$ and evaluating $b$ on their terms. One can also allow marks given by roofs of chain maps with a quasi-isomorphism on the backward leg and a bounded intermediate complex. The witnesses can use quasi-isomorphisms.

*Proof.* Construct a bounded-above projective complex $P$ and a quasi-isomorphism $f:P\to X$. Start with zero terms above the top input degree and descend. Given the suffix above $i$, form
$$
 W_i=\{(x,y)\in X^i\oplus P^{i+1}:
        d_X x=f^{i+1}y,\ d_P^{i+1}y=0\},
 \qquad Q_i=W_i/\{(d_X a,0):a\in X^{i-1}\}.
$$
Take a projective cover $\pi_i:P^i\to Q_i$. Explicitly, for $J=\operatorname{rad} A$ lift a basis of each vertex part of $Q_i/JQ_i$ in the same vertex part of $Q_i$ and use one $Ae$ for each lift at vertex $e$. The map is onto by nilpotence of $J$ and its kernel lies in $JP^i$ by the head isomorphism. Lift $\pi_i$ to $W_i$ using projectivity. Call its components $f^i,d_P^i$. Membership in $W_i$ gives the complex and chain map identities.

For any $(x,y)\in W_i$, the class of $(f^{i+1}y,d_P^{i+1}y)$ in $Q_{i+1}$ vanishes, hence $y\in\ker\pi_{i+1}$. Thus the new differential lands in $JP^{i+1}$. Any reverse composite sends $P^i$ to $JP^i$ and is nilpotent by $A$-linearity. This proves radicality. A cycle $x$ in $X^i$ gives a pair $(x,0)$ and a lift modulo $(d_X a,0)$, giving surjectivity on cohomology. If a cycle $y$ in $P^{i+1}$ maps to a boundary $d_X x$, lifting the class of $(x,y)$ shows that $y$ is a boundary. This proves the quasi-isomorphism.

For clarity, every map from a bounded-above projective complex to an acyclic complex $Z$ is null-homotopic. Descend from the top degree. After subtracting the already determined term $h^{i+1}d_P^i$ from the map in degree $i$, the remainder lands in cycles and lifts along $d_Z^{i-1}$ by projectivity, giving $h^i$. Applying this to all shifts of the cone of a quasi-isomorphism shows that postcomposition by a quasi-isomorphism is bijective on homotopy classes out of $P$. Indeed the Hom complex into that cone is the cone of the induced Hom map, using degreewise products for infinite complexes. Consequently maps from $P$ in the derived category are precisely homotopy classes. To see this directly, the functor $[P,-]$ of homotopy classes factors through the localization, giving a left inverse by evaluation at the identity of $P$. Every zigzag out of $P$ reduces to a single arrow by the bijections just proved.

By perfection $P$ is therefore homotopy equivalent to a bounded projective complex. Minimize the latter by Theorem 2. The termwise isomorphism argument of that theorem also works for complexes unbounded below, so $P$ itself is bounded. The construction stops upon reaching a zero projective term strictly below the input range, since all subsequent $W_i$ vanish. All spaces used at each step have size polynomial in the input and the written projective complexes. No nonminimal resolution has to be stored.

For a marked map $u:X\to Y$ find $g:P_X\to P_Y$ and a homotopy $f_Y g\simeq u f_X$ by linear equations. Existence and uniqueness of the class of $g$ follow from the bijections above. For a roof first lift $f_X$ up the backward leg up to homotopy, then apply the forward map. Shifts are treated with the same argument and spans by linearity. Theorem 3 now applies to the projective diagrams. Transport along the recorded quasi-isomorphisms gives witnesses and generators in the derived category. $\square$

The perfect case is output-sensitive. Neither a polynomial input-only bound for the size of minimal projective representatives nor a decision procedure for perfection is assumed here.
