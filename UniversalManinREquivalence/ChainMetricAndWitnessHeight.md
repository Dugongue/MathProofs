# Exact chain lengths and witness-height growth for universal R-equivalence

Let \(Y\) be the fixed smooth projective universal \(R\)-equivalence variety obtained from the two relative cones with ruling lines in its final projective embedding. The arithmetic assertions use the same existential definition of the integers in the rationals as that construction. Two additional conclusions hold.

1. For any bipartite arithmetic graph used in the construction, the shortest rational-curve chain between its apex vertices has exactly twice their graph distance. In a projective embedding in which the rulings have degree \(D\), the minimum sum of morphism degrees is \(2D\) times graph distance. On the universal marked left apex, distinct equivalent points require exactly four steps and total degree four in the ruling-line embedding.
2. One fixed marked rational point \(P_*\) has a computably enumerable complete \(R\)-class. Its four-line witness-height function is Turing equivalent to the halting problem and eventually strictly exceeds every total computable function of the endpoint height. This uses only chains of four projective lines, with no degree or chain-length optimization inside the height function.

The geometric construction is given in UniversalRChains.md in this packet. [Bhargava and Burungale](https://arxiv.org/abs/2611.16130v2)

## Exact metric in the two cones

Denote the two maps of the projective witness scheme by \(f,g:W\to A\). A nonapex point in either cone projects to a well-defined point of \(W\). Assign it the midpoint of the bipartite edge labeled by that point's ordered endpoint pair \((f(w),g(w))\). Assign an apex point its graph vertex. The assignments agree on the common section \(W\). Use one midpoint per endpoint pair even if there are several witnesses for it.

A nonconstant morphism from the rational projective line is contained in one cone, because its domain is integral. It cannot lie entirely in an apex curve of positive genus. Projecting it to \(W\) away from any apex visits is a rational map from the smooth projective parameter line into the proper scheme \(W\), so extends at every missing point by the valuative criterion. The maps \(f,g\) of that extension are constant by the positive genus of \(A\). The curve's projection to the cone base also is constant. Hence both endpoints of a rational-curve step are assigned to the same graph midpoint or one incident apex and that midpoint. A step advances by at most one graph edge in the subdivided graph having one midpoint per original edge.

Every original graph edge has its two ruling steps. Thus the observed chain metric on apex vertices is exactly twice graph distance. The rational-curve-preserving envelope gives the same conclusion in \(Y\) over \(\mathbb Q\). On the universal left marked vertices the edge relation is a symmetric equivalence relation containing the diagonal. Distinct equivalent left vertices have bipartite graph distance two, so their minimum is exactly four steps. Over each completion the preserved cone subvariety still supplies the same four steps for any distinct left pair. The lower bound in the entire envelope is asserted here over the rationals.

Each nonconstant curve in a cone projects constantly to its elliptic base, so the degree of its product polarization \(B\boxtimes\mathcal O(1)\) equals its positive integral spatial degree. If embeddings multiply both polarizations by a common factor \(D\), every nonconstant step has degree a positive multiple of \(D\). The ruling steps have degree \(D\). Therefore the minimum total degree is \(2D\) times graph distance. More generally, for distinct connected apex vertices, exactly \(\ell\) nonconstant steps and a total degree \(Dm\) are possible precisely when
\[
 \ell\ge 2d_{\mathrm{graph}},\qquad m\ge\ell.
\]
To increase the number of steps at fixed individual degree, place distinct intermediate rational points along a ruling. To add any further degree multiple, reparameterize one ruling by a map of the corresponding degree fixing the two endpoint parameters after a linear change. This last degree assertion concerns degrees of parametrizations, including multiple covers. The degree-one ruling embedding gives \(D=1\).

## A single class with eventually dominating witness height

Fix the projective embedding with line rulings. For a rational point \(Q\), write \(\mathrm H(Q)\) for the maximum absolute primitive homogeneous integer coordinate. For \(P,Q\in Y(\mathbb Q)\), use certificates consisting of exactly four lines in \(Y\) from \(P\) to \(Q\), with three rational junctions. Each line step has distinct endpoints. Let \(\mu(P,Q)\) be the least maximum height of its three junctions, defined when such a witness exists. The predicate \(\mu(P,Q)\le B\) is decidable uniformly in \(P,Q,B\). Enumerate the finitely many primitive coordinate vectors for the three points up to \(B\), test membership in \(Y\), and test containment of each spanned line by substituting its linear parametrization into the defining equations.

Use the computable indexed marking \(P_{e,n}\) from the universal construction. The program column of \(e\) will enumerate a star equivalence relation, whose center is \(0\). An enumerated star member is equivalent to the center and to each other member. Every remaining label is a singleton. Fix disjoint computable sets of leaf labels, one reserved for the halting predicate, and an infinite set for each index \(i\) of a partial computable integer function \(g_i\). All these labels are distinct from the center.

By Kleene's recursion theorem obtain one program \(e_*\) that may use its own index to calculate its marked coordinates. Let \(P_*=P_{e_*,0}\). On the halting leaves, activate marker \(j\) exactly when the corresponding machine halts. For each partial function index \(i\), run the following process in parallel. In its own leaf set computably choose a sequence of distinct endpoints \(Q_{i,n}\) whose heights
\[
 h_{i,n}=\max(\mathrm H(P_*),\mathrm H(Q_{i,n}))
\]
increase strictly. This is possible by scanning distinct unused leaves for a height beyond the previous one, because a bounded projective height gives only finitely many points and the marking is injective in the column. For each \(n\), if all computations of \(g_i(H)\) for \(h_{i,n}\le H<h_{i,n+1}\) halt, set
\[
 t_{i,n}=\max_{h_{i,n}\le H<h_{i,n+1}}g_i(H).
\]
Activate its leaf exactly when the bounded test says there is no four-line certificate from \(P_*\) to \(Q_{i,n}\) with junction height at most \(t_{i,n}\). Bounded testing involves the fixed rational equations and given coordinates; it requires no oracle for the enumerated relation. Everything is dovetailed, so a partial \(g_i\) does not stop unrelated computations. Enumerating the diagonal and all pairs of activated members makes this an actual c.e. equivalence relation. The recursion theorem is applied to this single effective enumerator template, including its ordinary bounded rational-line checks. [Kleene, On Notation for Ordinal Numbers](https://www.jstor.org/stable/2267778)

Whenever the threshold is defined, the test cannot find a certificate. A certificate would make the leaf inactive, and an inactive leaf is globally inequivalent to the center by the exact column theorem. Thus that bounded test returns negative, the leaf is activated, and there is a four-line certificate with \(\mu(P_*,Q_{i,n})>t_{i,n}\). This argument uses the semantic equivalence fixed by the universal construction and the decidability of each finite height search. It does not decide the general witness problem. The reserved halting leaves show that membership in the single \(R\)-class of \(P_*\) is c.e.-hard; it is c.e. by rational-curve enumeration.

Define
\[
 B_{P_*}(H)=
 \max\bigl(\{0\}\cup\{\mu(P_*,Q):
       \mathrm H(Q)\le H,\ \mu(P_*,Q)\text{ is defined}\}\bigr).
\]
If \(g_i\) is total, every threshold in its branch exists and for every \(H\ge h_{i,0}\) some \(n\) has \(h_{i,n}\le H<h_{i,n+1}\). Its activated leaf shows \(B_{P_*}(H)>g_i(H)\). Thus domination is eventual on the entire height axis for every computable rate, with the same fixed \(P_*\) and variety.

The halting oracle computes \(B_{P_*}\) by deciding for each of the finitely many rational \(Q\) up to height \(H\) whether the c.e. four-line search terminates, and computing the least witness height on positives. In the opposite direction, apply the geometric reduction to a reserved halting leaf \(Q\), query \(B_{P_*}\) at its height, and run the finite witness test at that bound. Positives have four-line certificates and negatives have no chain. This gives one-query reduction of halting to the height function. The bound measures junction heights only. The lines are uniquely specified by their two rational junctions, so there is no hidden dependence on a chosen presentation of a map.

The growth theorem is a proof about one fixed variety and one fixed endpoint. It strengthens the usual deduction that decidability would follow from a computable witness bound. The proofs are in prose.
