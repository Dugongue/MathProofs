import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Linarith

/-!
# Unique Games and the first Whitehead square

## Exact extension theorem

Let $G$ be a finite Unique Games instance with $n$ vertices, $m$ constraints and a nonempty alphabet $[q]$. An edge $e:u\to v$ has a permutation $\sigma_e$ and requires the label of $v$ to equal $\sigma_e$ of the label of $u$. Repeated constraints and loops are allowed.

In polynomial time construct a simplicial pair $(X,A)$ with $\dim X\le4$, where $A$ is a marked copy of a fixed triangulated $S^2$, together with one subcomplex per constraint. The subcomplexes intersect only in their common two-dimensional base. For every edge subset $F$, the identity on $A$ extends over the base and the full subcomplexes for $F$ if and only if the constraints in $F$ can all be satisfied. Moreover, if every simplex of dimension at most three must remain, then
$$
\min\{\text{number of deleted 4-simplices allowing extension to }S^2\}
=\min\{\text{number of violated constraints in }G\}.
$$
Every 4-simplex is eligible for deletion. The construction uses $O(1+nq+mq^2)$ simplices. A labeling with $b$ violations gives a set of $b$ deletions. Any extending map after $b$ deletions yields a labeling with at most $b$ violations.

## The integer predicate

Write $x_{v,i}$ for a degree variable at vertex $v$ and label $i$. On integer vectors define
$$
H(x)=\sum_i x_i(x_i-1)+\left(\sum_i x_i-1\right)^2.
$$
Every summand is nonnegative over the integers. Thus $H(x)=0$ precisely when $x$ is a standard basis vector. For $e:u\to v$ put
$$
P_e=H(x_u)+H(x_v)+\sum_i\left(x_{u,i}-x_{v,\sigma_e(i)}\right)^2.
$$
Then $P_e=0$ exactly when both endpoints encode labels and the labels satisfy the edge. If the equations for a subset hold, each incident vertex has a unique encoded label. Assign any label to each remaining vertex. Conversely, any game labeling gives all its one-hot integer vectors simultaneously. This verifies the equivalence for every edge subset and accommodates loops without any change in the formulas.

## Realizing the predicate by an attaching map

Let $W$ be the wedge of the marked sphere and one $S^2$ for every degree variable. Write $\alpha$ for the marked inclusion and $\iota_{v,i}$ for the other inclusions. A map $f:W\to S^2$ restricting to the marked identity is determined up to homotopy relative to the marking by its integer degrees $x_{v,i}$, and all degree vectors occur. The identity class $\iota$ generates $\pi_2(S^2)$. The Whitehead square $[\iota,\iota]$ has Hopf invariant of absolute value two and infinite order in $\pi_3(S^2)$.

Expand $P_e$ into integer multiples of degree-two monomials, treating the constant coordinate as $\alpha$ of degree one. Replace each monomial $x_a x_b$ by $[\iota_a,\iota_b]$, with $\iota_\ast=\alpha$ for the constant coordinate. The resulting class has a based representative $g_e:S^3\to W$. By naturality and bilinearity, $[f g_e]=P_e(x)[\iota,\iota]$, so its nullhomotopy is equivalent to $P_e=0$. Independent attaching balls require independent nullhomotopies with the same map on $W$. This uses the quadratic Whitehead realization of Čadek, Krčál, Matoušek, Vokřínek, and Wagner. The integer predicate here makes a single obstruction enforce both endpoint validity and the entire permutation constraint. [Čadek et al., Theorem 4.6 and §5](https://arxiv.org/abs/1302.2370)

Take each wedge summand to have the same fixed triangulation based at a vertex. A fixed simplicial representative of the mixed Whitehead product into a wedge of two such spheres gives templates for each signed monomial, by relabeling the target spheres or folding them when the two coordinates coincide. A template can have two disjoint tetrahedra on which its map is constant at the base vertex. To obtain them, first precompose with a degree-one map collapsing a closed 3-ball, then take a simplicial approximation on a sufficiently fine subdivision. Vertices in the interior of the constant ball must map to the base vertex by the open-star criterion. Choose two tetrahedra there with disjoint vertex sets. The sign is specified by the orientation of the domain template.

Realize addition of the monomials by connected sums of the oriented 3-sphere templates, using the constant tetrahedra. Glue their boundary faces by orientation-reversing identifications after deleting the tetrahedron interiors. Collapsing the gluing spheres gives the pinch maps for addition in $\pi_3(W)$. Each gluing identifies two disjoint triangulated boundary spheres from adjacent summands, with no other vertex identification. The resulting source $B_e$ is a PL 3-sphere with $O(q^2)$ simplices, as the fully expanded polynomial has $O(q^2)$ signed monomials counted with multiplicity. The map $g_e:B_e\to W$ is simplicial. A zero polynomial may use a constant map from a fixed sphere.

## Simplicial replacement and deletion cost

For a simplicial map $g:B\to W$, use the following simplicial model of a mapping cylinder. Let $Q$ be the disjoint union of the posets of nonempty faces of $W$ and $B$. Keep the inclusion order within each, and put $\tau_W\le \sigma_B$ exactly when $\tau\subseteq g(\sigma)$, with no relations in the other direction. The order complex of $Q$ contains the barycentric subdivisions of $W$ and $B$. It retracts to $\operatorname{sd} W$ by sending $\sigma_B$ to $g(\sigma)_W$. This retraction followed by inclusion into $Q$ lies below the identity endomorphism of $Q$. The resulting order homotopy fixes $\operatorname{sd} W$. Its restriction to $\operatorname{sd} B$ gives the simplicial subdivision of $g$, which has the same realization up to homotopy as $g$ under the subdivision identifications. Indeed, the two realizations lie in the same image simplex on every subdivided source simplex.

A mixed chain with smallest source face $\sigma$ has at most $\dim \sigma+1$ target faces and $4-\dim \sigma$ source faces. Thus the order complex has dimension at most four. The number of mixed chains is $O(|B|)$ because the dimensions are bounded, each possible target chain is inside $g(\sigma)$, and each possible source chain is contained in one source face. For each $e$, add this cylinder along the common copy of $\operatorname{sd} W$ and cone off its copy of $\operatorname{sd} B_e$ with a fresh apex. The cone is a PL 4-ball. The marked sphere in the output is the fixed subdivision of the original marked sphere, identified with the target. If the cylinder and cone are both kept, a map on them exists precisely when the composite with $g_e$ is nullhomotopic. For necessity, the cylinder supplies the homotopy of the map on its outer sphere with the composite. For sufficiency, use the retraction to define the cylinder map and any nullhomotopy to fill the cone.

For the upper bound on deletions, first choose the base map using the one-hot degrees. Keep the cylinders for every edge and the balls for the satisfied edges. In each remaining ball, omit the interior of just one 4-simplex. The rest of a triangulated PL ball after this omission retracts onto its outer boundary. To see this, use that the boundary of the chosen top simplex is a subcomplex, and first arrange a standard coordinate ball about an interior point contained in that simplex. A punctured PL ball retracts onto the outer boundary via radial projection in a PL identification of the ball with a standard ball. The punctured top simplex retracts onto its own boundary, so the ball with the top simplex interior omitted is a deformation retract of the punctured ball. Composing these maps gives the needed retraction of the remaining subcomplex, fixing the outer boundary. Thus a boundary map can be extended over that remaining subcomplex. The complements and all cylinders agree on their shared boundary maps.

For the lower bound, charge each omitted 4-simplex to its unique constraint subcomplex. For every uncharged constraint, the cylinder and ball are intact. Their forced equations hold for the degrees of the restriction of any extension to the base. Decode that vector at each vertex incident to an intact constraint and extend the labeling arbitrarily elsewhere. Every intact constraint remains satisfied. At most as many constraints were charged as simplices were removed. This proves the exact cost formula and also proves the exact gap statement for the structured objective $1-D/m$ when $m>0$ and $D$ is the minimum deletion count.

## Relation to the authors' questions

A feasible deletion set alone suffices for polynomial-time decoding. Keep the constraints of the untouched blocks. In each connected component, try each possible root label, propagate along edges using their permutations or inverses, and test consistency on every edge. The extension theorem ensures that some trial succeeds. This recovers a labeling whose number of violations is at most the number of deleted simplices.

Questions 20 and 21 ask about unweighted 1-homology localization on triangulated surfaces. The former asks for unconditional NP-hardness of some factor $c>1$ over binary coefficients. The latter asks for all constant factors under the Unique Games Conjecture. Borradaile, Maxwell, and Nayyeri proved both assertions, including binary coefficients in the conditional result. Their reduction handles unweighted triangulations by subdivision. [Grochow–Tucker-Foltz, §6](https://arxiv.org/pdf/1803.06800#page=18) · [Borradaile–Maxwell–Nayyeri, Theorem 1.6 and §4.2](https://arxiv.org/pdf/2003.02801#page=12)

The Whitehead construction puts the same binary localization objective into the first unstable extension dimension. For a triangulated closed surface and a binary 1-cycle $z$, put a bit on each triangle and one constraint $x_u+x_v=z(e)$ in $\mathbb F_2$ for each edge, where $u,v$ are its incident triangles. The coefficient of $z+\partial X$ at the edge is $z(e)+x_u+x_v$, where $X$ is the 2-chain of triangle bits. Every representative is of this form. Consequently the minimum number of violated equations is exactly the minimum support of a representative. Composing with the exact extension theorem gives the same optimum as the minimum number of deleted 4-simplices. In particular both published surface hardness statements transfer to extension, with a fixed sphere target. On the family constructed from general permutation instances, the calibrated gap $1-D/m$ is exactly the ordinary Unique Games gap. OpenAI released a proof of the conjecture in October 2026, and Dana Moshkovitz subsequently published an exposition. The separate 2026 Min-UnCut preprint proves hardness for every fixed factor by a direct reduction, giving the same binary extension hardness via the exact cost formula above. [The Unique Games Theorem](https://github.com/openai/math/blob/main/preprints/The-Unique-Games-Theorem-September-23-2026/paper.pdf) · [Moshkovitz, ECCC TR26-353](https://eccc.weizmann.ac.il/report/2026/353/) · [Constant-factor hardness of Min-UnCut](https://github.com/openai/math/blob/main/preprints/Constant-factor-hardness-of-Min-UnCut-September-23-2026/paper.pdf)

The integer equivalence for every subset is formalized in Lean as [UniqueGamesWhitehead.exactSubset](UniqueGamesWhitehead.lean). The attaching-map, simplicial, and surface arguments above are written proofs.

# A fixed torsion Whitehead target for arbitrary Unique Games

## Theorem

There is a fixed finite simply connected simplicial complex \(Y\) with
\[
\pi_2(Y)\cong (\mathbb Z/2)^2,\qquad \pi_3(Y)\cong\mathbb Z/2
\]
and a nonzero Whitehead product, with the following property. From an explicitly listed Unique Games instance on an alphabet of size \(q\ge 2\), one can construct in polynomial time a simplicial pair \(A\subseteq X\), a map \(f:A\to Y\), and one marked 4-simplex \(s_e\) per constraint. The complex \(X\) has dimension at most four. Let \(L\) be obtained from \(X\) by deleting the open marked simplices while retaining their boundaries. For every subset \(F\) of the constraints,
\[
f\text{ extends over }L\cup\bigcup_{e\in F}s_e
\quad\Longleftrightarrow\quad
F\text{ has a simultaneous satisfying labeling}.
\]
Even when every 4-simplex is eligible for removal, the minimum number of open 4-simplices that must be deleted for extension equals the minimum number of violated game constraints. Both conversions of feasible solutions are polynomial time. The construction uses \(O(|V|\log q+|E|q+1)\) simplices, counting each permutation by its table.

## The target and its Whitehead pairing

Let \(M=S^2\cup_2 e^3\), where the 3-cell is attached by the degree-two map. Let \(T\) be obtained by attaching a 4-cell to \(M\) along the inclusion of the Hopf map \(S^3\to S^2\) into \(M\). Then \(T\) is simply connected and \(\pi_2(T)=\mathbb Z/2\) by Hurewicz and cellular homology. To compute \(\pi_3(T)\), the pair \((M,S^2)\) is 2-connected, so relative Hurewicz gives \(\pi_3(M,S^2)\cong H_3(M,S^2)\cong\mathbb Z\). The boundary to \(\pi_2(S^2)\cong\mathbb Z\) is multiplication by two by naturality of Hurewicz. It follows that \(\pi_3(S^2)\to\pi_3(M)\) is surjective. The 4-cell kills the image of its Hopf generator, and the inclusion \(M\hookrightarrow T\) is surjective on \(\pi_3\) by cellular approximation. Thus \(\pi_3(T)=0\). [Hatcher, Algebraic Topology, §§4.1–4.2](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf)

Take two copies \(T_A,T_B\), put \(W=T_A\vee T_B\), and let \(a,b\in\pi_2(W)\) be the two generators. The pair \((T_A\times T_B,W)\) has no relative cells below dimension four, so it is 3-connected. The relative cellular chain complex has one 4-cell, the product of the two 2-cells. The boundaries of the two relative 5-cells generate its subgroup of even multiples. Consequently relative Hurewicz identifies \(\pi_4(T_A\times T_B,W)\) with \(\mathbb Z/2\) generated by the bottom product cell. Every class of \(\pi_4(T_A\times T_B)\) is a sum of classes from the factors, and these classes lift through \(W\). Its map into the relative group is therefore zero. Since \(\pi_3(T_A\times T_B)=0\), the boundary identifies \(\pi_3(W)\) with \(\mathbb Z/2\), generated by \(h=[a,b]\), the attaching map of the product cell. The products \([a,a]\) and \([b,b]\) vanish because they come from the individual factors. Bilinearity and graded symmetry give, in coordinates with respect to \(a,b\),
\[
[(u,v),(s,t)]=(ut+vs)h.
\]
Choose a triangulated bottom sphere and approximate the degree-two attaching map simplicially after subdividing its source. The cylinder and cone construction below replaces this attachment by a finite simplicial complex containing a subdivided copy of the bottom sphere. It has the asserted CW homotopy type because the cylinder retracts to its target, the inclusion of its source is a cofibration, and the retraction restricted to its source is homotopic to the attaching map. Adding the cone is therefore a model of the homotopy cofiber of the attaching map. Repeat for the Hopf attaching map with image in the bottom sphere. Wedge two copies of the resulting finite simplicial complex at their bottom-sphere base vertex, then take one barycentric subdivision to obtain \(Y\). Homotopy invariance transports the stated pairing to \(Y\).

## Circuits from Whitehead products

Start the source with a wedge of 2-spheres, each a copy of the bottom-sphere triangulation before the final subdivision of \(Y\). Include two pinned spheres \(\alpha,\beta\). Their subdivided wedge is \(A\), and \(f\) maps them simplicially by inclusion of the two subdivided bottom spheres to represent \(a,b\). This fixes the common basepoint. Each other sphere represents a free element of \(\pi_2(Y)\), and every choice is realized by a based map on the wedge. Write \(\Omega(U,V)\in\mathbb F_2\) for the coefficient of \(h\) in the Whitehead product of the values assigned to two source classes \(U,V\). An equation that sets a sum of products equal to zero is implemented by one 4-cell with the associated sum of Whitehead products as attaching map. Naturality of the pairing and the extension criterion for a disk identify nullity of its attaching map with the equation.

For each vertex \(v\) use \(d=\lceil\log_2 q\rceil\) shared spheres, one per input bit. The first coordinate of each sphere value is its bit, with the second coordinate free. Interpret the bits as a binary number, and decode valid numbers \(0,\ldots,q-1\) as their own labels and all other numbers as zero. This is a total surjection onto the label set. In particular, arbitrary shared sphere maps always decode to a labeling.

Each edge \(e=(u,v)\) with permutation \(\sigma_e\) gets a private circuit computing whether the decoded labels satisfy \(x_v=\sigma_e(x_u)\). To see a linear bound in \(q\), use one complete binary prefix tree per input word. The root indicator is 1, and the child indicators are the parent indicator AND the appropriate bit or its negation. The \(2^d<2q\) leaf indicators test all binary numbers. Keep the indicators \(p_i\) for \(1\le i<q\), and set \(p_0=\neg\bigvee_{i=1}^{q-1}p_i\). For the two endpoints write the resulting indicators as \(p_{u,i},p_{v,i}\). The edge output is
\[
\bigvee_{i=0}^{q-1}\left(p_{u,i}\land p_{v,\sigma_e(i)}\right).
\]
Using binary OR gates gives \(O(q)\) gates in total. OR is expressible using NOT and AND, so it suffices to realize those two gates.

For each circuit wire \(w\) introduce private spheres \(w_A,w_B\). Enforce equality of their bits in the two coordinate directions by imposing
\[
\Omega(\alpha,w_A)=0,\qquad \Omega(w_B,\beta)=0,\qquad
\Omega(w_A,\beta)+\Omega(\alpha,w_B)=0.
\]
The first two equations force their values to be of the form \((w,0)\) and \((0,w')\), and the third forces \(w=w'\). If \(Z\) is a shared input sphere, use \(\Omega(w_A,\beta)+\Omega(Z,\beta)=0\) for a copy wire. A constant wire with value \(c\in\{0,1\}\) uses \(\Omega(w_A,\beta)+c\Omega(\alpha,\beta)=0\). The gates \(w=\neg x\) and \(w=x\land y\) use, respectively,
\[
\Omega(w_A,\beta)+\Omega(x_A,\beta)+\Omega(\alpha,\beta)=0,
\qquad \Omega(w_A,\beta)+\Omega(x_A,y_B)=0.
\]
These are exactly the indicated equations in \(\mathbb F_2\). Induction in circuit order proves that these equations are satisfiable for every shared input and force the circuit computation. The only final equation is \(\Omega(w_{\mathrm{out},A},\beta)+\Omega(\alpha,\beta)=0\). It holds exactly when the edge predicate is true. Parallel constraints and loops each get their own circuits and final equations.

## Simplicial realization and costs

Every equation above uses a bounded number of bracket terms. For each equation form, choose a fixed triangulated 3-sphere with a simplicial map representing the attaching class into a wedge of a bounded number of named, fixed triangulated 2-spheres. Such a fixed template exists by simplicial approximation applied to the sum of Whitehead products. Instantiating it renames the 2-spheres, allowing multiple roles to name the same sphere by folding the wedge. These folds are simplicial. The templates are independent of \(q\) and of the constraint graph.

For an attaching map \(g:B\to P\), let \(B\) be the triangulated 3-sphere and let \(P\) be the subwedge of its named target spheres. Use the order complex of the disjoint union of the two nonempty face posets, with mixed relations \(\tau_P\le\sigma_B\) exactly when \(\tau_P\subseteq g(\sigma_B)\). The subdivisions of \(P\) and \(B\) are subcomplexes. Sending \(\sigma_B\) to \(g(\sigma_B)\) and fixing \(P\) defines a retraction. Its composite with inclusion is pointwise below the identity in the poset and hence is homotopic to the identity relative to the target subcomplex. On \(B\) the retraction represents \(g\), since the induced map on the subdivision and \(g\) are carried by the same image simplices. Adjoin the cone on the subdivided \(B\). It is a triangulated 4-ball. A mixed chain with least source face \(\sigma_B\) has at most \(\dim\sigma_B+1\) target faces and at most \(4-\dim\sigma_B\) source faces, so the cylinder and cone both have dimension at most four. Glue the gadget to the subdivided full wedge along the subdivided \(P\). Use fresh non-target vertices for each equation and choose an arbitrary cone 4-simplex in each final equation as its marked simplex \(s_e\).

With the full equation gadget present, a map on the wedge extends across it exactly when its attaching class is zero. For necessity, the cylinder homotopy identifies the class on the attaching sphere with the composition along \(g\), and the cone gives a nullhomotopy. For sufficiency, extend across the cylinder by its retraction and then across the cone by the nullhomotopy. If an equation gadget is missing its marked open 4-simplex, any map on the wedge extends over the remainder of that gadget. After mapping the cylinder by the retraction, choose a point in the omitted simplex's interior. The 4-ball punctured at that point retracts onto its boundary, and restricting this retraction to the remaining cone defines the extension. All these choices agree on the common wedge. Private circuit spheres and gadget interiors of different edges are disjoint outside the shared sphere wedge.

If a labeling satisfies \(F\), take any bit encoding of its labels. For each edge take its internally evaluated wires. All wire and gate equations extend, as do final equations for satisfied edges. When a final equation is false and its marked simplex is absent, the punctured-ball extension suffices. This proves extension over the domain associated to \(F\). In the other direction, every intact edge block of an extension has all its wire, gate, and final equations satisfied. Its decoded labels therefore satisfy that edge. This proves the claimed equivalence for every \(F\), including \(F=\varnothing\).

For arbitrary deletions of open 4-simplices, call an edge block intact when none of its 4-simplices were deleted. Different blocks use different 4-simplices, since their common wedge is 2-dimensional. Each non-intact block therefore accounts for at least one deletion, and the decoded labeling satisfies every intact edge. Conversely a labeling violating \(k\) constraints allows extension after deleting just the \(k\) marked simplices in those blocks. If given only a feasible deletion set, find a labeling of its intact constraints by trying each root label in each component and propagating along the prescribed permutations. The proved feasibility of intact constraints guarantees that one trial per component succeeds, and the procedure is polynomial time. The number of simplices is linear in the number of spheres and bounded-size equation gadgets, giving the stated output bound.

## Scope

The marked-simplex formulation preserves the maximum satisfiable fraction with identical completeness and soundness thresholds. The unrestricted simplex-deletion formulation preserves the minimum violation count. The fixed target has a torsion Whitehead pairing and all variable coordinates are bits. Lean checks the signal and gate equations in the namespace `TorsionWhiteheadGates`. The homotopy computations and simplicial reduction are written proofs.

# Extension loss with a vanishing first Whitehead pairing

Fix $k\ge2$ and a finite $(k-1)$-connected target $Y$. Suppose $A=\pi_{2k-1}(Y)$ admits a surjection $\lambda:A\to\mathbb Z/2$. There is a polynomial-time reduction from binary translation games to deletion of top simplices for relative extension into this fixed $Y$, in source dimension at most $2k$. The minimum number of deleted $2k$-simplices is exactly the minimum number of violated equations in the game. The construction works whether or not the Whitehead pairing of $Y$ vanishes.

## The binary reduction

Choose $\gamma\in A$ with $\lambda(\gamma)=1$ and fix a representative on a marked $(2k-1)$-sphere. For the source base take the wedge of this marked sphere, one free $(2k-1)$-sphere per variable, and one private $(2k-1)$-sphere per constraint. The private spheres can instead be placed inside their own constraint subcomplex. The map on these spheres has homotopy classes $x_v\in A$ and $s_e\in A$. For an edge $e:u\to v$ requiring $\bar x_v-\bar x_u=c_e$ in $\mathbb Z/2$, choose $c_e\in\{0,1\}$ and one attaching map in class
$$
\iota_v-\iota_u-c_e\iota_\gamma-2\iota_e
$$
in the homotopy group of the wedge. The attached $2k$-ball fills exactly when $x_v-x_u-c_e\gamma-2s_e=0$ in $A$. Applying $\lambda$ yields the binary constraint on the projected labels. Conversely, represent each bit by $0$ or $\gamma$. If an edge is satisfied, then the integer difference of its two binary labels minus $c_e$ is either $0$ or $-2$. Set $s_e=0$ or $-\gamma$ accordingly. The private choices are independent. Thus simultaneous extension across any specified set of balls is equivalent to satisfying the corresponding constraints.

Each attaching map is a sum of at most five signed sphere inclusions, counted with multiplicity. These maps have fixed simplicial templates in the fixed dimension. The face-poset cylinder construction for $S^2$ works in dimension $2k$ as well. Indeed, a mixed chain with smallest source face $\sigma$ has at most $\dim\sigma+1$ target faces and $2k-\dim\sigma$ source faces. Cone off each separate outer boundary sphere. When an edge is violated, keep its cylinder and omit just one top simplex from its ball, so the remaining ball retracts to its outer sphere. Conversely, any set of deletions touches at most as many constraint subcomplexes as deleted simplices, and an extension satisfies all untouched constraints after applying $\lambda$. The construction has linear size in the input graph, with constants depending on the fixed dimension and target.

## A zero-pairing example with polynomial-time decision

Take $k=2$ and $Y=\mathbb{CP}^{2}\times S^3$. The Hopf fibration over $\mathbb{CP}^2$ gives $\pi_2(\mathbb{CP}^2)\cong\mathbb Z$ and $\pi_3(\mathbb{CP}^2)=0$. Hence $\pi_2(Y)\cong\mathbb Z$, $\pi_3(Y)\cong\mathbb Z$ from the second factor, and the first Whitehead pairing vanishes. The usual yes-or-no relative extension problem through dimension four is polynomial-time for this target. One can see this directly by comparing with $K(\mathbb Z,2)\times K(\mathbb Z,3)$. The first comparison is $\mathbb{CP}^2\subset\mathbb{CP}^{\infty}$, with its first relative cell in dimension six. The second is the classifying map $S^3\to K(\mathbb Z,3)$ for a generator of $H^3(S^3;\mathbb Z)$, which is $4$-connected. Their product is $4$-connected. Over a pair of dimension at most four this allows a lift relative to the prescribed map, by obstruction theory and homotopy extension. Extension to the product of Eilenberg–Mac Lane spaces is equivalent to extension of the two cohomology classes, which is decided by integer linear systems on cochains. The cohomology classes of the prescribed map are obtained by pullback of fixed cocycles on $Y$.

On the same target and at that same dimension, minimizing the number of deleted 4-simplices is NP-hard to approximate within each constant factor covered by binary Min-UnCut hardness. All Max-Cut edges are binary translation constraints with offset $1$, so their violated constraints count exactly the uncut edges. In particular the 2026 Min-UnCut preprint gives every fixed factor by a direct reduction from established hardness inputs. The exact approximation transfer above uses no hypothesis about the Unique Games Conjecture. [OpenAI, Constant-factor hardness of Min-UnCut, Theorem 1.1](https://github.com/openai/math/blob/main/preprints/Constant-factor-hardness-of-Min-UnCut-September-23-2026/paper.pdf)

If $\pi_{2k-1}(Y)=0$, any map on the required $(2k-1)$-skeleton automatically fills every $2k$-simplex. Existence of an extension on that lower skeleton is in the polynomial-time stable range. Thus in this case either deletion is infeasible already on the required skeleton or the optimum is zero. [Čadek et al., stable-range algorithm](https://arxiv.org/abs/1211.3093)

# Exact unweighted reduction for surface homology localization

Let $A$ be a finite abelian group. A difference game requires $x_v-x_u=b_e$ on each directed edge $e:u\to v$. Its cost counts violations. Surface localization takes a simplicial $1$-cycle $D$ with coefficients in $A$ on a closed orientable triangulated surface $S$. Its cost counts nonzero edge coefficients in a cycle homologous to $D$.

**Theorem.** There is a polynomial-time reduction from difference games to unweighted surface localization with optimal support exactly three times the game's minimum violation count. Every assignment of cost $b$ gives a homologous cycle of support $3b$, and every such cycle of support $B$ gives an assignment of cost at most $B/3$. The direct construction uses $O(|V|+\sum_v d_v^3)$ simplices. The [exact degree reduction](SurfaceCovers.md#linear-size-via-bounded-degree) gives $O(|V|+|E|)$ simplices and bounded vertex degrees. In the opposite direction, the dual graph construction preserves all feasible costs exactly.

## The surface and the cycle

The surface can be required to be connected. For a nonempty input graph, connect its components by a tree of zero-offset constraints between chosen representatives. Adding a constant to every label of a component preserves its internal differences. Starting at a root component and proceeding along this tree, choose those constants so every added constraint is satisfied. The minimum violation count is therefore unchanged, and discarding the added edges decodes any assignment without increasing cost. The tree adds at most $|V|-1$ constraints. Apply the degree reduction after joining. For an empty graph, use a sphere and the zero cycle.

For a degree-$d$ vertex with $d\ge1$, triangulate the boundary of a prism over a $3d$-gon, with a fresh fan vertex on each polygonal end and a diagonal on each rectangular side. Delete the open interior of one triangle in each of the sides numbered $0,3,\ldots,3d-3$. These faces are vertex-disjoint. The resulting genus-zero patch has $d$ triangular boundary components, one for each incident edge end, including two for a loop. Call these boundaries ports. Use a sphere for an isolated vertex.

Stretch all nonport edges in a degree-$d$ patch into paths of length $L=3d+1$. Each remaining original triangle is now a disk with a boundary of $\ell\le3L$ edges. Fill the disk with $\ell$ annular rows and an innermost fan. Each row has two cycles of length $\ell$. Between consecutive outer vertices $p_j,p_{j+1}$ and inner vertices $q_j,q_{j+1}$ put two triangles
$$
P_j=\{p_j,p_{j+1},q_{j+1}\},\qquad Q_j=\{p_j,q_j,q_{j+1}\}.
$$
The inner cycle of a row is the outer cycle of the next, with matching cyclic indices. All vertices in a disk's interior are fresh.

Glue ports in pairs according to the edges of the game, reversing induced boundary orientations. Let $R_e$ be the glued three-edge cycle, oriented as the boundary of the patch of the tail of $e$. Set $D=\sum_e b_e R_e$. Each $R_e$ is a cycle, so $D$ is a cycle. The pairwise boundary gluings produce a closed orientable surface. They preserve the simplicial structure, since the only vertex identifications pair vertices of matched ports. A remaining triangle meeting two port vertices meets them on a single port edge. A nonport vertex is adjacent to port vertices from at most one port, since original nonport edges have been stretched and a new annular-row vertex can touch only consecutive vertices of its coarse face boundary. Thus no distinct nonport simplices are identified and the links along a glued port are circles. The construction accommodates parallel edges and ports in the same patch. There are $O(d)$ coarse triangles per patch and each refinement uses $O(d^2)$ fine triangles.

## Exact cost

Orient all fine triangles consistently. Write an arbitrary homologous cycle as $C=D+\partial B$, where $B$ is a simplicial $2$-chain. Regard the triangle coefficients of $B$ as labels. The contribution of a nonport edge to support is one precisely when its two triangle labels differ. The coefficient on each oriented port edge is $b_e+x_{\mathrm{tail}}-x_{\mathrm{head}}$ for the labels of the two incident fine triangles. Hence choosing a constant label per vertex patch gives support exactly three times the violation count of the corresponding game assignment. Starting from a homologous cycle, one can recover a suitable $B$ by propagating the differences $C-D$ along the triangle adjacency graph, setting one initial triangle label to zero per component. Existence of $B$ guarantees consistency.

First recolor the fine triangles within each coarse disk. Let $t$ be the number of internal edges of the disk where the labels differ. If $t\ge\ell$, recoloring the disk to a constant erases $t$ support edges and can create at most $\ell$ support edges along its boundary.

If $t<\ell$, each row contains a cycle in its triangle adjacency graph, with adjacencies $P_j$ to $Q_j$ and $Q_j$ to $P_{j-1}$. These $\ell$ cycles use disjoint adjacencies. Some row cycle contains no disagreement, so all of its triangles have a common label $a$. For each sector $j$, there is a path to this row following $P_j,Q_j$ in each successive row, since $Q_j$ on one row shares its inner edge with $P_j$ on the next. The paths for distinct $j$ share no adjacency. For each boundary triangle with label different from $a$, its path contains an internal disagreement. At most $t$ boundary triangles therefore differ from $a$. Recoloring the whole disk to $a$ erases $t$ support edges and can create at most $t$ support edges along its boundary. This counting argument also applies to boundary edges along a port.

Once every coarse triangle is uniform, consider a vertex patch. Its coarse face adjacency graph across internal edges is connected. If labels within the patch still differ, two adjacent coarse triangles have different labels, contributing support on all $L$ segments of their shared stretched edge. Recoloring the patch to any constant removes all such internal support and can add at most $3d$ new support edges at its ports, counted by incidences even for loops. This decreases support since $L=3d+1$. An isolated-vertex sphere can be made constant. Every operation changes only $B$, so the represented cycle stays homologous to $D$. The final patch constants give the promised labeling with cost at most one third of the starting support. Applying the exact degree reduction first gives linear output size, because the new degrees are bounded and its consistency constraints are differences with right side zero.

Conversely, to reduce surface localization to a difference game, use one variable per triangle. For an oriented edge $e$, let $\tau_+(e)$ and $\tau_-(e)$ be the incident triangles whose boundary orientations agree with and oppose the edge orientation. Require $x_{\tau_-(e)}-x_{\tau_+(e)}=D_e$. The violation count of each assignment is exactly the support of $D+\partial B$ for its triangle-label chain. All homologous cycles arise this way. For $A=\mathbb Z/2$ this reverse direction also works on nonorientable closed surfaces, since edge signs coincide.

## Grochow and Tucker-Foltz's Questions 20 and 21

Question 20 has an unconditional affirmative answer. Use $A=\mathbb Z/2$ and the binary difference-game hardness of Håstad, Huang, Manokaran, O'Donnell, and Wright. Their Theorem 1.7 gives NP-hardness for every factor below $11/8$ for minimum violations. For a fixed gap with positive slack one may turn rational weights into parallel edges in polynomial time. If $m$ edge weights sum to one, replace edge $e$ of weight $w_e$ by $\lfloor mw_e/\eta\rfloor$ copies for a fixed sufficiently small $\eta>0$. Costs rescaled by $\eta/m$ then differ from the original costs by at most $\eta$ for every assignment. The exact factor of three preserves the resulting unweighted gap. [Improved NP-inapproximability for 2-variable linear equations](https://www.cs.cmu.edu/~odonnell/papers/improved-2lin.pdf)

Question 21 has an affirmative answer under its stated Unique Games hypothesis, with $k=2$ for every approximation factor. Set all $b_e=1$ in a Min Uncut instance and transfer the known UGC hardness for Min Uncut. Borradaile, Maxwell, and Nayyeri established both answers over $\mathbb Z/2$ via cut completion. This exact version gives an approximation-factor-independent linear-size construction for arbitrary finite abelian coefficients and the reverse cost identity. [Grochow and Tucker-Foltz, Section 6](https://arxiv.org/abs/1803.06800), [Borradaile, Maxwell, and Nayyeri, Theorem 1.6 and Lemmas 4.3–4.4](https://arxiv.org/abs/2003.02801)

The September 2026 *Constant-factor hardness of Min-UnCut* manuscript states a direct NP-hardness result for every fixed approximation factor on simple unweighted graphs. Taking its Theorem 1.1 as the hardness input gives binary surface hardness for all fixed factors without assuming UGC. [Constant-factor hardness of Min-UnCut](https://github.com/openai/math/tree/main/preprints/Constant-factor-hardness-of-Min-UnCut-September-23-2026)

# Exact minimum violations on triangulated surface covers

Let an instance of Unique Games consist of a finite multigraph with oriented edges, a nonempty finite alphabet $\Omega$, and a permutation $\pi_e$ of $\Omega$ for every edge $e:u\to v$. An edge is violated by $x$ when $x_v\ne\pi_e(x_u)$. Loops are allowed and count twice in vertex degrees.

**Theorem.** There is a polynomial-time construction of a closed orientable simplicial surface $S$ with a flat permutation constraint on each oriented edge of its 1-skeleton. The alphabet remains $\Omega$. An assignment with $b$ violated input edges gives a labeling of $S$ with exactly $6b$ violated surface edges. Conversely, every labeling of $S$ with $B$ violations yields an input assignment with at most $B/6$ violations, in polynomial time. Thus the construction preserves approximation ratios for the minimum number of violations. The surface has one component per component of the input graph and $O(|V|+\sum_v d_v^2)$ simplices, where $d_v$ is the degree of $v$. An exact degree reduction also gives a surface of $O(|V|+|E|)$ simplices, with uniformly bounded vertex degrees.

Here flatness means that composing the edge permutations around every triangle gives the identity. The permutations define a cover of $S$. Lift each vertex once per label, lift every edge according to its permutation, and fill every lifted triangle boundary. Flatness gives a closed triangular lift from each label at any corner. The projection identifies the star of every lifted vertex with the star of its base vertex, so this is a covering map. The Maximum Section objective on the 1-skeleton counts the edges on which the chosen vertex lifts extend to a section. Its complement is the violation count in the theorem.

## The surface

Use one patch $P_v$ per vertex, with $d=d_v$. For $d=0$, use a triangulated sphere. For $d\ge1$, start with a disk whose outer boundary is a cycle of length $7d$. Build this disk from $6d$ nested cycles of length $7d$, including the outer boundary, by triangulating the strips between adjacent cycles. Use a radial edge joining each vertex to the vertex of the same index on the next cycle, and split each resulting quadrilateral with a diagonal. Cap the innermost cycle with a fan from a fresh vertex. For every outer boundary vertex, the radial edges give a path to the corresponding vertex on every cycle. These paths are pairwise edge-disjoint.

Partition the outer boundary into $d$ consecutive blocks of seven vertices. In each block reserve the path on its first six vertices. To each reserved path attach the outer boundary of an annulus along five of its six edges. Construct this annulus with outer cycle $u_0,\ldots,u_5$, inner cycle $v_0,v_1,v_2$, and triangular faces
$$
\{u_{2j},u_{2j+1},v_j\},\quad
\{u_{2j+1},u_{2j+2},v_j\},\quad
\{u_{2j+2},v_j,v_{j+1}\}
\quad (j=0,1,2),
$$
with indices taken cyclically. The order along the attached path is $u_0,\ldots,u_5$. Attaching along a boundary path retains a genus-zero surface and adds the inner triangular boundary. The remaining outer boundary cycle has length $7d-5d+d=3d$. Cap it with a fresh fan. The resulting patch has $d$ vertex-disjoint triangular boundaries, one assigned to each incident edge end. These triangular boundaries will be called ports.

For each port vertex $v_j$, the edges to $u_{2j}$ and $u_{2j+1}$ followed by the corresponding radial paths give two paths to every nested cycle. Over all port vertices of a patch these $6d$ paths are edge-disjoint. A path to the outermost cycle consists of the edge to $u_{2j}$ or $u_{2j+1}$.

For every input edge $e:u\to v$, join its two ports with an annulus. If their cyclic sequences are $a_0,a_1,a_2$ and $b_0,b_1,b_2$, use the triangles $(a_i,a_{i+1},b_{i+1})$ and $(a_i,b_{i+1},b_i)$ for $i$ modulo three. Choose the two cyclic orders so that the annulus boundary orientations oppose those induced by the oriented patches. This is possible also when the two ports belong to the same patch. The six cross edges are $a_i b_i$ and $a_i b_{i+1}$, and each port vertex is incident to two cross edges.

All vertices in distinct ports are distinct, even for loops and parallel input edges. Attaching the annuli adds cross edges and triangles without identifying distinct patch vertices. For each port annulus, its closing outer edge joins the endpoints of a reserved five-edge path. These endpoints are nonadjacent on the original outer boundary, including for $d=1$. The residual outer cycle is simple and has length at least three, so the cap is simplicial. Every patch edge off the ports belongs to two triangles, and every port edge belongs to one patch triangle and one joining-annulus triangle. The patch and annulus links at each port vertex fit together along their endpoints to give a circle. Thus the resulting complex is a closed orientable triangulated surface. It is connected precisely when the input graph is connected. The nested disks use $O(d^2)$ simplices per nonisolated vertex, the port annuli and outer caps use $O(d)$ more, and the joining annuli have constant size.

## The flat constraints and rounding

Every edge inside a patch has the identity permutation. On the six cross edges for $e:u\to v$ put the constraint $\pi_e$ in the direction from the $u$-port to the $v$-port and its inverse in the reverse direction. Every patch triangle has identity constraints. A joining-annulus triangle has one identity edge and two cross edges, traversed once in each direction, giving identity around the face.

A labeling constant on each patch with value $x_v$ has no patch violations. For each input edge it has no cross violations if the edge is satisfied and exactly six if it is violated. This proves the forward assertion.

For the reverse assertion, round one patch at a time. Let $t$ be the number of currently violated edges inside the patch of a degree-$d$ vertex. If $t\ge 6d$, recolor the patch with any constant label. This removes all $t$ internal violations and adds at most $6d$ cross violations because the patch has $6d$ cross-edge incidences.

If $t<6d$, one of the $6d$ nested cycles has no violations since their edge sets are disjoint. Its vertices have a common label $a$. Every port vertex with a label different from $a$ has two paths to that cycle, each containing an internal violation. The paths over all such vertices are edge-disjoint. If there are $b$ such port vertices, then $2b\le t$. Recolor the patch to $a$. This removes all $t$ internal violations. A cross edge can newly fail only if one of its port labels changed, and each changed port vertex has two cross-edge incidences. Thus the increase in cross violations is at most $2b\le t$. For a loop, counting incidences still bounds the increase, including when both endpoints change.

An isolated-vertex sphere can be recolored to a constant without affecting any other edge. Recoloring every patch in succession never increases total violations. The final labeling is constant on each patch, so its cost is exactly six times the cost of the recovered input assignment. Finding the unviolated cycle and doing the recoloring takes time polynomial in the size of the output.

## Linear size via bounded degree

There is a deterministic exact degree reduction for the minimum violation objective, with the same alphabet. Replace a degree-$d$ vertex with $d\ge1$ by $N=\lceil\sqrt d\rceil^2$ copies and use one distinct copy for each incident edge end. Keep the permutations on these edges, including on edges that were loops in the original instance. Inside the copies, put identity constraints on a multigraph of maximum degree $40$ such that every subset $U$ of at most $N/2$ copies has at least $2|U|$ edges to its complement. Isolated vertices can be retained as single vertices. For $N=1$ the expansion requirement is vacuous.

For $N>1$ take five copies of the edge multiset of the 8-regular Margulis–Gabber–Galil graph on $(\mathbb Z/\sqrt{N}\mathbb Z)^2$, then delete loops. The explicit graph adds one undirected edge for every vertex $(x,y)$ and each of the four images
$$
(x+2y,y),\quad (x+2y+1,y),\quad (x,y+2x),\quad (x,y+2x+1)
$$
modulo $\sqrt N$, retaining multiplicities. The four maps and their inverses give the eight neighbors. The Gabber–Galil spectral bound gives second eigenvalue at most $5\sqrt2$ for the 8-regular adjacency, before loop deletion. For $s=|U|\le N/2$, apply the graph Laplacian to the centered indicator $\mathbf{1}_U-(s/N)\mathbf{1}$. The Laplacian quadratic form is the number of edges leaving $U$, counting multiplicity, so it is at least $(8-5\sqrt2)s(1-s/N)\ge(8-5\sqrt2)s/2$. Five copies therefore give more than $2s$ edges for every nonempty $U$ in the stated range. Removing loops has no effect on any such cut. [Gabber–Galil](https://doi.org/10.1016/0022-0000(81)90040-4), [formalized bound for these maps](https://isa-afp.org/browser_info/current/AFP/Expander_Graphs/Expander_Graphs_MGG.html)

Assigning all copies the original label has zero identity violations. Conversely, in a current assignment choose a most frequent label $a$ among the copies of a vertex. For each $b\ne a$, let $U_b$ be the set of its copies currently labeled $b$. Each $|U_b|\le N/2$. If $r$ copies differ from $a$, expansion summed over these classes gives at least $2r$ boundary-edge incidences, where each violated identity edge is counted at most twice. At least $r$ identity constraints therefore fail. Recolor all copies to $a$. This removes those failures and changes at most $r$ original edge incidences because each copy has at most one. The recoloring cannot increase total violations. Processing each vertex this way gives a source assignment, so the expanded instance has exactly the original optimum and a cost-nonincreasing recovery map.

The split graph has maximum degree $41$, including each copy's original edge incidence. It has $O(|V|+|E|)$ vertices and edges since $N\le 4d$. The copies of each vertex form a connected graph by expansion, including the singleton case, so connected components are preserved. Applying the surface construction to this split graph gives $O(|V|+|E|)$ simplices. Since the surface patches and joining annuli have bounded sizes when input degrees are at most $41$, the output surface also has uniformly bounded vertex degrees. This bound on simplices is independent of alphabet size. If permutations are encoded as explicit tables, their representation incurs the corresponding alphabet-size factor in the bound on output bits.

## Scope

For a fixed approximation factor $c\ge1$, a $c$-approximation to the minimum edge violations for these flat covers would give a $c$-approximation to minimum edge violations in arbitrary Unique Games. The theorem also transports every gap on absolute violation counts by a factor of six. If $m>0$ input edges produce a triangulation with $M$ edges, the maximum satisfied surface fraction is $1-\frac{6m}{M}(1-\operatorname{val}(G))$. The coefficient depends on the constructed instance. The preserved approximation ratio is for the minimum violation objective.

The related questions on homology localization appear in [Grochow and Tucker-Foltz, Section 6](https://arxiv.org/abs/1803.06800). [Borradaile, Maxwell, and Nayyeri, Theorem 1.6](https://arxiv.org/abs/2003.02801) address those questions over $\mathbb Z/2$. The theorem here directly treats permutation constraints on the primal 1-skeleton for arbitrary finite alphabets.

# Unique Games for the actions in Grochow–Tucker-Foltz §6

For every fixed positive integer $k$, the Unique Games gap-hardness conjecture on unordered $k$-subsets, acted on by the symmetric group, is equivalent to the Unique Games Conjecture. The same holds for graphs with a fixed positive number of edges under vertex relabeling, and for subspaces of any fixed positive dimension over any fixed finite field under the general linear group. Nonzero vectors of homogeneous representations of fixed positive degree give another such family when the finite field may vary. In each case the ambient size or field size may depend on the gap parameters. For the unrestricted graph action and the full vector-space action named in §6, every instance has value $1$. [Grochow–Tucker-Foltz, §6](https://arxiv.org/pdf/1803.06800#page=18)

## Transfer by a free subgroup action

Let a group $G$ act on a nonempty finite set $X$, and suppose a subgroup $H\le G$ acts freely on $X$. Replace each constraint $b=h_ea$ of a translation game on $H$ by $y=h_ex$ on $X$, using the same element $h_e\in H$ and the same edge weight. Choose one representative from each $H$-orbit of $X$, and distinguish one representative $r_0$. Define
$$
E:H\longrightarrow X,\qquad E(h)=hr_0,\qquad
D:X\longrightarrow H,\qquad D(hr)=h
$$
where $r$ is the chosen representative of the orbit containing $hr$. Freeness gives unique $h$ for each $x=hr$. Both maps are $H$-equivariant, and $D\circ E=\operatorname{id}_H$.

Applying $E$ to every label preserves the satisfaction of each edge, since $E$ is injective and equivariant. Applying $D$ to every target label preserves each satisfied edge by equivariance. Thus the source and target have exactly the same optimum, for any nonnegative edge weights. The maps act fiberwise on the graph covers and respect edge transport. For any fixed finite action, the reduction and decoding take polynomial time with the group operations, permutations and orbit representatives fixed in advance.

## The symmetric group examples

Let $\ell$ be a prime and restrict $S_\ell$ to the cyclic subgroup of order $\ell$ generated by an $\ell$-cycle.

- **Unordered $k$-subsets.** Every nonidentity power of the cycle is transitive on the vertex set. Its only invariant subsets are the empty set and the entire vertex set. Thus the subgroup acts freely on $k$-subsets for every $1\le k<\ell$.
- **Graphs with $r$ edges.** For odd $\ell$, the action on unordered vertex pairs is free by the same argument with $k=2$, so each orbit of edges has $\ell$ elements. A graph fixed by a nonidentity power would have its edge set a union of those orbits. Thus the subgroup acts freely on graphs with exactly $r$ edges whenever $\ell\nmid r$ and that label set is nonempty. This includes each fixed positive $r$ for sufficiently large primes. It also includes the action on spanning-tree labels, since a spanning tree on $\ell$ vertices has $\ell-1$ edges.
- **All graphs.** The empty graph is fixed by every permutation, so the constant empty-graph labeling satisfies all constraints.

For each fixed $k$ the first result uses a growing ambient size. The same construction works for the family of all nonempty proper subset sizes, with a fixed size and ambient size chosen for each gap.

## The general linear group examples

The action on all vectors over any finite field has the fixed label $0$. The same holds when the full underlying vector set of any linear representation is used.

For subspace labels, fix a prime power $Q$ and a positive integer $r$. Choose a prime $\ell\nmid Q$ with $\ell>Q^r-1$, and let $m=\operatorname{ord}_{\ell}(Q)$. Then $m>r$, since otherwise $\ell$ would divide $Q^m-1$, a positive integer smaller than $\ell$. There is an element $\zeta\in\mathbb F_{Q^m}^{\times}$ of order $\ell$. Multiplication by $\zeta$ gives an element of order $\ell$ in $\mathrm{GL}_m(\mathbb F_Q)$. For $0<j<\ell$, the element $\zeta^j$ still has order $\ell$. If $\mathbb F_Q(\zeta^j)$ has degree $s$ over $\mathbb F_Q$, then $\ell\mid Q^s-1$, so $m\mid s$. Since $1\le s\le m$, this field is all of $\mathbb F_{Q^m}$. An $\mathbb F_Q$-subspace invariant under multiplication by $\zeta^j$ is invariant under multiplication by every polynomial in $\zeta^j$, hence by the whole field. Such a subspace is zero or the entire field. Thus the cyclic subgroup acts freely on the nonempty set of $r$-dimensional subspaces of $\mathbb F_Q^m$.

The same transfer applies to the nonzero vectors of homogeneous polynomial representations of positive degree, including nonzero Schur functors, when the field size may vary. More precisely, fix a degree $a\ge 1$ and a family of nonzero representations $W_F$ over finite fields $F$ in which $\lambda I$ acts as $\lambda^a I$. Take any prime $\ell>a$ and any field $F$ containing a scalar $\lambda$ of order $\ell$. Then no nonidentity power of $\lambda I$ fixes a nonzero vector in $W_F$, since $\lambda^{ja}\ne1$ for $0<j<\ell$. Thus the scalar subgroup acts freely on $W_F\setminus\{0\}$. Such fields exist in any fixed characteristic $p\ne\ell$, for example $\mathbb F_{p^{\operatorname{ord}_{\ell}(p)}}$. For a Schur functor of degree $a$, the scalar rule follows from homogeneity in its defining tensor power.

## Gap consequences

Fix $0<\epsilon,\delta<1$ with $\delta<1-\epsilon$. Assume the Unique Games Conjecture. Theorem 12 of Khot, Kindler, Mossel and O’Donnell gives NP-hardness for difference constraints over $\mathbb Z/\ell\mathbb Z$ at completeness $\rho+(1-\rho)/\ell-\eta$ and soundness $\ell\Lambda_\rho(1/\ell)+\eta$ for every integer $\ell\ge2$ and every fixed $0<\rho<1$ and $\eta>0$. Corollary 10(3) bounds the soundness term before adding $\eta$ by $\ell^{-(1-\rho)/(1+\rho)}$. Choose $\rho=1-\epsilon/2$ and $0<\eta<\min(\epsilon/4,\delta/4)$, and then take any sufficiently large prime $\ell$ so the power bound is less than $\delta/2$. This gives completeness strictly above $1-\epsilon$ and soundness strictly below $\delta$. Each construction above permits such a prime. The action and its alphabet size are fixed for that gap. [Corollary 10(3)](https://www.ias.edu/sites/default/files/math/csdm/03-04/skhot_optimal_inapproximability_results.pdf#page=14) · [Theorem 12 and Corollary 13](https://www.ias.edu/sites/default/files/math/csdm/03-04/skhot_optimal_inapproximability_results.pdf#page=15)

The transfer preserves these thresholds. If the translation instance is weighted and an unweighted multigraph is required, normalize the weights on the $t$ edges to sum to one and replace an edge of weight $w$ by $\lfloor Nw\rfloor$ copies with $N$ a sufficiently large fixed multiple of $t$. For every assignment, its fraction of satisfied constraints changes by at most $(t/N)/(1-t/N)$, which can be made smaller than the available gap margin.

Conversely, for each fixed group action every constraint is a permutation of the finite label set. Writing that permutation explicitly reduces the action problem to ordinary Unique Games with the same value. Therefore the assertion of NP-hardness for every pair of gap parameters, allowing a fixed member of the action family to depend on those parameters, implies the Unique Games Conjecture. The constructions give an equivalence of hardness conjectures. For either action with a global fixed label, returning the corresponding constant assignment is an exact algorithm.

# Unique Games with growing minimum orbit size

Let $H$ be a finite group acting on a nonempty finite label set $X$. An action game has constraints of the form $y=h x$ for specified $h\in H$. Write $s=\min_{x\in X}|H x|$. For any fixed rational $0<\rho<1$ and $\eta>0$, set $\beta=(1-\rho)/(1+\rho)$. There is a constant $\sigma>0$ such that, for any fixed source alphabet size, bipartite Unique Games with completeness at least $1-\eta$ and soundness at most $\sigma$ reduce in polynomial time to action games with completeness at least $\rho-3\eta$ and soundness at most $s^{-\beta}+\eta$. This statement concerns the nontrivial thresholds with $\rho-3\eta>s^{-\beta}+\eta$.

Consequently, for a family of finite actions, the assertion that every near-$1$ versus near-$0$ gap is NP-hard on some fixed member is equivalent to the conjunction of the Unique Games Conjecture and unbounded minimum orbit sizes in the family. A subgroup suffices if it has unbounded minimum orbit sizes along the family, since the constraints can use only that subgroup. The action and its alphabet size are fixed for each gap. This applies to nonzero vectors and fixed-rank subspaces in fixed-degree Schur modules over a fixed finite field as the dimension of the input vector space grows. This answers the group-action direction proposed in §6. [Grochow–Tucker-Foltz, §6](https://arxiv.org/pdf/1803.06800#page=18)

The minimum-orbit criterion applies, for example, to the cyclic group of order $pq$ acting on the disjoint union of its quotient orbits of distinct prime sizes $p$ and $q$. The minimum orbit size grows as both primes grow, and the only subgroup that acts freely is trivial. Each subgroup of order $p$ or $q$ fixes the entire orbit of the other size.

## Exact worst-case value

Every instance for a fixed action has value at least $1/s$. Independently label all variables uniformly in a smallest orbit. Each constraint between distinct variables is satisfied with probability $1/s$, and linearity of expectation gives the bound. This is achievable as the worst-case optimum. Take two variables and one equally weighted constraint $y=h x$ for each $h\in H$. A pair $(x,y)$ from different orbits satisfies none, and a pair in the same orbit satisfies $|\operatorname{Stab}_H(x)|$ constraints. Its satisfied fraction is $1/|H x|$ by orbit–stabilizer. Thus the resulting game has value exactly $1/s$.

The lower bound rules out full gap-hardness across a family with bounded minimum orbit size, since for soundness below that uniform value bound the promise has no no-instances. Even if hardness is defined only for simple graphs, the same uniform lower bound applies. The reductions below give the converse for unweighted multigraphs.

## Folding the action game

Let the bipartite source game use label set $[M]$, with edges $e=(v,w)$ in a distribution of weights summing to one. A constraint $\pi_e:[M]\to[M]$ takes a left label to its required right label. Sample $v$ from the left marginal and sample $e=(v,w)$ and $e'=(v,w')$ independently from the conditional edge distribution at $v$.

For each right vertex $w$, introduce a table $F_w:H^M\to X$ satisfying
$$
F_w(hx)=hF_w(x)
$$
for diagonal left multiplication. The domain action on $H^M$ is free. One game variable for each vector whose first coordinate is $1_H$ specifies the table, since every $x$ has the unique decomposition $x=x_1(x_1^{-1}x)$. Thus a table evaluation at $x$ is the action of $x_1$ on the appropriate variable.

Independently of the edge samples, draw $x$ uniformly from $H^M$, and draw $y$ by retaining each coordinate of $x$ with probability $\rho$ and otherwise resampling it independently and uniformly. For a permutation $\pi$, put $(x^\pi)_{\pi(i)}=x_i$. The test accepts when
$$
F_w(x^{\pi_e})=F_{w'}(y^{\pi_{e'}}).
$$
Writing each query as the action of its first coordinate on its table variable expresses the equality as a single action constraint. The group element is the inverse of the second multiplier times the first multiplier. Enumerating the test choices with their weights is polynomial time because $H$, $M$ and $\rho$ are fixed. This is the additive folding construction of Khot, Kindler, Mossel and O’Donnell with the output alphabet replaced by $X$. [Khot–Kindler–Mossel–O’Donnell, §11.4 and Definition 22](https://www.ias.edu/sites/default/files/math/csdm/03-04/skhot_optimal_inapproximability_results.pdf#page=34)

## Completeness

Choose any $x_0\in X$. From a source labeling $(a_v,a_w)$, set $F_w(z)=z_{a_w}x_0$. This satisfies folding. With probability at least $1-2\eta$, both sampled edges are satisfied by the source labeling. On those samples the two tables compare $x_{a_v}x_0$ and $y_{a_v}x_0$, which agree with probability at least $\rho$. Hence the weighted test value is at least $(1-2\eta)\rho$.

## Soundness

Represent the value of a table as the corresponding unit vector in $\mathbb R^X$. Define $g_v(x)=\mathbb E_{e=(v,w)\mid v}F_w(x^{\pi_e})$ using this convention. Conditional independence of the two edges gives the test acceptance probability
$$
\mathbb E_v S_\rho(g_v),\qquad
S_\rho(g)=\sum_{b\in X}S_\rho(g_b),\qquad
S_\rho(f)=\mathbb E[f(x)f(y)] .
$$
Folding and the uniform distribution of $x$ imply that $\mathbb E g_v$ is $H$-invariant, so its coordinate means $\mu_b$ are constant on each $H$-orbit. Therefore $\mu_b\le 1/s$ for every $b$ and $\sum_b\mu_b=1$.

Use the orthogonal product decomposition $f=\sum_{A\subseteq[M]} f_A$ on $H^M$, with each $f_A$ depending on coordinates in $A$ and having mean zero in each of those coordinates. Let
$$
I_i(f)=\sum_{i\in A,\ |A|\le D}\|f_A\|_2^2
$$
be the degree-$D$ influence. By the low-degree form of the noise stability theorem of Mossel, O’Donnell and Oleszkiewicz, there exist constants $D\ge1$ and $\tau>0$, depending only on $H,\rho$ and the desired error $\eta/(4|X|)$, such that $I_i(f)\le\tau$ for every $i$, with $0\le f\le1$, implies
$$
S_\rho(f)\le\Lambda_\rho(\mathbb E f)+\eta/(4|X|).
$$
Here $\Lambda_\rho(\mu)$ is the Gaussian noise stability of a half-space of measure $\mu$. Gaussian hypercontractivity gives $\Lambda_\rho(\mu)\le\mu^{2/(1+\rho)}$: for its indicator $u$, $\Lambda_\rho(\mu)=\|U_{\sqrt{\rho}}u\|_2^2\le\|u\|_{1+\rho}^2$, using the Ornstein–Uhlenbeck operator $U$. Thus at any $v$ for which the influence condition holds for every coordinate function $g_{v,b}$,
$$
S_\rho(g_v)\le \sum_b\mu_b^{1+\beta}+\eta/4
\le s^{-\beta}+\eta/4.
$$
[Mossel–O’Donnell–Oleszkiewicz, Theorem 4.4](https://annals.math.princeton.edu/wp-content/uploads/annals-v171-n1-p05-p.pdf#page=34) · [Nelson, Gaussian hypercontractivity](https://doi.org/10.1016/0022-1236(73)90025-6)

If the weighted test value exceeds $s^{-\beta}+\eta/2$, the left marginal probability of a vertex with some $I_i(g_{v,b})>\tau$ exceeds $\eta/4$, since $S_\rho(g_v)\le1$. Choose such an $i_v,b_v$ and label each such $v$ by $i_v$. The influence is convex as a sum of squared norms of orthogonal projections. Pulling each table back by $\pi_e$ therefore gives
$$
\mathbb E_{e=(v,w)\mid v} I_{\pi_e(i_v)}(F_{w,b_v})
\ge I_{i_v}(g_{v,b_v})>\tau .
$$
An individual influence is at most $1$, so a conditional fraction at least $\tau/2$ of edges at that $v$ has $I_{\pi_e(i_v)}(F_{w,b_v})\ge\tau/2$.

Give each $w$ the candidate list of all $i$ with $I_i(F_{w,b})\ge\tau/2$ for some $b\in X$. Its size is at most $2D/\tau$, because
$$
\sum_{b\in X}\sum_{i\in[M]} I_i(F_{w,b})
\le D\sum_b\|F_{w,b}\|_2^2=D .
$$
Label each $w$ uniformly from its list, using an arbitrary label if the list is empty. Then the source expected fraction satisfied exceeds $(\eta/4)(\tau/2)(\tau/(2D))$. In particular, take $\sigma=\eta\tau^2/(32D)$. When the source value is at most $\sigma$, every target assignment has test value at most $s^{-\beta}+\eta/2$.

If constraints must join distinct variables, first enlarge the source alphabet to $[M]\times[R]$ by identity transport on the second component. Projection to $[M]$ and a constant second component give exact equality of source values. With the enlarged alphabet size $M'=MR$, for any fixed first query and two sampled edges, a test can use the same variable twice only if the second vector after coordinate permutation belongs to the same diagonal $H$-orbit as the first. The probability of any particular second vector conditional on the first is at most $(\rho+(1-\rho)/|H|)^{M'}$, and the orbit has $|H|$ members. Choose $R$ so the total loop weight is smaller than $\eta/8$ and delete the loops, normalizing the remaining weights. For nontrivial thresholds $s\ge2$, so $|H|\ge2$ and the exponential bound tends to zero. The change in value is less than $\eta/4$. For unweighted multigraphs the weights can also be rounded with loss less than $\eta/4$, by replacing an edge of normalized weight $w$ by $\lfloor Nw\rfloor$ copies with $N$ a sufficiently large constant multiple of the number of weighted edges. This proves both stated thresholds.

For a family with unbounded $s$, take $\rho$ close to $1$, choose $\eta$ small, and then choose a fixed family member with $s$ large enough for the required gap. The UGC supplies the required source gap. The bipartite double cover preserves completeness and increases the optimum by at most a factor of two. For the latter bound, independently choose the left or right copy’s label for every original vertex. Each of the two satisfaction indicators on a doubled edge contributes with probability $1/4$ to the expected satisfaction probability on the original edge. Conversely, for each fixed action the constraint permutations give ordinary Unique Games instances with the same value. This proves equivalence of the two gap-hardness conjectures.

## Application over a fixed finite field

Fix a prime power $Q$ and a positive integer $a$. Write $V_m=\mathbb F_{Q^m}$ as an $m$-dimensional space over $\mathbb F_Q$ and let $A$ act on $V_m$ by multiplication by a generator $\zeta$ of $\mathbb F_{Q^m}^{\times}$. The cyclic group generated by $A$ has order $N=Q^m-1$. Over an algebraic closure the eigenvalues of $A$ are $\zeta^{Q^i}$ for $0\le i<m$, its distinct Frobenius conjugates. The eigenvalues on $V_m^{\otimes a}$ are $\zeta^S$ with $S$ a sum of $a$ powers of $Q$. This still describes the possible eigenvalues on any subquotient $W_m$ of a finite direct sum of such tensor powers, since the operator is diagonalizable. This includes the usual Schur modules constructed as images of maps between products of exterior and symmetric powers of total degree $a$.

For any positive integer $u$ divisible by $Q^m-1$, its base-$Q$ digit sum is at least $m(Q-1)$. To see this, place its digits into $m$ bins indexed by the position modulo $m$. A carry replaces $Q$ units in one bin by a single unit in the next bin, with the positions taken cyclically. Such carries preserve the residue modulo $Q^m-1$, strictly reduce the total number of units, and leave a nonzero configuration. They terminate with each bin containing at most $Q-1$ units. The resulting integer lies between $1$ and $Q^m-1$ and is divisible by $Q^m-1$, so every bin contains $Q-1$ units.

If $A^d$ fixes a nonzero vector of $W_m$, some eigenvalue $\zeta^{dS}$ equals $1$. Then $dS$ is a positive multiple of $Q^m-1$. The digit sum of $dS$ is at most $a$ times the digit sum of $d$, since $dS$ is a sum of $a$ shifts of the base-$Q$ digits of $d$, and ordinary carries only decrease the digit sum. Hence
$$
m(Q-1)\le a(Q-1)(1+\log_Q d),\qquad d\ge Q^{m/a-1}.
$$
Apply this to the orbit length of each nonzero vector. The minimum orbit size grows without bound when $m$ grows through dimensions with $W_m\ne0$.

For labels given by $r$-dimensional subspaces of $W_m$, with $r\ge1$ fixed, suppose $A^d$ stabilizes such a subspace. Its determinant on that subspace is in $\mathbb F_Q^\times$ and is the product of $r$ eigenvalues of $A^d$ on $W_m$. Thus $Q^m-1$ divides $(Q-1)dS'$ for a sum $S'$ of $ar$ powers of $Q$. The same digit argument bounds the orbit length by
$$
d\ge \frac{Q^{m/(ar)-1}}{Q-1}.
$$
The action criterion therefore applies whenever these label spaces are nonempty for arbitrarily large $m$, with the field $Q$ and the degrees $a,r$ fixed throughout.
-/

open scoped BigOperators

namespace UniqueGamesWhitehead

variable {Vertex Edge Label : Type}

structure Constraint (Vertex Label : Type) where
  source : Vertex
  target : Vertex
  perm : Label ≃ Label

def oneHot [DecidableEq Label] (a i : Label) : ℤ :=
  if i = a then 1 else 0

def validityCost [Fintype Label] (x : Label → ℤ) : ℤ :=
  (∑ i, x i * (x i - 1)) + ((∑ i, x i) - 1) ^ 2

def permutationCost [Fintype Label] (p : Label ≃ Label) (x y : Label → ℤ) : ℤ :=
  ∑ i, (x i - y (p i)) ^ 2

def obstruction [Fintype Label]
    (x : Vertex → Label → ℤ) (e : Constraint Vertex Label) : ℤ :=
  validityCost (x e.source) + validityCost (x e.target) +
    permutationCost e.perm (x e.source) (x e.target)

private theorem bitCost_nonneg (a : ℤ) : 0 ≤ a * (a - 1) := by
  by_cases h : a ≤ 0
  · exact mul_nonneg_of_nonpos_of_nonpos h (by omega)
  · exact mul_nonneg (by omega) (by omega)

theorem validityCost_nonneg [Fintype Label] (x : Label → ℤ) :
    0 ≤ validityCost x := by
  exact add_nonneg (Finset.sum_nonneg fun i _ => bitCost_nonneg (x i)) (sq_nonneg _)

theorem validityCost_eq_zero_iff [Fintype Label] [DecidableEq Label] (x : Label → ℤ) :
    validityCost x = 0 ↔ ∃ a, x = oneHot a := by
  constructor
  · intro hx
    unfold validityCost at hx
    have hbitsNonneg : 0 ≤ ∑ i, x i * (x i - 1) :=
      Finset.sum_nonneg fun i _ => bitCost_nonneg (x i)
    have hsumNonneg : 0 ≤ (∑ i, x i - 1) ^ 2 := sq_nonneg _
    have hbitsZero : (∑ i, x i * (x i - 1)) = 0 := by omega
    have hsumZero : (∑ i, x i - 1) ^ 2 = 0 := by omega
    have hsum : (∑ i, x i) = 1 := by
      have h : (∑ i, x i) - 1 = 0 := by
        simpa only [pow_two, mul_eq_zero, or_self] using hsumZero
      omega
    have hbit (i : Label) : x i = 0 ∨ x i = 1 := by
      have hi := (Finset.sum_eq_zero_iff_of_nonneg fun i (_ : i ∈ Finset.univ) =>
        bitCost_nonneg (x i)).mp hbitsZero i (Finset.mem_univ i)
      rcases mul_eq_zero.mp hi with hi | hi
      · exact Or.inl hi
      · exact Or.inr (by omega)
    have hnonneg (i : Label) : 0 ≤ x i := by rcases hbit i with hi | hi <;> omega
    have hex : ∃ i, x i ≠ 0 := by
      by_contra! hall
      simp [hall] at hsum
    obtain ⟨a, ha⟩ := hex
    have hone : x a = 1 := (hbit a).resolve_left ha
    have hrest : (∑ i ∈ (Finset.univ : Finset Label).erase a, x i) = 0 := by
      have h := Finset.sum_erase_add (s := Finset.univ) x (Finset.mem_univ a)
      omega
    refine ⟨a, funext fun i => ?_⟩
    by_cases hi : i = a
    · simpa [oneHot, hi] using hone
    · have hz := (Finset.sum_eq_zero_iff_of_nonneg fun j _ => hnonneg j).mp hrest i
        (Finset.mem_erase.mpr ⟨hi, Finset.mem_univ i⟩)
      simpa [oneHot, hi] using hz
  · rintro ⟨a, rfl⟩
    simp [validityCost, oneHot]

theorem permutationCost_nonneg [Fintype Label] (p : Label ≃ Label)
    (x y : Label → ℤ) : 0 ≤ permutationCost p x y := by
  exact Finset.sum_nonneg fun i _ => sq_nonneg _

theorem permutationCost_eq_zero_iff [Fintype Label] (p : Label ≃ Label)
    (x y : Label → ℤ) : permutationCost p x y = 0 ↔ ∀ i, x i = y (p i) := by
  constructor
  · intro h i
    have hi := (Finset.sum_eq_zero_iff_of_nonneg fun j (_ : j ∈ Finset.univ) =>
      sq_nonneg (x j - y (p j))).mp h i (Finset.mem_univ i)
    exact sub_eq_zero.mp (by simpa only [pow_two, mul_eq_zero, or_self] using hi)
  · intro h
    simp [permutationCost, h]

theorem oneHot_matches_iff [DecidableEq Label] (p : Label ≃ Label) (a b : Label) :
    (∀ i, oneHot a i = oneHot b (p i)) ↔ p a = b := by
  constructor
  · intro h
    by_contra hab
    simpa [oneHot, hab] using h a
  · intro h i
    have hi : p i = b ↔ i = a := by rw [← h, p.injective.eq_iff]
    simp [oneHot, hi]

/-- The same integer encoding works for every selected subset of constraints. -/
theorem exactSubset [Fintype Label] [Nonempty Label] (game : Edge → Constraint Vertex Label)
    (kept : Set Edge) :
    (∃ x : Vertex → Label → ℤ, ∀ e ∈ kept, obstruction x (game e) = 0) ↔
      ∃ label : Vertex → Label, ∀ e ∈ kept,
        (game e).perm (label (game e).source) = label (game e).target := by
  classical
  constructor
  · rintro ⟨x, hx⟩
    let label (v : Vertex) : Label :=
      if h : ∃ a, x v = oneHot a then h.choose else Classical.arbitrary Label
    have hlabel (v : Vertex) (h : validityCost (x v) = 0) : x v = oneHot (label v) := by
      have hw := (validityCost_eq_zero_iff (x v)).mp h
      simp only [label, dif_pos hw]
      exact hw.choose_spec
    refine ⟨label, fun e he => ?_⟩
    have h := hx e he
    unfold obstruction at h
    have hs := validityCost_nonneg (x (game e).source)
    have ht := validityCost_nonneg (x (game e).target)
    have hp := permutationCost_nonneg (game e).perm (x (game e).source) (x (game e).target)
    have hs0 : validityCost (x (game e).source) = 0 := by omega
    have ht0 : validityCost (x (game e).target) = 0 := by omega
    have hp0 : permutationCost (game e).perm (x (game e).source) (x (game e).target) = 0 :=
      by omega
    rw [hlabel _ hs0, hlabel _ ht0] at hp0
    exact (oneHot_matches_iff _ _ _).mp ((permutationCost_eq_zero_iff _ _ _).mp hp0)
  · rintro ⟨label, hlabel⟩
    refine ⟨fun v => oneHot (label v), fun e he => ?_⟩
    unfold obstruction
    rw [(validityCost_eq_zero_iff _).mpr ⟨_, rfl⟩,
      (validityCost_eq_zero_iff _).mpr ⟨_, rfl⟩]
    have h := (permutationCost_eq_zero_iff _ _ _).mpr
      ((oneHot_matches_iff (game e).perm _ _).mpr (hlabel e he))
    simp [h]

end UniqueGamesWhitehead

namespace TorsionWhiteheadGates

abbrev Bit := ZMod 2
abbrev Coordinates := Bit × Bit

def left (x : Bit) : Coordinates := (x, 0)

def right (x : Bit) : Coordinates := (0, x)

def cross (x y : Coordinates) : Bit := x.1 * y.2 + x.2 * y.1

def validSignal (a b : Coordinates) : Prop :=
  cross (left 1) a = 0 ∧ cross b (right 1) = 0 ∧
    cross a (right 1) + cross (left 1) b = 0

private theorem bit_add_eq_zero : ∀ x y : Bit, x + y = 0 ↔ x = y := by decide

theorem validSignal_iff (a b : Coordinates) :
    validSignal a b ↔ ∃ x : Bit, a = left x ∧ b = right x := by
  rcases a with ⟨a₁, a₂⟩
  rcases b with ⟨b₁, b₂⟩
  simp only [validSignal, cross, left, right, one_mul, mul_one, zero_mul, mul_zero,
    add_zero, bit_add_eq_zero, Prod.mk.injEq]
  constructor
  · rintro ⟨ha, hb, hab⟩
    exact ⟨a₁, ⟨rfl, ha⟩, ⟨hb, hab.symm⟩⟩
  · rintro ⟨x, ⟨hax, ha⟩, ⟨hb, hbx⟩⟩
    exact ⟨ha, hb, hax.trans hbx.symm⟩

theorem copyGate_iff (x : Bit) (a : Coordinates) :
    cross (left x) (right 1) + cross a (right 1) = 0 ↔ x = a.1 := by
  simp [cross, left, right, bit_add_eq_zero]

theorem constantGate_iff (z c : Bit) :
    cross (left z) (right 1) + c * cross (left 1) (right 1) = 0 ↔ z = c := by
  simp [cross, left, right, bit_add_eq_zero]

theorem andGate_iff (x y z : Bit) :
    cross (left x) (right y) + cross (left z) (right 1) = 0 ↔ x * y = z := by
  simp [cross, left, right, bit_add_eq_zero]

theorem xorGate_iff (x y z : Bit) :
    cross (left x) (right 1) + cross (left y) (right 1) + cross (left z) (right 1) = 0 ↔
      x + y = z := by
  simp [cross, left, right, bit_add_eq_zero]

theorem notGate_iff (x z : Bit) :
    cross (left 1) (right 1) + cross (left x) (right 1) + cross (left z) (right 1) = 0 ↔
      1 + x = z := by
  simp [cross, left, right, bit_add_eq_zero]

theorem outputTest_iff (z : Bit) :
    cross (left z) (right 1) + cross (left 1) (right 1) = 0 ↔ z = 1 := by
  simp [cross, left, right, bit_add_eq_zero]

end TorsionWhiteheadGates

