# Exact Isogeny Patterns on Families of Lines

## Result and status

This is an informal mathematical proof. The algebraic-matroid matching argument, the cyclic-degree construction, and the passage to line schemes are unconditional. The exact-closure and effective-decision statements use the following explicit conditional input: OpenAI, *Effective Zilber–Pink for mixed Shimura varieties*, Theorems 1.1 and 1.2, for the fixed powers of the modular curve that occur below and with the canonical presentations required there. No formal verification is claimed.

The result upgrades a forest test for prescribed isogenies to an exact pattern test. It prevents the two failures left open by a forest alone: a requested non-CM class can accidentally become CM, and two requested classes can accidentally merge into one isogeny class. For a finite list of prescribed CM fields it computes the exact relative analytic and Zariski closure, and it gives algebraic points in every analytic open of every passing component with independently prescribed sufficiently large cyclic degrees.

Let \(Y\subseteq Y(1)^m\) be an irreducible locally closed variety over \(\overline{\mathbf Q}\). A point \(x=(j_1,\ldots,j_m)\) has an exact labelled pattern \(\mathcal P\) if a partition \(\mathcal C\) of \(\{1,\ldots,m\}\) is given, every class \(C\) is labelled either N or CM, and, for a CM class, an imaginary quadratic field \(K_C\) is prescribed, such that

* \(i,j\in C\) exactly when the elliptic curves with invariants \(j_i,j_j\) are isogenous;
* an N class consists of non-CM curves;
* a CM class consists of CM curves with endomorphism algebra \(K_C\).

Thus distinct classes are required to be nonisogenous. If the CM/N flag is not fixed, take the finite union over the two flags. If the imaginary quadratic field is not fixed, the corresponding exact locus is the countable union over imaginary quadratic fields; the finite effective assertion below applies to any finite supplied list of fields, and each selected field gives the stated dense witness family.

## Compressed data and the matching test

Let \(S_Y\) be the smallest special subvariety containing \(Y\). The standard description of special subvarieties in a power of \(Y(1)\) groups coordinates into modular blocks and fixed CM coordinates; see Aslanyan, §1 and Theorem 1.4, [the modular Zilber–Pink paper](https://arxiv.org/pdf/1905.00827#page=2). Coordinates in one modular block are already pairwise isogenous on \(Y\). A prescribed exact pattern is immediately impossible if it separates two coordinates that are forced into one block, assigns the same CM field to two distinct CM classes, merges fixed CM coordinates with different fields, or puts a forced CM coordinate in an N class. These are the only incompatibilities forced before the construction below.

Choose one representative from each remaining free block and write

\[
  \pi:Y\longrightarrow W\subseteq Y(1)^s.
\]

The omitted coordinates are finite over their representatives, so \(\dim W=\dim Y=:d\). Minimality of \(S_Y\) says that \(W\) has no special relation between distinct free representatives; in particular its smallest special closure is the full \(Y(1)^s\). Constant non-CM representatives are retained: a constant non-CM value still has \(Y(1)\), rather than a point, as its smallest special closure.

For every N class, join its free representatives by a spanning tree. For a CM class with prescribed field \(K_C\), choose a fixed CM invariant \(j(K_C)\) and join every free representative to that anchor. If the class already contains a fixed CM representative, it supplies the same anchor. The resulting graph \(G\) is a forest after loops and already-forced relations are removed. A CM anchor is not a free vertex. Put \(h\) equal to the number of N classes represented by a free vertex and \(e=s-h\), the number of edges of \(G\).

For \(J\subseteq E(G)\), let \(V(J)\) be its free incident vertices and set

\[
 d(J)=\dim\overline{\operatorname{pr}_{V(J)}(W)}.
\]

The exact-pattern matching condition is

\[
                 d(J)\geq |J| \qquad(J\subseteq E(G)). \tag{M}
\]

Theorem. If the initial compatibility tests pass and (M) holds, then every nonempty relatively analytic open subset of \(Y(\mathbf C)\) contains an algebraic point with the exact labelled pattern \(\mathcal P\). More precisely, there is \(N_0\) such that, for every assignment of integers \(N_e\geq N_0\) to the edges of the forest used in the construction, a point can be found for which the edge \(e\) is realized by a cyclic isogeny of degree \(N_e\). The auxiliary anchor edges used to exclude CM drops and class mergers may also be assigned arbitrary sufficiently large cyclic degrees.

If (M) fails, the exact-pattern locus lies in a proper relatively closed subset of \(Y\). Under the effective listing input stated above, repeated restriction to these proper subsets computes the exact relative analytic and Zariski closure and decides whether the exact locus is empty.

## Proof of sufficiency and degree control

Apply Rado's independent-transversal theorem to the algebraic matroid of the coordinate functions on \(W\); see Oxley, *Matroid Theory*, 2nd edition, §11.3, p. 425, [the reference text](https://www.math.ens.psl.eu/~benoist/refs/Oxley.pdf#page=425). The rank of a set of vertices is the dimension of the corresponding coordinate projection. Condition (M) is exactly the rank condition for choosing, for every edge, a distinct incident free endpoint whose coordinate functions are algebraically independent. Call the chosen endpoints \(I\). Since \(|I|=e\), extend \(I\) to a transcendence basis of \(W\) by \(d-e\) further free coordinates.

There is at most one unchosen free endpoint in each N tree, and every endpoint of every CM star is chosen. Hence the \(d-e\) added basis coordinates belong to distinct N classes. Choose distinct rational primes \(p_1,\ldots,p_{d-e}\), avoiding the finitely many bad primes of the fixed data, and attach the added coordinate in its N class to the fixed non-CM anchor \(1/p_\nu\). The primes can be chosen so that these anchors are pairwise nonisogenous and are nonisogenous to every fixed non-CM coordinate. Indeed \(j=1/p_\nu\) is nonintegral at \(p_\nu\), whereas a fixed algebraic \(j\)-invariant is integral at all but finitely many rational primes; isogeny preserves potential good versus potential multiplicative reduction. The same argument separates \(1/p_\nu\) and \(1/p_\mu\) for \(\nu\ne\mu\). Let \(\widetilde G\) be the augmented forest. It has \(d\) edges and the selected endpoints are now a coordinate basis.

We use the following elementary local lemma. In every nonempty open subset of \(\mathrm{SL}_2(\mathbf R)\), and for every sufficiently large integer \(N\), there are \(\gg N/\log N\) primitive integral matrices of determinant \(N\), after scaling by \(N^{-1/2}\), lying in that open. To prove it, work in a box where the lower-left entry is nonzero. Choose a prime \(p\asymp\sqrt N\) with \(p\nmid N\), and choose \(c=\pm p\). For intervals \(I,J\) of admissible top-left and bottom-right entries, count

\[
 a\in I,\qquad d\in J,\qquad ad\equiv N\pmod p.
\]

Finite Fourier inversion and the Weil bound for Kloosterman sums, [Harcos, Theorem 1](https://users.renyi.hu/~gharcos/weil.pdf), give

\[
 \#\{(a,d)\}=\frac{(p-1)|I||J|}{p^2}+O(\sqrt p\log^2p).
\]

The main term is positive for the chosen box and all large \(p\). Set \(b=(ad-N)/c\). Any common divisor of \(a,b,c,d\) divides \(c\) and \(N\), hence the matrix is primitive. There are \(\gg\sqrt N/\log N\) choices for \(p\) and \(\gg p\) choices for \((a,d)\) for each one, giving the claimed bound. By Smith normal form, a primitive matrix of determinant \(N\) induces a cyclic isogeny of degree \(N\).

Choose a smooth point of \(Y\) in the given open, away from \(0\) and \(1728\), and choose local upper-half-plane lifts \(\tau_v\) of the representative coordinates. For every edge \(uv\) of \(\widetilde G\), choose \(g_{uv}\in\mathrm{SL}_2(\mathbf R)\) carrying the base lift at one endpoint to the base lift at the other. The equations

\[
                    \tau_u-g_{uv}(\tau_v)=0
\]

have Jacobian \(I-\operatorname{diag}(\lambda_{uv})A\) in the selected coordinate basis, where \(A\) differentiates the opposite lifts. Precompose each \(g_{uv}\) by a rotation fixing its source base point. The phases of the \(\lambda_{uv}\) vary independently, while the determinant polynomial has constant term \(1\); its phase average is therefore \(1\), so some choice has nonzero determinant. The implicit function theorem then gives solutions in the original open for all sufficiently small independent perturbations of the \(g_{uv}\).

Apply the matrix lemma independently to each edge with determinant \(N_e\). The resulting modular equations and the equations of \(Y\) are algebraic over \(\overline{\mathbf Q}\). Their zero-dimensional local branches therefore contain algebraic points, and the local branches vary through every open subset of the smooth locus. Thus the constructed points are algebraic, satisfy every required isogeny, and have the prescribed large cyclic degrees. The construction is valid for the fixed CM anchors as well as for the fresh non-CM anchors.

## Removing accidental CM and accidental mergers

The local construction so far forces each CM class to be isogenous to its CM anchor and each anchored N class to be isogenous to a non-CM anchor. It does not by itself prevent two unanchored N classes from becoming isogenous, or an unanchored N class from becoming CM. The augmented tuple consists of \(W\) together with \(r=d-e\) fixed non-CM anchors, so it has \(s+r\) coordinates and dimension \(d\). Every added anchor has smallest special closure \(Y(1)\), hence the smallest special closure of the augmented variety is the full \(Y(1)^{s+r}\). Its defect is

\[
                  (s+r)-d=s+(d-e)-d=s-e=h. \tag{1}
\]

For a point satisfying the augmented forest, each N tree contributes at most one non-CM isogeny class, while a CM star contributes none. The fresh anchors force their attached classes to be non-CM, and different fresh anchors are nonisogenous. Consequently the point defect is at most \(h\). The point defect here is the number of distinct non-CM isogeny classes, because the special closure of a point is one modular curve for each such class and a point for each CM class.

By OpenAI, *Effective Zilber–Pink for mixed Shimura varieties*, Theorem 1.2, [the December 12 manuscript](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/paper.pdf), the optima and their special closures can be listed for this augmented variety. The argument preceding that theorem implies that the points of defect strictly smaller than the variety defect in (1) lie in a finite union \(B\) of proper closed subvarieties. Remove the pullback of \(B\) from \(Y\). The local construction can start at any point of the remaining dense open, so it still supplies points in every analytic open.

For a constructed point outside \(B\), the point defect is at least \(h\), while the forest bound gives at most \(h\). It is therefore exactly \(h\). Equality forces every N class to remain non-CM and forces the \(h\) N classes to remain pairwise nonisogenous: either a CM drop or a merger would reduce the number of non-CM classes. CM classes have their prescribed fields because isogenous CM elliptic curves have the same endomorphism algebra. Thus the pattern is exact.

## Failure and exact closure

Suppose \(J\subseteq E(G)\) has \(d(J)<|J|\). Project \(W\) to the incident free coordinates and call the closure \(W_J\). A connected component of \(J\) without a CM anchor can contribute at most one non-CM isogeny class, while a component with a CM anchor contributes none. Since the graph is a forest, the number of non-CM classes is at most \(|V(J)|-|J|\). The projected variety has defect \(|V(J)|-d(J)\), which is strictly larger than this bound.

The effective listing theorem therefore places every point satisfying the \(J\)-constraints in a finite proper union of optimal subvarieties of \(W_J\). Pull this union back to \(Y\), take its irreducible components, recompute the smallest special closure and the labelled pattern on each component, and repeat. Every failure lowers dimension, so the process terminates. A passing component is handled by the sufficiency and exactness argument above; an incompatible component contributes nothing. This gives the exact relative analytic and Zariski closure and decides existence, with the only non-unconditional ingredient being the stated effective Zilber–Pink input.

## Realization by smooth hypersurfaces

The projective closure of the compressed parameter variety can be realized as the full scheme of lines on a smooth hypersurface by Ganz, *Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface*, Theorem 2.1, [the paper](https://hexagonmath.org/2612.00619v1). In the Segre–Veronese coordinates of that construction, ratios of cross-block Plücker coordinates recover the parameter ratios. Therefore the exact isogeny-pattern theorem transfers to the corresponding algebraic family of lines, with the same hypotheses and the same conditional status.

The construction is related to, but does not claim priority over, recent modular unlikely-intersection work such as Papas, *The Zilber–Pink conjecture for curves in \(Y(1)^3\)*, [arXiv:2611.39180](https://arxiv.org/abs/2611.39180). The present statement concerns arbitrary finite powers, labelled exact partitions, explicit CM anchors, and independent large cyclic degrees.
