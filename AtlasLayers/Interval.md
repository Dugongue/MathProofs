# Generic amenability for interval exchanges by splitting a rotation parameter

Write $\mathbb T=\mathbb R/\mathbb Z$. For a subgroup $A\le\mathbb T$, let $G(A)$ consist of the right-continuous interval exchanges whose cuts and translations belong to $A$. We may always add a cut at zero. Inverses and compositions still belong to this group since all endpoints are moved by elements of $A$. We consider abstract discrete amenability.

**Theorem.** If $A$ is countable and dense and $G(A)$ is amenable, then
$$
 \{x\in\mathbb T:G(A+\mathbb Z x)\text{ is amenable}\}
$$
is comeager. More generally for a comeager tuple of any fixed finite or countably infinite number of parameters, adjoining all the parameters preserves amenability. There is even a Cantor set $P$ of parameters independent modulo $A$ with $G(A+\langle P\rangle)$ amenable.

One can start with $A=\mathbb Q/\mathbb Z$, since any finitely many rational interval exchanges permute the cells of a common rational grid by translation and generate a finite group. Thus there are amenable examples with continuum many independent rotations and all the exchanges over their coefficient group. For fixed permutations and numbers of pieces, a comeager tuple of interval exchanges in the product of the open length simplices generates an amenable group. Indeed use all but the last length of each exchange as free parameters. The parameter domain is open in the corresponding torus chart, the remaining lengths are determined by the unit total, and all cuts and translations lie in the enlarged group. Single-piece exchanges may be omitted.

For context see [Juschenko, Matte Bon, Monod and de la Salle](https://arxiv.org/abs/1503.04977) on extensive amenability and angular rank at most two and [Dahmani, Fujiwara and Guirardel](https://arxiv.org/abs/1101.5909) on generic nonfreeness. The category assertion above does not imply a statement for Lebesgue almost every tuple. We use the same parameter perturbation for all words in a finite test, keeping both one-sided actions over every collapsed point.

## The group over a split circle

Use the abelian group $Y=A\times\mathbb Z$ with the circular order obtained by replacing each $a\in A$ by an increasing integer fiber. More explicitly, cyclically read the fibers in the order of their first coordinates in $[0,1)$, using the usual order within each. This circular order is invariant under translations. A half-open arc includes its initial endpoint and excludes its terminal endpoint. Allow also the whole circle for a single piece.

Let $H$ be the group of bijections of $Y$ given by translations on a finite partition into such arcs. Images of arcs are arcs and common refinements use only finitely many cuts. For $f\in H$, at each $a$ the two tails of the integer fiber are acted on by
$$
 (a,k)\longmapsto (f_\pm(a), k+b_\pm(f,a))
 \qquad (\pm k\text{ sufficiently large}).
$$
The threshold is uniform in $a$ for each fixed $f$, since the finitely many endpoint heights are bounded. Each tail stays of the same sign eventually. Thus the two maps $f\mapsto f_\pm$ are homomorphisms to permutations of $A$, by considering compositions and inverses.

The plus map on $A$ is the restriction of an element of $G(A)$. Indeed between consecutive distinct projected cuts, the top tail of the starting fiber and every intervening fiber use the same translation. If all cuts project to one point, the wrapping arc provides this translation on the whole base. This gives a right-continuous piecewise translation on the ordinary circle. Its inverse is obtained from $f^{-1}$ by the same construction, since the compositions agree with the identity on dense $A$ and are right-continuous. The minus action is the left version of the same exchange, by the bottom-tail rule at projected cuts. In particular the two actions have a common kernel $K$.

On $K$ the simultaneous shifts $(b_+(f,a),b_-(f,a))_{a\in A}$ are an additive homomorphism into an abelian group. Its kernel $L$ fixes both tails pointwise beyond a uniform height. Also each $f\in L$ fixes **every** point outside the finitely many fibers over projected cuts, since on any other fiber the translation is constant and the tails are fixed. Thus $L$ consists of finitary permutations, a locally finite group. By closure under extensions and subgroups, $H$ is amenable whenever $G(A)$ is amenable.

## Perturbing a finite list

Describe generators by finite cut and translation lists in the abstract coefficient group $A\oplus\mathbb Z$, evaluated at $x$ by $(a,k)\mapsto a+kx$. Restrict for now to $x$ independent modulo $A$, meaning no nonzero integer multiple belongs to $A$. These points form a dense $G_\delta$ space $B$, since $A$ is countable. For each list, validity as a bijective exchange is relatively clopen on $B$. In fact it suffices to check the circular order of finitely many source and translated endpoints, including their coincidences, to see that the image arcs partition the circle exactly once. Coincident labels on $B$ must already be identical formally. A whole-circle translation is valid everywhere.

Fix finitely many lists valid on a nonempty relatively open region in $B$. Take any smaller nonempty such region. There is an ambient open subinterval meeting $B$ inside this region where the required finite orders persist, including for parameters outside $B$. Choose $\beta\in A$ inside this interval. Now use the isomorphism of abstract groups
$$
 (a,k)\longmapsto(a+k\beta,k)\in Y .
$$
On every finite set of labels their evaluated circular order at $x=\beta+t$ for all sufficiently small $t>0$ is exactly the split circular order. Indeed distinct first coordinates stay separated, and equal ones are ordered by the second coordinate, with cyclic wrap at zero. Coincident labels stay coincident. Thus the lists give bijective exchanges on $Y$ by the same partition test.

Every fixed finite set of word equalities true for these lifted generators persists on a common right neighborhood of $\beta$. To see this, form inverse partitions by translating the arcs and negating their translations. Form products by refining with the preimages of the next cuts on each arc, using translation subtraction. This finite procedure uses only additions, comparisons and equalities of labels. It transfers to sufficiently small $t>0$ by the finite order observation. Every nonempty arc has its initial point, so a word acting identically on $Y$ has zero translation in $Y$ on every refined arc. Each such translation specializes to zero. Apply this to the quotients of the two sides of each equality. In particular no uniform neighborhood for infinitely many relations is needed.

## Transferring amenability

For a finite generating list and tolerance $\epsilon>0$, ask for a finitely supported probability on the generated group moved by less than $\epsilon$ in $\ell^1$ by left multiplication by each generator. By amenability of $H$ and its subgroups there is such a probability for the lifted list. Represent its atoms by words. Record all coincidences among the words and their single left translates by generators. At nearby parameters these equalities persist. Pushing the masses along the evaluations of the words can only decrease each norm difference, since all previously coincident terms are still grouped together. Thus a relatively open piece of the smaller region passes the test.

The set passing this test is itself relatively open on the validity region in $B$. At an independent parameter the same word-refinement argument works in an ordinary neighborhood because every equality of labels there is a formal identity at the chosen parameter by independence. Count invalid lists as passing. Intersect the resulting open dense sets for all finite lists and tolerances $1/j$, $j\ge1$. There are only countably many. At every parameter in the intersection, every finitely generated subgroup passes the probability criterion for amenability, hence so does the full group by directed union. This proves the first assertion.

## Simultaneous parameters

For finite tuples the amenability property is Borel on the comeager set of tuples independent modulo $A$, by the same list tests using integer vectors of slopes. Independence means every nonzero integral linear combination lies outside $A$. The discarded set is a countable union of closed nowhere dense level sets. Induct on tuple length. For comeager many initial tuples the enlarged coefficient group is countable, dense and has amenable exchange group by induction. The one-parameter theorem gives comeager last-coordinate sections, with independence still imposed. The Kuratowski–Ulam theorem gives the finite assertion. For countable tuples intersect the pullbacks for all finite prefixes and use directed union again.

Finally for each finite arity choose countably many open dense conditions guaranteeing the finite assertion and independence. Construct a binary tree of nested closed arcs of shrinking diameters with disjoint siblings and nonempty interiors. At stage $j$ shrink the new arcs so that every ordered tuple of distinct new arcs has product inside each of the first $j$ enumerated conditions of its arity. This is possible by finitely many successive shrinkings using density and openness, since the selected arcs are distinct. The limiting Cantor set has the required property on every finite tuple of distinct points. Every finite family of exchanges over the generated subgroup uses just finitely many such parameters. This proves the theorem.

The perturbation selects open pieces at each accuracy and does not ensure that a prescribed parameter belongs to them. Thus the argument leaves open whether the full group of interval exchanges is amenable.

## Divisible coefficients and a measure dichotomy

Starting with the rational subgroup, one can require amenability even after taking the full divisible hull of all the new rotations. For a tuple $x$ define
$$
 A(x)=\{u\in\mathbb T:mu\in\mathbb Q/\mathbb Z+\langle x\rangle\text{ for some integer }m\ge1\}.
$$
For finite tuples this is the directed union, over divisibility of $m$, of the groups generated by the rational subgroup and coordinatewise $m$-th roots of $x$. Choices of roots differ by rationals. The assertion follows by clearing finitely many denominators. Each coordinatewise multiplication map on a finite torus is a finite covering. The image of a meager set under it is meager by restricting to countably many open charts on which it is a homeomorphism onto an open set. Thus for comeager $x$ every root tuple at every level is good by the finite assertion already proved. Directed union gives amenability of $G(A(x))$. The countable tuple assertion follows as before, and imposing these stronger conditions in the Cantor construction gives an amenable example whose coefficient group modulo the rationals is a rational vector space of dimension continuum.

For each fixed finite arity the set of $x$ giving amenable $G(A(x))$ has Haar measure either zero or one. It is Borel even allowing dependent parameters. Indeed use representatives in $[0,1)$ and list all rational affine expressions in them modulo one. Validity of a finite exchange list and equality of words are Borel by finite comparisons, allowing coincidences. The probability criterion uses only countably many word lists, positive rational tolerances and finitely supported rational probabilities, which suffice by approximation. The set is invariant under every rational translation. Its indicator therefore has all nonconstant Fourier coefficients zero by translating against a rational vector on which the corresponding character is nontrivial. This proves the dichotomy without deciding which alternative holds.
